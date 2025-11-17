*LEER LA BASE DE DATOS DE BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

****************************************************************************************
* Programas en Instituciones de Educación Superior (IES) en TIC
****************************************************************************************


****************************************************************************************
*Calcular programas técnico en TIC de por región y año
****************************************************************************************
preserve
* Filtrar para incluir solo programas TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

****************************************************************************************
*Calcular programas PROFESIONALES en TIC por región y año
****************************************************************************************
preserve
* Filtrar para incluir solo programas TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

****************************************************************************************
*Calcular programas de PREGRADO en TIC por región y año
****************************************************************************************
preserve
keep if nivelglobal == "Pregrado"
* Filtrar para incluir solo programas TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

****************************************************************************************
*Calcular programas MAGISTER en TIC por región y año
****************************************************************************************
preserve
* Filtrar para incluir solo programas TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"
keep if carreraclasificaciónnivel2 == "Magister"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

****************************************************************************************
*Calcular programas DOCTORADO en TIC por región y año
****************************************************************************************

preserve
* Filtrar para incluir solo programas TIC
keep if cinef2013área == "Tecnología de la Información y la Comunicación (TIC)"
keep if carreraclasificaciónnivel2 == "Doctorado"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
sort añoNumero región

reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

*############################################################
* CALCULAR PROGRAMAS POR NIVEL DE FORMACION A NIVEL REGIONAL
*############################################################

****************************************************************************************
*Calcular total de programas Tecnico por región
****************************************************************************************
preserve
* Filtrar para incluir solo programas tecnicos
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

****************************************************************************************
*Calcular total de programas PROFESIONALES por región
****************************************************************************************
preserve
* Filtrar programas
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

****************************************************************************************
*Calcular total de programas MAGISTER por región
****************************************************************************************
preserve
* Filtrar programas
keep if carreraclasificaciónnivel2 == "Magister"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

****************************************************************************************
*Calcular total de programas DOCTORADO por región
****************************************************************************************
preserve
* Filtrar programas
keep if carreraclasificaciónnivel2 == "Doctorado"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore
