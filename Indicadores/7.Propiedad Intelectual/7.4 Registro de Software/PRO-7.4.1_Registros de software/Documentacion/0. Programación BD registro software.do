
* ###################################################################
* DATOS POR SOLICITUD DE TRANSPARENCIA SOBRE REGISTROS DE SOFTWARE
* ###################################################################
import excel "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bas
> es de datos\BD26_Registros Propiedad Intelectual\BD26-5_Registro de Software\Inscripciones_DDI.xlsx"
> , sheet("Hoja1") firstrow
(7 vars, 18 obs)

rename B anio2020
rename C anio2021
rename D anio2022
rename E anio2023
rename F anio2024
rename G anio2025

save "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-5_Registro de Software\BD_registro_Software.dta"
