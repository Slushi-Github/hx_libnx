// auddev.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.audio.Audio;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class AudDev {
    /**
     * Initialize IAudioDevice.
     *
     * @return ResultType
     */
    @:native("auddevInitialize")
    extern public static function auddevInitialize():ResultType;

    /**
     * Exit IAudioDevice.
     */
    @:native("auddevExit")
    extern public static function auddevExit():Void;

    /**
     * Gets the Service object for IAudioDevice.
     *
     * @return Pointer<Service>
     */
    @:native("auddevGetServiceSession")
    extern public static function auddevGetServiceSession():Pointer<Service>;

    /**
     * @param DeviceNames
     * @param max_names
     * @param total_names
     *
     * @return ResultType
     */
    @:native("auddevListAudioDeviceName")
    extern public static function auddevListAudioDeviceName(DeviceNames:Pointer<AudioDeviceName>, max_names:Int32, total_names:Pointer<Int32>):ResultType;

    /**
     * @param DeviceName
     * @param volume
     *
     * @return ResultType
     */
    @:native("auddevSetAudioDeviceOutputVolume")
    extern public static function auddevSetAudioDeviceOutputVolume(DeviceName:ConstPointer<AudioDeviceName>, volume:Float):ResultType;

    /**
     * @param DeviceName
     * @param volume
     *
     * @return ResultType
     */
    @:native("auddevGetAudioDeviceOutputVolume")
    extern public static function auddevGetAudioDeviceOutputVolume(DeviceName:ConstPointer<AudioDeviceName>, volume:Pointer<Float>):ResultType;

    /**
     * @param DeviceName
     *
     * @return ResultType
     */
    @:native("auddevGetActiveAudioDeviceName")
    extern public static function auddevGetActiveAudioDeviceName(DeviceName:Pointer<AudioDeviceName>):ResultType;
}
