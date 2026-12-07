REM FACTURA B A CONSUMIDOR FINAL ANONIMA
REM OPCIONES
REM -catIVA 5 CATEGORIA DE IVA (CONSUMIDOR FINAL)
REM -FB 531.5 FACTURA TIPO B TOTAL=531.50  
REM -iva4 o bien -4 total al 10.50% de IVA = 200
REM -iva5 o bien -5 total al 21% de IVA = 131.50
REM -iva3 o bien -3 total al 0% de IVA = 200 (Internamente se pasa a operaciones exentas de iva) 
REM -a VER RESPUESTA DE ARCA
REM -modoT MODO TESTING U HOMOLOGACION (SI EN "datosemisor.arca" se especifica el modo no hace falta aqui)
REM SI QUIERO PEDIR OTRO TICKET DE ACCESO (TA) AGREGO LA OPCION -fechaTA PARA QUE ACTUALICE LA FECHA (Y HORA) DEL TA 
REM FacturaARCA -fechaTA -catIVA 5 -FB 531.50 -iva4 200 -iva5 131.50 -iva3 200 -a -modoT
REM -nDoc NUMERO_DE_DOCUMENTO
REM -tDodc TIPO_DE_DOCUMENTO

FacturaARCA -FB 531.50 -nDoc 11111111 -tDoc 96  -iva4 200 -iva5 131.50 -iva3 200 -a -modoT

rem FacturaARCA -catIVA 5 -FB 531.50 -4 200 -5 131.50 -3 200 -a -modoT

REM Por defecto la categoria de iva del receptor es 5 (consumidor final)

rem FacturaARCA -FB 531.50 -4 200 -5 131.50 -3 200 -a -modoT