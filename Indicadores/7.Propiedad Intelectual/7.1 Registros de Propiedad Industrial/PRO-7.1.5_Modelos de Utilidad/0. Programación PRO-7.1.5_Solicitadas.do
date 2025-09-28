*######################################################################################################
* PRO-7.1.5 Modelos de utilidad solicitados-registrados ante la oficina de INAPI
*######################################################################################################

**************************************
*Solicitados
**************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: calculando estadísticas descriptivas generales de solicitudes de modelos de utilidad por región y año
tab Tipo_PI
table (ApplicantRegion) (t_Application) if Tipo_PI==2|Tipo_PI==3 // número de solicitudes de modelos de utilidad total por región

* Paso 3: Generando cantidad de modelos de utilidad y collapsando
*Generando la variable de identificación de modelos de utilidad total
g Modelos_Utilidad_Total=(Tipo_PI==2|Tipo_PI==3)
*Aplicando collapse por región, año y sector tecnológico
collapse (sum) Modelos_Utilidad_Total, by (t_Application ApplicantRegion)
*Eliminando años fuera del rango de interés
drop if t_Application<2013
sort t_Application ApplicantRegion
* Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab ApplicantRegion
drop if ApplicantRegion==18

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
by t_Application: egen MU_Total= total(Modelos_Utilidad_Total) if ApplicantRegion!=18
replace Modelos_Utilidad_Total=MU_Total if Modelos_Utilidad_Total==.
drop MU_Total

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.5_Modelos de Utilidad_publicar\1.PRO-7.1.5_Sol-reg_calculo.xlsx", sheet("PRO-7.1.5_Solicitados", modify) firstrow(variables) keepcellfmt



**********************************************************************************************
*2. Calculo de modelos de utilidad solicitados según Sector Tecnológico
**********************************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: calculando estadísticas descriptivas generales de solicitudes de moddelos de utilidad por región, año y sector de ejecución
tab Tipo_PI
tab SecTec_IPC
table (SecTec_IPC)(t_Application) if ApplicantRegion==7 & (Tipo_PI==2|Tipo_PI==3) // número de solicitudes de modelos de utilidad total por región

* Paso 3: Generando cantidad de modelos de utilidad y collapsando
*Generando la variable de identificación de modelos de utilidad total
g Modelos_Utilidad_Total=(Tipo_PI==2|Tipo_PI==3)
*Aplicando collapse por región, año y sector tecnológico
collapse (sum) Modelos_Utilidad_Total, by (t_Application ApplicantRegion SecTec_IPC)
*Eliminando años fuera del rango de interés
drop if t_Application<2013

* Paso 4: Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab ApplicantRegion
drop if ApplicantRegion==18

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.5_Modelos de Utilidad_publicar\1.PRO-7.1.5_Sol-reg_calculo.xlsx", sheet("PRO-7.1.5_Sol_SecTec", modify) firstrow(variables) keepcellfmt



**********************************************************************************************
*3. Calculo de modelos de utilidad solicitados según tipo de entidad Aplicante
**********************************************************************************************
* Paso 1:  Llamando base de datos BD26-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta", clear

* Paso 2: Generando tipo de solicitante de pantentes
foreach var in Empresa Universidad CentroID IPFL Gobierno Hospital PerNatural Applicants {
	g `var'_ModelosUtilidadTotal =`var'_Total if Tipo_PI==2|Tipo_PI==3
}

* Paso 3: Collapsando variables de interés del indicador
collapse (sum) Empresa_ModelosUtilidadTotal Universidad_ModelosUtilidadTotal CentroID_ModelosUtilidadTotal IPFL_ModelosUtilidadTotal Gobierno_ModelosUtilidadTotal Hospital_ModelosUtilidadTotal PerNatural_ModelosUtilidadTotal Applicants_ModelosUtilidadTotal, by (t_Application ApplicantRegion)
*Eliminando años fuera del rango de interés
drop if t_Application<2013

* Paso 4: Eliminando categoría 18 "No Residentes" en la variable ApplicantRegion
tab ApplicantRegion
drop if ApplicantRegion==18

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.5_Modelos de Utilidad_publicar\1.PRO-7.1.5_Sol-reg_calculo.xlsx", sheet("PRO-7.1.5_Sol_Entidad", modify) firstrow(variables) keepcellfmt



**********************************************************************************************
*4. Calculo de modelos de utilidad solicitados según principales entidades aplicantes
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
**Generando la variable de identificación de modelos de utilidad total
g Modelos_Utilidad_Total=(Tipo_PI==2|Tipo_PI==3)

* Paso 3: Collapsando variables de interés del indicador
collapse (sum) Modelos_Utilidad_Total, by (ApplicantRegion EntidadAplicante)
**eliminando categoría de "No residentes"
drop if ApplicantRegion==18

* Paso 4: Generando el identificador de los 3 primeros aplicantes (con mayor cantidad de patentes) por año, región
***Ordenar observaciones de Patentes_Invencion_Total de manera descendente 
gsort ApplicantRegion -Modelos_Utilidad_Total
*Crear variable auxiliar que detecta cambios dentro del grupo
gen RankApp = Modelos_Utilidad_Total != Modelos_Utilidad_Total[_n-1]
replace RankApp = 1 if _n == 1 | ApplicantRegion != ApplicantRegion[_n-1]
*Calcular ranking denso acumulado dentro del grupo, respetando el orden actual
by ApplicantRegion: replace RankApp = sum(RankApp)
*Filtrar los aplicantes con los tres principales apliciantes 
keep if RankApp<=5

* Paso 5: Exportando los resultados a formato xlsx
export excel using "4.3 Indicadores\7.Propiedad Intelectual\7.1 Registros de Propiedad Industrial\PRO-7.1.5_Modelos de Utilidad_publicar\1.PRO-7.1.5_Sol-reg_calculo.xlsx", sheet("PRO-7.1.5_Sol_pples aplicantes", modify) firstrow(variables) keepcellfmt

