// nxlink.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author WinterMute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("netinet/in.h")
@:include("switch.h")
@:native("in_addr")
@:structAccess
extern class InAddr {
    /**
     * s_addr
     */
    @:native("s_addr")
    extern public var s_addr:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Nxlink structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("netinet/in.h")
@:include("switch.h")
extern class Nxlink {
    /**
     * Address of the host connected through nxlink
     */
    @:native("__nxlink_host")
    extern public static var nxlink_host:InAddr;

    /**
     * NXLINK SERVER PORT
     */
    @:native("NXLINK_SERVER_PORT")
    extern public static var NXLINK_SERVER_PORT:Int;

    /**
     * NXLINK CLIENT PORT
     */
    @:native("NXLINK_CLIENT_PORT")
    extern public static var NXLINK_CLIENT_PORT:Int;

    /**
     * Same as nxlinkConnectToHost but redirecting both stdout/stderr.
     *
     * @see switchLib.runtime.Nxlink.nxlinkConnectToHost
     *
     * @return Int
     */
    @:native("nxlinkStdio")
    extern public static function nxlinkStdio():Int;

    /**
     * Same as nxlinkConnectToHost but redirecting only stderr.
     *
     * @see switchLib.runtime.Nxlink.nxlinkConnectToHost
     *
     * @return Int
     */
    @:native("nxlinkStdioForDebug")
    extern public static function nxlinkStdioForDebug():Int;

    /**
     * Connects to the nxlink host, setting up an output stream.
     *
     * The socket should be closed with close() during application cleanup.
     *
     * @param redirStdout Whether to redirect stdout to nxlink output.
     * @param redirStderr Whether to redirect stderr to nxlink output.
     *
     * @return Int Socket fd on success, negative number on failure.
     */
    @:native("nxlinkConnectToHost")
    extern public static function nxlinkConnectToHost(redirStdout:Bool, redirStderr:Bool):Int;
}
