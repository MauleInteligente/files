
* ###################################################################
* DATOS POR SOLICITUD DE TRANSPARENCIA SOBRE REGISTROS DE SOFTWARE
* ###################################################################

import excel "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-5_Registro de Software\Solicitud Jacqueline\Solicitud_Registro_software.xlsx", sheet("Pg. comp x año") firstrow

rename B anio2013
rename C anio2014
rename D anio2015
rename E anio2016
rename F anio2017
rename G anio2018
rename H anio2019
rename I anio2020
rename J anio2021
rename K anio2022
rename L anio2023

save "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-5_Registro de Software\Solicitud Jacqueline\Registro_software2.dta"
