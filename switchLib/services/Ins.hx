// ins.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.kernel.*;

/**
 * @author averne
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ins {
    /**
     * Initialize ins:r.
     *
     * @return ResultType
     */
    @:native("insrInitialize")
    extern public static function insrInitialize():ResultType;

    /**
     * Exit ins:r.
     */
    @:native("insrExit")
    extern public static function insrExit():Void;

    /**
     * Gets the Service object for the actual ins:r service session.
     *
     * @return Pointer<Service>
     */
    @:native("insrGetServiceSession")
    extern public static function insrGetServiceSession():Pointer<Service>;

    /**
     * Retrieves the last system tick the event corresponding to the ID was signaled at.
     *
     * The tick is only updated once per second at minimum.
     *
     * @param id Ins request ID (should be 0..4).
     * @param tick
     *
     * @return ResultType
     */
    @:native("insrGetLastTick")
    extern public static function insrGetLastTick(id:UInt32, tick:Pointer<UInt64>):ResultType;

    /**
     * Retrieves the event corresponding to the ID.
     *
     * The event is only signaled once per second at minimum.
     *
     * @param id Ins request ID (should be 0..4).
     * @param out
     *
     * @return ResultType
     */
    @:native("insrGetReadableEvent")
    extern public static function insrGetReadableEvent(id:UInt32, out:Pointer<Event>):ResultType;

    /**
     * Initialize ins:s.
     *
     * @return ResultType
     */
    @:native("inssInitialize")
    extern public static function inssInitialize():ResultType;

    /**
     * Exit ins:s.
     */
    @:native("inssExit")
    extern public static function inssExit():Void;

    /**
     * Gets the Service object for the actual ins:s service session.
     *
     * @return Pointer<Service>
     */
    @:native("inssGetServiceSession")
    extern public static function inssGetServiceSession():Pointer<Service>;

    /**
     * Retrieves the event corresponding to the ID.
     *
     * The returned event cannot be waited on, only signaled. Clearing is handled by the service.
     *
     * @param id Ins send ID (should be 0..11).
     * @param out
     *
     * @return ResultType
     */
    @:native("inssGetWritableEvent")
    extern public static function inssGetWritableEvent(id:UInt32, out:Pointer<Event>):ResultType;
}
