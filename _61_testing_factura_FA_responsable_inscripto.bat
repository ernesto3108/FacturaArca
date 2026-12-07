REM catIVA =Categoria IVA receptor ID AQUI 1 => -catIVA  1 RESPONSABLE INSCRIPTO POR DEFECTO 
REM -cuit 30000000007
REM -FAI10.5 4000 Factura "A" importe total=4000 IVA DEL 10.5%
REM -5 4000 TOTAL AL 10.50% DE IVA (POR DEFECTO)
REM -modoT MODO TESTING (EN EL ARCHIVO "datosemisor.arca" se especifica, sino no es necesario
REM -a MUESTRA LA RESPUESTA DE ARCA 
FacturaARCA.exe -catIVA 1 -cuit 30000000007 -FAI10.5 4000 -modoT -a 

