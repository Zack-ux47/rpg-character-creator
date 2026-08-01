#!/bin/bash

# Game information
GAME="RPG_Character_Creator"
VERSION="1.0"

# Create game folder
mkdir -p RPG_Character_Creator
cd RPG_Character_Creator || exit

# Create log files
mkdir -p logs
touch logs/character.txt

# Welcome screen
echo "================================="
echo "      $GAME"
echo "        Version $VERSION"
echo "================================="
echo
echo "Every legend begins somewhere..."
echo "Create your character."
echo

# Color selection
choose_color() {
    
    echo "================================="
    echo "       Color Selection"
    echo "================================="

    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "red" && "$answer" != "blue" && "$answer" != "black" && "$answer" != "white" && "$answer" != "green" && "$answer" != "yellow" && "$answer" != "purple" && "$answer" != "orange" && "$answer" != "pink" && "$answer" != "brown" && "$answer" != "gray" && "$answer" != "cyan" && "$answer" != "magenta" && "$answer" != "lime" && "$answer" != "teal" && "$answer" != "indigo" && "$answer" != "violet" && "$answer" != "goldenrod" && "$answer" != "salmon" && "$answer" != "turquoise" && "$answer" != "lavender" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "red" ]]
    then  
        echo "===="
        echo "Red"
        echo "===="

    elif [[ "$answer" == "blue" ]] 
    then
        echo "====="
        echo "Blue"
        echo "====="

    elif [[ "$answer" == "black" ]]
    then
        echo "======"
        echo "Black"
        echo "======"
       
    elif [[ "$answer" == "white" ]]
    then
        echo "======"
        echo "White"
        echo "======"

    elif [[ "$answer" == "green" ]]
    then
        echo "======"
        echo "Green"
        echo "======"

    elif [[ "$answer" == "yellow" ]]
    then
        echo "======="
        echo "Yellow"
        echo "======="

    elif [[ "$answer" == "purple" ]]
    then
        echo "======="
        echo "Purple"
        echo "======="

    elif [[ "$answer" == "orange" ]]
    then
        echo "======="
        echo "Orange"
        echo "======="

    elif [[ "$answer" == "pink" ]]
    then
        echo "====="
        echo "Pink"
        echo "====="

    elif [[ "$answer" == "brown" ]]
    then
        echo "======"
        echo "Brown"
        echo "======"

    elif [[ "$answer" == "gray" ]]
    then
        echo "====="
        echo "Gray"
        echo "====="

    elif [[ "$answer" == "cyan" ]]
    then
        echo "====="
        echo "Cyan"
        echo "====="

    elif [[ "$answer" == "magenta" ]]
    then
        echo "========"
        echo "Magenta"
        echo "========"

    elif [[ "$answer" == "lime" ]]
    then
        echo "====="
        echo "Lime"
        echo "====="

    elif [[ "$answer" == "teal" ]]
    then
        echo "====="
        echo "Teal"
        echo "====="

    elif [[ "$answer" == "indigo" ]]
    then
        echo "======="
        echo "Indigo"
        echo "======="

    elif [[ "$answer" == "violet" ]]
    then
        echo "====="
        echo "Violet"
        echo "====="

    elif [[ "$answer" == "goldenrod" ]]
    then
        echo "=========="
        echo "Goldenrod"
        echo "=========="

    elif [[ "$answer" == "salmon" ]]
    then
        echo "======="
        echo "Salmon"
        echo "======="
    
    elif [[ "$answer" == "turquoise" ]]
    then
        echo "=========="
        echo "Turquoise"
        echo "=========="

    elif [[ "$answer" == "lavender" ]]
    then
        echo "========="
        echo "Lavender"
        echo "========="

    fi  
    printf -v "$save_variable" "%s" "$answer"
}


# Set class stats using passed arguments
set_class_stats() {
    Health="$1"
    Stamina="$2"
    Mana="$3"
    Strength="$4"
    Agility="$5"
    ClassSpecial="$6"
}

# Display class statistics
show_class_stats() {
    echo "Health: $Health"
    echo "Stamina: $Stamina"
    echo "Mana: $Mana"
    echo "Strength: $Strength"
    echo "Agility: $Agility"
    echo "Class Special: $ClassSpecial"
}

