// env.h

package switchLib.runtime;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.services.Ldr;
import switchLib.services.Acc;

/**
 * Structure representing an entry in the homebrew environment configuration.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ConfigEntry")
@:structAccess
extern class ConfigEntry {
    /**
     * Type of entry
     */
    @:native("Key")
    extern public var Key:UInt32;

    /**
     * Entry flags
     */
    @:native("Flags")
    extern public var Flags:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Env {
    /**
     * Parses the homebrew loader environment block (internally called).
     *
     * @param ctx Reserved.
     * @param main_thread Reserved.
     * @param saved_lr Reserved.
     */
    @:native("envSetup")
    extern public static function envSetup(ctx:CppVoid, main_thread :UInt32, saved_lr:LoaderReturnFn):Void;

    /**
     * Returns information text about the loader, if present.
     *
     * @return ConstCharStar
     */
    @:native("envGetLoaderInfo")
    extern public static function envGetLoaderInfo():ConstCharStar;

    /**
     * Returns the size of the loader information text.
     *
     * @return UInt64
     */
    @:native("envGetLoaderInfoSize")
    extern public static function envGetLoaderInfoSize():UInt64;

    /**
     * Returns true if the application is running as NSO, otherwise NRO.
     *
     * @return Bool
     */
    @:native("envIsNso")
    extern public static function envIsNso():Bool;

    /**
     * Returns true if the environment has a heap override.
     *
     * @return Bool
     */
    @:native("envHasHeapOverride")
    extern public static function envHasHeapOverride():Bool;

    /**
     * Returns the address of the overriden heap.
     *
     * @return Pointer<Void>
     */
    @:native("envGetHeapOverrideAddr")
    extern public static function envGetHeapOverrideAddr():Pointer<Void>;

    /**
     * Returns the size of the overriden heap.
     *
     * @return UInt64
     */
    @:native("envGetHeapOverrideSize")
    extern public static function envGetHeapOverrideSize():UInt64;

    /**
     * Returns true if the environment has an argv array.
     *
     * @return Bool
     */
    @:native("envHasArgv")
    extern public static function envHasArgv():Bool;

    /**
     * Returns the pointer to the argv array.
     *
     * @return Pointer<Void>
     */
    @:native("envGetArgv")
    extern public static function envGetArgv():Pointer<Void>;

    /**
     * Returns whether a syscall is hinted to be available.
     *
     * @param svc Syscall number to test.
     *
     * @return Bool true if the syscall is available.
     */
    @:native("envIsSyscallHinted")
    extern public static function envIsSyscallHinted(svc:Int):Bool;

    /**
     * Returns the loader's return function, to be called on program exit.
     *
     * @return LoaderReturnFn
     */
    @:native("envGetExitFuncPtr")
    extern public static function envGetExitFuncPtr():LoaderReturnFn;

    /**
     * Sets the return function to be called on program exit.
     *
     * @param addr
     */
    @:native("envSetExitFuncPtr")
    extern public static function envSetExitFuncPtr(addr:LoaderReturnFn):Void;

    /**
     * Configures the next homebrew application to load.
     *
     * @param path Path to the next homebrew application to load (.nro).
     * @param argv Argument string to pass.
     *
     * @return ResultType
     */
    @:native("envSetNextLoad")
    extern public static function envSetNextLoad(path:ConstCharStar, argv:ConstCharStar):ResultType;

    /**
     * Returns true if the environment supports envSetNextLoad.
     *
     * @return Bool
     */
    @:native("envHasNextLoad")
    extern public static function envHasNextLoad():Bool;

    /**
     * Returns the Result from the last NRO.
     *
     * @return ResultType
     */
    @:native("envGetLastLoadResult")
    extern public static function envGetLastLoadResult():ResultType;

    /**
     * Returns true if the environment provides a random seed.
     *
     * @return Bool
     */
    @:native("envHasRandomSeed")
    extern public static function envHasRandomSeed():Bool;

    /**
     * Retrieves the random seed provided by the environment.
     *
     * @param out Pointer to a u64[2] buffer which will contain the random seed on return.
     */
    @:native("envGetRandomSeed")
    extern public static function envGetRandomSeed(out:RawPointer<UInt64>):Void;

    /**
     * Returns a pointer to the user id storage area (if present).
     *
     * @return Pointer<AccountUid>
     */
    @:native("envGetUserIdStorage")
    extern public static function envGetUserIdStorage():Pointer<AccountUid>;

    /**
     * Retrieves the handle to the main thread.
     *
     * @return UInt32
     */
    @:native("envGetMainThreadHandle")
    extern public static function envGetMainThreadHandle():UInt32;

    /**
     * Returns the handle to the running homebrew process.
     *
     * @return UInt32
     */
    @:native("envGetOwnProcessHandle")
    extern public static function envGetOwnProcessHandle():UInt32;
}
