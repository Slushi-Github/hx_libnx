// ssl.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;
import switchLib.*;
import switchLib.runtime.devices.Socket;

/**
 * BuiltInCertificateInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslBuiltInCertificateInfo")
@:structAccess
extern class SslBuiltInCertificateInfo {
    /**
     * SslCaCertificateId
     *
     * @see switchLib.services.SslCaCertificateId
     */
    @:native("cert_id")
    extern public var cert_id:UInt32;

    /**
     * SslTrustedCertStatus
     *
     * @see switchLib.services.SslTrustedCertStatus
     */
    @:native("status")
    extern public var status:UInt32;

    /**
     * CertificateSize
     */
    @:native("cert_size")
    extern public var cert_size:UInt64;

    /**
     * CertificateData (converted from an offset to a ptr), in DER format.
     */
    @:native("cert_data")
    extern public var cert_data:Pointer<UInt8>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SslServerCertDetailHeader
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslServerCertDetailHeader")
@:structAccess
extern class SslServerCertDetailHeader {
    /**
     * Magicnum.
     */
    @:native("magicnum")
    extern public var magicnum:UInt64;

    /**
     * Total certs.
     */
    @:native("cert_total")
    extern public var cert_total:UInt32;

    /**
     * Padding.
     */
    @:native("pad")
    extern public var pad:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SslServerCertDetailEntry
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslServerCertDetailEntry")
@:structAccess
extern class SslServerCertDetailEntry {
    /**
     * Size.
     */
    @:native("size")
    extern public var size:UInt32;

    /**
     * Offset.
     */
    @:native("offset")
    extern public var offset:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * Values for __nx_ssl_service_type, controls which ssl service to initialize.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslServiceType")
extern class SslServiceType {
    /**
     * Initialize the ssl service.
     */
    @:native("SslServiceType_Default")
    extern public static var SslServiceType_Default(default, never):Int;

    /**
     * [15.0.0+] Initialize the ssl:s service. On older versions this is the same as
     * ::SslServiceType_Default.
     */
    @:native("SslServiceType_System")
    extern public static var SslServiceType_System(default, never):Int;
}

/**
 * CaCertificateId
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslCaCertificateId")
extern class SslCaCertificateId {
    /**
     * [3.0.0+] All
     */
    @:native("SslCaCertificateId_All")
    extern public static var SslCaCertificateId_All(default, never):Int;

    /**
     * NintendoCAG3
     */
    @:native("SslCaCertificateId_NintendoCAG3")
    extern public static var SslCaCertificateId_NintendoCAG3(default, never):Int;

    /**
     * NintendoClass2CAG3
     */
    @:native("SslCaCertificateId_NintendoClass2CAG3")
    extern public static var SslCaCertificateId_NintendoClass2CAG3(default, never):Int;

    /**
     * [16.0.0+] "Nintendo Root CA G4"
     */
    @:native("SslCaCertificateId_NintendoRootCAG4")
    extern public static var SslCaCertificateId_NintendoRootCAG4(default, never):Int;

    /**
     * AmazonRootCA1
     */
    @:native("SslCaCertificateId_AmazonRootCA1")
    extern public static var SslCaCertificateId_AmazonRootCA1(default, never):Int;

    /**
     * StarfieldServicesRootCertificateAuthorityG2
     */
    @:native("SslCaCertificateId_StarfieldServicesRootCertificateAuthorityG2")
    extern public static var SslCaCertificateId_StarfieldServicesRootCertificateAuthorityG2(default, never):Int;

    /**
     * AddTrustExternalCARoot
     */
    @:native("SslCaCertificateId_AddTrustExternalCARoot")
    extern public static var SslCaCertificateId_AddTrustExternalCARoot(default, never):Int;

    /**
     * COMODOCertificationAuthority
     */
    @:native("SslCaCertificateId_COMODOCertificationAuthority")
    extern public static var SslCaCertificateId_COMODOCertificationAuthority(default, never):Int;

    /**
     * UTNDATACorpSGC
     */
    @:native("SslCaCertificateId_UTNDATACorpSGC")
    extern public static var SslCaCertificateId_UTNDATACorpSGC(default, never):Int;

    /**
     * UTNUSERFirstHardware
     */
    @:native("SslCaCertificateId_UTNUSERFirstHardware")
    extern public static var SslCaCertificateId_UTNUSERFirstHardware(default, never):Int;

    /**
     * BaltimoreCyberTrustRoot
     */
    @:native("SslCaCertificateId_BaltimoreCyberTrustRoot")
    extern public static var SslCaCertificateId_BaltimoreCyberTrustRoot(default, never):Int;

    /**
     * CybertrustGlobalRoot
     */
    @:native("SslCaCertificateId_CybertrustGlobalRoot")
    extern public static var SslCaCertificateId_CybertrustGlobalRoot(default, never):Int;

    /**
     * VerizonGlobalRootCA
     */
    @:native("SslCaCertificateId_VerizonGlobalRootCA")
    extern public static var SslCaCertificateId_VerizonGlobalRootCA(default, never):Int;

    /**
     * DigiCertAssuredIDRootCA
     */
    @:native("SslCaCertificateId_DigiCertAssuredIDRootCA")
    extern public static var SslCaCertificateId_DigiCertAssuredIDRootCA(default, never):Int;

    /**
     * DigiCertAssuredIDRootG2
     */
    @:native("SslCaCertificateId_DigiCertAssuredIDRootG2")
    extern public static var SslCaCertificateId_DigiCertAssuredIDRootG2(default, never):Int;

    /**
     * DigiCertGlobalRootCA
     */
    @:native("SslCaCertificateId_DigiCertGlobalRootCA")
    extern public static var SslCaCertificateId_DigiCertGlobalRootCA(default, never):Int;

    /**
     * DigiCertGlobalRootG2
     */
    @:native("SslCaCertificateId_DigiCertGlobalRootG2")
    extern public static var SslCaCertificateId_DigiCertGlobalRootG2(default, never):Int;

    /**
     * DigiCertHighAssuranceEVRootCA
     */
    @:native("SslCaCertificateId_DigiCertHighAssuranceEVRootCA")
    extern public static var SslCaCertificateId_DigiCertHighAssuranceEVRootCA(default, never):Int;

    /**
     * EntrustnetCertificationAuthority2048
     */
    @:native("SslCaCertificateId_EntrustnetCertificationAuthority2048")
    extern public static var SslCaCertificateId_EntrustnetCertificationAuthority2048(default, never):Int;

    /**
     * EntrustRootCertificationAuthority
     */
    @:native("SslCaCertificateId_EntrustRootCertificationAuthority")
    extern public static var SslCaCertificateId_EntrustRootCertificationAuthority(default, never):Int;

    /**
     * EntrustRootCertificationAuthorityG2
     */
    @:native("SslCaCertificateId_EntrustRootCertificationAuthorityG2")
    extern public static var SslCaCertificateId_EntrustRootCertificationAuthorityG2(default, never):Int;

    /**
     * GeoTrustGlobalCA2 ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_GeoTrustGlobalCA2")
    extern public static var SslCaCertificateId_GeoTrustGlobalCA2(default, never):Int;

    /**
     * GeoTrustGlobalCA ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_GeoTrustGlobalCA")
    extern public static var SslCaCertificateId_GeoTrustGlobalCA(default, never):Int;

    /**
     * GeoTrustPrimaryCertificationAuthorityG3 ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_GeoTrustPrimaryCertificationAuthorityG3")
    extern public static var SslCaCertificateId_GeoTrustPrimaryCertificationAuthorityG3(default, never):Int;

    /**
     * GeoTrustPrimaryCertificationAuthority ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_GeoTrustPrimaryCertificationAuthority")
    extern public static var SslCaCertificateId_GeoTrustPrimaryCertificationAuthority(default, never):Int;

    /**
     * GlobalSignRootCA
     */
    @:native("SslCaCertificateId_GlobalSignRootCA")
    extern public static var SslCaCertificateId_GlobalSignRootCA(default, never):Int;

    /**
     * GlobalSignRootCAR2
     */
    @:native("SslCaCertificateId_GlobalSignRootCAR2")
    extern public static var SslCaCertificateId_GlobalSignRootCAR2(default, never):Int;

    /**
     * GlobalSignRootCAR3
     */
    @:native("SslCaCertificateId_GlobalSignRootCAR3")
    extern public static var SslCaCertificateId_GlobalSignRootCAR3(default, never):Int;

    /**
     * GoDaddyClass2CertificationAuthority
     */
    @:native("SslCaCertificateId_GoDaddyClass2CertificationAuthority")
    extern public static var SslCaCertificateId_GoDaddyClass2CertificationAuthority(default, never):Int;

    /**
     * GoDaddyRootCertificateAuthorityG2
     */
    @:native("SslCaCertificateId_GoDaddyRootCertificateAuthorityG2")
    extern public static var SslCaCertificateId_GoDaddyRootCertificateAuthorityG2(default, never):Int;

    /**
     * StarfieldClass2CertificationAuthority
     */
    @:native("SslCaCertificateId_StarfieldClass2CertificationAuthority")
    extern public static var SslCaCertificateId_StarfieldClass2CertificationAuthority(default, never):Int;

    /**
     * StarfieldRootCertificateAuthorityG2
     */
    @:native("SslCaCertificateId_StarfieldRootCertificateAuthorityG2")
    extern public static var SslCaCertificateId_StarfieldRootCertificateAuthorityG2(default, never):Int;

    /**
     * thawtePrimaryRootCAG3 ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_thawtePrimaryRootCAG3")
    extern public static var SslCaCertificateId_thawtePrimaryRootCAG3(default, never):Int;

    /**
     * thawtePrimaryRootCA ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_thawtePrimaryRootCA")
    extern public static var SslCaCertificateId_thawtePrimaryRootCA(default, never):Int;

    /**
     * VeriSignClass3PublicPrimaryCertificationAuthorityG3 ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_VeriSignClass3PublicPrimaryCertificationAuthorityG3")
    extern public static var SslCaCertificateId_VeriSignClass3PublicPrimaryCertificationAuthorityG3(default, never):Int;

    /**
     * VeriSignClass3PublicPrimaryCertificationAuthorityG5 ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_VeriSignClass3PublicPrimaryCertificationAuthorityG5")
    extern public static var SslCaCertificateId_VeriSignClass3PublicPrimaryCertificationAuthorityG5(default, never):Int;

    /**
     * VeriSignUniversalRootCertificationAuthority ([8.0.0+] ::SslTrustedCertStatus is
     * ::SslTrustedCertStatus_EnabledNotTrusted)
     */
    @:native("SslCaCertificateId_VeriSignUniversalRootCertificationAuthority")
    extern public static var SslCaCertificateId_VeriSignUniversalRootCertificationAuthority(default, never):Int;

    /**
     * [6.0.0+] DSTRootCAX3
     */
    @:native("SslCaCertificateId_DSTRootCAX3")
    extern public static var SslCaCertificateId_DSTRootCAX3(default, never):Int;

    /**
     * [10.0.3+] "USERTrust RSA Certification Authority"
     */
    @:native("SslCaCertificateId_USERTrustRsaCertificationAuthority")
    extern public static var SslCaCertificateId_USERTrustRsaCertificationAuthority(default, never):Int;

    /**
     * [10.1.0+] "ISRG Root X10"
     */
    @:native("SslCaCertificateId_ISRGRootX10")
    extern public static var SslCaCertificateId_ISRGRootX10(default, never):Int;

    /**
     * [10.1.0+] "USERTrust ECC Certification Authority"
     */
    @:native("SslCaCertificateId_USERTrustEccCertificationAuthority")
    extern public static var SslCaCertificateId_USERTrustEccCertificationAuthority(default, never):Int;

    /**
     * [10.1.0+] "COMODO RSA Certification Authority"
     */
    @:native("SslCaCertificateId_COMODORsaCertificationAuthority")
    extern public static var SslCaCertificateId_COMODORsaCertificationAuthority(default, never):Int;

    /**
     * [10.1.0+] "COMODO ECC Certification Authority"
     */
    @:native("SslCaCertificateId_COMODOEccCertificationAuthority")
    extern public static var SslCaCertificateId_COMODOEccCertificationAuthority(default, never):Int;

    /**
     * [11.0.0+] "Amazon Root CA 2"
     */
    @:native("SslCaCertificateId_AmazonRootCA2")
    extern public static var SslCaCertificateId_AmazonRootCA2(default, never):Int;

    /**
     * [11.0.0+] "Amazon Root CA 3"
     */
    @:native("SslCaCertificateId_AmazonRootCA3")
    extern public static var SslCaCertificateId_AmazonRootCA3(default, never):Int;

    /**
     * [11.0.0+] "Amazon Root CA 4"
     */
    @:native("SslCaCertificateId_AmazonRootCA4")
    extern public static var SslCaCertificateId_AmazonRootCA4(default, never):Int;

    /**
     * [11.0.0+] "DigiCert Assured ID Root G3"
     */
    @:native("SslCaCertificateId_DigiCertAssuredIDRootG3")
    extern public static var SslCaCertificateId_DigiCertAssuredIDRootG3(default, never):Int;

    /**
     * [11.0.0+] "DigiCert Global Root G3"
     */
    @:native("SslCaCertificateId_DigiCertGlobalRootG3")
    extern public static var SslCaCertificateId_DigiCertGlobalRootG3(default, never):Int;

    /**
     * [11.0.0+] "DigiCert Trusted Root G4"
     */
    @:native("SslCaCertificateId_DigiCertTrustedRootG4")
    extern public static var SslCaCertificateId_DigiCertTrustedRootG4(default, never):Int;

    /**
     * [11.0.0+] "Entrust Root Certification Authority - EC1"
     */
    @:native("SslCaCertificateId_EntrustRootCertificationAuthorityEC1")
    extern public static var SslCaCertificateId_EntrustRootCertificationAuthorityEC1(default, never):Int;

    /**
     * [11.0.0+] "Entrust Root Certification Authority - G4"
     */
    @:native("SslCaCertificateId_EntrustRootCertificationAuthorityG4")
    extern public static var SslCaCertificateId_EntrustRootCertificationAuthorityG4(default, never):Int;

    /**
     * [11.0.0+] "GlobalSign ECC Root CA - R4"
     */
    @:native("SslCaCertificateId_GlobalSignECCRootCAR4")
    extern public static var SslCaCertificateId_GlobalSignECCRootCAR4(default, never):Int;

    /**
     * [11.0.0+] "GlobalSign ECC Root CA - R5"
     */
    @:native("SslCaCertificateId_GlobalSignECCRootCAR5")
    extern public static var SslCaCertificateId_GlobalSignECCRootCAR5(default, never):Int;

    /**
     * [11.0.0+] "GlobalSign ECC Root CA - R6"
     */
    @:native("SslCaCertificateId_GlobalSignECCRootCAR6")
    extern public static var SslCaCertificateId_GlobalSignECCRootCAR6(default, never):Int;

    /**
     * [11.0.0+] "GTS Root R1"
     */
    @:native("SslCaCertificateId_GTSRootR1")
    extern public static var SslCaCertificateId_GTSRootR1(default, never):Int;

    /**
     * [11.0.0+] "GTS Root R2"
     */
    @:native("SslCaCertificateId_GTSRootR2")
    extern public static var SslCaCertificateId_GTSRootR2(default, never):Int;

    /**
     * [11.0.0+] "GTS Root R3"
     */
    @:native("SslCaCertificateId_GTSRootR3")
    extern public static var SslCaCertificateId_GTSRootR3(default, never):Int;

    /**
     * [11.0.0+] "GTS Root R4"
     */
    @:native("SslCaCertificateId_GTSRootR4")
    extern public static var SslCaCertificateId_GTSRootR4(default, never):Int;

    /**
     * [12.0.0+] "Security Communication RootCA"
     */
    @:native("SslCaCertificateId_SecurityCommunicationRootCA")
    extern public static var SslCaCertificateId_SecurityCommunicationRootCA(default, never):Int;

    /**
     * [15.0.0+] "GlobalSign Root E4"
     */
    @:native("SslCaCertificateId_GlobalSignRootE4")
    extern public static var SslCaCertificateId_GlobalSignRootE4(default, never):Int;

    /**
     * [15.0.0+] "GlobalSign Root R4"
     */
    @:native("SslCaCertificateId_GlobalSignRootR4")
    extern public static var SslCaCertificateId_GlobalSignRootR4(default, never):Int;

    /**
     * [15.0.0+] "T-TeleSec GlobalRoot Class 2"
     */
    @:native("SslCaCertificateId_TTeleSecGlobalRootClass2")
    extern public static var SslCaCertificateId_TTeleSecGlobalRootClass2(default, never):Int;

    /**
     * [16.0.0+] "DigiCert TLS ECC P384 Root G5"
     */
    @:native("SslCaCertificateId_DigiCertTLSECCP384RootG5")
    extern public static var SslCaCertificateId_DigiCertTLSECCP384RootG5(default, never):Int;

    /**
     * [16.0.0+] "DigiCert TLS RSA4096 Root G5"
     */
    @:native("SslCaCertificateId_DigiCertTLSRSA4096RootG5")
    extern public static var SslCaCertificateId_DigiCertTLSRSA4096RootG5(default, never):Int;
}

/**
 * TrustedCertStatus
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslTrustedCertStatus")
extern class SslTrustedCertStatus {
    /**
     * Invalid
     */
    @:native("SslTrustedCertStatus_Invalid")
    extern public static var SslTrustedCertStatus_Invalid(default, never):Int;

    /**
     * Removed
     */
    @:native("SslTrustedCertStatus_Removed")
    extern public static var SslTrustedCertStatus_Removed(default, never):Int;

    /**
     * EnabledTrusted
     */
    @:native("SslTrustedCertStatus_EnabledTrusted")
    extern public static var SslTrustedCertStatus_EnabledTrusted(default, never):Int;

    /**
     * EnabledNotTrusted
     */
    @:native("SslTrustedCertStatus_EnabledNotTrusted")
    extern public static var SslTrustedCertStatus_EnabledNotTrusted(default, never):Int;

    /**
     * Revoked
     */
    @:native("SslTrustedCertStatus_Revoked")
    extern public static var SslTrustedCertStatus_Revoked(default, never):Int;
}