# Class selection
choose_class() { 
    
    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "knight" && "$answer" != "mage" && "$answer" != "archer" && "$answer" != "thief" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "knight" ]]
    then  
        echo "========================="
        echo "Knight the Dragon Slayer"
        echo "========================="
        
        set_class_stats 150 100 0 150 80 "Authority"

        show_class_stats
        
    elif [[ "$answer" == "mage" ]] 
    then
        echo "====================="
        echo "The Mage of Calamity"
        echo "====================="
        
        set_class_stats 100 80 300 25 60 "Teleportation"

        show_class_stats
    
    elif [[ "$answer" == "archer" ]]
    then
        echo "====================="
        echo "The Three Arrow Archer"
        echo "====================="
        
        set_class_stats 100 140 20 80 200 "Stealth"

        show_class_stats

    elif [[ "$answer" == "thief" ]] 
    then
        echo "===================="
        echo "The Thief of Regret"
        echo "===================="
        
        set_class_stats 100 200 0 1 200 "Steal"

        show_class_stats

    fi
        
    printf -v "$save_variable" "%s" "$answer"
}

choose_class \
"Choose your class (Knight/Mage/Archer/Thief):" \
PlayerClass


# Set weapon stats using passed arguments
set_weapon_stats() {
    Damage="$1"
    WeaponSpeed="$2"
    Range="$3"
    WeaponDurability="$4"
    Cooldown="$5"
    WeaponAbility="$6"
}

# Show weapon stats for the function
show_weapon_stats() {
    echo "Damage: $Damage"
    echo "Weapon Speed: $WeaponSpeed"
    echo "Range: $Range"
    echo "Weapon Durability: $WeaponDurability"
    echo "Cooldown: $Cooldown"
    echo "Ability: $WeaponAbility"
}

# Weapon selection
choose_weapon() { 
    
    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "dagger" && "$answer" != "stick" && "$answer" != "bow" && "$answer" != "ring" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "dagger" ]]
    then  
        echo "==========="
        echo "Old Dagger"
        echo "==========="
        
        set_weapon_stats 25 100 10 100 "1s" "Poison"

        show_weapon_stats

    elif [[ "$answer" == "stick" ]] 
    then
        echo "============="
        echo "Wooden stick"
        echo "============="
        
        set_weapon_stats 50 10 150 "Infinite" "5s" "Unbreakable"

        show_weapon_stats

    elif [[ "$answer" == "bow" ]]
    then
        echo "========"
        echo "Old bow"
        echo "========"
        
        set_weapon_stats 80 5 150 100 "10s" "Arrow Barrage"

        show_weapon_stats
    
    elif [[ "$answer" == "ring" ]]
    then
        echo "========="
        echo "Magic Ring"
        echo "========="
        
        set_weapon_stats 100 0 0 100 "100s" "Doubles Stats"

        show_weapon_stats

    fi  
    printf -v "$save_variable" "%s" "$answer"
}

choose_weapon \
"Choose your Weapon (Dagger/Stick/Bow/Ring):" \
PlayerWeapon

choose_color \
"Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
WeaponColor


# Set path information
set_path_stats() {
    Path="$1"
    Skill="$2"
}

# Path selection
choose_path() {

    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "evil" && "$answer" != "good" && "$answer" != "neutral" && "$answer" != "pacifist" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "evil" ]]
    then  
        echo "================="
        echo "The path of Evil"
        echo "================="
        
        set_path_stats "Evil" "Extra Storage"


    elif [[ "$answer" == "good" ]] 
    then
        echo "================="
        echo "The path of Good"
        echo "================="
        
        set_path_stats "Good" "Discounts"

    elif [[ "$answer" == "neutral" ]]
    then
        echo "======================"
        echo "The path of Neutrality"
        echo "======================"
        
        set_path_stats "Neutral" "None"
    
    elif [[ "$answer" == "pacifist" ]]
    then
        echo "====================="
        echo "The path of Pacifism"
        echo "====================="
        
        set_path_stats "Pacifist" "Dodge Chance"

    fi
    printf -v "$save_variable" "%s" "$answer"
}

choose_path \
"Choose your path (Evil/Good/Neutral/Pacifist):" \
PlayerPath


# Set race traits
set_race_stats() {
    RaceAttribute="$1"
    RaceBonus="$2"
}

# Display race traits
show_race_stats() {
    echo "Race Attribute: $RaceAttribute"
    echo "Race Bonus: $RaceBonus"
}

