*############################################################################################
*Cargar base de datos BD20_Encuesta de Trayectoria de Profesionales con Doctorado 2021
*############################################################################################

import delimited "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD20_Encuesta de Trayectoria de Profesionales con Doctorado\2021\BD original\CDH_2021_anonimizada.csv"
set more off
set dp comma

*###############################################################################################################
* Profesionales con formación doctoral según fuente de financiamiento de dichos estudios desagregado por región
*###############################################################################################################
* FOLIO : Folio único del hogar encuestado
* ID_FICTICIO : Identificador encuestado según registros de oficina de Estudios y Estadísticas de MinCiencia
* EDU_11_1 : PRINCIPAL fuente de financiamiento de sus estudios de doctorado
* EDU_1_4 : País de obtención del grado de doctor
* EDU_1_5 : Región donde se obtuvo el grado de doctor


gen fact_fw = round(fact)
tabulate edu_1_5 edu_11_1 [fw=fact_fw], matcell(freq)

*###############################################################################################################
* Profesionales con formación doctoral por tipo de beca o subsidio del estado desagregado por región
*###############################################################################################################
* FOLIO : Folio único del hogar encuestado
* ID_FICTICIO : Identificador encuestado según registros de oficina de Estudios y Estadísticas de MinCiencia
* EDU_11_3 : Tipo de Beca o subsidio del Estado de Chile u otra institución estatal nacional
* EDU_1_5 : Región donde se obtuvo el grado de doctor


gen fact_fw = round(fact)
tabulate edu_1_5 edu_11_3 [fw=fact_fw], matcell(freq)