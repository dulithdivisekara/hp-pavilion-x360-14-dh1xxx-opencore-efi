DefinitionBlock ("", "SSDT", 2, "DRTNIA", "TPD0", 0x00001000)
{
    External (_SB_.PCI0.I2CM, MethodObj)
    External (_SB_.PCI0.I2C0.I2CX, IntObj)
    External (_SB_.PCI0.I2C0.TPD0, DeviceObj)
    External (_SB_.PCI0.I2C0.TPD0.BADR, FieldUnitObj)
    External (_SB_.PCI0.I2C0.TPD0.SBFI, BuffObj)
    External (_SB_.PCI0.I2C0.TPD0.SPED, FieldUnitObj)
    External (_SB_.PCI0.I2C0.TPD0.XCRS, MethodObj)

    Scope (_SB.PCI0.I2C0.TPD0)
    {
        Method (_CRS, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Return (ConcatenateResTemplate (\_SB.PCI0.I2CM (\_SB.PCI0.I2C0.I2CX, BADR, SPED), SBFI))
            }
            Else
            {
                Return (\_SB.PCI0.I2C0.TPD0.XCRS ())
            }
        }
    }
}
