// hosversion.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author fincs
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
extern class Hosversion {
    public static inline function HOSVER_MAJOR(version:UInt32):UInt32 return ((version >>> 16) & 0xFF);
    public static inline function HOSVER_MINOR(version:UInt32):UInt32 return ((version >>> 8) & 0xFF);
    public static inline function HOSVER_MICRO(version:UInt32):UInt32 return (version & 0xFF);
    public static inline function MAKEHOSVERSION(major:UInt8, minor:UInt8, micro:UInt8):UInt32 return ((cast major : UInt32) << 16) | ((cast minor : UInt32) << 8) | (cast micro : UInt32);
    public static inline function hosversionGetMajor():UInt32 return HOSVER_MAJOR(hosversionGet());
    public static inline function hosversionGetMinor():UInt32 return HOSVER_MINOR(hosversionGet());

    /**
     * Returns the current HOS version that was previously set with hosversionSet. If version
     * initialization fails during startup (such as in the case set:sys is not available), this
     * function returns zero.
     *
     * @see switchLib.runtime.Hosversion.hosversionSet
     *
     * @return UInt32
     */
    @:native("hosversionGet")
    extern public static function hosversionGet():UInt32;

    /**
     * Sets or overrides the current HOS version. This function is normally called automatically by
     * libnx on startup with the version info obtained with setsysGetFirmwareVersion.
     *
     * @param version
     *
     * @see switchLib.services.Set.setsysGetFirmwareVersion
     */
    @:native("hosversionSet")
    extern public static function hosversionSet(version:UInt32):Void;

    /**
     * Returns true if the current HOS version is equal to or above the specified major/minor/micro
     * version.
     *
     * @param major
     * @param minor
     * @param micro
     *
     * @return Bool
     */
    @:native("hosversionAtLeast")
    extern public static function hosversionAtLeast(major:UInt8, minor:UInt8, micro:UInt8):Bool;

    /**
     * Returns true if the current HOS version is earlier than the specified major/minor/micro
     * version.
     *
     * @param major
     * @param minor
     * @param micro
     *
     * @return Bool
     */
    @:native("hosversionBefore")
    extern public static function hosversionBefore(major:UInt8, minor:UInt8, micro:UInt8):Bool;

    /**
     * Returns true if the current HOS version is between the two specified major versions, i.e.
     * [major1, major2).
     *
     * @param major1
     * @param major2
     *
     * @return Bool
     */
    @:native("hosversionBetween")
    extern public static function hosversionBetween(major1:UInt8, major2:UInt8):Bool;

    /**
     * Returns whether the current HOS version is augmented by running the Atmosphère custom
     * firmware.
     *
     * @return Bool
     */
    @:native("hosversionIsAtmosphere")
    extern public static function hosversionIsAtmosphere():Bool;
}
