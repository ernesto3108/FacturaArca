REM FACTURA "C" A CONSUMIDOR FINAL
REM catIVA=Categoria IVA receptor ID AQUI 5 => -catIVA 5
REM 1 responsable inscripto
REM 4 exento
REM 5 consumidor final
REM 6 responsable monotributo
REM 9 proveedor del exterior
REM 10 cliente del exterior
REM 14 organismo del estado / público
FacturaARCA -catIVA 5 -FC 431.5 -nDoc 1234567 -tDoc 96 -a -f -s -modoT
