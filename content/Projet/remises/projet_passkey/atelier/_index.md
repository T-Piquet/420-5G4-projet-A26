+++
title = "Atelier de passkey"
weight = 2
+++

## Dépôt Git

Dépôt Github pour la création de l'atelier: https://github.com/Vothoasdfq/atelierPasskey

## Objectif

Apprendre dans une simulation simplifiée la procédure de création et connexion à un compte avec une passkey.

## Scénario

Dans cet atelier, nous allons simuler la création d'un compte pour un site en utilisant une passkey plutôt qu'un mot de passe traditionel. Par la suite, nous allons nous connecter avec ce compte. La procédure sera simplifiée en guise de démonstration comparée à la procédure réelle pour des raisons pédagogiques et les différences seront mentionnées en cours de route.

## 1 - Préparations de la base de l'atelier

### 1.1 Fichier ­­­`Dockerfile`

```dockerfile
FROM mcr.microsoft.com/devcontainers/cpp:3-debian13

ARG REINSTALL_CMAKE_VERSION_FROM_SOURCE="none"

# Optionally install the cmake for vcpkg
COPY ./reinstall-cmake.sh /tmp/

RUN if [ "${REINSTALL_CMAKE_VERSION_FROM_SOURCE}" != "none" ]; then \
        chmod +x /tmp/reinstall-cmake.sh && /tmp/reinstall-cmake.sh ${REINSTALL_CMAKE_VERSION_FROM_SOURCE}; \
    fi \
    && rm -f /tmp/reinstall-cmake.sh

# [Optional] Uncomment this section to install additional vcpkg ports.
# RUN su vscode -c "${VCPKG_ROOT}/vcpkg install <your-port-name-here>"

# [Optional] Uncomment this section to install additional packages.
# RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
#     && apt-get -y install --no-install-recommends <your-package-list-here>

```

L'atelier sera programmé en C++.

### 1.2 Fichier C++ de base `main.cpp`

```cpp
#include <iostream>
using namespace std;

void creerCompte(string *username, bool *compteCree){

}

void envoieChallenge(string *clePublique, string *challenge){

}

void signerChallenge(string *challenge, string *clePrivee){

}

void connexionCompte(string *challengeSigne, string *clePublique, string *username){

}

bool confirmerNip(int *nip){
    bool confirmation = false;

    return confirmation;
}

void generationPasskey(string *clePrivee, string *clePublique){
    *clePrivee = "Je suis Cle Prive";
    *clePublique = "C'est la bonne personne";
}

int main() {
    string username;
    int nip = 1234;
    int menu;
    string clePrivee;
    string clePublique;
    string challenge;

    bool compteCree = false;

    cout << "Bienvenue à la démonstration simplifiée d'une passkey." << endl;

    do {
        cout << "--- Menu ---" << endl;
        cout << "1 - Créer un compte" <<
                "\n2 - Se connecter à un compte" <<
                "\n9 - Terminer démonstration" << endl;

        cout << "Entrez un chiffre pour choisir une option: ";
        cin >> menu;

        switch(menu){
            case 1:
                if (confirmerNip(&nip)){
                    creerCompte(&username, &compteCree);
                    generationPasskey(&clePrivee, &clePublique);
                    cout << "Bienvenue, " << username << ". Une passkey a été générée. Votre clé privée a été générée pour le site et reste avec vous." << 
                    " La clé publique, " << clePublique << ", a été envoyée au site." << endl;
                }

                break;
            case 2:
                if (compteCree){
                    envoieChallenge(&clePublique, &challenge);

                    if (confirmerNip(&nip)){
                        signerChallenge(&challenge, &clePrivee);
                        connexionCompte(&challenge, &clePublique, &username);
                    } else {
                        cout << "Tentative de connexion échouée." << endl;
                    }
                } else {
                    cout << "Aucun compte a été créé." << endl;
                }

                break;
            case 9:
                cout << "C'est la fin du démo pour une passkey." << endl;
                break;
            default:
            cout << "Entrée invalide" << endl;
            break;
        }
        
    }
    while (menu != 9);

    return 0;
}
```

