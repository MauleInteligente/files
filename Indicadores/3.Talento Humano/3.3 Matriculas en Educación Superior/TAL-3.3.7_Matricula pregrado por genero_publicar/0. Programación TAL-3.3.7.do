*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*#################################################################################################
* Matrícula TECNICO en universidades según género y región
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar las matrículas por sexo y por región (Suma las matrículas de mujeres y hombres por región y año.)
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(región añoNumero)
sort año región

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)


rename matriculadosmujeresporprogram mujeres
rename matriculadoshombresporprogram hombres
* Paso 4: Mostrar los resultados en formato de tabla
reshape wide mujeres hombres , i(región) j(año)
browse
restore


*#################################################################################################
* Matrícula PROFESIONAL en universidades según género y región
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar las matrículas por sexo y por región (Suma las matrículas de mujeres y hombres por región y año.)
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(región añoNumero)
sort año región

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

rename matriculadosmujeresporprogram mujeres
rename matriculadoshombresporprogram hombres
* Paso 4: Mostrar los resultados en formato de tabla
reshape wide mujeres hombres , i(región) j(año)
browse
restore

*#################################################################################################
* Matrícula PREGRADO en universidades según género y región
*#################################################################################################

preserve
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar las matrículas por sexo y por región (Suma las matrículas de mujeres y hombres por región y año.)
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(región añoNumero)
sort año región

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

rename matriculadosmujeresporprogram mujeres
rename matriculadoshombresporprogram hombres
* Paso 4: Mostrar los resultados en formato de tabla
reshape wide mujeres hombres , i(región) j(año)
browse
restore


*#################################################################################################
* Matrícula PREGRADO en universidades
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar las matrículas por año y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula TECNICO a nivel nacional por genero
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Colapsar las matrículas por sexo
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(añoNumero)
sort año

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

browse
restore


*#################################################################################################
* Matrícula PROFESIONAL a nivel nacional por genero
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar las matrículas por sexo
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(añoNumero)
sort año

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

browse
restore
