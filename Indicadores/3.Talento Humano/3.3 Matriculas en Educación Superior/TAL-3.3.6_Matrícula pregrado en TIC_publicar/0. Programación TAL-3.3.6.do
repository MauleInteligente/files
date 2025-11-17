*ABRIR LA BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*#################################################################################################
* Matrícula programas TECNICO SUPERIOR en universidades en TIC
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 3: Colapsar las matrículas por año y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 4: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 5: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula programas PROFESIONAL en universidades en TIC
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 3: Colapsar las matrículas por año y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 4: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 5: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore

*#################################################################################################
* Matrícula PREGRADO en universidades en TIC
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"

* Paso 2: Filtrar y dejar solo las carreras pertenecientes a TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Paso 3: Colapsar las matrículas por año y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 4: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 5: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore


*#################################################################################################
* Matrícula PREGRADO en universidades por región
*#################################################################################################

preserve
* Paso 1: Filtrar los datos para el nivel "Pregrado"
keep if nivelglobal == "Pregrado"

* Paso 2: Colapsar las matrículas por año y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort región añoNumero

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore


*#################################################################################################
* Matrícula TOTAL programas TECNICO 
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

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
* Matrícula TOTAL programas PROFESIONALES 
*#################################################################################################
preserve
* Paso 1: Filtrar los datos para el nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Paso 2: Colapsar las matrículas por año y por región (Suma las matrículas)
collapse (sum) totalmatriculados, by(región añoNumero)
sort añoNumero región

* Paso 3: Reemplazar valores vacíos por cero
replace totalmatriculados = 0 if missing(totalmatriculados)

* Paso 4: Mostrar los resultados en formato de tabla
reshape wide totalmatriculados, i(región) j(añoNumero)
browse
restore
