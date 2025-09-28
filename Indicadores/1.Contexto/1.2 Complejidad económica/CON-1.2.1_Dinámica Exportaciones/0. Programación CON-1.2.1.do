*############################################################################################
* CON-6 Dinámica de las exportaciones
*############################################################################################

*############################################################################################
* 6.1 Dinámica de las exportaciones - FOB regiones
*#########################################################################################
*Defininciones: 
**DUS-LEG: Declaración única de salida - Legalización
**IVV: Informe de Variación del Valor del DUS
* Paso 1:  Llamando base de datos BD8-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD8_Estadísticas COMEX\BD8-1_Operaciones de Salida_Exportaciones\BD procesada\BD8-1_OperacionesSalidaExportaciones.dta", clear

* Paso 2: Collapsando el monto exportado FOB/US por región y año
collapse (sum) FOB_US_IVV, by (t Region)
format %20.0fc FOB_US_IVV

* Paso 3: Cruzando la base con el dólar observado
merge m:1 t using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD42_Tipos de Cambio\BD procesada\BD42_DolarObservado"
/*
    -----------------------------------------
    Not matched                             0
    Matched                               171  (_merge==3)
    -----------------------------------------
*/
drop _merge

* Paso 5: Generando la variable de exportaciones en pesos chilenos según tipo de cambio anual
g Exportaciones=FOB_US_IVV*DolarObservado
format %20.0fc Exportaciones

* Paso 6: Cruzando la base con el deflactor del PIB 2023
merge 1:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-0_Deflactor PIB Regiones 2023_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            16
        from master                         0  (_merge==1)
        from using                         16  (_merge==2)

    Matched                               171  (_merge==3)
    -----------------------------------------
*/
drop _merge
sort t Region
**Creando variable con total nacional de exportaciones de Chile por año y reemplazando en Exportaciones
by t, sort: egen double TotaNacional=total(Exportaciones) 
format %20.0fc TotaNacional
replace Exportaciones=TotaNacional if Exportaciones==. & Region==17

**Generando labels a cada categoría por región
tab Region
label values Region Regions
label	def	Regions 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins"  7 "Maule" 8 "Biobío" 9 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos" 15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional",	modify

* Paso 7: Generando valor de exportaciones FOB deflactadas en millones de pesos de 2023
g Exportaciones_FOB_IVV=Exportaciones/Deflactor
format %20.0fc Exportaciones_FOB_IVV
replace Exportaciones_FOB_IVV=Exportaciones_FOB_IVV/1000000

drop FOB_US_IVV DolarObservado Exportaciones Deflactor TotaNacional

order t Region Exportaciones_FOB_IVV


* Paso 8: Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-6 Dinámica Exportaciones_publicar\1. CON-6 Dinámica Exportaciones_FOB_IVV.xlsx", sheet("CON-6", modify) firstrow(variables) keepcellfmt


*############################################################################################
* 6.2 Dinámica de las exportaciones - % PIB Regional
*#########################################################################################
* Paso 9: Cruzando con base del PIB 2023
merge 1:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-1_PIBRegional_Deflactado2023_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                             0
    Matched                               187  (_merge==3)
    -----------------------------------------
*/
drop _merge

*Paso 10: Generando PIB Deflactado en millones de pesos
replace PIBDeflactado=PIBDeflactado/1000000
format %20.0fc PIBDeflactado

* Paso 11: Generando Exportaciones como % del PIB Regional
g 		Exportaciones_PIB=Exportaciones_FOB_IVV/PIBDeflactado
format %20.3fc Exportaciones_PIB 

* Paso 12: Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-6 Dinámica Exportaciones_publicar\2. CON-6 Dinámica Exportaciones_PIB.xlsx", sheet("CON-6", modify) firstrow(variables) keepcellfmt