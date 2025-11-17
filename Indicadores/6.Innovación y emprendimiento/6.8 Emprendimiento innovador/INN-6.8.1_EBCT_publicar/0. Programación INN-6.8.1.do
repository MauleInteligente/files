*############################################################################################
* INN-32 Empresas de Base Científico - Tecnológica
*############################################################################################
* Paso 1: Llamando la base de datos BD16_EBCTRegiones_2018-2020
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos"
use "BD16_Empresas de Base Científico-Tecnológica (EBCT)\BD procesada\BD16_EBCTRegiones_2018-2020.dta", clear

* Paso 2: Cruzando con número de empresas por región según SII (BD35_N°EmpresasRegional)
sort t Region
*Aplicando _merge
merge 1:1 t Region using "BD35_Registro de empresas del SII\BD procesada\BD35_N°EmpresasRegional"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                           293
        from master                         0  (_merge==1)
        from using                        293  (_merge==2)

    Matched                                30  (_merge==3)
    -----------------------------------------
*/
drop if _merge==2
drop _merge

* Paso 3: Calculando EBCT por cada 10 mil empresas
*Dividir EBCT/empresas SII\BD
g 		EBCT_10milempresas=Empresas_EBCT/EmpresasSII
replace EBCT_10milempresas=EBCT_10milempresas*10000
format %10.3fc EBCT_10milempresas

* Paso 3: Exportando los resultados a formato xlsx
 export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\6.Innovación y emprendimiento\6.9 Emprendimiento innovador\INN-6.9.32 EBCT\INN-32 EBCT x cada 10 mil empresas.xlsx", sheet("INN-32", modify) firstrow(variables) keepcellfmt








