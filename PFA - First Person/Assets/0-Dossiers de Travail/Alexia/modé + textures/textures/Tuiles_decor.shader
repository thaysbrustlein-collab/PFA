// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Tuiles_decor"
{
	Properties
	{
		_metal1_albedo("metal1_albedo", 2D) = "white" {}
		_concrete_ao("concrete_ao", 2D) = "white" {}
		_metal2_color("metal2_color", 2D) = "white" {}
		_metal2_normal("metal2_normal", 2D) = "bump" {}
		_metal2_normal1("metal2_normal", 2D) = "bump" {}
		_metal_1_metallic("metal_1_metallic", 2D) = "white" {}
		_smoothness("smoothness", Range( 0 , 1)) = 1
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

		uniform sampler2D _metal2_normal;
		uniform float4 _metal2_normal_ST;
		uniform sampler2D _metal2_normal1;
		uniform float4 _metal2_normal1_ST;
		uniform sampler2D _concrete_ao;
		uniform float4 _concrete_ao_ST;
		uniform sampler2D _metal1_albedo;
		uniform float4 _metal1_albedo_ST;
		uniform sampler2D _metal2_color;
		uniform float4 _metal2_color_ST;
		uniform sampler2D _metal_1_metallic;
		uniform float4 _metal_1_metallic_ST;
		uniform float _smoothness;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_metal2_normal = i.uv_texcoord * _metal2_normal_ST.xy + _metal2_normal_ST.zw;
			float2 uv_metal2_normal1 = i.uv_texcoord * _metal2_normal1_ST.xy + _metal2_normal1_ST.zw;
			float2 uv_concrete_ao = i.uv_texcoord * _concrete_ao_ST.xy + _concrete_ao_ST.zw;
			float temp_output_20_0 = saturate( (-1.23 + (tex2D( _concrete_ao, uv_concrete_ao ).r - 0.0) * (1.0 - -1.23) / (1.0 - 0.0)) );
			float3 lerpResult26 = lerp( UnpackNormal( tex2D( _metal2_normal, uv_metal2_normal ) ) , UnpackNormal( tex2D( _metal2_normal1, uv_metal2_normal1 ) ) , temp_output_20_0);
			o.Normal = lerpResult26;
			float2 uv_metal1_albedo = i.uv_texcoord * _metal1_albedo_ST.xy + _metal1_albedo_ST.zw;
			float2 uv_metal2_color = i.uv_texcoord * _metal2_color_ST.xy + _metal2_color_ST.zw;
			float4 lerpResult25 = lerp( tex2D( _metal1_albedo, uv_metal1_albedo ) , tex2D( _metal2_color, uv_metal2_color ) , temp_output_20_0);
			o.Albedo = lerpResult25.rgb;
			float2 uv_metal_1_metallic = i.uv_texcoord * _metal_1_metallic_ST.xy + _metal_1_metallic_ST.zw;
			o.Metallic = ( tex2D( _metal_1_metallic, uv_metal_1_metallic ) * 0.55 ).r;
			o.Smoothness = _smoothness;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;9;-176,-208;Inherit;True;Property;_concrete_ao;concrete_ao;1;0;Create;True;0;0;0;False;0;False;-1;59788ee3068d3c0478c3a4ce08c79e90;ff71af8c70a659647bbc59554b129677;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.TFHCRemapNode;14;176,-160;Inherit;True;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;-1.23;False;4;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;20;609.7407,-45.14819;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;13;113.7407,-637.1482;Inherit;True;Property;_metal1_albedo;metal1_albedo;0;0;Create;True;0;0;0;False;0;False;-1;1106b4415d5f30d4cad8a8f6dbba3205;1106b4415d5f30d4cad8a8f6dbba3205;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;29;176,448;Inherit;True;Property;_metal2_normal1;metal2_normal;4;0;Create;True;0;0;0;False;0;False;-1;2b2d9942e0126744ab79667aef1ed623;96f9d7bf0023de942add58f0e8844976;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;19;176,144;Inherit;True;Property;_metal2_normal;metal2_normal;3;0;Create;True;0;0;0;False;0;False;-1;96f9d7bf0023de942add58f0e8844976;2b2d9942e0126744ab79667aef1ed623;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;18;112,-880;Inherit;True;Property;_metal2_color;metal2_color;2;0;Create;True;0;0;0;False;0;False;-1;1ac76fe1a9e24034b95fa40246ed9054;1ac76fe1a9e24034b95fa40246ed9054;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;27;928,-352;Inherit;True;Property;_metal_1_metallic;metal_1_metallic;5;0;Create;True;0;0;0;False;0;False;-1;bccc2c4b9c720b846960a8d86f0f90d5;bccc2c4b9c720b846960a8d86f0f90d5;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;31;1008,-128;Inherit;False;Constant;_Float0;Float 0;7;0;Create;True;0;0;0;False;0;False;0.55;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;25;1008,-544;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;26;1040,288;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;28;960,16;Inherit;False;Property;_smoothness;smoothness;6;0;Create;True;0;0;0;False;0;False;1;0.459;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;30;1312,-272;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;1616,-368;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;Tuiles_decor;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;14;0;9;1
WireConnection;20;0;14;0
WireConnection;25;0;13;0
WireConnection;25;1;18;0
WireConnection;25;2;20;0
WireConnection;26;0;19;0
WireConnection;26;1;29;0
WireConnection;26;2;20;0
WireConnection;30;0;27;0
WireConnection;30;1;31;0
WireConnection;0;0;25;0
WireConnection;0;1;26;0
WireConnection;0;3;30;0
WireConnection;0;4;28;0
ASEEND*/
//CHKSM=A29EDCBF5FC3EA6E4D0FBB36C7E690136F3D63CD