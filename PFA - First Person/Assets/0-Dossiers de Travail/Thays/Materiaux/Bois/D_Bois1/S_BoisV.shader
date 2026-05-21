// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_BoisH"
{
	Properties
	{
		_stained_pine_diff_4k("stained_pine_diff_4k", 2D) = "white" {}
		_stained_pine_nor_gl_4k("stained_pine_nor_gl_4k", 2D) = "bump" {}
		_Float0("Float 0", Range( 0 , 1)) = 0
		_Float2("Float 2", Range( 0 , 3)) = 0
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

		uniform sampler2D _stained_pine_nor_gl_4k;
		uniform float _Float2;
		uniform float _Float0;
		uniform sampler2D _stained_pine_diff_4k;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 temp_cast_0 = (_Float2).xx;
			float2 uv_TexCoord4 = i.uv_texcoord + temp_cast_0;
			float cos5 = cos( 89.52 );
			float sin5 = sin( 89.52 );
			float2 rotator5 = mul( uv_TexCoord4 - float2( 0.5,0.5 ) , float2x2( cos5 , -sin5 , sin5 , cos5 )) + float2( 0.5,0.5 );
			o.Normal = UnpackScaleNormal( tex2D( _stained_pine_nor_gl_4k, rotator5 ), _Float0 );
			o.Albedo = tex2D( _stained_pine_diff_4k, rotator5 ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;10;-1536,-384;Inherit;False;Property;_Float2;Float 2;3;0;Create;True;0;0;0;False;0;False;0;0;0;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;4;-1232,-448;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;6;-1168,-288;Inherit;False;Constant;_Float1;Float 1;3;0;Create;True;0;0;0;False;0;False;89.52;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;5;-1008,-448;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;90;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;3;-944,128;Inherit;False;Property;_Float0;Float 0;2;0;Create;True;0;0;0;False;0;False;0;0.436;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-560,112;Inherit;True;Property;_stained_pine_nor_gl_4k;stained_pine_nor_gl_4k;1;0;Create;True;0;0;0;False;0;False;-1;None;93497d5b971aca6429ded60bf3515d56;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;1;-656,-384;Inherit;True;Property;_stained_pine_diff_4k;stained_pine_diff_4k;0;0;Create;True;0;0;0;False;0;False;-1;b6fdba0337ca04844b8a4cfc001c387e;b6fdba0337ca04844b8a4cfc001c387e;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.DynamicAppendNode;9;-208,-400;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_BoisH;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;4;1;10;0
WireConnection;5;0;4;0
WireConnection;5;2;6;0
WireConnection;2;1;5;0
WireConnection;2;5;3;0
WireConnection;1;1;5;0
WireConnection;0;0;1;5
WireConnection;0;1;2;0
ASEEND*/
//CHKSM=261C16957D7E5483BAF4EFC9D4C5BF2C1F0B5EC3