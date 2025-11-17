*LEER LA BASE DE DATOS DE BASE DE DATOS DE PROGRAMAS DE EDUCACION SUPERIOR
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD2_Consejo Nacional de Educación\BD2-4_Indices Regional\bd2-4.dta"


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
* Programas profesional en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programas profesional
keep if es_profesional == 1

* Colapsar para sumar el número de programas por año
collapse (sum) nprogramas, by(año región)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región) j(año)
browse
restore

*************************************************************************************************************
* Programas TECNICOS en Instituciones de Educación Superior en áreas STEM por región de sede
************************************************************************************************************
preserve
* Filtrar y mantener programas TECNICOS
keep if es_tecnico == 1
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == 4

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región) j(año)
browse
restore

*************************************************************************************************************
* Programas TECNICOS en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programas TECNICOS
keep if es_tecnico == 1

* Colapsar para sumar el número de programas por año
collapse (sum) nprogramas, by(año región)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región) j(año)
browse
restore


*************************************************************************************************************
* Programas de MAGISTER en Instituciones de Educación Superior en áreas STEM por región de sede
************************************************************************************************************
preserve
* Filtrar y mantener programas de MAGISTER
keep if es_magister == 1
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == 4

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región) j(año)
browse
restore


*************************************************************************************************************
* Programas MAGISTER en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programas de MAGISTER
keep if es_magister == 1

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región) j(año)
browse
restore


*************************************************************************************************************
* Programas de DOCTORADO en Instituciones de Educación Superior en áreas STEM por región de sede
************************************************************************************************************
preserve
* Filtrar y mantener programas de DOCTORADO
keep if es_doctorado == 1
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == 4

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región) j(año)
browse
restore


*************************************************************************************************************
* Programas DOCTORADO en Instituciones de Educación Superior a nivel NACIONAL (STEM+NO STEM)
************************************************************************************************************
preserve
* Filtrar y mantener programas de MAGISTER
keep if es_doctorado == 1

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región) j(año)
browse
restore



label values area_stem area_stems
label	def	area_stems 1 "Ciencias Naturales, Matemáticas y Estadísticas" 2 "Ingeniería, Fabricación y Construcción" 3 "Tecnologías de la Información y la Comunicación (TICs)" 4 "No STEM",	modify
tab area_stem
* label list `: value label area_stem' 

*************************************************************************************************************
* Programas TECNICOS en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if es_tecnico == 1
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == 4

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año area_stem)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región area_stem) j(año)
browse
restore

*************************************************************************************************************
* Programas PROFESIONALES en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if es_profesional == 1
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == 4

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año area_stem)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región area_stem) j(año)
browse
restore

*************************************************************************************************************
* Programas MAGISTER en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if es_magister == 1
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == 4

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año area_stem)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región area_stem) j(año)
browse
restore

*************************************************************************************************************
* Programas DOCTORADO en Instituciones de Educación Superior en áreas STEM por región (DESAGREGAR AREAS)
************************************************************************************************************
preserve
* Filtrar y mantener programas
keep if es_doctorado == 1
* Filtrar para incluir solo programas STEM ( Eliminar los programas que no son STEM)
drop if area_stem == 4

* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(región año area_stem)

*Cambiar la vista de los resultados
reshape wide nprogramas, i(región area_stem) j(año)
browse
restore