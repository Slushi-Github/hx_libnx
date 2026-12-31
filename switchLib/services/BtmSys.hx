// btmsys.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.runtime.*;
import switchLib.kernel.*;
import switchLib.services.Btm;
import switchLib.services.BtDrv;

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class BtmSys {
    /**
     * Initialize btm:sys.
     *
     * @return ResultType
     */
    @:native("btmsysInitialize")
    extern public static function btmsysInitialize():ResultType;

    /**
     * Exit btm:sys.
     */
    @:native("btmsysExit")
    extern public static function btmsysExit():Void;

    /**
     * Gets the Service object for the actual btm:sys service session. This object must be closed by
     * the user once finished using cmds with this.
     *
     * @param srv_out
     *
     * @return ResultType
     */
    @:native("btmsysGetServiceSession")
    extern public static function btmsysGetServiceSession(srv_out:Pointer<Service>):ResultType;

    /**
     * Gets the Service object for IBtmSystemCore.
     *
     * @return Pointer<Service>
     */
    @:native("btmsysGetServiceSession_IBtmSystemCore")
    extern public static function btmsysGetServiceSession_IBtmSystemCore():Pointer<Service>;

    /**
     * StartGamepadPairing
     *
     * @return ResultType
     */
    @:native("btmsysStartGamepadPairing")
    extern public static function btmsysStartGamepadPairing():ResultType;

    /**
     * CancelGamepadPairing
     *
     * @return ResultType
     */
    @:native("btmsysCancelGamepadPairing")
    extern public static function btmsysCancelGamepadPairing():ResultType;

    /**
     * ClearGamepadPairingDatabase
     *
     * @return ResultType
     */
    @:native("btmsysClearGamepadPairingDatabase")
    extern public static function btmsysClearGamepadPairingDatabase():ResultType;

    /**
     * GetPairedGamepadCount
     *
     * @param out Output count.
     *
     * @return ResultType
     */
    @:native("btmsysGetPairedGamepadCount")
    extern public static function btmsysGetPairedGamepadCount(out:Pointer<UInt8>):ResultType;

    /**
     * EnableRadio
     *
     * @return ResultType
     */
    @:native("btmsysEnableRadio")
    extern public static function btmsysEnableRadio():ResultType;

    /**
     * DisableRadio
     *
     * @return ResultType
     */
    @:native("btmsysDisableRadio")
    extern public static function btmsysDisableRadio():ResultType;

    /**
     * GetRadioOnOff
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("btmsysGetRadioOnOff")
    extern public static function btmsysGetRadioOnOff(out:Pointer<Bool>):ResultType;

    /**
     * AcquireRadioEvent
     *
     * Only available on [3.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmsysAcquireRadioEvent")
    extern public static function btmsysAcquireRadioEvent(out_event:Pointer<Event>):ResultType;

    /**
     * AcquireGamepadPairingEvent
     *
     * Only available on [3.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmsysAcquireGamepadPairingEvent")
    extern public static function btmsysAcquireGamepadPairingEvent(out_event:Pointer<Event>):ResultType;

    /**
     * IsGamepadPairingStarted
     *
     * Only available on [3.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("btmsysIsGamepadPairingStarted")
    extern public static function btmsysIsGamepadPairingStarted(out:Pointer<Bool>):ResultType;

    /**
     * StartAudioDeviceDiscovery
     *
     * Only available on [13.0.0+].
     *
     * @return ResultType
     */
    @:native("btmsysStartAudioDeviceDiscovery")
    extern public static function btmsysStartAudioDeviceDiscovery():ResultType;

    /**
     * StopAudioDeviceDiscovery
     *
     * Only available on [13.0.0+].
     *
     * @return ResultType
     */
    @:native("btmsysStopAudioDeviceDiscovery")
    extern public static function btmsysStopAudioDeviceDiscovery():ResultType;

    /**
     * IsDiscoveryingAudioDevice
     *
     * Only available on [13.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("btmsysIsDiscoveryingAudioDevice")
    extern public static function btmsysIsDiscoveryingAudioDevice(out:Pointer<Bool>):ResultType;

    /**
     * GetDiscoveredAudioDevice
     *
     * Only available on [13.0.0+].
     *
     * @param out Output array of BtmAudioDevice.
     * @param count Size of the out array in entries. The max is 15.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtmAudioDevice
     *
     * @return ResultType
     */
    @:native("btmsysGetDiscoveredAudioDevice")
    extern public static function btmsysGetDiscoveredAudioDevice(out:Pointer<BtmAudioDevice>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * AcquireAudioDeviceConnectionEvent
     *
     * Only available on [13.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmsysAcquireAudioDeviceConnectionEvent")
    extern public static function btmsysAcquireAudioDeviceConnectionEvent(out_event:Pointer<Event>):ResultType;

    /**
     * ConnectAudioDevice
     *
     * Only available on [13.0.0+].
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmsysConnectAudioDevice")
    extern public static function btmsysConnectAudioDevice(addr:BtdrvAddress):ResultType;

    /**
     * IsConnectingAudioDevice
     *
     * Only available on [13.0.0+].
     *
     * @param out Output flag.
     *
     * @return ResultType
     */
    @:native("btmsysIsConnectingAudioDevice")
    extern public static function btmsysIsConnectingAudioDevice(out:Pointer<Bool>):ResultType;

    /**
     * GetConnectedAudioDevices
     *
     * Only available on [13.0.0+].
     *
     * @param out Output array of BtmAudioDevice.
     * @param count Size of the out array in entries. The max is 8.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtmAudioDevice
     *
     * @return ResultType
     */
    @:native("btmsysGetConnectedAudioDevices")
    extern public static function btmsysGetConnectedAudioDevices(out:Pointer<BtmAudioDevice>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * DisconnectAudioDevice
     *
     * Only available on [13.0.0+].
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmsysDisconnectAudioDevice")
    extern public static function btmsysDisconnectAudioDevice(addr:BtdrvAddress):ResultType;

    /**
     * AcquirePairedAudioDeviceInfoChangedEvent
     *
     * Only available on [13.0.0+].
     *
     * The Event must be closed by the user once finished with it.
     *
     * @param out_event Output Event with autoclear=true.
     *
     * @return ResultType
     */
    @:native("btmsysAcquirePairedAudioDeviceInfoChangedEvent")
    extern public static function btmsysAcquirePairedAudioDeviceInfoChangedEvent(out_event:Pointer<Event>):ResultType;

    /**
     * GetPairedAudioDevices
     *
     * Only available on [13.0.0+].
     *
     * @param out Output array of BtmAudioDevice.
     * @param count Size of the out array in entries. The max is 10.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.BtmAudioDevice
     *
     * @return ResultType
     */
    @:native("btmsysGetPairedAudioDevices")
    extern public static function btmsysGetPairedAudioDevices(out:Pointer<BtmAudioDevice>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * RemoveAudioDevicePairing
     *
     * Only available on [13.0.0+].
     *
     * @param addr BtdrvAddress
     *
     * @see switchLib.services.BtdrvAddress
     *
     * @return ResultType
     */
    @:native("btmsysRemoveAudioDevicePairing")
    extern public static function btmsysRemoveAudioDevicePairing(addr:BtdrvAddress):ResultType;

    /**
     * RequestAudioDeviceConnectionRejection
     *
     * Only available on [13.0.0+].
     *
     * @return ResultType
     */
    @:native("btmsysRequestAudioDeviceConnectionRejection")
    extern public static function btmsysRequestAudioDeviceConnectionRejection():ResultType;

    /**
     * CancelAudioDeviceConnectionRejection
     *
     * Only available on [13.0.0+].
     *
     * @return ResultType
     */
    @:native("btmsysCancelAudioDeviceConnectionRejection")
    extern public static function btmsysCancelAudioDeviceConnectionRejection():ResultType;
}
