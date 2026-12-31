// irs.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.services.Hid;

/**
 * IrCameraInternalStatus
 */

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsIrCameraInternalStatus")
extern class IrsIrCameraInternalStatus {
    /**
     * Stopped
     */
    @:native("IrsIrCameraInternalStatus_Stopped")
    extern public static var IrsIrCameraInternalStatus_Stopped(default, never):Int;

    /**
     * FirmwareUpdateNeeded
     */
    @:native("IrsIrCameraInternalStatus_FirmwareUpdateNeeded")
    extern public static var IrsIrCameraInternalStatus_FirmwareUpdateNeeded(default, never):Int;

    /**
     * Unknown
     */
    @:native("IrsIrCameraInternalStatus_Unknown2")
    extern public static var IrsIrCameraInternalStatus_Unknown2(default, never):Int;

    /**
     * Unknown
     */
    @:native("IrsIrCameraInternalStatus_Unknown3")
    extern public static var IrsIrCameraInternalStatus_Unknown3(default, never):Int;

    /**
     * Unknown
     */
    @:native("IrsIrCameraInternalStatus_Unknown4")
    extern public static var IrsIrCameraInternalStatus_Unknown4(default, never):Int;

    /**
     * FirmwareVersionRequested
     */
    @:native("IrsIrCameraInternalStatus_FirmwareVersionRequested")
    extern public static var IrsIrCameraInternalStatus_FirmwareVersionRequested(default, never):Int;

    /**
     * FirmwareVersionIsInvalid
     */
    @:native("IrsIrCameraInternalStatus_FirmwareVersionIsInvalid")
    extern public static var IrsIrCameraInternalStatus_FirmwareVersionIsInvalid(default, never):Int;

    /**
     * [4.0.0+] Ready
     */
    @:native("IrsIrCameraInternalStatus_Ready")
    extern public static var IrsIrCameraInternalStatus_Ready(default, never):Int;

    /**
     * [4.0.0+] Setting
     */
    @:native("IrsIrCameraInternalStatus_Setting")
    extern public static var IrsIrCameraInternalStatus_Setting(default, never):Int;
}

/**
 * IrSensorMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsIrSensorMode")
extern class IrsIrSensorMode {
    /**
     * None
     */
    @:native("IrsIrSensorMode_None")
    extern public static var IrsIrSensorMode_None(default, never):Int;

    /**
     * MomentProcessor
     */
    @:native("IrsIrSensorMode_MomentProcessor")
    extern public static var IrsIrSensorMode_MomentProcessor(default, never):Int;

    /**
     * ClusteringProcessor
     */
    @:native("IrsIrSensorMode_ClusteringProcessor")
    extern public static var IrsIrSensorMode_ClusteringProcessor(default, never):Int;

    /**
     * ImageTransferProcessor
     */
    @:native("IrsIrSensorMode_ImageTransferProcessor")
    extern public static var IrsIrSensorMode_ImageTransferProcessor(default, never):Int;

    /**
     * PointingProcessor
     */
    @:native("IrsIrSensorMode_PointingProcessor")
    extern public static var IrsIrSensorMode_PointingProcessor(default, never):Int;

    /**
     * TeraPluginProcessor
     */
    @:native("IrsIrSensorMode_TeraPluginProcessor")
    extern public static var IrsIrSensorMode_TeraPluginProcessor(default, never):Int;

    /**
     * IrLedProcessor (doesn't apply to IrsDeviceFormat::ir_sensor_mode)
     */
    @:native("IrsIrSensorMode_IrLedProcessor")
    extern public static var IrsIrSensorMode_IrLedProcessor(default, never):Int;
}

/**
 * ImageTransferProcessorFormat. IR Sensor image resolution.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsImageTransferProcessorFormat")
extern class IrsImageTransferProcessorFormat {
    /**
     * 320x240
     */
    @:native("IrsImageTransferProcessorFormat_320x240")
    extern public static var IrsImageTransferProcessorFormat_320x240(default, never):Int;

    /**
     * 160x120
     */
    @:native("IrsImageTransferProcessorFormat_160x120")
    extern public static var IrsImageTransferProcessorFormat_160x120(default, never):Int;

    /**
     * 80x60
     */
    @:native("IrsImageTransferProcessorFormat_80x60")
    extern public static var IrsImageTransferProcessorFormat_80x60(default, never):Int;

    /**
     * [4.0.0+] 40x30
     */
    @:native("IrsImageTransferProcessorFormat_40x30")
    extern public static var IrsImageTransferProcessorFormat_40x30(default, never):Int;

    /**
     * [4.0.0+] 20x15
     */
    @:native("IrsImageTransferProcessorFormat_20x15")
    extern public static var IrsImageTransferProcessorFormat_20x15(default, never):Int;
}