Ce fichier C++ va servir de fondation pour l'atelier.

## 2 - Création d'un compte

### 2.1 Confirmation de la création d'un compte avec passkey par NIP

```cpp
bool confirmerNip(int *nip){
    bool confirmation = false;
    int validationNip;

    cout << "Veuillez confirmer votre NIP: ";
    cin >> validationNip;

    if (validationNip == *nip){
        confirmation = true;
        cout << "NIP entré valide.";
    } else {
        cout << "NIP entré invalide.";
    }

    cout << endl;

    return confirmation;
}
```

Dans le cadre de la démonstration, le NIP utilisé est 1234, mais vous êtes libres de le changer à un chiffre différent.

Avant de pouvoir créer un compte avec une passkey, le NIP sera demandé afin de confirmer l'utilisateur et la création d'une passkey. 

Normallement, le site va envoyer un challenge pour confirmer la création d'une passkey en réponse à ce challenge et seulement après la réception de celui-ci que l'utilisateur doit s'authentifier. Pour cette étape, nous allons ignorer le challenge lors de la création d'un compte et déplacer l'accès à l'authentificateur à avant la création du compte. De plus, le NIP n'est pas la seule méthode d'authentification et les données biométriques sont une autre option.

### 2.2 Création d'un compte après la confirmation de l'utilisateur

```cpp
void creerCompte(string *username, bool *compteCree){
    if (!*compteCree){
        cout << "Veuillez entre le nom d'utilisateur souhaité: ";
        cin >> *username;
        
        *compteCree = true;
    } else {
        cout << "Un compte avec le nom " << *username << " a déjà été créé." << endl;
    }
}
```

Par la suite, le compte est créé avec le nom d'utilisateur ainsi que la paire de clés. La clé privée reste avec l'utilisateur et la clé publique est envoyée au site pour l'emmagasiner sur un serveur. L'authentificateur va générer la passkey seule tout comme la méthode de génération de clé d'accès est déjà prête à faire le travail pour l'atelier.

Dans la réalité, les clés sont mathématiquement très complexes et la clé publique n'est pas gardée avec l'utilisateur comme c'est fait dans le main de l'atelier avec la clé privée.

## 3 - Connexion à un compte existant

### 3.1 Envoie du challenge cryptographique du site à l'utilisateur

```cpp
void envoieChallenge(string *clePublique, string *challenge){
    if (*clePublique == "C'est la bonne personne"){
        *challenge = "Qui est-ce?";
    }
}
```

Le serveur va créer un challenge cryptographique à partir de la clé publique associée au compte de l'utilisateur. Dans le scénario, une seule passkey a été créée, mais s'il y avait plusieurs, alors il serait possible de choisir celle nous voulons utiliser pour nous connecter.

### 3.2 Signature du challenge

```cpp
void signerChallenge(string *challenge, string *clePrivee){
    if (*challenge == "Qui est-ce?" && *clePrivee == "Je suis Cle Prive") {
        *challenge = "Cle Prive";
    }
}
```
Après avoir valider notre NIP, nous recevons le challenge et nous le signons avec notre clé privée.

Normallement, l'authentificateur examinerait l'origine de la requête afin de pouvoir sélectionner la bonne clé privée et pour éviter l'hameçonnage. L'origine est ignoré en guise de démonstration.

### 3.3 Renvoie du challenge signé et tentative de connexion

```cpp
void connexionCompte(string *challengeSigne, string *clePublique, string *username){
    if (*clePublique == "C'est la bonne personne" && *challengeSigne == "Cle Prive"){
        cout << "Challenge bien réussi. " << *username << ", vous êtes maintenant connecté." << endl;
    } else {
        cout << "Challenge signé invalide" << endl; 
    }
}
```

