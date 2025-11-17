*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*#################################################################################################
* Matrícula MAGISTER en universidades según género y región
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar las matrículas por sexo y por región (Suma las matrículas de mujeres y hombres por región y año.)
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(región añoNumero)
sort año región

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

*Se renombra las variable porque reshape no permite etiquetas de más de 32 caracteres
rename matriculadosmujeresporprogram mujeres
rename matriculadoshombresporprogram hombres
* Paso 4: Mostrar los resultados en formato de tabla
reshape wide mujeres hombres , i(región) j(año)
browse
restore


*#################################################################################################
* Matrícula DOCTORADO en universidades según género y región
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar las matrículas por sexo y por región (Suma las matrículas de mujeres y hombres por región y año.)
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(región añoNumero)
sort año región

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

*Se renombra las variable porque reshape no permite etiquetas de más de 32 caracteres
rename matriculadosmujeresporprogram mujeres
rename matriculadoshombresporprogram hombres
* Paso 4: Mostrar los resultados en formato de tabla
reshape wide mujeres hombres , i(región) j(año)
browse
restore

*#################################################################################################
* Matrícula MAGISTER a nivel nacional por genero
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Magister"

* Paso 2: Colapsar las matrículas por sexo
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(añoNumero)
sort año

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

browse
restore


*#################################################################################################
* Matrícula DOCTORADO a nivel nacional por genero
*#################################################################################################

preserve
keep if carreraclasificaciónnivel2 == "Doctorado"

* Paso 2: Colapsar las matrículas por sexo
collapse (sum) matriculadosmujeresporprogram matriculadoshombresporprogram, by(añoNumero)
sort año

* Paso 3: Reemplazar valores vacíos por cero
replace matriculadosmujeresporprogram = 0 if missing(matriculadosmujeresporprogram)
replace matriculadoshombresporprogram = 0 if missing(matriculadoshombresporprogram)

browse
restore
