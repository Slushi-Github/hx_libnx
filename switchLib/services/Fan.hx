// fan.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * @author Behemoth
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Fan {
    /**
     * Initialize fan.
     *
     * @return ResultType
     */
    @:native("fanInitialize")
    extern public static function fanInitialize():ResultType;

    /**
     * Exit fan.
     */
    @:native("fanExit")
    extern public static function fanExit():Void;

    /**
     * Gets the Service object for the actual fan service session.
     *
     * @return Pointer<Service>
     */
    @:native("fanGetServiceSession")
    extern public static function fanGetServiceSession():Pointer<Service>;

    /**
     * Opens IController session.
     *
     * @param out
     * @param device_code
     *
     * @return ResultType
     */
    @:native("fanOpenController")
    extern public static function fanOpenController(out:Pointer<FanController>, device_code:UInt32):ResultType;

    /**
     * Close IController session.
     *
     * @param controller
     */
    @:native("fanControllerClose")
    extern public static function fanControllerClose(controller:Pointer<FanController>):Void;

    /**
     * Disabling your fan can damage your system.
     *
     * @param controller
     * @param level
     *
     * @return ResultType
     */
    @:native("fanControllerSetRotationSpeedLevel")
    extern public static function fanControllerSetRotationSpeedLevel(controller:Pointer<FanController>, level:Float):ResultType;

    /**
     * @param controller
     * @param level
     *
     * @return ResultType
     */
    @:native("fanControllerGetRotationSpeedLevel")
    extern public static function fanControllerGetRotationSpeedLevel(controller:Pointer<FanController>, level:Pointer<Float>):ResultType;
}

/**
 * FanController structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("FanController")
@:structAccess
extern class FanController {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
