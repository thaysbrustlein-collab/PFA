// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_PierreMuret"
{
	Properties
	{
		_rock_wall_10_diff_4k("rock_wall_10_diff_4k", 2D) = "white" {}
		_Modif1("Modif 1", 2D) = "bump" {}
		_NormalPierre("NormalPierre", Float) = 0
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

		uniform sampler2D _Modif1;
		uniform float4 _Modif1_ST;
		uniform float _NormalPierre;
		uniform sampler2D _rock_wall_10_diff_4k;
		uniform float4 _rock_wall_10_diff_4k_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_Modif1 = i.uv_texcoord * _Modif1_ST.xy + _Modif1_ST.zw;
			o.Normal = UnpackScaleNormal( tex2D( _Modif1, uv_Modif1 ), _NormalPierre );
			float2 uv_rock_wall_10_diff_4k = i.uv_texcoord * _rock_wall_10_diff_4k_ST.xy + _rock_wall_10_diff_4k_ST.zw;
			o.Albedo = tex2D( _rock_wall_10_diff_4k, uv_rock_wall_10_diff_4k ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;11;-753.4942,468.2266;Inherit;False;Property;_NormalPierre;NormalPierre;2;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;2;-992,176;Inherit;False;Constant;_Color0;Color 0;1;0;Create;True;0;0;0;False;0;False;1,1,1,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3;-544,-16;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;1;-1056,-32;Inherit;True;Property;_rock_wall_10_diff_4k;rock_wall_10_diff_4k;0;0;Create;True;0;0;0;False;0;False;-1;9d0e914b11b40f24d8c85896250c4173;9d0e914b11b40f24d8c85896250c4173;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;10;-446.6864,392.939;Inherit;True;Property;_Modif1;Modif 1;1;0;Create;True;0;0;0;False;0;False;-1;8c6ebdbe45386fd4db35ba6aaf4112fc;8c6ebdbe45386fd4db35ba6aaf4112fc;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;272,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_PierreMuret;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;3;1;2;0
WireConnection;10;5;11;0
WireConnection;0;0;1;0
WireConnection;0;1;10;0
ASEEND*/
//CHKSM=7D0B07A6703E4F47CA39C1A1F35C1654F151DA04