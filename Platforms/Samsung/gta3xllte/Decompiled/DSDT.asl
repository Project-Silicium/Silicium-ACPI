DefinitionBlock ("DSDT.aml", "DSDT", 2, "SAMSUN", "S5E7885 ", 3)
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

        Device (CPU4)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 4)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU5)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 5)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU6)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 6)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU7)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 7)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (GPI0)
        {
            Name (_HID, "EXNS7881")
            Name (_UID, 0)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x11CB0000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x20 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x21 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x22 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x23 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x24 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x25 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x26 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x27 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x28 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x29 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2B }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2C }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2D }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2E }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2F }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (45)
            }
        }

        Device (GPI1)
        {
            Name (_HID, "EXNS7880")
            Name (_UID, 1)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x148F0000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xA2 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xA2 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xA2 }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (24)
            }
        }

        Device (GPI2)
        {
            Name (_HID, "EXNS7880")
            Name (_UID, 2)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x13430000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (32)
            }
        }

        Device (GPI3)
        {
            Name (_HID, "EXNS7880")
            Name (_UID, 3)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x139B0000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (136)
            }
        }

        Device (I2C4)
        {
            Name (_HID, "EXNS7882")
            Name (_UID, 4)
            Name (_CCA, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x13870000, 0x00001000)

                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , )
                {
                    284
                }

                PinFunction (Exclusive, PullUp, 2, "\\_SB.GPI3", 0, ResourceConsumer, , )
                {
                    0x28,
                    0x29
                }
            })
        }

        Device (BTNS)
        {
            Name (_HID, "ACPI0011")
            Name (_UID, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                GpioInt (Edge, ActiveBoth, ExclusiveAndWake, PullNone,
                    0x0BB8, "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x001F
                }

                GpioInt (Edge, ActiveBoth, Exclusive, PullNone,
                    0x0BB8, "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x001D
                }

                GpioInt (Edge, ActiveBoth, Exclusive, PullNone,
                    0x0BB8, "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x001E
                }
            })

            Name (_DSD, Package (0x02)
            {
                ToUUID ("FA6BD625-9CE8-470D-A2C7-B3CA36C4282E"),
                Package (0x04)
                {
                    Package (0x05)
                    {
                        0, 1, 0, 0x01, 0x0D
                    },

                    Package (0x05)
                    {
                        1, 0, 1, 0x01, 0x81
                    },

                    Package (0x05)
                    {
                        1, 1, 1, 0x0C, 0xE9
                    },

                    Package (0x05)
                    {
                        1, 2, 1, 0x0C, 0xEA
                    }
                }
            })
        }

        Device (MMC0)
        {
            Name (_HID, "EXNS000A")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x13500000, 0x00002000)

                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 0xB2 }
            })

            Name (_DSD, Package () {
                ToUUID ("DAFFD814-6EBA-4D8C-8A91-BC9BBF4AA301"),

                Package () {
                    Package () { "fifo-depth",        0x40 },
                    Package () { "clock-frequency",   100000000 },
                    Package () { "max-frequency",     800000000 },
                    Package () { "bus-width",         8 },
                    Package () { "cap-mmc-highspeed", 1 },
                    Package () { "sd-uhs-ddr50",      1 },
                    Package () { "sd-uhs-sdr50",      1 },
                    Package () { "sd-uhs-sdr104",     1 },
                    Package () { "broken-cd",         1 },
                    Package () { "mmc-hs200-1_8v",    1 },
                }
            })

            Method (_DIS, 0, NotSerialized) {}
            Method (_STA, 0, NotSerialized) { Return (0x0F) }

            Device (EMMC)
            {
                Name (_ADR, 8)
                Name (_RMV, 0)
            }
        }

        Device (TSP0)
        {
            Name (_HID, "FTSA90A")
            Name (_UID, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                I2cSerialBus (
                    0x49,
                    ControllerInitiated,
                    400000,
                    AddressingMode7Bit,
                    "\\_SB.I2C4",
                    0,
                    ResourceConsumer,
                    ,
                )

                GpioInt (Level, ActiveLow, Exclusive, PullNone, 0,
                    "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x10
                }

                GpioIo (Exclusive, PullNone, 0, 0, IoRestrictionOutputOnly,
                    "\\_SB.GPI3", 0, ResourceConsumer, , )
                {
                    0x63
                }

                GpioIo (Exclusive, PullNone, 0, 0, IoRestrictionOutputOnly,
                    "\\_SB.GPI3", 0, ResourceConsumer, , )
                {
                    0x62
                }
            })
        }
    }
}
