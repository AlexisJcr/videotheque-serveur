# Tiers de présentation

## 1. Cas d'utilisation & Acteurs

```mermaid
%%{init: {
  'theme': 'dark',
  'themeVariables': {
    'primaryColor': '#21252b',
    'primaryTextColor': '#ffffff',
    'primaryBorderColor': '#61afef',
    'lineColor': '#61afef',
    'secondaryColor': '#282c34',
    'tertiaryColor': '#1e2227',
    'edgeLabelBackground': '#1e2227',
    'nodeTextColor': '#ffffff',
    'subGraphTitleColor': '#98c379',
    'clusterBkg': '#181b20',
    'clusterBorder': '#98c379'
  }
}}%%
flowchart LR
    %% Acteurs (alignés sur la colonne de gauche)
    Visiteur["👤 Visiteur<br/>(Non authentifié)"]
    Membre["👤 Membre<br/>(Authentifié · Hérite de Visiteur)"]
    Admin["👤 Administrateur<br/>(Hérite de Membre)"]

    %% Frontière du système
    subgraph Système ["VidéoTech - Architecture 3 Tiers"]
        UC1(["Consulter le catalogue et fiches"])
        UC2(["Visionner en streaming (RG3)"])
        UC4(["Emprunter un support (RG4, RG5)"])
        UC5(["Restituer un support"])
        UC6(["Gérer les films (CRUD)"])
        UC7(["Gérer les exemplaires (CRUD)"])
        UC8(["Consulter les logs d'audit"])
        UC3(["S'authentifier (Jeton)"])
    end

    %% Relations Acteurs -> Cas d'utilisation
    Visiteur --> UC1
    Visiteur --> UC2

    Membre --> UC4
    Membre --> UC5

    Admin --> UC6
    Admin --> UC7
    Admin --> UC8

    %% Liens invisibles pour garder Visiteur aligné à gauche
    UC1 ~~~ UC3
    UC2 ~~~ UC3

    %% Dépendances à l'authentification
    UC4 -.->|include| UC3
    UC5 -.->|include| UC3
    UC6 -.->|include| UC3
    UC7 -.->|include| UC3
    UC8 -.->|include| UC3
    

```
## 2. Architecture Système 3 Tiers

```mermaid
%%{init: {
  'theme': 'dark',
  'themeVariables': {
    'primaryColor': '#21252b',
    'primaryTextColor': '#ffffff',
    'primaryBorderColor': '#61afef',
    'lineColor': '#61afef',
    'secondaryColor': '#282c34',
    'tertiaryColor': '#1e2227',
    'edgeLabelBackground': '#1e2227',
    'nodeTextColor': '#ffffff',
    'subGraphTitleColor': '#c678dd',
    'clusterBkg': '#181b20',
    'clusterBorder': '#c678dd'
  }
}}%%
flowchart TB
    subgraph Client ["Tiers Client"]
        Nav["Navigateur Web - Membre ou Admin"]
    end

    subgraph VM ["Hote : Machine Virtuelle Ubuntu"]
        
        subgraph DockerNet ["Reseau interne Docker"]
            Web["Conteneur Web - Port 5000<br/>Tiers Presentation Flask"]
            API["Conteneur API - Port 5001<br/>Tiers Donnees REST - Quotas et Auth"]
        end
        
        Volume[("Volume partage<br/>videotheque.json<br/>Films, Users, Emprunts, Logs")]
    end

    Nav -->|Requetes HTTP - Port 5000| Web
    Web -->|Requetes HTTP REST - JSON + Jeton| API
    API -->|Lecture et Ecriture atomique Lock| Volume
```