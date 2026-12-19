DefinitionBlock ("", "SSDT", 2, "DRTNIA", "dGPUOff", 0x00001000)
{
    External (_SB_.PCI0.HGOF, MethodObj)

    Scope (\_SB)
    {
        Device (DGOF)
        {
            Name (_HID, "DGOF0000")
            Method (_INI, 0, NotSerialized)
            {
                If (_OSI ("Darwin"))
                {
                    If (CondRefOf (\_SB.PCI0.HGOF))
                    {
                        \_SB.PCI0.HGOF ()
                    }
                }
            }
        }
    }
}
