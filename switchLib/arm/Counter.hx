// counter.h

package switchLib.arm;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch/arm/counter.h")
extern class Counter {
    /**
     * Gets the current system tick.
     *
     * @return UInt64 The current system tick.
     */
    @:native("armGetSystemTick")
    extern public static function armGetSystemTick():UInt64;

    /**
     * Converts from CPU ticks unit to nanoseconds.
     *
     * @param ticks Time in ticks.
     *
     * @return UInt64 Time in nanoseconds.
     */
    @:native("armTicksToNs")
    extern public static function armTicksToNs(ticks:UInt64):UInt64;

    /**
     * Gets the system counter-timer frequency
     *
     * @return UInt64 The system counter-timer frequency, in Hz.
     */
    @:native("armGetSystemTickFreq")
    extern public static function armGetSystemTickFreq():UInt64;

    /**
     * Converts from nanoseconds to CPU ticks unit.
     *
     * @param ns Time in nanoseconds.
     *
     * @return UInt64 Time in CPU ticks.
     */
    @:native("armNsToTicks")
    extern public static function armNsToTicks(ns:UInt64):UInt64;
}
