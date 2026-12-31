// mii.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.Types;

/**
 * MiiVer3StoreData structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiVer3StoreData")
@:structAccess
extern class MiiVer3StoreData {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MiiServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiServiceType")
extern class MiiServiceType {
    /**
     * Initializes mii:e.
     */
    @:native("MiiServiceType_System")
    extern public static var MiiServiceType_System(default, never):Int;

    /**
     * Initializes mii:u.
     */
    @:native("MiiServiceType_User")
    extern public static var MiiServiceType_User(default, never):Int;
}

/**
 * Mii age.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiAge")
extern class MiiAge {
    /**
     * Young
     */
    @:native("MiiAge_Young")
    extern public static var MiiAge_Young(default, never):Int;

    /**
     * Normal
     */
    @:native("MiiAge_Normal")
    extern public static var MiiAge_Normal(default, never):Int;

    /**
     * Old
     */
    @:native("MiiAge_Old")
    extern public static var MiiAge_Old(default, never):Int;

    /**
     * All of them
     */
    @:native("MiiAge_All")
    extern public static var MiiAge_All(default, never):Int;
}

/**
 * Mii gender.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiGender")
extern class MiiGender {
    /**
     * Male
     */
    @:native("MiiGender_Male")
    extern public static var MiiGender_Male(default, never):Int;

    /**
     * Female
     */
    @:native("MiiGender_Female")
    extern public static var MiiGender_Female(default, never):Int;

    /**
     * Both of them
     */
    @:native("MiiGender_All")
    extern public static var MiiGender_All(default, never):Int;
}

/**
 * Mii face color.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiFaceColor")
extern class MiiFaceColor {
    /**
     * Black
     */
    @:native("MiiFaceColor_Black")
    extern public static var MiiFaceColor_Black(default, never):Int;

    /**
     * White
     */
    @:native("MiiFaceColor_White")
    extern public static var MiiFaceColor_White(default, never):Int;

    /**
     * Asian
     */
    @:native("MiiFaceColor_Asian")
    extern public static var MiiFaceColor_Asian(default, never):Int;

    /**
     * All of them
     */
    @:native("MiiFaceColor_All")
    extern public static var MiiFaceColor_All(default, never):Int;
}

/**
 * MiiSourceFlag structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiSourceFlag")
extern class MiiSourceFlag {
    /**
     * Miis created by the user
     */
    @:native("MiiSourceFlag_Database")
    extern public static var MiiSourceFlag_Database(default, never):Int;

    /**
     * Default console miis
     */
    @:native("MiiSourceFlag_Default")
    extern public static var MiiSourceFlag_Default(default, never):Int;

    /**
     * All of them
     */
    @:native("MiiSourceFlag_All")
    extern public static var MiiSourceFlag_All(default, never):Int;
}

/**
 * MiiSpecialKeyCode structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiSpecialKeyCode")
extern class MiiSpecialKeyCode {
    /**
     * Normal miis
     */
    @:native("MiiSpecialKeyCode_Normal")
    extern public static var MiiSpecialKeyCode_Normal(default, never):Int;

    /**
     * Special miis
     */
    @:native("MiiSpecialKeyCode_Special")
    extern public static var MiiSpecialKeyCode_Special(default, never):Int;
}

/**
 * @author XorTroll
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Mii {
    /**
     * Initialize mii.
     *
     * @param service_type
     *
     * @return ResultType
     */
    @:native("miiInitialize")
    extern public static function miiInitialize(service_type:Int):ResultType;

    /**
     * Exit mii.
     */
    @:native("miiExit")
    extern public static function miiExit():Void;

    /**
     * Gets the Service object for the actual mii service session.
     *
     * @return Pointer<Service>
     */
    @:native("miiGetServiceSession")
    extern public static function miiGetServiceSession():Pointer<Service>;

    /**
     * Opens a mii database.
     *
     * @param out Database.
     * @param key_code Mii key code filter.
     *
     * @return ResultType
     */
    @:native("miiOpenDatabase")
    extern public static function miiOpenDatabase(out:Pointer<MiiDatabase>, key_code:Int):ResultType;

    /**
     * Returns whether the mii database is updated.
     *
     * @param db Database.
     * @param out_updated Whether the mii database is updated.
     * @param flag Source flag.
     *
     * @return ResultType
     */
    @:native("miiDatabaseIsUpdated")
    extern public static function miiDatabaseIsUpdated(db:Pointer<MiiDatabase>, out_updated:Pointer<Bool>, flag:Int):ResultType;

    /**
     * Returns whether the mii database is full.
     *
     * @param db Database.
     * @param out_full Whether the mii database is full.
     *
     * @return ResultType
     */
    @:native("miiDatabaseIsFull")
    extern public static function miiDatabaseIsFull(db:Pointer<MiiDatabase>, out_full:Pointer<Bool>):ResultType;

    /**
     * Returns number of miis in the database with the specified source flag.
     *
     * @param db Database.
     * @param out_count Out mii count.
     * @param flag Source flag.
     *
     * @return ResultType
     */
    @:native("miiDatabaseGetCount")
    extern public static function miiDatabaseGetCount(db:Pointer<MiiDatabase>, out_count:Pointer<Int32>, flag:Int):ResultType;

    /**
     * Reads mii charinfo data from the specified source flag.
     *
     * @param db Database.
     * @param flag Source flag.
     * @param out_infos Output mii charinfo array.
     * @param count Number of mii chainfos to read.
     * @param total_out Number of mii charinfos which were actually read.
     *
     * @return ResultType
     */
    @:native("miiDatabaseGet1")
    extern public static function miiDatabaseGet1(db:Pointer<MiiDatabase>, flag:Int, out_infos:Pointer<MiiCharInfo>, count:Int32, total_out:Pointer<Int32>):ResultType;

    /**
     * Generates a random mii charinfo (doesn't register it in the console database).
     *
     * @param db Database.
     * @param age Mii's age.
     * @param gender Mii's gender.
     * @param face_color Mii's face color.
     * @param out_info Out mii charinfo data.
     *
     * @return ResultType
     */
    @:native("miiDatabaseBuildRandom")
    extern public static function miiDatabaseBuildRandom(db:Pointer<MiiDatabase>, age:Int, gender:Int, face_color:Int, out_info:Pointer<MiiCharInfo>):ResultType;

    /**
     * Closes a mii database.
     *
     * @param db
     */
    @:native("miiDatabaseClose")
    extern public static function miiDatabaseClose(db:Pointer<MiiDatabase>):Void;
}

