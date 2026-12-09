DefinitionBlock ("SSDT.aml", "SSDT", 2, "XIAOMI", "LIME   ", 3)
{
    External (\_SB.UFS0, DeviceObj)
    External (\_SB.SDC1, DeviceObj)
    External (\_SB.URS0, DeviceObj)
    External (\_SB.PM01, DeviceObj)

    Scope (\_SB)
    {
        Name (PSUB, "IDP06115")

        Device (BTNS)
        {
            Name (_HID, "ACPI0011")
            Name (_UID, 0)
            Name (_DEP, Package () { \_SB.PM01 })

            Name (_CRS, ResourceTemplate ()
            {
                GpioInt (Edge, ActiveBoth, ExclusiveAndWake, PullDown, 0x05DC, "\\_SB.PM01", ,) { 0x0000 }
                GpioInt (Edge, ActiveBoth, Exclusive,        PullUp,   0x05DC, "\\_SB.PM01", ,) { 0x0205 }
                GpioInt (Edge, ActiveBoth, Exclusive,        PullDown, 0x05DC, "\\_SB.PM01", ,) { 0x0001 }
            })

            Name (_DSD, Package ()
            {
                ToUUID ("FA6BD625-9CE8-470D-A2C7-B3CA36C4282E"),

                Package ()
                {
                    Package () { 0, 1, 0, 1, 13 },
                    Package () { 1, 0, 1, 1, 129 },
                    Package () { 1, 1, 1, 12, 233 },
                    Package () { 1, 2, 1, 12, 234 }
                }
            })

            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }
            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }
    }

    Scope (\_SB.URS0)
    {
        Method (_STA, 0, NotSerialized) { Return (0x0F) }
    }

    Scope (\_SB.UFS0)
    {
        Method (_STA, 0, NotSerialized) { Return (0x0F) }
    }

    Scope (\_SB.SDC1)
    {
        Method (_STA, 0, NotSerialized) { Return (0x00) }
    }
}