/**
 * AdaptiveClusteringMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsAdaptiveClusteringMode")
extern class IrsAdaptiveClusteringMode {
    /**
     * StaticFov
     */
    @:native("IrsAdaptiveClusteringMode_StaticFov")
    extern public static var IrsAdaptiveClusteringMode_StaticFov(default, never):Int;

    /**
     * DynamicFov
     */
    @:native("IrsAdaptiveClusteringMode_DynamicFov")
    extern public static var IrsAdaptiveClusteringMode_DynamicFov(default, never):Int;
}

/**
 * AdaptiveClusteringTargetDistance
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsAdaptiveClusteringTargetDistance")
extern class IrsAdaptiveClusteringTargetDistance {
    /**
     * Near
     */
    @:native("IrsAdaptiveClusteringTargetDistance_Near")
    extern public static var IrsAdaptiveClusteringTargetDistance_Near(default, never):Int;

    /**
     * Middle
     */
    @:native("IrsAdaptiveClusteringTargetDistance_Middle")
    extern public static var IrsAdaptiveClusteringTargetDistance_Middle(default, never):Int;

    /**
     * Far
     */
    @:native("IrsAdaptiveClusteringTargetDistance_Far")
    extern public static var IrsAdaptiveClusteringTargetDistance_Far(default, never):Int;
}

/**
 * HandAnalysisMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsHandAnalysisMode")
extern class IrsHandAnalysisMode {
    /**
     * Silhouette
     */
    @:native("IrsHandAnalysisMode_Silhouette")
    extern public static var IrsHandAnalysisMode_Silhouette(default, never):Int;

    /**
     * Image
     */
    @:native("IrsHandAnalysisMode_Image")
    extern public static var IrsHandAnalysisMode_Image(default, never):Int;

    /**
     * SilhouetteAndImage
     */
    @:native("IrsHandAnalysisMode_SilhouetteAndImage")
    extern public static var IrsHandAnalysisMode_SilhouetteAndImage(default, never):Int;

    /**
     * [4.0.0+] SilhouetteOnly
     */
    @:native("IrsHandAnalysisMode_SilhouetteOnly")
    extern public static var IrsHandAnalysisMode_SilhouetteOnly(default, never):Int;
}

