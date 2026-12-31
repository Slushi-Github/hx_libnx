// pcv.h

package switchLib.services;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end

import switchLib.sf.*;

/**
 * PcvModule structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PcvModule")
extern class PcvModule {
    /**
     * CpuBus
     */
    @:native("PcvModule_CpuBus")
    extern public static var PcvModule_CpuBus(default, never):Int;

    /**
     * GPU
     */
    @:native("PcvModule_GPU")
    extern public static var PcvModule_GPU(default, never):Int;

    /**
     * I2S1
     */
    @:native("PcvModule_I2S1")
    extern public static var PcvModule_I2S1(default, never):Int;

    /**
     * I2S2
     */
    @:native("PcvModule_I2S2")
    extern public static var PcvModule_I2S2(default, never):Int;

    /**
     * I2S3
     */
    @:native("PcvModule_I2S3")
    extern public static var PcvModule_I2S3(default, never):Int;

    /**
     * PWM
     */
    @:native("PcvModule_PWM")
    extern public static var PcvModule_PWM(default, never):Int;

    /**
     * I2C1
     */
    @:native("PcvModule_I2C1")
    extern public static var PcvModule_I2C1(default, never):Int;

    /**
     * I2C2
     */
    @:native("PcvModule_I2C2")
    extern public static var PcvModule_I2C2(default, never):Int;

    /**
     * I2C3
     */
    @:native("PcvModule_I2C3")
    extern public static var PcvModule_I2C3(default, never):Int;

    /**
     * I2C4
     */
    @:native("PcvModule_I2C4")
    extern public static var PcvModule_I2C4(default, never):Int;

    /**
     * I2C5
     */
    @:native("PcvModule_I2C5")
    extern public static var PcvModule_I2C5(default, never):Int;

    /**
     * I2C6
     */
    @:native("PcvModule_I2C6")
    extern public static var PcvModule_I2C6(default, never):Int;

    /**
     * SPI1
     */
    @:native("PcvModule_SPI1")
    extern public static var PcvModule_SPI1(default, never):Int;

    /**
     * SPI2
     */
    @:native("PcvModule_SPI2")
    extern public static var PcvModule_SPI2(default, never):Int;

    /**
     * SPI3
     */
    @:native("PcvModule_SPI3")
    extern public static var PcvModule_SPI3(default, never):Int;

    /**
     * SPI4
     */
    @:native("PcvModule_SPI4")
    extern public static var PcvModule_SPI4(default, never):Int;

    /**
     * DISP1
     */
    @:native("PcvModule_DISP1")
    extern public static var PcvModule_DISP1(default, never):Int;

    /**
     * DISP2
     */
    @:native("PcvModule_DISP2")
    extern public static var PcvModule_DISP2(default, never):Int;

    /**
     * ISP
     */
    @:native("PcvModule_ISP")
    extern public static var PcvModule_ISP(default, never):Int;

    /**
     * VI
     */
    @:native("PcvModule_VI")
    extern public static var PcvModule_VI(default, never):Int;

    /**
     * SDMMC1
     */
    @:native("PcvModule_SDMMC1")
    extern public static var PcvModule_SDMMC1(default, never):Int;

    /**
     * SDMMC2
     */
    @:native("PcvModule_SDMMC2")
    extern public static var PcvModule_SDMMC2(default, never):Int;

    /**
     * SDMMC3
     */
    @:native("PcvModule_SDMMC3")
    extern public static var PcvModule_SDMMC3(default, never):Int;

    /**
     * SDMMC4
     */
    @:native("PcvModule_SDMMC4")
    extern public static var PcvModule_SDMMC4(default, never):Int;

    /**
     * OWR
     */
    @:native("PcvModule_OWR")
    extern public static var PcvModule_OWR(default, never):Int;

    /**
     * CSITE
     */
    @:native("PcvModule_CSITE")
    extern public static var PcvModule_CSITE(default, never):Int;

    /**
     * TSEC
     */
    @:native("PcvModule_TSEC")
    extern public static var PcvModule_TSEC(default, never):Int;

    /**
     * MSELECT
     */
    @:native("PcvModule_MSELECT")
    extern public static var PcvModule_MSELECT(default, never):Int;

    /**
     * HDA2CODEC 2X
     */
    @:native("PcvModule_HDA2CODEC_2X")
    extern public static var PcvModule_HDA2CODEC_2X(default, never):Int;

    /**
     * ACTMON
     */
    @:native("PcvModule_ACTMON")
    extern public static var PcvModule_ACTMON(default, never):Int;

    /**
     * I2C SLOW
     */
    @:native("PcvModule_I2C_SLOW")
    extern public static var PcvModule_I2C_SLOW(default, never):Int;

    /**
     * SOR1
     */
    @:native("PcvModule_SOR1")
    extern public static var PcvModule_SOR1(default, never):Int;

    /**
     * SATA
     */
    @:native("PcvModule_SATA")
    extern public static var PcvModule_SATA(default, never):Int;

    /**
     * HDA
     */
    @:native("PcvModule_HDA")
    extern public static var PcvModule_HDA(default, never):Int;

    /**
     * XUSB CORE HOST
     */
    @:native("PcvModule_XUSB_CORE_HOST")
    extern public static var PcvModule_XUSB_CORE_HOST(default, never):Int;

    /**
     * XUSB FALCON
     */
    @:native("PcvModule_XUSB_FALCON")
    extern public static var PcvModule_XUSB_FALCON(default, never):Int;

    /**
     * XUSB FS
     */
    @:native("PcvModule_XUSB_FS")
    extern public static var PcvModule_XUSB_FS(default, never):Int;

    /**
     * XUSB CORE DEV
     */
    @:native("PcvModule_XUSB_CORE_DEV")
    extern public static var PcvModule_XUSB_CORE_DEV(default, never):Int;

    /**
     * XUSB SS HOSTDEV
     */
    @:native("PcvModule_XUSB_SS_HOSTDEV")
    extern public static var PcvModule_XUSB_SS_HOSTDEV(default, never):Int;

    /**
     * UARTA
     */
    @:native("PcvModule_UARTA")
    extern public static var PcvModule_UARTA(default, never):Int;

    /**
     * UARTB
     */
    @:native("PcvModule_UARTB")
    extern public static var PcvModule_UARTB(default, never):Int;

    /**
     * UARTC
     */
    @:native("PcvModule_UARTC")
    extern public static var PcvModule_UARTC(default, never):Int;

    /**
     * UARTD
     */
    @:native("PcvModule_UARTD")
    extern public static var PcvModule_UARTD(default, never):Int;

    /**
     * HOST1X
     */
    @:native("PcvModule_HOST1X")
    extern public static var PcvModule_HOST1X(default, never):Int;

    /**
     * ENTROPY
     */
    @:native("PcvModule_ENTROPY")
    extern public static var PcvModule_ENTROPY(default, never):Int;

    /**
     * SOC THERM
     */
    @:native("PcvModule_SOC_THERM")
    extern public static var PcvModule_SOC_THERM(default, never):Int;

    /**
     * VIC
     */
    @:native("PcvModule_VIC")
    extern public static var PcvModule_VIC(default, never):Int;

    /**
     * NVENC
     */
    @:native("PcvModule_NVENC")
    extern public static var PcvModule_NVENC(default, never):Int;

    /**
     * NVJPG
     */
    @:native("PcvModule_NVJPG")
    extern public static var PcvModule_NVJPG(default, never):Int;

    /**
     * NVDEC
     */
    @:native("PcvModule_NVDEC")
    extern public static var PcvModule_NVDEC(default, never):Int;

    /**
     * QSPI
     */
    @:native("PcvModule_QSPI")
    extern public static var PcvModule_QSPI(default, never):Int;

    /**
     * VI I2C
     */
    @:native("PcvModule_VI_I2C")
    extern public static var PcvModule_VI_I2C(default, never):Int;

    /**
     * TSECB
     */
    @:native("PcvModule_TSECB")
    extern public static var PcvModule_TSECB(default, never):Int;

    /**
     * APE
     */
    @:native("PcvModule_APE")
    extern public static var PcvModule_APE(default, never):Int;

    /**
     * ACLK
     */
    @:native("PcvModule_ACLK")
    extern public static var PcvModule_ACLK(default, never):Int;

    /**
     * UARTAPE
     */
    @:native("PcvModule_UARTAPE")
    extern public static var PcvModule_UARTAPE(default, never):Int;

    /**
     * EMC
     */
    @:native("PcvModule_EMC")
    extern public static var PcvModule_EMC(default, never):Int;

    /**
     * PLLE0 0
     */
    @:native("PcvModule_PLLE0_0")
    extern public static var PcvModule_PLLE0_0(default, never):Int;

    /**
     * PLLE0 1
     */
    @:native("PcvModule_PLLE0_1")
    extern public static var PcvModule_PLLE0_1(default, never):Int;

    /**
     * DSI
     */
    @:native("PcvModule_DSI")
    extern public static var PcvModule_DSI(default, never):Int;

    /**
     * MAUD
     */
    @:native("PcvModule_MAUD")
    extern public static var PcvModule_MAUD(default, never):Int;

    /**
     * DPAUX1
     */
    @:native("PcvModule_DPAUX1")
    extern public static var PcvModule_DPAUX1(default, never):Int;

    /**
     * MIPI CAL
     */
    @:native("PcvModule_MIPI_CAL")
    extern public static var PcvModule_MIPI_CAL(default, never):Int;

    /**
     * UART FST MIPI CAL
     */
    @:native("PcvModule_UART_FST_MIPI_CAL")
    extern public static var PcvModule_UART_FST_MIPI_CAL(default, never):Int;

    /**
     * OSC
     */
    @:native("PcvModule_OSC")
    extern public static var PcvModule_OSC(default, never):Int;

    /**
     * SCLK
     */
    @:native("PcvModule_SCLK")
    extern public static var PcvModule_SCLK(default, never):Int;

    /**
     * SOR SAFE
     */
    @:native("PcvModule_SOR_SAFE")
    extern public static var PcvModule_SOR_SAFE(default, never):Int;

    /**
     * XUSB SS
     */
    @:native("PcvModule_XUSB_SS")
    extern public static var PcvModule_XUSB_SS(default, never):Int;

    /**
     * XUSB HOST
     */
    @:native("PcvModule_XUSB_HOST")
    extern public static var PcvModule_XUSB_HOST(default, never):Int;

    /**
     * XUSB DEV
     */
    @:native("PcvModule_XUSB_DEV")
    extern public static var PcvModule_XUSB_DEV(default, never):Int;

    /**
     * EXTPERIPH1
     */
    @:native("PcvModule_EXTPERIPH1")
    extern public static var PcvModule_EXTPERIPH1(default, never):Int;

    /**
     * AHUB
     */
    @:native("PcvModule_AHUB")
    extern public static var PcvModule_AHUB(default, never):Int;

    /**
     * HDA2HDMICODEC
     */
    @:native("PcvModule_HDA2HDMICODEC")
    extern public static var PcvModule_HDA2HDMICODEC(default, never):Int;

    /**
     * PLLP5
     */
    @:native("PcvModule_PLLP5")
    extern public static var PcvModule_PLLP5(default, never):Int;

    /**
     * USBD
     */
    @:native("PcvModule_USBD")
    extern public static var PcvModule_USBD(default, never):Int;

    /**
     * USB2
     */
    @:native("PcvModule_USB2")
    extern public static var PcvModule_USB2(default, never):Int;

    /**
     * PCIE
     */
    @:native("PcvModule_PCIE")
    extern public static var PcvModule_PCIE(default, never):Int;

    /**
     * AFI
     */
    @:native("PcvModule_AFI")
    extern public static var PcvModule_AFI(default, never):Int;

    /**
     * PCIEXCLK
     */
    @:native("PcvModule_PCIEXCLK")
    extern public static var PcvModule_PCIEXCLK(default, never):Int;
    @:native("PcvModule_PEX_USB_UPHY")
    extern public static var PcvModule_PEX_USB_UPHY(default, never):Int;

    /**
     * XUSB PADCTL
     */
    @:native("PcvModule_XUSB_PADCTL")
    extern public static var PcvModule_XUSB_PADCTL(default, never):Int;

    /**
     * APBDMA
     */
    @:native("PcvModule_APBDMA")
    extern public static var PcvModule_APBDMA(default, never):Int;

    /**
     * USB2 TRK
     */
    @:native("PcvModule_USB2_TRK")
    extern public static var PcvModule_USB2_TRK(default, never):Int;

    /**
     * PLLE0 2
     */
    @:native("PcvModule_PLLE0_2")
    extern public static var PcvModule_PLLE0_2(default, never):Int;

    /**
     * PLLE0 3
     */
    @:native("PcvModule_PLLE0_3")
    extern public static var PcvModule_PLLE0_3(default, never):Int;

    /**
     * CEC
     */
    @:native("PcvModule_CEC")
    extern public static var PcvModule_CEC(default, never):Int;

    /**
     * EXTPERIPH2
     */
    @:native("PcvModule_EXTPERIPH2")
    extern public static var PcvModule_EXTPERIPH2(default, never):Int;
}

