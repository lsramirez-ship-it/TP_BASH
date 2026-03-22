#!/bin/bash 

export FILENAME="archivo_alumnos"

#voy a empezar con el parametro optativo, para eso me fijo si lo primero
 #que escribieron fue "-d" (solo va a servir despues de crear consolidar.sh)

if [ "$1" == "-d" ]; then 
 echo "Se eliminara el entorno EPNro1 y los procesos" 

rm -rf ~/EPNro1  
 if [ -f .id_proceso ] ; then 
  id_proceso=$(cat .id_proceso)
  kill $id_proceso 2>/dev/null 
 
 rm .id_proceso 
  echo proceso detenido
 fi 
 exit
 fi 
  
#desplego el menu de opciones al usuario y luego pido que selecione uno

while true; do 

 echo "--- MENU PRINCIPAL---" 

 echo "1) Crear entorno"
 
 echo "2) Correr proceso" 
 
 echo "3) Listar alumnos" 

 echo "4) Mostrar las 10 notas mas altas" 
 
 echo "5) Buscar usuario en padron" 
 
 echo "6) Salir" 

read -p "Selecione una de las opciones: " opcion 

case $opcion in 

 1) 
  echo "Elegiste: Crear entorno"
  mkdir -p ~/EPNro1/entrada
  mkdir -p ~/EPNro1/salida
  mkdir -p ~/EPNro1/procesado

  cp consolidar.sh ~/EPNro1/ 
  echo "El entorno ha sido creado" 
  ;; 

 2)
 echo "Elegiste: Correr proceso"
  ./consolidar.sh & 

  echo $!> .id_proceso

  echo "Los archivos se estan moviendo de 'entrada' a 'procesado'"  
    
 ;;
 3) 
 echo "Elegiste: Listar alumnos"
 if [ -f ~/EPNro1/salida/"$FILENAME".txt ] ; then 
  echo "Listado de los alumnos ordenados por padron"
  sort -un ~/EPNro1/salida/"$FILENAME".txt
 else 
 echo "ERROR, el archivo FILENAME no existe" 
 fi 
 ;;
 4) 
 echo "Elegiste: Mostrar las 10 notas mas altas"
  if [ -f ~/EPNro1/salida/"$FILENAME".txt ] ; then 
     echo "Las 10 notas mas altas: "
     sort -k5,5 -nr ~/EPNro1/salida/"$FILENAME".txt | uniq | head -n 10
  else
     echo "El archivo de salida no existe" 
  fi
   ;;
  5) 
    echo "Elegiste: Buscar usuario en el padron"
 
    if [ -f ~/EPNro1/salida/"$FILENAME".txt ] ; then 
        read -p "Ingrese el numero de padron que desea buscar: " busqueda_padron 
        
        echo "Buscando en padrón: $busqueda_padron"
        
        if grep -w "$busqueda_padron" ~/EPNro1/salida/"$FILENAME".txt ; then
             echo "Busqueda finalizada"
        else
           echo "No se encontro ningun alumno con el padron:  $busqueda_padron" 
        fi
    else 
      echo "El archivo de salida no existe" 
    fi
;;     

 6)
 echo "Elegiste: Salir"
 exit 0
;;
 *) 
 echo "Opcion invalida, seleccione una opcion dentro del menu" 

 ;; 

esac    

done
