*###########################################################################################
* BASE DE DATOS Encuesta de Trayectoria de Profesionales con Doctorado 2021
*###########################################################################################

import delimited "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD20_Encuesta de Trayectoria de Profesionales con Doctorado\2021\BD original\CDH_2021_anonimizada.csv"

*import delimited "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD20_Encuesta de Trayectoria de Profesionales con Doctorado\2021\BD original\CDH_2021_anonimizada.csv", delimiter(";")

set more off
set dp comma

*###############################################################################################################
* Profesionales con formación doctoral según sector de trabajo
*###############################################################################################################
* FOLIO : Folio único del hogar encuestado
* EMP_3A_5 --> Región donde realiza su empleo PRINCIPAL
* emp_3a_47_1 = porcentaje que le dedican a Investigación o desarrollo experimental (I+D), rango NuméricoRangos de 10 entre 10 y 100
* fact --> factor de expansión
gen fact_fw = round(fact)

gen region=1 if emp_3a_5=="999"
replace region=2 if emp_3a_5=="Antofagasta"
replace region=3 if emp_3a_5=="Arica y Parinacota"
replace region=4 if emp_3a_5=="Atacama"
replace region=5 if emp_3a_5=="AysÃ©n"
replace region=6 if emp_3a_5=="Biobio"
replace region=7 if emp_3a_5=="Coquimbo"
replace region=8 if emp_3a_5=="La AraucanÃ­a"
replace region=9 if emp_3a_5=="Los Lagos"
replace region=10 if emp_3a_5=="Los Rios"
replace region=11 if emp_3a_5=="Magallanes"
replace region=12 if emp_3a_5=="Maule"
replace region=13 if emp_3a_5=="Metropolitana"
replace region=14 if emp_3a_5=="Ohiggins"
replace region=15 if emp_3a_5=="TarapacÃ¡"
replace region=16 if emp_3a_5=="ValparaÃ­so"
replace region=17 if emp_3a_5=="Ãuble"
tab region


label values region regions
label	def	regions 1 "999" 2 "Antofagasta" 3 "AricayParinacota" 4 "Atacama" 5 "Aysen" 6 "Biobio" 7 "Coquimbo" 8 "LaAraucania" 9 "LosLagos" 10 "LosRios" 11 "Magallanes" 12 "Maule" 13 "Metropolitana" 14 "Ohiggins" 15 "Tarapaca" 16 "Valparaiso" 17 "Nuble",	modify
tabulate region  [fw=fact_fw], matcell(freq)

*CAP-5.3.1_Gráfico 1_Doctores según ocupación

tabulate region emp_3a_8 [fw=fact_fw], matcell(freq)

*CAP-5.3.1_Gráfico 2_Doctores en investigacion
*Empleo primario emp_3a_47_1
*Empleo secundario emp_3b_47_1
tabulate emp_3a_47_1 
tabulate emp_3b_47_1

gen investiga=1 if emp_3a_47_1> 0  & emp_3a_47_1!=.
replace investiga=1 if emp_3b_47_1> 0  & emp_3b_47_1!=. 
replace investiga=0 if investiga==.
tab investiga
tabulate region investiga [fw=fact_fw], matcell(freq)






