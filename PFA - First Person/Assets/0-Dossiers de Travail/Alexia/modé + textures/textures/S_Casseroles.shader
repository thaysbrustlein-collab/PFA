// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Casseroles"
{
	Properties
	{
		_metal_1_color("metal_1_color", 2D) = "white" {}
		_metal_1_ao("metal_1_ao", 2D) = "white" {}
		_metal_1_metallic("metal_1_metallic", 2D) = "white" {}
		_metal_1_normal("metal_1_normal", 2D) = "bump" {}
		_smoothness("smoothness", Range( 0 , 1)) = 0.1402068
		_metal_rust_color("metal_rust_color", 2D) = "white" {}
		_metal_rust_ao("metal_rust_ao", 2D) = "white" {}
		_metal_rust_metallic("metal_rust_metallic", 2D) = "white" {}
		_metal_rust_normal("metal_rust_normal", 2D) = "bump" {}
		_Color0("Color 0", Color) = (1,0,0,0)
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

		uniform sampler2D _metal_1_normal;
		uniform float4 _metal_1_normal_ST;
		uniform sampler2D _metal_rust_normal;
		uniform float4 _metal_rust_normal_ST;
		uniform float4 _Color0;
		uniform sampler2D _metal_1_color;
		uniform float4 _metal_1_color_ST;
		uniform sampler2D _metal_rust_color;
		uniform float4 _metal_rust_color_ST;
		uniform sampler2D _metal_1_metallic;
		uniform float4 _metal_1_metallic_ST;
		uniform sampler2D _metal_rust_metallic;
		uniform float4 _metal_rust_metallic_ST;
		uniform float _smoothness;
		uniform sampler2D _metal_1_ao;
		uniform float4 _metal_1_ao_ST;
		uniform sampler2D _metal_rust_ao;
		uniform float4 _metal_rust_ao_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_metal_1_normal = i.uv_texcoord * _metal_1_normal_ST.xy + _metal_1_normal_ST.zw;
			float2 uv_metal_rust_normal = i.uv_texcoord * _metal_rust_normal_ST.xy + _metal_rust_normal_ST.zw;
			float3 lerpResult34 = lerp( UnpackNormal( tex2D( _metal_1_normal, uv_metal_1_normal ) ) , UnpackNormal( tex2D( _metal_rust_normal, uv_metal_rust_normal ) ) , _Color0.r);
			o.Normal = lerpResult34;
			float2 uv_metal_1_color = i.uv_texcoord * _metal_1_color_ST.xy + _metal_1_color_ST.zw;
			float grayscale9 = (tex2D( _metal_1_color, uv_metal_1_color ).rgb.r + tex2D( _metal_1_color, uv_metal_1_color ).rgb.g + tex2D( _metal_1_color, uv_metal_1_color ).rgb.b) / 3;
			float4 temp_cast_0 = (grayscale9).xxxx;
			float2 uv_metal_rust_color = i.uv_texcoord * _metal_rust_color_ST.xy + _metal_rust_color_ST.zw;
			float4 lerpResult27 = lerp( temp_cast_0 , tex2D( _metal_rust_color, uv_metal_rust_color ) , _Color0.r);
			o.Albedo = lerpResult27.rgb;
			float2 uv_metal_1_metallic = i.uv_texcoord * _metal_1_metallic_ST.xy + _metal_1_metallic_ST.zw;
			float2 uv_metal_rust_metallic = i.uv_texcoord * _metal_rust_metallic_ST.xy + _metal_rust_metallic_ST.zw;
			float4 lerpResult35 = lerp( tex2D( _metal_1_metallic, uv_metal_1_metallic ) , tex2D( _metal_rust_metallic, uv_metal_rust_metallic ) , _Color0.r);
			o.Metallic = lerpResult35.r;
			o.Smoothness = _smoothness;
			float2 uv_metal_1_ao = i.uv_texcoord * _metal_1_ao_ST.xy + _metal_1_ao_ST.zw;
			float2 uv_metal_rust_ao = i.uv_texcoord * _metal_rust_ao_ST.xy + _metal_rust_ao_ST.zw;
			float4 lerpResult36 = lerp( tex2D( _metal_1_ao, uv_metal_1_ao ) , tex2D( _metal_rust_ao, uv_metal_rust_ao ) , _Color0.r);
			o.Occlusion = lerpResult36.r;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;1;-1392,-1120;Inherit;True;Property;_metal_1_color;metal_1_color;0;0;Create;True;0;0;0;False;0;False;-1;1106b4415d5f30d4cad8a8f6dbba3205;1106b4415d5f30d4cad8a8f6dbba3205;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.ColorNode;33;-2128,-320;Inherit;False;Property;_Color0;Color 0;10;0;Create;True;0;0;0;False;0;False;1,0,0,0;1,0,0,0;True;True;0;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;5;-1088,-464;Inherit;True;Property;_metal_1_normal;metal_1_normal;3;0;Create;True;0;0;0;False;0;False;-1;2b2d9942e0126744ab79667aef1ed623;2b2d9942e0126744ab79667aef1ed623;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;31;-1088,-240;Inherit;True;Property;_metal_rust_normal;metal_rust_normal;8;0;Create;True;0;0;0;False;0;False;-1;649bf6d9534cd1840910fe85cfafb7e7;649bf6d9534cd1840910fe85cfafb7e7;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;30;-1056,208;Inherit;True;Property;_metal_rust_metallic;metal_rust_metallic;7;0;Create;True;0;0;0;False;0;False;-1;3058fdd177b4e514987acf39ad58e731;3058fdd177b4e514987acf39ad58e731;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;4;-1072,16;Inherit;True;Property;_metal_1_metallic;metal_1_metallic;2;0;Create;True;0;0;0;False;0;False;-1;bccc2c4b9c720b846960a8d86f0f90d5;bccc2c4b9c720b846960a8d86f0f90d5;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;2;-1040,704;Inherit;True;Property;_metal_1_ao;metal_1_ao;1;0;Create;True;0;0;0;False;0;False;-1;59788ee3068d3c0478c3a4ce08c79e90;59788ee3068d3c0478c3a4ce08c79e90;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;29;-1040,928;Inherit;True;Property;_metal_rust_ao;metal_rust_ao;6;0;Create;True;0;0;0;False;0;False;-1;57ee8ed1c3402a048aea4e5dbd85017c;57ee8ed1c3402a048aea4e5dbd85017c;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RelayNode;39;-1328,416;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;38;-1328,-48;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;40;-1328,1168;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TFHCGrayscale;9;-1008,-1088;Inherit;True;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;37;-1392,-496;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;28;-1392,-816;Inherit;True;Property;_metal_rust_color;metal_rust_color;5;0;Create;True;0;0;0;False;0;False;-1;4af91e3b5968d7149b2239fbce449b97;4af91e3b5968d7149b2239fbce449b97;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;12;-752,544;Inherit;False;Property;_smoothness;smoothness;4;0;Create;True;0;0;0;False;0;False;0.1402068;0.1402068;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;32;-1056,496;Inherit;True;Property;_metal_rust_roughness;metal_rust_roughness;9;0;Create;True;0;0;0;False;0;False;-1;80c2675fdac3fc04b9f282c011785528;80c2675fdac3fc04b9f282c011785528;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;34;-512,-160;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;35;-512,368;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;27;-512,-656;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;36;-512,1056;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;192,176;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;Casseroles;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;39;0;33;1
WireConnection;38;0;33;1
WireConnection;40;0;33;1
WireConnection;9;0;1;5
WireConnection;37;0;33;1
WireConnection;34;0;5;0
WireConnection;34;1;31;0
WireConnection;34;2;38;0
WireConnection;35;0;4;0
WireConnection;35;1;30;0
WireConnection;35;2;39;0
WireConnection;27;0;9;0
WireConnection;27;1;28;0
WireConnection;27;2;37;0
WireConnection;36;0;2;0
WireConnection;36;1;29;0
WireConnection;36;2;40;0
WireConnection;0;0;27;0
WireConnection;0;1;34;0
WireConnection;0;3;35;0
WireConnection;0;4;12;0
WireConnection;0;5;36;0
ASEEND*/
//CHKSM=A52439BE46645AA4DAA0484C3B3880C9A811F76B