Le site reçoit la réponse et examine le challenge signé avec la clé publique pour vérifier si la bonne clé privée a été utilisée. Si c'est le cas, alors l'utilisateur peut se connecter et la procédure se termine ici.

La réponse devrait inclure l'origine afin de s'assurer la réponse a été envoyée à la bonne place, mais cela est ignorée pour la démo.

Après cet atelier, cela devrait avoir bien représenter la simplicité, la rapidité et l'absence de friction pour l'utilisation des passkeys pour créer et nous connecter à un compte.

{{% expand title="**Corrigé de l'atelier de la passkey**" %}} 

```cpp
#include <iostream>
using namespace std;

void creerCompte(string *username, bool *compteCree){
    if (!*compteCree){
        cout << "Veuillez entre le nom d'utilisateur souhaité: ";
        cin >> *username;
        
        *compteCree = true;
    } else {
        cout << "Un compte avec le nom " << *username << " a déjà été créé." << endl;
    }
}

void envoieChallenge(string *clePublique, string *challenge){
    if (*clePublique == "C'est la bonne personne"){
        *challenge = "Qui est-ce?";
    }
}

void signerChallenge(string *challenge, string *clePrivee){
    if (*challenge == "Qui est-ce?" && *clePrivee == "Je suis Cle Prive") {
        *challenge = "Cle Prive";
    }
}

void connexionCompte(string *challengeSigne, string *clePublique, string *username){
    if (*clePublique == "C'est la bonne personne" && *challengeSigne == "Cle Prive"){
        cout << "Challenge bien réussi. " << *username << ", vous êtes maintenant connecté." << endl;
    } else {
        cout << "Challenge signé invalide" << endl; 
    }
}

bool confirmerNip(int *nip){
    bool confirmation = false;
    int validationNip;

    cout << "Veuillez confirmer votre NIP: ";
    cin >> validationNip;

    if (validationNip == *nip){
        confirmation = true;
        cout << "NIP entré valide.";
    } else {
        cout << "NIP entré invalide.";
    }

    cout << endl;

    return confirmation;
}

void generationPasskey(string *clePrivee, string *clePublique){
    *clePrivee = "Je suis Cle Prive";
    *clePublique = "C'est la bonne personne";
}

int main() {
    string username;
    int nip = 1234;
    int menu;
    string clePrivee;
    string clePublique;
    string challenge;

    bool compteCree = false;

    cout << "Bienvenue à la démonstration simplifiée d'une passkey." << endl;

    do {
        cout << "--- Menu ---" << endl;
        cout << "1 - Créer un compte" <<
                "\n2 - Se connecter à un compte" <<
                "\n9 - Terminer démonstration" << endl;

        cout << "Entrez un chiffre pour choisir une option: ";
        cin >> menu;

        switch(menu){
            case 1:
                if (confirmerNip(&nip)){
                    creerCompte(&username, &compteCree);
                    generationPasskey(&clePrivee, &clePublique);
                    cout << "Bienvenue, " << username << ". Une passkey a été générée. Votre clé privée a été générée pour le site et reste avec vous." << 
                    " La clé publique, " << clePublique << " a été envoyée au site." << endl;
                }

                break;
            case 2:
                if (compteCree){
                    envoieChallenge(&clePublique, &challenge);

                    if (confirmerNip(&nip)){
                        signerChallenge(&challenge, &clePrivee);
                        connexionCompte(&challenge, &clePublique, &username);
                        
                    } else {
                        cout << "Tentative de connexion échouée." << endl;
                    }
                } else {
                    cout << "Aucun compte a été créé." << endl;
                }

                break;
            case 9:
                cout << "C'est la fin du démo pour une passkey." << endl;
                break;
            default:
            cout << "Entrée invalide" << endl;
            break;
        }
        
    }
    while (menu != 9);


    return 0;
}
```

{{% /expand %}} 