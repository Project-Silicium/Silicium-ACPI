//
// DSDT for Qualcomm MSM8916 (Snapdragon 410) - Xiaomi Redmi 2 (wt88047)
//
DefinitionBlock ("DSDT.aml", "DSDT", 2, "QCOM  ", "QSW8916 ", 2)
{
    Scope (\_SB)
    {
        Device (CPU0)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 0)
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
                Memory32Fixed (ReadWrite, 0x078D9100, 0x00000300)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 166 }
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (TCS0)
        {
            Name (_HID, "FTSC6436")
            Name (_CID, "MSHW1003")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x078B9000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x0100C000, 0x00002000)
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
