*################################################################################################
* APR-9.2.3. Personas que han participado en actividades culturales de CTI
*################################################################################################
*Fórmula: APR-2.3 = (Personas que han participado en actividades culturales de CTI x tipo de lugar de visita / total encuestados) x 100 según grupo de edad 

*#Borramos memoria, carga de resultados sin interrupciones y decimal point (,)
clear
set more off
set dp comma, permanently
* Paso 1:  Llamando base de datos BD24
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD24_Encuesta Nacional de Percepción Social de la CTCI\BD procesada\BD EPSCT 2015-2018-2022 homologada.dta", clear

* Paso 2: Generando variables a utilizar para el indicador
***
*Creando variables x tipo de visita con opción 1 "Sí"
g 		Mall_CentroComercial=(T_Q_34_1_O1==1) //Visitó un mall o centro comercial
g 		Cine=(T_Q_34_2_O1==1) //Fue al cine y/o vio cine a través de internet
g 		Arte_Teatro_Recitales=(T_Q_34_3_O1==1) //Vio o asistió a una exhibición de arte, al teatro, y/o recitales ya sea presencial o virtualmente
g 		Exhibicion_MuseoCTI=(T_Q_34_4_O1==1) //Vio o asistió a un exhibición o museo de ciencia y tecnología, ya sea presencial o virtualmente
g 		Parque_Reserva=(T_Q_34_5_O1==1) //Visitó un parque nacional, reserva ecológica o natural
g 		Libro_Biblioteca=(T_Q_34_6_O1==1) //Leyó un libro físico o digital o biblioteca pública
g 		Cultural_Total=(Mall_CentroComercial==1|Cine==1|Arte_Teatro_Recitales==1|Exhibicion_MuseoCTI==1|Parque_Reserva==1|Libro_Biblioteca==1) 

***
*Ajustando variables por tipo de visita con factor de expansión
foreach var in Mall_CentroComercial Cine Arte_Teatro_Recitales Exhibicion_MuseoCTI Parque_Reserva Libro_Biblioteca Cultural_Total {
	replace `var'=`var'* FEXPpers 
}
***
* Generando total personas encuestadas
g Encuestados=1
tab Encuestados t
*Ajustando variable Encuestados con factor de expansión
replace Encuestados = Encuestados * FEXPpers
***
* Renombrando variable Q_3 como Region
tab Q_3
rename Q_3 Region
tab Region

* Paso 3: Aplicando collapse de variables por tipo de visita por año, región y rango de edad
collapse (sum) Mall_CentroComercial Cine Arte_Teatro_Recitales Exhibicion_MuseoCTI Parque_Reserva Libro_Biblioteca Cultural_Total Encuestados, by (t Region RangoEdad)
format %10.0fc Mall_CentroComercial Cine Arte_Teatro_Recitales Exhibicion_MuseoCTI Parque_Reserva Libro_Biblioteca Cultural_Total Encuestados

* Paso 4: Generando indicador
foreach var in Mall_CentroComercial Cine Arte_Teatro_Recitales Exhibicion_MuseoCTI Parque_Reserva Libro_Biblioteca Cultural_Total {
	g Participa_`var'=`var'/Encuestados //Participación de personas x tipo de visita y rango de edad/Total personas encuestadas
	format %5.3fc Participa_`var'
} 

sort t Region

export excel using "4.3 Indicadores\9.Apropiación CTCI\9.2 Participación cultural\APR-9.2.3 Participación cultural x tipo visita\1.APR-9.2.3_calculo.xlsx", sheet("APR-2.3", modify) firstrow(variables) keepcellfmt


