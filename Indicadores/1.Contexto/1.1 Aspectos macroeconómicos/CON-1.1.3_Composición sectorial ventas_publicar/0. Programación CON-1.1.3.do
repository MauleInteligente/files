*############################################################################################
* CON-3 Composición sectorial de las ventas
*############################################################################################
* Paso 1: Cruzando las bases: Ventas UF Regional y UF-IVP fin de mes a precios corrientes
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos"
use "BD35_Registro de empresas del SII\BD procesada\BD35_VentasUFRegional.dta", clear
merge m:1 t using "BD41_Precios (UF-IVP)\BD procesada\BD41_UF-IVP.dta"

/*

    Result                      Number of obs
    -----------------------------------------
    Not matched                             5
        from master                         0  (_merge==1)
        from using                          5  (_merge==2)

    Matched                            32.228  (_merge==3)
    -----------------------------------------
*/
***Eliminando datos de UF-IVP que no se encuentran en las ventas UF o que no son de interés
drop if _merge==2
drop _merge IndicedevalorpromedioIVP

* Paso 2: Eliminando vacíos y ordenando de mayor a menor datos de ventas por año, región y rubro
drop if VentasUF==.
gsort t Region RubroEconomico
drop if Region==17
drop if RubroEconomico==20

* Paso 3: Generando las ventas por año y región en pesos corrientes
g double Ventas= VentasUF*UnidaddefomentoUF
format %20.2fc Ventas
drop VentasUF UnidaddefomentoUF

* Paso 4: Cruzando la base con el deflactor del PIB 2022
merge m:1 t Region using "BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-0_Deflactor PIB Regiones 2022_Long.dta"

/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            27
        from master                         0  (_merge==1)
        from using                         27  (_merge==2)

    Matched                            20.770  (_merge==3)
    -----------------------------------------
*/
***Eliminando datos de deflactor que no se encuentran en la base master
drop if _merge==2
drop _merge

*Paso 5: Generando ventas deflactadas y en millones de pesos
gsort t Region -Ventas
g double Ventas_Subrubro=Ventas*Deflactor
replace Ventas_Subrubro=Ventas_Subrubro/1000000
format %10.2fc Ventas_Subrubro

* Paso 6: Generando el identificador de los 3 primeros valores de ventas por año, región y subrubro
***Generando ranking de VentasUF_Subrubro
gsort t Region -Ventas_Subrubro
by t Region: gen RankSubrubro = _n
**Filtrar las VentasUF_Subrubro con los tres valores más altos por año y región
keep if RankSubrubro<= 10
drop Ventas Deflactor

* Paso 7: Exportando los resultados a formato xlsx
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.1 Aspectos macroeconómicos\CON-3 Composición sectorial ventas_publicar\CON-3 Composición sectorial de las ventas.xlsx", sheet("CON-3", modify) firstrow(variables) keepcellfmt




/*
***Generando ranking de VentasUF_Rubro
gsort t Region -VentasUF_Rubro -VentasUF_Subrubro
by t Region: g RankRubro = sum(VentasUF_Rubro != VentasUF_Rubro[_n-1])
**Filtrar las VentasUF_Subrubro con los tres valores más altos por año y región
keep if RankRubro <= 3
*/



