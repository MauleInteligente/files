* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*##################################################################################################
* Titulados de MAGISTER en TIC
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"
keep if cinef_13área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 2: Colapsar las matrículas por AREA TIC y por región (Suma las matrículas)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*##################################################################################################
* Titulados de DOCTORADO en TIC
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"
keep if cinef_13área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 2: Colapsar las matrículas por AREA TIC y por región (Suma las matrículas)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
reshape wide totaltitulados, i(región) j(año_num)
browse
restore


*##################################################################################################
* Titulados de postgrado en TIC
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Postgrado"
keep if cinef_13área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 2: Colapsar las matrículas por AREA TIC y por región (Suma las matrículas)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
reshape wide totaltitulados, i(región) j(año_num)
browse
restore

*##################################################################################################
* Titulados de postgrado por region (TIC+NO TIC)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar las matrículas por AREA TIC y por región (Suma las matrículas)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
reshape wide totaltitulados, i(región) j(año_num)
browse
restore


*##################################################################################################
* Titulados de MAGISTER por region (TIC+NO TIC)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar las matrículas por AREA TIC y por región (Suma las matrículas)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
reshape wide totaltitulados, i(región) j(año_num)
browse
restore


*##################################################################################################
* Titulados de DOCTORADO por region (TIC+NO TIC)
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar las matrículas por AREA TIC y por región (Suma las matrículas)
collapse (sum) totaltitulados, by(región año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
reshape wide totaltitulados, i(región) j(año_num)
browse
restore