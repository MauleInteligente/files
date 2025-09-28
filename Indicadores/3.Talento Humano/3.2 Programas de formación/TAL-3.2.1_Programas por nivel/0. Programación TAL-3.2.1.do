*LEER LA BASE DE DATOS DE BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*############################################################################################
* Programas en Instituciones de Educación Superior (IES)  según nivel de formación
*############################################################################################

*************************************************
* Numero de programas según nivel= TECNICOS
*************************************************
preserve
* Filtrar programas por nivel
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide nombrecarrera_num, i(región) j(añoNumero)
* Navegar los datos en vista de tabla
browse
restore

*************************************************
* Numero de programas según nivel= PROFESIONALES
*************************************************

preserve
* Filtrar programas por nivel
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide nombrecarrera_num, i(región) j(añoNumero)
* Navegar los datos en vista de tabla
browse
restore

*************************************************
* Numero de programas según nivel= MAGISTER
*************************************************

preserve
* Filtrar programas por nivel
keep if carreraclasificaciónnivel2 == "Magister"

* Sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide nombrecarrera_num, i(región) j(añoNumero)
* Navegar los datos en vista de tabla
browse
restore

*************************************************
* Numero de programas según nivel= DOCTORADOS
*************************************************

preserve
* Filtrar programas por nivel
keep if carreraclasificaciónnivel2 == "Doctorado"

* Sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide nombrecarrera_num, i(región) j(añoNumero)
* Navegar los datos en vista de tabla
browse
restore




