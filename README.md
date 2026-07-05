# orange-money-exam — OM PAY

Projet d'examen de Génie Logiciel : réplique fonctionnelle d'une application de type Orange Money,
composée de **3 applications** :

```
orange-money-exam/
├── backend/     Spring Boot 3 (Java 21, PostgreSQL, JPA)
├── angular/     Angular Standalone (v18+, Bootstrap, Angular Material)
└── flutter/     Flutter 3 (Provider, http)
```

> Remarque : le sujet demandait "Angular 22", qui n'existe pas au moment de la génération
> (dernière version stable disponible : **Angular 18**). Le projet utilise donc Angular 18
> avec l'architecture standalone demandée (mêmes concepts, mêmes fichiers `app.config.ts` /
> `app.routes.ts`). Les logos/couleurs reproduisent l'esprit visuel des captures fournies
> (fond sombre, accent orange `#ff7900`) sans réutiliser d'éléments graphiques protégés
> (le logo "OM" est un badge recréé, pas le logo officiel Orange Money).

## 1. Backend — Spring Boot

### Design patterns utilisés
- **Repository Pattern** : `UserRepository`, `MerchantRepository`, `TransactionRepository`
- **Service Pattern** : `AuthService`, `UserService`, `TransactionService`, `TransferService`, `PaymentService`
- **Strategy Pattern** : `TransactionStrategy` (interface) → `TransferStrategy` / `PaymentStrategy`
- **Factory Pattern** : `TransactionStrategyFactory` fournit la bonne stratégie selon le type d'opération
- **DTO Pattern** : `dto/` isole les objets d'entrée/sortie des entités JPA

### Lancer le backend
```bash
# 1. Créer la base PostgreSQL
createdb orange_money_db

# 2. Adapter si besoin les identifiants dans
#    backend/src/main/resources/application.properties

# 3. Lancer
cd backend
mvn spring-boot:run
```
Le backend démarre sur **http://localhost:8080**.

### Comptes de test (créés par `data.sql`)
| Téléphone   | PIN  |
|-------------|------|
| 777669595   | 1234 |
| 778888888   | 1111 |

### Endpoints
| Méthode | URL                     | Description                     |
|---------|-------------------------|----------------------------------|
| POST    | /api/auth/login         | Vérifie le numéro de téléphone   |
| POST    | /api/auth/verify-pin    | Vérifie le code PIN, retourne un token |
| GET     | /api/users/{phone}      | Détails d'un utilisateur         |
| GET     | /api/transactions       | Historique (param `?phone=`)     |
| POST    | /api/transfers          | Effectue un transfert            |
| POST    | /api/payments           | Effectue un paiement marchand    |

## 2. Angular

```bash
cd angular
npm install
npm start
```
L'application démarre sur **http://localhost:4200** et consomme l'API sur `http://localhost:8080`.

Pages : Splash → Onboarding → Login → PIN → Dashboard → Payment / Transfer / History / Settings.

## 3. Flutter

```bash
cd flutter
flutter pub get
flutter run
```

Par défaut, `lib/core/api_constants.dart` pointe vers `http://10.0.2.2:8080/api`
(alias localhost pour l'émulateur Android). Sur iOS simulator ou web, remplacer par
`http://localhost:8080/api`.

## Git — stratégie demandée

Un seul dépôt avec trois branches : `design-pattern`, `angular`, `flutter`.

```bash
cd orange-money-exam
git init
git add .
git commit -m "chore: initial commit - structure complète du projet"

git checkout -b design-pattern
git add backend
git commit -m "feat(backend): API Spring Boot avec Strategy/Factory/Repository/Service/DTO"

git checkout main
git checkout -b angular
git add angular
git commit -m "feat(angular): application Angular standalone OM PAY"

git checkout main
git checkout -b flutter
git add flutter
git commit -m "feat(flutter): application mobile Flutter OM PAY"

git checkout main
git remote add origin <URL_DE_VOTRE_DEPOT_GITHUB>
git push -u origin main
git push origin design-pattern
git push origin angular
git push origin flutter
```
