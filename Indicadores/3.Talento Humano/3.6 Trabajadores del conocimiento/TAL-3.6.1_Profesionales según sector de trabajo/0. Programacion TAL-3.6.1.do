*############################################################################################
*Cargar base de datos BD20_Encuesta de Trayectoria de Profesionales con Doctorado 2021
*############################################################################################

import delimited "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD20_Encuesta de Trayectoria de Profesionales con Doctorado\2021\BD original\CDH_2021_anonimizada.csv"
set more off
set dp comma

*###############################################################################################################
* Profesionales con formación doctoral según sector de trabajo
*###############################################################################################################
* FOLIO : Folio único del hogar encuestado
* EMP_3A_5 --> Región donde realiza su empleo PRINCIPAL
* EMP_3A_8 --> Sector al que corresponde su empleo PRINCIPAL

gen fact_fw = round(fact)
tabulate emp_3a_5 emp_3a_8  [fw=fact_fw], matcell(freq)