/**
 * FlushSessionCacheOptionType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslFlushSessionCacheOptionType")
extern class SslFlushSessionCacheOptionType {
    /**
     * SingleHost. Uses the input string.
     */
    @:native("SslFlushSessionCacheOptionType_SingleHost")
    extern public static var SslFlushSessionCacheOptionType_SingleHost(default, never):Int;

    /**
     * AllHosts. Doesn't use the input string.
     */
    @:native("SslFlushSessionCacheOptionType_AllHosts")
    extern public static var SslFlushSessionCacheOptionType_AllHosts(default, never):Int;
}

/**
 * DebugOptionType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslDebugOptionType")
extern class SslDebugOptionType {
    /**
     * AllowDisableVerifyOption
     */
    @:native("SslDebugOptionType_AllowDisableVerifyOption")
    extern public static var SslDebugOptionType_AllowDisableVerifyOption(default, never):Int;
}

/**
 * SslVersion. This is a bitmask which controls the min/max TLS versions to use, depending on which
 * lowest/highest bits are set (if Auto* isn't set).
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslVersion")
extern class SslVersion {
    /**
     * TLS version min = 1.0, max = 1.2.
     */
    @:native("SslVersion_Auto")
    extern public static var SslVersion_Auto(default, never):Int;

    /**
     * TLS 1.0.
     */
    @:native("SslVersion_TlsV10")
    extern public static var SslVersion_TlsV10(default, never):Int;

    /**
     * TLS 1.1.
     */
    @:native("SslVersion_TlsV11")
    extern public static var SslVersion_TlsV11(default, never):Int;

    /**
     * TLS 1.2.
     */
    @:native("SslVersion_TlsV12")
    extern public static var SslVersion_TlsV12(default, never):Int;

    /**
     * [11.0.0+] TLS 1.3.
     */
    @:native("SslVersion_TlsV13")
    extern public static var SslVersion_TlsV13(default, never):Int;

    /**
     * [11.0.0+] Same as Auto.
     */
    @:native("SslVersion_Auto24")
    extern public static var SslVersion_Auto24(default, never):Int;
}

