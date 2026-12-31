// vi.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;
import switchLib.services.Pl;

/**
 * ViDisplayName structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViDisplayName")
@:structAccess
extern class ViDisplayName {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MemoryInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MemoryInfo")
@:structAccess
extern class MemoryInfo {
    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("addr")
    extern public var addr:UInt64;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt64;

    /**
     * type
     */
    @:native("type")
    extern public var type:UInt32;

    /**
     * attr
     */
    @:native("attr")
    extern public var attr:UInt32;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("perm")
    extern public var perm:UInt32;

    /**
     * ipc_refcount
     */
    @:native("ipc_refcount")
    extern public var ipc_refcount:UInt32;

    /**
     * device_refcount
     */
    @:native("device_refcount")
    extern public var device_refcount:UInt32;

    /**
     * Padding / reserved space.
     */
    @:native("padding")
    extern public var padding:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PhysicalMemoryInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PhysicalMemoryInfo")
@:structAccess
extern class PhysicalMemoryInfo {
    /**
     * physical_address
     */
    @:native("physical_address")
    extern public var physical_address:UInt64;

    /**
     * virtual_address
     */
    @:native("virtual_address")
    extern public var virtual_address:UInt64;

    /**
     * This can be used to move back and forth between Perm_None, Perm_R and Perm_Rw.
     */
    @:native("size")
    extern public var size:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ViServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViServiceType")
extern class ViServiceType {
    @:native("ViServiceType_Default")
    extern public static var ViServiceType_Default(default, never):Int;

    /**
     * ViServiceType Application
     */
    @:native("ViServiceType_Application")
    extern public static var ViServiceType_Application(default, never):Int;

    /**
     * ViServiceType System
     */
    @:native("ViServiceType_System")
    extern public static var ViServiceType_System(default, never):Int;
    @:native("ViServiceType_Manager")
    extern public static var ViServiceType_Manager(default, never):Int;
}

/**
 * Used by viCreateLayer when CreateStrayLayer is used internally.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViLayerFlags")
extern class ViLayerFlags {
    /**
     * ViLayerFlags Default
     */
    @:native("ViLayerFlags_Default")
    extern public static var ViLayerFlags_Default(default, never):Int;
}

/**
 * Used with viSetLayerScalingMode.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViScalingMode")
extern class ViScalingMode {
    /**
     * ViScalingMode None
     */
    @:native("ViScalingMode_None")
    extern public static var ViScalingMode_None(default, never):Int;

    /**
     * ViScalingMode FitToLayer
     */
    @:native("ViScalingMode_FitToLayer")
    extern public static var ViScalingMode_FitToLayer(default, never):Int;

    /**
     * ViScalingMode PreserveAspectRatio
     */
    @:native("ViScalingMode_PreserveAspectRatio")
    extern public static var ViScalingMode_PreserveAspectRatio(default, never):Int;

    /**
     * ViScalingMode Default
     */
    @:native("ViScalingMode_Default")
    extern public static var ViScalingMode_Default(default, never):Int;
}

/**
 * Used with viSetDisplayPowerState.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViPowerState")
extern class ViPowerState {
    /**
     * Screen is off.
     */
    @:native("ViPowerState_Off")
    extern public static var ViPowerState_Off(default, never):Int;

    /**
     * [3.0.0+] Screen is on, but not scanning content.
     */
    @:native("ViPowerState_NotScanning")
    extern public static var ViPowerState_NotScanning(default, never):Int;

    /**
     * [3.0.0+] Screen is on.
     */
    @:native("ViPowerState_On")
    extern public static var ViPowerState_On(default, never):Int;

    /**
     * [1.0.0 - 2.3.0] Screen is on.
     */
    @:native("ViPowerState_On_Deprecated")
    extern public static var ViPowerState_On_Deprecated(default, never):Int;
}

