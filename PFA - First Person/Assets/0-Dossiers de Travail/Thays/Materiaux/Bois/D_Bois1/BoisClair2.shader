// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "BoisClair2"
{
	Properties
	{
		_Bois1Modif("Bois1Modif", 2D) = "white" {}
		_Bois1Modif1("Bois1Modif 1", 2D) = "bump" {}
		_Float0("Float 0", Float) = 0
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

		uniform sampler2D _Bois1Modif1;
		uniform float4 _Bois1Modif1_ST;
		uniform float _Float0;
		uniform sampler2D _Bois1Modif;
		uniform float4 _Bois1Modif_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_Bois1Modif1 = i.uv_texcoord * _Bois1Modif1_ST.xy + _Bois1Modif1_ST.zw;
			o.Normal = UnpackScaleNormal( tex2D( _Bois1Modif1, uv_Bois1Modif1 ), _Float0 );
			float2 uv_Bois1Modif = i.uv_texcoord * _Bois1Modif_ST.xy + _Bois1Modif_ST.zw;
			float4 color4 = IsGammaSpace() ? float4(0.8490566,0.7945517,0.5967426,0) : float4(0.6903409,0.5946339,0.314758,0);
			o.Albedo = ( tex2D( _Bois1Modif, uv_Bois1Modif ).rgb * color4.rgb );
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;3;-782.9744,490.738;Inherit;False;Property;_Float0;Float 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-880,-80;Inherit;True;Property;_Bois1Modif;Bois1Modif;0;0;Create;True;0;0;0;False;0;False;-1;26d8a9df14448bc4a878941a7e51f6fd;26d8a9df14448bc4a878941a7e51f6fd;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;4;-736,128;Inherit;False;Constant;_Color0;Color 0;3;0;Create;True;0;0;0;False;0;False;0.8490566,0.7945517,0.5967426,0;0,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;2;-460.6342,397.3583;Inherit;True;Property;_Bois1Modif1;Bois1Modif 1;1;0;Create;True;0;0;0;False;0;False;-1;debbdd5f7c833344e96c93daa2a9e453;debbdd5f7c833344e96c93daa2a9e453;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;5;-512,48;Inherit;True;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;0,0;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;BoisClair2;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;2;5;3;0
WireConnection;5;0;1;5
WireConnection;5;1;4;5
WireConnection;0;0;5;0
WireConnection;0;1;2;0
ASEEND*/
//CHKSM=972F749719602F2BEDC32DC1D920A9EF6AF11CD3