/**
 * Module id returned by [8.0.0+] pcv services
 * See also: https://switchbrew.org/wiki/PCV_services#Modules
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PcvModuleId")
extern class PcvModuleId {
    /**
     * PcvModuleId CpuBus
     */
    @:native("PcvModuleId_CpuBus")
    extern public static var PcvModuleId_CpuBus(default, never):Int;

    /**
     * PcvModuleId GPU
     */
    @:native("PcvModuleId_GPU")
    extern public static var PcvModuleId_GPU(default, never):Int;

    /**
     * PcvModuleId I2S1
     */
    @:native("PcvModuleId_I2S1")
    extern public static var PcvModuleId_I2S1(default, never):Int;

    /**
     * PcvModuleId I2S2
     */
    @:native("PcvModuleId_I2S2")
    extern public static var PcvModuleId_I2S2(default, never):Int;
    @:native("PcvModuleId_I2S3")
    extern public static var PcvModuleId_I2S3(default, never):Int;

    /**
     * PcvModuleId PWM
     */
    @:native("PcvModuleId_PWM")
    extern public static var PcvModuleId_PWM(default, never):Int;

    /**
     * PcvModuleId I2C1
     */
    @:native("PcvModuleId_I2C1")
    extern public static var PcvModuleId_I2C1(default, never):Int;

    /**
     * PcvModuleId I2C2
     */
    @:native("PcvModuleId_I2C2")
    extern public static var PcvModuleId_I2C2(default, never):Int;

    /**
     * PcvModuleId I2C3
     */
    @:native("PcvModuleId_I2C3")
    extern public static var PcvModuleId_I2C3(default, never):Int;

    /**
     * PcvModuleId I2C4
     */
    @:native("PcvModuleId_I2C4")
    extern public static var PcvModuleId_I2C4(default, never):Int;

    /**
     * PcvModuleId I2C5
     */
    @:native("PcvModuleId_I2C5")
    extern public static var PcvModuleId_I2C5(default, never):Int;

    /**
     * PcvModuleId I2C6
     */
    @:native("PcvModuleId_I2C6")
    extern public static var PcvModuleId_I2C6(default, never):Int;

    /**
     * PcvModuleId SPI1
     */
    @:native("PcvModuleId_SPI1")
    extern public static var PcvModuleId_SPI1(default, never):Int;

    /**
     * PcvModuleId SPI2
     */
    @:native("PcvModuleId_SPI2")
    extern public static var PcvModuleId_SPI2(default, never):Int;

    /**
     * PcvModuleId SPI3
     */
    @:native("PcvModuleId_SPI3")
    extern public static var PcvModuleId_SPI3(default, never):Int;

    /**
     * PcvModuleId SPI4
     */
    @:native("PcvModuleId_SPI4")
    extern public static var PcvModuleId_SPI4(default, never):Int;

    /**
     * PcvModuleId DISP1
     */
    @:native("PcvModuleId_DISP1")
    extern public static var PcvModuleId_DISP1(default, never):Int;

    /**
     * PcvModuleId DISP2
     */
    @:native("PcvModuleId_DISP2")
    extern public static var PcvModuleId_DISP2(default, never):Int;

    /**
     * PcvModuleId ISP
     */
    @:native("PcvModuleId_ISP")
    extern public static var PcvModuleId_ISP(default, never):Int;

    /**
     * PcvModuleId VI
     */
    @:native("PcvModuleId_VI")
    extern public static var PcvModuleId_VI(default, never):Int;

    /**
     * PcvModuleId SDMMC1
     */
    @:native("PcvModuleId_SDMMC1")
    extern public static var PcvModuleId_SDMMC1(default, never):Int;

    /**
     * PcvModuleId SDMMC2
     */
    @:native("PcvModuleId_SDMMC2")
    extern public static var PcvModuleId_SDMMC2(default, never):Int;

    /**
     * PcvModuleId SDMMC3
     */
    @:native("PcvModuleId_SDMMC3")
    extern public static var PcvModuleId_SDMMC3(default, never):Int;

    /**
     * PcvModuleId SDMMC4
     */
    @:native("PcvModuleId_SDMMC4")
    extern public static var PcvModuleId_SDMMC4(default, never):Int;

    /**
     * PcvModuleId OWR
     */
    @:native("PcvModuleId_OWR")
    extern public static var PcvModuleId_OWR(default, never):Int;

    /**
     * PcvModuleId CSITE
     */
    @:native("PcvModuleId_CSITE")
    extern public static var PcvModuleId_CSITE(default, never):Int;

    /**
     * PcvModuleId TSEC
     */
    @:native("PcvModuleId_TSEC")
    extern public static var PcvModuleId_TSEC(default, never):Int;

    /**
     * PcvModuleId MSELECT
     */
    @:native("PcvModuleId_MSELECT")
    extern public static var PcvModuleId_MSELECT(default, never):Int;

    /**
     * PcvModuleId HDA2CODEC 2X
     */
    @:native("PcvModuleId_HDA2CODEC_2X")
    extern public static var PcvModuleId_HDA2CODEC_2X(default, never):Int;

    /**
     * PcvModuleId ACTMON
     */
    @:native("PcvModuleId_ACTMON")
    extern public static var PcvModuleId_ACTMON(default, never):Int;

    /**
     * PcvModuleId I2C SLOW
     */
    @:native("PcvModuleId_I2C_SLOW")
    extern public static var PcvModuleId_I2C_SLOW(default, never):Int;

    /**
     * PcvModuleId SOR1
     */
    @:native("PcvModuleId_SOR1")
    extern public static var PcvModuleId_SOR1(default, never):Int;

    /**
     * PcvModuleId SATA
     */
    @:native("PcvModuleId_SATA")
    extern public static var PcvModuleId_SATA(default, never):Int;

    /**
     * PcvModuleId HDA
     */
    @:native("PcvModuleId_HDA")
    extern public static var PcvModuleId_HDA(default, never):Int;

    /**
     * PcvModuleId XUSB CORE HOST
     */
    @:native("PcvModuleId_XUSB_CORE_HOST")
    extern public static var PcvModuleId_XUSB_CORE_HOST(default, never):Int;

    /**
     * PcvModuleId XUSB FALCON
     */
    @:native("PcvModuleId_XUSB_FALCON")
    extern public static var PcvModuleId_XUSB_FALCON(default, never):Int;

    /**
     * PcvModuleId XUSB FS
     */
    @:native("PcvModuleId_XUSB_FS")
    extern public static var PcvModuleId_XUSB_FS(default, never):Int;

    /**
     * PcvModuleId XUSB CORE DEV
     */
    @:native("PcvModuleId_XUSB_CORE_DEV")
    extern public static var PcvModuleId_XUSB_CORE_DEV(default, never):Int;

    /**
     * PcvModuleId XUSB SS HOSTDEV
     */
    @:native("PcvModuleId_XUSB_SS_HOSTDEV")
    extern public static var PcvModuleId_XUSB_SS_HOSTDEV(default, never):Int;

    /**
     * PcvModuleId UARTA
     */
    @:native("PcvModuleId_UARTA")
    extern public static var PcvModuleId_UARTA(default, never):Int;

    /**
     * PcvModuleId UARTB
     */
    @:native("PcvModuleId_UARTB")
    extern public static var PcvModuleId_UARTB(default, never):Int;

    /**
     * PcvModuleId UARTC
     */
    @:native("PcvModuleId_UARTC")
    extern public static var PcvModuleId_UARTC(default, never):Int;

    /**
     * PcvModuleId UARTD
     */
    @:native("PcvModuleId_UARTD")
    extern public static var PcvModuleId_UARTD(default, never):Int;

    /**
     * PcvModuleId HOST1X
     */
    @:native("PcvModuleId_HOST1X")
    extern public static var PcvModuleId_HOST1X(default, never):Int;

    /**
     * PcvModuleId ENTROPY
     */
    @:native("PcvModuleId_ENTROPY")
    extern public static var PcvModuleId_ENTROPY(default, never):Int;

    /**
     * PcvModuleId SOC THERM
     */
    @:native("PcvModuleId_SOC_THERM")
    extern public static var PcvModuleId_SOC_THERM(default, never):Int;

    /**
     * PcvModuleId VIC
     */
    @:native("PcvModuleId_VIC")
    extern public static var PcvModuleId_VIC(default, never):Int;

    /**
     * PcvModuleId NVENC
     */
    @:native("PcvModuleId_NVENC")
    extern public static var PcvModuleId_NVENC(default, never):Int;

    /**
     * PcvModuleId NVJPG
     */
    @:native("PcvModuleId_NVJPG")
    extern public static var PcvModuleId_NVJPG(default, never):Int;

    /**
     * PcvModuleId NVDEC
     */
    @:native("PcvModuleId_NVDEC")
    extern public static var PcvModuleId_NVDEC(default, never):Int;

    /**
     * PcvModuleId QSPI
     */
    @:native("PcvModuleId_QSPI")
    extern public static var PcvModuleId_QSPI(default, never):Int;

    /**
     * PcvModuleId VI I2C
     */
    @:native("PcvModuleId_VI_I2C")
    extern public static var PcvModuleId_VI_I2C(default, never):Int;

    /**
     * PcvModuleId TSECB
     */
    @:native("PcvModuleId_TSECB")
    extern public static var PcvModuleId_TSECB(default, never):Int;

    /**
     * PcvModuleId APE
     */
    @:native("PcvModuleId_APE")
    extern public static var PcvModuleId_APE(default, never):Int;

    /**
     * PcvModuleId ACLK
     */
    @:native("PcvModuleId_ACLK")
    extern public static var PcvModuleId_ACLK(default, never):Int;

    /**
     * PcvModuleId UARTAPE
     */
    @:native("PcvModuleId_UARTAPE")
    extern public static var PcvModuleId_UARTAPE(default, never):Int;

    /**
     * PcvModuleId EMC
     */
    @:native("PcvModuleId_EMC")
    extern public static var PcvModuleId_EMC(default, never):Int;

    /**
     * PcvModuleId PLLE0 0
     */
    @:native("PcvModuleId_PLLE0_0")
    extern public static var PcvModuleId_PLLE0_0(default, never):Int;

    /**
     * PcvModuleId PLLE0 1
     */
    @:native("PcvModuleId_PLLE0_1")
    extern public static var PcvModuleId_PLLE0_1(default, never):Int;

    /**
     * PcvModuleId DSI
     */
    @:native("PcvModuleId_DSI")
    extern public static var PcvModuleId_DSI(default, never):Int;

    /**
     * PcvModuleId MAUD
     */
    @:native("PcvModuleId_MAUD")
    extern public static var PcvModuleId_MAUD(default, never):Int;

    /**
     * PcvModuleId DPAUX1
     */
    @:native("PcvModuleId_DPAUX1")
    extern public static var PcvModuleId_DPAUX1(default, never):Int;

    /**
     * PcvModuleId MIPI CAL
     */
    @:native("PcvModuleId_MIPI_CAL")
    extern public static var PcvModuleId_MIPI_CAL(default, never):Int;

    /**
     * PcvModuleId UART FST MIPI CAL
     */
    @:native("PcvModuleId_UART_FST_MIPI_CAL")
    extern public static var PcvModuleId_UART_FST_MIPI_CAL(default, never):Int;

    /**
     * PcvModuleId OSC
     */
    @:native("PcvModuleId_OSC")
    extern public static var PcvModuleId_OSC(default, never):Int;

    /**
     * PcvModuleId SCLK
     */
    @:native("PcvModuleId_SCLK")
    extern public static var PcvModuleId_SCLK(default, never):Int;

    /**
     * PcvModuleId SOR SAFE
     */
    @:native("PcvModuleId_SOR_SAFE")
    extern public static var PcvModuleId_SOR_SAFE(default, never):Int;

    /**
     * PcvModuleId XUSB SS
     */
    @:native("PcvModuleId_XUSB_SS")
    extern public static var PcvModuleId_XUSB_SS(default, never):Int;

    /**
     * PcvModuleId XUSB HOST
     */
    @:native("PcvModuleId_XUSB_HOST")
    extern public static var PcvModuleId_XUSB_HOST(default, never):Int;

    /**
     * PcvModuleId XUSB DEV
     */
    @:native("PcvModuleId_XUSB_DEV")
    extern public static var PcvModuleId_XUSB_DEV(default, never):Int;

    /**
     * PcvModuleId EXTPERIPH1
     */
    @:native("PcvModuleId_EXTPERIPH1")
    extern public static var PcvModuleId_EXTPERIPH1(default, never):Int;

    /**
     * PcvModuleId AHUB
     */
    @:native("PcvModuleId_AHUB")
    extern public static var PcvModuleId_AHUB(default, never):Int;

    /**
     * PcvModuleId HDA2HDMICODEC
     */
    @:native("PcvModuleId_HDA2HDMICODEC")
    extern public static var PcvModuleId_HDA2HDMICODEC(default, never):Int;

    /**
     * PcvModuleId PLLP5
     */
    @:native("PcvModuleId_PLLP5")
    extern public static var PcvModuleId_PLLP5(default, never):Int;

    /**
     * PcvModuleId USBD
     */
    @:native("PcvModuleId_USBD")
    extern public static var PcvModuleId_USBD(default, never):Int;

    /**
     * PcvModuleId USB2
     */
    @:native("PcvModuleId_USB2")
    extern public static var PcvModuleId_USB2(default, never):Int;

    /**
     * PcvModuleId PCIE
     */
    @:native("PcvModuleId_PCIE")
    extern public static var PcvModuleId_PCIE(default, never):Int;

    /**
     * PcvModuleId AFI
     */
    @:native("PcvModuleId_AFI")
    extern public static var PcvModuleId_AFI(default, never):Int;

    /**
     * PcvModuleId PCIEXCLK
     */
    @:native("PcvModuleId_PCIEXCLK")
    extern public static var PcvModuleId_PCIEXCLK(default, never):Int;

    /**
     * PcvModuleId PEX USB UPHY
     */
    @:native("PcvModuleId_PEX_USB_UPHY")
    extern public static var PcvModuleId_PEX_USB_UPHY(default, never):Int;

    /**
     * PcvModuleId XUSB PADCTL
     */
    @:native("PcvModuleId_XUSB_PADCTL")
    extern public static var PcvModuleId_XUSB_PADCTL(default, never):Int;

    /**
     * PcvModuleId APBDMA
     */
    @:native("PcvModuleId_APBDMA")
    extern public static var PcvModuleId_APBDMA(default, never):Int;

    /**
     * PcvModuleId USB2 TRK
     */
    @:native("PcvModuleId_USB2_TRK")
    extern public static var PcvModuleId_USB2_TRK(default, never):Int;

    /**
     * PcvModuleId PLLE0 2
     */
    @:native("PcvModuleId_PLLE0_2")
    extern public static var PcvModuleId_PLLE0_2(default, never):Int;

    /**
     * PcvModuleId PLLE0 3
     */
    @:native("PcvModuleId_PLLE0_3")
    extern public static var PcvModuleId_PLLE0_3(default, never):Int;

    /**
     * PcvModuleId CEC
     */
    @:native("PcvModuleId_CEC")
    extern public static var PcvModuleId_CEC(default, never):Int;

    /**
     * PcvModuleId EXTPERIPH2
     */
    @:native("PcvModuleId_EXTPERIPH2")
    extern public static var PcvModuleId_EXTPERIPH2(default, never):Int;
}