/**
 * CertificateFormat
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslCertificateFormat")
extern class SslCertificateFormat {
    /**
     * Pem
     */
    @:native("SslCertificateFormat_Pem")
    extern public static var SslCertificateFormat_Pem(default, never):Int;

    /**
     * Der
     */
    @:native("SslCertificateFormat_Der")
    extern public static var SslCertificateFormat_Der(default, never):Int;
}

/**
 * InternalPki
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslInternalPki")
extern class SslInternalPki {
    /**
     * DeviceClientCertDefault. Enables using the DeviceCert.
     */
    @:native("SslInternalPki_DeviceClientCertDefault")
    extern public static var SslInternalPki_DeviceClientCertDefault(default, never):Int;
}

/**
 * ContextOption
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslContextOption")
extern class SslContextOption {
    /**
     * CrlImportDateCheckEnable. The default value at the time of sslCreateContext is value 1.
     *
     * @see switchLib.services.Ssl.sslCreateContext
     */
    @:native("SslContextOption_CrlImportDateCheckEnable")
    extern public static var SslContextOption_CrlImportDateCheckEnable(default, never):Int;
}

/**
 * VerifyOption. The default bitmask value at the time of sslContextCreateConnection is
 * ::SslVerifyOption_PeerCa | ::SslVerifyOption_HostName.
 * [5.0.0+] sslConnectionSetVerifyOption: (::SslVerifyOption_PeerCa | ::SslVerifyOption_HostName)
 * must be set, unless: ::SslOptionType_SkipDefaultVerify is set, or [9.0.0+]
 * ::SslDebugOptionType_AllowDisableVerifyOption is set.
 * [6.0.0+] sslConnectionSetVerifyOption: Following that, if ::SslVerifyOption_EvPolicyOid is set,
 * then the following options must be set (besides the previously mentioned one):
 * ::SslVerifyOption_PeerCa and ::SslVerifyOption_DateCheck.
 *
 * @see switchLib.services.Ssl.sslContextCreateConnection
 * @see switchLib.services.Ssl.sslConnectionSetVerifyOption
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslVerifyOption")
extern class SslVerifyOption {
    /**
     * PeerCa
     */
    @:native("SslVerifyOption_PeerCa")
    extern public static var SslVerifyOption_PeerCa(default, never):Int;

    /**
     * HostName
     */
    @:native("SslVerifyOption_HostName")
    extern public static var SslVerifyOption_HostName(default, never):Int;

    /**
     * DateCheck
     */
    @:native("SslVerifyOption_DateCheck")
    extern public static var SslVerifyOption_DateCheck(default, never):Int;

    /**
     * EvCertPartial
     */
    @:native("SslVerifyOption_EvCertPartial")
    extern public static var SslVerifyOption_EvCertPartial(default, never):Int;

    /**
     * [6.0.0+] EvPolicyOid
     */
    @:native("SslVerifyOption_EvPolicyOid")
    extern public static var SslVerifyOption_EvPolicyOid(default, never):Int;

    /**
     * [6.0.0+] EvCertFingerprint
     */
    @:native("SslVerifyOption_EvCertFingerprint")
    extern public static var SslVerifyOption_EvCertFingerprint(default, never):Int;
}

