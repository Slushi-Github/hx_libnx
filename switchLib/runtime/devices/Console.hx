// console.h

package switchLib.runtime.devices;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * Console debug devices supported by libnx.
 */

/**
 * @author yellows8
 * @author WinterMute
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("debugDevice")
extern class DebugDevice {
    /**
     * Swallows prints to stderr
     */
    @:native("debugDevice_NULL")
    extern public static var debugDevice_NULL(default, never):Int;

    /**
     * Outputs stderr debug statements using svcOutputDebugString, which can then be captured by
     * interactive debuggers
     */
    @:native("debugDevice_SVC")
    extern public static var debugDevice_SVC(default, never):Int;

    /**
     * Directs stderr debug statements to Switch console window
     */
    @:native("debugDevice_CONSOLE")
    extern public static var debugDevice_CONSOLE(default, never):Int;
}

/**
 * Console structure used to store the state of a console render context.
 *
 * Default values from consoleGetDefault();
 *
 * @code PrintConsole defaultConsole = { //Font: { default_font_bin, //font gfx 0, //first ascii
 * character in the set 256, //number of characters in the font set 16, //tile width 16, //tile
 * height }, NULL, //renderer 0,0, //cursorX cursorY 0,0, //prevcursorX prevcursorY 80, //console
 * width 45, //console height 0,  //window x 0,  //window y 80, //window width 45, //window height
 * 3, //tab size 7, // foreground color 0, // background color 0, // flags false //console
 * initialized };
 * @endcode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PrintConsole")
@:structAccess
extern class PrintConsole {
    /**
     * Font of the console
     */
    @:native("font")
    extern public var font:ConsoleFont;

    /**
     * Renderer of the console
     */
    @:native("renderer")
    extern public var renderer:RawPointer<ConsoleRenderer>;

    /**
     * Current X location of the cursor (as a tile offset by default)
     */
    @:native("cursorX")
    extern public var cursorX:Int;

    /**
     * Current Y location of the cursor (as a tile offset by default)
     */
    @:native("cursorY")
    extern public var cursorY:Int;

    /**
     * Internal state
     */
    @:native("prevCursorX")
    extern public var prevCursorX:Int;

    /**
     * Internal state
     */
    @:native("prevCursorY")
    extern public var prevCursorY:Int;

    /**
     * Width of the console hardware layer in characters
     */
    @:native("consoleWidth")
    extern public var consoleWidth:Int;

    /**
     * Height of the console hardware layer in characters
     */
    @:native("consoleHeight")
    extern public var consoleHeight:Int;

    /**
     * Window X location in characters
     */
    @:native("windowX")
    extern public var windowX:Int;

    /**
     * Window Y location in characters
     */
    @:native("windowY")
    extern public var windowY:Int;

    /**
     * Window width in characters
     */
    @:native("windowWidth")
    extern public var windowWidth:Int;

    /**
     * Window height in characters
     */
    @:native("windowHeight")
    extern public var windowHeight:Int;

    /**
     * Size of a tab
     */
    @:native("tabSize")
    extern public var tabSize:Int;

    /**
     * Foreground color
     */
    @:native("fg")
    extern public var fg:UInt16;

    /**
     * Background color
     */
    @:native("bg")
    extern public var bg:UInt16;

    /**
     * Reverse/bright flags
     */
    @:native("flags")
    extern public var flags:Int;

    /**
     * True if the console is initialized
     */
    @:native("consoleInitialised")
    extern public var consoleInitialised:Bool;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * A font struct for the console.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ConsoleFont")
