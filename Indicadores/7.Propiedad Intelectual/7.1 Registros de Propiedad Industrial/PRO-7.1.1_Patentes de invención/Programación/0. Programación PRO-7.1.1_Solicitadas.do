*######################################################################################################
* PRO-7.1.1 Patentes de invención solicitadas ante la oficina de INAPI
*######################################################################################################

**********************************************************************************************
*1. Calculo de Patentes Invención Solicitadas
**********************************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear
*Eliminando años fuera del rango de interés
drop if t_Application<2013
* Paso 2: calculando estadísticas descriptivas generales de solicitudes de patentes de invención por región y año
tab Tipo_PI
table (Tipo_PI) (t_Application) if ApplicantRegion==7
table (ApplicantRegion) (t_Application) if Tipo_PI==4|Tipo_PI==5 // número de solicitudes de patentes de invención por región

* Paso 3: Generando cantidad de patentes de invención y collapsando
*Generando la variable de identificación de patentes de invención vía nacional, patentes de invención vía PCT y patentes de invención total
g Patentes_Invencion_Nal=(Tipo_PI==4)
g Patentes_Invencion_PCT=(Tipo_PI==5)
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)
table (Patentes_Invencion_Total) (t_Application) if ApplicantRegion==7
*Aplicando collapse por región, año y sector tecnológico
collapse (sum) Patentes_Invencion_Nal Patentes_Invencion_PCT Patentes_Invencion_Total, by (t_Application ApplicantRegion)

* Paso 4: generando categoría 17 "Nacional" en la variable ApplicantRegion
tab ApplicantRegion
***
preserve
* Crear una nueva base con una observación por año y ApplicantRegion = 18
clear
set obs 11 // 2023 - 2013 + 1 = 11 años
g year = 2013 + _n - 1
g ApplicantRegion = 17
* Guardar la base temporal con categoría 18
tempfile newdata
save `newdata'
* Restaurar la base original y anexar las nuevas observaciones
restore
append using `newdata'
***
* Generar suma nacional de patentes de invención
replace t_Application=year if t_Application==.
drop year
sort t_Application ApplicantRegion 
foreach var in Nal PCT Total {
by t_Application: egen PI_`var'= total(Patentes_Invencion_`var') if ApplicantRegion!=18
replace Patentes_Invencion_`var'=PI_`var' if Patentes_Invencion_`var'==.
drop PI_`var'
}

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.1_Patentes de invención_publicar\PRO-7.1.1_Calculo.xlsx", sheet("PRO-7.1.1_Solicitadas", modify) firstrow(variables) keepcellfmt



**********************************************************************************************
*2. Calculo de Patentes Invención Solicitadas según Sector Tecnológico
**********************************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: calculando estadísticas descriptivas generales de solicitudes de patentes de invención por región, año y sector de ejecución
tab Tipo_PI
tab SecTec_IPC
table (SecTec_IPC) (t_Application) if ApplicantRegion==7 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención de la región del Maule según sector de ejecución
table (ApplicantRegion) (t_Application) if SecTec_IPC==1 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector A - HUMAN NECESSITIES 
table (ApplicantRegion) (t_Application) if SecTec_IPC==2 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector B - PERFORMING OPERATIONS; TRANSPORTING 
table (ApplicantRegion) (t_Application) if SecTec_IPC==3 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector C - CHEMISTRY; METALLURGY 
table (ApplicantRegion) (t_Application) if SecTec_IPC==4 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector D - TEXTILES; PAPER
table (ApplicantRegion) (t_Application) if SecTec_IPC==5 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector E - FIXED CONSTRUCTIONS
table (ApplicantRegion) (t_Application) if SecTec_IPC==6 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector F - MECHANICAL ENGINEERING; LIGHTING; HEATING; WEAPONS; BLASTING 
table (ApplicantRegion) (t_Application) if SecTec_IPC==7 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector G - PHYSICS 
table (ApplicantRegion) (t_Application) if SecTec_IPC==8 & (Tipo_PI==4|Tipo_PI==5) // número de solicitudes de patentes de invención por región y sector H - ELECTRICITY 

* Paso 3: Generando cantidad de patentes de invención y collapsando
*Generando la variable de identificación de patentes de invención vía nacional, patentes de invención vía PCT y patentes de invención total
g Patentes_Invencion_Nal=(Tipo_PI==4)
g Patentes_Invencion_PCT=(Tipo_PI==5)
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)
*Aplicando collapse por región, año y sector tecnológico
collapse (sum) Patentes_Invencion_Nal Patentes_Invencion_PCT Patentes_Invencion_Total, by (t_Application ApplicantRegion SecTec_IPC)
*Eliminando años fuera del rango de interés
drop if t_Application<2013

* Paso 4: Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab ApplicantRegion
drop if ApplicantRegion==18

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.1_Patentes de invención_publicar\PRO-7.1.1_Calculo.xlsx", sheet("PRO-7.1.1_Sol_SecTec", modify) firstrow(variables) keepcellfmt



**********************************************************************************************
*3. Calculo de Patentes de Invención solicitadas según tipo de entidad Aplicante
**********************************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: Generando tipo de solicitante de pantentes
foreach var in Empresa Universidad CentroID IPFL Gobierno Hospital PerNatural Applicants {
	g `var'_PatentesNal		=`var'_Total if Tipo_PI==4
	g `var'_PatentesPCT		=`var'_Total if Tipo_PI==5
	g `var'_PatentesTotal	=`var'_Total if Tipo_PI==4|Tipo_PI==5
}

