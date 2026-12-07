******* FacturaArca "LA" SOLUCIÓN PARA QUE NO TE COMPLIQUES CON LA FACTURACIÓN ELECTRÓNICA ******
FacturaARCA permite impactar comprobantes facturas y notas de crédito en ARCA, además de otras funciones adicionales.
Se necesita un archivo de texto plano con los datos del emisor (un solo registro, datos separados por comas): 
"datosemisor.arca"
[1],[2],[3],[4],[5],[6],[7],[8]
[1]:CUIT EMISOR
[2]:PUNTO DE VENTA PARA WEB SERVICE (WS) HABILITADO ARCA
[3]:CERTIFICADO DIGITAL PRODUCCIÓN FORMATO PFX (CLAVE POR DEFECTO: PassRECE) 
[4]:RESPONSABILIDAD IVA DEL EMISOR I:RESPONSABLE INSCRIPTO M:MONOTRIBUTO
[5]:LÍMITE DE FACTURACIÓN: 0 SIN LÍMITE 
[6]:MODO DE TRABAJO: P:PRODUCCIÓN T:TESTING
[7]:PUNTO DE VENTA TESTING (CUALQUIERA) *** OPCIONAL ***
[8]:CERTIFICADO DIGITAL TESTING FORMATO PFX (CLAVE POR DEFECTO: PassRECE) *** OPCIONAL  ***
ejemplo de "datosemisor.arca": 
30000000007,00007,CertificadoProduccion.PFX,I,0,P,00001,CertificadoTesting.pfx
o bien (si no trabaja en modo testing)
30000000007,00007,CertificadoProduccion.PFX,I,0,P

Con todo esto, puede hacer facturas "B","A" así:
FacturaARCA -FB 300.15 (IVA 21% POR DEFECTO)
FacturaARCA -cuit xxxxxxxxxxx -FA 300.15 (IVA 21% Y EL RECEPTOR RESPONSABLE INSCRIPTO, AMBOS POR DEFECTO)
SI AGREGA LA OPCIÓN -a PUEDE VER LA RESPUESTA DE ARCA. 

modo de uso:
FacturaArca -opciones (CASE-SENSITIVE)
-modoP MODO_PRODUCCION (SI NO SE ESPECIFICA POR DEFECTO SE TOMA EL MODO DEL ARCHIVO "datosemisor.arca")
-modoT MODO_TESTING (SI NO SE ESPECIFICA POR DEFECTO SE TOMA EL MODO DEL ARCHIVO "datosemisor.arca")
-fechaTA SOLICITA_TICKET_ACCESO (TA) - NO SE USA SOLA ESTA OPCIÓN
-solitarTA SOLICITA_TICKET_ACCESO (TA) - NO SE USA SOLA ESTA OPCIÓN
LA SOLICITUD TA ES AUTOMÁTICA SI CAMBIA EL MODO DE TRABAJO (P=>T) (T=>P)  
LA SOLICITUD TA ES AUTOMÁTICA SI PASARON MAS DE 12 HORAS DE LA ÚLTIMA SOLICITUD
DESDE UNA APLICACIÓN ES RECOMENDABLE PEDIR UN TA EN LA PRIMER FACTURA, NOTA DE CRÉDITO O EN LA PRIMER CONSULTA 
(SON DIFERENTES AMBAS) Y DEJAR QUE FacturaArca LO MANEJE DESDE AHÍ
-sinlimite DESACTIVA PARA LA FACTURA EN CURSO EL IMPORTE MÁXIMO PERMITIDO FACTURAR.EN EL ARCHIVO "datosemisor.arca" 
SE PUEDE LIMITAR EL IMPORTE MÁXIMO A FACTURAR.SI EL LÍMITE ES 0, ENTONCES NO HAY LÍMITE.SI EL LÍMITE ES 100000 Y SE 
INTENTA PASAR ESE LÍMITE, DA AVISO Y NO DEJA FACTURAR.  
Facturas A B C según corresponda
-FA IMPORTE_TOTAL_FACTURA
-FB IMPORTE_TOTAL_FACTURA
-FC IMPORTE_TOTAL_FACTURA
-catIVA CATEGORIA_IVA_RECEPTOR -catIVA = 1 responsable inscripto, 4 exento, 5 consumidor final, 6 responsable monotributo
-cuit NUMERO_DE_CUIT
-tDoc TIPO_DE_DOCUMENTO 80 CUIT, 96 DNI, ETC
-nDoc NUMERO_CUIT_DOCUMENTO 
-concepto 1:productos 2:servicios 3:productos y servicios
-fservicio 20261212 20270131 20270212 fechas desde hasta y pago para servicios formato yyyymmdd 
IMPORTE_TOTAL_FACTURA=IMPORTE_TOTAL_A_IVA_3+IMPORTE_TOTAL_A_IVA_4+IMPORTE_TOTAL_A_IVA_5
-3 IMPORTE_TOTAL_A_IVA_3  (0%)
-4 IMPORTE_TOTAL_A_IVA_4  (10.5%)
-5 IMPORTE_TOTAL_A_IVA_5  (21%) 
o bien
-iva3 IMPORTE_TOTAL_A_IVA_3  (0%)
-iva4 IMPORTE_TOTAL_A_IVA_4  (10.5%)
-iva5 IMPORTE_TOTAL_A_IVA_5  (21%) 
o bien
-iva0    IMPORTE_TOTAL_A_IVA_3  (0%)
-iva10.5 IMPORTE_TOTAL_A_IVA_4  (10.5%)
-iva21   IMPORTE_TOTAL_A_IVA_5  (21%) 

