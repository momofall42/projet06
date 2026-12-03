#!/bin/bash
echo "=================================="
echo "    BIENVENUE SUR PROJET-06"
echo "=================================="
echo ""
echo "Mission 1 : "
echo "details : "
echo "ls : liste le contenu d'un dossier"
echo "cd : se deplacer a travers les dossiers"
echo "pwd : affiche le chemin du dossier courant depuis la racine"
echo ""
echo "bonjour, vous etes pret a partir a l'ecole. Allez recuperer l'argent de poche chez maman"
mkdir -p chambre/couloir_rdc/etage_un/chambre_parents/maman
mkdir -p chambre/couloir_rdc/etage_un/cuisine
mkdir -p chambre/sac
rm -f chambre/sac/argent
touch chambre/couloir_rdc/etage_un/chambre_parents/maman/argent
cd chambre
depart="$PWD"
while [[ "$PWD" != */maman ]]
do
read -p "$ " cmd arg || exit  
case "$cmd" in
	"cd") cd "$arg" 2>/dev/null || echo "cette piece n'existe pas";;
	"ls") ls ${arg:+"$arg"} ;;
	"pwd") pwd ;;
	*)echo "commande pas permise";;
esac
done
echo "Maintenant aller ranger l'argent dans votre sac a dos dans la chambre"
echo "infos : pour deplacer -argent-, utiliser la commande "
echo "mv [fichier] [chemin destination]"
while [ ! -f "$depart/sac/argent" ]
do
read -p "$ " cmd arg || exit  
case "$cmd" in
        "cd") cd "$arg" 2>/dev/null || echo "cette piece n'existe pas";;
        "ls") ls ${arg:+"$arg"} ;;
        "pwd") pwd ;;
	"mv") mv -n "$arg" "$dest" 2>/dev/null || echo "déplacement impossible" ;;
        *)echo "commande pas permise";;
esac
done
echo "l'argent est dans le sac"
