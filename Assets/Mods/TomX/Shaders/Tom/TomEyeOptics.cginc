#ifndef TOM_EYE_OPTICS_INC
#define TOM_EYE_OPTICS_INC

#if defined(TOM_EYE_IRIS)
float4 _MainTex_TexelSize;
#include "TomEyeSurface.cginc"

struct TomEyeChart
{
    float3 ju, jv;
    float3 gramInverse;
    float depth;
    float valid;
};

TomEyeChart TomEyeBuildChart(float3 px, float3 py, float2 qx, float2 qy, float3 normalWS)
{
    TomEyeChart chart;
    float determinant = qx.x * qy.y - qx.y * qy.x;
    float relativeDet = abs(determinant) / max(length(qx) * length(qy), 1e-30);
    float inverseDet = (determinant < 0.0 ? -1.0 : 1.0) / max(abs(determinant), 1e-30);
    float3 ju = (px * qy.y - py * qx.y) * inverseDet;
    float3 jv = (py * qx.x - px * qy.x) * inverseDet;
    ju -= normalWS * dot(ju, normalWS);
    jv -= normalWS * dot(jv, normalWS);
    float scale = max(max(length(ju), length(jv)), 1e-15);
    chart.ju = ju / scale;
    chart.jv = jv / scale;
    float guu = dot(chart.ju, chart.ju), gvv = dot(chart.jv, chart.jv), guv = dot(chart.ju, chart.jv);
    float gd = guu * gvv - guv * guv;
    chart.gramInverse = float3(gvv, -guv, guu) / max(gd, 1e-12);
    chart.depth = max(_IrisDepth, 0.0) * sqrt(length(chart.ju) * length(chart.jv));
    chart.valid = relativeDet > 0.0001 && gd > 0.0001 * max(guu * gvv, 1e-12)
        && min(_IrisRadiusX, _IrisRadiusY) > 0.0
        && min(abs(_MainTex_ST.x), abs(_MainTex_ST.y)) > 0.000001 ? 1.0 : 0.0;
    return chart;
}

// xyz: normal at the camera-side intersection; w: fractional height above the rim.
float4 TomEyeCapHit(TomEyeChart chart, float2 q, float3 n, float3 v)
{
    float facing = dot(n, v);

    // Dual UV basis handles ellipse aspect, rotated/mirrored UV and nonuniform mesh scale.
    float3 du = chart.gramInverse.x * chart.ju + chart.gramInverse.y * chart.jv;
    float3 dv = chart.gramInverse.y * chart.ju + chart.gramInverse.z * chart.jv;
    float h = saturate(_EyeMatCapCurvature) * sqrt(length(chart.ju) * length(chart.jv));
    float2 travel = h * float2(dot(v, du), dot(v, dv)) / max(facing, 0.025);
    q *= rsqrt(max(1.0, dot(q, q)));
    // Intersect q+t*travel with z=h*(1-|q|^2); take the outer (camera-side) root.
    float a = dot(travel, travel), b = 1.0 + 2.0 * dot(q, travel), c = saturate(1.0 - dot(q, q));
    float root = sqrt(b * b + 4.0 * a * c);
    float t = b >= 0.0 ? 2.0 * c / max(root + b, 1e-6) : (root - b) / max(2.0 * a, 1e-6);
    float2 hit = q + travel * t;
    float3 capNormal = normalize(n + 2.0 * h * (du * hit.x + dv * hit.y));
    return float4(capNormal, saturate(1.0 - dot(hit, hit)));
}

float2 TomEyeCapMatCapUV(float3 capNormal, float3 v, float facing, float2 fallbackUV)
{
    // Project the bend relative to a straight ray in camera axes; fixed eta calibrates
    // the 2D MatCap only. Neither eye refraction IOR nor coat IOR drives this lookup.
    const float eta = 2.0 / 3.0;
    float3 bend = -(refract(-v, capNormal, eta) + v) / (1.0 - eta);
    float2 disk = mul((float3x3)UNITY_MATRIX_V, bend).xy;
    disk *= rsqrt(max(1.0, dot(disk, disk)));
    return lerp(fallbackUV, disk * 0.5 + 0.5, smoothstep(0.0, 0.08, facing));
}

