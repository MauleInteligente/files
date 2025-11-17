*LEER LA BASE DE DATOS DE BASE DE DATOS DE MATRICULA DE EDUCACION SUPERIOR

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"
use "C:\Users\nadia.albis\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD37_Servicio de Información de Educación Superior (SIES)\BD37-1_Matriculados en Educación Superior\bd37-1.dta"

*************************************************************************************************************
* Programas TECNICOS en Instituciones de Educación Superior en áreas STEM por región de sede
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas PROFESIONALES en Instituciones de Educación Superior en áreas STEM por región (SIN DESAGREGAR AREAS)
************************************************************************************************************

preserve
* Filtrar y mantener programas PROFESIONALES
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas de PREGRADO en Instituciones de Educación Superior en áreas STEM por región de sede
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if nivelglobal == "Pregrado"

* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas de MAGISTER en Instituciones de Educación Superior en áreas STEM por región de sede
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if carreraclasificaciónnivel2 == "Magister"

* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas de DOCTORADO en Instituciones de Educación Superior en áreas STEM por región de sede
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if carreraclasificaciónnivel2 == "Doctorado"

* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore



*###########################################################
* DESAGREGAR ÁREAS DE STEM POR NIVEL DE FORMACIÓN
*###########################################################

*************************************************************************************************************
* Programas TECNICOS en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem ==  "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero area_stem)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región area_stem) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas PROFESIONALES en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem ==  "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero area_stem)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región area_stem) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas MAGISTER en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if carreraclasificaciónnivel2 == "Magister"
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem ==  "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero area_stem)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región area_stem) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas DOCTORADO en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if carreraclasificaciónnivel2 == "Doctorado"
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem ==  "No STEM"

* Colapsar para sumar el número de programas por región y año
collapse (count) nombrecarrera_num, by(región añoNumero area_stem)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región area_stem) j(añoNumero)
browse
restore

*###########################################################
* TOTAL DE PROGRAMAS POR NIVEL DE FORMACION (STEM + NO STEM)
*###########################################################


*************************************************************************************************************
* Programas TECNICOS en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programas TECNICOS
keep if carreraclasificaciónnivel2 == "Carreras Técnicas"

* Colapsar para sumar el número de programas por año
collapse (count) nombrecarrera_num, by(añoNumero región)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore


*************************************************************************************************************
* Programas profesional en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programaS
keep if carreraclasificaciónnivel2 == "Carreras Profesionales"

* Colapsar para sumar el número de programas por año
collapse (count) nombrecarrera_num, by(añoNumero región)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas MAGISTER en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programaS
keep if carreraclasificaciónnivel2 == "Magister"

* Colapsar para sumar el número de programas por año
collapse (count) nombrecarrera_num, by(añoNumero región)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore

*************************************************************************************************************
* Programas DOCTORADO en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programaS
keep if carreraclasificaciónnivel2 == "Doctorado"

* Colapsar para sumar el número de programas por año
collapse (count) nombrecarrera_num, by(añoNumero región)

*Cambiar la vista de los resultados
reshape wide nombrecarrera_num, i(región) j(añoNumero)
browse
restore
