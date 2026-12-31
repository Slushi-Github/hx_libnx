// btdrv_ids.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * AdType
 */

/**
 * @author ndeadly
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAdType")
extern class BtdrvAdType {
    /**
     * Flags
     */
    @:native("BtdrvAdType_Flags")
    extern public static var BtdrvAdType_Flags(default, never):Int;

    /**
     * Incomplete List of 16-bit Service Class UUIDs
     */
    @:native("BtdrvAdType_ServiceClassUuid16ListIncomplete")
    extern public static var BtdrvAdType_ServiceClassUuid16ListIncomplete(default, never):Int;

    /**
     * Complete List of 16-bit Service Class UUIDs
     */
    @:native("BtdrvAdType_ServiceClassUuid16ListComplete")
    extern public static var BtdrvAdType_ServiceClassUuid16ListComplete(default, never):Int;

    /**
     * Incomplete List of 32-bit Service Class UUIDs
     */
    @:native("BtdrvAdType_ServiceClassUuid32ListIncomplete")
    extern public static var BtdrvAdType_ServiceClassUuid32ListIncomplete(default, never):Int;

    /**
     * Complete List of 32-bit Service Class UUIDs
     */
    @:native("BtdrvAdType_ServiceClassUuid32ListComplete")
    extern public static var BtdrvAdType_ServiceClassUuid32ListComplete(default, never):Int;

    /**
     * Incomplete List of 128-bit Service Class UUIDs
     */
    @:native("BtdrvAdType_ServiceClassUuid128ListIncomplete")
    extern public static var BtdrvAdType_ServiceClassUuid128ListIncomplete(default, never):Int;

    /**
     * Complete List of 128-bit Service Class UUIDs
     */
    @:native("BtdrvAdType_ServiceClassUuid128ListComplete")
    extern public static var BtdrvAdType_ServiceClassUuid128ListComplete(default, never):Int;

    /**
     * Shortened Local Name
     */
    @:native("BtdrvAdType_ShortenedLocalName")
    extern public static var BtdrvAdType_ShortenedLocalName(default, never):Int;

    /**
     * Complete Local Name
     */
    @:native("BtdrvAdType_CompleteLocalName")
    extern public static var BtdrvAdType_CompleteLocalName(default, never):Int;

    /**
     * Tx Power Level
     */
    @:native("BtdrvAdType_TxPowerLevel")
    extern public static var BtdrvAdType_TxPowerLevel(default, never):Int;

    /**
     * Class of Device
     */
    @:native("BtdrvAdType_ClassOfDevice")
    extern public static var BtdrvAdType_ClassOfDevice(default, never):Int;

    /**
     * Simple Pairing Hash C-192
     */
    @:native("BtdrvAdType_SimplePairingHashC192")
    extern public static var BtdrvAdType_SimplePairingHashC192(default, never):Int;

    /**
     * Simple Pairing Randomizer R-192
     */
    @:native("BtdrvAdType_SimplePairingRandomizerR192")
    extern public static var BtdrvAdType_SimplePairingRandomizerR192(default, never):Int;

    /**
     * Device ID
     */
    @:native("BtdrvAdType_DeviceId")
    extern public static var BtdrvAdType_DeviceId(default, never):Int;

    /**
     * Security Manager TK Value
     */
    @:native("BtdrvAdType_SecurityManagerTkValue")
    extern public static var BtdrvAdType_SecurityManagerTkValue(default, never):Int;

    /**
     * Security Manager Out of Band Flags
     */
    @:native("BtdrvAdType_SecurityManagerOutOfBandFlags")
    extern public static var BtdrvAdType_SecurityManagerOutOfBandFlags(default, never):Int;

    /**
     * Peripheral Connection Interval Range
     */
    @:native("BtdrvAdType_PeripheralConnectionIntervalRange")
    extern public static var BtdrvAdType_PeripheralConnectionIntervalRange(default, never):Int;

    /**
     * List of 16-bit Service Solicitation UUIDs
     */
    @:native("BtdrvAdType_ServiceSolicitationUuid16List")
    extern public static var BtdrvAdType_ServiceSolicitationUuid16List(default, never):Int;

    /**
     * List of 128-bit Service Solicitation UUIDs
     */
    @:native("BtdrvAdType_ServiceSolicitationUuid128List")
    extern public static var BtdrvAdType_ServiceSolicitationUuid128List(default, never):Int;

    /**
     * Service Data - 16-bit UUID
     */
    @:native("BtdrvAdType_ServiceDataUuid16")
    extern public static var BtdrvAdType_ServiceDataUuid16(default, never):Int;

    /**
     * Public Target Address
     */
    @:native("BtdrvAdType_PublicTargetAddress")
    extern public static var BtdrvAdType_PublicTargetAddress(default, never):Int;

    /**
     * Random Target Address
     */
    @:native("BtdrvAdType_RandomTargetAddress")
    extern public static var BtdrvAdType_RandomTargetAddress(default, never):Int;

    /**
     * Appearance
     */
    @:native("BtdrvAdType_Appearance")
    extern public static var BtdrvAdType_Appearance(default, never):Int;

    /**
     * Advertising Interval
     */
    @:native("BtdrvAdType_AdvertisingInterval")
    extern public static var BtdrvAdType_AdvertisingInterval(default, never):Int;

    /**
     * LE Bluetooth Device Address
     */
    @:native("BtdrvAdType_LeBluetoothDeviceAddress")
    extern public static var BtdrvAdType_LeBluetoothDeviceAddress(default, never):Int;

    /**
     * LE Role
     */
    @:native("BtdrvAdType_LeRole")
    extern public static var BtdrvAdType_LeRole(default, never):Int;

    /**
     * Simple Pairing Hash C-256
     */
    @:native("BtdrvAdType_SimplePairingHashC256")
    extern public static var BtdrvAdType_SimplePairingHashC256(default, never):Int;

    /**
     * Simple Pairing Randomizer R-256
     */
    @:native("BtdrvAdType_SimplePairingRandomizerR256")
    extern public static var BtdrvAdType_SimplePairingRandomizerR256(default, never):Int;

    /**
     * List of 32-bit Service Solicitation UUIDs
     */
    @:native("BtdrvAdType_ServiceSolicitationUuid32List")
    extern public static var BtdrvAdType_ServiceSolicitationUuid32List(default, never):Int;

    /**
     * Service Data - 32-bit UUID
     */
    @:native("BtdrvAdType_ServiceDataUuid32")
    extern public static var BtdrvAdType_ServiceDataUuid32(default, never):Int;

    /**
     * Service Data - 128-bit UUID
     */
    @:native("BtdrvAdType_ServiceDataUuid128")
    extern public static var BtdrvAdType_ServiceDataUuid128(default, never):Int;

    /**
     * LE Secure Connections Confirmation Value
     */
    @:native("BtdrvAdType_LeSecureConnectionsConfirmationValue")
    extern public static var BtdrvAdType_LeSecureConnectionsConfirmationValue(default, never):Int;

    /**
     * LE Secure Connections Random Value
     */
    @:native("BtdrvAdType_LeSecureConnectionsRandomValue")
    extern public static var BtdrvAdType_LeSecureConnectionsRandomValue(default, never):Int;

    /**
     * URI
     */
    @:native("BtdrvAdType_Uri")
    extern public static var BtdrvAdType_Uri(default, never):Int;

    /**
     * Indoor Positioning
     */
    @:native("BtdrvAdType_IndoorPositioning")
    extern public static var BtdrvAdType_IndoorPositioning(default, never):Int;

    /**
     * Transport Discovery Data
     */
    @:native("BtdrvAdType_TransportDiscoveryData")
    extern public static var BtdrvAdType_TransportDiscoveryData(default, never):Int;

    /**
     * LE Supported Features
     */
    @:native("BtdrvAdType_LeSupportedFeatures")
    extern public static var BtdrvAdType_LeSupportedFeatures(default, never):Int;

    /**
     * Channel Map Update Indication
     */
    @:native("BtdrvAdType_ChannelMapUpdateIndication")
    extern public static var BtdrvAdType_ChannelMapUpdateIndication(default, never):Int;

    /**
     * PB-ADV
     */
    @:native("BtdrvAdType_PbAdv")
    extern public static var BtdrvAdType_PbAdv(default, never):Int;

    /**
     * Mesh Message
     */
    @:native("BtdrvAdType_MeshMessage")
    extern public static var BtdrvAdType_MeshMessage(default, never):Int;

    /**
     * Mesh Beacon
     */
    @:native("BtdrvAdType_MeshBeacon")
    extern public static var BtdrvAdType_MeshBeacon(default, never):Int;

    /**
     * BIGInfo
     */
    @:native("BtdrvAdType_Biginfo")
    extern public static var BtdrvAdType_Biginfo(default, never):Int;

    /**
     * Broadcast_Code
     */
    @:native("BtdrvAdType_BroadcastCode")
    extern public static var BtdrvAdType_BroadcastCode(default, never):Int;

    /**
     * Resolvable Set Identifier
     */
    @:native("BtdrvAdType_ResolvableSetIdentifier")
    extern public static var BtdrvAdType_ResolvableSetIdentifier(default, never):Int;

    /**
     * Advertising Interval - long
     */
    @:native("BtdrvAdType_AdvertisingIntervalLong")
    extern public static var BtdrvAdType_AdvertisingIntervalLong(default, never):Int;

    /**
     * Broadcast_Name
     */
    @:native("BtdrvAdType_BroadcastName")
    extern public static var BtdrvAdType_BroadcastName(default, never):Int;

    /**
     * Encrypted Advertising Data
     */
    @:native("BtdrvAdType_EncryptedAdvertisingData")
    extern public static var BtdrvAdType_EncryptedAdvertisingData(default, never):Int;

    /**
     * Periodic Advertising Response Timing Information
     */
    @:native("BtdrvAdType_PeriodicAdvertisingResponseTimingInformation")
    extern public static var BtdrvAdType_PeriodicAdvertisingResponseTimingInformation(default, never):Int;

    /**
     * Electronic Shelf Label
     */
    @:native("BtdrvAdType_ElectronicShelfLabel")
    extern public static var BtdrvAdType_ElectronicShelfLabel(default, never):Int;

    /**
     * 3D Information Data
     */
    @:native("BtdrvAdType_3DInformationData")
    extern public static var BtdrvAdType_3DInformationData(default, never):Int;

    /**
     * Manufacturer Specific Data
     */
    @:native("BtdrvAdType_ManufacturerSpecificData")
    extern public static var BtdrvAdType_ManufacturerSpecificData(default, never):Int;
}

/**
 * AppearanceCategoryType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAppearanceCategoryType")
extern class BtdrvAppearanceCategoryType {
    /**
     * Unknown
     */
    @:native("BtdrvAppearanceCategoryType_Unknown")
    extern public static var BtdrvAppearanceCategoryType_Unknown(default, never):Int;

    /**
     * Phone
     */
    @:native("BtdrvAppearanceCategoryType_Phone")
    extern public static var BtdrvAppearanceCategoryType_Phone(default, never):Int;

    /**
     * Computer
     */
    @:native("BtdrvAppearanceCategoryType_Computer")
    extern public static var BtdrvAppearanceCategoryType_Computer(default, never):Int;

    /**
     * Watch
     */
    @:native("BtdrvAppearanceCategoryType_Watch")
    extern public static var BtdrvAppearanceCategoryType_Watch(default, never):Int;

    /**
     * Clock
     */
    @:native("BtdrvAppearanceCategoryType_Clock")
    extern public static var BtdrvAppearanceCategoryType_Clock(default, never):Int;

    /**
     * Display
     */
    @:native("BtdrvAppearanceCategoryType_Display")
    extern public static var BtdrvAppearanceCategoryType_Display(default, never):Int;

    /**
     * Remote Control
     */
    @:native("BtdrvAppearanceCategoryType_RemoteControl")
    extern public static var BtdrvAppearanceCategoryType_RemoteControl(default, never):Int;

    /**
     * Eye-glasses
     */
    @:native("BtdrvAppearanceCategoryType_EyeGlasses")
    extern public static var BtdrvAppearanceCategoryType_EyeGlasses(default, never):Int;

    /**
     * Tag
     */
    @:native("BtdrvAppearanceCategoryType_Tag")
    extern public static var BtdrvAppearanceCategoryType_Tag(default, never):Int;

    /**
     * Keyring
     */
    @:native("BtdrvAppearanceCategoryType_Keyring")
    extern public static var BtdrvAppearanceCategoryType_Keyring(default, never):Int;

    /**
     * Media Player
     */
    @:native("BtdrvAppearanceCategoryType_MediaPlayer")
    extern public static var BtdrvAppearanceCategoryType_MediaPlayer(default, never):Int;

    /**
     * Barcode Scanner
     */
    @:native("BtdrvAppearanceCategoryType_BarcodeScanner")
    extern public static var BtdrvAppearanceCategoryType_BarcodeScanner(default, never):Int;

    /**
     * Thermometer
     */
    @:native("BtdrvAppearanceCategoryType_Thermometer")
    extern public static var BtdrvAppearanceCategoryType_Thermometer(default, never):Int;

    /**
     * Heart Rate Sensor
     */
    @:native("BtdrvAppearanceCategoryType_HeartRateSensor")
    extern public static var BtdrvAppearanceCategoryType_HeartRateSensor(default, never):Int;

    /**
     * Blood Pressure
     */
    @:native("BtdrvAppearanceCategoryType_BloodPressure")
    extern public static var BtdrvAppearanceCategoryType_BloodPressure(default, never):Int;

    /**
     * Human Interface Device
     */
    @:native("BtdrvAppearanceCategoryType_HumanInterfaceDevice")
    extern public static var BtdrvAppearanceCategoryType_HumanInterfaceDevice(default, never):Int;

    /**
     * Glucose Meter
     */
    @:native("BtdrvAppearanceCategoryType_GlucoseMeter")
    extern public static var BtdrvAppearanceCategoryType_GlucoseMeter(default, never):Int;

    /**
     * Running Walking Sensor
     */
    @:native("BtdrvAppearanceCategoryType_RunningWalkingSensor")
    extern public static var BtdrvAppearanceCategoryType_RunningWalkingSensor(default, never):Int;

    /**
     * Cycling
     */
    @:native("BtdrvAppearanceCategoryType_Cycling")
    extern public static var BtdrvAppearanceCategoryType_Cycling(default, never):Int;

    /**
     * Control Device
     */
    @:native("BtdrvAppearanceCategoryType_ControlDevice")
    extern public static var BtdrvAppearanceCategoryType_ControlDevice(default, never):Int;

    /**
     * Network Device
     */
    @:native("BtdrvAppearanceCategoryType_NetworkDevice")
    extern public static var BtdrvAppearanceCategoryType_NetworkDevice(default, never):Int;

    /**
     * Sensor
     */
    @:native("BtdrvAppearanceCategoryType_Sensor")
    extern public static var BtdrvAppearanceCategoryType_Sensor(default, never):Int;

    /**
     * Light Fixtures
     */
    @:native("BtdrvAppearanceCategoryType_LightFixtures")
    extern public static var BtdrvAppearanceCategoryType_LightFixtures(default, never):Int;

    /**
     * Fan
     */
    @:native("BtdrvAppearanceCategoryType_Fan")
    extern public static var BtdrvAppearanceCategoryType_Fan(default, never):Int;

    /**
     * HVAC
     */
    @:native("BtdrvAppearanceCategoryType_Hvac")
    extern public static var BtdrvAppearanceCategoryType_Hvac(default, never):Int;

    /**
     * Air Conditioning
     */
    @:native("BtdrvAppearanceCategoryType_AirConditioning")
    extern public static var BtdrvAppearanceCategoryType_AirConditioning(default, never):Int;

    /**
     * Humidifier
     */
    @:native("BtdrvAppearanceCategoryType_Humidifier")
    extern public static var BtdrvAppearanceCategoryType_Humidifier(default, never):Int;

    /**
     * Heating
     */
    @:native("BtdrvAppearanceCategoryType_Heating")
    extern public static var BtdrvAppearanceCategoryType_Heating(default, never):Int;

    /**
     * Access Control
     */
    @:native("BtdrvAppearanceCategoryType_AccessControl")
    extern public static var BtdrvAppearanceCategoryType_AccessControl(default, never):Int;

    /**
     * Motorized Device
     */
    @:native("BtdrvAppearanceCategoryType_MotorizedDevice")
    extern public static var BtdrvAppearanceCategoryType_MotorizedDevice(default, never):Int;

    /**
     * Power Device
     */
    @:native("BtdrvAppearanceCategoryType_PowerDevice")
    extern public static var BtdrvAppearanceCategoryType_PowerDevice(default, never):Int;

    /**
     * Light Source
     */
    @:native("BtdrvAppearanceCategoryType_LightSource")
    extern public static var BtdrvAppearanceCategoryType_LightSource(default, never):Int;

    /**
     * Window Covering
     */
    @:native("BtdrvAppearanceCategoryType_WindowCovering")
    extern public static var BtdrvAppearanceCategoryType_WindowCovering(default, never):Int;

    /**
     * Audio Sink
     */
    @:native("BtdrvAppearanceCategoryType_AudioSink")
    extern public static var BtdrvAppearanceCategoryType_AudioSink(default, never):Int;

    /**
     * Audio Source
     */
    @:native("BtdrvAppearanceCategoryType_AudioSource")
    extern public static var BtdrvAppearanceCategoryType_AudioSource(default, never):Int;

    /**
     * Motorized Vehicle
     */
    @:native("BtdrvAppearanceCategoryType_MotorizedVehicle")
    extern public static var BtdrvAppearanceCategoryType_MotorizedVehicle(default, never):Int;

    /**
     * Domestic Appliance
     */
    @:native("BtdrvAppearanceCategoryType_DomesticAppliance")
    extern public static var BtdrvAppearanceCategoryType_DomesticAppliance(default, never):Int;

    /**
     * Wearable Audio Device
     */
    @:native("BtdrvAppearanceCategoryType_WearableAudioDevice")
    extern public static var BtdrvAppearanceCategoryType_WearableAudioDevice(default, never):Int;

    /**
     * Aircraft
     */
    @:native("BtdrvAppearanceCategoryType_Aircraft")
    extern public static var BtdrvAppearanceCategoryType_Aircraft(default, never):Int;

    /**
     * AV Equipment
     */
    @:native("BtdrvAppearanceCategoryType_AvEquipment")
    extern public static var BtdrvAppearanceCategoryType_AvEquipment(default, never):Int;

    /**
     * Display Equipment
     */
    @:native("BtdrvAppearanceCategoryType_DisplayEquipment")
    extern public static var BtdrvAppearanceCategoryType_DisplayEquipment(default, never):Int;

    /**
     * Hearing aid
     */
    @:native("BtdrvAppearanceCategoryType_HearingAid")
    extern public static var BtdrvAppearanceCategoryType_HearingAid(default, never):Int;

    /**
     * Gaming
     */
    @:native("BtdrvAppearanceCategoryType_Gaming")
    extern public static var BtdrvAppearanceCategoryType_Gaming(default, never):Int;

    /**
     * Pulse Oximeter
     */
    @:native("BtdrvAppearanceCategoryType_PulseOximeter")
    extern public static var BtdrvAppearanceCategoryType_PulseOximeter(default, never):Int;

    /**
     * Weight Scale
     */
    @:native("BtdrvAppearanceCategoryType_WeightScale")
    extern public static var BtdrvAppearanceCategoryType_WeightScale(default, never):Int;

    /**
     * Personal Mobility Device
     */
    @:native("BtdrvAppearanceCategoryType_PersonalMobilityDevice")
    extern public static var BtdrvAppearanceCategoryType_PersonalMobilityDevice(default, never):Int;

    /**
     * Continuous Glucose Monitor
     */
    @:native("BtdrvAppearanceCategoryType_ContinuousGlucoseMonitor")
    extern public static var BtdrvAppearanceCategoryType_ContinuousGlucoseMonitor(default, never):Int;

    /**
     * Insulin Pump
     */
    @:native("BtdrvAppearanceCategoryType_InsulinPump")
    extern public static var BtdrvAppearanceCategoryType_InsulinPump(default, never):Int;

    /**
     * Medication Delivery
     */
    @:native("BtdrvAppearanceCategoryType_MedicationDelivery")
    extern public static var BtdrvAppearanceCategoryType_MedicationDelivery(default, never):Int;

    /**
     * Spirometer
     */
    @:native("BtdrvAppearanceCategoryType_Spirometer")
    extern public static var BtdrvAppearanceCategoryType_Spirometer(default, never):Int;

    /**
     * Outdoor Sports Activity
     */
    @:native("BtdrvAppearanceCategoryType_OutdoorSportsActivity")
    extern public static var BtdrvAppearanceCategoryType_OutdoorSportsActivity(default, never):Int;
}

