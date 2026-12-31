// news.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.kernel.Event;
import switchLib.sf.Service;

/**
 * NewsServiceType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsServiceType")
extern class NewsServiceType {
    /**
     * Initializes news:a
     */
    @:native("NewsServiceType_Administrator")
    extern public static var NewsServiceType_Administrator(default, never):Int;

    /**
     * Initializes news:c
     */
    @:native("NewsServiceType_Configuration")
    extern public static var NewsServiceType_Configuration(default, never):Int;

    /**
     * Initializes news:m
     */
    @:native("NewsServiceType_Manager")
    extern public static var NewsServiceType_Manager(default, never):Int;

    /**
     * Initializes news:p
     */
    @:native("NewsServiceType_Post")
    extern public static var NewsServiceType_Post(default, never):Int;

    /**
     * Initializes news:v
     */
    @:native("NewsServiceType_Viewer")
    extern public static var NewsServiceType_Viewer(default, never):Int;
}

/**
 * NewsTopicName structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsTopicName")
@:structAccess
extern class NewsTopicName {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NewsNewlyArrivedEventHolder structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsNewlyArrivedEventHolder")
@:structAccess
extern class NewsNewlyArrivedEventHolder {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NewsDataService structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsDataService")
@:structAccess
extern class NewsDataService {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NewsDatabaseService structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsDatabaseService")
@:structAccess
extern class NewsDatabaseService {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NewsOverwriteEventHolder structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsOverwriteEventHolder")
@:structAccess
extern class NewsOverwriteEventHolder {
    /**
     * set high watermark
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NewsRecordV1 structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsRecordV1")
@:structAccess
extern class NewsRecordV1 {
    /**
     * received_at
     */
    @:native("received_at")
    extern public var received_at:Int64;

    /**
     * read
     */
    @:native("read")
    extern public var read:Int32;

    /**
     * newly
     */
    @:native("newly")
    extern public var newly:Int32;
    @:native("displayed")
    extern public var displayed:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * NewsRecord structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("NewsRecord")
