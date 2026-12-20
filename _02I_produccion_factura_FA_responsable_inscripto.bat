REM FACTURA "A" A RESPONSABLE INSCRIPTO
REM c=Categoria IVA receptor ID AQUI 1 => -catIVA 1
REM 1 responsable inscripto
REM 4 exento
REM 5 consumidor final
REM 6 responsable monotributo
REM 9 proveedor del exterior
REM 10 cliente del exterior
REM 14 organismo del estado / público
REM POR DEFECTO LAS FACTURAS A SON A RESPONSABLE INSCRIPTO Y POR DEFECTO 21% DE IVA
REM FacturaARCA -cuit 20xxxxxxxxx -FA 121 -a -f -s -modoP 
FacturaARCA -catIVA 1 -cuit 20xxxxxxxxx -FA 121 -a -f -s -modoP 
