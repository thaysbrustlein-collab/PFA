// Made with Amplify Shader Editor v1.9.8.1
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "tuiles_petit"
{
	Properties
	{
		_concrete_albedo("concrete_albedo", 2D) = "white" {}
		_concrete_normal("concrete_normal", 2D) = "bump" {}
		_concrete_ao("concrete_ao", 2D) = "white" {}
		_wood_color("wood_color", 2D) = "white" {}
		_wood_normal("wood_normal", 2D) = "bump" {}
		_WorldUVScale("World UV Scale", Float) = 1
		_WorldUVWoodScale("World UV Wood Scale", Float) = 1
		_WorldUVConcreteScale("World UV Concrete Scale", Float) = 1
		_Metallic("Metallic", Range( 0 , 1)) = 0
		_Smoothness("Smoothness", Range( 0 , 1)) = 0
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
			float3 worldPos;
		};

		uniform sampler2D _concrete_normal;
		uniform float _WorldUVConcreteScale;
		uniform sampler2D _wood_normal;
		uniform float _WorldUVWoodScale;
		uniform sampler2D _concrete_ao;
		uniform float _WorldUVScale;
		uniform sampler2D _wood_color;
		uniform sampler2D _concrete_albedo;
		uniform float _Metallic;
		uniform float _Smoothness;

		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float3 ase_positionWS = i.worldPos;
			float2 appendResult54 = (float2(ase_positionWS.x , ase_positionWS.z));
			float2 temp_output_65_0 = ( appendResult54 * _WorldUVConcreteScale );
			float2 temp_output_64_0 = ( appendResult54 * _WorldUVWoodScale );
			float temp_output_56_0 = saturate( (-1.23 + (tex2D( _concrete_ao, ( appendResult54 * _WorldUVScale ) ).r - 0.0) * (1.0 - -1.23) / (1.0 - 0.0)) );
			float3 lerpResult33 = lerp( UnpackNormal( tex2D( _concrete_normal, temp_output_65_0 ) ) , UnpackNormal( tex2D( _wood_normal, temp_output_64_0 ) ) , temp_output_56_0);
			o.Normal = lerpResult33;
			float4 lerpResult26 = lerp( tex2D( _wood_color, temp_output_64_0 ) , tex2D( _concrete_albedo, temp_output_65_0 ) , temp_output_56_0);
			o.Albedo = lerpResult26.rgb;
			o.Metallic = _Metallic;
			o.Smoothness = _Smoothness;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "AmplifyShaderEditor.MaterialInspector"
}
/*ASEBEGIN
Version=19801
Node;AmplifyShaderEditor.CommentaryNode;59;-1970,398;Inherit;False;724;291;Comment;4;53;54;58;57;World UV;1,1,1,1;0;0
Node;AmplifyShaderEditor.WorldPosInputsNode;53;-1920,448;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DynamicAppendNode;54;-1696,464;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;58;-1616,576;Inherit;False;Property;_WorldUVScale;World UV Scale;7;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;57;-1424,464;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SamplerNode;5;-992,320;Inherit;True;Property;_concrete_ao;concrete_ao;2;0;Create;True;0;0;0;False;0;False;-1;a1e3f180cace4cb48a34c49ea5fb9433;a1e3f180cace4cb48a34c49ea5fb9433;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;66;-1584,224;Inherit;False;Property;_WorldUVWoodScale;World UV Wood Scale;8;0;Create;True;0;0;0;False;0;False;1;0.43;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;67;-1600,320;Inherit;False;Property;_WorldUVConcreteScale;World UV Concrete Scale;9;0;Create;True;0;0;0;False;0;False;1;0.48;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TFHCRemapNode;55;-576,352;Inherit;True;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;-1.23;False;4;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;64;-1239.727,152.2995;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;65;-1229.717,297.4478;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SamplerNode;3;-848,-16;Inherit;True;Property;_concrete_albedo;concrete_albedo;0;0;Create;True;0;0;0;False;0;False;-1;6edfc92f8ed5ddd4e8a4aee7e61480d9;6edfc92f8ed5ddd4e8a4aee7e61480d9;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SaturateNode;56;-288,368;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;8;-816,-240;Inherit;True;Property;_wood_color;wood_color;5;0;Create;True;0;0;0;False;0;False;-1;1f38c6918bacb0f42b7b21c19398688b;1f38c6918bacb0f42b7b21c19398688b;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;4;-768,608;Inherit;True;Property;_concrete_normal;concrete_normal;1;0;Create;True;0;0;0;False;0;False;-1;9a01dc48737143c4e9b56ad46ea48dbd;9a01dc48737143c4e9b56ad46ea48dbd;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;32;-832,816;Inherit;True;Property;_wood_normal;wood_normal;6;0;Create;True;0;0;0;False;0;False;-1;384fb68ec5598df419adc4aa2d7d7b7b;384fb68ec5598df419adc4aa2d7d7b7b;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;50;-2352.006,118.0278;Inherit;False;Constant;_Float1;Float 1;8;0;Create;True;0;0;0;False;0;False;-0.56;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;43;-2480,-240;Inherit;True;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleAddOpNode;48;-2032,-176;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;49;-2016,-64;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;45;-1744,0;Inherit;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;44;-1744,-224;Inherit;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;46;-1472,-144;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;52;-1512.72,124.3483;Inherit;False;Constant;_Float2;Float 2;8;0;Create;True;0;0;0;False;0;False;0.58;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;51;-1360,-32;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RelayNode;47;-1184,-128;Inherit;False;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SamplerNode;6;-736,-528;Inherit;True;Property;_concrete_height;concrete_height;3;0;Create;True;0;0;0;False;0;False;-1;10ae052129c448a42b29e192dfa015f4;10ae052129c448a42b29e192dfa015f4;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;7;-384,1264;Inherit;True;Property;_concrete_roughness;concrete_roughness;4;0;Create;True;0;0;0;False;0;False;-1;619804b690aceb646987cd1913addc96;619804b690aceb646987cd1913addc96;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;33;-32,640;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;26;-128,48;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;68;-32,336;Inherit;False;Property;_Metallic;Metallic;10;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;69;-80,416;Inherit;False;Property;_Smoothness;Smoothness;11;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;320,272;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;tuiles_petit;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;54;0;53;1
WireConnection;54;1;53;3
WireConnection;57;0;54;0
WireConnection;57;1;58;0
WireConnection;5;1;57;0
WireConnection;55;0;5;1
WireConnection;64;0;54;0
WireConnection;64;1;66;0
WireConnection;65;0;54;0
WireConnection;65;1;67;0
WireConnection;3;1;65;0
WireConnection;56;0;55;0
WireConnection;8;1;64;0
WireConnection;4;1;65;0
WireConnection;32;1;64;0
WireConnection;48;0;43;1
WireConnection;48;1;50;0
WireConnection;49;0;43;2
WireConnection;49;1;50;0
WireConnection;45;0;49;0
WireConnection;44;0;48;0
WireConnection;46;0;44;0
WireConnection;46;1;45;0
WireConnection;51;0;46;0
WireConnection;51;1;52;0
WireConnection;47;0;51;0
WireConnection;6;1;47;0
WireConnection;33;0;4;0
WireConnection;33;1;32;0
WireConnection;33;2;56;0
WireConnection;26;0;8;0
WireConnection;26;1;3;0
WireConnection;26;2;56;0
WireConnection;0;0;26;0
WireConnection;0;1;33;0
WireConnection;0;3;68;0
WireConnection;0;4;69;0
ASEEND*/
//CHKSM=D2DBA0E510A7B16681EA44E83899C2735BD22B85