@:structAccess
extern class NewsRecord {
    /**
     * topic_id
     */
    @:native("topic_id")
    extern public var topic_id:NewsTopicName;

    /**
     * received_at
     */
    @:native("received_at")
    extern public var received_at:Int64;

    /**
     * Padding / reserved space.
     */
    @:native("pad_0")
    extern public var pad_0:Int64;

    /**
     * decoration_type
     */
    @:native("decoration_type")
    extern public var decoration_type:Int32;

    /**
     * read
     */
    @:native("read")
    extern public var read:Int32;

    /**
     * newly
     */
    @:native("newly")
    extern public var newly:Int32;
    @:native("displayed")
    extern public var displayed:Int32;

    /**
     * feedback
     */
    @:native("feedback")
    extern public var feedback:Int32;

    /**
     * Padding / reserved space.
     */
    @:native("pad_1")
    extern public var pad_1:Int32;

    /**
     * extra_1
     */
    @:native("extra_1")
    extern public var extra_1:Int32;

    /**
     * extra_2
     */
    @:native("extra_2")
    extern public var extra_2:Int32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author Behemoth
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class News {
    /**
     * @return ResultType
     */
    @:native("newsClearStorage")
    extern public static function newsClearStorage():ResultType;

    /**
     * @return ResultType
     */
    @:native("newsClearSubscriptionStatusAll")
    extern public static function newsClearSubscriptionStatusAll():ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("newsCreateNewlyArrivedEventHolder")
    extern public static function newsCreateNewlyArrivedEventHolder(out:Pointer<NewsNewlyArrivedEventHolder>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("newsCreateNewsDataService")
    extern public static function newsCreateNewsDataService(out:Pointer<NewsDataService>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("newsCreateNewsDatabaseService")
    extern public static function newsCreateNewsDatabaseService(out:Pointer<NewsDatabaseService>):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("newsCreateOverwriteEventHolder")
    extern public static function newsCreateOverwriteEventHolder(out:Pointer<NewsOverwriteEventHolder>):ResultType;

    /**
     * @param srv
     */
    @:native("newsDataClose")
    extern public static function newsDataClose(srv:Pointer<NewsDataService>):Void;

    /**
     * @param srv
     * @param size
     *
     * @return ResultType
     */
    @:native("newsDataGetSize")
    extern public static function newsDataGetSize(srv:Pointer<NewsDataService>, size:Pointer<UInt64>):ResultType;

    /**
     * @param srv
     * @param file_name
     *
     * @return ResultType
     */
    @:native("newsDataOpen")
    extern public static function newsDataOpen(srv:Pointer<NewsDataService>, file_name:ConstCharStar):ResultType;

    /**
     * @param srv
     * @param record
     *
     * @return ResultType
     */
    @:native("newsDataOpenWithNewsRecord")
    extern public static function newsDataOpenWithNewsRecord(srv:Pointer<NewsDataService>, record:Pointer<NewsRecord>):ResultType;

    /**
     * @param srv
     * @param record
     *
     * @return ResultType
     */
    @:native("newsDataOpenWithNewsRecordV1")
    extern public static function newsDataOpenWithNewsRecordV1(srv:Pointer<NewsDataService>, record:Pointer<NewsRecordV1>):ResultType;

    /**
     * @param srv
     * @param bytes_read
     * @param offset
     * @param out
     * @param out_size
     *
     * @return ResultType
     */
    @:native("newsDataRead")
    extern public static function newsDataRead(srv:Pointer<NewsDataService>, bytes_read:Pointer<UInt64>, offset:UInt64, out:Pointer<Void>, out_size:SizeT):ResultType;

    /**
     * @param srv
     */
    @:native("newsDatabaseClose")
    extern public static function newsDatabaseClose(srv:Pointer<NewsDatabaseService>):Void;

    /**
     * @param srv
     * @param filter
     * @param count
     *
     * @return ResultType
     */
    @:native("newsDatabaseCount")
    extern public static function newsDatabaseCount(srv:Pointer<NewsDatabaseService>, filter:ConstCharStar, count:Pointer<UInt32>):ResultType;

    /**
     * @param srv
     * @param out
     * @param max_count
     * @param where
     * @param order
     * @param count
     * @param offset
     *
     * @return ResultType
     */
    @:native("newsDatabaseGetList")
    extern public static function newsDatabaseGetList(srv:Pointer<NewsDatabaseService>, out:Pointer<NewsRecord>, max_count:UInt32, where:ConstCharStar, order:ConstCharStar, count:Pointer<UInt32>, offset:UInt32):ResultType;

    /**
     * @param srv
     * @param out
     * @param max_count
     * @param where
     * @param order
     * @param count
     * @param offset
     *
     * @return ResultType
     */
    @:native("newsDatabaseGetListV1")
    extern public static function newsDatabaseGetListV1(srv:Pointer<NewsDatabaseService>, out:Pointer<NewsRecordV1>, max_count:UInt32, where:ConstCharStar, order:ConstCharStar, count:Pointer<UInt32>, offset:UInt32):ResultType;
    @:native("newsExit")
    extern public static function newsExit():Void;

    /**
     * @param version
     *
     * @return ResultType
     */
    @:native("newsGetDatabaseVersion")
    extern public static function newsGetDatabaseVersion(version:Pointer<UInt32>):ResultType;

    /**
     * @param buffer
     * @param size
     * @param out
     *
     * @return ResultType
     */
    @:native("newsGetNewsDatabaseDump")
    extern public static function newsGetNewsDatabaseDump(buffer:Pointer<Void>, size:UInt64, out:Pointer<UInt64>):ResultType;

    /**
     * @param current
     * @param total
     *
     * @return ResultType
     */
    @:native("newsGetSavedataUsage")
    extern public static function newsGetSavedataUsage(current:Pointer<UInt64>, total:Pointer<UInt64>):ResultType;

    /**
     * @param filter
     * @param status
     *
     * @return ResultType
     */
    @:native("newsGetSubscriptionStatus")
    extern public static function newsGetSubscriptionStatus(filter:ConstCharStar, status:Pointer<UInt32>):ResultType;

    /**
     * @param channel
     * @param out_count
     * @param out
     * @param max_count
     *
     * @return ResultType
     */
    @:native("newsGetTopicList")
    extern public static function newsGetTopicList(channel:UInt32, out_count:Pointer<UInt32>, out:Pointer<NewsTopicName>, max_count:UInt32):ResultType;

    /**
     * @param service_type
     *
     * @return ResultType
     */
    @:native("newsInitialize")
    extern public static function newsInitialize(service_type:Int):ResultType;

    /**
     * @param out
     *
     * @return ResultType
     */
    @:native("newsIsSystemUpdateRequired")
    extern public static function newsIsSystemUpdateRequired(out:Pointer<Bool>):ResultType;

    /**
     * @param srv
     */
    @:native("newsNewlyArrivedEventHolderClose")
    extern public static function newsNewlyArrivedEventHolderClose(srv:Pointer<NewsNewlyArrivedEventHolder>):Void;

    /**
     * @param srv
     * @param out
     *
     * @return ResultType
     */
    @:native("newsNewlyArrivedEventHolderGet")
    extern public static function newsNewlyArrivedEventHolderGet(srv:Pointer<NewsNewlyArrivedEventHolder>, out:Pointer<Event>):ResultType;

    /**
     * @param srv
     */
    @:native("newsOverwriteEventHolderClose")
    extern public static function newsOverwriteEventHolderClose(srv:Pointer<NewsOverwriteEventHolder>):Void;

    /**
     * @param srv
     * @param out
     *
     * @return ResultType
     */
    @:native("newsOverwriteEventHolderGet")
    extern public static function newsOverwriteEventHolderGet(srv:Pointer<NewsOverwriteEventHolder>, out:Pointer<Event>):ResultType;

    /**
     * @param news
     * @param size
     *
     * @return ResultType
     */
    @:native("newsPostLocalNews")
    extern public static function newsPostLocalNews(news:ConstPointer<CppVoid>, size:SizeT):ResultType;

    /**
     * @param filter
     *
     * @return ResultType
     */
    @:native("newsRequestImmediateReception")
    extern public static function newsRequestImmediateReception(filter:ConstCharStar):ResultType;

    /**
     * @param program_id
     * @param passphrase
     *
     * @return ResultType
     */
    @:native("newsSetPassphrase")
    extern public static function newsSetPassphrase(program_id:UInt64, passphrase:ConstCharStar):ResultType;

    /**
     * @param filter
     * @param status
     *
     * @return ResultType
     */
    @:native("newsSetSubscriptionStatus")
    extern public static function newsSetSubscriptionStatus(filter:ConstCharStar, status:UInt32):ResultType;
}
