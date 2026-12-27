#ifndef TOM_EYE_INPUT_INC
#define TOM_EYE_INPUT_INC

float _Alpha, _StencilCutoff, _EyeDebugView;
#if defined(TOM_EYE_IRIS)
DECLARE_TEX2D_NOSAMPLER(_overtex1);
DECLARE_TEX2D_NOSAMPLER(_overtex2);
DECLARE_TEX2D_NOSAMPLER(_expression);
float4 _overtex1_ST, _overtex2_ST;
float4 _overcolor1, _overcolor2;
float _rotation, _isHighLight, _exppower, _ExpressionSize, _ExpressionDepth;
float _EyeOpticsMode, _EyeOpticsStrength, _IrisDepth;
float _IrisCenterX, _IrisCenterY, _IrisRadiusX, _IrisRadiusY;
float _EyeOpticsEdgeFade, _EyeOpticsMaxOffset, _EyeDispersion;
float _EyeUVMinX, _EyeUVMinY, _EyeUVMaxX, _EyeUVMaxY;
DECLARE_TEX2D_NOSAMPLER(_EyeSurfaceMap);
float _EyeRefractionIOR, _IrisDepthShape, _UseEyeSurfaceMask, _EyeSurfaceMapMode;
float _EyeMatCapProjection, _EyeMatCapCurvature;
float _EyeCorneaLensStrength;
#else
float4 _Color;
float _UseFarLashFade, _FarLashStart, _FarLashEnd;
float _FarLashSideMode, _FarLashSplit, _FarLashFlip;
float _FarLashOriginX, _FarLashOriginY, _FarLashOriginZ;
float _FarLashRightX, _FarLashRightY, _FarLashRightZ;
float _FarLashForwardX, _FarLashForwardY, _FarLashForwardZ;

// Signed camera side times the loss of coverage. The entire head shares one ray.
float TomFarLashFade()
{
    float fade = 0;
    UNITY_BRANCH
    if (_UseFarLashFade >= 0.5)
    {
        float3 origin = float3(_FarLashOriginX, _FarLashOriginY, _FarLashOriginZ);
        float3 f = mul((float3x3)unity_ObjectToWorld, float3(_FarLashForwardX, _FarLashForwardY, _FarLashForwardZ));
        float3 r = mul((float3x3)unity_ObjectToWorld, float3(_FarLashRightX, _FarLashRightY, _FarLashRightZ));
        f *= rsqrt(max(dot(f,f), 1e-12));
        r -= dot(r,f) * f;
        r *= rsqrt(max(dot(r,r), 1e-12));
        float3 view = lerp(UnityWorldSpaceViewDir(mul(unity_ObjectToWorld, float4(origin,1)).xyz),
            UNITY_MATRIX_V[2].xyz, unity_OrthoParams.w);
        float x = dot(view, r);
        if (dot(f,f) > 0.99 && dot(r,r) > 0.99 && abs(x) > 1e-6)
        {
            float yaw = degrees(atan2(abs(x), dot(view, f)));
            fade = sign(x) * smoothstep(_FarLashStart, max(_FarLashStart + 0.1, _FarLashEnd), yaw);
        }
    }
    return fade;
}
#endif

#include "TomEyeUV.cginc"

float2 TomEyeMainUV(float2 raw)
{
#if defined(TOM_EYE_IRIS)
    raw = TomEyeRotate(raw, -_rotation);
#endif
    return raw * _MainTex_ST.xy + _MainTex_ST.zw;
}

#endif