# Race selection
choose_race() { 
    
    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "human" && "$answer" != "elf" && "$answer" != "demon" && "$answer" != "angel" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "human" ]]
    then  
        echo "==============="
        echo "The Human Race"
        echo "==============="
        
        set_race_stats "Can't Be Sealed" "Can Become Hybrid"

        show_race_stats

    elif [[ "$answer" == "elf" ]]
    then
        echo "==============="
        echo "The Elf Race"
        echo "==============="
        
        set_race_stats "Fast Regen" "Pointy ears"

        show_race_stats

    elif [[ "$answer" == "demon" ]]
    then
        echo "==============="
        echo "The Demon Race"
        echo "==============="
       
        set_race_stats "Immune To Fire" "Can Fly"

        show_race_stats

    elif [[ "$answer" == "angel" ]]
    then
        echo "==============="
        echo "The Angel Race"
        echo "==============="

        set_race_stats "Can Seal" "Can Fly"

        show_race_stats
    fi
    printf -v "$save_variable" "%s" "$answer"
}

choose_race \
"Choose your race (Human/Elf/Demon/Angel):" \
PlayerRace

choose_color \
"Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
RaceColor


# Player name
while true
do
    echo "Input your player name:"
    read -r PlayerName

    while [[ -z "$PlayerName" ]]
    do
        echo "Error: Player name is required."
        echo "Input your player name:"
        read -r PlayerName
    done

    echo "Is '$PlayerName' correct? (yes/no)"
    read -r Confirm

    while [[ "$Confirm" != "yes" && "$Confirm" != "no" ]]
    do
        echo "Error: Please enter 'yes' or 'no'."
        read -r Confirm
    done

    if [[ "$Confirm" == "yes" ]]
    then
        break
    fi
done

echo "Welcome, $PlayerName!"


# Set armor statistics
set_armor_stats() {
    ArmorSpeed="$1"
    ArmorDurability="$2"
    ArmorPassive="$3"
}

# Display armor statistics
show_armor_stats() {
    echo "Armor Speed: $ArmorSpeed"
    echo "Armor Durability: $ArmorDurability"
    echo "Armor Passive: $ArmorPassive"
}

# Armor selection
choose_armor() { 
    
    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "platinum" && "$answer" != "gold" && "$answer" != "iron" && "$answer" != "uranium" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "platinum" ]]
    then  
        echo "==============="
        echo "Platinum Armor"
        echo "==============="
        
        set_armor_stats -50 80 "Ugly"
    
        show_armor_stats

    elif [[ "$answer" == "gold" ]] 
    then
        echo "==========="
        echo "Gold Armor"
        echo "==========="
        
        set_armor_stats -40 30 "Worth A Lot"
        
        show_armor_stats

    elif [[ "$answer" == "iron" ]]
    then
        echo "========="
        echo "Iron Armor"
        echo "========="
       
        set_armor_stats -10 100 "None"
        
        show_armor_stats

    elif [[ "$answer" == "uranium" ]]
    then
        echo "==========="
        echo "Uranium Armor"
        echo "==========="
        
        set_armor_stats -30 50 "Radiation"

        show_armor_stats

    fi  
    printf -v "$save_variable" "%s" "$answer"
}

choose_armor \
"Choose your Armor (Platinum/Gold/Iron/Uranium):" \
PlayerArmor

choose_color \
"Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
ArmorColor


# Pet selection
choose_pet() { 
    
    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "turtlecrab" && "$answer" != "wormbunny" && "$answer" != "birdcat" && "$answer" != "frogdog" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "turtlecrab" ]]
    then  
        echo "==========="
        echo "TurtleCrab"
        echo "==========="
       
        echo "A slow but loyal companion."

    elif [[ "$answer" == "wormbunny" ]]
    then
        echo "=========="
        echo "WormBunny"
        echo "=========="
      
        echo "Always digging around."

    elif [[ "$answer" == "birdcat" ]]
    then
        echo "========"
        echo "BirdCat"
        echo "========"

        echo "Loves high places."

    elif [[ "$answer" == "frogdog" ]]
    then
        echo "========"
        echo "FrogDog"
        echo "========"

        echo "Strange... but friendly."

    fi  
    printf -v "$save_variable" "%s" "$answer"
}

choose_pet \
"Choose your pet (TurtleCrab/WormBunny/BirdCat/FrogDog):" \
PlayerPet

choose_color \
"Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
PetColor

