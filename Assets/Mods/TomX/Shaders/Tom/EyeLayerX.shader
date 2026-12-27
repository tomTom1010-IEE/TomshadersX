Shader "tom/EyeLayerX"
{
    Properties
    {
        _MainTex ("Iris Layer", 2D) = "white" {}
        [NoScaleOffset] _AlphaMask ("Coverage (R)", 2D) = "white" {}
        [NoScaleOffset] _EmissionMask ("Emission (RGB)", 2D) = "black" {}
        [MaterialToggle] _EyeFixedUV ("Fixed UV0", Float) = 1
        _rotation ("Iris Rotation", Range(0,1)) = 0
        [Gamma] _BaseColor ("Layer Tint", Color) = (1,1,1,1)
        _Brightness ("Artwork Brightness", Range(0,3)) = 1
        _Cutoff ("Alpha Cutoff", Range(0,1)) = 0.1
        [Enum(Off,0,Front,1,Back,2)] _CullOption ("Cull", Float) = 2
        [Gamma] _EmissionColor ("Emission Color", Color) = (1,1,1,1)
        _EmissionIntensity ("Emission Intensity", Range(0,10)) = 0
        [MaterialToggle] _EmissionKeepCol ("Emission Keep Base Color", Float) = 0
        [IntRange] _EyeStencilRef ("Aperture Reference", Range(0,255)) = 0
        [IntRange] _EyeStencilReadMask ("Aperture Read Mask", Range(0,255)) = 0
    }
    SubShader
    {
        Tags { "Queue"="AlphaTest+24" "RenderType"="TransparentCutout" "IgnoreProjector"="True" }
        Pass
        {
            Name "LAYER"
            Cull [_CullOption]
            ZWrite On
            ZTest LEqual
            Blend Off
            Stencil { Ref [_EyeStencilRef] ReadMask [_EyeStencilReadMask] WriteMask 0 Comp Equal Pass Keep }

            CGPROGRAM
            #pragma target 3.0
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            #include "TomEyeUV.cginc"
            sampler2D _MainTex, _AlphaMask, _EmissionMask;
            float4 _MainTex_ST;
            float _EyeFixedUV, _rotation;
            half4 _BaseColor, _EmissionColor;
            half _Brightness, _Cutoff, _EmissionIntensity, _EmissionKeepCol;

            v2f_img vert(appdata_img v)
            {
                v2f_img o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.texcoord.xy;
                if (_EyeFixedUV < 0.5)
                    o.uv = TomEyeRotate(v.texcoord.xy, -_rotation) * _MainTex_ST.xy + _MainTex_ST.zw;
                return o;
            }

            half4 frag(v2f_img i) : SV_Target
            {
                half4 art = tex2D(_MainTex, i.uv) * _BaseColor;
                clip(art.a * tex2D(_AlphaMask, i.uv).r - max(_Cutoff, 0.0001h));
                half3 color = art.rgb * _Brightness;
                UNITY_BRANCH
                if (_EmissionIntensity > 0)
                    color += tex2D(_EmissionMask, i.uv).rgb * _EmissionColor.rgb * _EmissionIntensity
                        * lerp(1.0h.xxx, art.rgb, saturate(_EmissionKeepCol));
                return half4(color, 1);
            }
            ENDCG
        }
    }
    Fallback Off
}
