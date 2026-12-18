#!/usr/bin/env bash

filecount() {
  ls -1 | wc -l
}

count=$(filecount)
guess=-1

echo "Combien de fichiers se trouvent dans ce répertoire ?"

while [ "$guess" -ne "$count" ]; do
  read -r -p "Votre estimation : " guess
  if [ "$guess" -lt "$count" ]; then
    echo "Trop bas."
  elif [ "$guess" -gt "$count" ]; then
    echo "Trop haut."
  fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre ($count)."
