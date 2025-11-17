*############################################################################################
* CON-7 Composición Sectorial de las Exportaciones
*############################################################################################
*############################################################################################
* 7.1 Composición Sectorial de las Exportaciones - Grandes Sectores
*############################################################################################
* Paso 1:  Llamando base de datos BD8-2
clear
set more off
set dp comma
cd "C:\Users\user\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD8_Estadísticas COMEX\BD8-2_Dinámicas de Exportaciones\BD procesada\BD8-2_DinámicaExportaciones.dta", clear

* Paso 2: Revisando variables de interés y generando variable Gran Sector
tab Sector
tab Producto
replace ProductoGeneral=5 if ProductoGeneral==6

**Generando variable Gran Sector
g 		GranSector=1 if Sector==2
replace GranSector=2 if Producto==4
replace GranSector=2 if Producto==19
replace GranSector=2 if Producto==66
replace GranSector=2 if Producto==47
replace GranSector=2 if Producto==29
replace GranSector=2 if Producto==7
replace GranSector=2 if Producto==36
replace GranSector=2 if Producto==18
replace GranSector=2 if Producto==54
replace GranSector=2 if Producto==22
replace GranSector=2 if Producto==48
replace GranSector=2 if Producto==67
replace GranSector=2 if Producto==15
replace GranSector=2 if Producto==69
replace GranSector=2 if Producto==56
replace GranSector=2 if Producto==30
replace GranSector=2 if Producto==32
replace GranSector=2 if Producto==35
replace GranSector=2 if Producto==49
replace GranSector=2 if Producto==5
replace GranSector=2 if Producto==14
replace GranSector=2 if Producto==37
replace GranSector=2 if Producto==27
replace GranSector=2 if Producto==6
replace GranSector=2 if Producto==52
replace GranSector=2 if Producto==23
replace GranSector=2 if Producto==24
replace GranSector=2 if Producto==40
replace GranSector=2 if Producto==60
replace GranSector=3 if Producto==1
replace GranSector=3 if Producto==3
replace GranSector=3 if Producto==55
replace GranSector=3 if Producto==38
replace GranSector=3 if Producto==39
replace GranSector=3 if Producto==13
replace GranSector=3 if Producto==50
replace GranSector=3 if Producto==12
replace GranSector=3 if Producto==11
replace GranSector=3 if Producto==8
replace GranSector=3 if Producto==9
replace GranSector=3 if Producto==10
replace GranSector=3 if Producto==28
replace GranSector=3 if Producto==34
replace GranSector=3 if Producto==59
replace GranSector=3 if Producto==68
replace GranSector=3 if Producto==2
replace GranSector=3 if Producto==17
replace GranSector=3 if Producto==26
replace GranSector=3 if Producto==25
replace GranSector=3 if Producto==31
replace GranSector=3 if Producto==70
replace GranSector=3 if Producto==71
replace GranSector=3 if Producto==73
replace GranSector=3 if Producto==21
replace GranSector=3 if Producto==51
replace GranSector=3 if Producto==58
replace GranSector=4 if Producto==20
replace GranSector=5 if Producto==62
replace GranSector=5 if Producto==63
replace GranSector=5 if Producto==64
tab GranSector
**Generando labels a cada categoría por Gran Sector
label values GranSector GranSectors
label	def	GranSectors 1 "Minería" 2 "Agropecuario-silvícola y pesca" 3 "Manufactura" 4 "Exportación de servicios calificados por Aduanas" 5 "Resto No minería",	modify
tab GranSector

* Paso 2: Collapsando el monto exportado FOB/US por Gran sector, región y año
collapse (sum) Exportaciones_FOB, by (t Region GranSector)
format %20.0fc Exportaciones_FOB

* Paso 3: Generando valor de exportaciones FOB deflactadas en millones de pesos de 2023
replace Exportaciones_FOB=Exportaciones_FOB/1000000

* Paso 4: Exportando los resultados a formato xlsx y csv
export excel using "C:\Users\user\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-7 Composición Sectorial Exportaciones\1. CON-7 Composición Sectorial Exportaciones.xlsx", sheet("CON-7", modify) firstrow(variables) keepcellfmt

