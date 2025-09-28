*############################################################################################
* CON-4 PIB per-cápita: Con Minería y Sin Minería
*############################################################################################

*############################################################################################
* 4.1 Calculando PIB per-cápita con Minería
*############################################################################################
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

* Paso 6: Exportando los resultados a formato xlsx
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-4 PIB per cápita_publicar\1. CON-4.1 PIB per-cápita.xlsx", sheet("CON-4.1", modify) firstrow(variables) keepcellfmt




*############################################################################################
* 4.2 Calculando PIB per-cápita sin Minería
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

* Paso 3: Manteniendo variables propias del indicador
keep t Region PIBpercapitaSinMineria

* Paso 4: Dando formato a los valores
format %4.2f PIBpercapitaSinMineria
sort t Region

* Paso 5: Exportando los resultados a formato xlsx
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-4 PIB per cápita_publicar\2. CON-4.2 PIB per-cápita Sin Minería.xlsx", sheet("CON-4.2", modify) firstrow(variables) keepcellfmt



