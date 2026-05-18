// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "tuiles_petit"
{
	Properties
	{
		_concrete_albedo("concrete_albedo", 2D) = "white" {}
		_concrete_normal("concrete_normal", 2D) = "bump" {}
		_wood_color("wood_color", 2D) = "white" {}
		_wood_normal("wood_normal", 2D) = "bump" {}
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

		uniform sampler2D _concrete_normal;
		uniform float4 _concrete_normal_ST;
		uniform sampler2D _wood_normal;
		uniform float4 _wood_normal_ST;
		uniform sampler2D _concrete_albedo;
		uniform float4 _concrete_albedo_ST;
		uniform sampler2D _wood_color;
		uniform float4 _wood_color_ST;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_concrete_normal = i.uv_texcoord * _concrete_normal_ST.xy + _concrete_normal_ST.zw;
			float2 uv_wood_normal = i.uv_texcoord * _wood_normal_ST.xy + _wood_normal_ST.zw;
			float3 lerpResult33 = lerp( UnpackNormal( tex2D( _concrete_normal, uv_concrete_normal ) ) , UnpackNormal( tex2D( _wood_normal, uv_wood_normal ) ) , float3( 0,0,0 ));
			o.Normal = lerpResult33;
			float2 uv_concrete_albedo = i.uv_texcoord * _concrete_albedo_ST.xy + _concrete_albedo_ST.zw;
			float2 uv_wood_color = i.uv_texcoord * _wood_color_ST.xy + _wood_color_ST.zw;
			float4 lerpResult26 = lerp( tex2D( _concrete_albedo, uv_concrete_albedo ) , tex2D( _wood_color, uv_wood_color ) , float4( 0,0,0,0 ));
			o.Albedo = lerpResult26.rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.SamplerNode;8;-880,80;Inherit;True;Property;_wood_color;wood_color;5;0;Create;True;0;0;0;False;0;False;-1;1f38c6918bacb0f42b7b21c19398688b;1f38c6918bacb0f42b7b21c19398688b;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;4;-912,368;Inherit;True;Property;_concrete_normal;concrete_normal;1;0;Create;True;0;0;0;False;0;False;-1;9a01dc48737143c4e9b56ad46ea48dbd;9a01dc48737143c4e9b56ad46ea48dbd;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;32;-896,656;Inherit;True;Property;_wood_normal;wood_normal;7;0;Create;True;0;0;0;False;0;False;-1;384fb68ec5598df419adc4aa2d7d7b7b;384fb68ec5598df419adc4aa2d7d7b7b;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;3;-896,-192;Inherit;True;Property;_concrete_albedo;concrete_albedo;0;0;Create;True;0;0;0;False;0;False;-1;6edfc92f8ed5ddd4e8a4aee7e61480d9;6edfc92f8ed5ddd4e8a4aee7e61480d9;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;6;-736,-528;Inherit;True;Property;_concrete_height;concrete_height;3;0;Create;True;0;0;0;False;0;False;-1;10ae052129c448a42b29e192dfa015f4;10ae052129c448a42b29e192dfa015f4;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;7;-528,1024;Inherit;True;Property;_concrete_roughness;concrete_roughness;4;0;Create;True;0;0;0;False;0;False;-1;619804b690aceb646987cd1913addc96;619804b690aceb646987cd1913addc96;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;26;-128,48;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;31;-464,192;Inherit;False;Property;_tex;tex;6;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;5;-816,928;Inherit;True;Property;_concrete_ao;concrete_ao;2;0;Create;True;0;0;0;False;0;False;-1;a1e3f180cace4cb48a34c49ea5fb9433;a1e3f180cace4cb48a34c49ea5fb9433;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;33;-369.3618,410.1095;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;34;-1088,-128;Inherit;False;Property;_tiling;tiling;8;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;320,272;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;tuiles_petit;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;26;0;3;0
WireConnection;26;1;8;0
WireConnection;33;0;4;0
WireConnection;33;1;32;0
WireConnection;0;0;26;0
WireConnection;0;1;33;0
ASEEND*/
//CHKSM=F36FE09CD16C1BE6EBA259E6F2646DC94647E55E