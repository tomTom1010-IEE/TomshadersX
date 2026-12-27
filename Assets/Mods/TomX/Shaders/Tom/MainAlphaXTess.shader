Shader "tom/MainAlphaXTess"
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
		_Cutoff ("Alpha Cutoff", Range(0,1)) = 0.5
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
		_ShadowOffsetFactor ("Shadow Offset Factor", Range(-4,4)) = 0
		_ShadowOffsetUnits ("Shadow Offset Units", Range(-4,4)) = 0
		_MainLightIntensity ("Main Light Intensity", Range(0,4)) = 1
		_AdditionalLightIntensity ("Additional Light Intensity", Range(0,4)) = 1
		_VertexLightIntensity ("Vertex Light Fill Intensity", Range(0,1)) = 0.5
		_LightProbeBlend ("Light Probe Blend", Range(0,1)) = 1
		_CustomSHVolumeBlend ("Custom SH Volume Blend", Range(0,1)) = 1
		_IndirectDiffuseIntensity ("Indirect Diffuse Intensity", Range(0,4)) = 0.25

		[Gamma] _SpecularColor ("Direct Specular Color", Color) = (1,1,1,1)
		_SpecularStrength ("Direct Specular Strength", Range(0,4)) = 0.5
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

		[MaterialToggle] _OutlineOn ("Outline", Float) = 0
		[Gamma] _OutlineColor ("Outline Color", Color) = (0,0,0,1)
		_OutlineWidth ("Outline Width", Range(0,8)) = 1
		[MaterialToggle] _OutlineScreenSpace ("Screen Space Outline", Float) = 1
		_OutlineDepthOffset ("Outline Depth Offset", Range(-1,1)) = 0

		[Gamma] _EmissionColor ("Emission Color", Color) = (1,1,1,1)
		_EmissionIntensity ("Emission Intensity", Range(0,10)) = 0

		[MaterialToggle] _UsePackedMaterialMap ("Use Packed Material Map", Float) = 0
		_MaterialMap ("Material Map (Metal/Rough/AO/Spec)", 2D) = "white" {}
		_LayerMask ("Layer Mask (Tone/Rim/MatCap/Environment)", 2D) = "white" {}
		_SecondaryRamp ("Secondary Tone Ramp", 2D) = "white" {}
		_OutlineWidthMask ("Outline Width Mask", 2D) = "white" {}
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
		[Enum(MeshNormal,0,UV4ObjectSpace,1)] _OutlineNormalSource ("Outline Normal Source", Float) = 0
		[Enum(Final,0,Body,1,DirectSpecular,2,Environment,3,MatCap,4,Rim,5,Emission,6)] _DebugView ("Lighting Debug View", Float) = 0
		_Alpha ("Global Coverage", Range(0,1)) = 1
		[Enum(Straight,5,Premultiplied,1)] _AlphaBlendMode ("Alpha Output Blend", Float) = 5
		[MaterialToggle] _AlphaOptionCutoff ("Global Alpha Cutoff", Float) = 0
		[MaterialToggle] _AlphaOptionZWrite ("Write Color Pass Depth", Float) = 0
		[MaterialToggle] _DepthPrepass ("Depth Prepass", Float) = 0
		_DepthShadowCutoff ("Depth And Shadow Cutoff", Range(0,1)) = 0.01
		[MaterialToggle] _CastShadows ("Cast Cutout Shadows", Float) = 1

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
        _liquidmask ("KKS Liquid Regions", 2D) = "black" {}
        _Texture2 ("KKS Liquid Pattern (RG)", 2D) = "black" {}
        _Texture3 ("KKS Liquid Normal", 2D) = "gray" {}
        _LiquidTiling ("KKS Liquid Offset XY / Scale ZW", Vector) = (0,0,1,1)
        _liquidftop ("Liquid Front Top", Range(0,2)) = 0
        _liquidfbot ("Liquid Front Bottom", Range(0,2)) = 0
        _liquidbtop ("Liquid Back Top", Range(0,2)) = 0
        _liquidbbot ("Liquid Back Bottom", Range(0,2)) = 0
        _liquidface ("Liquid Face", Range(0,2)) = 0
        [Gamma] _SkinLiquidColor ("Liquid Pigment Color", Color) = (0.85,0.85,0.8,1)
        _SkinLiquidColorStrength ("Liquid Pigment Strength", Range(0,1)) = 1
        _SkinLiquidNormalScale ("Liquid Normal Slope", Range(0,2)) = 1
        _SkinLiquidMaterial ("Liquid Layer Strength", Range(0,1)) = 1
        _SkinLiquidRoughness ("Liquid Substrate Roughness", Range(0.04,1)) = 0.25
        _LiquidDiffuseNormal ("Liquid Pigment Normal Influence", Range(0,1)) = 0
        _LiquidSpecularStrength ("Liquid Specular Strength", Range(0,2)) = 1
        [Enum(Raw AG,0,Exported AG PNG,1,Unity Normal,2)] _LiquidNormalEncoding ("Liquid Normal Encoding", Float) = 0
        [Enum(KKS Regions,0,Custom Mask,1,Full Surface,2)] _LiquidCoverageMode ("Liquid Coverage Source", Float) = 0
        _LiquidCoverageMap ("Liquid Custom Coverage (R)", 2D) = "white" {}
        _LiquidCutoff ("Liquid Coverage Cutoff", Range(0,1)) = 0.02
        _LiquidEdgeSoftness ("Liquid Edge Softness", Range(0,0.5)) = 0.04
        _LiquidMaxNormalAngle ("Liquid Maximum Normal Angle", Range(5,85)) = 60
        _LiquidNormalAA ("Liquid Normal Filtering", Range(0,2)) = 1
        _LiquidIOR ("Liquid IOR", Range(1,2)) = 1.33
        _LiquidEnvironmentStrength ("Liquid Environment Strength", Range(0,2)) = 1
        _LiquidToonBlend ("Liquid Pigment Toon Blend", Range(0,1)) = 0
        _LiquidEnergyBlend ("Liquid Substrate Attenuation", Range(0,1)) = 0.25
        _LiquidAttenuationNormal ("Liquid Detail in Attenuation", Range(0,1)) = 0
        _LiquidShadowColor ("Liquid Pigment Shadow (RGB tint / A strength)", Color) = (0.65,0.65,0.65,0)
        [Enum(Off,0,Coverage,1,Normal,2,Direct Specular,3,Environment,4,Pigment,5,Raw Coverage,6)] _LiquidDebugView ("Liquid Debug View", Float) = 0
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
	        [Enum(Fixed,0,ScreenEdge,1)] _TessellationMode ("Tessellation Density Mode", Float) = 1
        _TessellationFactor ("Tessellation Maximum Factor", Range(1,16)) = 4
        _TessellationEdgeLength ("Tessellation Edge Length (Pixels)", Range(4,64)) = 16
        _TessellationSmooth ("Tessellation Phong Smoothing", Range(0,1)) = 0
        [MaterialToggle] _UseGeometryMask ("Use Geometry Mask", Float) = 0
        _GeometryMask ("Geometry Mask (R Smooth / G Displace)", 2D) = "white" {}
        _DisplacementMap ("Displacement Height (Linear R)", 2D) = "gray" {}
        _DisplacementStrength ("Displacement Strength (World Units)", Range(-0.05,0.05)) = 0
        _DisplacementMidlevel ("Displacement Zero Height", Range(0,1)) = 0.5
        _DisplacementMip ("Geometry Map Mip Level", Range(0,8)) = 0
        _DisplacementNormalStrength ("Displacement Normal Correction", Range(0,1)) = 1
        _TessellationBoundsPadding ("Additional Bounds Padding (World Units)", Range(0,0.1)) = 0
	}

	SubShader
	{
		LOD 600
		Tags { "Queue" = "Transparent" "RenderType" = "Transparent" "IgnoreProjector" = "True" }

		Pass
		{
			Name "DEPTH_PREPASS"
			Tags { "LightMode" = "Always" }
			ColorMask 0
			Cull [_CullOption]
			ZWrite On
			ZTest LEqual
			CGPROGRAM
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#pragma vertex TomTessVertex
			#pragma fragment fragDepth
			#include "TomAlphaDepth.cginc"
			            #define TOM_TESS_DEPTH 1
            #include "TomTessDomain.cginc"
            ENDCG
		}

		Pass
		{
			Name "OUTLINE"
			Tags { "LightMode" = "Always" }
			Cull Off
			ZWrite Off
			ZTest LEqual
			Blend [_AlphaBlendMode] OneMinusSrcAlpha, One OneMinusSrcAlpha
			CGPROGRAM
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#pragma vertex TomTessVertex
			#pragma fragment fragOutline
			#pragma multi_compile_fog

			#include "TomAlphaOutline.cginc"
			            #define TOM_TESS_OUTLINE 1
            #include "TomTessDomain.cginc"
            ENDCG
		}

		Pass
		{
			Name "FORWARD"
			Tags { "LightMode" = "ForwardBase" }
			Blend [_AlphaBlendMode] OneMinusSrcAlpha, One OneMinusSrcAlpha
			
			Cull [_CullOption]
			ZWrite [_AlphaOptionZWrite]
			ZTest LEqual
			CGPROGRAM
			#define UNITY_PASS_FORWARDBASE 1
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#pragma vertex TomTessVertex
			#pragma fragment TomFragBase
			#pragma multi_compile_fwdbase
			#pragma multi_compile_fog
			#pragma multi_compile __ UNITY_SPECCUBE_BOX_PROJECTION
			#pragma multi_compile __ UNITY_SPECCUBE_BLENDING
			#define TOM_ALPHA

			#include "UnityCG.cginc"
			#include "UnityStandardUtils.cginc"
			#include "AutoLight.cginc"
			#include "Lighting.cginc"
			#define TOM_LIQUID 1
			#include "TomToonInput.cginc"
			#include "TomToonLighting.cginc"
			            #include "TomTessDomain.cginc"
            ENDCG
		}


		Pass
		{
			Name "FORWARDADD"
			Tags { "LightMode" = "ForwardAdd" }
			Blend [_AlphaBlendMode] One, Zero One
			ColorMask RGB
			Cull [_CullOption]
			ZWrite Off
			ZTest LEqual
			CGPROGRAM
			#define UNITY_PASS_FORWARDADD 1
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#pragma vertex TomTessVertex
			#pragma fragment TomFragAdd
			#pragma multi_compile_fwdadd_fullshadows
			#pragma multi_compile_fog

			#define TOM_ALPHA

			#include "UnityCG.cginc"
			#include "UnityStandardUtils.cginc"
			#include "AutoLight.cginc"
			#include "Lighting.cginc"
			#define TOM_LIQUID 1
			#include "TomToonInput.cginc"
			#include "TomToonLighting.cginc"
			            #include "TomTessDomain.cginc"
            ENDCG
		}

		Pass
		{
			Name "SHADOWCASTER"
			Tags { "LightMode" = "ShadowCaster" }
			Cull Off
			ZWrite On
			Offset [_ShadowOffsetFactor], [_ShadowOffsetUnits]
			CGPROGRAM
			#pragma target 5.0
            #pragma hull TomTessHull
            #pragma domain TomTessDomain
			#pragma multi_compile_instancing
			#pragma only_renderers d3d11
			#pragma vertex TomTessVertex
			#pragma fragment fragShadow
			#pragma multi_compile_shadowcaster
			#include "TomAlphaShadow.cginc"
			            #define TOM_TESS_SHADOW 1
            #include "TomTessDomain.cginc"
            ENDCG
		}
	}
	Fallback Off
}
