********************************************************************************************************************************************
* EXPORTAR LA BASE DE DATOS DE RESULTADOS SIMCE POR REGIÓN
********************************************************************************************************************************************
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD32_Resultados SIMCE\BD32-1.dta"

*###############################################################################################
* TAL-5 Resultados de las pruebas SIMCE
*###############################################################################################

**********************************************************************************
* PUNTAJE EN LECTURA EN LA PRUEBA SIMCE DE 4° BASICO DESAGREGADO POR REGIÓN
**********************************************************************************

preserve
* Filtrar por nivel
keep if grado == "4b"
* Mostrar los puntajes promedio de lectura por año desagregado por región
collapse (sum) prom_lect_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_lect_reg'
replace prom_lect_reg = 0 if missing(prom_lect_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_lect_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore


**********************************************************************************
* PUNTAJE EN MATEMATICAS EN LA PRUEBA SIMCE DE 4° BASICO DESAGREGADO POR REGIÓN
**********************************************************************************

preserve
* Filtrar por nivel
keep if grado == "4b"
* Mostrar los puntajes promedio de matematicas por año desagregado por región
collapse (sum) prom_mate_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_mate_reg'
replace prom_mate_reg = 0 if missing(prom_mate_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_mate_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore

**********************************************************************************
* PUNTAJE EN LECTURA EN LA PRUEBA SIMCE DE 6° BASICO DESAGREGADO POR REGIÓN
**********************************************************************************
preserve
* Filtrar por nivel
keep if grado == "6b"
* Mostrar los puntajes promedio de lectura por año desagregado por región
collapse (sum) prom_lect_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_lect_reg'
replace prom_lect_reg = 0 if missing(prom_lect_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_lect_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore

**********************************************************************************
* PUNTAJE EN MATEMATICAS EN LA PRUEBA SIMCE DE 6° BASICO DESAGREGADO POR REGIÓN
**********************************************************************************
preserve
* Filtrar por nivel
keep if grado == "6b"
* Mostrar los puntajes promedio de matematicas por año desagregado por región
collapse (sum) prom_mate_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_mate_reg'
replace prom_mate_reg = 0 if missing(prom_mate_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_mate_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore

**********************************************************************************
* PUNTAJE EN LECTURA EN LA PRUEBA SIMCE DE 8° BASICO DESAGREGADO POR REGIÓN
**********************************************************************************
preserve
* Filtrar por nivel
keep if grado == "8b"
* Mostrar los puntajes promedio de lectura por año desagregado por región
collapse (sum) prom_lect_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_lect_reg'
replace prom_lect_reg = 0 if missing(prom_lect_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_lect_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore

**********************************************************************************
* PUNTAJE EN MATEMATICAS EN LA PRUEBA SIMCE DE 8° BASICO DESAGREGADO POR REGIÓN
**********************************************************************************
preserve
* Filtrar por nivel
keep if grado == "8b"
* Mostrar los puntajes promedio de matematicas por año desagregado por región
collapse (sum) prom_mate_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_mate_reg'
replace prom_mate_reg = 0 if missing(prom_mate_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_mate_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore

**********************************************************************************
* PUNTAJE EN LECTURA EN LA PRUEBA SIMCE DE 2° MEDIO DESAGREGADO POR REGIÓN
**********************************************************************************
preserve
* Filtrar por nivel
keep if grado == "2m"
* Mostrar los puntajes promedio de lectura por año desagregado por región
collapse (sum) prom_lect_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_lect_reg'
replace prom_lect_reg = 0 if missing(prom_lect_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_lect_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore

**********************************************************************************
* PUNTAJE EN MATEMATICAS EN LA PRUEBA SIMCE DE 2° MEDIO DESAGREGADO POR REGIÓN
**********************************************************************************
preserve
* Filtrar por nivel
keep if grado == "2m"
* Mostrar los puntajes promedio de matematicas por año desagregado por región
collapse (sum) prom_mate_reg, by(nom_reg agno)
* Reemplazar los valores vacíos por cero en la variable 'prom_mate_reg'
replace prom_mate_reg = 0 if missing(prom_mate_reg)
* Cambiar el formato de los datos para que las regiones sean filas y los años columnas
reshape wide prom_mate_reg, i(nom_reg) j(agno)
* Navegar los datos en vista de tabla
browse
restore