float2 TomEyeParaboloidMatCapUV(TomVaryings i, float3 n, float2 fallbackUV)
{
    float2 radius = max(float2(_IrisRadiusX, _IrisRadiusY), 0.001);
    float2 q = (TomEyeMainUV(i.uv0) - float2(_IrisCenterX, _IrisCenterY)) / radius;
    TomEyeChart chart = TomEyeBuildChart(ddx(i.posWS), ddy(i.posWS), ddx(q), ddy(q), n);
    float3 v = TomInterfaceView(i.posWS);
    float facing = dot(n, v);
    if (!chart.valid || facing <= 0.0) return fallbackUV;
    return TomEyeCapMatCapUV(TomEyeCapHit(chart, q, n, v).xyz, v, facing, fallbackUV);
}

float2 TomEyeLensShift(TomEyeChart chart, float2 q, float2 radius, float3 n, float3 v, float4 cap)
{
    // Flatten the optical normal over the lowest 40% of the dome. The aperture
    // transition affects only this artistic UV displacement, not iris coverage.
    float3 outer = normalize(lerp(n, cap.xyz, smoothstep(0.0, 0.4, cap.w)));
    float3 ray = reflect(-v, outer);
    float2 rhs = float2(dot(chart.ju, ray), dot(chart.jv, ray));
    float2 local = float2(dot(chart.gramInverse.xy, rhs), dot(chart.gramInverse.yz, rhs))
        * sqrt(length(chart.ju) * length(chart.jv));
    float weight = chart.valid * smoothstep(0.025, 0.12, dot(n,v))
        * (1.0 - smoothstep(0.82, 1.0, length(q)));
    return radius * local * (_EyeCorneaLensStrength * weight);
}

float2 TomEyeHit(TomEyeChart chart, float2 uv, float2 ux, float2 uy, float3 viewDir, float3 interfaceNormal,
    float3 geometric, float ior, out float valid)
{
    float3 ray = refract(-normalize(viewDir), normalize(interfaceNormal), 1.0 / max(ior, 1.0));
    float inward = -dot(ray, geometric);
    float t = chart.depth / max(inward, 0.025);
    float3 delta = t * (ray - geometric * dot(ray, geometric));
    float2 rhs = float2(dot(chart.ju, delta), dot(chart.jv, delta));
    float2 dq = float2(dot(chart.gramInverse.xy, rhs), dot(chart.gramInverse.yz, rhs));
    dq *= min(1.0, max(_EyeOpticsMaxOffset, 0.0) / max(length(dq), 0.000001));
    float2 radius = max(float2(_IrisRadiusX, _IrisRadiusY), 0.001);
    float grazing = smoothstep(0.025, 0.12, inward) * smoothstep(0.01, 0.10, dot(viewDir, geometric));
    valid = chart.valid * (inward > 0.025 ? 1.0 : 0.0);
    float2 hit = uv;
    UNITY_BRANCH
    if (_UseEyeSurfaceMask > 0.5 || _IrisDepthShape >= 0.5)
    {
        float surfaceValid = 1.0;
        hit = TomEyeSurfaceHit(uv, radius * dq * saturate(_EyeOpticsStrength) * grazing * valid,
            ux, uy, surfaceValid);
        valid *= surfaceValid;
    }
    else
    {
        // Preserve the original flat/ellipse path, including its edge and aperture guards.
        float2 q = (uv - float2(_IrisCenterX, _IrisCenterY)) / radius;
        dq *= min(1.0, 0.8 * max(0.0, 1.0 - length(q)) / max(length(dq), 0.000001));
        float edge = 1.0 - smoothstep(1.0 - max(_EyeOpticsEdgeFade, 0.01), 1.0, length(q));
        hit = uv + radius * dq * edge * saturate(_EyeOpticsStrength) * grazing * valid;
    }
    return hit;
}