*############################################################################################
* 7.2 Composición Sectorial de las Exportaciones - País destino y Grandes Sectores
*############################################################################################
* Paso 1:  Llamando base de datos BD8-2
clear
set more off
set dp comma
cd "C:\Users\user\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD8_Estadísticas COMEX\BD8-2_Dinámicas de Exportaciones\BD procesada\BD8-2_DinámicaExportaciones.dta", clear

* Paso 2: Revisando variables de interés y generando variable Gran Sector
tab Sector
tab Producto
replace ProductoGeneral=5 if ProductoGeneral==6

**Generando variable Gran Sector
g 		GranSector=1 if Sector==2
replace GranSector=2 if Producto==4
replace GranSector=2 if Producto==19
replace GranSector=2 if Producto==66
replace GranSector=2 if Producto==47
replace GranSector=2 if Producto==29
replace GranSector=2 if Producto==7
replace GranSector=2 if Producto==36
replace GranSector=2 if Producto==18
replace GranSector=2 if Producto==54
replace GranSector=2 if Producto==22
replace GranSector=2 if Producto==48
replace GranSector=2 if Producto==67
replace GranSector=2 if Producto==15
replace GranSector=2 if Producto==69
replace GranSector=2 if Producto==56
replace GranSector=2 if Producto==30
replace GranSector=2 if Producto==32
replace GranSector=2 if Producto==35
replace GranSector=2 if Producto==49
replace GranSector=2 if Producto==5
replace GranSector=2 if Producto==14
replace GranSector=2 if Producto==37
replace GranSector=2 if Producto==27
replace GranSector=2 if Producto==6
replace GranSector=2 if Producto==52
replace GranSector=2 if Producto==23
replace GranSector=2 if Producto==24
replace GranSector=2 if Producto==40
replace GranSector=2 if Producto==60
replace GranSector=3 if Producto==1
replace GranSector=3 if Producto==3
replace GranSector=3 if Producto==55
replace GranSector=3 if Producto==38
replace GranSector=3 if Producto==39
replace GranSector=3 if Producto==13
replace GranSector=3 if Producto==50
replace GranSector=3 if Producto==12
replace GranSector=3 if Producto==11
replace GranSector=3 if Producto==8
replace GranSector=3 if Producto==9
replace GranSector=3 if Producto==10
replace GranSector=3 if Producto==28
replace GranSector=3 if Producto==34
replace GranSector=3 if Producto==59
replace GranSector=3 if Producto==68
replace GranSector=3 if Producto==2
replace GranSector=3 if Producto==17
replace GranSector=3 if Producto==26
replace GranSector=3 if Producto==25
replace GranSector=3 if Producto==31
replace GranSector=3 if Producto==70
replace GranSector=3 if Producto==71
replace GranSector=3 if Producto==73
replace GranSector=3 if Producto==21
replace GranSector=3 if Producto==51
replace GranSector=3 if Producto==58
replace GranSector=4 if Producto==20
replace GranSector=5 if Producto==62
replace GranSector=5 if Producto==63
replace GranSector=5 if Producto==64
tab GranSector
**Generando labels a cada categoría por Gran Sector
label values GranSector GranSectors
label	def	GranSectors 1 "Minería" 2 "Agropecuario-silvícola y pesca" 3 "Manufactura" 4 "Exportación de servicios calificados por Aduanas" 5 "Resto No minería",	modify
tab GranSector

* Paso 2: Collapsando el monto exportado FOB/US por Gran sector, región y año
collapse (sum) Exportaciones_FOB, by (t Region PaisDestino GranSector)
format %20.0fc Exportaciones_FOB

* Paso 3: Generando valor de exportaciones FOB deflactadas en millones de pesos de 2023
replace Exportaciones_FOB=Exportaciones_FOB/1000000

* Paso 4: Exportando los resultados a formato xlsx y csv
export excel using "C:\Users\user\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-7 Composición Sectorial Exportaciones\2. CON-7 Composición Sectorial Exportaciones País.xlsx", sheet("CON-7", modify) firstrow(variables) keepcellfmt



