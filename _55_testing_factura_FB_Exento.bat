REM FACTURA B A IVA EXENTO
REM -catIVA 4 CATEGORIA DE IVA (EXENTO)
REM -FB 531.5 FACTURA TIPO B TOTAL=531.50  
REM -iva4 o bien -4 total al 10.50% de IVA = 200
REM -iva5 o bien -5 total al 21% de IVA = 131.50
REM -iva3 o bien -3 total al 0% de IVA = 200 (Internamente se pasa a operaciones exentas de iva) 
REM -a VER RESPUESTA DE ARCA
REM -modoT MODO TESTING U HOMOLOGACION (SI EN "datosemisor.arca" se especifica el modo no hace falta aqui)
REM SI QUIERO PEDIR OTRO TICKET DE ACCESO (TA) AGREGO LA OPCION -fechaTA PARA QUE ACTUALICE LA FECHA (Y HORA) DEL TA 
REM FacturaARCA -fechaTA -catIVA 4 -cuit 30000000007 -FB 531.50 -iva4 200 -iva5 131.50 -iva3 200 -a -modoT

REM Los siguientes comandos son equivalentes:

FacturaARCA -catIVA 4 -cuit 30000000007 -FB 531.50 -iva4 200 -iva5 131.50 -iva3 200 -a -modoT

FacturaARCA -catIVA 4 -cuit 30000000007 -FB 531.50 -4 200 -5 131.50 -3 200 -a -modoT

