package shaders;

import flixel.system.FlxAssets.FlxShader;
import shaders.Shaders.ShaderEffect;

/**
 * Compatibility layer for Cancelled V3 shaders missing from Voiid Chronicles V2 source.
 * Allows all V3 Lua modcharts to load without "shader brokey ... doesnt exist lol" alerts.
 * You can paste the extracted GLSL fragment bodies from extracted_glsl/ into each class.
 */
class BarsEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var effect(default, set):Float = 0;

	public function new() { super(); }
	function set_effect(v:Float):Float { effect = v; return v; }
}

class BloomVerticalEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var effect(default, set):Float = 0;
	public var strength(default, set):Float = 0;

	public function new() { super(); }
	function set_effect(v:Float):Float { effect = v; return v; }
	function set_strength(v:Float):Float { strength = v; return v; }
}

class EchoEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var strength(default, set):Float = 0;

	public function new() { super(); }
	function set_strength(v:Float):Float { strength = v; return v; }
}

class GlitchEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var strength(default, set):Float = 0;

	public function new() { super(); }
	function set_strength(v:Float):Float { strength = v; return v; }
}

class KrakatoaRaymarchEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var x:Float = 0;
	public var y:Float = 0;
	public var z:Float = 0;
	public var tilt:Float = 0;
	public var boxX0:Float = 0;
	public var boxX1:Float = 0;
	public var boxZ0:Float = 0;
	public var boxZ1:Float = 0;
	public var boxAngleY0:Float = 0;
	public var boxAngleZ0:Float = 0;
	public var floorX:Float = 0;
	public var floorY:Float = 0;
	public var floorZ:Float = 0;
	public var sphereX:Float = 0;
	public var sphereY:Float = 0;
	public var sphereZ:Float = 0;
	public var sphereAngleY:Float = 0;
	public var sphereAngleZ:Float = 0;

	public function new() { super(); }
}

class MirrorRepeatWarpEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var zoom:Float = 1;
	public var angle:Float = 0;
	public var x:Float = 0;
	public var y:Float = 0;
	public var warp:Float = 0;

	public function new() { super(); }
}

class MirrorRepeatWarpBackBlendEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var zoom:Float = 1;
	public var blend:Float = 0;

	public function new() { super(); }
}

class PopoEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var speed:Float = 0;
	public var strength:Float = 0;

	public function new() { super(); }
}

class RTXEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var CFred:Float = 0;
	public var CFgreen:Float = 0;
	public var CFblue:Float = 0;
	public var CFfade:Float = 0;

	public function new() { super(); }
}

class RaymarchDepthEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var z:Float = 0;
	public var zoom:Float = 1;
	public var boxDepth:Float = 0;
	public var boxAngleX0:Float = 0;
	public var boxAngleY0:Float = 0;

	public function new() { super(); }
}

class SpeedEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var effect(default, set):Float = 0;

	public function new() { super(); }
	function set_effect(v:Float):Float { effect = v; return v; }
}

class TrailEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var effect(default, set):Float = 0;

	public function new() { super(); }
	function set_effect(v:Float):Float { effect = v; return v; }
}

class VHSEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var effect:Float = 0;
	public var chromaStrength:Float = 0;

	public function new() { super(); }
}

class WiggleEffect extends ShaderEffect
{
	public var shader(default, null):PassthroughShader = new PassthroughShader();
	public var effectType:Int = 0;
	public var waveSpeed:Float = 0;
	public var waveFrequency:Float = 0;
	public var waveAmplitude:Float = 0;

	public function new() { super(); }
}

class PassthroughShader extends FlxShader
{
	@:glFragmentSource('
		#pragma header
		void main()
		{
			gl_FragColor = flixel_texture2D(bitmap, openfl_TextureCoordv);
		}
	')
	public function new()
	{
		super();
	}
}