float2 TomEyeLayerHit(TomEyeChart chart, float2 uv, float2 ux, float2 uy, float3 v,
    float3 opticalNormal, float3 n, float ior, float2 shift, out float valid)
{
    float2 inner = uv;
    UNITY_BRANCH
    if (_EyeOpticsMode >= 0.5 && _EyeOpticsStrength > 0.0 && _IrisDepth > 0.0)
    {
        float2 hit = TomEyeHit(chart, uv, ux, uy, v, opticalNormal, n, ior, valid);
        if (_EyeCorneaLensStrength <= 0.0) return hit;
        inner = lerp(uv, hit, valid);
    }
    valid = chart.valid;
    // An iris atlas often has black RGB behind zero alpha. Compress only travel
    // into its outer gutter; an inward ray can still cross the entire aperture.
    float2 radius = max(float2(_IrisRadiusX, _IrisRadiusY), 0.001);
    float2 center = float2(_IrisCenterX, _IrisCenterY);
    float2 q0 = (inner - center) / radius, q1 = q0 + shift / radius;
    float r1 = length(q1), start = max(0.84, length(q0));
    float excess = max(r1 - start, 0.0);
    float rimRoom = max(0.985 - start, 0.0);
    float radialPullback = excess * excess / max(rimRoom + excess, 1e-7);
    shift -= radius * q1 * (radialPullback / max(r1, 1e-7));
    // Leave ordinary travel untouched. Only compress the last 20% of available
    // atlas room rather than clipping the new lens to the recess offset limit.
    float2 margin = max(4.0 * (abs(ux) + abs(uy)), 4.0 * abs(_MainTex_TexelSize.xy));
    float2 lo = inner - float2(_EyeUVMinX, _EyeUVMinY) - margin;
    float2 hi = float2(_EyeUVMaxX, _EyeUVMaxY) - inner - margin;
    float2 room = max(lerp(lo, hi, step(0.0, shift)), 0.0);
    float2 extra = max(abs(shift) - 0.8 * room, 0.0);
    return inner + sign(shift) * (min(abs(shift), 0.8 * room)
        + extra * (0.2 * room / max(0.2 * room + extra, 1e-7)));
}

float2 TomEyeToRaw(float2 uv)
{
    float2 st = _MainTex_ST.xy;
    st = float2(st.x < 0.0 ? -1.0 : 1.0, st.y < 0.0 ? -1.0 : 1.0) * max(abs(st), 0.000001);
    return TomEyeRotate((uv - _MainTex_ST.zw) / st, _rotation);
}

float2 TomEyeRawGradient(float2 gradient)
{
    return TomEyeToRaw(_MainTex_ST.zw + gradient) - TomEyeToRaw(_MainTex_ST.zw);
}

float TomEyeGradientRadius(float2 dx, float2 dy)
{
    float xx = dot(dx, dx), yy = dot(dy, dy), xy = dot(dx, dy);
    return sqrt(max(0.0, 0.5 * (xx + yy + sqrt((xx - yy) * (xx - yy) + 4.0 * xy * xy))));
}

float2 TomEyeGradientCoordinates(float2 value, float2 dx, float2 dy, float inverseDet)
{
    return float2(dy.y * value.x - dy.x * value.y, dx.x * value.y - dx.y * value.x) * inverseDet;
}

