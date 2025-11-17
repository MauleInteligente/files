* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*############################################################################################################
* Titulados en MAGISTER según áreas STEM (sin desagregarlo por área)
*############################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "magister"
keep if carreraclasificaciónnivel2 == "Magister"

*Eliminar los titulados que no pertenecen a un programa STEM
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*########################################################################################################
* Titulados en Doctorado según áreas STEM (sin desagregar areas)
*########################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel2 == "Doctorado"

*Eliminar los titulados que no pertenecen a un programa STEM
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*##################################################################################################
* Titulados en magíster según áreas STEM (desagregado por area)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "magister"
keep if carreraclasificaciónnivel2 == "Magister"
*Eliminar los titulados que no pertenecen a un programa STEM
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región area_stem

reshape wide totaltitulados, i(región año_num) j(area_stem_num)
browse
restore

*##################################################################################################
* Titulados en Doctorado según áreas STEM (desagregado por area)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel2 == "Doctorado"

*Eliminar los titulados que no pertenecen a un programa STEM
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región area_stem

reshape wide totaltitulados, i(región año_num) j(area_stem_num)
browse
restore

*############################################################################################################
* Titulados en MAGISTER (STEM+NO STEM)
*############################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*############################################################################################################
* Titulados en DOCTORADO (STEM+NO STEM)
*############################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar los titulados por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región

reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*##################################################################################################
* Titulados de POSTGRADO según áreas STEM (desagregado por area)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar los titulados por AREA STEM y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
gsort año_num región area_stem

reshape wide totaltitulados, i(región año_num) j(area_stem_num)
browse
restore