*############################################################################################
* CON-9 Exportaciones según Intensidad Tecnológica
*############################################################################################
*############################################################################################
* Paso 1:  Llamando base de datos BD8-2
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD8_Estadísticas COMEX\BD8-2_Dinámicas de Exportaciones\BD procesada\BD8-2_DinámicaExportaciones.dta", clear

* Paso 2: Revisando variables de interés y generando variable Gran Sector
tab Sector
tab Producto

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


**Generando variable Grado Intensidad Tecnológica
g 		Intensidad_Tecnologica=0 
replace Intensidad_Tecnologica=1 if Producto==4
replace Intensidad_Tecnologica=1 if Producto==5
replace Intensidad_Tecnologica=1 if Producto==6
replace Intensidad_Tecnologica=1 if Producto==7
replace Intensidad_Tecnologica=1 if Producto==14
replace Intensidad_Tecnologica=1 if Producto==15
replace Intensidad_Tecnologica=1 if Producto==16
replace Intensidad_Tecnologica=1 if Producto==18
replace Intensidad_Tecnologica=1 if Producto==19
replace Intensidad_Tecnologica=1 if Producto==22
replace Intensidad_Tecnologica=1 if Producto==23
replace Intensidad_Tecnologica=1 if Producto==24
replace Intensidad_Tecnologica=1 if Producto==27
replace Intensidad_Tecnologica=1 if Producto==29
replace Intensidad_Tecnologica=1 if Producto==30
replace Intensidad_Tecnologica=1 if Producto==32
replace Intensidad_Tecnologica=1 if Producto==33
replace Intensidad_Tecnologica=1 if Producto==35
replace Intensidad_Tecnologica=1 if Producto==36
replace Intensidad_Tecnologica=1 if Producto==37
replace Intensidad_Tecnologica=1 if Producto==40
replace Intensidad_Tecnologica=1 if Producto==41
replace Intensidad_Tecnologica=1 if Producto==42
replace Intensidad_Tecnologica=1 if Producto==43
replace Intensidad_Tecnologica=1 if Producto==44
replace Intensidad_Tecnologica=1 if Producto==45
replace Intensidad_Tecnologica=1 if Producto==46
replace Intensidad_Tecnologica=1 if Producto==47
replace Intensidad_Tecnologica=1 if Producto==49
replace Intensidad_Tecnologica=1 if Producto==52
replace Intensidad_Tecnologica=1 if Producto==53
replace Intensidad_Tecnologica=1 if Producto==54
replace Intensidad_Tecnologica=1 if Producto==56
replace Intensidad_Tecnologica=1 if Producto==57
replace Intensidad_Tecnologica=1 if Producto==59
replace Intensidad_Tecnologica=1 if Producto==60
replace Intensidad_Tecnologica=1 if Producto==61
replace Intensidad_Tecnologica=1 if Producto==65
replace Intensidad_Tecnologica=1 if Producto==66
replace Intensidad_Tecnologica=1 if Producto==69
replace Intensidad_Tecnologica=1 if Producto==72
replace Intensidad_Tecnologica=2 if Producto==2
replace Intensidad_Tecnologica=2 if Producto==8
replace Intensidad_Tecnologica=2 if Producto==9
replace Intensidad_Tecnologica=2 if Producto==10
replace Intensidad_Tecnologica=2 if Producto==11
replace Intensidad_Tecnologica=2 if Producto==12
replace Intensidad_Tecnologica=2 if Producto==13
replace Intensidad_Tecnologica=2 if Producto==17
replace Intensidad_Tecnologica=2 if Producto==25
replace Intensidad_Tecnologica=2 if Producto==26
replace Intensidad_Tecnologica=2 if Producto==28
replace Intensidad_Tecnologica=2 if Producto==31
replace Intensidad_Tecnologica=2 if Producto==34
replace Intensidad_Tecnologica=2 if Producto==48
replace Intensidad_Tecnologica=2 if Producto==55
replace Intensidad_Tecnologica=2 if Producto==58
replace Intensidad_Tecnologica=2 if Producto==63
replace Intensidad_Tecnologica=2 if Producto==64
replace Intensidad_Tecnologica=2 if Producto==67
replace Intensidad_Tecnologica=2 if Producto==68
replace Intensidad_Tecnologica=2 if Producto==70
replace Intensidad_Tecnologica=2 if Producto==71
replace Intensidad_Tecnologica=3 if Producto==3
replace Intensidad_Tecnologica=3 if Producto==21
replace Intensidad_Tecnologica=3 if Producto==39
replace Intensidad_Tecnologica=3 if Producto==50
replace Intensidad_Tecnologica=4 if Producto==1
replace Intensidad_Tecnologica=4 if Producto==20
replace Intensidad_Tecnologica=4 if Producto==51
replace Intensidad_Tecnologica=4 if Producto==73
replace Intensidad_Tecnologica=5 if Producto==38
drop if Producto==62
drop if Exportaciones_FOB==.
tab Intensidad_Tecnologica
**Generando labels a cada categoría por Gran Sector
label values Intensidad_Tecnologica Intensidad_Tecnologicas
label	def	Intensidad_Tecnologicas 1 "Productos de baja intensidad tecnológica" 2 "Productos de media-baja intensidad tecnológica" 3 "Productos de media intensidad tecnológica" 4 "Productos de media-alta intensidad tecnológica" 5 "Productos de alta intensidad tecnológica",	modify
tab t Intensidad_Tecnologica
table  (Intensidad_Tecnologica) (t) if Region==7, stat(sum Exportaciones_FOB)

* Paso 2: Collapsando el monto exportado FOB/US por Gran sector, región y año
collapse (sum) Exportaciones_FOB, by (t Region Intensidad_Tecnologica)
format %20.0fc Exportaciones_FOB

* Paso 3: Generando valor de exportaciones FOB deflactadas en millones de pesos de 2023
replace Exportaciones_FOB=Exportaciones_FOB/1000000

* Paso 4: Generando total  de exportaciones por región y año
bysort t Region: egen Total_Exportaciones=total (Exportaciones_FOB)
format %20.0fc Total_Exportaciones

sort Region t Intensidad_Tecnologica 

order t Intensidad_Tecnologica Region

* Paso 5: Exportando los resultados a formato xlsx y csv
export excel using "4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-9 Exportaciones Intensidad Tecnológica_publicar\CON-9 Exportaciones Intensidad Tecnológica.xlsx", sheet("CON-7", modify) firstrow(variables) keepcellfmt



