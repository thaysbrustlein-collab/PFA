// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_BoisV"
{
	Properties
	{
		_stained_pine_diff_4k("stained_pine_diff_4k", 2D) = "white" {}
		_T_TableH_Normal("T_TableH_Normal", 2D) = "bump" {}
		_Normal("Normal", Range( 0 , 1)) = 0
		_Offset("Offset", Range( 0 , 1)) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGPROGRAM
		#include "UnityStandardUtils.cginc"
		#pragma target 3.5
		#define ASE_VERSION 19801
		#pragma surface surf Standard keepalpha addshadow fullforwardshadows 
		struct Input
		{
			float2 uv_texcoord;
		};

		uniform sampler2D _T_TableH_Normal;
		uniform float _Offset;
		uniform float _Normal;
		uniform sampler2D _stained_pine_diff_4k;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 temp_cast_0 = (_Offset).xx;
			float2 uv_TexCoord6 = i.uv_texcoord + temp_cast_0;
			o.Normal = UnpackScaleNormal( tex2D( _T_TableH_Normal, uv_TexCoord6 ), _Normal );
			float4 color8 = IsGammaSpace() ? float4(0.764151,0.616367,0.616367,0) : float4(0.5448383,0.3379856,0.3379856,0);
			o.Albedo = ( float4( tex2D( _stained_pine_diff_4k, uv_TexCoord6 ).rgb , 0.0 ) * color8 ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;7;-1152,-80;Inherit;False;Property;_Offset;Offset;3;0;Create;True;0;0;0;False;0;False;0;0.75;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;6;-736,-112;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;5;-864,128;Inherit;False;Property;_Normal;Normal;2;0;Create;True;0;0;0;False;0;False;0;0.239;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-400,-452;Inherit;True;Property;_stained_pine_diff_4k;stained_pine_diff_4k;0;0;Create;True;0;0;0;False;0;False;-1;b6fdba0337ca04844b8a4cfc001c387e;b6fdba0337ca04844b8a4cfc001c387e;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;8;-416,-176;Inherit;False;Constant;_Color0;Color 0;4;0;Create;True;0;0;0;False;0;False;0.764151,0.616367,0.616367,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;4;-512,96;Inherit;True;Property;_T_TableH_Normal;T_TableH_Normal;1;0;Create;True;0;0;0;False;0;False;-1;93497d5b971aca6429ded60bf3515d56;93497d5b971aca6429ded60bf3515d56;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;9;-52.76172,-126.2862;Inherit;True;2;2;0;FLOAT3;0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;532,16;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_BoisV;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;6;1;7;0
WireConnection;1;1;6;0
WireConnection;4;1;6;0
WireConnection;4;5;5;0
WireConnection;9;0;1;5
WireConnection;9;1;8;0
WireConnection;0;0;9;0
WireConnection;0;1;4;0
ASEEND*/
//CHKSM=DD536EA6486BE285D8286E2E52FABC0D78594659