*################################################################################################################
* PRO-8 Coeficiente de invención: N° de solicitudes patentes de invención x cada cien mil habitantes
*################################################################################################################

* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: calculando estadísticas descriptivas generales de solicitudes de patentes de invención por región y año
tab Tipo_PI
table (ApplicantRegion) (t_Application) if Tipo_PI==4|Tipo_PI==5 // número de solicitudes de patentes de invención por región

* Paso 3: Generando cantidad de patentes de invención y collapsando
*Generando la variable de identificación de patentes de invención total
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)
*Aplicando collapse por región, año y sector tecnológico
collapse (sum) Patentes_Invencion_Total, by (t_Application ApplicantRegion)
*Eliminando años fuera del rango de interés
drop if t_Application<2013

* Paso 4: Cruzando con número de habitantes por región
*renombrando variable t_Application ApplicantRegion para cruzar con base proyección de población por región y año
rename t_Application t
rename ApplicantRegion Region
*Aplicando _merge
merge 1:1 t Region using "4.2 Documentación de bases de datos\BD39_Proyecciones de Población base CENSO 2017\BD procesada\BD39_ProyeccionesPoblaciónRegión.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            21
        from master                         0  (_merge==1)
        from using                         21  (_merge==2)

    Matched                               155  (_merge==3)
    -----------------------------------------
*/
drop _merge
replace Patentes_Invencion_Total=0 if Patentes_Invencion_Total==.
sort t Region

* Paso 5: Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab Region
drop if Region==18

* Paso 6: Generando coeficiente de invención por cada cien mil habitantes
g 		coeficiente_invencion=Patentes_Invencion_Total/PoblaciónProyectada
replace coeficiente_invencion=coeficiente_invencion*100000
format %10.2fc coeficiente_invencion


* Paso 7: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.8_Coeficiente de invención\1.PRO-7.1.8_Coeficiente invención_calculo.xlsx", sheet("PRO-8", modify) firstrow(variables) keepcellfmt



