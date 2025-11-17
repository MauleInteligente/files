*############################################################################################
* CON-5 Brecha (GAP) del PIB per cápita
*############################################################################################

*################################################################################################################
* 5.1 Brecha (GAP) del PIB per cápita Maule vs. Metropolitana y GAP del PIB per cápita Maule vs. Nal con Minería
*################################################################################################################
* Paso 1: Cruzando las bases: Pib Regional deflactado ref 2023 y número de habitantes por región
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos"
use "BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-1_PIBRegional_Deflactado2023_Long.dta", clear
merge 1:1 t Region using "BD39_Proyecciones de Población base CENSO 2017\BD procesada\BD39_ProyeccionesPoblaciónRegión.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            11
        from master                        11  (_merge==1)
        from using                          0  (_merge==2)

    Matched                               176  (_merge==3)
    -----------------------------------------
*/
drop _merge
**Creando variable con la población total de Chile por año para reemplazar en región Nacional
by t, sort: egen long PoblaciónTotal=total(PoblaciónProyectada)
replace PoblaciónProyectada=PoblaciónTotal if PoblaciónProyectada==. & Region==17

*Paso 2: Generando PIB Deflactado en millones de pesos
g long PIBDeflactadoMCLP=PIBDeflactado/1000000

* Paso 3: Generando la variable PIB percápita
g PIBpercapita=PIBDeflactadoMCLP/PoblaciónProyectada
format %4.3f PIBpercapita

drop PIBDeflactado PoblaciónProyectada PoblaciónTotal PIBDeflactadoMCLP

order t Region PIBpercapita

* Paso 4: Generando la variable PIB Maule
g 		double PIBMaule=PIBpercapita if Region==7
format %20.0fc PIBMaule PIBpercapita
sort t Region
replace PIBMaule=PIBMaule[_n+1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n+1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n+1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n+1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n+1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n+1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.
replace PIBMaule=PIBMaule[_n-1] if PIBMaule==.


* Paso 3: Generando la variable GAP_PIBMaule
g  double GAP_PIBMaule=(PIBpercapita-PIBMaule)/PIBpercapita
format %4.2f GAP_PIBMaule
sort Region t

* Paso 4: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-5 GAP del PIB_publicar\1. CON-5.1 GAP del PIB_calculo.xlsx", sheet("CON-5.1", modify) firstrow(variables) keepcellfmt




*############################################################################################
* 5.2 Brecha (GAP) del PIB Maule vs. Metropolitana y GAP del PIB Maule vs. Nal sin Minería
*############################################################################################
* Paso 1: Cruzando las bases: Pib sin minería Regional deflactado ref 2023 y número de habitantes por región
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos"
use "BD3_Cuentas Nacionales Anuales\BD3-2_PIB Regional por Actividad\BD procesada\BD3-2_PIBRegActividad_Deflactado2023.dta", clear
merge 1:1 t Region using "BD39_Proyecciones de Población base CENSO 2017\BD procesada\BD39_ProyeccionesPoblaciónRegión.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            11
        from master                        11  (_merge==1)
        from using                          0  (_merge==2)

    Matched                               176  (_merge==3)
    -----------------------------------------
*/
drop _merge

* Paso 2: Generando población total de Chile por año para reemplazar en región Nacional
foreach var in PoblaciónProyectada {
by t , sort: egen double `var'total= total(`var')
format %18.0g `var'total
replace `var' = `var'total if Region == 17
}

* Paso 3: Generando la variable PIB percápita
g PIBpercapitaSinMineria=PIBsinMineria_Def/PoblaciónProyectada
replace PIBpercapitaSinMineria=PIBpercapitaSinMineria/1000000

* Paso 4: Manteniendo variables propias del indicador
keep t Region PIBpercapitaSinMineria

* Paso 5: Dando formato a los valores
format %4.2f PIBpercapitaSinMineria
sort t Region

* Paso 6: Generando la variable PIB Maule sin minería
g 		double PIBMauleSinMineria=PIBpercapitaSinMineria if Region==7
format %20.0fc PIBMauleSinMineria PIBpercapitaSinMineria
sort t Region
replace PIBMauleSinMineria=PIBMauleSinMineria[_n+1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n+1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n+1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n+1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n+1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n+1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.
replace PIBMauleSinMineria=PIBMauleSinMineria[_n-1] if PIBMauleSinMineria==.

* Paso 7: Generando la variable GAP_PIBMaule
g  double GAP_PIBMauleSinMineria=(PIBpercapitaSinMineria-PIBMauleSinMineria)/PIBpercapitaSinMineriammformat %4.2f GAP_PIBMauleSinMineria
keep t Region PIBsinMineria_Def PIBMauleSinMineria GAP_PIBMauleSinMineria
sort Region t

* Paso 8: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-5 GAP del PIB_publicar\2. CON-5.2 GAP del PIB sin Minería_calculo.xlsx", sheet("CON-5.2", modify) firstrow(variables) keepcellfmt



