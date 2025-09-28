*############################################################################################
* CON-1 Productividad Laboral: Con Minería y Sin Minería
*############################################################################################

*############################################################################################
* 1.1 Calculando Productividad Laboral con Minería
*############################################################################################
* Paso 1: Cruzando las bases: Pib Regional deflactado ref 2023 y Ocupados 
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos"
use "BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-1_PIBRegional_Deflactado2022_Long.dta", clear
merge 1:1 t Region using "BD5_Encuesta Casen\BD procesada\BD5 OcupadosRegion_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                           102
        from master                       102  (_merge==1)
        from using                          0  (_merge==2)

    Matched                                85  (_merge==3)
    -----------------------------------------
*/
drop if _merge==1
drop _merge

* Paso 2: Generando la variable "productividad laboral" en millones de pesos
g  		ProductividadLaboral=PIBDeflactado/Ocupados 
replace ProductividadLaboral=ProductividadLaboral/1000000
format %4.2f ProductividadLaboral
drop PIBDeflactado Ocupados
sort t Region

* Paso 6: Exportando los resultadosa formato xlsx
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-1 Productividad Laboral_publicar\1. CON-1.1 Productividad Laboral_calculo.xlsx", sheet("CON-1.1", modify) firstrow(variables) keepcellfmt




*############################################################################################
*1.2 Calculando Productividad Laboral Sin Minería
*############################################################################################
* Paso 1: Cruzando las bases: Pib Regional sin Minería deflactada ref 2022 y Ocupados 
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos"
use "BD3_Cuentas Nacionales Anuales\BD3-2_PIB Regional por Actividad\BD procesada\BD3-2_PIBRegActividad_Deflactado2022.dta", clear
merge 1:1 t Region using "BD5_Encuesta Casen\BD procesada\BD5 OcupadosRegion_Long.dta"
/*

    Result                      Number of obs
    -----------------------------------------
    Not matched                           102
        from master                       102  (_merge==1)
        from using                          0  (_merge==2)

    Matched                                85  (_merge==3)
    -----------------------------------------
*/
drop if _merge==1
drop _merge

* Paso 2: Generando productividad laboral Sin Minería en millones de pesos
g 		ProductividadLaboralSinMineria=PIBsinMineria_Def/Ocupados
replace ProductividadLaboralSinMineria=ProductividadLaboralSinMineria/1000000

* Paso 3: Manteniendo variables propias del indicador
keep t Region ProductividadLaboralSinMineria

* Paso 4: Dando formato a los valores de productividad 
format %4.2f ProductividadLaboralSinMineria
sort t Region

* Paso 5: Exportando los resultados a formato xlsx
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-1 Productividad Laboral_publicar\2. CON-1.2 Productividad Laboral Sin Minería_calculo.xlsx", sheet("CON-1.2", modify) firstrow(variables) keepcellfmt