/**
 * AppearanceType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvAppearanceType")
extern class BtdrvAppearanceType {
    /**
     * Desktop Workstation
     */
    @:native("BtdrvAppearanceType_DesktopWorkstation")
    extern public static var BtdrvAppearanceType_DesktopWorkstation(default, never):Int;

    /**
     * Server-class Computer
     */
    @:native("BtdrvAppearanceType_ServerClassComputer")
    extern public static var BtdrvAppearanceType_ServerClassComputer(default, never):Int;

    /**
     * Laptop
     */
    @:native("BtdrvAppearanceType_Laptop")
    extern public static var BtdrvAppearanceType_Laptop(default, never):Int;

    /**
     * Handheld PC/PDA (clamshell)
     */
    @:native("BtdrvAppearanceType_HandheldPcPdaClamshell")
    extern public static var BtdrvAppearanceType_HandheldPcPdaClamshell(default, never):Int;

    /**
     * Palm-size PC/PDA
     */
    @:native("BtdrvAppearanceType_PalmSizePcPda")
    extern public static var BtdrvAppearanceType_PalmSizePcPda(default, never):Int;

    /**
     * Wearable computer (watch size)
     */
    @:native("BtdrvAppearanceType_WearableComputerWatchSize")
    extern public static var BtdrvAppearanceType_WearableComputerWatchSize(default, never):Int;

    /**
     * Tablet
     */
    @:native("BtdrvAppearanceType_Tablet")
    extern public static var BtdrvAppearanceType_Tablet(default, never):Int;

    /**
     * Docking Station
     */
    @:native("BtdrvAppearanceType_DockingStation")
    extern public static var BtdrvAppearanceType_DockingStation(default, never):Int;

    /**
     * All in One
     */
    @:native("BtdrvAppearanceType_AllInOne")
    extern public static var BtdrvAppearanceType_AllInOne(default, never):Int;

    /**
     * Blade Server
     */
    @:native("BtdrvAppearanceType_BladeServer")
    extern public static var BtdrvAppearanceType_BladeServer(default, never):Int;

    /**
     * Convertible
     */
    @:native("BtdrvAppearanceType_Convertible")
    extern public static var BtdrvAppearanceType_Convertible(default, never):Int;

    /**
     * Detachable
     */
    @:native("BtdrvAppearanceType_Detachable")
    extern public static var BtdrvAppearanceType_Detachable(default, never):Int;

    /**
     * IoT Gateway
     */
    @:native("BtdrvAppearanceType_IotGateway")
    extern public static var BtdrvAppearanceType_IotGateway(default, never):Int;

    /**
     * Mini PC
     */
    @:native("BtdrvAppearanceType_MiniPc")
    extern public static var BtdrvAppearanceType_MiniPc(default, never):Int;

    /**
     * Stick PC
     */
    @:native("BtdrvAppearanceType_StickPc")
    extern public static var BtdrvAppearanceType_StickPc(default, never):Int;

    /**
     * Sports Watch
     */
    @:native("BtdrvAppearanceType_SportsWatch")
    extern public static var BtdrvAppearanceType_SportsWatch(default, never):Int;

    /**
     * Smartwatch
     */
    @:native("BtdrvAppearanceType_Smartwatch")
    extern public static var BtdrvAppearanceType_Smartwatch(default, never):Int;

    /**
     * Ear Thermometer
     */
    @:native("BtdrvAppearanceType_EarThermometer")
    extern public static var BtdrvAppearanceType_EarThermometer(default, never):Int;

    /**
     * Heart Rate Belt
     */
    @:native("BtdrvAppearanceType_HeartRateBelt")
    extern public static var BtdrvAppearanceType_HeartRateBelt(default, never):Int;

    /**
     * Arm Blood Pressure
     */
    @:native("BtdrvAppearanceType_ArmBloodPressure")
    extern public static var BtdrvAppearanceType_ArmBloodPressure(default, never):Int;

    /**
     * Wrist Blood Pressure
     */
    @:native("BtdrvAppearanceType_WristBloodPressure")
    extern public static var BtdrvAppearanceType_WristBloodPressure(default, never):Int;

    /**
     * Keyboard
     */
    @:native("BtdrvAppearanceType_Keyboard")
    extern public static var BtdrvAppearanceType_Keyboard(default, never):Int;

    /**
     * Mouse
     */
    @:native("BtdrvAppearanceType_Mouse")
    extern public static var BtdrvAppearanceType_Mouse(default, never):Int;

    /**
     * Joystick
     */
    @:native("BtdrvAppearanceType_Joystick")
    extern public static var BtdrvAppearanceType_Joystick(default, never):Int;

    /**
     * Gamepad
     */
    @:native("BtdrvAppearanceType_Gamepad")
    extern public static var BtdrvAppearanceType_Gamepad(default, never):Int;

    /**
     * Digitizer Tablet
     */
    @:native("BtdrvAppearanceType_DigitizerTablet")
    extern public static var BtdrvAppearanceType_DigitizerTablet(default, never):Int;

    /**
     * Card Reader
     */
    @:native("BtdrvAppearanceType_CardReader")
    extern public static var BtdrvAppearanceType_CardReader(default, never):Int;

    /**
     * Digital Pen
     */
    @:native("BtdrvAppearanceType_DigitalPen")
    extern public static var BtdrvAppearanceType_DigitalPen(default, never):Int;

    /**
     * Barcode Scanner
     */
    @:native("BtdrvAppearanceType_BarcodeScanner")
    extern public static var BtdrvAppearanceType_BarcodeScanner(default, never):Int;

    /**
     * Touchpad
     */
    @:native("BtdrvAppearanceType_Touchpad")
    extern public static var BtdrvAppearanceType_Touchpad(default, never):Int;

    /**
     * Presentation Remote
     */
    @:native("BtdrvAppearanceType_PresentationRemote")
    extern public static var BtdrvAppearanceType_PresentationRemote(default, never):Int;

    /**
     * In-Shoe Running Walking Sensor
     */
    @:native("BtdrvAppearanceType_InShoeRunningWalkingSensor")
    extern public static var BtdrvAppearanceType_InShoeRunningWalkingSensor(default, never):Int;

    /**
     * On-Shoe Running Walking Sensor
     */
    @:native("BtdrvAppearanceType_OnShoeRunningWalkingSensor")
    extern public static var BtdrvAppearanceType_OnShoeRunningWalkingSensor(default, never):Int;

    /**
     * On-Hip Running Walking Sensor
     */
    @:native("BtdrvAppearanceType_OnHipRunningWalkingSensor")
    extern public static var BtdrvAppearanceType_OnHipRunningWalkingSensor(default, never):Int;

    /**
     * Cycling Computer
     */
    @:native("BtdrvAppearanceType_CyclingComputer")
    extern public static var BtdrvAppearanceType_CyclingComputer(default, never):Int;

    /**
     * Speed Sensor
     */
    @:native("BtdrvAppearanceType_SpeedSensor")
    extern public static var BtdrvAppearanceType_SpeedSensor(default, never):Int;

    /**
     * Cadence Sensor
     */
    @:native("BtdrvAppearanceType_CadenceSensor")
    extern public static var BtdrvAppearanceType_CadenceSensor(default, never):Int;

    /**
     * Power Sensor
     */
    @:native("BtdrvAppearanceType_PowerSensor")
    extern public static var BtdrvAppearanceType_PowerSensor(default, never):Int;

    /**
     * Speed and Cadence Sensor
     */
    @:native("BtdrvAppearanceType_SpeedAndCadenceSensor")
    extern public static var BtdrvAppearanceType_SpeedAndCadenceSensor(default, never):Int;

    /**
     * Switch
     */
    @:native("BtdrvAppearanceType_Switch")
    extern public static var BtdrvAppearanceType_Switch(default, never):Int;

    /**
     * Multi-switch
     */
    @:native("BtdrvAppearanceType_MultiSwitch")
    extern public static var BtdrvAppearanceType_MultiSwitch(default, never):Int;

    /**
     * Button
     */
    @:native("BtdrvAppearanceType_Button")
    extern public static var BtdrvAppearanceType_Button(default, never):Int;

    /**
     * Slider
     */
    @:native("BtdrvAppearanceType_Slider")
    extern public static var BtdrvAppearanceType_Slider(default, never):Int;

    /**
     * Rotary Switch
     */
    @:native("BtdrvAppearanceType_RotarySwitch")
    extern public static var BtdrvAppearanceType_RotarySwitch(default, never):Int;

    /**
     * Touch Panel
     */
    @:native("BtdrvAppearanceType_TouchPanel")
    extern public static var BtdrvAppearanceType_TouchPanel(default, never):Int;

    /**
     * Single Switch
     */
    @:native("BtdrvAppearanceType_SingleSwitch")
    extern public static var BtdrvAppearanceType_SingleSwitch(default, never):Int;

    /**
     * Double Switch
     */
    @:native("BtdrvAppearanceType_DoubleSwitch")
    extern public static var BtdrvAppearanceType_DoubleSwitch(default, never):Int;

    /**
     * Triple Switch
     */
    @:native("BtdrvAppearanceType_TripleSwitch")
    extern public static var BtdrvAppearanceType_TripleSwitch(default, never):Int;

    /**
     * Battery Switch
     */
    @:native("BtdrvAppearanceType_BatterySwitch")
    extern public static var BtdrvAppearanceType_BatterySwitch(default, never):Int;

    /**
     * Energy Harvesting Switch
     */
    @:native("BtdrvAppearanceType_EnergyHarvestingSwitch")
    extern public static var BtdrvAppearanceType_EnergyHarvestingSwitch(default, never):Int;

    /**
     * Push Button
     */
    @:native("BtdrvAppearanceType_PushButton")
    extern public static var BtdrvAppearanceType_PushButton(default, never):Int;

    /**
     * Access Point
     */
    @:native("BtdrvAppearanceType_AccessPoint")
    extern public static var BtdrvAppearanceType_AccessPoint(default, never):Int;

    /**
     * Mesh Device
     */
    @:native("BtdrvAppearanceType_MeshDevice")
    extern public static var BtdrvAppearanceType_MeshDevice(default, never):Int;

    /**
     * Mesh Network Proxy
     */
    @:native("BtdrvAppearanceType_MeshNetworkProxy")
    extern public static var BtdrvAppearanceType_MeshNetworkProxy(default, never):Int;

    /**
     * Motion Sensor
     */
    @:native("BtdrvAppearanceType_MotionSensor")
    extern public static var BtdrvAppearanceType_MotionSensor(default, never):Int;

    /**
     * Air quality Sensor
     */
    @:native("BtdrvAppearanceType_AirQualitySensor")
    extern public static var BtdrvAppearanceType_AirQualitySensor(default, never):Int;

    /**
     * Temperature Sensor
     */
    @:native("BtdrvAppearanceType_TemperatureSensor")
    extern public static var BtdrvAppearanceType_TemperatureSensor(default, never):Int;

    /**
     * Humidity Sensor
     */
    @:native("BtdrvAppearanceType_HumiditySensor")
    extern public static var BtdrvAppearanceType_HumiditySensor(default, never):Int;

    /**
     * Leak Sensor
     */
    @:native("BtdrvAppearanceType_LeakSensor")
    extern public static var BtdrvAppearanceType_LeakSensor(default, never):Int;

    /**
     * Smoke Sensor
     */
    @:native("BtdrvAppearanceType_SmokeSensor")
    extern public static var BtdrvAppearanceType_SmokeSensor(default, never):Int;

    /**
     * Occupancy Sensor
     */
    @:native("BtdrvAppearanceType_OccupancySensor")
    extern public static var BtdrvAppearanceType_OccupancySensor(default, never):Int;

    /**
     * Contact Sensor
     */
    @:native("BtdrvAppearanceType_ContactSensor")
    extern public static var BtdrvAppearanceType_ContactSensor(default, never):Int;

    /**
     * Carbon Monoxide Sensor
     */
    @:native("BtdrvAppearanceType_CarbonMonoxideSensor")
    extern public static var BtdrvAppearanceType_CarbonMonoxideSensor(default, never):Int;

    /**
     * Carbon Dioxide Sensor
     */
    @:native("BtdrvAppearanceType_CarbonDioxideSensor")
    extern public static var BtdrvAppearanceType_CarbonDioxideSensor(default, never):Int;

    /**
     * Ambient Light Sensor
     */
    @:native("BtdrvAppearanceType_AmbientLightSensor")
    extern public static var BtdrvAppearanceType_AmbientLightSensor(default, never):Int;

    /**
     * Energy Sensor
     */
    @:native("BtdrvAppearanceType_EnergySensor")
    extern public static var BtdrvAppearanceType_EnergySensor(default, never):Int;

    /**
     * Color Light Sensor
     */
    @:native("BtdrvAppearanceType_ColorLightSensor")
    extern public static var BtdrvAppearanceType_ColorLightSensor(default, never):Int;

    /**
     * Rain Sensor
     */
    @:native("BtdrvAppearanceType_RainSensor")
    extern public static var BtdrvAppearanceType_RainSensor(default, never):Int;

    /**
     * Fire Sensor
     */
    @:native("BtdrvAppearanceType_FireSensor")
    extern public static var BtdrvAppearanceType_FireSensor(default, never):Int;

    /**
     * Wind Sensor
     */
    @:native("BtdrvAppearanceType_WindSensor")
    extern public static var BtdrvAppearanceType_WindSensor(default, never):Int;

    /**
     * Proximity Sensor
     */
    @:native("BtdrvAppearanceType_ProximitySensor")
    extern public static var BtdrvAppearanceType_ProximitySensor(default, never):Int;

    /**
     * Multi-Sensor
     */
    @:native("BtdrvAppearanceType_MultiSensor")
    extern public static var BtdrvAppearanceType_MultiSensor(default, never):Int;

    /**
     * Flush Mounted Sensor
     */
    @:native("BtdrvAppearanceType_FlushMountedSensor")
    extern public static var BtdrvAppearanceType_FlushMountedSensor(default, never):Int;

    /**
     * Ceiling Mounted Sensor
     */
    @:native("BtdrvAppearanceType_CeilingMountedSensor")
    extern public static var BtdrvAppearanceType_CeilingMountedSensor(default, never):Int;

    /**
     * Wall Mounted Sensor
     */
    @:native("BtdrvAppearanceType_WallMountedSensor")
    extern public static var BtdrvAppearanceType_WallMountedSensor(default, never):Int;

    /**
     * Multisensor
     */
    @:native("BtdrvAppearanceType_Multisensor")
    extern public static var BtdrvAppearanceType_Multisensor(default, never):Int;

    /**
     * Energy Meter
     */
    @:native("BtdrvAppearanceType_EnergyMeter")
    extern public static var BtdrvAppearanceType_EnergyMeter(default, never):Int;

    /**
     * Flame Detector
     */
    @:native("BtdrvAppearanceType_FlameDetector")
    extern public static var BtdrvAppearanceType_FlameDetector(default, never):Int;

    /**
     * Vehicle Tire Pressure Sensor
     */
    @:native("BtdrvAppearanceType_VehicleTirePressureSensor")
    extern public static var BtdrvAppearanceType_VehicleTirePressureSensor(default, never):Int;

    /**
     * Wall Light
     */
    @:native("BtdrvAppearanceType_WallLight")
    extern public static var BtdrvAppearanceType_WallLight(default, never):Int;

    /**
     * Ceiling Light
     */
    @:native("BtdrvAppearanceType_CeilingLight")
    extern public static var BtdrvAppearanceType_CeilingLight(default, never):Int;

    /**
     * Floor Light
     */
    @:native("BtdrvAppearanceType_FloorLight")
    extern public static var BtdrvAppearanceType_FloorLight(default, never):Int;

    /**
     * Cabinet Light
     */
    @:native("BtdrvAppearanceType_CabinetLight")
    extern public static var BtdrvAppearanceType_CabinetLight(default, never):Int;

    /**
     * Desk Light
     */
    @:native("BtdrvAppearanceType_DeskLight")
    extern public static var BtdrvAppearanceType_DeskLight(default, never):Int;

    /**
     * Troffer Light
     */
    @:native("BtdrvAppearanceType_TrofferLight")
    extern public static var BtdrvAppearanceType_TrofferLight(default, never):Int;

    /**
     * Pendant Light
     */
    @:native("BtdrvAppearanceType_PendantLight")
    extern public static var BtdrvAppearanceType_PendantLight(default, never):Int;

    /**
     * In-ground Light
     */
    @:native("BtdrvAppearanceType_InGroundLight")
    extern public static var BtdrvAppearanceType_InGroundLight(default, never):Int;

    /**
     * Flood Light
     */
    @:native("BtdrvAppearanceType_FloodLight")
    extern public static var BtdrvAppearanceType_FloodLight(default, never):Int;

    /**
     * Underwater Light
     */
    @:native("BtdrvAppearanceType_UnderwaterLight")
    extern public static var BtdrvAppearanceType_UnderwaterLight(default, never):Int;

    /**
     * Bollard with Light
     */
    @:native("BtdrvAppearanceType_BollardWithLight")
    extern public static var BtdrvAppearanceType_BollardWithLight(default, never):Int;

    /**
     * Pathway Light
     */
    @:native("BtdrvAppearanceType_PathwayLight")
    extern public static var BtdrvAppearanceType_PathwayLight(default, never):Int;

    /**
     * Garden Light
     */
    @:native("BtdrvAppearanceType_GardenLight")
    extern public static var BtdrvAppearanceType_GardenLight(default, never):Int;

    /**
     * Pole-top Light
     */
    @:native("BtdrvAppearanceType_PoleTopLight")
    extern public static var BtdrvAppearanceType_PoleTopLight(default, never):Int;

    /**
     * Spotlight
     */
    @:native("BtdrvAppearanceType_Spotlight")
    extern public static var BtdrvAppearanceType_Spotlight(default, never):Int;

    /**
     * Linear Light
     */
    @:native("BtdrvAppearanceType_LinearLight")
    extern public static var BtdrvAppearanceType_LinearLight(default, never):Int;

    /**
     * Street Light
     */
    @:native("BtdrvAppearanceType_StreetLight")
    extern public static var BtdrvAppearanceType_StreetLight(default, never):Int;

    /**
     * Shelves Light
     */
    @:native("BtdrvAppearanceType_ShelvesLight")
    extern public static var BtdrvAppearanceType_ShelvesLight(default, never):Int;

    /**
     * Bay Light
     */
    @:native("BtdrvAppearanceType_BayLight")
    extern public static var BtdrvAppearanceType_BayLight(default, never):Int;

    /**
     * Emergency Exit Light
     */
    @:native("BtdrvAppearanceType_EmergencyExitLight")
    extern public static var BtdrvAppearanceType_EmergencyExitLight(default, never):Int;

    /**
     * Light Controller
     */
    @:native("BtdrvAppearanceType_LightController")
    extern public static var BtdrvAppearanceType_LightController(default, never):Int;

    /**
     * Light Driver
     */
    @:native("BtdrvAppearanceType_LightDriver")
    extern public static var BtdrvAppearanceType_LightDriver(default, never):Int;

    /**
     * Bulb
     */
    @:native("BtdrvAppearanceType_Bulb")
    extern public static var BtdrvAppearanceType_Bulb(default, never):Int;

    /**
     * Low-bay Light
     */
    @:native("BtdrvAppearanceType_LowBayLight")
    extern public static var BtdrvAppearanceType_LowBayLight(default, never):Int;

    /**
     * High-bay Light
     */
    @:native("BtdrvAppearanceType_HighBayLight")
    extern public static var BtdrvAppearanceType_HighBayLight(default, never):Int;

    /**
     * Ceiling Fan
     */
    @:native("BtdrvAppearanceType_CeilingFan")
    extern public static var BtdrvAppearanceType_CeilingFan(default, never):Int;

    /**
     * Axial Fan
     */
    @:native("BtdrvAppearanceType_AxialFan")
    extern public static var BtdrvAppearanceType_AxialFan(default, never):Int;

    /**
     * Exhaust Fan
     */
    @:native("BtdrvAppearanceType_ExhaustFan")
    extern public static var BtdrvAppearanceType_ExhaustFan(default, never):Int;

    /**
     * Pedestal Fan
     */
    @:native("BtdrvAppearanceType_PedestalFan")
    extern public static var BtdrvAppearanceType_PedestalFan(default, never):Int;

    /**
     * Desk Fan
     */
    @:native("BtdrvAppearanceType_DeskFan")
    extern public static var BtdrvAppearanceType_DeskFan(default, never):Int;

    /**
     * Wall Fan
     */
    @:native("BtdrvAppearanceType_WallFan")
    extern public static var BtdrvAppearanceType_WallFan(default, never):Int;

    /**
     * Thermostat
     */
    @:native("BtdrvAppearanceType_Thermostat")
    extern public static var BtdrvAppearanceType_Thermostat(default, never):Int;

    /**
     * Humidifier
     */
    @:native("BtdrvAppearanceType_Humidifier")
    extern public static var BtdrvAppearanceType_Humidifier(default, never):Int;

    /**
     * De-humidifier
     */
    @:native("BtdrvAppearanceType_DeHumidifier")
    extern public static var BtdrvAppearanceType_DeHumidifier(default, never):Int;

    /**
     * Heater
     */
    @:native("BtdrvAppearanceType_Heater")
    extern public static var BtdrvAppearanceType_Heater(default, never):Int;

    /**
     * HVAC Radiator
     */
    @:native("BtdrvAppearanceType_HvacRadiator")
    extern public static var BtdrvAppearanceType_HvacRadiator(default, never):Int;

    /**
     * HVAC Boiler
     */
    @:native("BtdrvAppearanceType_HvacBoiler")
    extern public static var BtdrvAppearanceType_HvacBoiler(default, never):Int;

    /**
     * HVAC Heat Pump
     */
    @:native("BtdrvAppearanceType_HvacHeatPump")
    extern public static var BtdrvAppearanceType_HvacHeatPump(default, never):Int;

    /**
     * HVAC Infrared Heater
     */
    @:native("BtdrvAppearanceType_HvacInfraredHeater")
    extern public static var BtdrvAppearanceType_HvacInfraredHeater(default, never):Int;

    /**
     * HVAC Radiant Panel Heater
     */
    @:native("BtdrvAppearanceType_HvacRadiantPanelHeater")
    extern public static var BtdrvAppearanceType_HvacRadiantPanelHeater(default, never):Int;

    /**
     * HVAC Fan Heater
     */
    @:native("BtdrvAppearanceType_HvacFanHeater")
    extern public static var BtdrvAppearanceType_HvacFanHeater(default, never):Int;

    /**
     * HVAC Air Curtain
     */
    @:native("BtdrvAppearanceType_HvacAirCurtain")
    extern public static var BtdrvAppearanceType_HvacAirCurtain(default, never):Int;

    /**
     * Heating Radiator
     */
    @:native("BtdrvAppearanceType_HeatingRadiator")
    extern public static var BtdrvAppearanceType_HeatingRadiator(default, never):Int;

    /**
     * Heating Boiler
     */
    @:native("BtdrvAppearanceType_HeatingBoiler")
    extern public static var BtdrvAppearanceType_HeatingBoiler(default, never):Int;

    /**
     * Heating Heat Pump
     */
    @:native("BtdrvAppearanceType_HeatingHeatPump")
    extern public static var BtdrvAppearanceType_HeatingHeatPump(default, never):Int;

    /**
     * Heating Infrared Heater
     */
    @:native("BtdrvAppearanceType_HeatingInfraredHeater")
    extern public static var BtdrvAppearanceType_HeatingInfraredHeater(default, never):Int;

    /**
     * Heating Radiant Panel Heater
     */
    @:native("BtdrvAppearanceType_HeatingRadiantPanelHeater")
    extern public static var BtdrvAppearanceType_HeatingRadiantPanelHeater(default, never):Int;

    /**
     * Heating Fan Heater
     */
    @:native("BtdrvAppearanceType_HeatingFanHeater")
    extern public static var BtdrvAppearanceType_HeatingFanHeater(default, never):Int;

    /**
     * Heating Air Curtain
     */
    @:native("BtdrvAppearanceType_HeatingAirCurtain")
    extern public static var BtdrvAppearanceType_HeatingAirCurtain(default, never):Int;

    /**
     * Access Door
     */
    @:native("BtdrvAppearanceType_AccessDoor")
    extern public static var BtdrvAppearanceType_AccessDoor(default, never):Int;

    /**
     * Garage Door
     */
    @:native("BtdrvAppearanceType_GarageDoor")
    extern public static var BtdrvAppearanceType_GarageDoor(default, never):Int;

    /**
     * Emergency Exit Door
     */
    @:native("BtdrvAppearanceType_EmergencyExitDoor")
    extern public static var BtdrvAppearanceType_EmergencyExitDoor(default, never):Int;

    /**
     * Access Lock
     */
    @:native("BtdrvAppearanceType_AccessLock")
    extern public static var BtdrvAppearanceType_AccessLock(default, never):Int;

    /**
     * Elevator
     */
    @:native("BtdrvAppearanceType_Elevator")
    extern public static var BtdrvAppearanceType_Elevator(default, never):Int;

    /**
     * Window
     */
    @:native("BtdrvAppearanceType_Window")
    extern public static var BtdrvAppearanceType_Window(default, never):Int;

    /**
     * Entrance Gate
     */
    @:native("BtdrvAppearanceType_EntranceGate")
    extern public static var BtdrvAppearanceType_EntranceGate(default, never):Int;

    /**
     * Door Lock
     */
    @:native("BtdrvAppearanceType_DoorLock")
    extern public static var BtdrvAppearanceType_DoorLock(default, never):Int;

    /**
     * Locker
     */
    @:native("BtdrvAppearanceType_Locker")
    extern public static var BtdrvAppearanceType_Locker(default, never):Int;

    /**
     * Motorized Gate
     */
    @:native("BtdrvAppearanceType_MotorizedGate")
    extern public static var BtdrvAppearanceType_MotorizedGate(default, never):Int;

    /**
     * Awning
     */
    @:native("BtdrvAppearanceType_Awning")
    extern public static var BtdrvAppearanceType_Awning(default, never):Int;

    /**
     * Blinds or Shades
     */
    @:native("BtdrvAppearanceType_BlindsOrShades")
    extern public static var BtdrvAppearanceType_BlindsOrShades(default, never):Int;

    /**
     * Curtains
     */
    @:native("BtdrvAppearanceType_Curtains")
    extern public static var BtdrvAppearanceType_Curtains(default, never):Int;

    /**
     * Screen
     */
    @:native("BtdrvAppearanceType_Screen")
    extern public static var BtdrvAppearanceType_Screen(default, never):Int;

    /**
     * Power Outlet
     */
    @:native("BtdrvAppearanceType_PowerOutlet")
    extern public static var BtdrvAppearanceType_PowerOutlet(default, never):Int;

    /**
     * Power Strip
     */
    @:native("BtdrvAppearanceType_PowerStrip")
    extern public static var BtdrvAppearanceType_PowerStrip(default, never):Int;

    /**
     * Plug
     */
    @:native("BtdrvAppearanceType_Plug")
    extern public static var BtdrvAppearanceType_Plug(default, never):Int;

    /**
     * Power Supply
     */
    @:native("BtdrvAppearanceType_PowerSupply")
    extern public static var BtdrvAppearanceType_PowerSupply(default, never):Int;

    /**
     * LED Driver
     */
    @:native("BtdrvAppearanceType_LedDriver")
    extern public static var BtdrvAppearanceType_LedDriver(default, never):Int;

    /**
     * Fluorescent Lamp Gear
     */
    @:native("BtdrvAppearanceType_FluorescentLampGear")
    extern public static var BtdrvAppearanceType_FluorescentLampGear(default, never):Int;

    /**
     * HID Lamp Gear
     */
    @:native("BtdrvAppearanceType_HidLampGear")
    extern public static var BtdrvAppearanceType_HidLampGear(default, never):Int;

    /**
     * Charge Case
     */
    @:native("BtdrvAppearanceType_ChargeCase")
    extern public static var BtdrvAppearanceType_ChargeCase(default, never):Int;

    /**
     * Power Bank
     */
    @:native("BtdrvAppearanceType_PowerBank")
    extern public static var BtdrvAppearanceType_PowerBank(default, never):Int;

    /**
     * Incandescent Light Bulb
     */
    @:native("BtdrvAppearanceType_IncandescentLightBulb")
    extern public static var BtdrvAppearanceType_IncandescentLightBulb(default, never):Int;

    /**
     * LED Lamp
     */
    @:native("BtdrvAppearanceType_LedLamp")
    extern public static var BtdrvAppearanceType_LedLamp(default, never):Int;

    /**
     * HID Lamp
     */
    @:native("BtdrvAppearanceType_HidLamp")
    extern public static var BtdrvAppearanceType_HidLamp(default, never):Int;

    /**
     * Fluorescent Lamp
     */
    @:native("BtdrvAppearanceType_FluorescentLamp")
    extern public static var BtdrvAppearanceType_FluorescentLamp(default, never):Int;

    /**
     * LED Array
     */
    @:native("BtdrvAppearanceType_LedArray")
    extern public static var BtdrvAppearanceType_LedArray(default, never):Int;

    /**
     * Multi-Color LED Array
     */
    @:native("BtdrvAppearanceType_MultiColorLedArray")
    extern public static var BtdrvAppearanceType_MultiColorLedArray(default, never):Int;

    /**
     * Low voltage halogen
     */
    @:native("BtdrvAppearanceType_LowVoltageHalogen")
    extern public static var BtdrvAppearanceType_LowVoltageHalogen(default, never):Int;

    /**
     * Organic light emitting diode (OLED)
     */
    @:native("BtdrvAppearanceType_OrganicLightEmittingDiodeOled")
    extern public static var BtdrvAppearanceType_OrganicLightEmittingDiodeOled(default, never):Int;

    /**
     * Window Shades
     */
    @:native("BtdrvAppearanceType_WindowShades")
    extern public static var BtdrvAppearanceType_WindowShades(default, never):Int;

    /**
     * Window Blinds
     */
    @:native("BtdrvAppearanceType_WindowBlinds")
    extern public static var BtdrvAppearanceType_WindowBlinds(default, never):Int;

    /**
     * Window Awning
     */
    @:native("BtdrvAppearanceType_WindowAwning")
    extern public static var BtdrvAppearanceType_WindowAwning(default, never):Int;

    /**
     * Window Curtain
     */
    @:native("BtdrvAppearanceType_WindowCurtain")
    extern public static var BtdrvAppearanceType_WindowCurtain(default, never):Int;

    /**
     * Exterior Shutter
     */
    @:native("BtdrvAppearanceType_ExteriorShutter")
    extern public static var BtdrvAppearanceType_ExteriorShutter(default, never):Int;

    /**
     * Exterior Screen
     */
    @:native("BtdrvAppearanceType_ExteriorScreen")
    extern public static var BtdrvAppearanceType_ExteriorScreen(default, never):Int;

    /**
     * Standalone Speaker
     */
    @:native("BtdrvAppearanceType_StandaloneSpeaker")
    extern public static var BtdrvAppearanceType_StandaloneSpeaker(default, never):Int;

    /**
     * Soundbar
     */
    @:native("BtdrvAppearanceType_Soundbar")
    extern public static var BtdrvAppearanceType_Soundbar(default, never):Int;

    /**
     * Bookshelf Speaker
     */
    @:native("BtdrvAppearanceType_BookshelfSpeaker")
    extern public static var BtdrvAppearanceType_BookshelfSpeaker(default, never):Int;

    /**
     * Standmounted Speaker
     */
    @:native("BtdrvAppearanceType_StandmountedSpeaker")
    extern public static var BtdrvAppearanceType_StandmountedSpeaker(default, never):Int;

    /**
     * Speakerphone
     */
    @:native("BtdrvAppearanceType_Speakerphone")
    extern public static var BtdrvAppearanceType_Speakerphone(default, never):Int;

    /**
     * Microphone
     */
    @:native("BtdrvAppearanceType_Microphone")
    extern public static var BtdrvAppearanceType_Microphone(default, never):Int;

    /**
     * Alarm
     */
    @:native("BtdrvAppearanceType_Alarm")
    extern public static var BtdrvAppearanceType_Alarm(default, never):Int;

    /**
     * Bell
     */
    @:native("BtdrvAppearanceType_Bell")
    extern public static var BtdrvAppearanceType_Bell(default, never):Int;

    /**
     * Horn
     */
    @:native("BtdrvAppearanceType_Horn")
    extern public static var BtdrvAppearanceType_Horn(default, never):Int;

    /**
     * Broadcasting Device
     */
    @:native("BtdrvAppearanceType_BroadcastingDevice")
    extern public static var BtdrvAppearanceType_BroadcastingDevice(default, never):Int;

    /**
     * Service Desk
     */
    @:native("BtdrvAppearanceType_ServiceDesk")
    extern public static var BtdrvAppearanceType_ServiceDesk(default, never):Int;

    /**
     * Kiosk
     */
    @:native("BtdrvAppearanceType_Kiosk")
    extern public static var BtdrvAppearanceType_Kiosk(default, never):Int;

    /**
     * Broadcasting Room
     */
    @:native("BtdrvAppearanceType_BroadcastingRoom")
    extern public static var BtdrvAppearanceType_BroadcastingRoom(default, never):Int;

    /**
     * Auditorium
     */
    @:native("BtdrvAppearanceType_Auditorium")
    extern public static var BtdrvAppearanceType_Auditorium(default, never):Int;

    /**
     * Car
     */
    @:native("BtdrvAppearanceType_Car")
    extern public static var BtdrvAppearanceType_Car(default, never):Int;

    /**
     * Large Goods Vehicle
     */
    @:native("BtdrvAppearanceType_LargeGoodsVehicle")
    extern public static var BtdrvAppearanceType_LargeGoodsVehicle(default, never):Int;

    /**
     * 2-Wheeled Vehicle
     */
    @:native("BtdrvAppearanceType_2WheeledVehicle")
    extern public static var BtdrvAppearanceType_2WheeledVehicle(default, never):Int;

    /**
     * Motorbike
     */
    @:native("BtdrvAppearanceType_Motorbike")
    extern public static var BtdrvAppearanceType_Motorbike(default, never):Int;

    /**
     * Scooter
     */
    @:native("BtdrvAppearanceType_Scooter")
    extern public static var BtdrvAppearanceType_Scooter(default, never):Int;

    /**
     * Moped
     */
    @:native("BtdrvAppearanceType_Moped")
    extern public static var BtdrvAppearanceType_Moped(default, never):Int;

    /**
     * 3-Wheeled Vehicle
     */
    @:native("BtdrvAppearanceType_3WheeledVehicle")
    extern public static var BtdrvAppearanceType_3WheeledVehicle(default, never):Int;

    /**
     * Light Vehicle
     */
    @:native("BtdrvAppearanceType_LightVehicle")
    extern public static var BtdrvAppearanceType_LightVehicle(default, never):Int;

    /**
     * Quad Bike
     */
    @:native("BtdrvAppearanceType_QuadBike")
    extern public static var BtdrvAppearanceType_QuadBike(default, never):Int;

    /**
     * Minibus
     */
    @:native("BtdrvAppearanceType_Minibus")
    extern public static var BtdrvAppearanceType_Minibus(default, never):Int;

    /**
     * Bus
     */
    @:native("BtdrvAppearanceType_Bus")
    extern public static var BtdrvAppearanceType_Bus(default, never):Int;

    /**
     * Trolley
     */
    @:native("BtdrvAppearanceType_Trolley")
    extern public static var BtdrvAppearanceType_Trolley(default, never):Int;

    /**
     * Agricultural Vehicle
     */
    @:native("BtdrvAppearanceType_AgriculturalVehicle")
    extern public static var BtdrvAppearanceType_AgriculturalVehicle(default, never):Int;

    /**
     * Camper / Caravan
     */
    @:native("BtdrvAppearanceType_CamperCaravan")
    extern public static var BtdrvAppearanceType_CamperCaravan(default, never):Int;

    /**
     * Recreational Vehicle / Motor Home
     */
    @:native("BtdrvAppearanceType_RecreationalVehicleMotorHome")
    extern public static var BtdrvAppearanceType_RecreationalVehicleMotorHome(default, never):Int;

    /**
     * Refrigerator
     */
    @:native("BtdrvAppearanceType_Refrigerator")
    extern public static var BtdrvAppearanceType_Refrigerator(default, never):Int;

    /**
     * Freezer
     */
    @:native("BtdrvAppearanceType_Freezer")
    extern public static var BtdrvAppearanceType_Freezer(default, never):Int;

    /**
     * Oven
     */
    @:native("BtdrvAppearanceType_Oven")
    extern public static var BtdrvAppearanceType_Oven(default, never):Int;

    /**
     * Microwave
     */
    @:native("BtdrvAppearanceType_Microwave")
    extern public static var BtdrvAppearanceType_Microwave(default, never):Int;

    /**
     * Toaster
     */
    @:native("BtdrvAppearanceType_Toaster")
    extern public static var BtdrvAppearanceType_Toaster(default, never):Int;

    /**
     * Washing Machine
     */
    @:native("BtdrvAppearanceType_WashingMachine")
    extern public static var BtdrvAppearanceType_WashingMachine(default, never):Int;

    /**
     * Dryer
     */
    @:native("BtdrvAppearanceType_Dryer")
    extern public static var BtdrvAppearanceType_Dryer(default, never):Int;

    /**
     * Coffee maker
     */
    @:native("BtdrvAppearanceType_CoffeeMaker")
    extern public static var BtdrvAppearanceType_CoffeeMaker(default, never):Int;

    /**
     * Clothes iron
     */
    @:native("BtdrvAppearanceType_ClothesIron")
    extern public static var BtdrvAppearanceType_ClothesIron(default, never):Int;

    /**
     * Curling iron
     */
    @:native("BtdrvAppearanceType_CurlingIron")
    extern public static var BtdrvAppearanceType_CurlingIron(default, never):Int;

    /**
     * Hair dryer
     */
    @:native("BtdrvAppearanceType_HairDryer")
    extern public static var BtdrvAppearanceType_HairDryer(default, never):Int;

    /**
     * Vacuum cleaner
     */
    @:native("BtdrvAppearanceType_VacuumCleaner")
    extern public static var BtdrvAppearanceType_VacuumCleaner(default, never):Int;

    /**
     * Robotic vacuum cleaner
     */
    @:native("BtdrvAppearanceType_RoboticVacuumCleaner")
    extern public static var BtdrvAppearanceType_RoboticVacuumCleaner(default, never):Int;

    /**
     * Rice cooker
     */
    @:native("BtdrvAppearanceType_RiceCooker")
    extern public static var BtdrvAppearanceType_RiceCooker(default, never):Int;

    /**
     * Clothes steamer
     */
    @:native("BtdrvAppearanceType_ClothesSteamer")
    extern public static var BtdrvAppearanceType_ClothesSteamer(default, never):Int;

    /**
     * Earbud
     */
    @:native("BtdrvAppearanceType_Earbud")
    extern public static var BtdrvAppearanceType_Earbud(default, never):Int;

    /**
     * Headset
     */
    @:native("BtdrvAppearanceType_Headset")
    extern public static var BtdrvAppearanceType_Headset(default, never):Int;

    /**
     * Headphones
     */
    @:native("BtdrvAppearanceType_Headphones")
    extern public static var BtdrvAppearanceType_Headphones(default, never):Int;

    /**
     * Neck Band
     */
    @:native("BtdrvAppearanceType_NeckBand")
    extern public static var BtdrvAppearanceType_NeckBand(default, never):Int;

    /**
     * Light Aircraft
     */
    @:native("BtdrvAppearanceType_LightAircraft")
    extern public static var BtdrvAppearanceType_LightAircraft(default, never):Int;

    /**
     * Microlight
     */
    @:native("BtdrvAppearanceType_Microlight")
    extern public static var BtdrvAppearanceType_Microlight(default, never):Int;

    /**
     * Paraglider
     */
    @:native("BtdrvAppearanceType_Paraglider")
    extern public static var BtdrvAppearanceType_Paraglider(default, never):Int;

    /**
     * Large Passenger Aircraft
     */
    @:native("BtdrvAppearanceType_LargePassengerAircraft")
    extern public static var BtdrvAppearanceType_LargePassengerAircraft(default, never):Int;

    /**
     * Amplifier
     */
    @:native("BtdrvAppearanceType_Amplifier")
    extern public static var BtdrvAppearanceType_Amplifier(default, never):Int;

    /**
     * Receiver
     */
    @:native("BtdrvAppearanceType_Receiver")
    extern public static var BtdrvAppearanceType_Receiver(default, never):Int;

    /**
     * Radio
     */
    @:native("BtdrvAppearanceType_Radio")
    extern public static var BtdrvAppearanceType_Radio(default, never):Int;

    /**
     * Tuner
     */
    @:native("BtdrvAppearanceType_Tuner")
    extern public static var BtdrvAppearanceType_Tuner(default, never):Int;

    /**
     * Turntable
     */
    @:native("BtdrvAppearanceType_Turntable")
    extern public static var BtdrvAppearanceType_Turntable(default, never):Int;

    /**
     * CD Player
     */
    @:native("BtdrvAppearanceType_CdPlayer")
    extern public static var BtdrvAppearanceType_CdPlayer(default, never):Int;

    /**
     * DVD Player
     */
    @:native("BtdrvAppearanceType_DvdPlayer")
    extern public static var BtdrvAppearanceType_DvdPlayer(default, never):Int;

    /**
     * Bluray Player
     */
    @:native("BtdrvAppearanceType_BlurayPlayer")
    extern public static var BtdrvAppearanceType_BlurayPlayer(default, never):Int;

    /**
     * Optical Disc Player
     */
    @:native("BtdrvAppearanceType_OpticalDiscPlayer")
    extern public static var BtdrvAppearanceType_OpticalDiscPlayer(default, never):Int;

    /**
     * Set-Top Box
     */
    @:native("BtdrvAppearanceType_SetTopBox")
    extern public static var BtdrvAppearanceType_SetTopBox(default, never):Int;

    /**
     * Television
     */
    @:native("BtdrvAppearanceType_Television")
    extern public static var BtdrvAppearanceType_Television(default, never):Int;

    /**
     * Monitor
     */
    @:native("BtdrvAppearanceType_Monitor")
    extern public static var BtdrvAppearanceType_Monitor(default, never):Int;

    /**
     * Projector
     */
    @:native("BtdrvAppearanceType_Projector")
    extern public static var BtdrvAppearanceType_Projector(default, never):Int;

    /**
     * In-ear hearing aid
     */
    @:native("BtdrvAppearanceType_InEarHearingAid")
    extern public static var BtdrvAppearanceType_InEarHearingAid(default, never):Int;

    /**
     * Behind-ear hearing aid
     */
    @:native("BtdrvAppearanceType_BehindEarHearingAid")
    extern public static var BtdrvAppearanceType_BehindEarHearingAid(default, never):Int;

    /**
     * Cochlear Implant
     */
    @:native("BtdrvAppearanceType_CochlearImplant")
    extern public static var BtdrvAppearanceType_CochlearImplant(default, never):Int;

    /**
     * Home Video Game Console
     */
    @:native("BtdrvAppearanceType_HomeVideoGameConsole")
    extern public static var BtdrvAppearanceType_HomeVideoGameConsole(default, never):Int;

    /**
     * Portable handheld console
     */
    @:native("BtdrvAppearanceType_PortableHandheldConsole")
    extern public static var BtdrvAppearanceType_PortableHandheldConsole(default, never):Int;

    /**
     * Fingertip Pulse Oximeter
     */
    @:native("BtdrvAppearanceType_FingertipPulseOximeter")
    extern public static var BtdrvAppearanceType_FingertipPulseOximeter(default, never):Int;

    /**
     * Wrist Worn Pulse Oximeter
     */
    @:native("BtdrvAppearanceType_WristWornPulseOximeter")
    extern public static var BtdrvAppearanceType_WristWornPulseOximeter(default, never):Int;

    /**
     * Powered Wheelchair
     */
    @:native("BtdrvAppearanceType_PoweredWheelchair")
    extern public static var BtdrvAppearanceType_PoweredWheelchair(default, never):Int;

    /**
     * Mobility Scooter
     */
    @:native("BtdrvAppearanceType_MobilityScooter")
    extern public static var BtdrvAppearanceType_MobilityScooter(default, never):Int;

    /**
     * Insulin Pump, durable pump
     */
    @:native("BtdrvAppearanceType_InsulinPumpDurablePump")
    extern public static var BtdrvAppearanceType_InsulinPumpDurablePump(default, never):Int;

    /**
     * Insulin Pump, patch pump
     */
    @:native("BtdrvAppearanceType_InsulinPumpPatchPump")
    extern public static var BtdrvAppearanceType_InsulinPumpPatchPump(default, never):Int;

    /**
     * Insulin Pen
     */
    @:native("BtdrvAppearanceType_InsulinPen")
    extern public static var BtdrvAppearanceType_InsulinPen(default, never):Int;

    /**
     * Handheld Spirometer
     */
    @:native("BtdrvAppearanceType_HandheldSpirometer")
    extern public static var BtdrvAppearanceType_HandheldSpirometer(default, never):Int;

    /**
     * Location Display
     */
    @:native("BtdrvAppearanceType_LocationDisplay")
    extern public static var BtdrvAppearanceType_LocationDisplay(default, never):Int;

    /**
     * Location and Navigation Display
     */
    @:native("BtdrvAppearanceType_LocationAndNavigationDisplay")
    extern public static var BtdrvAppearanceType_LocationAndNavigationDisplay(default, never):Int;

    /**
     * Location Pod
     */
    @:native("BtdrvAppearanceType_LocationPod")
    extern public static var BtdrvAppearanceType_LocationPod(default, never):Int;

    /**
     * Location and Navigation Pod
     */
    @:native("BtdrvAppearanceType_LocationAndNavigationPod")
    extern public static var BtdrvAppearanceType_LocationAndNavigationPod(default, never):Int;
}