@:structAccess
extern class ConsoleFont {
    /**
     * A pointer to the font graphics
     */
    @:native("gfx")
    extern public var gfx:RawPointer<CppVoid>;

    /**
     * Offset to the first valid character in the font table
     */
    @:native("asciiOffset")
    extern public var asciiOffset:UInt16;

    /**
     * Number of characters in the font graphics
     */
    @:native("numChars")
    extern public var numChars:UInt16;

    /**
     * tileWidth
     */
    @:native("tileWidth")
    extern public var tileWidth:UInt16;

    /**
     * tileHeight
     */
    @:native("tileHeight")
    extern public var tileHeight:UInt16;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Renderer interface for the console.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("ConsoleRenderer")
@:structAccess
extern class ConsoleRenderer {
    /**
     * init
     */
    @:native("init")
    extern public var init:RawPointer<CppVoid>;

    /**
     * deinit
     */
    @:native("deinit")
    extern public var deinit:RawPointer<CppVoid>;

    /**
     * drawChar
     */
    @:native("drawChar")
    extern public var drawChar:RawPointer<CppVoid>;

    /**
     * scrollWindow
     */
    @:native("scrollWindow")
    extern public var scrollWindow:RawPointer<CppVoid>;

    /**
     * flushAndSwap
     */
    @:native("flushAndSwap")
    extern public var flushAndSwap:RawPointer<CppVoid>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Console structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Console")
extern class Console {
    /**
     * CONSOLE RESET
     */
    @:native("CONSOLE_RESET")
    extern public static var CONSOLE_RESET:String;

    /**
     * CONSOLE BLACK
     */
    @:native("CONSOLE_BLACK")
    extern public static var CONSOLE_BLACK:String;

    /**
     * CONSOLE RED
     */
    @:native("CONSOLE_RED")
    extern public static var CONSOLE_RED:String;

    /**
     * CONSOLE GREEN
     */
    @:native("CONSOLE_GREEN")
    extern public static var CONSOLE_GREEN:String;

    /**
     * CONSOLE YELLOW
     */
    @:native("CONSOLE_YELLOW")
    extern public static var CONSOLE_YELLOW:String;

    /**
     * CONSOLE BLUE
     */
    @:native("CONSOLE_BLUE")
    extern public static var CONSOLE_BLUE:String;
    @:native("CONSOLE_MAGENTA")
    extern public static var CONSOLE_MAGENTA:String;

    /**
     * CONSOLE CYAN
     */
    @:native("CONSOLE_CYAN")
    extern public static var CONSOLE_CYAN:String;

    /**
     * CONSOLE WHITE
     */
    @:native("CONSOLE_WHITE")
    extern public static var CONSOLE_WHITE:String;

    /**
     * CONSOLE COLOR BOLD
     */
    @:native("CONSOLE_COLOR_BOLD")
    extern public static var CONSOLE_COLOR_BOLD:Int;

    /**
     * CONSOLE COLOR FAINT
     */
    @:native("CONSOLE_COLOR_FAINT")
    extern public static var CONSOLE_COLOR_FAINT:Int;

    /**
     * CONSOLE ITALIC
     */
    @:native("CONSOLE_ITALIC")
    extern public static var CONSOLE_ITALIC:Int;

    /**
     * CONSOLE UNDERLINE
     */
    @:native("CONSOLE_UNDERLINE")
    extern public static var CONSOLE_UNDERLINE:Int;

    /**
     * CONSOLE BLINK SLOW
     */
    @:native("CONSOLE_BLINK_SLOW")
    extern public static var CONSOLE_BLINK_SLOW:Int;
    @:native("CONSOLE_BLINK_FAST")
    extern public static var CONSOLE_BLINK_FAST:Int;

    /**
     * CONSOLE COLOR REVERSE
     */
    @:native("CONSOLE_COLOR_REVERSE")
    extern public static var CONSOLE_COLOR_REVERSE:Int;

    /**
     * CONSOLE CONCEAL
     */
    @:native("CONSOLE_CONCEAL")
    extern public static var CONSOLE_CONCEAL:Int;

    /**
     * CONSOLE CROSSED OUT
     */
    @:native("CONSOLE_CROSSED_OUT")
    extern public static var CONSOLE_CROSSED_OUT:Int;

    /**
     * CONSOLE FG CUSTOM
     */
    @:native("CONSOLE_FG_CUSTOM")
    extern public static var CONSOLE_FG_CUSTOM:Int;

    /**
     * CONSOLE BG CUSTOM
     */
    @:native("CONSOLE_BG_CUSTOM")
    extern public static var CONSOLE_BG_CUSTOM:Int;
    @:native("CONSOLE_COLOR_FG_BRIGHT")
    extern public static var CONSOLE_COLOR_FG_BRIGHT:Int;

    /**
     * CONSOLE COLOR BG BRIGHT
     */
    @:native("CONSOLE_COLOR_BG_BRIGHT")
    extern public static var CONSOLE_COLOR_BG_BRIGHT:Int;

    /**
     * Initialise the console.
     *
     * @param console A pointer to the console data to initialize (if it's NULL, the default console
     * will be used).
     *
     * @return Pointer<PrintConsole> A pointer to the current console.
     */
    @:native("consoleInit")
    extern public static function consoleInit(console:Pointer<PrintConsole>):Pointer<PrintConsole>;

    /**
     * Deinitialise the console.
     *
     * @param console A pointer to the console data to initialize (if it's NULL, the default console
     * will be used).
     */
    @:native("consoleExit")
    extern public static function consoleExit(console:Pointer<PrintConsole>):Void;

    /**
     * Updates the console, submitting a new frame to the display.
     *
     * @param console A pointer to the console data to initialize (if it's NULL, the default console
     * will be used).
     *
     * @remark This function should be called periodically. Failure to call this function will
     * result in lack of screen updating.
     */
    @:native("consoleUpdate")
    extern public static function consoleUpdate(console:Pointer<PrintConsole>):Void;

    /**
     * Clears the screan by using printf("\x1b[2J");
     */
    @:native("consoleClear")
    extern public static function consoleClear():Void;

    /**
     * Make the specified console the render target.
     *
     * @param console A pointer to the console struct (must have been initialized with
     * consoleInit(PrintConsole* console)).
     *
     * @return Pointer<PrintConsole> A pointer to the previous console.
     */
    @:native("consoleSelect")
    extern public static function consoleSelect(console:Pointer<PrintConsole>):Pointer<PrintConsole>;

    /**
     * Gets a pointer to the console with the default values.
     * This should only be used when using a single console or without changing the console that is
     * returned, otherwise use consoleInit().
     *
     * @return Pointer<PrintConsole> A pointer to the console with the default values.
     */
    @:native("consoleGetDefault")
    extern public static function consoleGetDefault():Pointer<PrintConsole>;

    /**
     * Initializes debug console output on stderr to the specified device.
     *
     * @param device The debug device (or devices) to output debug print statements to.
     */
    @:native("consoleDebugInit")
    extern public static function consoleDebugInit(device:Int):Void;

    /**
     * Loads the font into the console.
     *
     * @param console Pointer to the console to update, if NULL it will update the current console.
     * @param font The font to load.
     */
    @:native("consoleSetFont")
    extern public static function consoleSetFont(console:Pointer<PrintConsole>, font:Pointer<ConsoleFont>):Void;

    /**
     * Sets the print window.
     *
     * @param console Console to set, if NULL it will set the current console window.
     * @param x X location of the window.
     * @param y Y location of the window.
     * @param width Width of the window.
     * @param height Height of the window.
     */
    @:native("consoleSetWindow")
    extern public static function consoleSetWindow(console:Pointer<PrintConsole>, x:Int, y:Int, width:Int, height:Int):Void;
}