/**
 * PcvClockRatesListType structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("PcvClockRatesListType")
extern class PcvClockRatesListType {
    /**
     * PcvClockRatesListType Invalid
     */
    @:native("PcvClockRatesListType_Invalid")
    extern public static var PcvClockRatesListType_Invalid(default, never):Int;

    /**
     * PcvClockRatesListType Discrete
     */
    @:native("PcvClockRatesListType_Discrete")
    extern public static var PcvClockRatesListType_Discrete(default, never):Int;

    /**
     * PcvClockRatesListType Range
     */
    @:native("PcvClockRatesListType_Range")
    extern public static var PcvClockRatesListType_Range(default, never):Int;
}

/**
 * @author SciresM
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Pcv {
    /**
     * Initialize pcv.
     *
     * @return ResultType
     */
    @:native("pcvInitialize")
    extern public static function pcvInitialize():ResultType;

    /**
     * Exit pcv.
     */
    @:native("pcvExit")
    extern public static function pcvExit():Void;

    /**
     * Gets the Service object for the actual pcv service session.
     *
     * @return Pointer<Service>
     */
    @:native("pcvGetServiceSession")
    extern public static function pcvGetServiceSession():Pointer<Service>;

    /**
     * @param module_id
     * @param module
     *
     * @return ResultType
     */
    @:native("pcvGetModuleId")
    extern public static function pcvGetModuleId(module_id:Pointer<PcvModuleId>, module:Int):ResultType;

    /**
     * Only available on [1.0.0-7.0.1].
     *
     * @param module
     * @param out_hz
     *
     * @return ResultType
     */
    @:native("pcvGetClockRate")
    extern public static function pcvGetClockRate(module:Int, out_hz:Pointer<UInt32>):ResultType;

    /**
     * Only available on [1.0.0-7.0.1].
     *
     * @param module
     * @param hz
     *
     * @return ResultType
     */
    @:native("pcvSetClockRate")
    extern public static function pcvSetClockRate(module:Int, hz:UInt32):ResultType;

    /**
     * Only available on [1.0.0-7.0.1].
     *
     * @param power_domain
     * @param state
     *
     * @return ResultType
     */
    @:native("pcvSetVoltageEnabled")
    extern public static function pcvSetVoltageEnabled(power_domain:UInt32, state:Bool):ResultType;

    /**
     * Only available on [1.0.0-7.0.1].
     *
     * @param isEnabled
     * @param power_domain
     *
     * @return ResultType
     */
    @:native("pcvGetVoltageEnabled")
    extern public static function pcvGetVoltageEnabled(isEnabled:Pointer<Bool>, power_domain:UInt32):ResultType;

    /**
     * Only available on [1.0.0-7.0.1].
     *
     * @param module
     * @param rates
     * @param max_count
     * @param out_type
     * @param out_count
     *
     * @return ResultType
     */
    @:native("pcvGetPossibleClockRates")
    extern public static function pcvGetPossibleClockRates(module:Int, rates:Pointer<UInt32>, max_count:Int32, out_type:Pointer<PcvClockRatesListType>, out_count:Pointer<Int32>):ResultType;
}
