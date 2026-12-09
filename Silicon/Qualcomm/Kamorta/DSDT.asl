DefinitionBlock ("DSDT.aml", "DSDT", 2, "QCOM ", "KAMORTA ", 3)
{
    External (\_SB.PSUB, StrObj)

    Scope (\_SB)
    {
        Name (EMUL, 0xFFFFFFFF)

        Device (UFS0)
        {
            Alias (\_SB.EMUL, EMUL)

            Name (_HID, "QCOM24A5")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x04804000, 0x0000C000)

                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 0x184 }
            })

            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }

            Device (DEV0)
            {
                Name (_ADR, 8)
                Name (_RMV, 0)
            }
        }

        Device (SDC1)
        {
            Name (_HID, "QCOM24BF")
            Name (_CID, "ACPIQCOM24BF")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name  (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x04744000, 0x00002000)

                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 0x17C }
            })

            Method (_DIS, 0, NotSerialized) {}
            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }

            Device (EMMC)
            {
                Name (_ADR, 8)
                Name (_RMV, 0)
            }
        }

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

        Device (URS0)
        {
            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }

            Name (_HID, "QCOM0497")
            Name (_CID, Package () { "PNP0CA1", "QCOMFFE1" })
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x04E00000, 0x00100000)
            })

            Name (_DSD, Package ()
            {
                ToUUID ("DAFFD814-6EBA-4D8C-8A91-BC9BBF4AA301"),
                Package ()
                {
                    Package () { "RoleSwitchMode", 1 }
                }
            })

            Device (USB0)
            {
                Name (_ADR, 0)
                Name (_S0W, 0)

                Name (_CRS, ResourceTemplate ()
                {
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, ,, )        { 0x11F }
                    Interrupt (ResourceConsumer, Level, ActiveHigh, SharedAndWake, ,, ) { 0x14E }
                    Interrupt (ResourceConsumer, Level, ActiveHigh, SharedAndWake, ,, ) { 0x1C6 }
                    Interrupt (ResourceConsumer, Edge,  ActiveHigh, SharedAndWake, ,, ) { 0x124 }
                })

                Device (RHUB)
                {
                    Name (_ADR, 0)

                    Device (PRT1)
                    {
                        Name (_ADR, 1)

                        Name (_UPC, Package ()
                        {
                            1,
                            9,
                            0,
                            0
                        })

                        Name (_PLD, Package ()
                        {
                            Buffer ()
                            {
                                0x82,
                                0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00,
                                0x69,
                                0x0C,
                                0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00,
                                0xFF, 0xFF, 0xFF, 0xFF
                            }
                        })
                    }
                }

                Method (CCVL, 0, NotSerialized) { Return (Buffer () { 2 }) }
                Method (HSEN, 0, NotSerialized) { Return (Buffer () { 0 }) }

                Method (_DSM, 4, Serialized)
                {
                    Switch (ToBuffer (Arg0))
                    {
                        Case (ToUUID ("CE2EE385-00E6-48CB-9F05-2EDB927C4899"))
                        {
                            Switch (ToInteger (Arg2))
                            {
                                Case (0)
                                {
                                    Switch (ToInteger (Arg1))
                                    {
                                        Case (0)
                                        {
                                            Return (Buffer () { 0x1D })
                                        }

                                        Default
                                        {
                                            Return (Buffer () { 1 })
                                        }
                                    }

                                    Return (Buffer () { 0 })
                                }

                                Case (2)
                                {
                                    Return (0)
                                }

                                Case (3)
                                {
                                    Return (0)
                                }

                                Case (4)
                                {
                                    Return (2)
                                }

                                Default
                                {
                                    Return (Buffer () { 0 })
                                }

                            }
                        }

                        Default
                        {
                            Return (Buffer () { 0 })
                        }
                    }
                }

                Method (PHYC, 0, Serialized)
                {
                    Return ( Package () {} )
                }

                Method (_STA, 0, NotSerialized) { Return (0x0F) }
            }

            Device (UFN0)
            {
                Name (_ADR, 1)
                Name (_S0W, 0)

                Name (_CRS, ResourceTemplate ()
                {
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, ,, )        { 0x11F }
                    Interrupt (ResourceConsumer, Level, ActiveHigh, SharedAndWake, ,, ) { 0x14E }
                })

                Name (_UPC, Package ()
                {
                    1,
                    9,
                    0,
                    0
                })

                Name (_PLD, Package ()
                {
                    Buffer ()
                    {
                        0x82,
                        0x00, 0x00, 0x00,
                        0x00, 0x00, 0x00, 0x00,
                        0x69,
                        0x0C,
                        0x00, 0x00,
                        0x00, 0x00, 0x00, 0x00,
                        0xFF, 0xFF, 0xFF, 0xFF
                    }
                })

                Method (CCVL, 0, NotSerialized) { Return (Buffer () { 2 }) }

                Method (_DSM, 4, Serialized)
                {
                    Switch (ToBuffer (Arg0))
                    {
                        Case (ToUUID ("FE56CFEB-49D5-4378-A8A2-2978DBE54AD2"))
                        {
                            Switch (ToInteger (Arg2))
                            {
                                Case (0)
                                {
                                    Switch (ToInteger (Arg1))
                                    {
                                        Case (0)
                                        {
                                            Return (Buffer () { 3 })
                                        }

                                        Default
                                        {
                                            Return (Buffer () { 1 })
                                        }
                                    }

                                    Return (Buffer () { 0 })
                                }

                                Case (1)
                                {
                                    Return ( 0x20 )
                                }

                                Default
                                {
                                    Return (Buffer () { 0 })
                                }
                            }
                        }

                        Case (ToUUID ("18DE299F-9476-4FC9-B43B-8AEB713ED751"))
                        {
                            Switch (ToInteger (Arg2))
                            {
                                Case (0)
                                {
                                    Switch (ToInteger (Arg1))
                                    {
                                        Case (0)
                                        {
                                            Return (Buffer () { 3 })
                                        }

                                        Default
                                        {
                                            Return (Buffer () { 1 })
                                        }
                                    }

                                    Return (Buffer () { 0 })
                                }

                                Case (1)
                                {
                                    Return ( 0x39 )
                                }

                                Default
                                {
                                    Return (Buffer () { 0 })
                                }
                            }
                        }

                        Default
                        {
                            Return (Buffer () { 0 })
                        }
                    }
                }

                Method (PHYC, 0, Serialized)
                {
                    Return ( Package () {} )
                }

                Method (_STA, 0, NotSerialized) { Return (0x00) }
            }
        }

        Device (SPMI)
        {
            Name (_HID, "KMRT2077")
            Name (_CID, "PNP0CA2")
            Name (_UID, 1)
            Name (_CCA, 0)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x01C00000, 0x02800000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, ,, ) { 0xD7 }
            })

            Method (CONF, 0, NotSerialized)
            {
                Name (XBUF, Buffer (0x1A)
                {
                    0x00, 0x01, 0x01, 0x01, 0xFF, 0x00, 0x02, 0x00,
                    0x0A, 0x07, 0x04, 0x07, 0x01, 0xFF, 0x10, 0x01,
                    0x00, 0x01, 0x01, 0xC0, 0x00, 0x00, 0x02, 0x80,
                    0x00, 0x00
                })
                Return (XBUF)
            }

            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }
            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (PMIC)
        {
            Name (_HID, "KMRT1984")
            Name (_CID, "PNP0CA3")
            Name (_DEP, Package () { \_SB.SPMI })

            Name (PMCF, Package ()
            {
                0x02,

                Package ()
                {
                    0x00,
                    0x01
                },

                Package ()
                {
                    0x02,
                    0x03
                }
            })

            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }
            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (PM01)
        {
            Name (_HID, "KMRT0228")
            Name (_UID, 1)
            Name (_DEP, Package () { \_SB.SPMI, \_SB.PMIC })

            Name (_CRS, ResourceTemplate ()
            {
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, ,, ) { 0xD7 }
            })

            Method (_DSM, 4, NotSerialized)
            {
                Switch (ToBuffer (Arg0))
                {
                    Case (ToUUID ("4F248F40-D5E2-499F-834C-27758EA1CD3F"))
                    {
                        Switch (ToInteger (Arg2))
                        {
                            Case (0)
                            {
                                Return (Buffer () { 0x03 })
                            }

                            Case (1)
                            {
                                Return (Package () { 0x00, 0x01 })
                            }
                        }
                    }
                }

                Return (Buffer () { 0x00 })
            }

            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }
            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }
    }
}
