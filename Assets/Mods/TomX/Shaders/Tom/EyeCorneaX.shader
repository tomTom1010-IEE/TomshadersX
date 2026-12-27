Shader "tom/EyeCorneaX"
{
    Properties
    {
        [Gamma] _GlintColor ("Glint Color", Color) = (1,1,1,1)
        _GlintStrength ("Glint Strength", Range(0,1)) = 0.25
        _GlintPower ("Glint Sharpness", Range(16,512)) = 192
        _GlintX ("Key X / Z", Range(-2,2)) = -0.37
        _GlintY ("Key Y / Z", Range(-2,2)) = 0.45
        [Enum(Front,1,Back,2)] _CullOption ("Cull", Float) = 1
        [IntRange] _EyeStencilRef ("Aperture Reference", Range(0,255)) = 0
        [IntRange] _EyeStencilReadMask ("Aperture Read Mask", Range(0,255)) = 0
    }
    SubShader
    {
        Tags { "Queue"="AlphaTest+35" "RenderType"="Transparent" "IgnoreProjector"="True" }
        Pass
        {
            Name "GLINT"
            Cull [_CullOption]
            Blend One One
            ColorMask RGB
            ZWrite Off
            ZTest LEqual
            Stencil { Ref [_EyeStencilRef] ReadMask [_EyeStencilReadMask] WriteMask 0 Comp Equal Pass Keep }

            CGPROGRAM
            #pragma target 3.0
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            half4 _GlintColor;
            float _GlintPower, _GlintStrength, _GlintX, _GlintY;
            struct Output
            {
                float4 pos : SV_POSITION;
                float3 normalVS : TEXCOORD0;
                float3 viewVS : TEXCOORD1;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            Output vert(appdata_base v)
            {
                Output o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                o.pos = UnityObjectToClipPos(v.vertex);
                o.normalVS = mul((float3x3)UNITY_MATRIX_V, UnityObjectToWorldNormal(v.normal));
                o.viewVS = lerp(-UnityObjectToViewPos(v.vertex), float3(0,0,1), unity_OrthoParams.w);
                return o;
            }

            half4 frag(Output i, fixed facing : VFACE) : SV_Target
            {
                // The visible surface of an inward-wound shell is a back face.
                float3 n = normalize(i.normalVS) * (facing > 0 ? 1 : -1);
                float3 key = normalize(float3(_GlintX, _GlintY, 1));
                float3 h = normalize(normalize(i.viewVS) + key);
                float glint = pow(saturate(dot(n, h)), _GlintPower);
                return half4(_GlintColor.rgb * (_GlintColor.a * _GlintStrength * glint), 0);
            }
            ENDCG
        }
    }
    Fallback Off
}
