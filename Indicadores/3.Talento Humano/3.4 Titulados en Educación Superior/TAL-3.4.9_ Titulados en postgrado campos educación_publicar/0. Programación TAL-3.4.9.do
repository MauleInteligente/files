* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*##################################################################################################
* Titulados de MAGISTER en Instituciones de Educación Superior según campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num cinef_13área_num)
gsort año_num región cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(región año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* Titulados de DOCTORADO en Instituciones de Educación Superior según campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num cinef_13área_num)
gsort año_num región cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(región año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* Titulados de POSTGRADO en Instituciones de Educación Superior según campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num cinef_13área_num)
gsort año_num región cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(región año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* Titulados de postgrado a NIVEL NACIONAL por campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(año_num cinef_13área_num)
gsort año_num cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* Titulados de MAGISTER según campos de educación a NIVEL NACIONAL
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(año_num cinef_13área_num)
gsort año_num cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* Titulados de DOCTORADO según campos de educación a NIVEL NACIONAL
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(año_num cinef_13área_num)
gsort año_num cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(año_num) j(cinef_13área_num)
browse
restore