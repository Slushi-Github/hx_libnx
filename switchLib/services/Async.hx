// async.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.Service;
import switchLib.kernel.Event;
import switchLib.applets.Error;

/**
 * AsyncValue
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AsyncValue")
@:structAccess
extern class AsyncValue {
    /**
     * IAsyncValue
     */
    @:native("s")
    extern public var s:Service;

    /**
     * Event with autoclear=false.
     */
    @:native("event")
    extern public var event:Event;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * AsyncResult
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("AsyncResult")
@:structAccess
extern class AsyncResult {
    /**
     * IAsyncResult
     */
    @:native("s")
    extern public var s:Service;

    /**
     * Event with autoclear=false.
     */
    @:native("event")
    extern public var event:Event;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Async {
    /**
     * Close a AsyncValue.
     *
     * When the object is initialized, this uses asyncValueCancel then asyncValueWait with
     * timeout=UINT64_MAX.
     *
     * @param a AsyncValue
     *
     * @see switchLib.services.AsyncValue
     * @see switchLib.services.Async.asyncValueCancel
     * @see switchLib.services.Async.asyncValueWait
     */
    @:native("asyncValueClose")
    extern public static function asyncValueClose(a:Pointer<AsyncValue>):Void;

    /**
     * Waits for the async operation to finish using the specified timeout.
     *
     * @param a AsyncValue
     * @param timeout Timeout in nanoseconds. UINT64_MAX for no timeout.
     *
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("asyncValueWait")
    extern public static function asyncValueWait(a:Pointer<AsyncValue>, timeout:UInt64):ResultType;

    /**
     * Gets the value size.
     *
     * @param a AsyncValue
     * @param size Output size.
     *
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("asyncValueGetSize")
    extern public static function asyncValueGetSize(a:Pointer<AsyncValue>, size:Pointer<UInt64>):ResultType;

    /**
     * Gets the value.
     *
     * Prior to using the cmd, this uses asyncResultWait with timeout=UINT64_MAX.
     *
     * @param a AsyncValue
     * @param buffer Output buffer.
     * @param size Output buffer size.
     *
     * @see switchLib.services.Async.asyncResultWait
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("asyncValueGet")
    extern public static function asyncValueGet(a:Pointer<AsyncValue>, buffer:CppVoid, size:SizeT):ResultType;

    /**
     * Cancels the async operation.
     *
     * Used automatically by asyncValueClose.
     *
     * @param a AsyncValue
     *
     * @see switchLib.services.Async.asyncValueClose
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("asyncValueCancel")
    extern public static function asyncValueCancel(a:Pointer<AsyncValue>):ResultType;

    /**
     * Gets the ErrorContext.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncValue
     * @param context ErrorContext
     *
     * @see switchLib.applets.ErrorContext
     * @see switchLib.services.AsyncValue
     *
     * @return ResultType
     */
    @:native("asyncValueGetErrorContext")
    extern public static function asyncValueGetErrorContext(a:Pointer<AsyncValue>, context:Pointer<ErrorContext>):ResultType;

    /**
     * Close a AsyncResult.
     *
     * When the object is initialized, this uses asyncResultCancel then asyncResultWait with
     * timeout=UINT64_MAX.
     *
     * @param a AsyncResult
     *
     * @see switchLib.services.AsyncResult
     * @see switchLib.services.Async.asyncResultCancel
     * @see switchLib.services.Async.asyncResultWait
     */
    @:native("asyncResultClose")
    extern public static function asyncResultClose(a:Pointer<AsyncResult>):Void;

    /**
     * Waits for the async operation to finish using the specified timeout.
     *
     * @param a AsyncResult
     * @param timeout Timeout in nanoseconds. UINT64_MAX for no timeout.
     *
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("asyncResultWait")
    extern public static function asyncResultWait(a:Pointer<AsyncResult>, timeout:UInt64):ResultType;

    /**
     * Gets the Result.
     *
     * Prior to using the cmd, this uses asyncResultWait with timeout=UINT64_MAX.
     *
     * @param a AsyncResult
     *
     * @see switchLib.services.Async.asyncResultWait
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("asyncResultGet")
    extern public static function asyncResultGet(a:Pointer<AsyncResult>):ResultType;

    /**
     * Cancels the async operation.
     *
     * Used automatically by asyncResultClose.
     *
     * @param a AsyncResult
     *
     * @see switchLib.services.Async.asyncResultClose
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("asyncResultCancel")
    extern public static function asyncResultCancel(a:Pointer<AsyncResult>):ResultType;

    /**
     * Gets the ErrorContext.
     *
     * Only available on [4.0.0+].
     *
     * @param a AsyncResult
     * @param context ErrorContext
     *
     * @see switchLib.applets.ErrorContext
     * @see switchLib.services.AsyncResult
     *
     * @return ResultType
     */
    @:native("asyncResultGetErrorContext")
    extern public static function asyncResultGetErrorContext(a:Pointer<AsyncResult>, context:Pointer<ErrorContext>):ResultType;
}