void TomEyeRefractedRGB(TomVaryings i, float3 geometric, float3 interfaceNormal, float orientation, float irisAlpha,
    inout float3 rgb, inout float3 mainNormal, inout float3 combinedNormal,
    inout float3 toonNormal, inout float3 specularNormal, inout float3 matCapNormal, out float3 debug, out float4 sharedCap)
{
    sharedCap = 0.0;
    float2 uv = TomEyeMainUV(i.uv0);
    float2 radius = max(float2(_IrisRadiusX, _IrisRadiusY), 0.001);
    float2 q = (uv - float2(_IrisCenterX, _IrisCenterY)) / radius;
    debug = float3(q * 0.5 + 0.5, 0.0);
    // Derivatives only depend on interpolants/texture normals, never on a derivative-built hit.
    float2 ux = ddx(uv), uy = ddy(uv);
    float3 px = ddx(i.posWS), py = ddy(i.posWS);
    float3 v = TomInterfaceView(i.posWS), vx = ddx(v), vy = ddy(v);
    float3 nx = ddx(interfaceNormal), ny = ddy(interfaceNormal);
    float3 gx = ddx(geometric), gy = ddy(geometric);
    if (_EyeDebugView > 6.5)
    {
        float2 surface = TomEyeSurface(uv, ux, uy);
        debug = (_EyeDebugView < 7.5 ? surface.x : surface.y).xxx;
        return;
    }
    UNITY_BRANCH
    if ((_EyeOpticsMode < 0.5 || _EyeOpticsStrength <= 0.0 || _IrisDepth <= 0.0) && _EyeCorneaLensStrength <= 0.0)
    {
        if (_EyeDebugView > 3.5 && _EyeDebugView < 4.5) debug = float3(0.5, 0.5, 0.0);
        if (_EyeDebugView > 5.5 && _EyeDebugView < 6.5) debug = 0.0;
        return;
    }

    TomEyeChart chart = TomEyeBuildChart(px, py, ux / radius, uy / radius, geometric);
    float2 shift = 0, shiftX = 0, shiftY = 0;
    UNITY_BRANCH
    if (_EyeCorneaLensStrength > 0.0)
    {
        float4 cap = TomEyeCapHit(chart, q, geometric, v);
        sharedCap = float4(cap.xyz, chart.valid * dot(geometric, v));
        shift = TomEyeLensShift(chart, q, radius, geometric, v, cap);
        float2 qx = q + ux / radius, qy = q + uy / radius;
        float3 gnX = normalize(geometric + gx), gnY = normalize(geometric + gy);
        float3 vX = normalize(v + vx), vY = normalize(v + vy);
        shiftX = TomEyeLensShift(chart, qx, radius, gnX, vX, TomEyeCapHit(chart, qx, gnX, vX));
        shiftY = TomEyeLensShift(chart, qy, radius, gnY, vY, TomEyeCapHit(chart, qy, gnY, vY));
    }
    float validity, unused;
    float ior = max(_EyeRefractionIOR, 1.0);
    float2 hit = TomEyeLayerHit(chart, uv, ux, uy, v, interfaceNormal, geometric, ior, shift, validity);
    // Hold the chart constant and propagate view/normal/UV derivatives through the local ray.
    float2 hx = TomEyeLayerHit(chart, uv + ux, ux, uy, v + vx, interfaceNormal + nx, normalize(geometric + gx), ior, shiftX, unused) - hit;
    float2 hy = TomEyeLayerHit(chart, uv + uy, ux, uy, v + vy, interfaceNormal + ny, normalize(geometric + gy), ior, shiftY, unused) - hit;
    float maxFootprint = 4.0 * max(length(ux) + length(uy), 0.0000001);
    if (length(hx) + length(hy) > maxFootprint) { hx = ux * 2.0; hy = uy * 2.0; }
    float2 red = hit, blue = hit;
    UNITY_BRANCH
    if (_EyeDispersion > 0.0 && _EyeOpticsMode >= 0.5 && _EyeOpticsStrength > 0.0 && _IrisDepth > 0.0)
    {
        float spread = (ior - 1.0) * saturate(_EyeDispersion) / 40.0;
        float vr, vb;
        red = TomEyeLayerHit(chart, uv, ux, uy, v, interfaceNormal, geometric, ior - spread, shift, vr);
        blue = TomEyeLayerHit(chart, uv, ux, uy, v, interfaceNormal, geometric, ior + spread, shift, vb);
        validity *= vr * vb;
        float2 redX = TomEyeLayerHit(chart, uv + ux, ux, uy, v + vx, interfaceNormal + nx, normalize(geometric + gx), ior - spread, shiftX, unused) - red;
        float2 redY = TomEyeLayerHit(chart, uv + uy, ux, uy, v + vy, interfaceNormal + ny, normalize(geometric + gy), ior - spread, shiftY, unused) - red;
        float2 blueX = TomEyeLayerHit(chart, uv + ux, ux, uy, v + vx, interfaceNormal + nx, normalize(geometric + gx), ior + spread, shiftX, unused) - blue;
        float2 blueY = TomEyeLayerHit(chart, uv + uy, ux, uy, v + vy, interfaceNormal + ny, normalize(geometric + gy), ior + spread, shiftY, unused) - blue;
        float determinant = hx.x * hy.y - hx.y * hy.x;
        if (abs(determinant) > 0.0001 * max(length(hx) * length(hy), 1e-30))
        {
            // Inflate the green ellipse only enough to enclose both chromatic Jacobians.
            float inverseDet = 1.0 / determinant;
            float redScale = TomEyeGradientRadius(TomEyeGradientCoordinates(redX, hx, hy, inverseDet),
                TomEyeGradientCoordinates(redY, hx, hy, inverseDet));
            float blueScale = TomEyeGradientRadius(TomEyeGradientCoordinates(blueX, hx, hy, inverseDet),
                TomEyeGradientCoordinates(blueY, hx, hy, inverseDet));
            float scale = max(1.0, max(redScale, blueScale));
            hx *= scale;
            hy *= scale;
        }
        else
        {
            float2 texelDimensions = max(abs(_MainTex_TexelSize.zw), 1.0);
            float width = max(TomEyeGradientRadius(hx * texelDimensions, hy * texelDimensions),
                max(TomEyeGradientRadius(redX * texelDimensions, redY * texelDimensions),
                    TomEyeGradientRadius(blueX * texelDimensions, blueY * texelDimensions)));
            hx = float2(width / texelDimensions.x, 0.0);
            hy = float2(0.0, width / texelDimensions.y);
        }
    }
    float2 footprint = max(abs(hx) + abs(hy), abs(_MainTex_TexelSize.xy)) * 2.0;
    float2 lo = float2(_EyeUVMinX, _EyeUVMinY) + footprint;
    float2 hi = float2(_EyeUVMaxX, _EyeUVMaxY) - footprint;
    float2 minHit = min(hit, min(red, blue)), maxHit = max(hit, max(red, blue));
    float2 safeDistance = min(minHit - lo, hi - maxHit);
    float safeFade = saturate(min(safeDistance.x / max(footprint.x, 1e-7), safeDistance.y / max(footprint.y, 1e-7)));
    float validBounds = all(hi > lo) ? 1.0 : 0.0;
    validity *= safeFade * validBounds;
    float2 safeHi = max(hi, lo);
    float4 irisSample = _MainTex.SampleGrad(sampler_MainTex, clamp(hit, lo, safeHi), hx, hy);
    float3 refracted = irisSample.rgb;
    float opticalAlpha = irisSample.a;
    UNITY_BRANCH
    if (_EyeDispersion > 0.0 && _EyeOpticsMode >= 0.5 && _EyeOpticsStrength > 0.0 && _IrisDepth > 0.0)
    {
        float4 redSample = _MainTex.SampleGrad(sampler_MainTex, clamp(red, lo, safeHi), hx, hy);
        float4 blueSample = _MainTex.SampleGrad(sampler_MainTex, clamp(blue, lo, safeHi), hx, hy);
        refracted.r = redSample.r;
        refracted.b = blueSample.b;
        if (_EyeCorneaLensStrength > 0.0) opticalAlpha = min(opticalAlpha, min(redSample.a, blueSample.a));
    }
    // Destination alpha is confidence in the artwork, never final coverage.
    if (_EyeCorneaLensStrength > 0.0)
        validity *= smoothstep(0.0, max(0.8 * irisAlpha, 0.001), opticalAlpha);
    rgb = lerp(rgb, refracted, validity);

    float2 raw = TomEyeToRaw(clamp(hit, lo, safeHi));
    float2 rx = TomEyeRawGradient(hx), ry = TomEyeRawGradient(hy);
    float3 bn = UnpackScaleNormal(_NormalMap.SampleGrad(sampler_NormalMap,
        raw * _NormalMap_ST.xy + _NormalMap_ST.zw, rx * _NormalMap_ST.xy, ry * _NormalMap_ST.xy), _NormalMapScale);
    float3 dn = UnpackScaleNormal(_NormalMapDetail.SampleGrad(sampler_NormalMap,
        raw * _NormalMapDetail_ST.xy + _NormalMapDetail_ST.zw, rx * _NormalMapDetail_ST.xy, ry * _NormalMapDetail_ST.xy), _DetailNormalMapScale);
    float3 cn = BlendNormals(bn, dn);
    float3 tangent = normalize(i.tangentWS.xyz), bitangent = normalize(i.bitangentWS) * orientation;
    mainNormal = normalize(lerp(mainNormal, normalize(bn.x * tangent + bn.y * bitangent + bn.z * geometric), validity));
    combinedNormal = normalize(lerp(combinedNormal, normalize(cn.x * tangent + cn.y * bitangent + cn.z * geometric), validity));
    toonNormal = normalize(lerp(toonNormal, TomToonNormalWS(bn, dn, tangent, bitangent, geometric), validity));
    if (_SpecularNormalInfluence == 1.0 && _SpecularDetailNormalInfluence == 1.0)
        specularNormal = combinedNormal;
    else
        specularNormal = normalize(lerp(specularNormal, TomLayerNormalWS(bn, dn,
            _SpecularNormalInfluence, _SpecularDetailNormalInfluence, tangent, bitangent, geometric), validity));
    if (_MatCapNormalSource < 0.5 || (_MatCapNormalInfluence == 1.0 && _MatCapDetailNormalInfluence == 1.0))
        matCapNormal = TomSelectMatCapNormalWS(geometric, mainNormal, combinedNormal);
    else
    {
        float detailInfluence = _MatCapNormalSource < 1.5 ? 0.0 : _MatCapDetailNormalInfluence;
        matCapNormal = normalize(lerp(matCapNormal, TomLayerNormalWS(bn, dn,
            _MatCapNormalInfluence, detailInfluence, tangent, bitangent, geometric), validity));
    }
    if (_EyeDebugView > 3.5 && _EyeDebugView < 4.5) debug = float3(0.5 + (hit - uv) / radius, 0.0);
    if (_EyeDebugView > 5.5 && _EyeDebugView < 6.5) debug = float3(1.0 - chart.valid, 1.0 - validity, 0.0);
}
#endif

