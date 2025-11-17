*############################################################################################
* INN-6.8.5 EBCT según Intensidad del gasto en I+D
*############################################################################################
* Paso 1: Importanto hoja 7 de base de datos BD16 - archivo Tabulados EBCT2 regional - 2020
clear
set more off
set dp period
*cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD16_Empresas de Base Científico-Tecnológica (EBCT)"
cd "C:\Users\ECSANROD\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD16_Empresas de Base Científico-Tecnológica (EBCT)"
import excel "BD original\Tabulados EBCT2 regional - 2020.xlsx", sheet("7") cellrange(A26:Q46) firstrow clear

* Paso 2: renombrando, eliminando y generando variables
rename GastoenIDcomoporcentajede Region //Se renombra la variable tecnología por Region
rename B	 		Porc_0
rename hasta2	 	Porc_hasta2
rename entre2y4	 	Porc_entre2y4
rename entre5y7	 	Porc_entre5y7
rename entre8y10	Porc_entre8y10
rename a20	 		Porc_11a20
rename a30	 		Porc_21a30
rename a40	 		Porc_31a40
rename a50	 		Porc_41a50
rename a60	 		Porc_51a60
rename a70	 		Porc_61a70
rename a80	 		Porc_71a80
rename a90	 		Porc_81a90
rename a100	 		Porc_91a100
rename másde100	 	Porc_másde100
g 		t=2020 //Se genera la variable año
order t, first //Se ordena la variable año como primera variable en la base
drop Totalgeneral //Se elimina variable de la sumatoria de todos las empresas según rango de porcentajes
drop if Region=="Macrozona Centro"|Region=="Macrozona Centro Sur"|Region=="Macrozona Norte"|Region=="Macrozona Sur" //Se eliminan las macrozonas de la variable Region
drop in 15 //se elimina una de las observaciones duplicadas de la Región Metropolitana de Santiago
**
replace	Region="1"  if Region=="Región de Tarapacá"
replace Region="2"  if Region=="Región de Antofagasta"		
replace Region="3"  if Region=="Región de Atacama"		
replace Region="4"  if Region=="Región de Coquimbo"	
replace Region="5"  if Region=="Región de Valparaíso"			
replace Region="6"  in 4 // no toma Region=="VI Región del Libertador General Bernardo O'Higgins" tal vez por el apóstrofe
replace Region="7"  if Region=="Región del Maule"		
replace Region="8"  if Region=="Región del Biobío"	
replace Region="9"  if Region=="Región de La Araucanía"		
replace Region="10" if Region=="Región de Los Lagos"	
replace Region="13" if Region=="Región Metropolitana de Santiago"
replace Region="14" if Region=="Región de Los Ríos"
replace Region="15" if Region=="Región de Arica y Parinacota"		
replace Region="16" if Region=="Región del Ñuble"
replace Region="17" if Region=="Número de empresas total"
destring Region, replace

* Paso 4: Generando labels a cada cadegoría por región
label values Region Regions
label	def	Regions 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaiso" 6 "O'higgins"  7 "Maule" 8 "Biobío" 9 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional",	modify
label list `: value label Regions'

sort t Region

* Paso 5: Exportando los resultados a formato xlsx
 export excel using "C:\Users\ECSANROD\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\6.Innovación y emprendimiento\6.8 Emprendimiento innovador\INN-6.8.5_Gasto en I+D EBCT\1. INN-6.8.5_calculo.xlsx", sheet("INN-6.8.5", modify) firstrow(variables) keepcellfmt







