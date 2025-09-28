*#Borramos memoria, carga de resultados sin interrupciones y decimal point (,)
clear
set more off
set dp comma, permanently

*# Llamada de bbdd
use "Z:\Desktop\Proyecto UTAL\BD24_Encuesta Nacional de Percepción Social de la CTCI\BD procesada\BD EPSCT 2015-2018-2022 homologada.dta", clear

**********************************

*# Check de total de datos registrados
di "Total de encuestados: " _N

**********************************

*# Creación APR-1 en base a "4 = Mucho interés"     ||  Ciencias: Naturales, Ing y Tec., Ciencias Médicas, Agrícolas, Sociales y Humanidades
// Año 2022

gen APR1 = 0
replace APR1 = 1 if T_Q_45_1_O1 == 4 | T_Q_45_2_O1 == 4 | T_Q_45_3_O1 == 4 | T_Q_45_4_O1 == 4 | T_Q_45_5_O1 == 4 | T_Q_45_6_O1 == 4

*# Mostramos el total de datos de APR1
tab APR1


**********************************

*# Creación APR-2 en base a "3= Bastantes beneficios, 4= Muchos beneficios". Fusion de ambas respuestas. 
// Año 2015 1 o 2
// Año 2018 1 o 2
// Año 2022 3 o 4
//
gen APR2 = 0
replace APR2 = 1 if Q_47 == 3 | Q_47 == 4

*# Mostramos el total de datos de APR2
tab APR2

**********************************

*# Creación APR-3 en base a "3= Bastantes riesgos, 4= Mucho riesgo". Fusion de ambas respuestas. 
// Año 2015 1 o 2
// Año 2018 1 o 2
// Año 2022 3 o 4

gen APR3 = 0
replace APR3 = 1 if Q_46 == 3 | Q_46 == 4

*# Mostramos el total de datos de APR3
tab APR3


**********************************

*# Creación APR-4 en base a "3= Bastantes riesgos, 4= Mucho riesgo". Fusion de ambas respuestas para cada pregunta.  
//Lo mismo que el APR3 pero voy a consultar si es necesario este indicador
gen APR4 = 0
replace APR4 = 1 if Q_46 == 3 | Q_46 == 4 | Q_47 == 3 | Q_47 == 4

*# Mostramos el total de datos de APR4
tab APR4

**********************************

*# Creación APR-7 en base a "1=Sí, 2=No". Participación cultural por tipo de visita (Mall, cine, recital, museo, parque nacional, lectura)
// Año 2022
//Mostrar porcentaje por cada tipo 
gen APR7 = 0
replace APR7 = 1 if T_Q_34_1_O1 == 1 | T_Q_34_2_O1 == 1 | T_Q_34_3_O1 == 1 |  T_Q_34_4_O1 == 1 | T_Q_34_5_O1 == 1 | T_Q_34_6_O1 == 1

*# Mostramos el total de datos de APR4
tab APR7

**********************************

*# Creación APR-11 en base a "3= Muchas veces, 4= Siempre". Fusion de ambas respuestas, para sus 5 variantes.
gen APR11 = 0
replace APR11 = 1 if Q_41_O1 == 3 | Q_41_O1 == 4 | Q_41_O2 == 3 | Q_41_O2 == 4 | Q_41_O3 == 3 | Q_41_O3 == 4 | Q_41_O4 == 3 | Q_41_O4 == 4 | Q_41_O5 == 4 | Q_41_O5 == 4 

*# Mostramos el total de datos de APR11
tab APR11

*# Creación APR-12 en base a "1= Sí, 2= No". Fusion de ambas respuestas, para sus 3 variables (Ministerio Ciencia, programa explora, ciencia pública)
gen APR12 = 0
replace APR12 = 1 if T_Q_54_1 == 1 | T_Q_54_2 == 1 | T_Q_54_3 == 1 

**********************************

*# Renombramos para que el Excel cree la nueva columna 'Region'
rename Q_3 Region


*# Creamos una nueva variable que se pueda agrupar por region

preserve
collapse (mean) APR1 APR2 APR3 APR4 APR7 APR11 APR12, by(Region)

*# Usamos un ciclo para transformar previa exportacion (asi no lo hacemos en el excel)

foreach var in APR1 APR2 APR3 APR4 APR7 APR11 APR12 {
    replace `var' = `var' * 100
}
*# Exportamos a Excel

export excel using "Z:\Desktop\Resumen_APR_por_region.xlsx", firstrow(variables) sheet("Resumen") replace





    replace `var' = `var' * 100
 }
