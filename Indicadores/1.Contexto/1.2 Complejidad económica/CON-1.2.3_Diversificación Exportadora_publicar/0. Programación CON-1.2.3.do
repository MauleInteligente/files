*############################################################################################
* CON-8 Diversificación exportadora
*############################################################################################
*############################################################################################
* 8.1 Diversificación exportadora - producto
*############################################################################################
* Paso 1:  Llamando base de datos BD8-2
clear
set more off
set dp comma
cd "C:\Users\ECSANROD\Dropbox\Espacio familiar (1)\Maule inteligente"
*cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD8_Estadísticas COMEX\BD8-2_Dinámicas de Exportaciones\BD procesada\BD8-2_DinámicaExportaciones.dta", clear
* Paso 2: Collapsando el monto exportado FOB/US por región y año
collapse (sum) Exportaciones_FOB, by (t Region Producto)
format %20.0fc Exportaciones_FOB
**Generando varible total exportaciones_FOB
by t Region, sort: egen TotalExportaciones_FOB=total(Exportaciones_FOB)
format %20.0fc TotalExportaciones_FOB

* Paso 3: Generando valor de exportaciones FOB y total deflactadas en millones de pesos de 2023
replace Exportaciones_FOB=Exportaciones_FOB/1000000
replace TotalExportaciones_FOB=TotalExportaciones_FOB/1000000

* Paso 4: Generando el identificador de los 20 primeros productos de exportación por año, región y producto
***Generando ranking de Exportaciones_FOB
gsort t Region -Exportaciones_FOB
by t Region: gen RankPdto = _n
**Filtrar las Exportaciones_FOB con los tres valores más altos por año y región
keep if RankPdto<=20

save "4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-8 Diversificación Exportadora_publicar\1. CON-8 Diversificación Exportadora Pdto.dta", replace

* Paso 5: Exportando los resultados a formato xlsx y csv
export excel using "4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-8 Diversificación Exportadora_publicar\1. CON-8 Diversificación Exportadora Pdto.xlsx", sheet("CON-8", modify) firstrow(variables) keepcellfmt