Ejemplos (producción): [6] P -> MODO PRODUCCIÓN 
CONSULTAS DE PADRÓN ARCA (DEBE ESTAR DADO DE ALTA EN ARCA EL SERVICIO DE WS "Consultar constancia de inscripción" 
EN LA PÁGINA DEL CONTRIBUYENTE)
Solicitando Ticket Acceso (TA) 
FacturaARCA -fechaTA -a -s -f -modoP -agregarCUIT -consultarCUIT 30628540787
FacturaARCA -solicitarTA -a -s -f -modoP -agregarCUIT -consultarCUIT 30628540787
Sin Solicitar Ticket Acceso (TA) (FacturaArca TOMA EL ÚLTIMO SOLICITADO)
FacturaARCA -a -s -f -modoP -agregarCUIT -consultarCUIT 30628540787
NOTA: EL TA PARA CONSULTA DE PADRÓN ES DIFERENTE DEL TA PARA FACTURACIÓN

FACTURAS 
SIEMPRE SE PASA EL TOTAL Y EL TOTAL QUE CORRESPONDE A CADA TASA DE IVA.  
FACTURA "A" A MONOTRIBUTO CUIT=20xxxxxxxxx 
FacturaARCA -fechaTA -catIVA 6 -cuit 20xxxxxxxxx -FA 331.5 -3 100 -4 110.5 -5 121 -a -f -s -modoP 
FACTURA "A" A RESPONSABLE INSCRIPTO CUIT=20xxxxxxxxx 
FacturaARCA -catIVA 1 -cuit 20xxxxxxxxx -FA 331.5 -3 100 -4 110.5 -5 121 -a -f -s -modoP 
FACTURA "B" A EXENTO CUIT=20xxxxxxxxx 
FacturaARCA -catIVA 4 -cuit 30xxxxxxxxx -FB 331.5 -3 100 -4 110.5 -5 121 -a -f -s  
FACTURA "B" A CONSUMIDOR FINAL
FacturaARCA -FB 331.5   (POR DEFECTO -catIVA 5 TASA_IVA 21% )
FACTURA "A" A RESPONSABLE INSCRIPTO CUIT=30xxxxxxxxx 
FacturaARCA -cuit 30xxxxxxxxx -FA 331.5   (POR DEFECTO -catIVA 1 TASA_IVA 21% )  

NOTAS DE CRÉDITO (RECUPERA EL COMPROBANTE ORIGINAL Y HACE LA NOTA DE CREDITO CORRESPONDIENTE)
NOTA DE CRÉDITO DEL COMPROBANTE "B" NUMERO 00007-00001200
FacturaARCA -NC B 7 1200
NOTA DE CRÉDITO DEL COMPROBANTE "A" NUMERO 00007-00000200
FacturaARCA -NC A 7 200
NOTA DE CRÉDITO DEL COMPROBANTE "C" NUMERO 00002-00000030
FacturaARCA -NC C 2 30

FUNCIONES (RECUPERA TABLAS DE ARCA)
FacturaARCA -s -f -a -modoP -funcion 1 
FacturaARCA -s -f -a -modoP -funcion 2 
FacturaARCA -s -f -a -modoP -funcion 3 
FacturaARCA -s -f -a -modoP -funcion 4 
FacturaARCA -s -f -a -modoP -funcion 99 

sistecelectronica@gmail.com



























 

  
   









 