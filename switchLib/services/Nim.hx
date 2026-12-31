// nim.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;

/**
 * SystemUpdateTaskId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NimSystemUpdateTaskId")
@:structAccess
extern class NimSystemUpdateTaskId {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Nim {
    /**
     * Initialize nim.
     *
     * @return ResultType
     */
    @:native("nimInitialize")
    extern public static function nimInitialize():ResultType;

    /**
     * Exit nim.
     */
    @:native("nimExit")
    extern public static function nimExit():Void;

    /**
     * Gets the Service object for the actual nim service session.
     *
     * @return Pointer<Service>
     */
    @:native("nimGetServiceSession")
    extern public static function nimGetServiceSession():Pointer<Service>;

    /**
     * @param out_count
     * @param out_task_ids
     * @param max_task_ids
     *
     * @return ResultType
     */
    @:native("nimListSystemUpdateTask")
    extern public static function nimListSystemUpdateTask(out_count:Pointer<Int32>, out_task_ids:Pointer<NimSystemUpdateTaskId>, max_task_ids:SizeT):ResultType;

    /**
     * @param task_id
     *
     * @return ResultType
     */
    @:native("nimDestroySystemUpdateTask")
    extern public static function nimDestroySystemUpdateTask(task_id:ConstPointer<NimSystemUpdateTaskId>):ResultType;
}
