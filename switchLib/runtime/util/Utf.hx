// utf.h

package switchLib.runtime.util;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * @author mtheall
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Utf {
    /**
     * @param out Output codepoint
     * @param in_ Input sequence
     *
     * @return Int number of input code units consumed
     * @return Int -1 for error
     */
    @:native("decode_utf8")
    extern public static function decode_utf8(out:Pointer<UInt32>, in_:ConstPointer<UInt8>):Int;

    /**
     * @param out Output codepoint
     * @param in_ Input sequence
     *
     * @return Int number of input code units consumed
     * @return Int -1 for error
     */
    @:native("decode_utf16")
    extern public static function decode_utf16(out:Pointer<UInt32>, in_:ConstPointer<UInt16>):Int;

    /**
     * \a out must be able to store 4 code units
     *
     * @param out Output sequence
     * @param input Input codepoint
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("encode_utf8")
    extern public static function encode_utf8(out:Pointer<UInt8>, input:UInt32):Int;

    /**
     * \a out must be able to store 2 code units
     *
     * @param out Output sequence
     * @param input Input codepoint
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("encode_utf16")
    extern public static function encode_utf16(out:Pointer<UInt16>, input:UInt32):Int;

    /**
     * Fills the output buffer up to \a len code units.
     * Returns the number of code units that the input would produce;
     * if it returns greater than \a len, the output has been
     * truncated.
     *
     * \a out is not null-terminated
     *
     * @param out Output sequence
     * @param in_ Input sequence (null-terminated)
     * @param len Output length
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("utf8_to_utf16")
    extern public static function utf8_to_utf16(out:Pointer<UInt16>, in_:ConstPointer<UInt8>, len:SizeT):Int;

    /**
     * Fills the output buffer up to \a len code units.
     * Returns the number of code units that the input would produce;
     * if it returns greater than \a len, the output has been
     * truncated.
     *
     * \a out is not null-terminated
     *
     * @param out Output sequence
     * @param in_ Input sequence (null-terminated)
     * @param len Output length
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("utf8_to_utf32")
    extern public static function utf8_to_utf32(out:Pointer<UInt32>, in_:ConstPointer<UInt8>, len:SizeT):Int;

    /**
     * Fills the output buffer up to \a len code units.
     * Returns the number of code units that the input would produce;
     * if it returns greater than \a len, the output has been
     * truncated.
     *
     * \a out is not null-terminated
     *
     * @param out Output sequence
     * @param in_ Input sequence (null-terminated)
     * @param len Output length
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("utf16_to_utf8")
    extern public static function utf16_to_utf8(out:Pointer<UInt8>, in_:ConstPointer<UInt16>, len:SizeT):Int;

    /**
     * Fills the output buffer up to \a len code units.
     * Returns the number of code units that the input would produce;
     * if it returns greater than \a len, the output has been
     * truncated.
     *
     * \a out is not null-terminated
     *
     * @param out Output sequence
     * @param in_ Input sequence (null-terminated)
     * @param len Output length
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("utf16_to_utf32")
    extern public static function utf16_to_utf32(out:Pointer<UInt32>, in_:ConstPointer<UInt16>, len:SizeT):Int;

    /**
     * Fills the output buffer up to \a len code units.
     * Returns the number of code units that the input would produce;
     * if it returns greater than \a len, the output has been
     * truncated.
     *
     * \a out is not null-terminated
     *
     * @param out Output sequence
     * @param in_ Input sequence (null-terminated)
     * @param len Output length
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("utf32_to_utf8")
    extern public static function utf32_to_utf8(out:Pointer<UInt8>, in_:ConstPointer<UInt32>, len:SizeT):Int;

    /**
     * \a out is not null-terminated
     *
     * @param out Output sequence
     * @param in_ Input sequence (null-terminated)
     * @param len Output length
     *
     * @return Int number of output code units produced
     * @return Int -1 for error
     */
    @:native("utf32_to_utf16")
    extern public static function utf32_to_utf16(out:Pointer<UInt16>, in_:ConstPointer<UInt32>, len:SizeT):Int;
}