/**
 * IoMode. The default value at the time of sslContextCreateConnection is ::SslIoMode_Blocking.
 * The socket non-blocking flag is always set regardless of this field, this is only used internally
 * for calculating the timeout used by various cmds.
 *
 * @see switchLib.services.Ssl.sslContextCreateConnection
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslIoMode")
extern class SslIoMode {
    /**
     * Blocking. Timeout = 5 minutes.
     */
    @:native("SslIoMode_Blocking")
    extern public static var SslIoMode_Blocking(default, never):Int;

    /**
     * NonBlocking. Timeout = 0.
     */
    @:native("SslIoMode_NonBlocking")
    extern public static var SslIoMode_NonBlocking(default, never):Int;
}

/**
 * PollEvent
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslPollEvent")
extern class SslPollEvent {
    /**
     * Read
     */
    @:native("SslPollEvent_Read")
    extern public static var SslPollEvent_Read(default, never):Int;

    /**
     * Write
     */
    @:native("SslPollEvent_Write")
    extern public static var SslPollEvent_Write(default, never):Int;

    /**
     * Except
     */
    @:native("SslPollEvent_Except")
    extern public static var SslPollEvent_Except(default, never):Int;
}

/**
 * SessionCacheMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslSessionCacheMode")
extern class SslSessionCacheMode {
    /**
     * None
     */
    @:native("SslSessionCacheMode_None")
    extern public static var SslSessionCacheMode_None(default, never):Int;

    /**
     * SessionId
     */
    @:native("SslSessionCacheMode_SessionId")
    extern public static var SslSessionCacheMode_SessionId(default, never):Int;

    /**
     * SessionTicket
     */
    @:native("SslSessionCacheMode_SessionTicket")
    extern public static var SslSessionCacheMode_SessionTicket(default, never):Int;
}

/**
 * RenegotiationMode
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslRenegotiationMode")
extern class SslRenegotiationMode {
    /**
     * None
     */
    @:native("SslRenegotiationMode_None")
    extern public static var SslRenegotiationMode_None(default, never):Int;

    /**
     * Secure
     */
    @:native("SslRenegotiationMode_Secure")
    extern public static var SslRenegotiationMode_Secure(default, never):Int;
}

/**
 * OptionType. The default bool flags value for these at the time of sslContextCreateConnection is
 * cleared.
 *
 * @see switchLib.services.Ssl.sslContextCreateConnection
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslOptionType")
extern class SslOptionType {
    /**
     * DoNotCloseSocket. See sslConnectionSetSocketDescriptor. This is only available if
     * sslConnectionSetSocketDescriptor wasn't used yet.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     */
    @:native("SslOptionType_DoNotCloseSocket")
    extern public static var SslOptionType_DoNotCloseSocket(default, never):Int;

    /**
     * [3.0.0+] GetServerCertChain. See sslConnectionDoHandshake.
     *
     * @see switchLib.services.Ssl.sslConnectionDoHandshake
     */
    @:native("SslOptionType_GetServerCertChain")
    extern public static var SslOptionType_GetServerCertChain(default, never):Int;

    /**
     * [5.0.0+] SkipDefaultVerify. Checked by sslConnectionSetVerifyOption, see SslVerifyOption.
     *
     * @see switchLib.services.Ssl.sslConnectionSetVerifyOption
     * @see switchLib.services.SslVerifyOption
     */
    @:native("SslOptionType_SkipDefaultVerify")
    extern public static var SslOptionType_SkipDefaultVerify(default, never):Int;

    /**
     * [9.0.0+] EnableAlpn. Only available with sslConnectionSetOption.
     * sslConnectionSetSocketDescriptor should have been used prior to this - this will optionally
     * use state setup by that, without throwing an error if that cmd wasn't used.
     *
     * @see switchLib.services.Ssl.sslConnectionSetOption
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     */
    @:native("SslOptionType_EnableAlpn")
    extern public static var SslOptionType_EnableAlpn(default, never):Int;
}

/**
 * PrivateOptionType
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslPrivateOptionType")
extern class SslPrivateOptionType {
    /**
     * sslConnectionSetSessionCacheMode will throw an error if the input ::SslSessionCacheMode is
     * non-zero and this option flag is set.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSessionCacheMode
     */
    @:native("SslPrivateOptionType_DtlsSession")
    extern public static var SslPrivateOptionType_DtlsSession(default, never):Int;

    /**
     * [17.0.0+] This exclusively enables the cipher suite specified in the input u32 value passed
     * to sslConnectionSetPrivateOption (all other ciphers disabled).
     *
     * @see switchLib.services.Ssl.sslConnectionSetPrivateOption
     */
    @:native("SslPrivateOptionType_SetCipher")
    extern public static var SslPrivateOptionType_SetCipher(default, never):Int;
}

/**
 * AlpnProtoState
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslAlpnProtoState")
extern class SslAlpnProtoState {
    /**
     * NoSupport
     */
    @:native("SslAlpnProtoState_NoSupport")
    extern public static var SslAlpnProtoState_NoSupport(default, never):Int;

    /**
     * Negotiated
     */
    @:native("SslAlpnProtoState_Negotiated")
    extern public static var SslAlpnProtoState_Negotiated(default, never):Int;

    /**
     * NoOverlap
     */
    @:native("SslAlpnProtoState_NoOverlap")
    extern public static var SslAlpnProtoState_NoOverlap(default, never):Int;

    /**
     * Selected
     */
    @:native("SslAlpnProtoState_Selected")
    extern public static var SslAlpnProtoState_Selected(default, never):Int;

    /**
     * EarlyValue
     */
    @:native("SslAlpnProtoState_EarlyValue")
    extern public static var SslAlpnProtoState_EarlyValue(default, never):Int;
}

