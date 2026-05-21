// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "S_lames"
{
	Properties
	{
		_Metal009_4KJPG_Roughness("Metal009_4K-JPG_Roughness", 2D) = "white" {}
		_Metal009_4KJPG_NormalGL("Metal009_4K-JPG_NormalGL", 2D) = "bump" {}
		_Metal009_4KJPG_Metalness("Metal009_4K-JPG_Metalness", 2D) = "white" {}
		_Metal009_4KJPG_Color("Metal009_4K-JPG_Color", 2D) = "white" {}
		_lightalbedo("light albedo", Range( 0 , 1)) = 0
		_intensitysmoothness("intensity smoothness ", Range( 0 , 1)) = 0
		_intensitymetallic("intensity metallic ", Range( 0 , 1)) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGPROGRAM
		#pragma target 3.5
		#define ASE_VERSION 19801
		#pragma surface surf Standard keepalpha addshadow fullforwardshadows 
		struct Input
		{
			float2 uv_texcoord;
		};

		uniform sampler2D _Metal009_4KJPG_NormalGL;
		uniform float4 _Metal009_4KJPG_NormalGL_ST;
		uniform sampler2D _Metal009_4KJPG_Color;
		uniform float4 _Metal009_4KJPG_Color_ST;
		uniform float _lightalbedo;
		uniform sampler2D _Metal009_4KJPG_Metalness;
		uniform float4 _Metal009_4KJPG_Metalness_ST;
		uniform float _intensitymetallic;
		uniform sampler2D _Metal009_4KJPG_Roughness;
		uniform float4 _Metal009_4KJPG_Roughness_ST;
		uniform float _intensitysmoothness;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_Metal009_4KJPG_NormalGL = i.uv_texcoord * _Metal009_4KJPG_NormalGL_ST.xy + _Metal009_4KJPG_NormalGL_ST.zw;
			o.Normal = UnpackNormal( tex2D( _Metal009_4KJPG_NormalGL, uv_Metal009_4KJPG_NormalGL ) );
			float2 uv_Metal009_4KJPG_Color = i.uv_texcoord * _Metal009_4KJPG_Color_ST.xy + _Metal009_4KJPG_Color_ST.zw;
			float4 lerpResult8 = lerp( ( tex2D( _Metal009_4KJPG_Color, uv_Metal009_4KJPG_Color ) + _lightalbedo ) , float4( 0,0,0,0 ) , float4( 0,0,0,0 ));
			o.Albedo = lerpResult8.rgb;
			float2 uv_Metal009_4KJPG_Metalness = i.uv_texcoord * _Metal009_4KJPG_Metalness_ST.xy + _Metal009_4KJPG_Metalness_ST.zw;
			float4 lerpResult13 = lerp( tex2D( _Metal009_4KJPG_Metalness, uv_Metal009_4KJPG_Metalness ) , float4( 0,0,0,0 ) , _intensitymetallic);
			o.Metallic = lerpResult13.r;
			float2 uv_Metal009_4KJPG_Roughness = i.uv_texcoord * _Metal009_4KJPG_Roughness_ST.xy + _Metal009_4KJPG_Roughness_ST.zw;
			o.Smoothness = ( tex2D( _Metal009_4KJPG_Roughness, uv_Metal009_4KJPG_Roughness ) + _intensitysmoothness ).r;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;6;-992,-896;Inherit;True;Property;_Metal009_4KJPG_Color;Metal009_4K-JPG_Color;3;0;Create;True;0;0;0;False;0;False;-1;42389a68359204c4ba47380cd974e9d3;42389a68359204c4ba47380cd974e9d3;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;11;-944,-688;Inherit;False;Property;_lightalbedo;light albedo;4;0;Create;True;0;0;0;False;0;False;0;0.8057392;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;10;-592,-848;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;2;-480,288;Inherit;True;Property;_Metal009_4KJPG_Roughness;Metal009_4K-JPG_Roughness;0;0;Create;True;0;0;0;False;0;False;-1;a6c496a945fd43746999a37a2d8a5b90;a6c496a945fd43746999a37a2d8a5b90;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;4;-768,16;Inherit;True;Property;_Metal009_4KJPG_Metalness;Metal009_4K-JPG_Metalness;2;0;Create;True;0;0;0;False;0;False;-1;60e85375b06c5ac4988f6c02dad7f765;60e85375b06c5ac4988f6c02dad7f765;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;12;-688,224;Inherit;False;Property;_intensitymetallic;intensity metallic ;6;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;15;-416,496;Inherit;False;Property;_intensitysmoothness;intensity smoothness ;5;0;Create;True;0;0;0;False;0;False;0;0.1376723;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;3;-592,-224;Inherit;True;Property;_Metal009_4KJPG_NormalGL;Metal009_4K-JPG_NormalGL;1;0;Create;True;0;0;0;False;0;False;-1;4a5e2271922db534684ffc35878f8d47;4a5e2271922db534684ffc35878f8d47;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;8;-160,-528;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;16;-64,272;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;13;-304,64;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;176,-160;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;S_lames;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;10;0;6;0
WireConnection;10;1;11;0
WireConnection;8;0;10;0
WireConnection;16;0;2;0
WireConnection;16;1;15;0
WireConnection;13;0;4;0
WireConnection;13;2;12;0
WireConnection;0;0;8;0
WireConnection;0;1;3;0
WireConnection;0;3;13;0
WireConnection;0;4;16;0
ASEEND*/
//CHKSM=448097C21477EFF3D2C833BB72085451FEEA101F