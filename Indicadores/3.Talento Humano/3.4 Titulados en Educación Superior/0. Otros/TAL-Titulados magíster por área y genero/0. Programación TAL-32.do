* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*#################################################################################################
* Titulados de magíster en universidades según género y area del Conocimiento
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "magister"
keep if carreraclasificaciónnivel2 == "Magister"


* Paso 2: Colapsar los titulados por sexo y por región
collapse (sum) tituladosmujeresporprogram tituladoshombresporprogram, by(región año_num area_conocimiento)

* Paso 3: Reemplazar valores vacíos por cero
replace tituladosmujeresporprogram = 0 if missing(tituladosmujeresporprogram)
replace tituladoshombresporprogram = 0 if missing(tituladoshombresporprogram)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide tituladosmujeresporprogram tituladoshombresporprogram , i(región año_num) j(area_conocimiento)
browse
restore

*#################################################################################################
* Titulados de magíster en universidades según area del Conocimiento
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "magister"
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar los titulados por AREA CONOCIMIENTO y por región (Suma los titulados)
collapse (sum) totaltitulados, by(región año_num area_conocimiento)
gsort año_num región

* Paso 3: Reemplazar valores vacíos por cero
replace totaltitulados = 0 if missing(totaltitulados)
browse
restore