* Paso 3: Collapsando variables de interés del indicador
collapse (sum) Empresa_PatentesTotal Universidad_PatentesTotal CentroID_PatentesTotal IPFL_PatentesTotal Gobierno_PatentesTotal Hospital_PatentesTotal PerNatural_PatentesTotal Applicants_PatentesTotal, by (t_Application ApplicantRegion)
*Eliminando años fuera del rango de interés
drop if t_Application<2013

* Paso 4: Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab ApplicantRegion
drop if ApplicantRegion==18

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.3_Patentes_Tipo de aplicante_publicar\1. PRO-7.1.3_calculo.xlsx", sheet("PRO-7.1.3_Sol Entidad", modify) firstrow(variables) keepcellfmt



**********************************************************************************************
*4. Calculo de Patentes de Invención solicitadas según principales entidades aplicantes
**********************************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
*cd "C:\Users\ECSANROD\Dropbox\Espacio familiar (1)\Maule inteligente"
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: Creando variable de los aplicantes y 
g Applicant=App1
**eliminando puntos, comas y espacios 
replace Applicant = subinstr(Applicant, ".", "", .)
replace Applicant = subinstr(Applicant, ",", "", .)
replace Applicant = subinstr(Applicant, " ", "", .)
encode Applicant, generate(EntidadAplicante)
**eliminando años fuera del rango de interés
drop if t_Application<2013
**generando la variable de patentes de invención total
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)
**reemplazando códigos que corresponden al mismo aplicante con diferente organización del nombre
replace EntidadAplicante=7862 if EntidadAplicante==7859
replace EntidadAplicante=7862 if EntidadAplicante==5419

* Paso 3: Collapsando variables de interés del indicador
collapse (sum) Patentes_Invencion_Total, by (ApplicantRegion EntidadAplicante)
**eliminando categoría de "No residentes"
drop if ApplicantRegion==18

* Paso 4: Generando el identificador de los 3 primeros aplicantes (con mayor cantidad de patentes) por año, región
***Ordenar observaciones de Patentes_Invencion_Total de manera descendente 
gsort ApplicantRegion -Patentes_Invencion_Total
*Crear variable auxiliar que detecta cambios dentro del grupo
gen RankApp = Patentes_Invencion_Total != Patentes_Invencion_Total[_n-1]
replace RankApp = 1 if _n == 1 | ApplicantRegion != ApplicantRegion[_n-1]
*Calcular ranking denso acumulado dentro del grupo, respetando el orden actual
by ApplicantRegion: replace RankApp = sum(RankApp)

*Filtrar los aplicantes con los tres principales apliciantes 
*keep if RankApp<=6

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.3_Patentes_Tipo de aplicante_publicar\1. PRO-7.1.3_calculo.xlsx", sheet("PRO-7.1.3_Sol_pples aplicantes", modify) firstrow(variables) keepcellfmt









