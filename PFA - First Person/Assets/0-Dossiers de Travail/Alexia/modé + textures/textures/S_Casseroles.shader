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
		_tilenoise("tile noise ", Range( 0 , 10)) = 0
		_normal_rust("normal_rust ", Range( 0.1 , 2)) = 0.5060828
		_rustmultiply("rust multiply", Range( 0 , 2)) = 0
		_albedointensity("albedo intensity ", Range( 0 , 1)) = 0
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
		uniform float _normal_rust;
		uniform float _tilenoise;
		uniform sampler2D _metal_1_color;
		uniform float4 _metal_1_color_ST;
		uniform float _albedointensity;
		uniform sampler2D _metal_rust_color;
		uniform float4 _metal_rust_color_ST;
		uniform float _rustmultiply;
		uniform sampler2D _metal_1_metallic;
		uniform float4 _metal_1_metallic_ST;
		uniform sampler2D _metal_rust_metallic;
		uniform float4 _metal_rust_metallic_ST;
		uniform float _smoothness;
		uniform sampler2D _metal_1_ao;
		uniform float4 _metal_1_ao_ST;
		uniform sampler2D _metal_rust_ao;
		uniform float4 _metal_rust_ao_ST;


		float3 mod2D289( float3 x ) { return x - floor( x * ( 1.0 / 289.0 ) ) * 289.0; }

		float2 mod2D289( float2 x ) { return x - floor( x * ( 1.0 / 289.0 ) ) * 289.0; }

		float3 permute( float3 x ) { return mod2D289( ( ( x * 34.0 ) + 1.0 ) * x ); }

		float snoise( float2 v )
		{
			const float4 C = float4( 0.211324865405187, 0.366025403784439, -0.577350269189626, 0.024390243902439 );
			float2 i = floor( v + dot( v, C.yy ) );
			float2 x0 = v - i + dot( i, C.xx );
			float2 i1;
			i1 = ( x0.x > x0.y ) ? float2( 1.0, 0.0 ) : float2( 0.0, 1.0 );
			float4 x12 = x0.xyxy + C.xxzz;
			x12.xy -= i1;
			i = mod2D289( i );
			float3 p = permute( permute( i.y + float3( 0.0, i1.y, 1.0 ) ) + i.x + float3( 0.0, i1.x, 1.0 ) );
			float3 m = max( 0.5 - float3( dot( x0, x0 ), dot( x12.xy, x12.xy ), dot( x12.zw, x12.zw ) ), 0.0 );
			m = m * m;
			m = m * m;
			float3 x = 2.0 * frac( p * C.www ) - 1.0;
			float3 h = abs( x ) - 0.5;
			float3 ox = floor( x + 0.5 );
			float3 a0 = x - ox;
			m *= 1.79284291400159 - 0.85373472095314 * ( a0 * a0 + h * h );
			float3 g;
			g.x = a0.x * x0.x + h.x * x0.y;
			g.yz = a0.yz * x12.xz + h.yz * x12.yw;
			return 130.0 * dot( m, g );
		}


		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 uv_metal_1_normal = i.uv_texcoord * _metal_1_normal_ST.xy + _metal_1_normal_ST.zw;
			float2 uv_metal_rust_normal = i.uv_texcoord * _metal_rust_normal_ST.xy + _metal_rust_normal_ST.zw;
			float simplePerlin2D42 = snoise( i.uv_texcoord*_tilenoise );
			simplePerlin2D42 = simplePerlin2D42*0.5 + 0.5;
			float3 lerpResult34 = lerp( UnpackNormal( tex2D( _metal_1_normal, uv_metal_1_normal ) ) , ( UnpackNormal( tex2D( _metal_rust_normal, uv_metal_rust_normal ) ) / _normal_rust ) , simplePerlin2D42);
			o.Normal = lerpResult34;
			float2 uv_metal_1_color = i.uv_texcoord * _metal_1_color_ST.xy + _metal_1_color_ST.zw;
			float grayscale9 = (tex2D( _metal_1_color, uv_metal_1_color ).rgb.r + tex2D( _metal_1_color, uv_metal_1_color ).rgb.g + tex2D( _metal_1_color, uv_metal_1_color ).rgb.b) / 3;
			float lerpResult57 = lerp( grayscale9 , 0.0 , _albedointensity);
			float4 temp_cast_1 = (lerpResult57).xxxx;
			float2 uv_metal_rust_color = i.uv_texcoord * _metal_rust_color_ST.xy + _metal_rust_color_ST.zw;
			float4 lerpResult27 = lerp( temp_cast_1 , ( tex2D( _metal_rust_color, uv_metal_rust_color ) * _rustmultiply ) , simplePerlin2D42);
			o.Albedo = lerpResult27.rgb;
			float2 uv_metal_1_metallic = i.uv_texcoord * _metal_1_metallic_ST.xy + _metal_1_metallic_ST.zw;
			float2 uv_metal_rust_metallic = i.uv_texcoord * _metal_rust_metallic_ST.xy + _metal_rust_metallic_ST.zw;
			float4 lerpResult35 = lerp( tex2D( _metal_1_metallic, uv_metal_1_metallic ) , tex2D( _metal_rust_metallic, uv_metal_rust_metallic ) , simplePerlin2D42);
			o.Metallic = lerpResult35.r;
			o.Smoothness = _smoothness;
			float2 uv_metal_1_ao = i.uv_texcoord * _metal_1_ao_ST.xy + _metal_1_ao_ST.zw;
			float2 uv_metal_rust_ao = i.uv_texcoord * _metal_rust_ao_ST.xy + _metal_rust_ao_ST.zw;
			float4 lerpResult36 = lerp( tex2D( _metal_1_ao, uv_metal_1_ao ) , tex2D( _metal_rust_ao, uv_metal_rust_ao ) , simplePerlin2D42);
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
Node;AmplifyShaderEditor.TextureCoordinatesNode;41;-1968,-16;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;44;-1968,112;Inherit;False;Property;_tilenoise;tile noise ;12;0;Create;True;0;0;0;False;0;False;0;1.71;0;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-1376,-1456;Inherit;True;Property;_metal_1_color;metal_1_color;0;0;Create;True;0;0;0;False;0;False;-1;1106b4415d5f30d4cad8a8f6dbba3205;36a14e04ab0431140b106ad7e63b9de8;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.NoiseGeneratorNode;42;-1648,-48;Inherit;True;Simplex2D;True;False;2;0;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;28;-1392,-976;Inherit;True;Property;_metal_rust_color;metal_rust_color;6;0;Create;True;0;0;0;False;0;False;-1;4af91e3b5968d7149b2239fbce449b97;4af91e3b5968d7149b2239fbce449b97;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;53;-1264,-752;Inherit;False;Property;_rustmultiply;rust multiply;14;0;Create;True;0;0;0;False;0;False;0;0;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.TFHCGrayscale;9;-1008,-1456;Inherit;True;2;1;0;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;58;-1136,-1056;Inherit;False;Property;_albedointensity;albedo intensity ;16;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;31;-1152,-320;Inherit;True;Property;_metal_rust_normal;metal_rust_normal;10;0;Create;True;0;0;0;False;0;False;-1;649bf6d9534cd1840910fe85cfafb7e7;649bf6d9534cd1840910fe85cfafb7e7;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RangedFloatNode;50;-1152,-96;Inherit;False;Property;_normal_rust;normal_rust ;13;0;Create;True;0;0;0;False;0;False;0.5060828;2;0.1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;47;-1264,-576;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;51;-912,-864;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;57;-752,-1168;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;4;-1072,16;Inherit;True;Property;_metal_1_metallic;metal_1_metallic;3;0;Create;True;0;0;0;False;0;False;-1;bccc2c4b9c720b846960a8d86f0f90d5;bccc2c4b9c720b846960a8d86f0f90d5;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;2;-1040,704;Inherit;True;Property;_metal_1_ao;metal_1_ao;2;0;Create;True;0;0;0;False;0;False;-1;59788ee3068d3c0478c3a4ce08c79e90;59788ee3068d3c0478c3a4ce08c79e90;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;29;-1040,928;Inherit;True;Property;_metal_rust_ao;metal_rust_ao;8;0;Create;True;0;0;0;False;0;False;-1;57ee8ed1c3402a048aea4e5dbd85017c;57ee8ed1c3402a048aea4e5dbd85017c;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.RelayNode;45;-1264,336;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;48;-1280,1168;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RelayNode;46;-1264,-16;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;5;-1104,-512;Inherit;True;Property;_metal_1_normal;metal_1_normal;4;0;Create;True;0;0;0;False;0;False;-1;2b2d9942e0126744ab79667aef1ed623;2b2d9942e0126744ab79667aef1ed623;True;0;True;bump;Auto;True;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;30;-1056,208;Inherit;True;Property;_metal_rust_metallic;metal_rust_metallic;9;0;Create;True;0;0;0;False;0;False;-1;3058fdd177b4e514987acf39ad58e731;3058fdd177b4e514987acf39ad58e731;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SimpleDivideOpNode;49;-816,-224;Inherit;True;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;12;-752,544;Inherit;False;Property;_smoothness;smoothness;5;0;Create;True;0;0;0;False;0;False;0.1402068;0.486;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;32;-1056,496;Inherit;True;Property;_metal_rust_roughness;metal_rust_roughness;11;0;Create;True;0;0;0;False;0;False;-1;80c2675fdac3fc04b9f282c011785528;80c2675fdac3fc04b9f282c011785528;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;34;-512,-160;Inherit;False;3;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.LerpOp;36;-512,1056;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;35;-192,304;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ToggleSwitchNode;54;864,-416;Inherit;False;Property;_ToggleSwitch0;Toggle Switch0;15;0;Create;True;0;0;0;False;0;False;0;True;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;56;352,-512;Inherit;True;Property;_metal_rust_color1;metal_rust_color;7;0;Create;True;0;0;0;False;0;False;-1;4af91e3b5968d7149b2239fbce449b97;4af91e3b5968d7149b2239fbce449b97;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.SamplerNode;55;464,-720;Inherit;True;Property;_metal_1_color1;metal_1_color;1;0;Create;True;0;0;0;False;0;False;-1;1106b4415d5f30d4cad8a8f6dbba3205;1106b4415d5f30d4cad8a8f6dbba3205;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;6;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT3;5
Node;AmplifyShaderEditor.LerpOp;27;-464,-688;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;192,176;Float;False;True;-1;3;AmplifyShaderEditor.MaterialInspector;0;0;Standard;Casseroles;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;1;False;;0;False;;False;17;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;16;FLOAT4;0,0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;42;0;41;0
WireConnection;42;1;44;0
WireConnection;9;0;1;0
WireConnection;47;0;42;0
WireConnection;51;0;28;0
WireConnection;51;1;53;0
WireConnection;57;0;9;0
WireConnection;57;2;58;0
WireConnection;45;0;42;0
WireConnection;48;0;42;0
WireConnection;46;0;42;0
WireConnection;49;0;31;0
WireConnection;49;1;50;0
WireConnection;34;0;5;0
WireConnection;34;1;49;0
WireConnection;34;2;46;0
WireConnection;36;0;2;0
WireConnection;36;1;29;0
WireConnection;36;2;48;0
WireConnection;35;0;4;0
WireConnection;35;1;30;0
WireConnection;35;2;45;0
WireConnection;54;0;55;0
WireConnection;54;1;56;5
WireConnection;27;0;57;0
WireConnection;27;1;51;0
WireConnection;27;2;47;0
WireConnection;0;0;27;0
WireConnection;0;1;34;0
WireConnection;0;3;35;0
WireConnection;0;4;12;0
WireConnection;0;5;36;0
ASEEND*/
//CHKSM=BFF3ECFE3A02F8332656AB9D6661FB591DC5BF75