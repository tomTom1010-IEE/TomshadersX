Shader "tom/EyeX"
{
	Properties
	{
		_MainTex ("Main Texture", 2D) = "white" {}
		_NormalMap ("Normal Map", 2D) = "bump" {}
		_NormalMapDetail ("Detail Normal Map", 2D) = "bump" {}
		_AlphaMask ("Alpha Mask", 2D) = "white" {}
		_RampTex ("Toon Ramp", 2D) = "white" {}
		_SpecularMask ("Specular Mask", 2D) = "white" {}
		_MetallicMap ("Metallic Map", 2D) = "white" {}
		_RoughnessMap ("Roughness Map", 2D) = "white" {}
		_OcclusionMap ("Occlusion Map", 2D) = "white" {}
		_ReflectionMask ("Reflection Mask", 2D) = "white" {}
		_MatCap ("MatCap", 2D) = "black" {}
		_EmissionMask ("Emission Mask", 2D) = "black" {}

		[Gamma] _BaseColor ("Base Color", Color) = (1,1,1,1)
		_Cutoff ("Alpha Cutoff", Range(0,1)) = 0
		[Enum(Off,0,Front,1,Back,2)] _CullOption ("Cull", Float) = 2
		_NormalMapScale ("Normal Scale", Range(0,2)) = 1
		_DetailNormalMapScale ("Detail Normal Scale", Range(0,2)) = 1

		[Gamma] _AmbientColor ("Ambient Color", Color) = (0.35,0.35,0.35,1)
		[Gamma] _ShadowColor ("Shadow Color", Color) = (0.65,0.65,0.7,1)
		_ShadowStrength ("Shadow Strength", Range(0,1)) = 1
		[MaterialToggle] _UseRamp ("Use Toon Ramp", Float) = 1
		[MaterialToggle] _UseRampForShadows ("Put Shadows Into Ramp", Float) = 1
		_ShadowRemapStrength ("Shadow Remap Strength", Range(0,1)) = 0
		_ShadowThreshold ("Shadow Threshold", Range(0,1)) = 0.5
		_ShadowSoftness ("Shadow Softness", Range(0.001,1)) = 0.2
		_MainLightIntensity ("Main Light Intensity", Range(0,4)) = 1
		_AdditionalLightIntensity ("Additional Light Intensity", Range(0,4)) = 1
		_VertexLightIntensity ("Vertex Light Fill Intensity", Range(0,1)) = 0.5
		_LightProbeBlend ("Light Probe Blend", Range(0,1)) = 1
		_CustomSHVolumeBlend ("Custom SH Volume Blend", Range(0,1)) = 1
		_IndirectDiffuseIntensity ("Indirect Diffuse Intensity", Range(0,4)) = 0.25

		[Gamma] _SpecularColor ("Direct Specular Color", Color) = (1,1,1,1)
		_SpecularStrength ("Direct Specular Strength", Range(0,4)) = 0
		_SpecularShadowStrength ("Specular Shadow Strength", Range(0,1)) = 1
		_Metallic ("Metallic", Range(0,1)) = 0
		_Roughness ("Roughness", Range(0.04,1)) = 0.5
		_RoughnessBias ("Roughness Bias", Range(-1,1)) = 0
		_SpecularIOR ("Specular IOR", Range(1,2.5)) = 1.5
		_FresnelStrength ("Fresnel Strength", Range(0,2)) = 1
		_NormalHorizonFade ("Normal Horizon Fade", Range(0.001,0.25)) = 0.05
		_OcclusionStrength ("Occlusion Strength", Range(0,1)) = 1
		_SpecularOcclusionStrength ("Specular Occlusion Strength", Range(0,1)) = 1

		[Gamma] _RimColor ("Rim Color", Color) = (1,1,1,1)
		_RimStrength ("Rim Strength", Range(0,4)) = 0
		_RimShadowStrength ("Rim Shadow Strength", Range(0,1)) = 0

		[Enum(Off,0,MatCap,1,Environment,2,MatCapAndEnvironment,3)] _ReflectionMode ("Reflection Mode", Float) = 0
		_MatCapBlendMode ("MatCap Blend", Range(0,1)) = 1
		_MatCapIntensity ("MatCap Intensity", Range(0,2)) = 1
		_MatCapMip ("MatCap Mip", Range(0,8)) = 0
		_EnvironmentIntensity ("Environment Intensity", Range(0,4)) = 1
		_EnvironmentRoughness ("Environment Roughness", Range(0,1)) = 0.5
		[MaterialToggle] _UseMaterialRoughnessForEnvironment ("Use Material Roughness For Environment", Float) = 1
		_ReflectionShadowStrength ("Reflection Shadow Strength", Range(0,1)) = 0


		[Gamma] _EmissionColor ("Emission Color", Color) = (1,1,1,1)
		_EmissionIntensity ("Emission Intensity", Range(0,10)) = 0

		[MaterialToggle] _UsePackedMaterialMap ("Use Packed Material Map", Float) = 0
		_MaterialMap ("Material Map (Metal/Rough/AO/Spec)", 2D) = "white" {}
		_LayerMask ("Layer Mask (Tone/Rim/MatCap/Environment)", 2D) = "white" {}
		_SecondaryRamp ("Secondary Tone Ramp", 2D) = "white" {}
		_DiffuseEnergyBlend ("Physical Diffuse Suppression", Range(0,1)) = 0
		[Enum(Procedural,0,Texture,1)] _RampMode ("Toon Ramp Source", Float) = 0
		_ToonThreshold ("Toon Threshold", Range(0,1)) = 0.5
		_ToonSoftness ("Toon Softness", Range(0.001,1)) = 0.1
		_ToonShadeLevel ("Toon Shade Level", Range(0,1)) = 0.15
		_SecondaryToneStrength ("Secondary Tone Strength", Range(0,1)) = 0
		_IndirectToonBlend ("Indirect Tone Blend", Range(0,1)) = 0
		_IndirectToonThreshold ("Indirect Tone Threshold", Range(0,2)) = 0.4
		_IndirectToonSoftness ("Indirect Tone Softness", Range(0.001,1)) = 0.2
		_IndirectShadeLevel ("Indirect Shade Level", Range(0,1)) = 0.3
		_SpecularToonBlend ("Direct Specular Toon Blend", Range(0,1)) = 1
		_SpecularSize ("Direct Highlight Size", Range(0,1)) = 0.5
		_SpecularThreshold ("Direct Highlight Threshold", Range(0,1)) = 0.5
		_SpecularSoftness ("Direct Highlight Softness", Range(0.001,1)) = 0.15
		[IntRange] _SpecularBands ("Direct Highlight Bands (1 = Smooth)", Range(1,4)) = 1
		_SpecularAA ("Specular Anti Aliasing", Range(0,1)) = 0.5
		_EnvironmentToonBlend ("Environment Toon Blend", Range(0,1)) = 1
		_EnvironmentThreshold ("Environment Highlight Threshold", Range(0,1)) = 0.6
		_EnvironmentSoftness ("Environment Highlight Softness", Range(0.001,1)) = 0.2
		_EnvironmentExposure ("Environment Selection Exposure", Range(0.01,8)) = 1
		_EnvironmentColorWeight ("Environment Color Weight", Range(0,1)) = 0.5
		_EnvironmentBaseColorTint ("Environment Base Color Tint", Range(0,1)) = 0
		_EnvironmentFresnelStrength ("Environment Fresnel Strength", Range(0,2)) = 1
		[Gamma] _EnvironmentColor ("Environment Tint", Color) = (1,1,1,1)
		_RimWidth ("Rim Width", Range(0,1)) = 0.3
		_RimSoftness ("Rim Softness", Range(0.001,1)) = 0.2
		_RimLightInfluence ("Rim Main Light Influence", Range(0,1)) = 0
		[Enum(Geometry,0,MainNormal,1,CombinedNormal,2)] _MatCapNormalSource ("MatCap Normal Source", Float) = 2
		[MaterialToggle] _EmissionKeepCol ("Emission Keep Base Color", Float) = 0
		[Enum(Final,0,Body,1,DirectSpecular,2,Environment,3,MatCap,4,Rim,5,Emission,6)] _DebugView ("Lighting Debug View", Float) = 0

		_ClearCoat ("Clearcoat Weight", Range(0,1)) = 0
		_ClearCoatRoughness ("Clearcoat Roughness", Range(0.04,1)) = 0.1
		_ClearCoatIOR ("Clearcoat IOR", Range(1,2.5)) = 1.5
		_ClearCoatMap ("Clearcoat Map (Weight/Roughness)", 2D) = "white" {}
		[Enum(Geometry,0,MainNormal,1,CombinedNormal,2,CoatNormal,3)] _ClearCoatNormalSource ("Clearcoat Normal Source", Float) = 0
		_ClearCoatNormalMap ("Clearcoat Normal Map", 2D) = "bump" {}
		_ClearCoatNormalScale ("Clearcoat Normal Scale", Range(0,2)) = 1
		_ClearCoatEnvironmentStrength ("Clearcoat Environment Strength", Range(0,2)) = 1
		_ClearCoatEnergyBlend ("Clearcoat Body Energy Blend", Range(0,1)) = 1
		[Enum(Off,0,Direct,1,Environment,2,Normal,3,Weight,4,BodyRetention,5)] _ClearCoatDebugView ("Clearcoat Debug View", Float) = 0
	
        _Alpha ("Alpha", Range(0,1)) = 1
        _StencilCutoff ("Stencil Cutoff", Range(0,1)) = 0.5
        _overtex1 ("Highlight 1", 2D) = "black" {}
        _overtex2 ("Highlight 2", 2D) = "black" {}
        [Gamma] _overcolor1 ("Highlight Color 1", Color) = (1,1,1,1)
        [Gamma] _overcolor2 ("Highlight Color 2", Color) = (1,1,1,1)
        [MaterialToggle] _isHighLight ("Game Highlights", Float) = 0
        _expression ("Expression", 2D) = "black" {}
        _exppower ("Expression Strength", Range(0,1)) = 1
        _ExpressionSize ("Expression Size", Range(0,1)) = 0.35
        _ExpressionDepth ("Expression Depth", Range(0,1)) = 1
        _rotation ("Iris Rotation", Range(0,1)) = 0
        [Enum(Off,0,Refraction,1)] _EyeOpticsMode ("Eye Optics", Float) = 0
        _EyeOpticsStrength ("Optics Strength", Range(0,1)) = 1
        _IrisCenterX ("Iris Center X", Float) = 0.5
        _IrisCenterY ("Iris Center Y", Float) = 0.5
        _IrisRadiusX ("Iris Radius X", Range(0.001,1)) = 0.25
        _IrisRadiusY ("Iris Radius Y", Range(0.001,1)) = 0.25
        _IrisDepth ("Iris Depth (Global Gain)", Range(0,0.5)) = 0.08
        _EyeOpticsEdgeFade ("Optics Edge Fade", Range(0.01,0.5)) = 0.08
        _EyeOpticsMaxOffset ("Optics Maximum Offset", Range(0,1)) = 0.25
        _EyeUVMinX ("Safe UV Minimum X", Range(0,1)) = 0
        _EyeUVMinY ("Safe UV Minimum Y", Range(0,1)) = 0
        _EyeUVMaxX ("Safe UV Maximum X", Range(0,1)) = 1
        _EyeUVMaxY ("Safe UV Maximum Y", Range(0,1)) = 1
        _EyeDispersion ("RGB Dispersion", Range(0,1)) = 0
        _EyeDebugView ("Eye Debug View", Float) = 0
        _EyeRefractionIOR ("Eye Refraction IOR", Range(1,2.5)) = 1.5
        [Enum(Flat,0,ShallowCone,1,ShallowBowl,2)] _IrisDepthShape ("Procedural Recess Shape", Float) = 0
        [MaterialToggle] _UseEyeSurfaceMask ("Use Eye Surface Mask", Float) = 0
        [NoScaleOffset] _EyeSurfaceMap ("Eye Surface Map", 2D) = "white" {}
        [Enum(GrayscaleHeight,0,DepthRMaskA,1)] _EyeSurfaceMapMode ("Eye Surface Map Encoding", Float) = 0
		_ToonNormalInfluence ("Toon Main Normal Influence", Range(0,1)) = 1
		_ToonDetailNormalInfluence ("Toon Detail Normal Influence", Range(0,1)) = 1
		_ToonAA ("Toon Edge Anti Aliasing", Range(0,2)) = 1
		_ToonShadeColor ("Toon Shade Color (RGB tint / A strength)", Color) = (0.35,0.35,0.35,0)
		_ToonMinLighting ("Toon Minimum Lighting", Range(0,1)) = 0.15
		_SpecularNormalInfluence ("Specular Main Normal Influence", Range(0,1)) = 1
		_SpecularDetailNormalInfluence ("Specular Detail Normal Influence", Range(0,1)) = 1
		_MatCapNormalInfluence ("MatCap Main Normal Influence", Range(0,1)) = 1
		_MatCapDetailNormalInfluence ("MatCap Detail Normal Influence", Range(0,1)) = 1
		[Gamma] _MatCapColor ("MatCap Color (RGB Tint / A Weight)", Color) = (1,1,1,1)
		_CastShadowColor ("Cast Shadow Color (RGB Tint / A Weight)", Color) = (1,1,1,0)
		[Enum(Legacy,0,FullAngle,1)] _RampInputMode ("Toon Ramp Angle Domain", Float) = 0
		[Enum(RedChannel,0,RGB,1)] _RampColorMode ("Toon Ramp Color Mode", Float) = 0
		[Enum(SurfaceNormal,0,ConvexParaboloid,1)] _EyeMatCapProjection ("Eye MatCap Projection", Float) = 0
		_EyeMatCapCurvature ("Eye MatCap Convex Height / Iris Radius", Range(0,1)) = 0.5
		_EyeCorneaLensStrength ("Corneal Lens Iris Shift", Range(0,2)) = 0
	}

	SubShader
    {
        LOD 600
        Tags { "Queue" = "AlphaTest+24" "RenderType" = "Transparent" }
        Pass
        {
            Name "StencilMask"
            Tags { "LightMode" = "Always" }
            Cull [_CullOption]
            ZWrite Off
            ZTest LEqual
            ColorMask 0
            Stencil { Ref 2 ReadMask 255 WriteMask 255 Comp Always Pass Replace }
            CGPROGRAM
            #pragma target 4.0
            #pragma vertex TomVert
            #pragma fragment TomEyeStencil
            #pragma multi_compile_instancing

            #define TOM_EYE
            #define TOM_EYE_IRIS
            #include "UnityCG.cginc"
            #include "UnityStandardUtils.cginc"
            #include "AutoLight.cginc"
            #include "Lighting.cginc"
            #include "TomToonInput.cginc"
            #include "TomEyeForward.cginc"
            ENDCG
        }
        Pass
        {
            Name "FORWARD"
            Tags { "LightMode" = "ForwardBase" }
            Cull [_CullOption]
            ZWrite Off
            ZTest LEqual
            Blend SrcAlpha OneMinusSrcAlpha
            Stencil { Pass Keep }
            CGPROGRAM
            #define UNITY_PASS_FORWARDBASE 1
            #pragma target 4.0
            #pragma vertex TomVert
            #pragma fragment TomFragBase
            #pragma multi_compile_fwdbase
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #pragma multi_compile __ UNITY_SPECCUBE_BOX_PROJECTION
            #pragma multi_compile __ UNITY_SPECCUBE_BLENDING

            #define TOM_EYE
            #define TOM_EYE_IRIS
            #include "UnityCG.cginc"
            #include "UnityStandardUtils.cginc"
            #include "AutoLight.cginc"
            #include "Lighting.cginc"
            #include "TomToonInput.cginc"
            #include "TomEyeForward.cginc"
            ENDCG
        }
        Pass
        {
            Name "FORWARDADD"
            Tags { "LightMode" = "ForwardAdd" }
            Cull [_CullOption]
            ZWrite Off
            ZTest LEqual
            Blend SrcAlpha One
            ColorMask RGB
            Stencil { Pass Keep }
            CGPROGRAM
            #define UNITY_PASS_FORWARDADD 1
            #pragma target 4.0
            #pragma vertex TomVert
            #pragma fragment TomFragAdd
            #pragma multi_compile_fwdadd_fullshadows
            #pragma multi_compile_fog
            #pragma multi_compile_instancing

            #define TOM_EYE
            #define TOM_EYE_IRIS
            #include "UnityCG.cginc"
            #include "UnityStandardUtils.cginc"
            #include "AutoLight.cginc"
            #include "Lighting.cginc"
            #include "TomToonInput.cginc"
            #include "TomEyeForward.cginc"
            ENDCG
        }
    }
    Fallback Off
}
