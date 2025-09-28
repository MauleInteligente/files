********************************************************************
* LEER BASE DE DATOS DEL GASTO PUBLICO EN EDUCACIÓN POR REGIÓN
********************************************************************

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD13_Presupuesto Abierto\BD13-2_Ejecución Presupuestaria por Regiones\0.gastopúblico_2016_2023.dta"

*#############################################################
* GASTO EN EDUCACION EN LAS PROVINCIAS DEL MAULE
*#############################################################

*Filtrar gastos por la región del Maule y provenientes del ministerio de educación
keep if region == 7 & nombre_partida == "MINISTERIO DE EDUCACION"

gen curico = 0
replace curico = 1 if strpos(nombre_area, "CURICO") > 0

gen talca = 0
replace talca = 1 if strpos(nombre_area, "DEPARTAMENTO PROVINCIAL DE EDUCACIÓN DE TALCA") > 0 | strpos(nombre_area, "DEPARTAMENTO PROVINCIAL DE TALCA") > 0

gen linares = 0
replace linares = 1 if strpos(nombre_area, "LINARES") > 0

gen cauquenes = 0
replace cauquenes = 1 if strpos(nombre_area, "CAUQUENES") > 0

gen regional = 0
replace regional = 1 if curico==0 & talca==0 & linares==0 & cauquenes==0

***********************************************
* Suma del gasto de la provincia de Curico
***********************************************
preserve
set more off
set dp comma
tempname tabla_curico
postfile `tabla_curico' t suma_curico using curico.dta, replace

levelsof t if curico == 1, local(years)
foreach year of local years {
    qui sum sum if curico == 1 & t == `year'
    post `tabla_curico' (`year') (r(sum))
}
postclose `tabla_curico'

use curico.dta, clear
format suma_curico %20.0fc
* list t tabla_curico, noobs separator(0)
browse
restore

***********************************************
* Suma del gasto de la provincia de Talca
***********************************************
preserve
set more off
set dp comma
tempname tabla_talca
postfile `tabla_talca' t suma_talca using talca.dta, replace

levelsof t if talca == 1, local(years)
foreach year of local years {
    qui sum sum if talca == 1 & t == `year'
    post `tabla_talca' (`year') (r(sum))
}
postclose `tabla_talca'

use talca.dta, clear
format suma_talca %20.0fc
browse
restore

***********************************************
* Suma del gasto de la provincia de Linares
***********************************************
preserve
set more off
set dp comma
tempname tabla_linares
postfile `tabla_linares' t suma_linares using linares.dta, replace

levelsof t if linares == 1, local(years)
foreach year of local years {
    qui sum sum if linares == 1 & t == `year'
    post `tabla_linares' (`year') (r(sum))
}
postclose `tabla_linares'

use linares.dta, clear
format suma_linares %20.0fc
browse
restore


***********************************************
* Suma del gasto de la provincia de Cauquenes
***********************************************
preserve
set more off
set dp comma
tempname tabla_cauquenes
postfile `tabla_cauquenes' t suma_cauquenes using cauquenes.dta, replace

levelsof t if cauquenes == 1, local(years)
foreach year of local years {
    qui sum sum if cauquenes == 1 & t == `year'
    post `tabla_cauquenes' (`year') (r(sum))
}
postclose `tabla_cauquenes'

use cauquenes.dta, clear
format suma_cauquenes %20.0fc
browse
restore


***********************************************
* Suma del gasto en educación de forma general
***********************************************

preserve
set more off
set dp comma
tempname tabla_regional
postfile `tabla_regional' t suma_regional using regional.dta, replace

levelsof t if regional == 1, local(years)
foreach year of local years {
    qui sum sum if regional == 1 & t == `year'
    post `tabla_regional' (`year') (r(sum))
}
postclose `tabla_regional'

use regional.dta, clear
format suma_regional %20.0fc
browse
restore

*##########################################################################
* población por provincia de 2016-2023 de cierta edad 4 años y 25 años
*##########################################################################

import excel "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD0 - Uso Común\01. Población por provincia & comuna.xlsx", sheet("población") firstrow

preserve
*Filtrar población por región y edad
keep if Region == 7 & Edad >3 & Edad<=25

*Calcular la poblacion por provincias del Maule desagregada por año (2002-2035)
collapse (sum) Poblacion2002-Poblacion2035, by(Region NombreRegion Provincia NombreProvincia)
browse
restore