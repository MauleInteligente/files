*************************************************************************************
*CAP-1_Personal I+D por cada 1000 habitantes
*************************************************************************************

********************************************************************
* 0. Llamando base de datos: BD1_Gasto&PersonalI+D_2013-2022
********************************************************************
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD1_Encuesta Gasto y Personal I+D\BD procesada\BD1_Gasto&PersonalI+D_2013-2022.dta", clear

********************************************************************
* 1) Tratando datos del personal en I+D
********************************************************************
*1.1) Calculando el personal en I+D por región (% región*TOTAL PERSONAL EN I+D)
g PersonalID_Arica				= (d4700/100) * d4303
g PersonalID_Tarapaca			= (d4701/100) * d4303
g PersonalID_Antofagasta		= (d4702/100) * d4303
g PersonalID_Atacama			= (d4703/100) * d4303	
g PersonalID_Coquimbo			= (d4704/100) * d4303
g PersonalID_Valparaiso			= (d4705/100) * d4303			
g PersonalID_Ohiggins			= (d4706/100) * d4303				
g PersonalID_Maule				= (d4707/100) * d4303
g PersonalID_Nuble				= (d4717/100) * d4303
g PersonalID_Biobio				= (d4708/100) * d4303
g PersonalID_Araucania			= (d4709/100) * d4303
g PersonalID_LosRios			= (d4710/100) * d4303
g PersonalID_LosLagos			= (d4711/100) * d4303
g PersonalID_Aisen				= (d4712/100) * d4303
g PersonalID_Magallanes			= (d4713/100) * d4303		
g PersonalID_Metropolitana		= (d4714/100) * d4303	
g PersonalID_Extranjero 		= (d4716/100) * d4303	

*1.2) Calculando personal en I+D por región con factor de expansión
foreach var in Arica Tarapaca Antofagasta Atacama Coquimbo Valparaiso Ohiggins Maule Nuble Biobio Araucania LosRios LosLagos Aisen Magallanes Metropolitana Extranjero {
replace PersonalID_`var'= (PersonalID_`var'*factor_expansion) if t>=2021
format %20.0fc PersonalID_`var'
}

********************************************************************
* 2) Procesando datos del gasto en I+D intramuros y personal en I+D
********************************************************************
*2.1) Collapsando la base por región y año
collapse (sum) PersonalID_* , by(t)
//Se genera variable del personal en I+D nacional 
egen PersonalID_Nacional= rsum(PersonalID_Arica-PersonalID_Metropolitana)
format %20.0fc PersonalID_Nacional

*2.2) Renombrar las variables para reshape
**Personal en I+D
rename PersonalID_Arica 			PersonalID15	
rename PersonalID_Tarapaca 			PersonalID1
rename PersonalID_Antofagasta 		PersonalID2
rename PersonalID_Atacama 			PersonalID3
rename PersonalID_Coquimbo 			PersonalID4
rename PersonalID_Valparaiso 		PersonalID5
rename PersonalID_Ohiggins 			PersonalID6
rename PersonalID_Maule 			PersonalID7
rename PersonalID_Nuble 			PersonalID16
rename PersonalID_Biobio 			PersonalID8
rename PersonalID_Araucania 		PersonalID9
rename PersonalID_LosRios 			PersonalID14
rename PersonalID_LosLagos 			PersonalID10
rename PersonalID_Aisen 			PersonalID11
rename PersonalID_Magallanes 		PersonalID12
rename PersonalID_Metropolitana 	PersonalID13
rename PersonalID_Nacional			PersonalID17
rename PersonalID_Extranjero		PersonalID18

*2.3) Aplicar reshape de los datos de ancho (wide) a largo (long)
reshape long PersonalID, i(t) j(Region)
*Asignar labels a cada región
format %02.0f Region
label values Region Regions
label	def	Regions 01 "Tarapacá" 02 "Antofagasta" 03 "Atacama" 04 "Coquimbo" 05 "Valparaíso" 06 "O'higgins" 07 "Maule" 08 "Biobío" 09 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional" 18 "Extranjero",	modify
tab Region


********************************************************************
* 3) Calculando personal en I+D x cada mil habitantes
********************************************************************
*3.1) Cruzando personal con base de habitantes por región
merge 1:1 t Region using "4.2 Documentación de bases de datos\BD39_Proyecciones de Población base CENSO 2017\BD procesada\BD39_ProyeccionesPoblaciónRegión.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            36
        from master                        20  (_merge==1)
        from using                         16  (_merge==2)

    Matched                               160  (_merge==3)
    -----------------------------------------
*/
//Se genera población nacional como suma de poblaicón de todas las regiones
rename PoblaciónProyectada PoblacionProyectada
by t, sort: egen PoblacionNal=total(PoblacionProyectada)
format %20.0fc PoblacionProyectada PoblacionNal
//Se reemplaza PoblacionNal en PoblacionProyectada de la categoría "Nacional" de la variable Region
replace PoblacionProyectada=PoblacionNal if Region==17
drop PoblacionNal
//Se elimina la información restante con missing
drop if _merge==1 & PoblacionProyectada==.
drop if _merge==2
drop _merge

*3.2) Generando Personal en I+D por cada mil habitantes
g 		PersonalID_MilHabitantes= PersonalID/PoblacionProyectada
replace PersonalID_MilHabitantes=PersonalID_MilHabitantes*1000
format %10.5fc PersonalID_MilHabitantes

*3.3) Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\5.Capacidades en I+D+i\6.1 Intensidad en personal de I+D\CAP-1 Personal I+D x 1000 hab\1. CAP-1 Personal I+D x 1000 Habitantes_calculo.xlsx", sheet("CAP-1", modify) firstrow(variables) keepcellfmt