/**
 * GattServiceUuidType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattServiceUuidType")
extern class BtdrvGattServiceUuidType {
    /**
     * Generic Access
     */
    @:native("BtdrvGattServiceUuidType_GenericAccess")
    extern public static var BtdrvGattServiceUuidType_GenericAccess(default, never):Int;

    /**
     * Generic Attribute
     */
    @:native("BtdrvGattServiceUuidType_GenericAttribute")
    extern public static var BtdrvGattServiceUuidType_GenericAttribute(default, never):Int;

    /**
     * Immediate Alert
     */
    @:native("BtdrvGattServiceUuidType_ImmediateAlert")
    extern public static var BtdrvGattServiceUuidType_ImmediateAlert(default, never):Int;

    /**
     * Link Loss
     */
    @:native("BtdrvGattServiceUuidType_LinkLoss")
    extern public static var BtdrvGattServiceUuidType_LinkLoss(default, never):Int;

    /**
     * Tx Power
     */
    @:native("BtdrvGattServiceUuidType_TxPower")
    extern public static var BtdrvGattServiceUuidType_TxPower(default, never):Int;

    /**
     * Current Time
     */
    @:native("BtdrvGattServiceUuidType_CurrentTime")
    extern public static var BtdrvGattServiceUuidType_CurrentTime(default, never):Int;

    /**
     * Reference Time Update
     */
    @:native("BtdrvGattServiceUuidType_ReferenceTimeUpdate")
    extern public static var BtdrvGattServiceUuidType_ReferenceTimeUpdate(default, never):Int;

    /**
     * Next DST Change
     */
    @:native("BtdrvGattServiceUuidType_NextDstChange")
    extern public static var BtdrvGattServiceUuidType_NextDstChange(default, never):Int;

    /**
     * Glucose
     */
    @:native("BtdrvGattServiceUuidType_Glucose")
    extern public static var BtdrvGattServiceUuidType_Glucose(default, never):Int;

    /**
     * Health Thermometer
     */
    @:native("BtdrvGattServiceUuidType_HealthThermometer")
    extern public static var BtdrvGattServiceUuidType_HealthThermometer(default, never):Int;

    /**
     * Device Information
     */
    @:native("BtdrvGattServiceUuidType_DeviceInformation")
    extern public static var BtdrvGattServiceUuidType_DeviceInformation(default, never):Int;

    /**
     * Heart Rate
     */
    @:native("BtdrvGattServiceUuidType_HeartRate")
    extern public static var BtdrvGattServiceUuidType_HeartRate(default, never):Int;

    /**
     * Phone Alert Status
     */
    @:native("BtdrvGattServiceUuidType_PhoneAlertStatus")
    extern public static var BtdrvGattServiceUuidType_PhoneAlertStatus(default, never):Int;

    /**
     * Battery
     */
    @:native("BtdrvGattServiceUuidType_Battery")
    extern public static var BtdrvGattServiceUuidType_Battery(default, never):Int;

    /**
     * Blood Pressure
     */
    @:native("BtdrvGattServiceUuidType_BloodPressure")
    extern public static var BtdrvGattServiceUuidType_BloodPressure(default, never):Int;

    /**
     * Alert Notification
     */
    @:native("BtdrvGattServiceUuidType_AlertNotification")
    extern public static var BtdrvGattServiceUuidType_AlertNotification(default, never):Int;

    /**
     * Human Interface Device
     */
    @:native("BtdrvGattServiceUuidType_HumanInterfaceDevice")
    extern public static var BtdrvGattServiceUuidType_HumanInterfaceDevice(default, never):Int;

    /**
     * Scan Parameters
     */
    @:native("BtdrvGattServiceUuidType_ScanParameters")
    extern public static var BtdrvGattServiceUuidType_ScanParameters(default, never):Int;

    /**
     * Running Speed and Cadence
     */
    @:native("BtdrvGattServiceUuidType_RunningSpeedAndCadence")
    extern public static var BtdrvGattServiceUuidType_RunningSpeedAndCadence(default, never):Int;

    /**
     * Automation IO
     */
    @:native("BtdrvGattServiceUuidType_AutomationIo")
    extern public static var BtdrvGattServiceUuidType_AutomationIo(default, never):Int;

    /**
     * Cycling Speed and Cadence
     */
    @:native("BtdrvGattServiceUuidType_CyclingSpeedAndCadence")
    extern public static var BtdrvGattServiceUuidType_CyclingSpeedAndCadence(default, never):Int;

    /**
     * Cycling Power
     */
    @:native("BtdrvGattServiceUuidType_CyclingPower")
    extern public static var BtdrvGattServiceUuidType_CyclingPower(default, never):Int;

    /**
     * Location and Navigation
     */
    @:native("BtdrvGattServiceUuidType_LocationAndNavigation")
    extern public static var BtdrvGattServiceUuidType_LocationAndNavigation(default, never):Int;

    /**
     * Environmental Sensing
     */
    @:native("BtdrvGattServiceUuidType_EnvironmentalSensing")
    extern public static var BtdrvGattServiceUuidType_EnvironmentalSensing(default, never):Int;

    /**
     * Body Composition
     */
    @:native("BtdrvGattServiceUuidType_BodyComposition")
    extern public static var BtdrvGattServiceUuidType_BodyComposition(default, never):Int;

    /**
     * User Data
     */
    @:native("BtdrvGattServiceUuidType_UserData")
    extern public static var BtdrvGattServiceUuidType_UserData(default, never):Int;

    /**
     * Weight Scale
     */
    @:native("BtdrvGattServiceUuidType_WeightScale")
    extern public static var BtdrvGattServiceUuidType_WeightScale(default, never):Int;

    /**
     * Bond Management
     */
    @:native("BtdrvGattServiceUuidType_BondManagement")
    extern public static var BtdrvGattServiceUuidType_BondManagement(default, never):Int;

    /**
     * Continuous Glucose Monitoring
     */
    @:native("BtdrvGattServiceUuidType_ContinuousGlucoseMonitoring")
    extern public static var BtdrvGattServiceUuidType_ContinuousGlucoseMonitoring(default, never):Int;

    /**
     * Internet Protocol Support
     */
    @:native("BtdrvGattServiceUuidType_InternetProtocolSupport")
    extern public static var BtdrvGattServiceUuidType_InternetProtocolSupport(default, never):Int;

    /**
     * Indoor Positioning
     */
    @:native("BtdrvGattServiceUuidType_IndoorPositioning")
    extern public static var BtdrvGattServiceUuidType_IndoorPositioning(default, never):Int;

    /**
     * Pulse Oximeter
     */
    @:native("BtdrvGattServiceUuidType_PulseOximeter")
    extern public static var BtdrvGattServiceUuidType_PulseOximeter(default, never):Int;

    /**
     * HTTP Proxy
     */
    @:native("BtdrvGattServiceUuidType_HttpProxy")
    extern public static var BtdrvGattServiceUuidType_HttpProxy(default, never):Int;

    /**
     * Transport Discovery
     */
    @:native("BtdrvGattServiceUuidType_TransportDiscovery")
    extern public static var BtdrvGattServiceUuidType_TransportDiscovery(default, never):Int;

    /**
     * Object Transfer
     */
    @:native("BtdrvGattServiceUuidType_ObjectTransfer")
    extern public static var BtdrvGattServiceUuidType_ObjectTransfer(default, never):Int;

    /**
     * Fitness Machine
     */
    @:native("BtdrvGattServiceUuidType_FitnessMachine")
    extern public static var BtdrvGattServiceUuidType_FitnessMachine(default, never):Int;

    /**
     * Mesh Provisioning
     */
    @:native("BtdrvGattServiceUuidType_MeshProvisioning")
    extern public static var BtdrvGattServiceUuidType_MeshProvisioning(default, never):Int;

    /**
     * Mesh Proxy
     */
    @:native("BtdrvGattServiceUuidType_MeshProxy")
    extern public static var BtdrvGattServiceUuidType_MeshProxy(default, never):Int;

    /**
     * Reconnection Configuration
     */
    @:native("BtdrvGattServiceUuidType_ReconnectionConfiguration")
    extern public static var BtdrvGattServiceUuidType_ReconnectionConfiguration(default, never):Int;

    /**
     * Insulin Delivery
     */
    @:native("BtdrvGattServiceUuidType_InsulinDelivery")
    extern public static var BtdrvGattServiceUuidType_InsulinDelivery(default, never):Int;

    /**
     * Binary Sensor
     */
    @:native("BtdrvGattServiceUuidType_BinarySensor")
    extern public static var BtdrvGattServiceUuidType_BinarySensor(default, never):Int;

    /**
     * Emergency Configuration
     */
    @:native("BtdrvGattServiceUuidType_EmergencyConfiguration")
    extern public static var BtdrvGattServiceUuidType_EmergencyConfiguration(default, never):Int;

    /**
     * Authorization Control
     */
    @:native("BtdrvGattServiceUuidType_AuthorizationControl")
    extern public static var BtdrvGattServiceUuidType_AuthorizationControl(default, never):Int;

    /**
     * Physical Activity Monitor
     */
    @:native("BtdrvGattServiceUuidType_PhysicalActivityMonitor")
    extern public static var BtdrvGattServiceUuidType_PhysicalActivityMonitor(default, never):Int;

    /**
     * Elapsed Time
     */
    @:native("BtdrvGattServiceUuidType_ElapsedTime")
    extern public static var BtdrvGattServiceUuidType_ElapsedTime(default, never):Int;

    /**
     * Generic Health Sensor
     */
    @:native("BtdrvGattServiceUuidType_GenericHealthSensor")
    extern public static var BtdrvGattServiceUuidType_GenericHealthSensor(default, never):Int;

    /**
     * Audio Input Control
     */
    @:native("BtdrvGattServiceUuidType_AudioInputControl")
    extern public static var BtdrvGattServiceUuidType_AudioInputControl(default, never):Int;

    /**
     * Volume Control
     */
    @:native("BtdrvGattServiceUuidType_VolumeControl")
    extern public static var BtdrvGattServiceUuidType_VolumeControl(default, never):Int;

    /**
     * Volume Offset Control
     */
    @:native("BtdrvGattServiceUuidType_VolumeOffsetControl")
    extern public static var BtdrvGattServiceUuidType_VolumeOffsetControl(default, never):Int;

    /**
     * Coordinated Set Identification
     */
    @:native("BtdrvGattServiceUuidType_CoordinatedSetIdentification")
    extern public static var BtdrvGattServiceUuidType_CoordinatedSetIdentification(default, never):Int;

    /**
     * Device Time
     */
    @:native("BtdrvGattServiceUuidType_DeviceTime")
    extern public static var BtdrvGattServiceUuidType_DeviceTime(default, never):Int;

    /**
     * Media Control
     */
    @:native("BtdrvGattServiceUuidType_MediaControl")
    extern public static var BtdrvGattServiceUuidType_MediaControl(default, never):Int;

    /**
     * Generic Media Control
     */
    @:native("BtdrvGattServiceUuidType_GenericMediaControl")
    extern public static var BtdrvGattServiceUuidType_GenericMediaControl(default, never):Int;

    /**
     * Constant Tone Extension
     */
    @:native("BtdrvGattServiceUuidType_ConstantToneExtension")
    extern public static var BtdrvGattServiceUuidType_ConstantToneExtension(default, never):Int;

    /**
     * Telephone Bearer
     */
    @:native("BtdrvGattServiceUuidType_TelephoneBearer")
    extern public static var BtdrvGattServiceUuidType_TelephoneBearer(default, never):Int;

    /**
     * Generic Telephone Bearer
     */
    @:native("BtdrvGattServiceUuidType_GenericTelephoneBearer")
    extern public static var BtdrvGattServiceUuidType_GenericTelephoneBearer(default, never):Int;

    /**
     * Microphone Control
     */
    @:native("BtdrvGattServiceUuidType_MicrophoneControl")
    extern public static var BtdrvGattServiceUuidType_MicrophoneControl(default, never):Int;

    /**
     * Audio Stream Control
     */
    @:native("BtdrvGattServiceUuidType_AudioStreamControl")
    extern public static var BtdrvGattServiceUuidType_AudioStreamControl(default, never):Int;

    /**
     * Broadcast Audio Scan
     */
    @:native("BtdrvGattServiceUuidType_BroadcastAudioScan")
    extern public static var BtdrvGattServiceUuidType_BroadcastAudioScan(default, never):Int;

    /**
     * Published Audio Capabilities
     */
    @:native("BtdrvGattServiceUuidType_PublishedAudioCapabilities")
    extern public static var BtdrvGattServiceUuidType_PublishedAudioCapabilities(default, never):Int;

    /**
     * Basic Audio Announcement
     */
    @:native("BtdrvGattServiceUuidType_BasicAudioAnnouncement")
    extern public static var BtdrvGattServiceUuidType_BasicAudioAnnouncement(default, never):Int;

    /**
     * Broadcast Audio Announcement
     */
    @:native("BtdrvGattServiceUuidType_BroadcastAudioAnnouncement")
    extern public static var BtdrvGattServiceUuidType_BroadcastAudioAnnouncement(default, never):Int;

    /**
     * Common Audio
     */
    @:native("BtdrvGattServiceUuidType_CommonAudio")
    extern public static var BtdrvGattServiceUuidType_CommonAudio(default, never):Int;

    /**
     * Hearing Access
     */
    @:native("BtdrvGattServiceUuidType_HearingAccess")
    extern public static var BtdrvGattServiceUuidType_HearingAccess(default, never):Int;

    /**
     * Telephony and Media Audio
     */
    @:native("BtdrvGattServiceUuidType_TelephonyAndMediaAudio")
    extern public static var BtdrvGattServiceUuidType_TelephonyAndMediaAudio(default, never):Int;

    /**
     * Public Broadcast Announcement
     */
    @:native("BtdrvGattServiceUuidType_PublicBroadcastAnnouncement")
    extern public static var BtdrvGattServiceUuidType_PublicBroadcastAnnouncement(default, never):Int;

    /**
     * Electronic Shelf Label
     */
    @:native("BtdrvGattServiceUuidType_ElectronicShelfLabel")
    extern public static var BtdrvGattServiceUuidType_ElectronicShelfLabel(default, never):Int;
}