/**
 * @author yellows8
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Ssl {
    /**
     * Initialize ssl. A default value of 0x3 can be used for num_sessions. This must be 0x1-0x4.
     *
     * @param num_sessions
     *
     * @return ResultType
     */
    @:native("sslInitialize")
    extern public static function sslInitialize(num_sessions:UInt32):ResultType;

    /**
     * Exit ssl.
     */
    @:native("sslExit")
    extern public static function sslExit():Void;

    /**
     * Gets the Service object for the actual ssl service session.
     *
     * @return Pointer<Service>
     */
    @:native("sslGetServiceSession")
    extern public static function sslGetServiceSession():Pointer<Service>;

    /**
     * CreateContext
     *
     * The CertStore is used automatically, regardless of what cmds are used.
     *
     * @param c SslContext
     * @param ssl_version SslVersion
     *
     * @see switchLib.services.SslContext
     * @see switchLib.services.SslVersion
     *
     * @return ResultType
     */
    @:native("sslCreateContext")
    extern public static function sslCreateContext(c:Pointer<SslContext>, ssl_version:UInt32):ResultType;

    /**
     * GetContextCount
     *
     * Not used by official sw.
     *
     * @param out Output value.
     *
     * @return ResultType
     */
    @:native("sslGetContextCount")
    extern public static function sslGetContextCount(out:Pointer<UInt32>):ResultType;

    /**
     * GetCertificates
     *
     * @param buffer Output buffer. The start of this buffer is an array of
     * SslBuiltInCertificateInfo, with the specified count. The cert data
     * (SslBuiltInCertificateInfo::data) is located after this array.
     * @param size Output buffer size, this should be the size from sslGetCertificateBufSize.
     * @param ca_cert_ids Input array of SslCaCertificateId.
     * @param count Size of the ca_cert_ids array in entries.
     * @param total_out [3.0.0+] Total output entries. Will always match count on pre-3.0.0. This
     * will differ from count when ::SslCaCertificateId_All is used.
     *
     * @see switchLib.services.SslBuiltInCertificateInfo
     * @see switchLib.services.Ssl.sslGetCertificateBufSize
     * @see switchLib.services.SslCaCertificateId
     *
     * @return ResultType
     */
    @:native("sslGetCertificates")
    extern public static function sslGetCertificates(buffer:CppVoid, size:UInt32, ca_cert_ids:Pointer<UInt32>, count:UInt32, total_out:Pointer<UInt32>):ResultType;

    /**
     * GetCertificateBufSize
     *
     * @param ca_cert_ids Input array of SslCaCertificateId.
     * @param count Size of the ca_cert_ids array in entries.
     * @param out Output size.
     *
     * @see switchLib.services.SslCaCertificateId
     *
     * @return ResultType
     */
    @:native("sslGetCertificateBufSize")
    extern public static function sslGetCertificateBufSize(ca_cert_ids:Pointer<UInt32>, count:UInt32, out:Pointer<UInt32>):ResultType;

    /**
     * FlushSessionCache
     *
     * Only available on [5.0.0+].
     *
     * @param str Input string. Must be NULL with ::SslFlushSessionCacheOptionType_AllHosts.
     * @param str_bufsize String buffer size, excluding NUL-terminator. Hence, this should be
     * actual_bufsize-1. This must be 0 with ::SslFlushSessionCacheOptionType_AllHosts.
     * @param type SslFlushSessionCacheOptionType
     * @param out Output value.
     *
     * @see switchLib.services.SslFlushSessionCacheOptionType
     *
     * @return ResultType
     */
    @:native("sslFlushSessionCache")
    extern public static function sslFlushSessionCache(str:ConstCharStar, str_bufsize:SizeT, type:Int, out:Pointer<UInt32>):ResultType;

    /**
     * SetDebugOption
     *
     * Only available on [6.0.0+].
     *
     * The official impl of this doesn't actually use the cmd.
     *
     * @param buffer Input buffer, must not be NULL. The u8 from here is copied to state.
     * @param size Buffer size, must not be 0.
     * @param type SslDebugOptionType
     *
     * @see switchLib.services.SslDebugOptionType
     *
     * @return ResultType
     */
    @:native("sslSetDebugOption")
    extern public static function sslSetDebugOption(buffer:ConstPointer<CppVoid>, size:SizeT, type:Int):ResultType;

    /**
     * GetDebugOption
     *
     * Only available on [6.0.0+].
     *
     * @param buffer Output buffer, must not be NULL. An u8 is written here loaded from state.
     * @param size Buffer size, must not be 0.
     * @param type SslDebugOptionType
     *
     * @see switchLib.services.SslDebugOptionType
     *
     * @return ResultType
     */
    @:native("sslGetDebugOption")
    extern public static function sslGetDebugOption(buffer:CppVoid, size:SizeT, type:Int):ResultType;

    /**
     * ClearTls12FallbackFlag
     *
     * Only available on [14.0.0+].
     *
     * @return ResultType
     */
    @:native("sslClearTls12FallbackFlag")
    extern public static function sslClearTls12FallbackFlag():ResultType;

    /**
     * SetThreadCoreMask
     *
     * Only available on [15.0.0+] with ::SslServiceType_System.
     *
     * @param mask CoreMask
     *
     * @return ResultType
     */
    @:native("sslSetThreadCoreMask")
    extern public static function sslSetThreadCoreMask(mask:UInt64):ResultType;

    /**
     * GetThreadCoreMask
     *
     * Only available on [15.0.0+] with ::SslServiceType_System.
     *
     * @param out Output CoreMask.
     *
     * @return ResultType
     */
    @:native("sslGetThreadCoreMask")
    extern public static function sslGetThreadCoreMask(out:Pointer<UInt64>):ResultType;

    /**
     * Closes a Context object.
     *
     * @param c SslContext
     *
     * @see switchLib.services.SslContext
     */
    @:native("sslContextClose")
    extern public static function sslContextClose(c:Pointer<SslContext>):Void;

    /**
     * SetOption
     *
     * Prior to 4.x this is stubbed.
     *
     * @param c SslContext
     * @param option SslContextOption
     * @param value Value to set. With ::SslContextOption_CrlImportDateCheckEnable, this must be 0
     * or 1.
     *
     * @see switchLib.services.SslContext
     * @see switchLib.services.SslContextOption
     *
     * @return ResultType
     */
    @:native("sslContextSetOption")
    extern public static function sslContextSetOption(c:Pointer<SslContext>, option:Int, value:Int32):ResultType;

    /**
     * GetOption
     *
     * Prior to 4.x this is stubbed.
     *
     * @param c SslContext
     * @param option SslContextOption
     * @param out Output value.
     *
     * @see switchLib.services.SslContext
     * @see switchLib.services.SslContextOption
     *
     * @return ResultType
     */
    @:native("sslContextGetOption")
    extern public static function sslContextGetOption(c:Pointer<SslContext>, option:Int, out:Pointer<Int32>):ResultType;

    /**
     * CreateConnection
     *
     * @param c SslContext
     * @param conn Output SslConnection.
     *
     * @see switchLib.services.SslContext
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslContextCreateConnection")
    extern public static function sslContextCreateConnection(c:Pointer<SslContext>, conn:Pointer<SslConnection>):ResultType;

    /**
     * GetConnectionCount
     *
     * Not exposed by official sw.
     *
     * @param c SslContext
     * @param out Output value.
     *
     * @see switchLib.services.SslContext
     *
     * @return ResultType
     */
    @:native("sslContextGetConnectionCount")
    extern public static function sslContextGetConnectionCount(c:Pointer<SslContext>, out:Pointer<UInt32>):ResultType;

    /**
     * ImportServerPki
     *
     * A maximum of 71 ServerPki objects (associated with the output Id) can be imported.
     *
     * @param c SslContext
     * @param buffer Input buffer containing the cert data, must not be NULL. This can contain
     * multiple certs. The certs can be CAs or server certs (no pubkeys).
     * @param size Input buffer size.
     * @param format SslCertificateFormat
     * @param id Output Id. Optional, can be NULL.
     *
     * @see switchLib.services.SslContext
     * @see switchLib.services.SslCertificateFormat
     *
     * @return ResultType
     */
    @:native("sslContextImportServerPki")
    extern public static function sslContextImportServerPki(c:Pointer<SslContext>, buffer:ConstPointer<CppVoid>, size:UInt32, format:Int, id:Pointer<UInt64>):ResultType;

    /**
     * ImportClientPki
     *
     * An error is thrown internally if this cmd or sslContextRegisterInternalPki was already used
     * previously.
     *
     * @param c SslContext
     * @param pkcs12 PKCS#12 input buffer, must not be NULL.
     * @param pkcs12_size pkcs12 buffer size.
     * @param pw ASCII password string buffer, this can only be NULL if pw_size is 0. This will be
     * internally copied to another buffer which was allocated with size=pw_size+1, for
     * NUL-termination.
     * @param pw_size Password buffer size, this can only be 0 if pw is NULL.
     * @param id Output Id. Optional, can be NULL.
     *
     * @see switchLib.services.Ssl.sslContextRegisterInternalPki
     * @see switchLib.services.SslContext
     *
     * @return ResultType
     */
    @:native("sslContextImportClientPki")
    extern public static function sslContextImportClientPki(c:Pointer<SslContext>, pkcs12:ConstPointer<CppVoid>, pkcs12_size:UInt32, pw:ConstCharStar, pw_size:UInt32, id:Pointer<UInt64>):ResultType;

    /**
     * Remove the specified *Pki, or on [3.0.0+] Crl.
     *
     * @param c SslContext
     * @param id Id
     *
     * @see switchLib.services.SslContext
     *
     * @return ResultType
     */
    @:native("sslContextRemovePki")
    extern public static function sslContextRemovePki(c:Pointer<SslContext>, id:UInt64):ResultType;

    /**
     * RegisterInternalPki
     *
     * An error is thrown internally if this cmd or sslContextImportClientPki was already used
     * previously.
     *
     * @param c SslContext
     * @param internal_pki SslInternalPki
     * @param id Output Id. Optional, can be NULL.
     *
     * @see switchLib.services.Ssl.sslContextImportClientPki
     * @see switchLib.services.SslContext
     * @see switchLib.services.SslInternalPki
     *
     * @return ResultType
     */
    @:native("sslContextRegisterInternalPki")
    extern public static function sslContextRegisterInternalPki(c:Pointer<SslContext>, internal_pki:Int, id:Pointer<UInt64>):ResultType;

    /**
     * AddPolicyOid
     *
     * @param c SslContext
     * @param str Input string.
     * @param str_bufsize String buffer size, excluding NUL-terminator (must not match the string
     * length). Hence, this should be actual_bufsize-1. This must not be >0xff.
     *
     * @see switchLib.services.SslContext
     *
     * @return ResultType
     */
    @:native("sslContextAddPolicyOid")
    extern public static function sslContextAddPolicyOid(c:Pointer<SslContext>, str:ConstCharStar, str_bufsize:UInt32):ResultType;

    /**
     * ImportCrl
     *
     * Only available on [3.0.0+].
     *
     * @param c SslContext
     * @param buffer Input buffer, must not be NULL. This contains the DER CRL.
     * @param size Input buffer size.
     * @param id Output Id. Optional, can be NULL.
     *
     * @see switchLib.services.SslContext
     *
     * @return ResultType
     */
    @:native("sslContextImportCrl")
    extern public static function sslContextImportCrl(c:Pointer<SslContext>, buffer:ConstPointer<CppVoid>, size:UInt32, id:Pointer<UInt64>):ResultType;

    /**
     * ImportClientCertKeyPki
     *
     * Only available on [16.0.0+].
     *
     * @param c SslContext
     * @param cert Input cert buffer,
     * @param cert_size Size of the cert buffer.
     * @param key Input key buffer.
     * @param key_size Size of the key buffer.
     * @param format SslCertificateFormat for the cert and key.
     * @param id Output Id. Optional, can be NULL.
     *
     * @see switchLib.services.SslContext
     * @see switchLib.services.SslCertificateFormat
     *
     * @return ResultType
     */
    @:native("sslContextImportClientCertKeyPki")
    extern public static function sslContextImportClientCertKeyPki(c:Pointer<SslContext>, cert:ConstPointer<CppVoid>, cert_size:UInt32, key:ConstPointer<CppVoid>, key_size:UInt32, format:Int, id:Pointer<UInt64>):ResultType;

    /**
     * GeneratePrivateKeyAndCert
     *
     * Only available on [16.0.0+].
     *
     * @param c SslContext
     * @param cert Output cert buffer,
     * @param cert_size Size of the cert buffer.
     * @param key Output key buffer.
     * @param key_size Size of the key buffer.
     * @param val Must be value 1.
     * @param params SslKeyAndCertParams
     * @param out_certsize Actual size of the generated cert data.
     * @param out_keysize Actual size of the generated key data.
     *
     * @see switchLib.services.SslContext
     * @see switchLib.services.SslKeyAndCertParams
     *
     * @return ResultType
     */
    @:native("sslContextGeneratePrivateKeyAndCert")
    extern public static function sslContextGeneratePrivateKeyAndCert(c:Pointer<SslContext>, cert:CppVoid, cert_size:UInt32, key:CppVoid, key_size:UInt32, val:UInt32, params:ConstPointer<SslKeyAndCertParams>, out_certsize:Pointer<UInt32>, out_keysize:Pointer<UInt32>):ResultType;

    /**
     * CreateConnectionForSystem
     *
     * Only available on [15.0.0+] with ::SslServiceType_System.
     *
     * @param c SslContext
     * @param conn Output SslConnection.
     *
     * @see switchLib.services.SslContext
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslContextCreateConnectionForSystem")
    extern public static function sslContextCreateConnectionForSystem(c:Pointer<SslContext>, conn:Pointer<SslConnection>):ResultType;

    /**
     * Closes a Connection object.
     *
     * @param c SslConnection
     *
     * @see switchLib.runtime.devices.SslConnection
     */
    @:native("sslConnectionClose")
    extern public static function sslConnectionClose(c:Pointer<SslConnection>):Void;

    /**
     * SetSocketDescriptor. Do not use directly, use socketSslConnectionSetSocketDescriptor instead.
     *
     * An error is thrown if this was used previously.
     *
     * @param c SslConnection
     * @param sockfd sockfd
     * @param out_sockfd sockfd. Prior to using sslConnectionClose, this must be closed if it's not
     * negative (it will be -1 if ::SslOptionType_DoNotCloseSocket is set).
     *
     * @see switchLib.runtime.devices.Socket.socketSslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.Ssl.sslConnectionClose
     *
     * @return ResultType
     */
    @:native("sslConnectionSetSocketDescriptor")
    extern public static function sslConnectionSetSocketDescriptor(c:Pointer<SslConnection>, sockfd:Int, out_sockfd:Pointer<Int>):ResultType;

    /**
     * SetHostName
     *
     * @param c SslConnection
     * @param str Input string.
     * @param str_bufsize String buffer size. This must not be >0xff.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionSetHostName")
    extern public static function sslConnectionSetHostName(c:Pointer<SslConnection>, str:ConstCharStar, str_bufsize:UInt32):ResultType;

    /**
     * SetVerifyOption
     *
     * @param c SslConnection
     * @param verify_option Input bitmask of SslVerifyOption.
     *
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslVerifyOption
     *
     * @return ResultType
     */
    @:native("sslConnectionSetVerifyOption")
    extern public static function sslConnectionSetVerifyOption(c:Pointer<SslConnection>, verify_option:UInt32):ResultType;

    /**
     * SetIoMode
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param mode SslIoMode
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslIoMode
     *
     * @return ResultType
     */
    @:native("sslConnectionSetIoMode")
    extern public static function sslConnectionSetIoMode(c:Pointer<SslConnection>, mode:Int):ResultType;

    /**
     * GetSocketDescriptor. Do not use directly, use socketSslConnectionGetSocketDescriptor instead.
     *
     * This gets the input sockfd which was previously saved in state by
     * sslConnectionSetSocketDescriptor.
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param sockfd Output sockfd.
     *
     * @see switchLib.runtime.devices.Socket.socketSslConnectionGetSocketDescriptor
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionGetSocketDescriptor")
    extern public static function sslConnectionGetSocketDescriptor(c:Pointer<SslConnection>, sockfd:Pointer<Int>):ResultType;

    /**
     * GetHostName
     *
     * @param c SslConnection
     * @param str Output string buffer.
     * @param str_bufsize String buffer size, must be large enough for the entire output string.
     * @param out Output string length.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionGetHostName")
    extern public static function sslConnectionGetHostName(c:Pointer<SslConnection>, str:Pointer<Char>, str_bufsize:UInt32, out:Pointer<UInt32>):ResultType;

    /**
     * GetVerifyOption
     *
     * @param c SslConnection
     * @param out Output bitmask of SslVerifyOption.
     *
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslVerifyOption
     *
     * @return ResultType
     */
    @:native("sslConnectionGetVerifyOption")
    extern public static function sslConnectionGetVerifyOption(c:Pointer<SslConnection>, out:Pointer<UInt32>):ResultType;

    /**
     * GetIoMode
     *
     * @param c SslConnection
     * @param out SslIoMode
     *
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslIoMode
     *
     * @return ResultType
     */
    @:native("sslConnectionGetIoMode")
    extern public static function sslConnectionGetIoMode(c:Pointer<SslConnection>, out:Pointer<SslIoMode>):ResultType;

    /**
     * DoHandshake
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * sslConnectionSetHostName must have been used previously with a non-empty string when
     * ::SslVerifyOption_HostName is set.
     *
     * The DoHandshakeGetServerCert cmd is only used if both server_certbuf/server_certbuf_size are
     * set, otherwise the DoHandshake cmd is used (in which case out_size/total_certs will be left
     * at value 0).
     *
     * No certs are returned when ::SslVerifyOption_PeerCa is not set.
     *
     * @param c SslConnection
     * @param out_size Total data size which was written to server_certbuf. Optional, can be NULL.
     * @param total_certs Total certs which were written to server_certbuf, can be NULL.
     * @param server_certbuf Optional output server cert buffer, can be NULL. Normally this just
     * contains the server cert DER, however with ::SslOptionType_GetServerCertChain set this will
     * contain the full chain (sslConnectionGetServerCertDetail can be used to parse that). With
     * ::SslIoMode_NonBlocking this buffer will be only filled in once - when this cmd returns
     * successfully the buffer will generally be empty.
     * @param server_certbuf_size Optional output server cert buffer size, can be 0.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.services.Ssl.sslConnectionSetHostName
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.Ssl.sslConnectionGetServerCertDetail
     *
     * @return ResultType
     */
    @:native("sslConnectionDoHandshake")
    extern public static function sslConnectionDoHandshake(c:Pointer<SslConnection>, out_size:Pointer<UInt32>, total_certs:Pointer<UInt32>, server_certbuf:CppVoid, server_certbuf_size:UInt32):ResultType;

    /**
     * Parses the output server_certbuf from sslConnectionDoHandshake where
     * ::SslOptionType_GetServerCertChain is set.
     *
     * @param certbuf server_certbuf from sslConnectionDoHandshake, must not be NULL.
     * @param certbuf_size out_size from sslConnectionDoHandshake.
     * @param cert_index Cert index, must be within the range of certs stored in certbuf.
     * @param cert Ptr for the ouput DER cert, must not be NULL.
     * @param cert_size Size for the ouput cert, must not be NULL.
     *
     * @see switchLib.services.Ssl.sslConnectionDoHandshake
     *
     * @return ResultType
     */
    @:native("sslConnectionGetServerCertDetail")
    extern public static function sslConnectionGetServerCertDetail(certbuf:ConstPointer<CppVoid>, certbuf_size:UInt32, cert_index:UInt32, cert:Pointer<CppVoid>, cert_size:Pointer<UInt32>):ResultType;

    /**
     * Read
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param buffer Output buffer, must not be NULL.
     * @param size Output buffer size, must not be 0.
     * @param out_size Actual transferred size.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionRead")
    extern public static function sslConnectionRead(c:Pointer<SslConnection>, buffer:CppVoid, size:UInt32, out_size:Pointer<UInt32>):ResultType;

    /**
     * Write
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param buffer Input buffer, must not be NULL.
     * @param size Input buffer size, must not be 0.
     * @param out_size Actual transferred size.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionWrite")
    extern public static function sslConnectionWrite(c:Pointer<SslConnection>, buffer:ConstPointer<CppVoid>, size:UInt32, out_size:Pointer<UInt32>):ResultType;

    /**
     * Pending
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param out Output value.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionPending")
    extern public static function sslConnectionPending(c:Pointer<SslConnection>, out:Pointer<Int32>):ResultType;

    /**
     * Peek
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param buffer Output buffer, must not be NULL.
     * @param size Output buffer size, must not be 0.
     * @param out_size Output size.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionPeek")
    extern public static function sslConnectionPeek(c:Pointer<SslConnection>, buffer:CppVoid, size:UInt32, out_size:Pointer<UInt32>):ResultType;

    /**
     * Poll
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param in_pollevent Input bitmask of SslPollEvent.
     * @param out_pollevent Output bitmask of SslPollEvent.
     * @param timeout Timeout in milliseconds.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslPollEvent
     *
     * @return ResultType
     */
    @:native("sslConnectionPoll")
    extern public static function sslConnectionPoll(c:Pointer<SslConnection>, in_pollevent:UInt32, out_pollevent:Pointer<UInt32>, timeout:UInt32):ResultType;

    /**
     * GetVerifyCertError
     *
     * The value in state is cleared after loading it.
     *
     * @param c SslConnection
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionGetVerifyCertError")
    extern public static function sslConnectionGetVerifyCertError(c:Pointer<SslConnection>):ResultType;

    /**
     * GetNeededServerCertBufferSize
     *
     * @param c SslConnection
     * @param out Output value.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionGetNeededServerCertBufferSize")
    extern public static function sslConnectionGetNeededServerCertBufferSize(c:Pointer<SslConnection>, out:Pointer<UInt32>):ResultType;

    /**
     * SetSessionCacheMode
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param mode SslSessionCacheMode
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslSessionCacheMode
     *
     * @return ResultType
     */
    @:native("sslConnectionSetSessionCacheMode")
    extern public static function sslConnectionSetSessionCacheMode(c:Pointer<SslConnection>, mode:Int):ResultType;

    /**
     * GetSessionCacheMode
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param out SslSessionCacheMode
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslSessionCacheMode
     *
     * @return ResultType
     */
    @:native("sslConnectionGetSessionCacheMode")
    extern public static function sslConnectionGetSessionCacheMode(c:Pointer<SslConnection>, out:Pointer<SslSessionCacheMode>):ResultType;

    /**
     * GetSessionCacheMode
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionFlushSessionCache")
    extern public static function sslConnectionFlushSessionCache(c:Pointer<SslConnection>):ResultType;

    /**
     * SetRenegotiationMode
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param mode SslRenegotiationMode
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslRenegotiationMode
     *
     * @return ResultType
     */
    @:native("sslConnectionSetRenegotiationMode")
    extern public static function sslConnectionSetRenegotiationMode(c:Pointer<SslConnection>, mode:Int):ResultType;

    /**
     * GetRenegotiationMode
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param out SslRenegotiationMode
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslRenegotiationMode
     *
     * @return ResultType
     */
    @:native("sslConnectionGetRenegotiationMode")
    extern public static function sslConnectionGetRenegotiationMode(c:Pointer<SslConnection>, out:Pointer<SslRenegotiationMode>):ResultType;

    /**
     * SetOption
     *
     * @param c SslConnection
     * @param option SslOptionType
     * @param flag Input flag value.
     *
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslOptionType
     *
     * @return ResultType
     */
    @:native("sslConnectionSetOption")
    extern public static function sslConnectionSetOption(c:Pointer<SslConnection>, option:Int, flag:Bool):ResultType;

    /**
     * GetOption
     *
     * @param c SslConnection
     * @param option SslOptionType
     * @param out Output flag value.
     *
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslOptionType
     *
     * @return ResultType
     */
    @:native("sslConnectionGetOption")
    extern public static function sslConnectionGetOption(c:Pointer<SslConnection>, option:Int, out:Pointer<Bool>):ResultType;

    /**
     * GetVerifyCertErrors
     *
     * An error is thrown when the cmd is successful, if the two output u32s match.
     *
     * @param c
     * @param out0 First output value, must not be NULL.
     * @param out1 Second output value.
     * @param errors Output array of Result, must not be NULL.
     * @param count Size of the errors array in entries.
     *
     * @return ResultType
     */
    @:native("sslConnectionGetVerifyCertErrors")
    extern public static function sslConnectionGetVerifyCertErrors(c:Pointer<SslConnection>, out0:Pointer<UInt32>, out1:Pointer<UInt32>, errors:Pointer<Result>, count:UInt32):ResultType;

    /**
     * GetCipherInfo
     *
     * Only available on [4.0.0+].
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * @param c SslConnection
     * @param out SslCipherInfo
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslCipherInfo
     *
     * @return ResultType
     */
    @:native("sslConnectionGetCipherInfo")
    extern public static function sslConnectionGetCipherInfo(c:Pointer<SslConnection>, out:Pointer<SslCipherInfo>):ResultType;

    /**
     * SetNextAlpnProto
     *
     * Only available on [9.0.0+].
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * ::SslOptionType_EnableAlpn should be set at the time of using sslConnectionDoHandshake,
     * otherwise using this cmd will have no affect.
     *
     * @param c SslConnection
     * @param buffer Input buffer, must not be NULL. This contains an array of {u8 size, {data with
     * the specified size}}, which must be within the buffer-size bounds.
     * @param size Input buffer size, must not be 0. Must be at least 0x2.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.services.Ssl.sslConnectionDoHandshake
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionSetNextAlpnProto")
    extern public static function sslConnectionSetNextAlpnProto(c:Pointer<SslConnection>, buffer:ConstPointer<UInt8>, size:UInt32):ResultType;

    /**
     * GetNextAlpnProto
     *
     * Only available on [9.0.0+].
     *
     * sslConnectionSetSocketDescriptor must have been used prior to this successfully.
     *
     * The output will be all-zero/empty if not available - such as when this was used before
     * sslConnectionDoHandshake.
     *
     * @param c SslConnection
     * @param state SslAlpnProtoState
     * @param out Output string length.
     * @param buffer Output string buffer, must not be NULL.
     * @param size Output buffer size, must not be 0.
     *
     * @see switchLib.services.Ssl.sslConnectionSetSocketDescriptor
     * @see switchLib.services.Ssl.sslConnectionDoHandshake
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslAlpnProtoState
     *
     * @return ResultType
     */
    @:native("sslConnectionGetNextAlpnProto")
    extern public static function sslConnectionGetNextAlpnProto(c:Pointer<SslConnection>, state:Pointer<SslAlpnProtoState>, out:Pointer<UInt32>, buffer:Pointer<UInt8>, size:UInt32):ResultType;

    /**
     * SetDtlsSocketDescriptor. Do not use directly, use socketSslConnectionSetDtlsSocketDescriptor
     * instead.
     *
     * Only available on [16.0.0+].
     *
     * An error is thrown if this was used previously.
     *
     * @param c SslConnection
     * @param sockfd sockfd
     * @param buf sockaddr.
     * @param size Input sockaddr size.
     * @param out_sockfd sockfd. Prior to using sslConnectionClose, this must be closed if it's not
     * negative (it will be -1 if ::SslOptionType_DoNotCloseSocket is set).
     *
     * @see switchLib.runtime.devices.Socket.socketSslConnectionSetDtlsSocketDescriptor
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.Ssl.sslConnectionClose
     *
     * @return ResultType
     */
    @:native("sslConnectionSetDtlsSocketDescriptor")
    extern public static function sslConnectionSetDtlsSocketDescriptor(c:Pointer<SslConnection>, sockfd:Int, buf:ConstPointer<CppVoid>, size:SizeT, out_sockfd:Pointer<Int>):ResultType;

    /**
     * GetDtlsHandshakeTimeout
     *
     * Only available on [16.0.0+].
     *
     * @param c SslConnection
     * @param out Output nanoseconds value.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionGetDtlsHandshakeTimeout")
    extern public static function sslConnectionGetDtlsHandshakeTimeout(c:Pointer<SslConnection>, out:Pointer<UInt64>):ResultType;

    /**
     * SetPrivateOption
     *
     * Only available on [16.0.0+].
     *
     * @param c SslConnection
     * @param option SslPrivateOptionType
     * @param value Input value.
     *
     * @see switchLib.runtime.devices.SslConnection
     * @see switchLib.services.SslPrivateOptionType
     *
     * @return ResultType
     */
    @:native("sslConnectionSetPrivateOption")
    extern public static function sslConnectionSetPrivateOption(c:Pointer<SslConnection>, option:Int, value:UInt32):ResultType;

    /**
     * SetSrtpCiphers
     *
     * Only available on [16.0.0+].
     *
     * @param c SslConnection
     * @param ciphers Input array of u16s. Each entry must be value 1-2, otherwise the entry is
     * ignored.
     * @param count Total entries in the ciphers array, the maximum is 4.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionSetSrtpCiphers")
    extern public static function sslConnectionSetSrtpCiphers(c:Pointer<SslConnection>, ciphers:ConstPointer<UInt16>, count:UInt32):ResultType;

    /**
     * GetSrtpCipher
     *
     * Only available on [16.0.0+].
     *
     * @param c SslConnection
     * @param out Output value.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionGetSrtpCipher")
    extern public static function sslConnectionGetSrtpCipher(c:Pointer<SslConnection>, out:Pointer<UInt16>):ResultType;

    /**
     * ExportKeyingMaterial
     *
     * Only available on [16.0.0+].
     *
     * @param c SslConnection
     * @param outbuf Output buffer.
     * @param outbuf_size Output buffer size.
     * @param label Input label string.
     * @param label_size Size of the label buffer excluding NUL-terminator.
     * @param context Optional input context buffer, can be NULL.
     * @param context_size Size of context, if specified this must be <0xFFFF.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionExportKeyingMaterial")
    extern public static function sslConnectionExportKeyingMaterial(c:Pointer<SslConnection>, outbuf:Pointer<UInt8>, outbuf_size:UInt32, label:ConstCharStar, label_size:UInt32, context:ConstPointer<CppVoid>, context_size:UInt32):ResultType;

    /**
     * SetIoTimeout
     *
     * Only available on [16.0.0+].
     *
     * @param c SslConnection
     * @param timeout Input timeout value.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionSetIoTimeout")
    extern public static function sslConnectionSetIoTimeout(c:Pointer<SslConnection>, timeout:UInt32):ResultType;

    /**
     * GetIoTimeout
     *
     * Only available on [16.0.0+].
     *
     * @param c SslConnection
     * @param out Output timeout value.
     *
     * @see switchLib.runtime.devices.SslConnection
     *
     * @return ResultType
     */
    @:native("sslConnectionGetIoTimeout")
    extern public static function sslConnectionGetIoTimeout(c:Pointer<SslConnection>, out:Pointer<UInt32>):ResultType;
}

