DefinitionBlock ("", "SSDT", 2, "DRTNIA", "TPD0", 0x00001000)
{
    External (_SB_.PCI0.I2CM, MethodObj)
    External (_SB_.PCI0.I2C0, DeviceObj)
    External (_SB_.PCI0.I2C0.I2CX, IntObj)
    External (_SB_.PCI0.I2C0.XPS3, MethodObj)
    External (_SB_.PCI0.I2C0.TPD0, DeviceObj)
    External (_SB_.PCI0.I2C0.TPD0.BADR, FieldUnitObj)
    External (_SB_.PCI0.I2C0.TPD0.SBFG, BuffObj)
    External (_SB_.PCI0.I2C0.TPD0.XCRS, MethodObj)

    Scope (_SB.PCI0.I2C0)
    {
        Method (_PS3, 0, NotSerialized)
        {
            If (!_OSI ("Darwin"))
            {
                \_SB.PCI0.I2C0.XPS3 ()
            }
        }
    }

    Scope (_SB.PCI0.I2C0.TPD0)
    {
        Method (_S0W, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Return (Zero)
            }
            Else
            {
                Return (0x03)
            }
        }

        Method (_CRS, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Return (ConcatenateResTemplate (\_SB.PCI0.I2CM (\_SB.PCI0.I2C0.I2CX, BADR, 0x000186A0), SBFG))
            }
            Else
            {
                Return (\_SB.PCI0.I2C0.TPD0.XCRS ())
            }
        }
    }
}
