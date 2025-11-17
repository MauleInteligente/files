
*LEER LA BASE DE DATOS DE BASE DE DATOS DE PROGRAMAS DE EDUCACION SUPERIOR
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD2_Consejo Nacional de Educación\BD2-4_Indices Regional\bd2-4.dta"

****************************************************************************************
* Programas en Instituciones de Educación Superior (IES) en TIC
****************************************************************************************


****************************************************************************************
*Calcular programas técnico en TIC de por región y año
****************************************************************************************
preserve
* Filtrar para incluir solo programas TIC
keep if es_tic==1
keep if es_tecnico == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore

****************************************************************************************
*Calcular programas PROFESIONALES en TIC por región y año
****************************************************************************************
preserve
* Filtrar para incluir solo programas TIC
keep if es_tic==1
keep if es_profesional == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore

****************************************************************************************
*Calcular programas MAGISTER en TIC por región y año
****************************************************************************************
preserve
* Filtrar para incluir solo programas TIC
keep if es_tic==1
keep if es_magister == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore

****************************************************************************************
*Calcular programas DOCTORADO en TIC por región y año
****************************************************************************************
preserve
* Filtrar para incluir solo programas TIC
keep if es_tic==1
keep if es_doctorado == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore



****************************************************************************************
*Calcular total de programas Tecnico por región
****************************************************************************************
preserve
* Filtrar para incluir solo programas tecnicos
keep if es_tecnico == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore

****************************************************************************************
*Calcular total de programas PROFESIONALES por región
****************************************************************************************
preserve
* Filtrar para incluir solo programas profesionales
keep if es_profesional == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore

****************************************************************************************
*Calcular total de programas MAGISTER por región
****************************************************************************************
preserve
* Filtrar para incluir solo programas magister
keep if es_magister == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore

****************************************************************************************
*Calcular total de programas DOCTORADO por región
****************************************************************************************
preserve
* Filtrar para incluir solo programas doctorado
keep if es_doctorado == 1
* Colapsar para sumar el número de programas por región y año
collapse (sum) nprogramas, by(region año)
reshape wide nprogramas, i(region) j(año)
browse
restore
