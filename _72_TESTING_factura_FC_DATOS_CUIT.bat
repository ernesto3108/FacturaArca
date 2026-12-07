REM FACTURA "C" A CONSUMIDOR FINAL
REM catIVA=Categoria IVA receptor ID AQUI 6 => -catIVA 6
REM 1 responsable inscripto
REM 4 exento
REM 5 consumidor final
REM 6 responsable monotributo
REM 9 proveedor del exterior
REM 10 cliente del exterior
REM 14 organismo del estado / público
FacturaARCA -catIVA 1 -FC 431.5 -cuit 30000000007 -tDoc 80 -a -f -s -modoT
