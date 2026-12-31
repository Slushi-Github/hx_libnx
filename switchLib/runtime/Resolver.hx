// resolver.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Resolver structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Resolver {
    /**
     * Fetches the last resolver Switch result code of the current thread.
     *
     * @return ResultType
     */
    @:native("resolverGetLastResult")
    extern public static function resolverGetLastResult():ResultType;

    /**
     * Retrieves a handle used to cancel the next resolver command on the current thread.
     *
     * @return UInt32
     */
    @:native("resolverGetCancelHandle")
    extern public static function resolverGetCancelHandle():UInt32;

    /**
     * Retrieves whether service discovery is enabled for resolver commands on the current thread.
     *
     * @return Bool
     */
    @:native("resolverGetEnableServiceDiscovery")
    extern public static function resolverGetEnableServiceDiscovery():Bool;

    /**
     * [5.0.0+] Retrieves whether the DNS cache is used to resolve queries on the current thread
     * (not implemented).
     *
     * @return Bool
     */
    @:native("resolverGetEnableDnsCache")
    extern public static function resolverGetEnableDnsCache():Bool;

    /**
     * Enables or disables service discovery for the current thread.
     *
     * @param enable
     */
    @:native("resolverSetEnableServiceDiscovery")
    extern public static function resolverSetEnableServiceDiscovery(enable:Bool):Void;

    /**
     * [5.0.0+] Enables or disables the usage of the DNS cache on the current thread (not
     * implemented).
     *
     * @param enable
     */
    @:native("resolverSetEnableDnsCache")
    extern public static function resolverSetEnableDnsCache(enable:Bool):Void;

    /**
     * Cancels a previous resolver command (handle obtained with resolverGetCancelHandle prior to
     * calling the command).
     *
     * @param handle
     *
     * @see switchLib.runtime.Resolver.resolverGetCancelHandle
     *
     * @return ResultType
     */
    @:native("resolverCancel")
    extern public static function resolverCancel(handle:UInt32):ResultType;

    /**
     * [5.0.0+] Removes a hostname from the DNS cache (not implemented).
     *
     * @param hostname
     *
     * @return ResultType
     */
    @:native("resolverRemoveHostnameFromCache")
    extern public static function resolverRemoveHostnameFromCache(hostname:ConstCharStar):ResultType;

    /**
     * [5.0.0+] Removes an IP address from the DNS cache (not implemented).
     *
     * @param ip
     *
     * @return ResultType
     */
    @:native("resolverRemoveIpAddressFromCache")
    extern public static function resolverRemoveIpAddressFromCache(ip:UInt32):ResultType;
}
