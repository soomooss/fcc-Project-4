PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  #Main_Menu
  echo "Please provide an element as an argument."
else
  #si es un numero entonces hacer la buscado en la columna atomic number
  if [[ $1 =~ ^[0-9]+$ ]] 
    then
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number = $1")
  #si es un caracter o 2 caracteres hacer la busqueda en la columna symbol
  elif [[ ${#1} -le 2 ]]
  then
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol ILIKE '$1'")
  #si es otra cosa buscar en la columna name
  else
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name ILIKE '$1'")
  fi
  #se encuentra el argumento
  if [[ ! -z $ATOMIC_NUMBER ]]
    then
      DATA=$($PSQL "SELECT symbol, name, type, atomic_mass, melting_point_celsius, boiling_point_celsius  FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id)  WHERE atomic_number = $ATOMIC_NUMBER")

    echo $DATA | while IFS="|" read SYMBOL NAME TYPE MASS MELTING BOILLING
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILLING celsius."
    done
  else
    echo "I could not find that element in the database."
  fi
fi