void TomEyeApplyOptics(TomVaryings i, TomEyeLayers eye, float orientation, inout TomMaterialData material)
{
    float3 rgb = eye.iris.rgb;
    material.eyeDebug = 0.0;
#if defined(TOM_EYE_IRIS)
    float4 sharedCap;
    TomEyeRefractedRGB(i, material.geometricNormalWS, material.eyeInterfaceNormal, orientation, eye.iris.a,
        rgb, material.mainNormalWS, material.shadingNormalWS, material.toonNormalWS,
        material.specularNormalWS, material.matCapNormalWS, material.eyeDebug, sharedCap);
    // The chart uses derivatives: evaluate before the MatCap's per-pixel mask branch.
    material.eyeMatCapUV = 0.0;
    float reflectionMode = floor(_ReflectionMode + 0.5);
    UNITY_BRANCH
    if (_EyeMatCapProjection > 0.5 && (reflectionMode == 1.0 || reflectionMode == 3.0)
        && _MatCapIntensity > 0.0 && _MatCapColor.a > 0.0
#if defined(UNITY_PASS_FORWARDADD)
        && saturate(_MatCapBlendMode) < 1.0
#endif
       )
    {
        float2 fallbackUV = mul((float3x3)UNITY_MATRIX_V, material.matCapNormalWS).xy * 0.5 + 0.5;
        UNITY_BRANCH
        if (_EyeCorneaLensStrength > 0.0)
            material.eyeMatCapUV = TomEyeCapMatCapUV(sharedCap.xyz, TomInterfaceView(i.posWS), sharedCap.w, fallbackUV);
        else material.eyeMatCapUV = TomEyeParaboloidMatCapUV(i, material.geometricNormalWS, fallbackUV);
    }
    rgb = lerp(rgb, eye.expression.rgb, saturate(eye.expression.a));
#else
    // Game EyeW tint has a neutral value of 0.5; X lighting owns light intensity.
    rgb *= _Color.rgb * 2.0;
#endif
    material.albedo = rgb * _BaseColor.rgb;
    if (_EyeDebugView > 0.5 && _EyeDebugView < 1.5) material.eyeDebug = eye.coverage.xxx;
    else if (_EyeDebugView > 1.5 && _EyeDebugView < 2.5) material.eyeDebug = TomEyeStencilSurvival(eye.coverage).xxx;
    else if (_EyeDebugView > 4.5 && _EyeDebugView < 5.5) material.eyeDebug = material.eyeInterfaceNormal * 0.5 + 0.5;
}

#endif
