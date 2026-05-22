// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "TestBois"
{
	Properties
	{
		_Bois6Modif("Bois6Modif", 2D) = "white" {}
		_Bois6Modif2("Bois6Modif", 2D) = "white" {}
		_PositionVertical("Position Vertical", Float) = 0
		_PositionHorizontal("Position Horizontal", Float) = 0
		_VariationNormalcoeur("VariationNormalcoeur", Float) = 0
		_CoeurAlpha1("CoeurAlpha 1", 2D) = "bump" {}
		_ScaleCoeur("ScaleCoeur", Float) = 0
		_T_Bois1("T_Bois 1", 2D) = "bump" {}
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

		uniform sampler2D _Bois6Modif;
		uniform float4 _Bois6Modif_ST;
		uniform sampler2D _CoeurAlpha1;
		uniform float _PositionHorizontal;
		uniform float _PositionVertical;
		uniform float _ScaleCoeur;
		uniform float _VariationNormalcoeur;
		uniform sampler2D _T_Bois1;
		uniform float4 _T_Bois1_ST;
		uniform float _Float0;
		uniform sampler2D _Bois6Modif2;
		uniform float4 _Bois6Modif2_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_Bois6Modif = i.uv_texcoord * _Bois6Modif_ST.xy + _Bois6Modif_ST.zw;
			float4 appendResult33 = (float4(_PositionHorizontal , _PositionVertical , 0.0 , 0.0));
			float2 uv_TexCoord17 = i.uv_texcoord + appendResult33.xy;
			float2 temp_cast_1 = (_ScaleCoeur).xx;
			float2 uv_TexCoord36 = i.uv_texcoord * temp_cast_1;
			float3 tex2DNode25 = UnpackScaleNormal( tex2D( _CoeurAlpha1, ( uv_TexCoord17 + uv_TexCoord36 ) ), _VariationNormalcoeur );
			float4 lerpResult24 = lerp( tex2D( _Bois6Modif, uv_Bois6Modif ) , float4( tex2DNode25 , 0.0 ) , tex2DNode25.b);
			float2 uv_T_Bois1 = i.uv_texcoord * _T_Bois1_ST.xy + _T_Bois1_ST.zw;
			o.Normal = BlendNormals( lerpResult24.rgb , UnpackScaleNormal( tex2D( _T_Bois1, uv_T_Bois1 ), _Float0 ) );
			float2 uv_Bois6Modif2 = i.uv_texcoord * _Bois6Modif2_ST.xy + _Bois6Modif2_ST.zw;
			o.Albedo = tex2D( _Bois6Modif2, uv_Bois6Modif2 ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.RangedFloatNode;32;-2352,-640;Inherit;False;Property;_PositionHorizontal;Position Horizontal;6;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;18;-2368,-480;Inherit;False;Property;_PositionVertical;Position Vertical;5;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;33;-2048,-560;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;38;-2032,-336;Inherit;False;Property;_ScaleCoeur;ScaleCoeur;9;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;17;-1776,-528;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;36;-1792,-368;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;22;-1440,-288;Inherit;False;Property;_VariationNormalcoeur;VariationNormalcoeur;7;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;35;-1424,-528;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SamplerNode;11;-1056,-544;Inherit;True;Property;_Bois6Modif;Bois6Modif;2;0;Create;True;0;0;0;False;0;False;-1;918199230fafce249996202cbf921e3e;918199230fafce249996202cbf921e3e;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;25;-1056,-336;Inherit;True;Property;_CoeurAlpha1;CoeurAlpha 1;8;0;Create;True;0;0;0;False;0;False;-1;29c41e1e7a3e4ed40b698486110ec2da;29c41e1e7a3e4ed40b698486110ec2da;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;41;-1200,-64;Inherit;False;Property;_Float0;Float 0;11;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;40;-912,-48;Inherit;True;Property;_T_Bois1;T_Bois 1;10;0;Create;True;0;0;0;False;0;False;-1;cad7179fec0c8124bb71781008c3dd68;cad7179fec0c8124bb71781008c3dd68;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;24;-576,-384;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;13;-1136,480;Inherit;True;Property;_CoeurAlpha;CoeurAlpha;4;0;Create;True;0;0;0;False;0;False;-1;29c41e1e7a3e4ed40b698486110ec2da;820af590e4408cf41b7b732f3e59e489;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;6;-1152,208;Inherit;True;Property;_Bois6Modif1;Bois6Modif 1;0;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;20;-816,304;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;8;-1568,16;Inherit;False;Property;_variationNormalBois;variationNormalBois;1;0;Create;True;0;0;0;False;0;False;0.27;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;26;-160,-672;Inherit;True;Property;_Bois6Modif2;Bois6Modif;3;0;Create;True;0;0;0;False;0;False;-1;918199230fafce249996202cbf921e3e;918199230fafce249996202cbf921e3e;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.BlendNormalsNode;39;-352,-352;Inherit;False;0;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;112,-384;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;TestBois;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;33;0;32;0
WireConnection;33;1;18;0
WireConnection;17;1;33;0
WireConnection;36;0;38;0
WireConnection;35;0;17;0
WireConnection;35;1;36;0
WireConnection;25;1;35;0
WireConnection;25;5;22;0
WireConnection;40;5;41;0
WireConnection;24;0;11;0
WireConnection;24;1;25;0
WireConnection;24;2;25;3
WireConnection;6;5;8;0
WireConnection;20;0;6;0
WireConnection;20;1;13;0
WireConnection;20;2;13;3
WireConnection;39;0;24;0
WireConnection;39;1;40;0
WireConnection;0;0;26;0
WireConnection;0;1;39;0
ASEEND*/
//CHKSM=ED3CCBA2C28A064B284DF2FFA86CD4E146574F9A