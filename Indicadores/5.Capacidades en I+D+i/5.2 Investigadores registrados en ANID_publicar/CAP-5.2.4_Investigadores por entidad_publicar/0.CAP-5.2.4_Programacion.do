*###########################################################################################
* BASE DE DATOS USUARIO REGISTRADOS
*###########################################################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD43_Investigadores del portal del investigador\Solicitud por transparencia\BD_INVESTIGADORES_AÑO_DISCIPLINA_SEXO.dta"
*use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD43_Investigadores del portal del investigador\Solicitud por transparencia\BD_INVESTIGADORES_AÑO_DISCIPLINA_SEXO.dta"

set more off
set dp comma

*###############################################################################################################
* Investigadores registrados
*###############################################################################################################


tabulate anio_creacio tipo_entidad if maule==1, matcell(freq)


