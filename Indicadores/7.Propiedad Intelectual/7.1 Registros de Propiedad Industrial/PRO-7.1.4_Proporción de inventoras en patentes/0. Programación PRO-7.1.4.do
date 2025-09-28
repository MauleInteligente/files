*################################################################################################################
* PRO-7.1.4 Patentes de invención solicitadas - registradas ante la oficina de INAPI con participación femenina
*################################################################################################################

**************************************
*Solicitadas: Sexo inventores
**************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: Generando cantidad de mujeres, hombres y total de inventores de pantentes
*Generando variable de cantidad de mujeres inventoras por tipo de patente de invención
g Mujeres_PatentesNal	=MujeresInvent_Total if Tipo_PI==4
g Mujeres_PatentesPCT	=MujeresInvent_Total if Tipo_PI==5
g Mujeres_PatentesTotal	=MujeresInvent_Total if Tipo_PI==4|Tipo_PI==5
*Generando variable de cantidad total hombres  por tipo de patente de invención
g Hombres_PatentesNal	=HombresInvent_Total if Tipo_PI==4
g Hombres_PatentesPCT	=HombresInvent_Total if Tipo_PI==5
g Hombres_PatentesTotal	=HombresInvent_Total if Tipo_PI==4|Tipo_PI==5
*Generando variable de cantidad total inventores  por tipo de patente de invención
g Inventores_PatentesNal	=Inventores_Total  if Tipo_PI==4
g Inventores_PatentesPCT	=Inventores_Total  if Tipo_PI==5
g Inventores_PatentesTotal	=Inventores_Total  if Tipo_PI==4|Tipo_PI==5

*Calculando estadísticas descriptivas generales de solicitudes de patentes de invención por región, año 
table (ApplicantRegion) (t_Application), stat(sum Mujeres_PatentesTotal) //número de solicitudes de patentes de invención por región, año y total Mujeres
table (ApplicantRegion) (t_Application), stat(sum Hombres_PatentesTotal) //número de solicitudes de patentes de invención por región, año y total Hombres
table (ApplicantRegion) (t_Application), stat(sum Inventores_PatentesTotal) //número de solicitudes de patentes de invención por región, año y Total de inventores

* Paso 3: Collapsando variables de interés del indicador
collapse (sum) Mujeres_PatentesTotal Hombres_PatentesTotal Inventores_PatentesTotal, by (t_Application ApplicantRegion)
*Eliminando años fuera del rango de interés
drop if t_Application<2013

* Paso 4: Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab ApplicantRegion
drop if ApplicantRegion==18

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.7_Patentes Solicitadas-Registradas_Mujer\1.PRO-7.1.7_Sol-reg_mujer_calculo.xlsx", sheet("PRO-7_Solicitadas", modify) firstrow(variables) keepcellfmt



**************************************
*Registradas: Sexo inventores
**************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Registradas_Genero_Regional.dta", clear
* Paso 2: Generando cantidad de patentes de invención y mujeres inventoras de pantentes
*Generando variable de cantidad de mujeres inventoras por tipo de patente de invención
g Mujeres_PatentesNal	=MujeresInvent_Total if Tipo_PI==4
g Mujeres_PatentesPCT	=MujeresInvent_Total if Tipo_PI==5
g Mujeres_PatentesTotal	=MujeresInvent_Total if Tipo_PI==4|Tipo_PI==5
*Generando variable de cantidad total hombres  por tipo de patente de invención
g Hombres_PatentesNal	=HombresInvent_Total if Tipo_PI==4
g Hombres_PatentesPCT	=HombresInvent_Total if Tipo_PI==5
g Hombres_PatentesTotal	=HombresInvent_Total if Tipo_PI==4|Tipo_PI==5
*Generando variable de cantidad total inventores  por tipo de patente de invención
g Inventores_PatentesNal	=Inventores_Total  if Tipo_PI==4
g Inventores_PatentesPCT	=Inventores_Total  if Tipo_PI==5
g Inventores_PatentesTotal	=Inventores_Total  if Tipo_PI==4|Tipo_PI==5

*Calculando estadísticas descriptivas generales de solicitudes de patentes de invención por región, año 
table (ApplicantRegion) (t_Grant), stat(sum Mujeres_PatentesTotal) //total mujeres inventoras que presentaron solicitudes de patentes de invención
table (ApplicantRegion) (t_Grant), stat(sum Hombres_PatentesTotal) //número de solicitudes de patentes de invención por región, año y total Hombres
table (ApplicantRegion) (t_Grant), stat(sum Inventores_PatentesTotal) //total inventores que presentaron solicitudes de patentes de invención

* Paso 2: Collapsando variables de interés del indicador
collapse (sum) Mujeres_PatentesTotal Hombres_PatentesTotal Inventores_PatentesTotal, by (t_Grant ApplicantRegion)
*Eliminando años fuera del rango de interés
drop if t_Grant<2013

* Paso 4: Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab ApplicantRegion
drop if ApplicantRegion==18

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.7_Patentes Solicitadas-Registradas_Mujer\1.PRO-7.1.7_Sol-reg_mujer_calculo.xlsx", sheet("PRO-7_Registradas", modify) firstrow(variables) keepcellfmt