/**
 * PackedMcuVersion
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedMcuVersion")
@:structAccess
extern class IrsPackedMcuVersion {
    /**
     * MajorVersion
     */
    @:native("major_version")
    extern public var major_version:UInt16;

    /**
     * MinorVersion
     */
    @:native("minor_version")
    extern public var minor_version:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedFunctionLevel
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedFunctionLevel")
@:structAccess
extern class IrsPackedFunctionLevel {
    /**
     * IrSensorFunctionLevel
     */
    @:native("ir_sensor_function_level")
    extern public var ir_sensor_function_level:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Rect
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsRect")
@:structAccess
extern class IrsRect {
    /**
     * X
     */
    @:native("x")
    extern public var x:Int16;

    /**
     * Y
     */
    @:native("y")
    extern public var y:Int16;

    /**
     * Width
     */
    @:native("width")
    extern public var width:Int16;

    /**
     * Height
     */
    @:native("height")
    extern public var height:Int16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IrsMomentProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsMomentProcessorConfig")
@:structAccess
extern class IrsMomentProcessorConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt32;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt32;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * WindowOfInterest
     */
    @:native("window_of_interest")
    extern public var window_of_interest:IrsRect;

    /**
     * Preprocess
     */
    @:native("preprocess")
    extern public var preprocess:UInt32;

    /**
     * PreprocessIntensityThreshold
     */
    @:native("preprocess_intensity_threshold")
    extern public var preprocess_intensity_threshold:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedMomentProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedMomentProcessorConfig")
@:structAccess
extern class IrsPackedMomentProcessorConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt8;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt8;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * WindowOfInterest
     */
    @:native("window_of_interest")
    extern public var window_of_interest:IrsRect;

    /**
     * RequiredMcuVersion
     */
    @:native("required_mcu_version")
    extern public var required_mcu_version:IrsPackedMcuVersion;

    /**
     * Preprocess
     */
    @:native("preprocess")
    extern public var preprocess:UInt8;

    /**
     * PreprocessIntensityThreshold
     */
    @:native("preprocess_intensity_threshold")
    extern public var preprocess_intensity_threshold:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ClusteringProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsClusteringProcessorConfig")
@:structAccess
extern class IrsClusteringProcessorConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt32;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt32;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * WindowOfInterest
     */
    @:native("window_of_interest")
    extern public var window_of_interest:IrsRect;

    /**
     * ObjectPixelCountMin
     */
    @:native("object_pixel_count_min")
    extern public var object_pixel_count_min:UInt32;

    /**
     * ObjectPixelCountMax
     */
    @:native("object_pixel_count_max")
    extern public var object_pixel_count_max:UInt32;

    /**
     * ObjectIntensityMin
     */
    @:native("object_intensity_min")
    extern public var object_intensity_min:UInt32;

    /**
     * IsExternalLightFilterEnabled
     */
    @:native("is_external_light_filter_enabled")
    extern public var is_external_light_filter_enabled:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedClusteringProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedClusteringProcessorConfig")
@:structAccess
extern class IrsPackedClusteringProcessorConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt8;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt8;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * WindowOfInterest
     */
    @:native("window_of_interest")
    extern public var window_of_interest:IrsRect;

    /**
     * RequiredMcuVersion
     */
    @:native("required_mcu_version")
    extern public var required_mcu_version:IrsPackedMcuVersion;

    /**
     * ObjectPixelCountMin
     */
    @:native("object_pixel_count_min")
    extern public var object_pixel_count_min:UInt32;

    /**
     * ObjectPixelCountMax
     */
    @:native("object_pixel_count_max")
    extern public var object_pixel_count_max:UInt32;

    /**
     * ObjectIntensityMin
     */
    @:native("object_intensity_min")
    extern public var object_intensity_min:UInt8;

    /**
     * IsExternalLightFilterEnabled
     */
    @:native("is_external_light_filter_enabled")
    extern public var is_external_light_filter_enabled:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ImageTransferProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsImageTransferProcessorConfig")
@:structAccess
extern class IrsImageTransferProcessorConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt32;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt32;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * Reserved.
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;

    /**
     * IrsImageTransferProcessorFormat
     *
     * @see switchLib.services.IrsImageTransferProcessorFormat
     */
    @:native("format")
    extern public var format:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ImageTransferProcessorExConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsImageTransferProcessorExConfig")
@:structAccess
extern class IrsImageTransferProcessorExConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt32;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt32;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * OrigFormat IrsImageTransferProcessorFormat
     *
     * @see switchLib.services.IrsImageTransferProcessorFormat
     */
    @:native("orig_format")
    extern public var orig_format:UInt32;

    /**
     * TrimmingFormat IrsImageTransferProcessorFormat
     *
     * @see switchLib.services.IrsImageTransferProcessorFormat
     */
    @:native("trimming_format")
    extern public var trimming_format:UInt32;

    /**
     * TrimmingStartX
     */
    @:native("trimming_start_x")
    extern public var trimming_start_x:UInt16;

    /**
     * TrimmingStartY
     */
    @:native("trimming_start_y")
    extern public var trimming_start_y:UInt16;

    /**
     * IsExternalLightFilterEnabled
     */
    @:native("is_external_light_filter_enabled")
    extern public var is_external_light_filter_enabled:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedImageTransferProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedImageTransferProcessorConfig")
@:structAccess
extern class IrsPackedImageTransferProcessorConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt8;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt8;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * RequiredMcuVersion
     */
    @:native("required_mcu_version")
    extern public var required_mcu_version:IrsPackedMcuVersion;

    /**
     * IrsImageTransferProcessorFormat
     *
     * @see switchLib.services.IrsImageTransferProcessorFormat
     */
    @:native("format")
    extern public var format:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedImageTransferProcessorExConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedImageTransferProcessorExConfig")
@:structAccess
extern class IrsPackedImageTransferProcessorExConfig {
    /**
     * IR Sensor exposure time in nanoseconds.
     */
    @:native("exposure_time")
    extern public var exposure_time:UInt64;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt8;

    /**
     * IR sensor signal's digital gain.
     */
    @:native("gain")
    extern public var gain:UInt8;

    /**
     * Inverts the colors of the captured image. 0: Normal image, 1: Negative image.
     */
    @:native("is_negative_image_used")
    extern public var is_negative_image_used:UInt8;

    /**
     * RequiredMcuVersion
     */
    @:native("required_mcu_version")
    extern public var required_mcu_version:IrsPackedMcuVersion;

    /**
     * OrigFormat IrsImageTransferProcessorFormat
     *
     * @see switchLib.services.IrsImageTransferProcessorFormat
     */
    @:native("orig_format")
    extern public var orig_format:UInt8;

    /**
     * TrimmingFormat IrsImageTransferProcessorFormat
     *
     * @see switchLib.services.IrsImageTransferProcessorFormat
     */
    @:native("trimming_format")
    extern public var trimming_format:UInt8;

    /**
     * TrimmingStartX
     */
    @:native("trimming_start_x")
    extern public var trimming_start_x:UInt16;

    /**
     * TrimmingStartY
     */
    @:native("trimming_start_y")
    extern public var trimming_start_y:UInt16;

    /**
     * IsExternalLightFilterEnabled
     */
    @:native("is_external_light_filter_enabled")
    extern public var is_external_light_filter_enabled:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ImageTransferProcessorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsImageTransferProcessorState")
@:structAccess
extern class IrsImageTransferProcessorState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:UInt64;

    /**
     * AmbientNoiseLevel
     */
    @:native("ambient_noise_level")
    extern public var ambient_noise_level:UInt32;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedPointingProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedPointingProcessorConfig")
@:structAccess
extern class IrsPackedPointingProcessorConfig {
    /**
     * WindowOfInterest
     */
    @:native("window_of_interest")
    extern public var window_of_interest:IrsRect;

    /**
     * RequiredMcuVersion
     */
    @:native("required_mcu_version")
    extern public var required_mcu_version:IrsPackedMcuVersion;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TeraPluginProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsTeraPluginProcessorConfig")
@:structAccess
extern class IrsTeraPluginProcessorConfig {
    /**
     * Mode
     */
    @:native("mode")
    extern public var mode:UInt8;

    /**
     * [6.0.0+] Unknown
     */
    @:native("unk_x1")
    extern public var unk_x1:UInt8;

    /**
     * [6.0.0+] Unknown
     */
    @:native("unk_x2")
    extern public var unk_x2:UInt8;

    /**
     * [6.0.0+] Unknown
     */
    @:native("unk_x3")
    extern public var unk_x3:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedTeraPluginProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedTeraPluginProcessorConfig")
@:structAccess
extern class IrsPackedTeraPluginProcessorConfig {
    /**
     * RequiredMcuVersion
     */
    @:native("required_mcu_version")
    extern public var required_mcu_version:IrsPackedMcuVersion;

    /**
     * Mode
     */
    @:native("mode")
    extern public var mode:UInt8;

    /**
     * [6.0.0+] This is set to 0x2 | (IrsTeraPluginProcessorConfig::unk_x1 << 7).
     */
    @:native("unk_x5")
    extern public var unk_x5:UInt8;

    /**
     * [6.0.0+] IrsTeraPluginProcessorConfig::unk_x2
     */
    @:native("unk_x6")
    extern public var unk_x6:UInt8;

    /**
     * [6.0.0+] IrsTeraPluginProcessorConfig::unk_x3
     */
    @:native("unk_x7")
    extern public var unk_x7:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * IrLedProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsIrLedProcessorConfig")
@:structAccess
extern class IrsIrLedProcessorConfig {
    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PackedIrLedProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPackedIrLedProcessorConfig")
@:structAccess
extern class IrsPackedIrLedProcessorConfig {
    /**
     * RequiredMcuVersion
     */
    @:native("required_mcu_version")
    extern public var required_mcu_version:IrsPackedMcuVersion;

    /**
     * Controls the IR leds. 0: All leds, 1: Bright group, 2: Dim group, 3: None.
     */
    @:native("light_target")
    extern public var light_target:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AdaptiveClusteringProcessorConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsAdaptiveClusteringProcessorConfig")
@:structAccess
extern class IrsAdaptiveClusteringProcessorConfig {
    /**
     * IrsAdaptiveClusteringMode
     *
     * @see switchLib.services.IrsAdaptiveClusteringMode
     */
    @:native("mode")
    extern public var mode:UInt32;

    /**
     * [6.0.0+] IrsAdaptiveClusteringTargetDistance
     *
     * @see switchLib.services.IrsAdaptiveClusteringTargetDistance
     */
    @:native("target_distance")
    extern public var target_distance:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * HandAnalysisConfig
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsHandAnalysisConfig")
@:structAccess
extern class IrsHandAnalysisConfig {
    /**
     * IrsHandAnalysisMode
     *
     * @see switchLib.services.IrsHandAnalysisMode
     */
    @:native("mode")
    extern public var mode:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MomentStatistic
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsMomentStatistic")
@:structAccess
extern class IrsMomentStatistic {
    /**
     * AverageIntensity
     */
    @:native("average_intensity")
    extern public var average_intensity:Float;

    /**
     * CentroidX
     */
    @:native("centroid_x")
    extern public var centroid_x:Float;

    /**
     * CentroidY
     */
    @:native("centroid_y")
    extern public var centroid_y:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MomentProcessorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsMomentProcessorState")
@:structAccess
extern class IrsMomentProcessorState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:Int64;

    /**
     * TimeStamp
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;

    /**
     * AmbientNoiseLevel
     */
    @:native("ambient_noise_level")
    extern public var ambient_noise_level:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ClusteringData
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsClusteringData")
@:structAccess
extern class IrsClusteringData {
    /**
     * AverageIntensity
     */
    @:native("average_intensity")
    extern public var average_intensity:Float;

    /**
     * CentroidX
     */
    @:native("centroid_x")
    extern public var centroid_x:Float;

    /**
     * CentroidY
     */
    @:native("centroid_y")
    extern public var centroid_y:Float;

    /**
     * PixelCount
     */
    @:native("pixel_count")
    extern public var pixel_count:UInt32;

    /**
     * BoundX
     */
    @:native("bound_x")
    extern public var bound_x:UInt16;

    /**
     * BoundY
     */
    @:native("bound_y")
    extern public var bound_y:UInt16;

    /**
     * BoundtWidth
     */
    @:native("boundt_width")
    extern public var boundt_width:UInt16;

    /**
     * BoundHeight
     */
    @:native("bound_height")
    extern public var bound_height:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ClusteringProcessorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsClusteringProcessorState")
@:structAccess
extern class IrsClusteringProcessorState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:Int64;

    /**
     * TimeStamp
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;

    /**
     * ObjectCount
     */
    @:native("object_count")
    extern public var object_count:UInt8;

    /**
     * AmbientNoiseLevel
     */
    @:native("ambient_noise_level")
    extern public var ambient_noise_level:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PointingProcessorMarkerState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPointingProcessorMarkerState")
@:structAccess
extern class IrsPointingProcessorMarkerState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:Int64;

    /**
     * TimeStamp
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * PointingProcessorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsPointingProcessorState")
@:structAccess
extern class IrsPointingProcessorState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:Int64;

    /**
     * TimeStamp
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;

    /**
     * PointingStatus
     */
    @:native("pointing_status")
    extern public var pointing_status:UInt32;

    /**
     * PositionX
     */
    @:native("position_x")
    extern public var position_x:Float;

    /**
     * PositionY
     */
    @:native("position_y")
    extern public var position_y:Float;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * TeraPluginProcessorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsTeraPluginProcessorState")
@:structAccess
extern class IrsTeraPluginProcessorState {
    /**
     * SamplingNumber
     */
    @:native("sampling_number")
    extern public var sampling_number:Int64;

    /**
     * TimeStamp
     */
    @:native("timestamp")
    extern public var timestamp:UInt64;

    /**
     * AmbientNoiseLevel
     */
    @:native("ambient_noise_level")
    extern public var ambient_noise_level:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * ProcessorState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsProcessorState")
@:structAccess
extern class IrsProcessorState {
    /**
     * Start
     */
    @:native("start")
    extern public var start:Int64;

    /**
     * Count
     */
    @:native("count")
    extern public var count:UInt32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * DeviceFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsDeviceFormat")
@:structAccess
extern class IrsDeviceFormat {
    /**
     * IrsIrCameraStatus
     *
     * @see switchLib.services.IrsIrCameraStatus
     */
    @:native("ir_camera_status")
    extern public var ir_camera_status:UInt32;

    /**
     * IrsIrCameraInternalStatus
     *
     * @see switchLib.services.IrsIrCameraInternalStatus
     */
    @:native("ir_camera_internal_status")
    extern public var ir_camera_internal_status:UInt32;

    /**
     * IrsIrSensorMode
     *
     * @see switchLib.services.IrsIrSensorMode
     */
    @:native("ir_sensor_mode")
    extern public var ir_sensor_mode:UInt32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;

    /**
     * IrsProcessorState
     *
     * @see switchLib.services.IrsProcessorState
     */
    @:native("processor_state")
    extern public var processor_state:IrsProcessorState;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AruidFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsAruidFormat")
@:structAccess
extern class IrsAruidFormat {
    /**
     * IrSensorAruid
     */
    @:native("ir_sensor_aruid")
    extern public var ir_sensor_aruid:UInt64;

    /**
     * IrSensorAruidStatus
     */
    @:native("ir_sensor_aruid_status")
    extern public var ir_sensor_aruid_status:UInt32;

    /**
     * Padding
     */
    @:native("pad")
    extern public var pad:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * StatusManager
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsStatusManager")
@:structAccess
extern class IrsStatusManager {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsImageProcessorStatus")

/**
 * ImageProcessorStatus
 */
extern class IrsImageProcessorStatus {
    /**
     * Stopped
     */
    @:native("IrsImageProcessorStatus_Stopped")
    extern public static var IrsImageProcessorStatus_Stopped(default, never):Int;

    /**
     * Running
     */
    @:native("IrsImageProcessorStatus_Running")
    extern public static var IrsImageProcessorStatus_Running(default, never):Int;
}
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsIrCameraStatus")

/**
 * IrCameraStatus
 */
extern class IrsIrCameraStatus {
    /**
     * Available
     */
    @:native("IrsIrCameraStatus_Available")
    extern public static var IrsIrCameraStatus_Available(default, never):Int;

    /**
     * Unsupported
     */
    @:native("IrsIrCameraStatus_Unsupported")
    extern public static var IrsIrCameraStatus_Unsupported(default, never):Int;

    /**
     * Unconnected
     */
    @:native("IrsIrCameraStatus_Unconnected")
    extern public static var IrsIrCameraStatus_Unconnected(default, never):Int;
}

/**
 * IrCameraHandle
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("IrsIrCameraHandle")
@:structAccess
extern class IrsIrCameraHandle {
    /**
     * PlayerNumber
     */
    @:native("player_number")
    extern public var player_number:UInt8;

    /**
     * DeviceType
     */
    @:native("device_type")
    extern public var device_type:UInt8;

    /**
     * Reserved
     */
    @:native("reserved")
    extern public var reserved:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Irs structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Irs")
extern class Irs {
    /**
     * Initialize irs.
     *
     * @return ResultType
     */
@:native("irsInitialize")
    extern public static function irsInitialize():ResultType;

    /**
     * Exit irs.
     */
@:native("irsExit")
    extern public static function irsExit():Void;

    /**
     * Gets the Service object for the actual irs service session.
     *
     * @return Pointer<Service>
     */
@:native("irsGetServiceSession")
    extern public static function irsGetServiceSession():Pointer<Service>;

    /**
     * Gets the address of the SharedMemory (IrsStatusManager).
     *
     * @see switchLib.services.IrsStatusManager
     *
     * @return Pointer<Void>
     */
@:native("irsGetSharedmemAddr")
    extern public static function irsGetSharedmemAddr():Pointer<Void>;

    /**
     * Gets the IrsIrCameraHandle for the specified controller.
     *
     * @param handle
     * @param id
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsGetIrCameraHandle")
    extern public static function irsGetIrCameraHandle(handle:Pointer<IrsIrCameraHandle>, id:Int):ResultType;

    /**
     * GetIrCameraStatus
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
@:native("irsGetIrCameraStatus")
    extern public static function irsGetIrCameraStatus(handle:IrsIrCameraHandle, out:Pointer<IrsIrCameraStatus>):ResultType;

    /**
     * CheckFirmwareUpdateNecessity
     * When successful where the output flag is set, the user should use
     * hidLaShowControllerFirmwareUpdate.
     * Only available on [4.0.0+].
     *
     * @param handle
     * @param out
     *
     * @see hidLaShowControllerFirmwareUpdate (switch/applets/hid_la.h)
     *
     * @return ResultType
     */
@:native("irsCheckFirmwareUpdateNecessity")
    extern public static function irsCheckFirmwareUpdateNecessity(handle:IrsIrCameraHandle, out:Pointer<Bool>):ResultType;

    /**
     * GetImageProcessorStatus
     * Only available on [4.0.0+].
     *
     * @param handle
     * @param out
     *
     * @return ResultType
     */
@:native("irsGetImageProcessorStatus")
    extern public static function irsGetImageProcessorStatus(handle:IrsIrCameraHandle, out:Pointer<IrsImageProcessorStatus>):ResultType;

    /**
     * Stop the current Processor.
     * irsExit calls this with all IrCameraHandles which were not already used with
     * irsStopImageProcessor.
     *
     * @param handle
     *
     * @see switchLib.services.Irs.irsExit
     * @see switchLib.services.Irs.irsStopImageProcessor
     *
     * @return ResultType
     */
@:native("irsStopImageProcessor")
    extern public static function irsStopImageProcessor(handle:IrsIrCameraHandle):ResultType;

    /**
     * Stop the current Processor, async.
     * Only available on [4.0.0+].
     *
     * @param handle
     *
     * @return ResultType
     */
@:native("irsStopImageProcessorAsync")
    extern public static function irsStopImageProcessorAsync(handle:IrsIrCameraHandle):ResultType;

    /**
     * Run the MomentProcessor.
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunMomentProcessor")
    extern public static function irsRunMomentProcessor(handle:IrsIrCameraHandle, config:ConstPointer<IrsMomentProcessorConfig>):ResultType;

    /**
     * Gets the states for MomentProcessor or IrLedProcessor.
     *
     * The official GetIrLedProcessorState is essentially the same as this, except it uses
     * hard-coded count=1 with output-array on stack, without returning that data. Hence we don't
     * implement a seperate func for that.
     *
     * @param handle IrsIrCameraHandle
     * @param states Output array of IrsMomentProcessorState.
     * @param count Size of the states array in entries. Must be 1-5.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.IrsIrCameraHandle
     * @see switchLib.services.IrsMomentProcessorState
     *
     * @return ResultType
     */
@:native("irsGetMomentProcessorStates")
    extern public static function irsGetMomentProcessorStates(handle:IrsIrCameraHandle, states:Pointer<IrsMomentProcessorState>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Calculates an IrsMomentStatistic from the specified region in the input
     * IrsMomentProcessorState.
     *
     * @param state IrsMomentProcessorState
     * @param rect IrsRect, containing the image width and height.
     * @param region_x Region x, must be 0-5 (clamped to this range otherwise). region_x =
     * image_x/6.
     * @param region_y Region y, must be 0-7 (clamped to this range otherwise). region_y =
     * image_y/8.
     * @param region_width Region width. region_x+region_width must be <=6 (clamped to this range
     * otherwise).
     * @param region_height Region height.  region_y+region_height must be <=8 (clamped to this
     * range otherwise).
     *
     * @see switchLib.services.IrsMomentStatistic
     * @see switchLib.services.IrsMomentProcessorState
     * @see switchLib.services.IrsRect
     *
     * @return IrsMomentStatistic
     */
@:native("irsCalculateMomentRegionStatistic")
    extern public static function irsCalculateMomentRegionStatistic(state:ConstPointer<IrsMomentProcessorState>, rect:IrsRect, region_x:Int32, region_y:Int32, region_width:Int32, region_height:Int32):IrsMomentStatistic;

    /**
     * Run the ClusteringProcessor.
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunClusteringProcessor")
    extern public static function irsRunClusteringProcessor(handle:IrsIrCameraHandle, config:ConstPointer<IrsClusteringProcessorConfig>):ResultType;

    /**
     * Gets the states for ClusteringProcessor.
     *
     * @param handle IrsIrCameraHandle
     * @param states Output array of IrsClusteringProcessorState.
     * @param count Size of the states array in entries. Must be 1-5.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.IrsIrCameraHandle
     * @see switchLib.services.IrsClusteringProcessorState
     *
     * @return ResultType
     */
@:native("irsGetClusteringProcessorStates")
    extern public static function irsGetClusteringProcessorStates(handle:IrsIrCameraHandle, states:Pointer<IrsClusteringProcessorState>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Run the ImageTransferProcessor.
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     * @param size Work-buffer size, must be 0x1000-byte aligned.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunImageTransferProcessor")
    extern public static function irsRunImageTransferProcessor(handle:IrsIrCameraHandle, config:ConstPointer<IrsImageTransferProcessorConfig>, size:SizeT):ResultType;

    /**
     * Run the ImageTransferExProcessor.
     *
     * Only available on [4.0.0+].
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     * @param size Work-buffer size, must be 0x1000-byte aligned.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunImageTransferExProcessor")
    extern public static function irsRunImageTransferExProcessor(handle:IrsIrCameraHandle, config:ConstPointer<IrsImageTransferProcessorExConfig>, size:SizeT):ResultType;

    /**
     * GetImageTransferProcessorState
     *
     * @param handle
     * @param buffer
     * @param size
     * @param state
     *
     * @return ResultType
     */
@:native("irsGetImageTransferProcessorState")
    extern public static function irsGetImageTransferProcessorState(handle:IrsIrCameraHandle, buffer:CppVoid, size:SizeT, state:Pointer<IrsImageTransferProcessorState>):ResultType;

    /**
     * Run the PointingProcessor.
     *
     * @param handle IrsIrCameraHandle
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunPointingProcessor")
    extern public static function irsRunPointingProcessor(handle:IrsIrCameraHandle):ResultType;

    /**
     * Gets the states for PointingProcessor.
     *
     * @param handle IrsIrCameraHandle
     * @param states Output array of IrsPointingProcessorMarkerState.
     * @param count Size of the states array in entries. Must be 1-6.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.IrsIrCameraHandle
     * @see switchLib.services.IrsPointingProcessorMarkerState
     *
     * @return ResultType
     */
@:native("irsGetPointingProcessorMarkerStates")
    extern public static function irsGetPointingProcessorMarkerStates(handle:IrsIrCameraHandle, states:Pointer<IrsPointingProcessorMarkerState>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Gets the states for IrsPointingProcessorState.
     *
     * This uses irsGetPointingProcessorMarkerStates, then converts the output to
     * IrsPointingProcessorState.
     *
     * @param handle IrsIrCameraHandle
     * @param states Output array of IrsPointingProcessorState.
     * @param count Size of the states array in entries. Must be 1-6.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.IrsPointingProcessorState
     * @see switchLib.services.Irs.irsGetPointingProcessorMarkerStates
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsGetPointingProcessorStates")
    extern public static function irsGetPointingProcessorStates(handle:IrsIrCameraHandle, states:Pointer<IrsPointingProcessorState>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Run the TeraPluginProcessor.
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunTeraPluginProcessor")
    extern public static function irsRunTeraPluginProcessor(handle:IrsIrCameraHandle, config:ConstPointer<IrsTeraPluginProcessorConfig>):ResultType;

    /**
     * Gets the states for TeraPluginProcessor, filtered using the input params.
     *
     * @param handle IrsIrCameraHandle
     * @param states Output array of IrsTeraPluginProcessorState.
     * @param count Size of the states array in entries. Must be 1-5.
     * @param sampling_number Minimum value for IrsTeraPluginProcessorState::sampling_number.
     * @param prefix_data Only used when prefix_bitcount is not 0. The first prefix_bitcount bits
     * from prefix_data must match the first prefix_bitcount bits in
     * IrsTeraPluginProcessorState::plugin_data.
     * @param prefix_bitcount Total bits for prefix_data.
     * @param total_out Total output entries.
     *
     * @see switchLib.services.IrsIrCameraHandle
     * @see switchLib.services.IrsTeraPluginProcessorState
     *
     * @return ResultType
     */
@:native("irsGetTeraPluginProcessorStates")
    extern public static function irsGetTeraPluginProcessorStates(handle:IrsIrCameraHandle, states:Pointer<IrsTeraPluginProcessorState>, count:Int32, sampling_number:Int64, prefix_data:UInt32, prefix_bitcount:UInt32, total_out:Pointer<Int32>):ResultType;

    /**
     * Run the IrLedProcessor.
     *
     * Only available on [4.0.0+].
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunIrLedProcessor")
    extern public static function irsRunIrLedProcessor(handle:IrsIrCameraHandle, config:ConstPointer<IrsIrLedProcessorConfig>):ResultType;

    /**
     * Run the AdaptiveClusteringProcessor.
     *
     * Only available on [5.0.0+].
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunAdaptiveClusteringProcessor")
    extern public static function irsRunAdaptiveClusteringProcessor(handle:IrsIrCameraHandle, config:ConstPointer<IrsAdaptiveClusteringProcessorConfig>):ResultType;

    /**
     * Run HandAnalysis.
     *
     * @param handle IrsIrCameraHandle
     * @param config Input config.
     *
     * @see switchLib.services.IrsIrCameraHandle
     *
     * @return ResultType
     */
@:native("irsRunHandAnalysis")
    extern public static function irsRunHandAnalysis(handle:IrsIrCameraHandle, config:ConstPointer<IrsHandAnalysisConfig>):ResultType;

    /**
     * Gets the default configuration for MomentProcessor.
     *
     * @param config
     */
@:native("irsGetMomentProcessorDefaultConfig")
    extern public static function irsGetMomentProcessorDefaultConfig(config:Pointer<IrsMomentProcessorConfig>):Void;

    /**
     * Gets the default configuration for ClusteringProcessor.
     *
     * @param config
     */
@:native("irsGetClusteringProcessorDefaultConfig")
    extern public static function irsGetClusteringProcessorDefaultConfig(config:Pointer<IrsClusteringProcessorConfig>):Void;

    /**
     * Gets the default configuration for ImageTransferProcessor.
     * Defaults are exposure 300us, 8x digital gain, the rest is all-zero. Format is
     * ::IrsImageTransferProcessorFormat_320x240.
     *
     * @param config
     */
@:native("irsGetDefaultImageTransferProcessorConfig")
    extern public static function irsGetDefaultImageTransferProcessorConfig(config:Pointer<IrsImageTransferProcessorConfig>):Void;

    /**
     * Gets the default configuration for ImageTransferProcessorEx.
     * Defaults are exposure 300us, 8x digital gain, the rest is all-zero. OrigFormat/TrimmingFormat
     * are ::IrsImageTransferProcessorFormat_320x240.
     *
     * @param config
     */
@:native("irsGetDefaultImageTransferProcessorExConfig")
    extern public static function irsGetDefaultImageTransferProcessorExConfig(config:Pointer<IrsImageTransferProcessorExConfig>):Void;
}
