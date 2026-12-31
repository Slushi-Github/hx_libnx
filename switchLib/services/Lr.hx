// lr.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.services.Ncm;

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Lr {
    /**
     * Initialize lr.
     *
     * @return ResultType
     */
    @:native("lrInitialize")
    extern public static function lrInitialize():ResultType;

    /**
     * Exit lr.
     */
    @:native("lrExit")
    extern public static function lrExit():Void;

    /**
     * Gets the Service object for the actual lr service session.
     *
     * @return Pointer<Service>
     */
    @:native("lrGetServiceSession")
    extern public static function lrGetServiceSession():Pointer<Service>;

    /**
     * @param storage
     * @param out
     *
     * @return ResultType
     */
    @:native("lrOpenLocationResolver")
    extern public static function lrOpenLocationResolver(storage:NcmStorageId, out:Pointer<LrLocationResolver>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("lrOpenRegisteredLocationResolver")
    extern public static function lrOpenRegisteredLocationResolver(out:Pointer<LrRegisteredLocationResolver>):ResultType;

    /**
     * @param lr
     * @param tid
     * @param out
     *
     * @return ResultType
     */
    @:native("lrLrResolveProgramPath")
    extern public static function lrLrResolveProgramPath(lr:Pointer<LrLocationResolver>, tid:UInt64, out:Pointer<Char>):ResultType;

    /**
     * @param lr
     * @param tid
     * @param path
     *
     * @return ResultType
     */
    @:native("lrLrRedirectProgramPath")
    extern public static function lrLrRedirectProgramPath(lr:Pointer<LrLocationResolver>, tid:UInt64, path:ConstCharStar):ResultType;

    /**
     * @param lr
     * @param tid
     * @param out
     *
     * @return ResultType
     */
    @:native("lrLrResolveApplicationControlPath")
    extern public static function lrLrResolveApplicationControlPath(lr:Pointer<LrLocationResolver>, tid:UInt64, out:Pointer<Char>):ResultType;

    /**
     * @param lr
     * @param tid
     * @param out
     *
     * @return ResultType
     */
    @:native("lrLrResolveApplicationHtmlDocumentPath")
    extern public static function lrLrResolveApplicationHtmlDocumentPath(lr:Pointer<LrLocationResolver>, tid:UInt64, out:Pointer<Char>):ResultType;

    /**
     * @param lr
     * @param tid
     * @param out
     *
     * @return ResultType
     */
    @:native("lrLrResolveDataPath")
    extern public static function lrLrResolveDataPath(lr:Pointer<LrLocationResolver>, tid:UInt64, out:Pointer<Char>):ResultType;

    /**
     * @param lr
     * @param tid
     * @param tid2
     * @param path
     *
     * @return ResultType
     */
    @:native("lrLrRedirectApplicationControlPath")
    extern public static function lrLrRedirectApplicationControlPath(lr:Pointer<LrLocationResolver>, tid:UInt64, tid2:UInt64, path:ConstCharStar):ResultType;

    /**
     * @param lr
     * @param tid
     * @param tid2
     * @param path
     *
     * @return ResultType
     */
    @:native("lrLrRedirectApplicationHtmlDocumentPath")
    extern public static function lrLrRedirectApplicationHtmlDocumentPath(lr:Pointer<LrLocationResolver>, tid:UInt64, tid2:UInt64, path:ConstCharStar):ResultType;

    /**
     * @param lr
     * @param tid
     * @param out
     *
     * @return ResultType
     */
    @:native("lrLrResolveApplicationLegalInformationPath")
    extern public static function lrLrResolveApplicationLegalInformationPath(lr:Pointer<LrLocationResolver>, tid:UInt64, out:Pointer<Char>):ResultType;

    /**
     * @param lr
     * @param tid
     * @param tid2
     * @param path
     *
     * @return ResultType
     */
    @:native("lrLrRedirectApplicationLegalInformationPath")
    extern public static function lrLrRedirectApplicationLegalInformationPath(lr:Pointer<LrLocationResolver>, tid:UInt64, tid2:UInt64, path:ConstCharStar):ResultType;

    /**
     * @param lr
     *
     * @return ResultType
     */
    @:native("lrLrRefresh")
    extern public static function lrLrRefresh(lr:Pointer<LrLocationResolver>):ResultType;

    /**
     * Only available on [5.0.0+].
     *
     * @param lr
     * @param tid
     *
     * @return ResultType
     */
    @:native("lrLrEraseProgramRedirection")
    extern public static function lrLrEraseProgramRedirection(lr:Pointer<LrLocationResolver>, tid:UInt64):ResultType;

    /**
     * @param reg
     * @param tid
     * @param out
     *
     * @return ResultType
     */
    @:native("lrRegLrResolveProgramPath")
    extern public static function lrRegLrResolveProgramPath(reg:Pointer<LrRegisteredLocationResolver>, tid:UInt64, out:Pointer<Char>):ResultType;
}

/**
 * LrLocationResolver structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LrLocationResolver")
@:structAccess
extern class LrLocationResolver {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * LrRegisteredLocationResolver structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("LrRegisteredLocationResolver")
@:structAccess
extern class LrRegisteredLocationResolver {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
