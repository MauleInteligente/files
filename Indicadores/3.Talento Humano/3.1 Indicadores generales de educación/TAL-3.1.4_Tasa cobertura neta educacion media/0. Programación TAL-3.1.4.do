********************************************************************
* IMPORTANDO DATOS DE RESULTADOS DE LA ENCUESTA CASEN 2022
********************************************************************
* Importar datos de los Cuadros estadisticos Casen 2022 con población expandida

*#####################################################################
* Importar Tasa neta de asistencia a educación media según región 
*#####################################################################
clear
set more off
set dp comma
cd "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen"
import excel "Cuadros estadisticos Casen 2022\Educacion_Casen_2022.xlsx", sheet("64") cellrange(A6:I23) firstrow clear

rename Desagregación Región
rename B Año_2006
rename C Año_2009
rename D Año_2011
rename E Año_2013
rename F Año_2015
rename G Año_2017
rename H Año_2020
rename I Año_2022

save "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD procesada\Tasa_neta_educacion_media.dta", replace

*#####################################################################
* Importar Tasa bruta de asistencia a educación media según región 
*#####################################################################
clear
set more off
set dp comma
cd "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen"
import excel "Cuadros estadisticos Casen 2022\Educacion_Casen_2022.xlsx", sheet("72") cellrange(A6:I23) firstrow clear

rename Desagregación Región
rename B Año_2006
rename C Año_2009
rename D Año_2011
rename E Año_2013
rename F Año_2015
rename G Año_2017
rename H Año_2020
rename I Año_2022

save "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD5_Encuesta Casen\BD procesada\Tasa_bruta_educacion_media.dta", replace

