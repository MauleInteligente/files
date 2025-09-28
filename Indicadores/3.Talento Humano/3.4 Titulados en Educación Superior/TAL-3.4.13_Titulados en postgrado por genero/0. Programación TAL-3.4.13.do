* CARGAR BASE DE DATOS DE TITULADOS DE EDUCACION SUPERIOR
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-2_Titulados en Educación Superior\BD37-2.dta"

*##################################################################################################
* Titulados en postgrado en Instituciones de Educación Superior según género y región 
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "postgrado"
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar los titulados por sexo y por región (Suma los titulados mujeres y hombres por región y año.)
collapse (sum) tituladosmujeresporprogram tituladoshombresporprogram, by(región año_num)
gsort año_num región

* Paso 3: Reemplazar valores vacíos por cero
replace tituladosmujeresporprogram = 0 if missing(tituladosmujeresporprogram)
replace tituladoshombresporprogram = 0 if missing(tituladoshombresporprogram)

* Paso 4: Mostrar los resultados en una ventana emergente
reshape wide tituladosmujeresporprogram tituladoshombresporprogram, i(región) j(año_num)
browse
restore

*##################################################################################################
* Titulados de MAGISTER en Instituciones de Educación Superior según género
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar los titulados por sexo y por región (Suma los titulados mujeres y hombres por región y año.)
collapse (sum) tituladosmujeresporprogram tituladoshombresporprogram, by(región año_num)
gsort año_num región

* Paso 3: Reemplazar valores vacíos por cero
replace tituladosmujeresporprogram = 0 if missing(tituladosmujeresporprogram)
replace tituladoshombresporprogram = 0 if missing(tituladoshombresporprogram)

* Paso 4: Mostrar los resultados en una ventana emergente
reshape wide tituladosmujeresporprogram tituladoshombresporprogram, i(región) j(año_num)
browse
restore

*##################################################################################################
* Titulados de DOCTORADO en Instituciones de Educación Superior según género
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar los titulados por sexo y por región (Suma los titulados mujeres y hombres por región y año.)
collapse (sum) tituladosmujeresporprogram tituladoshombresporprogram, by(región año_num)
gsort año_num región

* Paso 3: Reemplazar valores vacíos por cero
replace tituladosmujeresporprogram = 0 if missing(tituladosmujeresporprogram)
replace tituladoshombresporprogram = 0 if missing(tituladoshombresporprogram)

* Paso 4: Mostrar los resultados en una ventana emergente
reshape wide tituladosmujeresporprogram tituladoshombresporprogram, i(región) j(año_num)
browse
restore

*##################################################################################################
* Titulados en postgrado en Instituciones de Educación Superior según género a NIVEL NACIONAL
*##################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Postgrado"
keep if nivelglobal == "Postgrado"

* Paso 2: Colapsar los titulados por sexo
collapse (sum) tituladosmujeresporprogram tituladoshombresporprogram, by(año_num)
gsort año_num

* Paso 3: Reemplazar valores vacíos por cero
replace tituladosmujeresporprogram = 0 if missing(tituladosmujeresporprogram)
replace tituladoshombresporprogram = 0 if missing(tituladoshombresporprogram)

* Paso 4: Mostrar los resultados en una ventana emergente
browse
restore