/**
 * GattCharacteristicUuidType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattCharacteristicUuidType")
extern class BtdrvGattCharacteristicUuidType {
    /**
     * Device Name
     */
    @:native("BtdrvGattCharacteristicUuidType_DeviceName")
    extern public static var BtdrvGattCharacteristicUuidType_DeviceName(default, never):Int;

    /**
     * Appearance
     */
    @:native("BtdrvGattCharacteristicUuidType_Appearance")
    extern public static var BtdrvGattCharacteristicUuidType_Appearance(default, never):Int;

    /**
     * Peripheral Privacy Flag
     */
    @:native("BtdrvGattCharacteristicUuidType_PeripheralPrivacyFlag")
    extern public static var BtdrvGattCharacteristicUuidType_PeripheralPrivacyFlag(default, never):Int;

    /**
     * Reconnection Address
     */
    @:native("BtdrvGattCharacteristicUuidType_ReconnectionAddress")
    extern public static var BtdrvGattCharacteristicUuidType_ReconnectionAddress(default, never):Int;

    /**
     * Peripheral Preferred Connection Parameters
     */
    @:native("BtdrvGattCharacteristicUuidType_PeripheralPreferredConnectionParameters")
    extern public static var BtdrvGattCharacteristicUuidType_PeripheralPreferredConnectionParameters(default, never):Int;

    /**
     * Service Changed
     */
    @:native("BtdrvGattCharacteristicUuidType_ServiceChanged")
    extern public static var BtdrvGattCharacteristicUuidType_ServiceChanged(default, never):Int;

    /**
     * Alert Level
     */
    @:native("BtdrvGattCharacteristicUuidType_AlertLevel")
    extern public static var BtdrvGattCharacteristicUuidType_AlertLevel(default, never):Int;

    /**
     * Tx Power Level
     */
    @:native("BtdrvGattCharacteristicUuidType_TxPowerLevel")
    extern public static var BtdrvGattCharacteristicUuidType_TxPowerLevel(default, never):Int;

    /**
     * Date Time
     */
    @:native("BtdrvGattCharacteristicUuidType_DateTime")
    extern public static var BtdrvGattCharacteristicUuidType_DateTime(default, never):Int;

    /**
     * Day of Week
     */
    @:native("BtdrvGattCharacteristicUuidType_DayOfWeek")
    extern public static var BtdrvGattCharacteristicUuidType_DayOfWeek(default, never):Int;

    /**
     * Day Date Time
     */
    @:native("BtdrvGattCharacteristicUuidType_DayDateTime")
    extern public static var BtdrvGattCharacteristicUuidType_DayDateTime(default, never):Int;

    /**
     * Exact Time 256
     */
    @:native("BtdrvGattCharacteristicUuidType_ExactTime256")
    extern public static var BtdrvGattCharacteristicUuidType_ExactTime256(default, never):Int;

    /**
     * DST Offset
     */
    @:native("BtdrvGattCharacteristicUuidType_DstOffset")
    extern public static var BtdrvGattCharacteristicUuidType_DstOffset(default, never):Int;

    /**
     * Time Zone
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeZone")
    extern public static var BtdrvGattCharacteristicUuidType_TimeZone(default, never):Int;

    /**
     * Local Time Information
     */
    @:native("BtdrvGattCharacteristicUuidType_LocalTimeInformation")
    extern public static var BtdrvGattCharacteristicUuidType_LocalTimeInformation(default, never):Int;

    /**
     * Time with DST
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeWithDst")
    extern public static var BtdrvGattCharacteristicUuidType_TimeWithDst(default, never):Int;

    /**
     * Time Accuracy
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeAccuracy")
    extern public static var BtdrvGattCharacteristicUuidType_TimeAccuracy(default, never):Int;

    /**
     * Time Source
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeSource")
    extern public static var BtdrvGattCharacteristicUuidType_TimeSource(default, never):Int;

    /**
     * Reference Time Information
     */
    @:native("BtdrvGattCharacteristicUuidType_ReferenceTimeInformation")
    extern public static var BtdrvGattCharacteristicUuidType_ReferenceTimeInformation(default, never):Int;

    /**
     * Time Update Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeUpdateControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_TimeUpdateControlPoint(default, never):Int;

    /**
     * Time Update State
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeUpdateState")
    extern public static var BtdrvGattCharacteristicUuidType_TimeUpdateState(default, never):Int;

    /**
     * Glucose Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_GlucoseMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_GlucoseMeasurement(default, never):Int;

    /**
     * Battery Level
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryLevel")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryLevel(default, never):Int;

    /**
     * Temperature Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_TemperatureMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_TemperatureMeasurement(default, never):Int;

    /**
     * Temperature Type
     */
    @:native("BtdrvGattCharacteristicUuidType_TemperatureType")
    extern public static var BtdrvGattCharacteristicUuidType_TemperatureType(default, never):Int;

    /**
     * Intermediate Temperature
     */
    @:native("BtdrvGattCharacteristicUuidType_IntermediateTemperature")
    extern public static var BtdrvGattCharacteristicUuidType_IntermediateTemperature(default, never):Int;

    /**
     * Measurement Interval
     */
    @:native("BtdrvGattCharacteristicUuidType_MeasurementInterval")
    extern public static var BtdrvGattCharacteristicUuidType_MeasurementInterval(default, never):Int;

    /**
     * Boot Keyboard Input Report
     */
    @:native("BtdrvGattCharacteristicUuidType_BootKeyboardInputReport")
    extern public static var BtdrvGattCharacteristicUuidType_BootKeyboardInputReport(default, never):Int;

    /**
     * System ID
     */
    @:native("BtdrvGattCharacteristicUuidType_SystemId")
    extern public static var BtdrvGattCharacteristicUuidType_SystemId(default, never):Int;

    /**
     * Model Number String
     */
    @:native("BtdrvGattCharacteristicUuidType_ModelNumberString")
    extern public static var BtdrvGattCharacteristicUuidType_ModelNumberString(default, never):Int;

    /**
     * Serial Number String
     */
    @:native("BtdrvGattCharacteristicUuidType_SerialNumberString")
    extern public static var BtdrvGattCharacteristicUuidType_SerialNumberString(default, never):Int;

    /**
     * Firmware Revision String
     */
    @:native("BtdrvGattCharacteristicUuidType_FirmwareRevisionString")
    extern public static var BtdrvGattCharacteristicUuidType_FirmwareRevisionString(default, never):Int;

    /**
     * Hardware Revision String
     */
    @:native("BtdrvGattCharacteristicUuidType_HardwareRevisionString")
    extern public static var BtdrvGattCharacteristicUuidType_HardwareRevisionString(default, never):Int;

    /**
     * Software Revision String
     */
    @:native("BtdrvGattCharacteristicUuidType_SoftwareRevisionString")
    extern public static var BtdrvGattCharacteristicUuidType_SoftwareRevisionString(default, never):Int;

    /**
     * Manufacturer Name String
     */
    @:native("BtdrvGattCharacteristicUuidType_ManufacturerNameString")
    extern public static var BtdrvGattCharacteristicUuidType_ManufacturerNameString(default, never):Int;

    /**
     * IEEE 11073-20601 Regulatory Certification Data List
     */
    @:native("BtdrvGattCharacteristicUuidType_IeeeRegulatoryCertificationDataList")
    extern public static var BtdrvGattCharacteristicUuidType_IeeeRegulatoryCertificationDataList(default, never):Int;

    /**
     * Current Time
     */
    @:native("BtdrvGattCharacteristicUuidType_CurrentTime")
    extern public static var BtdrvGattCharacteristicUuidType_CurrentTime(default, never):Int;

    /**
     * Magnetic Declination
     */
    @:native("BtdrvGattCharacteristicUuidType_MagneticDeclination")
    extern public static var BtdrvGattCharacteristicUuidType_MagneticDeclination(default, never):Int;

    /**
     * Scan Refresh
     */
    @:native("BtdrvGattCharacteristicUuidType_ScanRefresh")
    extern public static var BtdrvGattCharacteristicUuidType_ScanRefresh(default, never):Int;

    /**
     * Boot Keyboard Output Report
     */
    @:native("BtdrvGattCharacteristicUuidType_BootKeyboardOutputReport")
    extern public static var BtdrvGattCharacteristicUuidType_BootKeyboardOutputReport(default, never):Int;

    /**
     * Boot Mouse Input Report
     */
    @:native("BtdrvGattCharacteristicUuidType_BootMouseInputReport")
    extern public static var BtdrvGattCharacteristicUuidType_BootMouseInputReport(default, never):Int;

    /**
     * Glucose Measurement Context
     */
    @:native("BtdrvGattCharacteristicUuidType_GlucoseMeasurementContext")
    extern public static var BtdrvGattCharacteristicUuidType_GlucoseMeasurementContext(default, never):Int;

    /**
     * Blood Pressure Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_BloodPressureMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_BloodPressureMeasurement(default, never):Int;

    /**
     * Intermediate Cuff Pressure
     */
    @:native("BtdrvGattCharacteristicUuidType_IntermediateCuffPressure")
    extern public static var BtdrvGattCharacteristicUuidType_IntermediateCuffPressure(default, never):Int;

    /**
     * Heart Rate Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_HeartRateMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_HeartRateMeasurement(default, never):Int;

    /**
     * Body Sensor Location
     */
    @:native("BtdrvGattCharacteristicUuidType_BodySensorLocation")
    extern public static var BtdrvGattCharacteristicUuidType_BodySensorLocation(default, never):Int;

    /**
     * Heart Rate Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_HeartRateControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_HeartRateControlPoint(default, never):Int;

    /**
     * Alert Status
     */
    @:native("BtdrvGattCharacteristicUuidType_AlertStatus")
    extern public static var BtdrvGattCharacteristicUuidType_AlertStatus(default, never):Int;

    /**
     * Ringer Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_RingerControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_RingerControlPoint(default, never):Int;

    /**
     * Ringer Setting
     */
    @:native("BtdrvGattCharacteristicUuidType_RingerSetting")
    extern public static var BtdrvGattCharacteristicUuidType_RingerSetting(default, never):Int;

    /**
     * Alert Category ID Bit Mask
     */
    @:native("BtdrvGattCharacteristicUuidType_AlertCategoryIdBitMask")
    extern public static var BtdrvGattCharacteristicUuidType_AlertCategoryIdBitMask(default, never):Int;

    /**
     * Alert Category ID
     */
    @:native("BtdrvGattCharacteristicUuidType_AlertCategoryId")
    extern public static var BtdrvGattCharacteristicUuidType_AlertCategoryId(default, never):Int;

    /**
     * Alert Notification Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_AlertNotificationControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_AlertNotificationControlPoint(default, never):Int;

    /**
     * Unread Alert Status
     */
    @:native("BtdrvGattCharacteristicUuidType_UnreadAlertStatus")
    extern public static var BtdrvGattCharacteristicUuidType_UnreadAlertStatus(default, never):Int;

    /**
     * New Alert
     */
    @:native("BtdrvGattCharacteristicUuidType_NewAlert")
    extern public static var BtdrvGattCharacteristicUuidType_NewAlert(default, never):Int;

    /**
     * Supported New Alert Category
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedNewAlertCategory")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedNewAlertCategory(default, never):Int;

    /**
     * Supported Unread Alert Category
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedUnreadAlertCategory")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedUnreadAlertCategory(default, never):Int;

    /**
     * Blood Pressure Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_BloodPressureFeature")
    extern public static var BtdrvGattCharacteristicUuidType_BloodPressureFeature(default, never):Int;

    /**
     * HID Information
     */
    @:native("BtdrvGattCharacteristicUuidType_HidInformation")
    extern public static var BtdrvGattCharacteristicUuidType_HidInformation(default, never):Int;

    /**
     * Report Map
     */
    @:native("BtdrvGattCharacteristicUuidType_ReportMap")
    extern public static var BtdrvGattCharacteristicUuidType_ReportMap(default, never):Int;

    /**
     * HID Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_HidControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_HidControlPoint(default, never):Int;

    /**
     * Report
     */
    @:native("BtdrvGattCharacteristicUuidType_Report")
    extern public static var BtdrvGattCharacteristicUuidType_Report(default, never):Int;

    /**
     * Protocol Mode
     */
    @:native("BtdrvGattCharacteristicUuidType_ProtocolMode")
    extern public static var BtdrvGattCharacteristicUuidType_ProtocolMode(default, never):Int;

    /**
     * Scan Interval Window
     */
    @:native("BtdrvGattCharacteristicUuidType_ScanIntervalWindow")
    extern public static var BtdrvGattCharacteristicUuidType_ScanIntervalWindow(default, never):Int;

    /**
     * PnP ID
     */
    @:native("BtdrvGattCharacteristicUuidType_PnpId")
    extern public static var BtdrvGattCharacteristicUuidType_PnpId(default, never):Int;

    /**
     * Glucose Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_GlucoseFeature")
    extern public static var BtdrvGattCharacteristicUuidType_GlucoseFeature(default, never):Int;

    /**
     * Record Access Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_RecordAccessControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_RecordAccessControlPoint(default, never):Int;

    /**
     * RSC Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_RscMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_RscMeasurement(default, never):Int;

    /**
     * RSC Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_RscFeature")
    extern public static var BtdrvGattCharacteristicUuidType_RscFeature(default, never):Int;

    /**
     * SC Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_ScControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_ScControlPoint(default, never):Int;

    /**
     * Aggregate
     */
    @:native("BtdrvGattCharacteristicUuidType_Aggregate")
    extern public static var BtdrvGattCharacteristicUuidType_Aggregate(default, never):Int;

    /**
     * CSC Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_CscMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_CscMeasurement(default, never):Int;

    /**
     * CSC Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_CscFeature")
    extern public static var BtdrvGattCharacteristicUuidType_CscFeature(default, never):Int;

    /**
     * Sensor Location
     */
    @:native("BtdrvGattCharacteristicUuidType_SensorLocation")
    extern public static var BtdrvGattCharacteristicUuidType_SensorLocation(default, never):Int;

    /**
     * PLX Spot-Check Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_PlxSpotCheckMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_PlxSpotCheckMeasurement(default, never):Int;

    /**
     * PLX Continuous Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_PlxContinuousMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_PlxContinuousMeasurement(default, never):Int;

    /**
     * PLX Features
     */
    @:native("BtdrvGattCharacteristicUuidType_PlxFeatures")
    extern public static var BtdrvGattCharacteristicUuidType_PlxFeatures(default, never):Int;

    /**
     * Cycling Power Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_CyclingPowerMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_CyclingPowerMeasurement(default, never):Int;

    /**
     * Cycling Power Vector
     */
    @:native("BtdrvGattCharacteristicUuidType_CyclingPowerVector")
    extern public static var BtdrvGattCharacteristicUuidType_CyclingPowerVector(default, never):Int;

    /**
     * Cycling Power Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_CyclingPowerFeature")
    extern public static var BtdrvGattCharacteristicUuidType_CyclingPowerFeature(default, never):Int;

    /**
     * Cycling Power Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_CyclingPowerControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_CyclingPowerControlPoint(default, never):Int;

    /**
     * Location and Speed
     */
    @:native("BtdrvGattCharacteristicUuidType_LocationAndSpeed")
    extern public static var BtdrvGattCharacteristicUuidType_LocationAndSpeed(default, never):Int;

    /**
     * Navigation
     */
    @:native("BtdrvGattCharacteristicUuidType_Navigation")
    extern public static var BtdrvGattCharacteristicUuidType_Navigation(default, never):Int;

    /**
     * Position Quality
     */
    @:native("BtdrvGattCharacteristicUuidType_PositionQuality")
    extern public static var BtdrvGattCharacteristicUuidType_PositionQuality(default, never):Int;

    /**
     * LN Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_LnFeature")
    extern public static var BtdrvGattCharacteristicUuidType_LnFeature(default, never):Int;

    /**
     * LN Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_LnControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_LnControlPoint(default, never):Int;

    /**
     * Elevation
     */
    @:native("BtdrvGattCharacteristicUuidType_Elevation")
    extern public static var BtdrvGattCharacteristicUuidType_Elevation(default, never):Int;

    /**
     * Pressure
     */
    @:native("BtdrvGattCharacteristicUuidType_Pressure")
    extern public static var BtdrvGattCharacteristicUuidType_Pressure(default, never):Int;

    /**
     * Temperature
     */
    @:native("BtdrvGattCharacteristicUuidType_Temperature")
    extern public static var BtdrvGattCharacteristicUuidType_Temperature(default, never):Int;

    /**
     * Humidity
     */
    @:native("BtdrvGattCharacteristicUuidType_Humidity")
    extern public static var BtdrvGattCharacteristicUuidType_Humidity(default, never):Int;

    /**
     * True Wind Speed
     */
    @:native("BtdrvGattCharacteristicUuidType_TrueWindSpeed")
    extern public static var BtdrvGattCharacteristicUuidType_TrueWindSpeed(default, never):Int;

    /**
     * True Wind Direction
     */
    @:native("BtdrvGattCharacteristicUuidType_TrueWindDirection")
    extern public static var BtdrvGattCharacteristicUuidType_TrueWindDirection(default, never):Int;

    /**
     * Apparent Wind Speed
     */
    @:native("BtdrvGattCharacteristicUuidType_ApparentWindSpeed")
    extern public static var BtdrvGattCharacteristicUuidType_ApparentWindSpeed(default, never):Int;

    /**
     * Apparent Wind Direction
     */
    @:native("BtdrvGattCharacteristicUuidType_ApparentWindDirection")
    extern public static var BtdrvGattCharacteristicUuidType_ApparentWindDirection(default, never):Int;

    /**
     * Gust Factor
     */
    @:native("BtdrvGattCharacteristicUuidType_GustFactor")
    extern public static var BtdrvGattCharacteristicUuidType_GustFactor(default, never):Int;

    /**
     * Pollen Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_PollenConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_PollenConcentration(default, never):Int;

    /**
     * UV Index
     */
    @:native("BtdrvGattCharacteristicUuidType_UvIndex")
    extern public static var BtdrvGattCharacteristicUuidType_UvIndex(default, never):Int;

    /**
     * Irradiance
     */
    @:native("BtdrvGattCharacteristicUuidType_Irradiance")
    extern public static var BtdrvGattCharacteristicUuidType_Irradiance(default, never):Int;

    /**
     * Rainfall
     */
    @:native("BtdrvGattCharacteristicUuidType_Rainfall")
    extern public static var BtdrvGattCharacteristicUuidType_Rainfall(default, never):Int;

    /**
     * Wind Chill
     */
    @:native("BtdrvGattCharacteristicUuidType_WindChill")
    extern public static var BtdrvGattCharacteristicUuidType_WindChill(default, never):Int;

    /**
     * Heat Index
     */
    @:native("BtdrvGattCharacteristicUuidType_HeatIndex")
    extern public static var BtdrvGattCharacteristicUuidType_HeatIndex(default, never):Int;

    /**
     * Dew Point
     */
    @:native("BtdrvGattCharacteristicUuidType_DewPoint")
    extern public static var BtdrvGattCharacteristicUuidType_DewPoint(default, never):Int;

    /**
     * Descriptor Value Changed
     */
    @:native("BtdrvGattCharacteristicUuidType_DescriptorValueChanged")
    extern public static var BtdrvGattCharacteristicUuidType_DescriptorValueChanged(default, never):Int;

    /**
     * Aerobic Heart Rate Lower Limit
     */
    @:native("BtdrvGattCharacteristicUuidType_AerobicHeartRateLowerLimit")
    extern public static var BtdrvGattCharacteristicUuidType_AerobicHeartRateLowerLimit(default, never):Int;

    /**
     * Aerobic Threshold
     */
    @:native("BtdrvGattCharacteristicUuidType_AerobicThreshold")
    extern public static var BtdrvGattCharacteristicUuidType_AerobicThreshold(default, never):Int;

    /**
     * Age
     */
    @:native("BtdrvGattCharacteristicUuidType_Age")
    extern public static var BtdrvGattCharacteristicUuidType_Age(default, never):Int;

    /**
     * Anaerobic Heart Rate Lower Limit
     */
    @:native("BtdrvGattCharacteristicUuidType_AnaerobicHeartRateLowerLimit")
    extern public static var BtdrvGattCharacteristicUuidType_AnaerobicHeartRateLowerLimit(default, never):Int;

    /**
     * Anaerobic Heart Rate Upper Limit
     */
    @:native("BtdrvGattCharacteristicUuidType_AnaerobicHeartRateUpperLimit")
    extern public static var BtdrvGattCharacteristicUuidType_AnaerobicHeartRateUpperLimit(default, never):Int;

    /**
     * Anaerobic Threshold
     */
    @:native("BtdrvGattCharacteristicUuidType_AnaerobicThreshold")
    extern public static var BtdrvGattCharacteristicUuidType_AnaerobicThreshold(default, never):Int;

    /**
     * Aerobic Heart Rate Upper Limit
     */
    @:native("BtdrvGattCharacteristicUuidType_AerobicHeartRateUpperLimit")
    extern public static var BtdrvGattCharacteristicUuidType_AerobicHeartRateUpperLimit(default, never):Int;

    /**
     * Date of Birth
     */
    @:native("BtdrvGattCharacteristicUuidType_DateOfBirth")
    extern public static var BtdrvGattCharacteristicUuidType_DateOfBirth(default, never):Int;

    /**
     * Date of Threshold Assessment
     */
    @:native("BtdrvGattCharacteristicUuidType_DateOfThresholdAssessment")
    extern public static var BtdrvGattCharacteristicUuidType_DateOfThresholdAssessment(default, never):Int;

    /**
     * Email Address
     */
    @:native("BtdrvGattCharacteristicUuidType_EmailAddress")
    extern public static var BtdrvGattCharacteristicUuidType_EmailAddress(default, never):Int;

    /**
     * Fat Burn Heart Rate Lower Limit
     */
    @:native("BtdrvGattCharacteristicUuidType_FatBurnHeartRateLowerLimit")
    extern public static var BtdrvGattCharacteristicUuidType_FatBurnHeartRateLowerLimit(default, never):Int;

    /**
     * Fat Burn Heart Rate Upper Limit
     */
    @:native("BtdrvGattCharacteristicUuidType_FatBurnHeartRateUpperLimit")
    extern public static var BtdrvGattCharacteristicUuidType_FatBurnHeartRateUpperLimit(default, never):Int;

    /**
     * First Name
     */
    @:native("BtdrvGattCharacteristicUuidType_FirstName")
    extern public static var BtdrvGattCharacteristicUuidType_FirstName(default, never):Int;

    /**
     * Five Zone Heart Rate Limits
     */
    @:native("BtdrvGattCharacteristicUuidType_FiveZoneHeartRateLimits")
    extern public static var BtdrvGattCharacteristicUuidType_FiveZoneHeartRateLimits(default, never):Int;

    /**
     * Gender
     */
    @:native("BtdrvGattCharacteristicUuidType_Gender")
    extern public static var BtdrvGattCharacteristicUuidType_Gender(default, never):Int;

    /**
     * Heart Rate Max
     */
    @:native("BtdrvGattCharacteristicUuidType_HeartRateMax")
    extern public static var BtdrvGattCharacteristicUuidType_HeartRateMax(default, never):Int;

    /**
     * Height
     */
    @:native("BtdrvGattCharacteristicUuidType_Height")
    extern public static var BtdrvGattCharacteristicUuidType_Height(default, never):Int;

    /**
     * Hip Circumference
     */
    @:native("BtdrvGattCharacteristicUuidType_HipCircumference")
    extern public static var BtdrvGattCharacteristicUuidType_HipCircumference(default, never):Int;

    /**
     * Last Name
     */
    @:native("BtdrvGattCharacteristicUuidType_LastName")
    extern public static var BtdrvGattCharacteristicUuidType_LastName(default, never):Int;

    /**
     * Maximum Recommended Heart Rate
     */
    @:native("BtdrvGattCharacteristicUuidType_MaximumRecommendedHeartRate")
    extern public static var BtdrvGattCharacteristicUuidType_MaximumRecommendedHeartRate(default, never):Int;

    /**
     * Resting Heart Rate
     */
    @:native("BtdrvGattCharacteristicUuidType_RestingHeartRate")
    extern public static var BtdrvGattCharacteristicUuidType_RestingHeartRate(default, never):Int;

    /**
     * Sport Type for Aerobic and Anaerobic Thresholds
     */
    @:native("BtdrvGattCharacteristicUuidType_SportTypeForAerobicAndAnaerobicThresholds")
    extern public static var BtdrvGattCharacteristicUuidType_SportTypeForAerobicAndAnaerobicThresholds(default, never):Int;

    /**
     * Three Zone Heart Rate Limits
     */
    @:native("BtdrvGattCharacteristicUuidType_ThreeZoneHeartRateLimits")
    extern public static var BtdrvGattCharacteristicUuidType_ThreeZoneHeartRateLimits(default, never):Int;

    /**
     * Two Zone Heart Rate Limits
     */
    @:native("BtdrvGattCharacteristicUuidType_TwoZoneHeartRateLimits")
    extern public static var BtdrvGattCharacteristicUuidType_TwoZoneHeartRateLimits(default, never):Int;

    /**
     * VO2 Max
     */
    @:native("BtdrvGattCharacteristicUuidType_Vo2Max")
    extern public static var BtdrvGattCharacteristicUuidType_Vo2Max(default, never):Int;

    /**
     * Waist Circumference
     */
    @:native("BtdrvGattCharacteristicUuidType_WaistCircumference")
    extern public static var BtdrvGattCharacteristicUuidType_WaistCircumference(default, never):Int;

    /**
     * Weight
     */
    @:native("BtdrvGattCharacteristicUuidType_Weight")
    extern public static var BtdrvGattCharacteristicUuidType_Weight(default, never):Int;

    /**
     * Database Change Increment
     */
    @:native("BtdrvGattCharacteristicUuidType_DatabaseChangeIncrement")
    extern public static var BtdrvGattCharacteristicUuidType_DatabaseChangeIncrement(default, never):Int;

    /**
     * User Index
     */
    @:native("BtdrvGattCharacteristicUuidType_UserIndex")
    extern public static var BtdrvGattCharacteristicUuidType_UserIndex(default, never):Int;

    /**
     * Body Composition Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_BodyCompositionFeature")
    extern public static var BtdrvGattCharacteristicUuidType_BodyCompositionFeature(default, never):Int;

    /**
     * Body Composition Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_BodyCompositionMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_BodyCompositionMeasurement(default, never):Int;

    /**
     * Weight Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_WeightMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_WeightMeasurement(default, never):Int;

    /**
     * Weight Scale Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_WeightScaleFeature")
    extern public static var BtdrvGattCharacteristicUuidType_WeightScaleFeature(default, never):Int;

    /**
     * User Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_UserControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_UserControlPoint(default, never):Int;

    /**
     * Magnetic Flux Density - 2D
     */
    @:native("BtdrvGattCharacteristicUuidType_MagneticFluxDensity2D")
    extern public static var BtdrvGattCharacteristicUuidType_MagneticFluxDensity2D(default, never):Int;

    /**
     * Magnetic Flux Density - 3D
     */
    @:native("BtdrvGattCharacteristicUuidType_MagneticFluxDensity3D")
    extern public static var BtdrvGattCharacteristicUuidType_MagneticFluxDensity3D(default, never):Int;

    /**
     * Language
     */
    @:native("BtdrvGattCharacteristicUuidType_Language")
    extern public static var BtdrvGattCharacteristicUuidType_Language(default, never):Int;

    /**
     * Barometric Pressure Trend
     */
    @:native("BtdrvGattCharacteristicUuidType_BarometricPressureTrend")
    extern public static var BtdrvGattCharacteristicUuidType_BarometricPressureTrend(default, never):Int;

    /**
     * Bond Management Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_BondManagementControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_BondManagementControlPoint(default, never):Int;

    /**
     * Bond Management Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_BondManagementFeature")
    extern public static var BtdrvGattCharacteristicUuidType_BondManagementFeature(default, never):Int;

    /**
     * Central Address Resolution
     */
    @:native("BtdrvGattCharacteristicUuidType_CentralAddressResolution")
    extern public static var BtdrvGattCharacteristicUuidType_CentralAddressResolution(default, never):Int;

    /**
     * CGM Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_CgmMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_CgmMeasurement(default, never):Int;

    /**
     * CGM Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_CgmFeature")
    extern public static var BtdrvGattCharacteristicUuidType_CgmFeature(default, never):Int;

    /**
     * CGM Status
     */
    @:native("BtdrvGattCharacteristicUuidType_CgmStatus")
    extern public static var BtdrvGattCharacteristicUuidType_CgmStatus(default, never):Int;

    /**
     * CGM Session Start Time
     */
    @:native("BtdrvGattCharacteristicUuidType_CgmSessionStartTime")
    extern public static var BtdrvGattCharacteristicUuidType_CgmSessionStartTime(default, never):Int;

    /**
     * CGM Session Run Time
     */
    @:native("BtdrvGattCharacteristicUuidType_CgmSessionRunTime")
    extern public static var BtdrvGattCharacteristicUuidType_CgmSessionRunTime(default, never):Int;

    /**
     * CGM Specific Ops Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_CgmSpecificOpsControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_CgmSpecificOpsControlPoint(default, never):Int;

    /**
     * Indoor Positioning Configuration
     */
    @:native("BtdrvGattCharacteristicUuidType_IndoorPositioningConfiguration")
    extern public static var BtdrvGattCharacteristicUuidType_IndoorPositioningConfiguration(default, never):Int;

    /**
     * Latitude
     */
    @:native("BtdrvGattCharacteristicUuidType_Latitude")
    extern public static var BtdrvGattCharacteristicUuidType_Latitude(default, never):Int;

    /**
     * Longitude
     */
    @:native("BtdrvGattCharacteristicUuidType_Longitude")
    extern public static var BtdrvGattCharacteristicUuidType_Longitude(default, never):Int;

    /**
     * Local North Coordinate
     */
    @:native("BtdrvGattCharacteristicUuidType_LocalNorthCoordinate")
    extern public static var BtdrvGattCharacteristicUuidType_LocalNorthCoordinate(default, never):Int;

    /**
     * Local East Coordinate
     */
    @:native("BtdrvGattCharacteristicUuidType_LocalEastCoordinate")
    extern public static var BtdrvGattCharacteristicUuidType_LocalEastCoordinate(default, never):Int;

    /**
     * Floor Number
     */
    @:native("BtdrvGattCharacteristicUuidType_FloorNumber")
    extern public static var BtdrvGattCharacteristicUuidType_FloorNumber(default, never):Int;

    /**
     * Altitude
     */
    @:native("BtdrvGattCharacteristicUuidType_Altitude")
    extern public static var BtdrvGattCharacteristicUuidType_Altitude(default, never):Int;

    /**
     * Uncertainty
     */
    @:native("BtdrvGattCharacteristicUuidType_Uncertainty")
    extern public static var BtdrvGattCharacteristicUuidType_Uncertainty(default, never):Int;

    /**
     * Location Name
     */
    @:native("BtdrvGattCharacteristicUuidType_LocationName")
    extern public static var BtdrvGattCharacteristicUuidType_LocationName(default, never):Int;

    /**
     * URI
     */
    @:native("BtdrvGattCharacteristicUuidType_Uri")
    extern public static var BtdrvGattCharacteristicUuidType_Uri(default, never):Int;

    /**
     * HTTP Headers
     */
    @:native("BtdrvGattCharacteristicUuidType_HttpHeaders")
    extern public static var BtdrvGattCharacteristicUuidType_HttpHeaders(default, never):Int;

    /**
     * HTTP Status Code
     */
    @:native("BtdrvGattCharacteristicUuidType_HttpStatusCode")
    extern public static var BtdrvGattCharacteristicUuidType_HttpStatusCode(default, never):Int;

    /**
     * HTTP Entity Body
     */
    @:native("BtdrvGattCharacteristicUuidType_HttpEntityBody")
    extern public static var BtdrvGattCharacteristicUuidType_HttpEntityBody(default, never):Int;

    /**
     * HTTP Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_HttpControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_HttpControlPoint(default, never):Int;

    /**
     * HTTPS Security
     */
    @:native("BtdrvGattCharacteristicUuidType_HttpsSecurity")
    extern public static var BtdrvGattCharacteristicUuidType_HttpsSecurity(default, never):Int;

    /**
     * TDS Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_TdsControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_TdsControlPoint(default, never):Int;

    /**
     * OTS Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_OtsFeature")
    extern public static var BtdrvGattCharacteristicUuidType_OtsFeature(default, never):Int;

    /**
     * Object Name
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectName")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectName(default, never):Int;

    /**
     * Object Type
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectType")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectType(default, never):Int;

    /**
     * Object Size
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectSize")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectSize(default, never):Int;

    /**
     * Object First-Created
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectFirstCreated")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectFirstCreated(default, never):Int;

    /**
     * Object Last-Modified
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectLastModified")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectLastModified(default, never):Int;

    /**
     * Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectId(default, never):Int;

    /**
     * Object Properties
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectProperties")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectProperties(default, never):Int;

    /**
     * Object Action Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectActionControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectActionControlPoint(default, never):Int;

    /**
     * Object List Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectListControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectListControlPoint(default, never):Int;

    /**
     * Object List Filter
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectListFilter")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectListFilter(default, never):Int;

    /**
     * Object Changed
     */
    @:native("BtdrvGattCharacteristicUuidType_ObjectChanged")
    extern public static var BtdrvGattCharacteristicUuidType_ObjectChanged(default, never):Int;

    /**
     * Resolvable Private Address Only
     */
    @:native("BtdrvGattCharacteristicUuidType_ResolvablePrivateAddressOnly")
    extern public static var BtdrvGattCharacteristicUuidType_ResolvablePrivateAddressOnly(default, never):Int;

    /**
     * Fitness Machine Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_FitnessMachineFeature")
    extern public static var BtdrvGattCharacteristicUuidType_FitnessMachineFeature(default, never):Int;

    /**
     * Treadmill Data
     */
    @:native("BtdrvGattCharacteristicUuidType_TreadmillData")
    extern public static var BtdrvGattCharacteristicUuidType_TreadmillData(default, never):Int;

    /**
     * Cross Trainer Data
     */
    @:native("BtdrvGattCharacteristicUuidType_CrossTrainerData")
    extern public static var BtdrvGattCharacteristicUuidType_CrossTrainerData(default, never):Int;

    /**
     * Step Climber Data
     */
    @:native("BtdrvGattCharacteristicUuidType_StepClimberData")
    extern public static var BtdrvGattCharacteristicUuidType_StepClimberData(default, never):Int;

    /**
     * Stair Climber Data
     */
    @:native("BtdrvGattCharacteristicUuidType_StairClimberData")
    extern public static var BtdrvGattCharacteristicUuidType_StairClimberData(default, never):Int;

    /**
     * Rower Data
     */
    @:native("BtdrvGattCharacteristicUuidType_RowerData")
    extern public static var BtdrvGattCharacteristicUuidType_RowerData(default, never):Int;

    /**
     * Indoor Bike Data
     */
    @:native("BtdrvGattCharacteristicUuidType_IndoorBikeData")
    extern public static var BtdrvGattCharacteristicUuidType_IndoorBikeData(default, never):Int;

    /**
     * Training Status
     */
    @:native("BtdrvGattCharacteristicUuidType_TrainingStatus")
    extern public static var BtdrvGattCharacteristicUuidType_TrainingStatus(default, never):Int;

    /**
     * Supported Speed Range
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedSpeedRange")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedSpeedRange(default, never):Int;

    /**
     * Supported Inclination Range
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedInclinationRange")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedInclinationRange(default, never):Int;

    /**
     * Supported Resistance Level Range
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedResistanceLevelRange")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedResistanceLevelRange(default, never):Int;

    /**
     * Supported Heart Rate Range
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedHeartRateRange")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedHeartRateRange(default, never):Int;

    /**
     * Supported Power Range
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedPowerRange")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedPowerRange(default, never):Int;

    /**
     * Fitness Machine Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_FitnessMachineControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_FitnessMachineControlPoint(default, never):Int;

    /**
     * Fitness Machine Status
     */
    @:native("BtdrvGattCharacteristicUuidType_FitnessMachineStatus")
    extern public static var BtdrvGattCharacteristicUuidType_FitnessMachineStatus(default, never):Int;

    /**
     * Mesh Provisioning Data In
     */
    @:native("BtdrvGattCharacteristicUuidType_MeshProvisioningDataIn")
    extern public static var BtdrvGattCharacteristicUuidType_MeshProvisioningDataIn(default, never):Int;

    /**
     * Mesh Provisioning Data Out
     */
    @:native("BtdrvGattCharacteristicUuidType_MeshProvisioningDataOut")
    extern public static var BtdrvGattCharacteristicUuidType_MeshProvisioningDataOut(default, never):Int;

    /**
     * Mesh Proxy Data In
     */
    @:native("BtdrvGattCharacteristicUuidType_MeshProxyDataIn")
    extern public static var BtdrvGattCharacteristicUuidType_MeshProxyDataIn(default, never):Int;

    /**
     * Mesh Proxy Data Out
     */
    @:native("BtdrvGattCharacteristicUuidType_MeshProxyDataOut")
    extern public static var BtdrvGattCharacteristicUuidType_MeshProxyDataOut(default, never):Int;

    /**
     * Average Current
     */
    @:native("BtdrvGattCharacteristicUuidType_AverageCurrent")
    extern public static var BtdrvGattCharacteristicUuidType_AverageCurrent(default, never):Int;

    /**
     * Average Voltage
     */
    @:native("BtdrvGattCharacteristicUuidType_AverageVoltage")
    extern public static var BtdrvGattCharacteristicUuidType_AverageVoltage(default, never):Int;

    /**
     * Boolean
     */
    @:native("BtdrvGattCharacteristicUuidType_Boolean")
    extern public static var BtdrvGattCharacteristicUuidType_Boolean(default, never):Int;

    /**
     * Chromatic Distance from Planckian
     */
    @:native("BtdrvGattCharacteristicUuidType_ChromaticDistanceFromPlanckian")
    extern public static var BtdrvGattCharacteristicUuidType_ChromaticDistanceFromPlanckian(default, never):Int;

    /**
     * Chromaticity Coordinates
     */
    @:native("BtdrvGattCharacteristicUuidType_ChromaticityCoordinates")
    extern public static var BtdrvGattCharacteristicUuidType_ChromaticityCoordinates(default, never):Int;

    /**
     * Chromaticity in CCT and Duv Values
     */
    @:native("BtdrvGattCharacteristicUuidType_ChromaticityInCctAndDuvValues")
    extern public static var BtdrvGattCharacteristicUuidType_ChromaticityInCctAndDuvValues(default, never):Int;

    /**
     * Chromaticity Tolerance
     */
    @:native("BtdrvGattCharacteristicUuidType_ChromaticityTolerance")
    extern public static var BtdrvGattCharacteristicUuidType_ChromaticityTolerance(default, never):Int;

    /**
     * CIE 13.3-1995 Color Rendering Index
     */
    @:native("BtdrvGattCharacteristicUuidType_CieColorRenderingIndex")
    extern public static var BtdrvGattCharacteristicUuidType_CieColorRenderingIndex(default, never):Int;

    /**
     * Coefficient
     */
    @:native("BtdrvGattCharacteristicUuidType_Coefficient")
    extern public static var BtdrvGattCharacteristicUuidType_Coefficient(default, never):Int;

    /**
     * Correlated Color Temperature
     */
    @:native("BtdrvGattCharacteristicUuidType_CorrelatedColorTemperature")
    extern public static var BtdrvGattCharacteristicUuidType_CorrelatedColorTemperature(default, never):Int;

    /**
     * Count 16
     */
    @:native("BtdrvGattCharacteristicUuidType_Count16")
    extern public static var BtdrvGattCharacteristicUuidType_Count16(default, never):Int;

    /**
     * Count 24
     */
    @:native("BtdrvGattCharacteristicUuidType_Count24")
    extern public static var BtdrvGattCharacteristicUuidType_Count24(default, never):Int;

    /**
     * Country Code
     */
    @:native("BtdrvGattCharacteristicUuidType_CountryCode")
    extern public static var BtdrvGattCharacteristicUuidType_CountryCode(default, never):Int;

    /**
     * Date UTC
     */
    @:native("BtdrvGattCharacteristicUuidType_DateUtc")
    extern public static var BtdrvGattCharacteristicUuidType_DateUtc(default, never):Int;

    /**
     * Electric Current
     */
    @:native("BtdrvGattCharacteristicUuidType_ElectricCurrent")
    extern public static var BtdrvGattCharacteristicUuidType_ElectricCurrent(default, never):Int;

    /**
     * Electric Current Range
     */
    @:native("BtdrvGattCharacteristicUuidType_ElectricCurrentRange")
    extern public static var BtdrvGattCharacteristicUuidType_ElectricCurrentRange(default, never):Int;

    /**
     * Electric Current Specification
     */
    @:native("BtdrvGattCharacteristicUuidType_ElectricCurrentSpecification")
    extern public static var BtdrvGattCharacteristicUuidType_ElectricCurrentSpecification(default, never):Int;

    /**
     * Electric Current Statistics
     */
    @:native("BtdrvGattCharacteristicUuidType_ElectricCurrentStatistics")
    extern public static var BtdrvGattCharacteristicUuidType_ElectricCurrentStatistics(default, never):Int;

    /**
     * Energy
     */
    @:native("BtdrvGattCharacteristicUuidType_Energy")
    extern public static var BtdrvGattCharacteristicUuidType_Energy(default, never):Int;

    /**
     * Energy in a Period of Day
     */
    @:native("BtdrvGattCharacteristicUuidType_EnergyInAPeriodOfDay")
    extern public static var BtdrvGattCharacteristicUuidType_EnergyInAPeriodOfDay(default, never):Int;

    /**
     * Event Statistics
     */
    @:native("BtdrvGattCharacteristicUuidType_EventStatistics")
    extern public static var BtdrvGattCharacteristicUuidType_EventStatistics(default, never):Int;

    /**
     * Fixed String 16
     */
    @:native("BtdrvGattCharacteristicUuidType_FixedString16")
    extern public static var BtdrvGattCharacteristicUuidType_FixedString16(default, never):Int;

    /**
     * Fixed String 24
     */
    @:native("BtdrvGattCharacteristicUuidType_FixedString24")
    extern public static var BtdrvGattCharacteristicUuidType_FixedString24(default, never):Int;

    /**
     * Fixed String 36
     */
    @:native("BtdrvGattCharacteristicUuidType_FixedString36")
    extern public static var BtdrvGattCharacteristicUuidType_FixedString36(default, never):Int;

    /**
     * Fixed String 8
     */
    @:native("BtdrvGattCharacteristicUuidType_FixedString8")
    extern public static var BtdrvGattCharacteristicUuidType_FixedString8(default, never):Int;

    /**
     * Generic Level
     */
    @:native("BtdrvGattCharacteristicUuidType_GenericLevel")
    extern public static var BtdrvGattCharacteristicUuidType_GenericLevel(default, never):Int;

    /**
     * Global Trade Item Number
     */
    @:native("BtdrvGattCharacteristicUuidType_GlobalTradeItemNumber")
    extern public static var BtdrvGattCharacteristicUuidType_GlobalTradeItemNumber(default, never):Int;

    /**
     * Illuminance
     */
    @:native("BtdrvGattCharacteristicUuidType_Illuminance")
    extern public static var BtdrvGattCharacteristicUuidType_Illuminance(default, never):Int;

    /**
     * Luminous Efficacy
     */
    @:native("BtdrvGattCharacteristicUuidType_LuminousEfficacy")
    extern public static var BtdrvGattCharacteristicUuidType_LuminousEfficacy(default, never):Int;

    /**
     * Luminous Energy
     */
    @:native("BtdrvGattCharacteristicUuidType_LuminousEnergy")
    extern public static var BtdrvGattCharacteristicUuidType_LuminousEnergy(default, never):Int;

    /**
     * Luminous Exposure
     */
    @:native("BtdrvGattCharacteristicUuidType_LuminousExposure")
    extern public static var BtdrvGattCharacteristicUuidType_LuminousExposure(default, never):Int;

    /**
     * Luminous Flux
     */
    @:native("BtdrvGattCharacteristicUuidType_LuminousFlux")
    extern public static var BtdrvGattCharacteristicUuidType_LuminousFlux(default, never):Int;

    /**
     * Luminous Flux Range
     */
    @:native("BtdrvGattCharacteristicUuidType_LuminousFluxRange")
    extern public static var BtdrvGattCharacteristicUuidType_LuminousFluxRange(default, never):Int;

    /**
     * Luminous Intensity
     */
    @:native("BtdrvGattCharacteristicUuidType_LuminousIntensity")
    extern public static var BtdrvGattCharacteristicUuidType_LuminousIntensity(default, never):Int;

    /**
     * Mass Flow
     */
    @:native("BtdrvGattCharacteristicUuidType_MassFlow")
    extern public static var BtdrvGattCharacteristicUuidType_MassFlow(default, never):Int;

    /**
     * Perceived Lightness
     */
    @:native("BtdrvGattCharacteristicUuidType_PerceivedLightness")
    extern public static var BtdrvGattCharacteristicUuidType_PerceivedLightness(default, never):Int;

    /**
     * Percentage 8
     */
    @:native("BtdrvGattCharacteristicUuidType_Percentage8")
    extern public static var BtdrvGattCharacteristicUuidType_Percentage8(default, never):Int;

    /**
     * Power
     */
    @:native("BtdrvGattCharacteristicUuidType_Power")
    extern public static var BtdrvGattCharacteristicUuidType_Power(default, never):Int;

    /**
     * Power Specification
     */
    @:native("BtdrvGattCharacteristicUuidType_PowerSpecification")
    extern public static var BtdrvGattCharacteristicUuidType_PowerSpecification(default, never):Int;

    /**
     * Relative Runtime in a Current Range
     */
    @:native("BtdrvGattCharacteristicUuidType_RelativeRuntimeInACurrentRange")
    extern public static var BtdrvGattCharacteristicUuidType_RelativeRuntimeInACurrentRange(default, never):Int;

    /**
     * Relative Runtime in a Generic Level Range
     */
    @:native("BtdrvGattCharacteristicUuidType_RelativeRuntimeInAGenericLevelRange")
    extern public static var BtdrvGattCharacteristicUuidType_RelativeRuntimeInAGenericLevelRange(default, never):Int;

    /**
     * Relative Value in a Voltage Range
     */
    @:native("BtdrvGattCharacteristicUuidType_RelativeValueInAVoltageRange")
    extern public static var BtdrvGattCharacteristicUuidType_RelativeValueInAVoltageRange(default, never):Int;

    /**
     * Relative Value in an Illuminance Range
     */
    @:native("BtdrvGattCharacteristicUuidType_RelativeValueInAnIlluminanceRange")
    extern public static var BtdrvGattCharacteristicUuidType_RelativeValueInAnIlluminanceRange(default, never):Int;

    /**
     * Relative Value in a Period of Day
     */
    @:native("BtdrvGattCharacteristicUuidType_RelativeValueInAPeriodOfDay")
    extern public static var BtdrvGattCharacteristicUuidType_RelativeValueInAPeriodOfDay(default, never):Int;

    /**
     * Relative Value in a Temperature Range
     */
    @:native("BtdrvGattCharacteristicUuidType_RelativeValueInATemperatureRange")
    extern public static var BtdrvGattCharacteristicUuidType_RelativeValueInATemperatureRange(default, never):Int;

    /**
     * Temperature 8
     */
    @:native("BtdrvGattCharacteristicUuidType_Temperature8")
    extern public static var BtdrvGattCharacteristicUuidType_Temperature8(default, never):Int;

    /**
     * Temperature 8 in a Period of Day
     */
    @:native("BtdrvGattCharacteristicUuidType_Temperature8InAPeriodOfDay")
    extern public static var BtdrvGattCharacteristicUuidType_Temperature8InAPeriodOfDay(default, never):Int;

    /**
     * Temperature 8 Statistics
     */
    @:native("BtdrvGattCharacteristicUuidType_Temperature8Statistics")
    extern public static var BtdrvGattCharacteristicUuidType_Temperature8Statistics(default, never):Int;

    /**
     * Temperature Range
     */
    @:native("BtdrvGattCharacteristicUuidType_TemperatureRange")
    extern public static var BtdrvGattCharacteristicUuidType_TemperatureRange(default, never):Int;

    /**
     * Temperature Statistics
     */
    @:native("BtdrvGattCharacteristicUuidType_TemperatureStatistics")
    extern public static var BtdrvGattCharacteristicUuidType_TemperatureStatistics(default, never):Int;

    /**
     * Time Decihour 8
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeDecihour8")
    extern public static var BtdrvGattCharacteristicUuidType_TimeDecihour8(default, never):Int;

    /**
     * Time Exponential 8
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeExponential8")
    extern public static var BtdrvGattCharacteristicUuidType_TimeExponential8(default, never):Int;

    /**
     * Time Hour 24
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeHour24")
    extern public static var BtdrvGattCharacteristicUuidType_TimeHour24(default, never):Int;

    /**
     * Time Millisecond 24
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeMillisecond24")
    extern public static var BtdrvGattCharacteristicUuidType_TimeMillisecond24(default, never):Int;

    /**
     * Time Second 16
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeSecond16")
    extern public static var BtdrvGattCharacteristicUuidType_TimeSecond16(default, never):Int;

    /**
     * Time Second 8
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeSecond8")
    extern public static var BtdrvGattCharacteristicUuidType_TimeSecond8(default, never):Int;

    /**
     * Voltage
     */
    @:native("BtdrvGattCharacteristicUuidType_Voltage")
    extern public static var BtdrvGattCharacteristicUuidType_Voltage(default, never):Int;

    /**
     * Voltage Specification
     */
    @:native("BtdrvGattCharacteristicUuidType_VoltageSpecification")
    extern public static var BtdrvGattCharacteristicUuidType_VoltageSpecification(default, never):Int;

    /**
     * Voltage Statistics
     */
    @:native("BtdrvGattCharacteristicUuidType_VoltageStatistics")
    extern public static var BtdrvGattCharacteristicUuidType_VoltageStatistics(default, never):Int;

    /**
     * Volume Flow
     */
    @:native("BtdrvGattCharacteristicUuidType_VolumeFlow")
    extern public static var BtdrvGattCharacteristicUuidType_VolumeFlow(default, never):Int;

    /**
     * Chromaticity Coordinate
     */
    @:native("BtdrvGattCharacteristicUuidType_ChromaticityCoordinate")
    extern public static var BtdrvGattCharacteristicUuidType_ChromaticityCoordinate(default, never):Int;

    /**
     * RC Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_RcFeature")
    extern public static var BtdrvGattCharacteristicUuidType_RcFeature(default, never):Int;

    /**
     * RC Settings
     */
    @:native("BtdrvGattCharacteristicUuidType_RcSettings")
    extern public static var BtdrvGattCharacteristicUuidType_RcSettings(default, never):Int;

    /**
     * Reconnection Configuration Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_ReconnectionConfigurationControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_ReconnectionConfigurationControlPoint(default, never):Int;

    /**
     * IDD Status Changed
     */
    @:native("BtdrvGattCharacteristicUuidType_IddStatusChanged")
    extern public static var BtdrvGattCharacteristicUuidType_IddStatusChanged(default, never):Int;

    /**
     * IDD Status
     */
    @:native("BtdrvGattCharacteristicUuidType_IddStatus")
    extern public static var BtdrvGattCharacteristicUuidType_IddStatus(default, never):Int;

    /**
     * IDD Annunciation Status
     */
    @:native("BtdrvGattCharacteristicUuidType_IddAnnunciationStatus")
    extern public static var BtdrvGattCharacteristicUuidType_IddAnnunciationStatus(default, never):Int;

    /**
     * IDD Features
     */
    @:native("BtdrvGattCharacteristicUuidType_IddFeatures")
    extern public static var BtdrvGattCharacteristicUuidType_IddFeatures(default, never):Int;

    /**
     * IDD Status Reader Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_IddStatusReaderControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_IddStatusReaderControlPoint(default, never):Int;

    /**
     * IDD Command Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_IddCommandControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_IddCommandControlPoint(default, never):Int;

    /**
     * IDD Command Data
     */
    @:native("BtdrvGattCharacteristicUuidType_IddCommandData")
    extern public static var BtdrvGattCharacteristicUuidType_IddCommandData(default, never):Int;

    /**
     * IDD Record Access Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_IddRecordAccessControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_IddRecordAccessControlPoint(default, never):Int;

    /**
     * IDD History Data
     */
    @:native("BtdrvGattCharacteristicUuidType_IddHistoryData")
    extern public static var BtdrvGattCharacteristicUuidType_IddHistoryData(default, never):Int;

    /**
     * Client Supported Features
     */
    @:native("BtdrvGattCharacteristicUuidType_ClientSupportedFeatures")
    extern public static var BtdrvGattCharacteristicUuidType_ClientSupportedFeatures(default, never):Int;

    /**
     * Database Hash
     */
    @:native("BtdrvGattCharacteristicUuidType_DatabaseHash")
    extern public static var BtdrvGattCharacteristicUuidType_DatabaseHash(default, never):Int;

    /**
     * BSS Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_BssControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_BssControlPoint(default, never):Int;

    /**
     * BSS Response
     */
    @:native("BtdrvGattCharacteristicUuidType_BssResponse")
    extern public static var BtdrvGattCharacteristicUuidType_BssResponse(default, never):Int;

    /**
     * Emergency ID
     */
    @:native("BtdrvGattCharacteristicUuidType_EmergencyId")
    extern public static var BtdrvGattCharacteristicUuidType_EmergencyId(default, never):Int;

    /**
     * Emergency Text
     */
    @:native("BtdrvGattCharacteristicUuidType_EmergencyText")
    extern public static var BtdrvGattCharacteristicUuidType_EmergencyText(default, never):Int;

    /**
     * ACS Status
     */
    @:native("BtdrvGattCharacteristicUuidType_AcsStatus")
    extern public static var BtdrvGattCharacteristicUuidType_AcsStatus(default, never):Int;

    /**
     * ACS Data In
     */
    @:native("BtdrvGattCharacteristicUuidType_AcsDataIn")
    extern public static var BtdrvGattCharacteristicUuidType_AcsDataIn(default, never):Int;

    /**
     * ACS Data Out Notify
     */
    @:native("BtdrvGattCharacteristicUuidType_AcsDataOutNotify")
    extern public static var BtdrvGattCharacteristicUuidType_AcsDataOutNotify(default, never):Int;

    /**
     * ACS Data Out Indicate
     */
    @:native("BtdrvGattCharacteristicUuidType_AcsDataOutIndicate")
    extern public static var BtdrvGattCharacteristicUuidType_AcsDataOutIndicate(default, never):Int;

    /**
     * ACS Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_AcsControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_AcsControlPoint(default, never):Int;

    /**
     * Enhanced Blood Pressure Measurement
     */
    @:native("BtdrvGattCharacteristicUuidType_EnhancedBloodPressureMeasurement")
    extern public static var BtdrvGattCharacteristicUuidType_EnhancedBloodPressureMeasurement(default, never):Int;

    /**
     * Enhanced Intermediate Cuff Pressure
     */
    @:native("BtdrvGattCharacteristicUuidType_EnhancedIntermediateCuffPressure")
    extern public static var BtdrvGattCharacteristicUuidType_EnhancedIntermediateCuffPressure(default, never):Int;

    /**
     * Blood Pressure Record
     */
    @:native("BtdrvGattCharacteristicUuidType_BloodPressureRecord")
    extern public static var BtdrvGattCharacteristicUuidType_BloodPressureRecord(default, never):Int;

    /**
     * Registered User
     */
    @:native("BtdrvGattCharacteristicUuidType_RegisteredUser")
    extern public static var BtdrvGattCharacteristicUuidType_RegisteredUser(default, never):Int;

    /**
     * BR-EDR Handover Data
     */
    @:native("BtdrvGattCharacteristicUuidType_BrEdrHandoverData")
    extern public static var BtdrvGattCharacteristicUuidType_BrEdrHandoverData(default, never):Int;

    /**
     * Bluetooth SIG Data
     */
    @:native("BtdrvGattCharacteristicUuidType_BluetoothSigData")
    extern public static var BtdrvGattCharacteristicUuidType_BluetoothSigData(default, never):Int;

    /**
     * Server Supported Features
     */
    @:native("BtdrvGattCharacteristicUuidType_ServerSupportedFeatures")
    extern public static var BtdrvGattCharacteristicUuidType_ServerSupportedFeatures(default, never):Int;

    /**
     * Physical Activity Monitor Features
     */
    @:native("BtdrvGattCharacteristicUuidType_PhysicalActivityMonitorFeatures")
    extern public static var BtdrvGattCharacteristicUuidType_PhysicalActivityMonitorFeatures(default, never):Int;

    /**
     * General Activity Instantaneous Data
     */
    @:native("BtdrvGattCharacteristicUuidType_GeneralActivityInstantaneousData")
    extern public static var BtdrvGattCharacteristicUuidType_GeneralActivityInstantaneousData(default, never):Int;

    /**
     * General Activity Summary Data
     */
    @:native("BtdrvGattCharacteristicUuidType_GeneralActivitySummaryData")
    extern public static var BtdrvGattCharacteristicUuidType_GeneralActivitySummaryData(default, never):Int;

    /**
     * CardioRespiratory Activity Instantaneous Data
     */
    @:native("BtdrvGattCharacteristicUuidType_CardiorespiratoryActivityInstantaneousData")
    extern public static var BtdrvGattCharacteristicUuidType_CardiorespiratoryActivityInstantaneousData(default, never):Int;

    /**
     * CardioRespiratory Activity Summary Data
     */
    @:native("BtdrvGattCharacteristicUuidType_CardiorespiratoryActivitySummaryData")
    extern public static var BtdrvGattCharacteristicUuidType_CardiorespiratoryActivitySummaryData(default, never):Int;

    /**
     * Step Counter Activity Summary Data
     */
    @:native("BtdrvGattCharacteristicUuidType_StepCounterActivitySummaryData")
    extern public static var BtdrvGattCharacteristicUuidType_StepCounterActivitySummaryData(default, never):Int;

    /**
     * Sleep Activity Instantaneous Data
     */
    @:native("BtdrvGattCharacteristicUuidType_SleepActivityInstantaneousData")
    extern public static var BtdrvGattCharacteristicUuidType_SleepActivityInstantaneousData(default, never):Int;

    /**
     * Sleep Activity Summary Data
     */
    @:native("BtdrvGattCharacteristicUuidType_SleepActivitySummaryData")
    extern public static var BtdrvGattCharacteristicUuidType_SleepActivitySummaryData(default, never):Int;

    /**
     * Physical Activity Monitor Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_PhysicalActivityMonitorControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_PhysicalActivityMonitorControlPoint(default, never):Int;

    /**
     * Activity Current Session
     */
    @:native("BtdrvGattCharacteristicUuidType_ActivityCurrentSession")
    extern public static var BtdrvGattCharacteristicUuidType_ActivityCurrentSession(default, never):Int;

    /**
     * Physical Activity Session Descriptor
     */
    @:native("BtdrvGattCharacteristicUuidType_PhysicalActivitySessionDescriptor")
    extern public static var BtdrvGattCharacteristicUuidType_PhysicalActivitySessionDescriptor(default, never):Int;

    /**
     * Preferred Units
     */
    @:native("BtdrvGattCharacteristicUuidType_PreferredUnits")
    extern public static var BtdrvGattCharacteristicUuidType_PreferredUnits(default, never):Int;

    /**
     * High Resolution Height
     */
    @:native("BtdrvGattCharacteristicUuidType_HighResolutionHeight")
    extern public static var BtdrvGattCharacteristicUuidType_HighResolutionHeight(default, never):Int;

    /**
     * Middle Name
     */
    @:native("BtdrvGattCharacteristicUuidType_MiddleName")
    extern public static var BtdrvGattCharacteristicUuidType_MiddleName(default, never):Int;

    /**
     * Stride Length
     */
    @:native("BtdrvGattCharacteristicUuidType_StrideLength")
    extern public static var BtdrvGattCharacteristicUuidType_StrideLength(default, never):Int;

    /**
     * Handedness
     */
    @:native("BtdrvGattCharacteristicUuidType_Handedness")
    extern public static var BtdrvGattCharacteristicUuidType_Handedness(default, never):Int;

    /**
     * Device Wearing Position
     */
    @:native("BtdrvGattCharacteristicUuidType_DeviceWearingPosition")
    extern public static var BtdrvGattCharacteristicUuidType_DeviceWearingPosition(default, never):Int;

    /**
     * Four Zone Heart Rate Limits
     */
    @:native("BtdrvGattCharacteristicUuidType_FourZoneHeartRateLimits")
    extern public static var BtdrvGattCharacteristicUuidType_FourZoneHeartRateLimits(default, never):Int;

    /**
     * High Intensity Exercise Threshold
     */
    @:native("BtdrvGattCharacteristicUuidType_HighIntensityExerciseThreshold")
    extern public static var BtdrvGattCharacteristicUuidType_HighIntensityExerciseThreshold(default, never):Int;

    /**
     * Activity Goal
     */
    @:native("BtdrvGattCharacteristicUuidType_ActivityGoal")
    extern public static var BtdrvGattCharacteristicUuidType_ActivityGoal(default, never):Int;

    /**
     * Sedentary Interval Notification
     */
    @:native("BtdrvGattCharacteristicUuidType_SedentaryIntervalNotification")
    extern public static var BtdrvGattCharacteristicUuidType_SedentaryIntervalNotification(default, never):Int;

    /**
     * Caloric Intake
     */
    @:native("BtdrvGattCharacteristicUuidType_CaloricIntake")
    extern public static var BtdrvGattCharacteristicUuidType_CaloricIntake(default, never):Int;

    /**
     * TMAP Role
     */
    @:native("BtdrvGattCharacteristicUuidType_TmapRole")
    extern public static var BtdrvGattCharacteristicUuidType_TmapRole(default, never):Int;

    /**
     * Audio Input State
     */
    @:native("BtdrvGattCharacteristicUuidType_AudioInputState")
    extern public static var BtdrvGattCharacteristicUuidType_AudioInputState(default, never):Int;

    /**
     * Gain Settings Attribute
     */
    @:native("BtdrvGattCharacteristicUuidType_GainSettingsAttribute")
    extern public static var BtdrvGattCharacteristicUuidType_GainSettingsAttribute(default, never):Int;

    /**
     * Audio Input Type
     */
    @:native("BtdrvGattCharacteristicUuidType_AudioInputType")
    extern public static var BtdrvGattCharacteristicUuidType_AudioInputType(default, never):Int;

    /**
     * Audio Input Status
     */
    @:native("BtdrvGattCharacteristicUuidType_AudioInputStatus")
    extern public static var BtdrvGattCharacteristicUuidType_AudioInputStatus(default, never):Int;

    /**
     * Audio Input Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_AudioInputControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_AudioInputControlPoint(default, never):Int;

    /**
     * Audio Input Description
     */
    @:native("BtdrvGattCharacteristicUuidType_AudioInputDescription")
    extern public static var BtdrvGattCharacteristicUuidType_AudioInputDescription(default, never):Int;

    /**
     * Volume State
     */
    @:native("BtdrvGattCharacteristicUuidType_VolumeState")
    extern public static var BtdrvGattCharacteristicUuidType_VolumeState(default, never):Int;

    /**
     * Volume Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_VolumeControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_VolumeControlPoint(default, never):Int;

    /**
     * Volume Flags
     */
    @:native("BtdrvGattCharacteristicUuidType_VolumeFlags")
    extern public static var BtdrvGattCharacteristicUuidType_VolumeFlags(default, never):Int;

    /**
     * Volume Offset State
     */
    @:native("BtdrvGattCharacteristicUuidType_VolumeOffsetState")
    extern public static var BtdrvGattCharacteristicUuidType_VolumeOffsetState(default, never):Int;

    /**
     * Audio Location
     */
    @:native("BtdrvGattCharacteristicUuidType_AudioLocation")
    extern public static var BtdrvGattCharacteristicUuidType_AudioLocation(default, never):Int;

    /**
     * Volume Offset Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_VolumeOffsetControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_VolumeOffsetControlPoint(default, never):Int;

    /**
     * Audio Output Description
     */
    @:native("BtdrvGattCharacteristicUuidType_AudioOutputDescription")
    extern public static var BtdrvGattCharacteristicUuidType_AudioOutputDescription(default, never):Int;

    /**
     * Set Identity Resolving Key
     */
    @:native("BtdrvGattCharacteristicUuidType_SetIdentityResolvingKey")
    extern public static var BtdrvGattCharacteristicUuidType_SetIdentityResolvingKey(default, never):Int;

    /**
     * Coordinated Set Size
     */
    @:native("BtdrvGattCharacteristicUuidType_CoordinatedSetSize")
    extern public static var BtdrvGattCharacteristicUuidType_CoordinatedSetSize(default, never):Int;

    /**
     * Set Member Lock
     */
    @:native("BtdrvGattCharacteristicUuidType_SetMemberLock")
    extern public static var BtdrvGattCharacteristicUuidType_SetMemberLock(default, never):Int;

    /**
     * Set Member Rank
     */
    @:native("BtdrvGattCharacteristicUuidType_SetMemberRank")
    extern public static var BtdrvGattCharacteristicUuidType_SetMemberRank(default, never):Int;

    /**
     * Encrypted Data Key Material
     */
    @:native("BtdrvGattCharacteristicUuidType_EncryptedDataKeyMaterial")
    extern public static var BtdrvGattCharacteristicUuidType_EncryptedDataKeyMaterial(default, never):Int;

    /**
     * Apparent Energy 32
     */
    @:native("BtdrvGattCharacteristicUuidType_ApparentEnergy32")
    extern public static var BtdrvGattCharacteristicUuidType_ApparentEnergy32(default, never):Int;

    /**
     * Apparent Power
     */
    @:native("BtdrvGattCharacteristicUuidType_ApparentPower")
    extern public static var BtdrvGattCharacteristicUuidType_ApparentPower(default, never):Int;

    /**
     * Live Health Observations
     */
    @:native("BtdrvGattCharacteristicUuidType_LiveHealthObservations")
    extern public static var BtdrvGattCharacteristicUuidType_LiveHealthObservations(default, never):Int;

    /**
     * CO\textsubscript{2} Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_CoTextsubscript2Concentration")
    extern public static var BtdrvGattCharacteristicUuidType_CoTextsubscript2Concentration(default, never):Int;

    /**
     * Cosine of the Angle
     */
    @:native("BtdrvGattCharacteristicUuidType_CosineOfTheAngle")
    extern public static var BtdrvGattCharacteristicUuidType_CosineOfTheAngle(default, never):Int;

    /**
     * Device Time Feature
     */
    @:native("BtdrvGattCharacteristicUuidType_DeviceTimeFeature")
    extern public static var BtdrvGattCharacteristicUuidType_DeviceTimeFeature(default, never):Int;

    /**
     * Device Time Parameters
     */
    @:native("BtdrvGattCharacteristicUuidType_DeviceTimeParameters")
    extern public static var BtdrvGattCharacteristicUuidType_DeviceTimeParameters(default, never):Int;

    /**
     * Device Time
     */
    @:native("BtdrvGattCharacteristicUuidType_DeviceTime")
    extern public static var BtdrvGattCharacteristicUuidType_DeviceTime(default, never):Int;

    /**
     * Device Time Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_DeviceTimeControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_DeviceTimeControlPoint(default, never):Int;

    /**
     * Time Change Log Data
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeChangeLogData")
    extern public static var BtdrvGattCharacteristicUuidType_TimeChangeLogData(default, never):Int;

    /**
     * Media Player Name
     */
    @:native("BtdrvGattCharacteristicUuidType_MediaPlayerName")
    extern public static var BtdrvGattCharacteristicUuidType_MediaPlayerName(default, never):Int;

    /**
     * Media Player Icon Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_MediaPlayerIconObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_MediaPlayerIconObjectId(default, never):Int;

    /**
     * Media Player Icon URL
     */
    @:native("BtdrvGattCharacteristicUuidType_MediaPlayerIconUrl")
    extern public static var BtdrvGattCharacteristicUuidType_MediaPlayerIconUrl(default, never):Int;

    /**
     * Track Changed
     */
    @:native("BtdrvGattCharacteristicUuidType_TrackChanged")
    extern public static var BtdrvGattCharacteristicUuidType_TrackChanged(default, never):Int;

    /**
     * Track Title
     */
    @:native("BtdrvGattCharacteristicUuidType_TrackTitle")
    extern public static var BtdrvGattCharacteristicUuidType_TrackTitle(default, never):Int;

    /**
     * Track Duration
     */
    @:native("BtdrvGattCharacteristicUuidType_TrackDuration")
    extern public static var BtdrvGattCharacteristicUuidType_TrackDuration(default, never):Int;

    /**
     * Track Position
     */
    @:native("BtdrvGattCharacteristicUuidType_TrackPosition")
    extern public static var BtdrvGattCharacteristicUuidType_TrackPosition(default, never):Int;

    /**
     * Playback Speed
     */
    @:native("BtdrvGattCharacteristicUuidType_PlaybackSpeed")
    extern public static var BtdrvGattCharacteristicUuidType_PlaybackSpeed(default, never):Int;

    /**
     * Seeking Speed
     */
    @:native("BtdrvGattCharacteristicUuidType_SeekingSpeed")
    extern public static var BtdrvGattCharacteristicUuidType_SeekingSpeed(default, never):Int;

    /**
     * Current Track Segments Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_CurrentTrackSegmentsObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_CurrentTrackSegmentsObjectId(default, never):Int;

    /**
     * Current Track Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_CurrentTrackObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_CurrentTrackObjectId(default, never):Int;

    /**
     * Next Track Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_NextTrackObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_NextTrackObjectId(default, never):Int;

    /**
     * Parent Group Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_ParentGroupObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_ParentGroupObjectId(default, never):Int;

    /**
     * Current Group Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_CurrentGroupObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_CurrentGroupObjectId(default, never):Int;

    /**
     * Playing Order
     */
    @:native("BtdrvGattCharacteristicUuidType_PlayingOrder")
    extern public static var BtdrvGattCharacteristicUuidType_PlayingOrder(default, never):Int;

    /**
     * Playing Orders Supported
     */
    @:native("BtdrvGattCharacteristicUuidType_PlayingOrdersSupported")
    extern public static var BtdrvGattCharacteristicUuidType_PlayingOrdersSupported(default, never):Int;

    /**
     * Media State
     */
    @:native("BtdrvGattCharacteristicUuidType_MediaState")
    extern public static var BtdrvGattCharacteristicUuidType_MediaState(default, never):Int;

    /**
     * Media Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_MediaControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_MediaControlPoint(default, never):Int;

    /**
     * Media Control Point Opcodes Supported
     */
    @:native("BtdrvGattCharacteristicUuidType_MediaControlPointOpcodesSupported")
    extern public static var BtdrvGattCharacteristicUuidType_MediaControlPointOpcodesSupported(default, never):Int;

    /**
     * Search Results Object ID
     */
    @:native("BtdrvGattCharacteristicUuidType_SearchResultsObjectId")
    extern public static var BtdrvGattCharacteristicUuidType_SearchResultsObjectId(default, never):Int;

    /**
     * Search Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_SearchControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_SearchControlPoint(default, never):Int;

    /**
     * Energy 32
     */
    @:native("BtdrvGattCharacteristicUuidType_Energy32")
    extern public static var BtdrvGattCharacteristicUuidType_Energy32(default, never):Int;

    /**
     * Media Player Icon Object Type
     */
    @:native("BtdrvGattCharacteristicUuidType_MediaPlayerIconObjectType")
    extern public static var BtdrvGattCharacteristicUuidType_MediaPlayerIconObjectType(default, never):Int;

    /**
     * Track Segments Object Type
     */
    @:native("BtdrvGattCharacteristicUuidType_TrackSegmentsObjectType")
    extern public static var BtdrvGattCharacteristicUuidType_TrackSegmentsObjectType(default, never):Int;

    /**
     * Track Object Type
     */
    @:native("BtdrvGattCharacteristicUuidType_TrackObjectType")
    extern public static var BtdrvGattCharacteristicUuidType_TrackObjectType(default, never):Int;

    /**
     * Group Object Type
     */
    @:native("BtdrvGattCharacteristicUuidType_GroupObjectType")
    extern public static var BtdrvGattCharacteristicUuidType_GroupObjectType(default, never):Int;

    /**
     * Constant Tone Extension Enable
     */
    @:native("BtdrvGattCharacteristicUuidType_ConstantToneExtensionEnable")
    extern public static var BtdrvGattCharacteristicUuidType_ConstantToneExtensionEnable(default, never):Int;

    /**
     * Advertising Constant Tone Extension Minimum Length
     */
    @:native("BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionMinimumLength")
    extern public static var BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionMinimumLength(default, never):Int;

    /**
     * Advertising Constant Tone Extension Minimum Transmit Count
     */
    @:native("BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionMinimumTransmitCount")
    extern public static var BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionMinimumTransmitCount(default, never):Int;

    /**
     * Advertising Constant Tone Extension Transmit Duration
     */
    @:native("BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionTransmitDuration")
    extern public static var BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionTransmitDuration(default, never):Int;

    /**
     * Advertising Constant Tone Extension Interval
     */
    @:native("BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionInterval")
    extern public static var BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionInterval(default, never):Int;

    /**
     * Advertising Constant Tone Extension PHY
     */
    @:native("BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionPhy")
    extern public static var BtdrvGattCharacteristicUuidType_AdvertisingConstantToneExtensionPhy(default, never):Int;

    /**
     * Bearer Provider Name
     */
    @:native("BtdrvGattCharacteristicUuidType_BearerProviderName")
    extern public static var BtdrvGattCharacteristicUuidType_BearerProviderName(default, never):Int;

    /**
     * Bearer UCI
     */
    @:native("BtdrvGattCharacteristicUuidType_BearerUci")
    extern public static var BtdrvGattCharacteristicUuidType_BearerUci(default, never):Int;

    /**
     * Bearer Technology
     */
    @:native("BtdrvGattCharacteristicUuidType_BearerTechnology")
    extern public static var BtdrvGattCharacteristicUuidType_BearerTechnology(default, never):Int;

    /**
     * Bearer URI Schemes Supported List
     */
    @:native("BtdrvGattCharacteristicUuidType_BearerUriSchemesSupportedList")
    extern public static var BtdrvGattCharacteristicUuidType_BearerUriSchemesSupportedList(default, never):Int;

    /**
     * Bearer Signal Strength
     */
    @:native("BtdrvGattCharacteristicUuidType_BearerSignalStrength")
    extern public static var BtdrvGattCharacteristicUuidType_BearerSignalStrength(default, never):Int;

    /**
     * Bearer Signal Strength Reporting Interval
     */
    @:native("BtdrvGattCharacteristicUuidType_BearerSignalStrengthReportingInterval")
    extern public static var BtdrvGattCharacteristicUuidType_BearerSignalStrengthReportingInterval(default, never):Int;

    /**
     * Bearer List Current Calls
     */
    @:native("BtdrvGattCharacteristicUuidType_BearerListCurrentCalls")
    extern public static var BtdrvGattCharacteristicUuidType_BearerListCurrentCalls(default, never):Int;

    /**
     * Content Control ID
     */
    @:native("BtdrvGattCharacteristicUuidType_ContentControlId")
    extern public static var BtdrvGattCharacteristicUuidType_ContentControlId(default, never):Int;

    /**
     * Status Flags
     */
    @:native("BtdrvGattCharacteristicUuidType_StatusFlags")
    extern public static var BtdrvGattCharacteristicUuidType_StatusFlags(default, never):Int;

    /**
     * Incoming Call Target Bearer URI
     */
    @:native("BtdrvGattCharacteristicUuidType_IncomingCallTargetBearerUri")
    extern public static var BtdrvGattCharacteristicUuidType_IncomingCallTargetBearerUri(default, never):Int;

    /**
     * Call State
     */
    @:native("BtdrvGattCharacteristicUuidType_CallState")
    extern public static var BtdrvGattCharacteristicUuidType_CallState(default, never):Int;

    /**
     * Call Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_CallControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_CallControlPoint(default, never):Int;

    /**
     * Call Control Point Optional Opcodes
     */
    @:native("BtdrvGattCharacteristicUuidType_CallControlPointOptionalOpcodes")
    extern public static var BtdrvGattCharacteristicUuidType_CallControlPointOptionalOpcodes(default, never):Int;

    /**
     * Termination Reason
     */
    @:native("BtdrvGattCharacteristicUuidType_TerminationReason")
    extern public static var BtdrvGattCharacteristicUuidType_TerminationReason(default, never):Int;

    /**
     * Incoming Call
     */
    @:native("BtdrvGattCharacteristicUuidType_IncomingCall")
    extern public static var BtdrvGattCharacteristicUuidType_IncomingCall(default, never):Int;

    /**
     * Call Friendly Name
     */
    @:native("BtdrvGattCharacteristicUuidType_CallFriendlyName")
    extern public static var BtdrvGattCharacteristicUuidType_CallFriendlyName(default, never):Int;

    /**
     * Mute
     */
    @:native("BtdrvGattCharacteristicUuidType_Mute")
    extern public static var BtdrvGattCharacteristicUuidType_Mute(default, never):Int;

    /**
     * Sink ASE
     */
    @:native("BtdrvGattCharacteristicUuidType_SinkAse")
    extern public static var BtdrvGattCharacteristicUuidType_SinkAse(default, never):Int;

    /**
     * Source ASE
     */
    @:native("BtdrvGattCharacteristicUuidType_SourceAse")
    extern public static var BtdrvGattCharacteristicUuidType_SourceAse(default, never):Int;

    /**
     * ASE Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_AseControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_AseControlPoint(default, never):Int;

    /**
     * Broadcast Audio Scan Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_BroadcastAudioScanControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_BroadcastAudioScanControlPoint(default, never):Int;

    /**
     * Broadcast Receive State
     */
    @:native("BtdrvGattCharacteristicUuidType_BroadcastReceiveState")
    extern public static var BtdrvGattCharacteristicUuidType_BroadcastReceiveState(default, never):Int;

    /**
     * Sink PAC
     */
    @:native("BtdrvGattCharacteristicUuidType_SinkPac")
    extern public static var BtdrvGattCharacteristicUuidType_SinkPac(default, never):Int;

    /**
     * Sink Audio Locations
     */
    @:native("BtdrvGattCharacteristicUuidType_SinkAudioLocations")
    extern public static var BtdrvGattCharacteristicUuidType_SinkAudioLocations(default, never):Int;

    /**
     * Source PAC
     */
    @:native("BtdrvGattCharacteristicUuidType_SourcePac")
    extern public static var BtdrvGattCharacteristicUuidType_SourcePac(default, never):Int;

    /**
     * Source Audio Locations
     */
    @:native("BtdrvGattCharacteristicUuidType_SourceAudioLocations")
    extern public static var BtdrvGattCharacteristicUuidType_SourceAudioLocations(default, never):Int;

    /**
     * Available Audio Contexts
     */
    @:native("BtdrvGattCharacteristicUuidType_AvailableAudioContexts")
    extern public static var BtdrvGattCharacteristicUuidType_AvailableAudioContexts(default, never):Int;

    /**
     * Supported Audio Contexts
     */
    @:native("BtdrvGattCharacteristicUuidType_SupportedAudioContexts")
    extern public static var BtdrvGattCharacteristicUuidType_SupportedAudioContexts(default, never):Int;

    /**
     * Ammonia Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_AmmoniaConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_AmmoniaConcentration(default, never):Int;

    /**
     * Carbon Monoxide Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_CarbonMonoxideConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_CarbonMonoxideConcentration(default, never):Int;

    /**
     * Methane Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_MethaneConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_MethaneConcentration(default, never):Int;

    /**
     * Nitrogen Dioxide Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_NitrogenDioxideConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_NitrogenDioxideConcentration(default, never):Int;

    /**
     * Non-Methane Volatile Organic Compounds Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_NonMethaneVolatileOrganicCompoundsConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_NonMethaneVolatileOrganicCompoundsConcentration(default, never):Int;

    /**
     * Ozone Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_OzoneConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_OzoneConcentration(default, never):Int;

    /**
     * Particulate Matter - PM1 Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_ParticulateMatterPm1Concentration")
    extern public static var BtdrvGattCharacteristicUuidType_ParticulateMatterPm1Concentration(default, never):Int;

    /**
     * Particulate Matter - PM2.5 Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_ParticulateMatterPm25Concentration")
    extern public static var BtdrvGattCharacteristicUuidType_ParticulateMatterPm25Concentration(default, never):Int;

    /**
     * Particulate Matter - PM10 Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_ParticulateMatterPm10Concentration")
    extern public static var BtdrvGattCharacteristicUuidType_ParticulateMatterPm10Concentration(default, never):Int;

    /**
     * Sulfur Dioxide Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_SulfurDioxideConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_SulfurDioxideConcentration(default, never):Int;

    /**
     * Sulfur Hexafluoride Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_SulfurHexafluorideConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_SulfurHexafluorideConcentration(default, never):Int;

    /**
     * Hearing Aid Features
     */
    @:native("BtdrvGattCharacteristicUuidType_HearingAidFeatures")
    extern public static var BtdrvGattCharacteristicUuidType_HearingAidFeatures(default, never):Int;

    /**
     * Hearing Aid Preset Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_HearingAidPresetControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_HearingAidPresetControlPoint(default, never):Int;

    /**
     * Active Preset Index
     */
    @:native("BtdrvGattCharacteristicUuidType_ActivePresetIndex")
    extern public static var BtdrvGattCharacteristicUuidType_ActivePresetIndex(default, never):Int;

    /**
     * Stored Health Observations
     */
    @:native("BtdrvGattCharacteristicUuidType_StoredHealthObservations")
    extern public static var BtdrvGattCharacteristicUuidType_StoredHealthObservations(default, never):Int;

    /**
     * Fixed String 64
     */
    @:native("BtdrvGattCharacteristicUuidType_FixedString64")
    extern public static var BtdrvGattCharacteristicUuidType_FixedString64(default, never):Int;

    /**
     * High Temperature
     */
    @:native("BtdrvGattCharacteristicUuidType_HighTemperature")
    extern public static var BtdrvGattCharacteristicUuidType_HighTemperature(default, never):Int;

    /**
     * High Voltage
     */
    @:native("BtdrvGattCharacteristicUuidType_HighVoltage")
    extern public static var BtdrvGattCharacteristicUuidType_HighVoltage(default, never):Int;

    /**
     * Light Distribution
     */
    @:native("BtdrvGattCharacteristicUuidType_LightDistribution")
    extern public static var BtdrvGattCharacteristicUuidType_LightDistribution(default, never):Int;

    /**
     * Light Output
     */
    @:native("BtdrvGattCharacteristicUuidType_LightOutput")
    extern public static var BtdrvGattCharacteristicUuidType_LightOutput(default, never):Int;

    /**
     * Light Source Type
     */
    @:native("BtdrvGattCharacteristicUuidType_LightSourceType")
    extern public static var BtdrvGattCharacteristicUuidType_LightSourceType(default, never):Int;

    /**
     * Noise
     */
    @:native("BtdrvGattCharacteristicUuidType_Noise")
    extern public static var BtdrvGattCharacteristicUuidType_Noise(default, never):Int;

    /**
     * Relative Runtime in a Correlated Color Temperature Range
     */
    @:native("BtdrvGattCharacteristicUuidType_RelativeRuntimeInACorrelatedColorTemperatureRange")
    extern public static var BtdrvGattCharacteristicUuidType_RelativeRuntimeInACorrelatedColorTemperatureRange(default, never):Int;

    /**
     * Time Second 32
     */
    @:native("BtdrvGattCharacteristicUuidType_TimeSecond32")
    extern public static var BtdrvGattCharacteristicUuidType_TimeSecond32(default, never):Int;

    /**
     * VOC Concentration
     */
    @:native("BtdrvGattCharacteristicUuidType_VocConcentration")
    extern public static var BtdrvGattCharacteristicUuidType_VocConcentration(default, never):Int;

    /**
     * Voltage Frequency
     */
    @:native("BtdrvGattCharacteristicUuidType_VoltageFrequency")
    extern public static var BtdrvGattCharacteristicUuidType_VoltageFrequency(default, never):Int;

    /**
     * Battery Critical Status
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryCriticalStatus")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryCriticalStatus(default, never):Int;

    /**
     * Battery Health Status
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryHealthStatus")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryHealthStatus(default, never):Int;

    /**
     * Battery Health Information
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryHealthInformation")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryHealthInformation(default, never):Int;

    /**
     * Battery Information
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryInformation")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryInformation(default, never):Int;

    /**
     * Battery Level Status
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryLevelStatus")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryLevelStatus(default, never):Int;

    /**
     * Battery Time Status
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryTimeStatus")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryTimeStatus(default, never):Int;

    /**
     * Estimated Service Date
     */
    @:native("BtdrvGattCharacteristicUuidType_EstimatedServiceDate")
    extern public static var BtdrvGattCharacteristicUuidType_EstimatedServiceDate(default, never):Int;

    /**
     * Battery Energy Status
     */
    @:native("BtdrvGattCharacteristicUuidType_BatteryEnergyStatus")
    extern public static var BtdrvGattCharacteristicUuidType_BatteryEnergyStatus(default, never):Int;

    /**
     * Observation Schedule Changed
     */
    @:native("BtdrvGattCharacteristicUuidType_ObservationScheduleChanged")
    extern public static var BtdrvGattCharacteristicUuidType_ObservationScheduleChanged(default, never):Int;

    /**
     * Current Elapsed Time
     */
    @:native("BtdrvGattCharacteristicUuidType_CurrentElapsedTime")
    extern public static var BtdrvGattCharacteristicUuidType_CurrentElapsedTime(default, never):Int;

    /**
     * Health Sensor Features
     */
    @:native("BtdrvGattCharacteristicUuidType_HealthSensorFeatures")
    extern public static var BtdrvGattCharacteristicUuidType_HealthSensorFeatures(default, never):Int;

    /**
     * GHS Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_GhsControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_GhsControlPoint(default, never):Int;

    /**
     * LE GATT Security Levels
     */
    @:native("BtdrvGattCharacteristicUuidType_LeGattSecurityLevels")
    extern public static var BtdrvGattCharacteristicUuidType_LeGattSecurityLevels(default, never):Int;

    /**
     * ESL Address
     */
    @:native("BtdrvGattCharacteristicUuidType_EslAddress")
    extern public static var BtdrvGattCharacteristicUuidType_EslAddress(default, never):Int;

    /**
     * AP Sync Key Material
     */
    @:native("BtdrvGattCharacteristicUuidType_ApSyncKeyMaterial")
    extern public static var BtdrvGattCharacteristicUuidType_ApSyncKeyMaterial(default, never):Int;

    /**
     * ESL Response Key Material
     */
    @:native("BtdrvGattCharacteristicUuidType_EslResponseKeyMaterial")
    extern public static var BtdrvGattCharacteristicUuidType_EslResponseKeyMaterial(default, never):Int;

    /**
     * ESL Current Absolute Time
     */
    @:native("BtdrvGattCharacteristicUuidType_EslCurrentAbsoluteTime")
    extern public static var BtdrvGattCharacteristicUuidType_EslCurrentAbsoluteTime(default, never):Int;

    /**
     * ESL Display Information
     */
    @:native("BtdrvGattCharacteristicUuidType_EslDisplayInformation")
    extern public static var BtdrvGattCharacteristicUuidType_EslDisplayInformation(default, never):Int;

    /**
     * ESL Image Information
     */
    @:native("BtdrvGattCharacteristicUuidType_EslImageInformation")
    extern public static var BtdrvGattCharacteristicUuidType_EslImageInformation(default, never):Int;

    /**
     * ESL Sensor Information
     */
    @:native("BtdrvGattCharacteristicUuidType_EslSensorInformation")
    extern public static var BtdrvGattCharacteristicUuidType_EslSensorInformation(default, never):Int;

    /**
     * ESL LED Information
     */
    @:native("BtdrvGattCharacteristicUuidType_EslLedInformation")
    extern public static var BtdrvGattCharacteristicUuidType_EslLedInformation(default, never):Int;

    /**
     * ESL Control Point
     */
    @:native("BtdrvGattCharacteristicUuidType_EslControlPoint")
    extern public static var BtdrvGattCharacteristicUuidType_EslControlPoint(default, never):Int;

    /**
     * UDI for Medical Devices
     */
    @:native("BtdrvGattCharacteristicUuidType_UdiForMedicalDevices")
    extern public static var BtdrvGattCharacteristicUuidType_UdiForMedicalDevices(default, never):Int;
}

