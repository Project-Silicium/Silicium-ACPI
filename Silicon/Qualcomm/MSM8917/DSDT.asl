//
// Minimal DSDT for Qualcomm MSM8917 (Snapdragon 425)
// Stage 1: CPUs only. Storage (SDHC @ 0x07824000) / USB / etc. will be added in Stage 2.
//
DefinitionBlock ("DSDT.aml", "DSDT", 2, "QCOM  ", "QSW8917 ", 3)
{
    Scope (\_SB)
    {
        Device (CPU0)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 0)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU1)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 1)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU2)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 2)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU3)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 3)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (SDC1)
        {
            Name (_HID, "QCOM2466")
            Name (_CID, "PNP0D40")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x07824900, 0x00000500)
                Memory32Fixed (ReadWrite, 0x07824000, 0x00000800)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 155 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 170 }
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }

            Device (EMMC)
            {
                Name (_ADR, 8)
                Name (_RMV, 0)
            }
        }

        Device (USB0)
        {
            Name (_HID, "PNP0D20")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x078DB100, 0x00000300)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 166 }
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        //
        // FocalTech FT5346 Touchscreen (Standalone Direct-MMIO Mode)
        // - Memory[0]: BLSP1 QUP3 I2C v2 Controller (0x078B7000, 0x1000)
        // - Memory[1]: TLMM GPIO 64 (Reset) & GPIO 65 (INT) (0x01040000, 0x2000)
        // Standalone MMIO avoids PnP Code 51 on MSM8917 (no 64-bit QCOM2405/QCOM2411 drivers).
        //
        Device (TCS0)
        {
            Name (_HID, "FTSC5346")
            Name (_CID, "MSHW1003")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x078B7000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x01040000, 0x00002000)
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        //
        // Battery + OTG boost, direct MMIO on BLSP2 QUP1 (driver: riva_batt)
        // BQ25601 charger @ 0x6B, BQ27426 fuel gauge @ 0x55, GPIO18/19.
        // UEFI must enable the BLSP2 AHB and QUP1 I2C clocks and mux GPIO18/19
        // BEFORE the driver is installed, or Windows may crash on first access.
        //
        Device (BATT)
        {
            Name (_HID, "RIVA2560")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x07AF5000, 0x00000600)
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        //
        // Physical Hardware Buttons (Power, Volume+, Volume-) via Direct-MMIO
        // - Memory[0]: TLMM GPIO 91 (Volume Up, active-low) @ 0x0105B000
        // - Memory[1]: SPMI Core (channel table @ +0x800)   @ 0x0200F000
        // - Memory[2]: SPMI Observer (PM8937 PON Power/Vol-) @ 0x02C00000
        //
        Device (BTNS)
        {
            Name (_HID, "RIVA0001")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x0105B000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x0200F000, 0x00002000)
                Memory32Fixed (ReadWrite, 0x02C00000, 0x00800000)
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (UAR0)
        {
            Name (_HID, "QCOM241E")
            Name (_UID, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x078B0000, 0x00001000)
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }
    }
}