/**
 * Used as argument to many capture functions.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViLayerStack")
extern class ViLayerStack {
    /**
     * Default layer stack, includes all layers.
     */
    @:native("ViLayerStack_Default")
    extern public static var ViLayerStack_Default(default, never):Int;

    /**
     * Includes only layers for the LCD.
     */
    @:native("ViLayerStack_Lcd")
    extern public static var ViLayerStack_Lcd(default, never):Int;

    /**
     * Includes only layers for user screenshots.
     */
    @:native("ViLayerStack_Screenshot")
    extern public static var ViLayerStack_Screenshot(default, never):Int;

    /**
     * Includes only layers for recording videos.
     */
    @:native("ViLayerStack_Recording")
    extern public static var ViLayerStack_Recording(default, never):Int;

    /**
     * Includes only layers for the last applet-transition frame.
     */
    @:native("ViLayerStack_LastFrame")
    extern public static var ViLayerStack_LastFrame(default, never):Int;

    /**
     * Captures some arbitrary layer. This is normally only for am.
     */
    @:native("ViLayerStack_Arbitrary")
    extern public static var ViLayerStack_Arbitrary(default, never):Int;

    /**
     * Captures layers for the current application. This is normally used by creport/debugging
     * tools.
     */
    @:native("ViLayerStack_ApplicationForDebug")
    extern public static var ViLayerStack_ApplicationForDebug(default, never):Int;

    /**
     * Layer stack for the empty display.
     */
    @:native("ViLayerStack_Null")
    extern public static var ViLayerStack_Null(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Vi {
    /**
     * @param service_type
     *
     * @return ResultType
     */
    @:native("viInitialize")
    extern public static function viInitialize(service_type:Int):ResultType;
    @:native("viExit")
    extern public static function viExit():Void;

    /**
     * @return Pointer<Service>
     */
    @:native("viGetSession_IApplicationDisplayService")
    extern public static function viGetSession_IApplicationDisplayService():Pointer<Service>;

    /**
     * @return Pointer<Service>
     */
    @:native("viGetSession_IHOSBinderDriverRelay")
    extern public static function viGetSession_IHOSBinderDriverRelay():Pointer<Service>;

    /**
     * @return Pointer<Service>
     */
    @:native("viGetSession_ISystemDisplayService")
    extern public static function viGetSession_ISystemDisplayService():Pointer<Service>;

    /**
     * @return Pointer<Service>
     */
    @:native("viGetSession_IManagerDisplayService")
    extern public static function viGetSession_IManagerDisplayService():Pointer<Service>;

    /**
     * @return Pointer<Service>
     */
    @:native("viGetSession_IHOSBinderDriverIndirect")
    extern public static function viGetSession_IHOSBinderDriverIndirect():Pointer<Service>;

    /**
     * @param v
     *
     * @return ResultType
     */
    @:native("viSetContentVisibility")
    extern public static function viSetContentVisibility(v:Bool):ResultType;

    /**
     * @param display_name
     * @param display
     *
     * @return ResultType
     */
    @:native("viOpenDisplay")
    extern public static function viOpenDisplay(display_name:ConstCharStar, display:Pointer<ViDisplay>):ResultType;

    /**
     * @param display
     *
     * @return ResultType
     */
    @:native("viCloseDisplay")
    extern public static function viCloseDisplay(display:Pointer<ViDisplay>):ResultType;

    /**
     * @param display
     * @param width
     * @param height
     *
     * @return ResultType
     */
    @:native("viGetDisplayResolution")
    extern public static function viGetDisplayResolution(display:Pointer<ViDisplay>, width:Pointer<Int32>, height:Pointer<Int32>):ResultType;

    /**
     * @param display
     * @param width
     * @param height
     *
     * @return ResultType
     */
    @:native("viGetDisplayLogicalResolution")
    extern public static function viGetDisplayLogicalResolution(display:Pointer<ViDisplay>, width:Pointer<Int32>, height:Pointer<Int32>):ResultType;

    /**
     * Only available on [3.0.0+].
     *
     * @param display
     * @param x
     * @param y
     * @param width
     * @param height
     *
     * @return ResultType
     */
    @:native("viSetDisplayMagnification")
    extern public static function viSetDisplayMagnification(display:Pointer<ViDisplay>, x:Int32, y:Int32, width:Int32, height:Int32):ResultType;

    /**
     * @param display
     * @param event_out
     *
     * @return ResultType
     */
    @:native("viGetDisplayVsyncEvent")
    extern public static function viGetDisplayVsyncEvent(display:Pointer<ViDisplay>, event_out:Pointer<Event>):ResultType;

    /**
     * @param display
     * @param state
     *
     * @return ResultType
     */
    @:native("viSetDisplayPowerState")
    extern public static function viSetDisplayPowerState(display:Pointer<ViDisplay>, state:Int):ResultType;

    /**
     * @param display
     * @param alpha
     *
     * @return ResultType
     */
    @:native("viSetDisplayAlpha")
    extern public static function viSetDisplayAlpha(display:Pointer<ViDisplay>, alpha:Float):ResultType;

    /**
     * @param display
     * @param z
     *
     * @return ResultType
     */
    @:native("viGetZOrderCountMin")
    extern public static function viGetZOrderCountMin(display:Pointer<ViDisplay>, z:Pointer<Int32>):ResultType;

    /**
     * @param display
     * @param z
     *
     * @return ResultType
     */
    @:native("viGetZOrderCountMax")
    extern public static function viGetZOrderCountMax(display:Pointer<ViDisplay>, z:Pointer<Int32>):ResultType;

    /**
     * @param display
     * @param layer
     *
     * @return ResultType
     */
    @:native("viCreateLayer")
    extern public static function viCreateLayer(display:ConstPointer<ViDisplay>, layer:Pointer<ViLayer>):ResultType;

    /**
     * @param display
     * @param layer_flags
     * @param aruid
     * @param layer_id
     *
     * @return ResultType
     */
    @:native("viCreateManagedLayer")
    extern public static function viCreateManagedLayer(display:ConstPointer<ViDisplay>, layer_flags:Int, aruid:UInt64, layer_id:Pointer<UInt64>):ResultType;

    /**
     * @param layer
     * @param width
     * @param height
     *
     * @return ResultType
     */
    @:native("viSetLayerSize")
    extern public static function viSetLayerSize(layer:Pointer<ViLayer>, width:Int32, height:Int32):ResultType;

    /**
     * @param layer
     * @param z
     *
     * @return ResultType
     */
    @:native("viSetLayerZ")
    extern public static function viSetLayerZ(layer:Pointer<ViLayer>, z:Int32):ResultType;

    /**
     * @param layer
     * @param x
     * @param y
     *
     * @return ResultType
     */
    @:native("viSetLayerPosition")
    extern public static function viSetLayerPosition(layer:Pointer<ViLayer>, x:Float, y:Float):ResultType;

    /**
     * @param layer
     *
     * @return ResultType
     */
    @:native("viCloseLayer")
    extern public static function viCloseLayer(layer:Pointer<ViLayer>):ResultType;

    /**
     * @param layer
     *
     * @return ResultType
     */
    @:native("viDestroyManagedLayer")
    extern public static function viDestroyManagedLayer(layer:Pointer<ViLayer>):ResultType;

    /**
     * @param layer
     * @param scaling_mode
     *
     * @return ResultType
     */
    @:native("viSetLayerScalingMode")
    extern public static function viSetLayerScalingMode(layer:Pointer<ViLayer>, scaling_mode:Int):ResultType;

    /**
     * @param buffer
     * @param size
     * @param width
     * @param height
     * @param IndirectLayerConsumerHandle
     * @param out_size
     * @param out_stride
     *
     * @return ResultType
     */
    @:native("viGetIndirectLayerImageMap")
    extern public static function viGetIndirectLayerImageMap(buffer:CppVoid, size:SizeT, width:Int32, height:Int32, IndirectLayerConsumerHandle:UInt64, out_size:Pointer<UInt64>, out_stride:Pointer<UInt64>):ResultType;

    /**
     * @param width
     * @param height
     * @param out_size
     * @param out_alignment
     *
     * @return ResultType
     */
    @:native("viGetIndirectLayerImageRequiredMemoryInfo")
    extern public static function viGetIndirectLayerImageRequiredMemoryInfo(width:Int32, height:Int32, out_size:Pointer<UInt64>, out_alignment:Pointer<UInt64>):ResultType;

    /**
     * @return ResultType
     */
    @:native("viManagerPrepareFatal")
    extern public static function viManagerPrepareFatal():ResultType;

    /**
     * @return ResultType
     */
    @:native("viManagerShowFatal")
    extern public static function viManagerShowFatal():ResultType;

    /**
     * @param x
     * @param y
     * @param end_x
     * @param end_y
     * @param color
     *
     * @return ResultType
     */
    @:native("viManagerDrawFatalRectangle")
    extern public static function viManagerDrawFatalRectangle(x:Int32, y:Int32, end_x:Int32, end_y:Int32, color:ViColorRgba4444):ResultType;

    /**
     * @param out_advance
     * @param x
     * @param y
     * @param utf32_codepoints
     * @param num_codepoints
     * @param scale_x
     * @param scale_y
     * @param font_type
     * @param bg_color
     * @param fg_color
     * @param initial_advance
     *
     * @return ResultType
     */
    @:native("viManagerDrawFatalText32")
    extern public static function viManagerDrawFatalText32(out_advance:Pointer<Int32>, x:Int32, y:Int32, utf32_codepoints:ConstPointer<UInt32>, num_codepoints:SizeT, scale_x:Float, scale_y:Float, font_type:Int, bg_color:ViColorRgba8888, fg_color:ViColorRgba8888, initial_advance:Int32):ResultType;
}

/**
 * ViColorRgba4444 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViColorRgba4444")
@:structAccess
extern class ViColorRgba4444 {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ViColorRgba8888 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViColorRgba8888")
@:structAccess
extern class ViColorRgba8888 {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ViDisplay structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViDisplay")
@:structAccess
extern class ViDisplay {
    /**
     * display_id
     */
    @:native("display_id")
    extern public var display_id:UInt64;

    /**
     * display_name
     */
    @:native("display_name")
    extern public var display_name:ViDisplayName;

    /**
     * initialized
     */
    @:native("initialized")
    extern public var initialized:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ViLayer structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ViLayer")
@:structAccess
extern class ViLayer {
    /**
     * layer_id
     */
    @:native("layer_id")
    extern public var layer_id:UInt64;

    /**
     * igbp_binder_obj_id
     */
    @:native("igbp_binder_obj_id")
    extern public var igbp_binder_obj_id:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
