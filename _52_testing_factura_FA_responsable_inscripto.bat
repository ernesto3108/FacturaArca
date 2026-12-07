REM catIVA =Categoria IVA receptor ID AQUI 1 => -catIVA  1 RESPONSABLE INSCRIPTO
REM -cuit 30000000007 
REM -FA 4000 Factura "A" importe total=4000
REM -3 2000 TOTAL AL 0% DE IVA
REM -4 1000 TOTAL AL 10.50% DE IVA
REM -5 1000 TOTAL AL 21% DE IVA
REM -modoT MODO TESTING (SI EN EL ARCHIVO "datosemisor.arca" se especifica, no es necesario)
REM -a MUESTRA LA RESPUESTA DE ARCA 
FacturaARCA -catIVA 1 -cuit 30000000007 -FA 4000 -3 2000 -4 1000 -5 1000 -modoT -a 

