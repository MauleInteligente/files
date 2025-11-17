* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*##################################################################################################
* TECNICOS Titulados en Instituciones de Educación Superior según campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num cinef_13área_num)
gsort año_num región cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(región año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* PROFESIONAL Titulados en Instituciones de Educación Superior según campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num cinef_13área_num)
gsort año_num región cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(región año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* Titulados de pregrado en Instituciones de Educación Superior según campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(región año_num cinef_13área_num)
gsort año_num región cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(región año_num) j(cinef_13área_num)
browse
restore

*##################################################################################################
* Titulados de pregrado a NIVEL NACIONAL por campos de educación
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar los titulados
collapse (sum) totaltitulados, by(año_num cinef_13área_num)
gsort año_num cinef_13área

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)

reshape wide totaltitulados, i(año_num) j(cinef_13área_num)
browse
restore