/**
 * MiiCharInfo structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiCharInfo")
@:structAccess
extern class MiiCharInfo {
    /**
     * create_id
     */
    @:native("create_id")
    extern public var create_id:MiiCreateId;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x26")
    extern public var unk_x26:UInt8;

    /**
     * mii_color
     */
    @:native("mii_color")
    extern public var mii_color:UInt8;

    /**
     * mii_sex
     */
    @:native("mii_sex")
    extern public var mii_sex:UInt8;

    /**
     * mii_height
     */
    @:native("mii_height")
    extern public var mii_height:UInt8;

    /**
     * mii_width
     */
    @:native("mii_width")
    extern public var mii_width:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x2b")
    extern public var unk_x2b:RawPointer<UInt8>;

    /**
     * mii_face_shape
     */
    @:native("mii_face_shape")
    extern public var mii_face_shape:UInt8;

    /**
     * mii_face_color
     */
    @:native("mii_face_color")
    extern public var mii_face_color:UInt8;

    /**
     * mii_wrinkles_style
     */
    @:native("mii_wrinkles_style")
    extern public var mii_wrinkles_style:UInt8;

    /**
     * mii_makeup_style
     */
    @:native("mii_makeup_style")
    extern public var mii_makeup_style:UInt8;

    /**
     * mii_hair_style
     */
    @:native("mii_hair_style")
    extern public var mii_hair_style:UInt8;

    /**
     * mii_hair_color
     */
    @:native("mii_hair_color")
    extern public var mii_hair_color:UInt8;

    /**
     * mii_has_hair_flipped
     */
    @:native("mii_has_hair_flipped")
    extern public var mii_has_hair_flipped:UInt8;

    /**
     * mii_eye_style
     */
    @:native("mii_eye_style")
    extern public var mii_eye_style:UInt8;

    /**
     * mii_eye_color
     */
    @:native("mii_eye_color")
    extern public var mii_eye_color:UInt8;

    /**
     * mii_eye_size
     */
    @:native("mii_eye_size")
    extern public var mii_eye_size:UInt8;

    /**
     * mii_eye_thickness
     */
    @:native("mii_eye_thickness")
    extern public var mii_eye_thickness:UInt8;

    /**
     * mii_eye_angle
     */
    @:native("mii_eye_angle")
    extern public var mii_eye_angle:UInt8;

    /**
     * mii_eye_pos_x
     */
    @:native("mii_eye_pos_x")
    extern public var mii_eye_pos_x:UInt8;

    /**
     * mii_eye_pos_y
     */
    @:native("mii_eye_pos_y")
    extern public var mii_eye_pos_y:UInt8;

    /**
     * mii_eyebrow_style
     */
    @:native("mii_eyebrow_style")
    extern public var mii_eyebrow_style:UInt8;

    /**
     * mii_eyebrow_color
     */
    @:native("mii_eyebrow_color")
    extern public var mii_eyebrow_color:UInt8;

    /**
     * mii_eyebrow_size
     */
    @:native("mii_eyebrow_size")
    extern public var mii_eyebrow_size:UInt8;

    /**
     * mii_eyebrow_thickness
     */
    @:native("mii_eyebrow_thickness")
    extern public var mii_eyebrow_thickness:UInt8;

    /**
     * mii_eyebrow_angle
     */
    @:native("mii_eyebrow_angle")
    extern public var mii_eyebrow_angle:UInt8;

    /**
     * mii_eyebrow_pos_x
     */
    @:native("mii_eyebrow_pos_x")
    extern public var mii_eyebrow_pos_x:UInt8;

    /**
     * mii_eyebrow_pos_y
     */
    @:native("mii_eyebrow_pos_y")
    extern public var mii_eyebrow_pos_y:UInt8;

    /**
     * mii_nose_style
     */
    @:native("mii_nose_style")
    extern public var mii_nose_style:UInt8;

    /**
     * mii_nose_size
     */
    @:native("mii_nose_size")
    extern public var mii_nose_size:UInt8;

    /**
     * mii_nose_pos
     */
    @:native("mii_nose_pos")
    extern public var mii_nose_pos:UInt8;

    /**
     * mii_mouth_style
     */
    @:native("mii_mouth_style")
    extern public var mii_mouth_style:UInt8;

    /**
     * mii_mouth_color
     */
    @:native("mii_mouth_color")
    extern public var mii_mouth_color:UInt8;

    /**
     * mii_mouth_size
     */
    @:native("mii_mouth_size")
    extern public var mii_mouth_size:UInt8;

    /**
     * mii_mouth_thickness
     */
    @:native("mii_mouth_thickness")
    extern public var mii_mouth_thickness:UInt8;

    /**
     * mii_mouth_pos
     */
    @:native("mii_mouth_pos")
    extern public var mii_mouth_pos:UInt8;

    /**
     * mii_facial_hair_color
     */
    @:native("mii_facial_hair_color")
    extern public var mii_facial_hair_color:UInt8;

    /**
     * mii_beard_style
     */
    @:native("mii_beard_style")
    extern public var mii_beard_style:UInt8;

    /**
     * mii_mustache_style
     */
    @:native("mii_mustache_style")
    extern public var mii_mustache_style:UInt8;

    /**
     * mii_mustache_size
     */
    @:native("mii_mustache_size")
    extern public var mii_mustache_size:UInt8;

    /**
     * mii_mustache_pos
     */
    @:native("mii_mustache_pos")
    extern public var mii_mustache_pos:UInt8;

    /**
     * mii_glasses_style
     */
    @:native("mii_glasses_style")
    extern public var mii_glasses_style:UInt8;

    /**
     * mii_glasses_color
     */
    @:native("mii_glasses_color")
    extern public var mii_glasses_color:UInt8;

    /**
     * mii_glasses_size
     */
    @:native("mii_glasses_size")
    extern public var mii_glasses_size:UInt8;

    /**
     * mii_glasses_pos
     */
    @:native("mii_glasses_pos")
    extern public var mii_glasses_pos:UInt8;

    /**
     * mii_has_mole
     */
    @:native("mii_has_mole")
    extern public var mii_has_mole:UInt8;

    /**
     * mii_mole_size
     */
    @:native("mii_mole_size")
    extern public var mii_mole_size:UInt8;

    /**
     * mii_mole_pos_x
     */
    @:native("mii_mole_pos_x")
    extern public var mii_mole_pos_x:UInt8;

    /**
     * mii_mole_pos_y
     */
    @:native("mii_mole_pos_y")
    extern public var mii_mole_pos_y:UInt8;

    /**
     * Padding / reserved space.
     */
    @:native("unk_x57")
    extern public var unk_x57:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MiiStoreData structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiDatabase")