# Accessory selection
choose_accessories() {
    
    local prompt="$1"
    local save_variable="$2"
    local answer

    while [[ "$answer" != "yes" && "$answer" != "no" ]]
    do
        echo "$prompt"
        read -r answer
        answer=${answer,,}
    done

    if [[ "$answer" == "yes" ]]
    then
        echo "Accessory selected."
    else
        echo "Accessory skipped."
    fi

    printf -v "$save_variable" "%s" "$answer"
}

choose_accessories \
"Do you want a hat? (yes/no)" \
PlayerHat

if [[ "$PlayerHat" == "yes" ]]
then
    choose_color \
    "Choose your hat color:" \
    HatColor
fi

choose_accessories \
"Do you want glasses (yes/no)" \
PlayerGlasses

if [[ "$PlayerGlasses" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    GlassesColor
fi

choose_accessories \
"Do you want gloves? (yes/no)" \
PlayerGloves

if [[ "$PlayerGloves" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    GlovesColor
fi

choose_accessories \
"Do you want Hair? (yes/no)" \
PlayerHair

if [[ "$PlayerHair" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    HairColor
fi

choose_accessories \
"Do you want a cloak? (yes/no)" \
PlayerCloak

if [[ "$PlayerCloak" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    CloakColor
fi

choose_accessories \
"Do you want colored eyes? (yes/no)" \
PlayerEyes

if [[ "$PlayerEyes" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    EyeColor
fi

choose_accessories \
"Do you want a colored shirt? (yes/no)" \
PlayerShirt

if [[ "$PlayerShirt" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    ShirtColor
fi

choose_accessories \
"Do you want colored pants? (yes/no)" \
PlayerPants

if [[ "$PlayerPants" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    PantColor
fi

choose_accessories \
"Do you want boots? (yes/no)" \
PlayerBoots

if [[ "$PlayerBoots" == "yes" ]]
then
    choose_color \
    "Choose your color (Red/Blue/Black/White/Green/Yellow/Purple/Orange/Pink/Brown/Gray/Cyan/Magenta/Lime/Teal/Indigo/Violet/Goldenrod/Salmon/Turquoise/Lavender):" \
    BootColor
fi

{
# Character summary
echo
echo "================================="
echo "      Character Summary"
echo "================================="

echo "Name: $PlayerName"
echo "Class: $PlayerClass"
echo "Weapon: $PlayerWeapon (Color: $WeaponColor)"
echo "Race: $PlayerRace (Color: $RaceColor)"
echo "Path: $PlayerPath"
echo "Armor: $PlayerArmor (Color: $ArmorColor)"
echo "Pet: $PlayerPet (Color: $PetColor)"

echo
echo "Appearance"
echo "----------"
echo "Hat: $PlayerHat (Color: $HatColor)"
echo "Glasses: $PlayerGlasses (Color: $GlassesColor)"
echo "Gloves: $PlayerGloves (Color: $GlovesColor)"
echo "Hair: $PlayerHair (Color: $HairColor)"
echo "Cloak: $PlayerCloak (Color: $CloakColor)"
echo "Eyes: $PlayerEyes (Color: $EyeColor)"
echo "Shirt: $PlayerShirt (Color: $ShirtColor)"
echo "Pants: $PlayerPants (Color: $PantColor)"
echo "Boots: $PlayerBoots (Color: $BootColor)"

echo
echo "Stats"
echo "-----"
echo "Health: $Health"
echo "Stamina: $Stamina"
echo "Mana: $Mana"
echo "Strength: $Strength"
echo "Agility: $Agility"
echo "Class Special: $ClassSpecial"

echo
echo "Weapon Stats"
echo "------------"
echo "Damage: $Damage"
echo "Weapon Speed: $WeaponSpeed"
echo "Range: $Range"
echo "Weapon Durability: $WeaponDurability"
echo "Cooldown: $Cooldown"
echo "Ability: $WeaponAbility"

echo
echo "Race Traits"
echo "-----------"
echo "Race Attribute: $RaceAttribute"
echo "Race Bonus: $RaceBonus"

echo
echo "Path"
echo "----"
echo "Path: $set_path_stats"
echo "Skill: $Skill"

echo
echo "Armor Stats"
echo "-----------"
echo "Armor Speed: $ArmorSpeed"
echo "Armor Durability: $ArmorDurability"
echo "Armor Passive: $ArmorPassive"

echo
echo "Character creation complete!"
} | tee logs/character.txt