/**
 * CipherInfo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslCipherInfo")
@:structAccess
extern class SslCipherInfo {
    /**
     * Cipher string.
     */
    @:native("cipher")
    extern public var cipher:RawPointer<Char>;

    /**
     * Protocol version string.
     */
    @:native("protocol_version")
    extern public var protocol_version:RawPointer<Char>;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * SslContext
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslContext")
@:structAccess
extern class SslContext {
    /**
     * ISslContext
     */
    @:native("s")
    extern public var s:Service;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * KeyAndCertParams
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("SslKeyAndCertParams")
@:structAccess
extern class SslKeyAndCertParams {
    /**
     * Must be value 1.
     */
    @:native("unk_x0")
    extern public var unk_x0:UInt32;

    /**
     * Key size in bits.
     */
    @:native("key_size")
    extern public var key_size:Int32;

    /**
     * Public exponent, must be non-zero. Only the low 4-bytes are used.
     */
    @:native("public_exponent")
    extern public var public_exponent:UInt64;

    /**
     * CN (Common Name) NUL-terminated string.
     */
    @:native("common_name")
    extern public var common_name:RawPointer<Char>;

    /**
     * Length of common_name excluding NUL-terminator. Must be 0x1-0x3F.
     */
    @:native("common_name_len")
    extern public var common_name_len:UInt32;
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}
