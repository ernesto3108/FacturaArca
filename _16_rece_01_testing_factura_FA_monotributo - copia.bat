REM catIVA =Categoria IVA receptor ID AQUI 6 => -catIVA  6 MONOTRIBUTO RESPONSABLE  
REM -cuit 30000000007
REM -FA 4000 -4 4000 Factura "A" importe total=4000 IVA DEL 10.5%
REM -5 4000 TOTAL AL 21 DE IVA (POR DEFECTO)
REM -modoT MODO TESTING (EN EL ARCHIVO "datosemisor.arca" se especifica, sino no es necesario
REM -a MUESTRA LA RESPUESTA DE ARCA 
FacturaARCA -fechaTA -catIVA 6 -cuit 30000000007 -FA 4000 -4 4000 -modoT -a 

