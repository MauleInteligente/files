import excel "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD25_Encuesta de Actividades y Financiación de la Innovación en el Maule\EAFI_Maule.xlsx", sheet("BBDD_cod") firstrow clear

*T_Q_39_4	Adquisición de Tecnologías de información y las comunicaciones  (Adquisición, generación, outsourcing o arriendo de elementos de hardware, software y/o servicios para el manejo o procesamiento de la información para innovar (no incluir reposición o ampliación de capacidad instalada, es decir, aquellas dedicadas a la producción tradicional)
*Q_21	2.8 Aproximadamente ¿Cuáles fueron las ventas totales de su empresa en 2023, hechas en Chile o desde Chile?

*Pyme Q_25

*Tamaño
gen tam=1 if Q_25<50
replace tam=2 if Q_25>50 & Q_25<200 
replace tam=3 if Q_25>200

tab tam

gen ptic=(T_Q_39_4>0 & T_Q_39_4!=.) /*Dummy empresas que invierten en TIC*/
tab tam ptic

table tam, contents(sum T_Q_39_4 ) format(%15.0g) /*Gasto en TIC*/
table tam, contents(sum Q_21 ) format(%15.0g) /*Ventas*/


tab tam T_Q_42_3 /*Empresas que tienen departamento TIC*/




*Sector