@:structAccess
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiStoreData")
@:structAccess
extern class MiiStoreData {
    /**
     * data
     */
    @:native("data")
    extern public var data:RawPointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MiiDatabase structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiDatabase")
@:structAccess
extern class MiiDatabase {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MiiNfpStoreDataExtension structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiNfpStoreDataExtension")
@:structAccess
extern class MiiNfpStoreDataExtension {
    /**
     * faceline_color
     */
    @:native("faceline_color")
    extern public var faceline_color:UInt8;

    /**
     * hair_color
     */
    @:native("hair_color")
    extern public var hair_color:UInt8;

    /**
     * eye_color
     */
    @:native("eye_color")
    extern public var eye_color:UInt8;

    /**
     * eyebrow_color
     */
    @:native("eyebrow_color")
    extern public var eyebrow_color:UInt8;

    /**
     * mouth_color
     */
    @:native("mouth_color")
    extern public var mouth_color:UInt8;

    /**
     * beard_color
     */
    @:native("beard_color")
    extern public var beard_color:UInt8;

    /**
     * glass_color
     */
    @:native("glass_color")
    extern public var glass_color:UInt8;

    /**
     * glass_type
     */
    @:native("glass_type")
    extern public var glass_type:UInt8;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * MiiCreateId structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("MiiCreateId")
@:structAccess
extern class MiiCreateId {
    /**
     * uuid
     */
    @:native("uuid")
    extern public var uuid:Uuid;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
