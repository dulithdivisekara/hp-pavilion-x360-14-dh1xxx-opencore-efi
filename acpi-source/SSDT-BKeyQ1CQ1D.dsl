DefinitionBlock ("", "SSDT", 2, "DRTNIA", "BKeyQ1C", 0x00001000)
{
    External (_SB_.PCI0.GFX0.DD02, DeviceObj)
    External (_SB_.PCI0.LPCB.EC0, DeviceObj)
    External (_SB_.PCI0.LPCB.EC0.XQ1C, MethodObj)
    External (_SB_.PCI0.LPCB.EC0.XQ1D, MethodObj)

    Scope (_SB.PCI0.LPCB.EC0)
    {
        Method (_Q1C, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Notify (\_SB.PCI0.GFX0.DD02, 0x86)
            }
            Else
            {
                \_SB.PCI0.LPCB.EC0.XQ1C ()
            }
        }

        Method (_Q1D, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Notify (\_SB.PCI0.GFX0.DD02, 0x87)
            }
            Else
            {
                \_SB.PCI0.LPCB.EC0.XQ1D ()
            }
        }
    }
}
