* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*#################################################################################################
* Titulados de Doctorado en universidades según género según áreas STEM (sin desagregarlo por área)
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel2 == "Doctorado"

*Eliminar los titulados que no pertenecen a un programa STEM
drop if area_stem == "No STEM"

* Paso 2: Colapsar los titulados por sexo y por región
collapse (sum) tituladosmujeresporprogram tituladoshombresporprogram, by(región año_num)

* Paso 3: Reemplazar valores vacíos por cero
replace tituladosmujeresporprogram = 0 if missing(tituladosmujeresporprogram)
replace tituladoshombresporprogram = 0 if missing(tituladoshombresporprogram)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide tituladosmujeresporprogram tituladoshombresporprogram , i(región) j(año_num)
browse
restore


*##################################################################################################
* Titulados en Doctorado según áreas STEM (desagregado por area)
*##################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel "Doctorado"
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar los titulados por sexo y por región
collapse (sum) tituladosmujeresporprogram tituladoshombresporprogram, by(región año_num area_stem_num)

* Paso 3: Reemplazar valores vacíos por cero
replace tituladosmujeresporprogram = 0 if missing(tituladosmujeresporprogram)
replace tituladoshombresporprogram = 0 if missing(tituladoshombresporprogram)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide tituladosmujeresporprogram tituladoshombresporprogram , i(región año_num) j(area_stem_num)
browse
restore


*label list area_stem_num