/**
 * GattDescriptorUuidType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("BtdrvGattDescriptorUuidType")
extern class BtdrvGattDescriptorUuidType {
    /**
     * Characteristic Extended Properties
     */
    @:native("BtdrvGattDescriptorUuidType_CharacteristicExtendedProperties")
    extern public static var BtdrvGattDescriptorUuidType_CharacteristicExtendedProperties(default, never):Int;

    /**
     * Characteristic User Description
     */
    @:native("BtdrvGattDescriptorUuidType_CharacteristicUserDescription")
    extern public static var BtdrvGattDescriptorUuidType_CharacteristicUserDescription(default, never):Int;

    /**
     * Client Characteristic Configuration
     */
    @:native("BtdrvGattDescriptorUuidType_ClientCharacteristicConfiguration")
    extern public static var BtdrvGattDescriptorUuidType_ClientCharacteristicConfiguration(default, never):Int;

    /**
     * Server Characteristic Configuration
     */
    @:native("BtdrvGattDescriptorUuidType_ServerCharacteristicConfiguration")
    extern public static var BtdrvGattDescriptorUuidType_ServerCharacteristicConfiguration(default, never):Int;

    /**
     * Characteristic Presentation Format
     */
    @:native("BtdrvGattDescriptorUuidType_CharacteristicPresentationFormat")
    extern public static var BtdrvGattDescriptorUuidType_CharacteristicPresentationFormat(default, never):Int;

    /**
     * Characteristic Aggregate Format
     */
    @:native("BtdrvGattDescriptorUuidType_CharacteristicAggregateFormat")
    extern public static var BtdrvGattDescriptorUuidType_CharacteristicAggregateFormat(default, never):Int;

    /**
     * Valid Range
     */
    @:native("BtdrvGattDescriptorUuidType_ValidRange")
    extern public static var BtdrvGattDescriptorUuidType_ValidRange(default, never):Int;

    /**
     * External Report Reference
     */
    @:native("BtdrvGattDescriptorUuidType_ExternalReportReference")
    extern public static var BtdrvGattDescriptorUuidType_ExternalReportReference(default, never):Int;

    /**
     * Report Reference
     */
    @:native("BtdrvGattDescriptorUuidType_ReportReference")
    extern public static var BtdrvGattDescriptorUuidType_ReportReference(default, never):Int;

    /**
     * Number of Digitals
     */
    @:native("BtdrvGattDescriptorUuidType_NumberOfDigitals")
    extern public static var BtdrvGattDescriptorUuidType_NumberOfDigitals(default, never):Int;

    /**
     * Value Trigger Setting
     */
    @:native("BtdrvGattDescriptorUuidType_ValueTriggerSetting")
    extern public static var BtdrvGattDescriptorUuidType_ValueTriggerSetting(default, never):Int;

    /**
     * Environmental Sensing Configuration
     */
    @:native("BtdrvGattDescriptorUuidType_EnvironmentalSensingConfiguration")
    extern public static var BtdrvGattDescriptorUuidType_EnvironmentalSensingConfiguration(default, never):Int;

    /**
     * Environmental Sensing Measurement
     */
    @:native("BtdrvGattDescriptorUuidType_EnvironmentalSensingMeasurement")
    extern public static var BtdrvGattDescriptorUuidType_EnvironmentalSensingMeasurement(default, never):Int;

    /**
     * Environmental Sensing Trigger Setting
     */
    @:native("BtdrvGattDescriptorUuidType_EnvironmentalSensingTriggerSetting")
    extern public static var BtdrvGattDescriptorUuidType_EnvironmentalSensingTriggerSetting(default, never):Int;

    /**
     * Time Trigger Setting
     */
    @:native("BtdrvGattDescriptorUuidType_TimeTriggerSetting")
    extern public static var BtdrvGattDescriptorUuidType_TimeTriggerSetting(default, never):Int;

    /**
     * Complete BR-EDR Transport Block Data
     */
    @:native("BtdrvGattDescriptorUuidType_CompleteBrEdrTransportBlockData")
    extern public static var BtdrvGattDescriptorUuidType_CompleteBrEdrTransportBlockData(default, never):Int;

    /**
     * Observation Schedule
     */
    @:native("BtdrvGattDescriptorUuidType_ObservationSchedule")
    extern public static var BtdrvGattDescriptorUuidType_ObservationSchedule(default, never):Int;

    /**
     * Valid Range and Accuracy
     */
    @:native("BtdrvGattDescriptorUuidType_ValidRangeAndAccuracy")
    extern public static var BtdrvGattDescriptorUuidType_ValidRangeAndAccuracy(default, never):Int;
}
