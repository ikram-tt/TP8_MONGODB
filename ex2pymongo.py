from pymongo import MongoClient
from datetime import datetime

# I. Connexion à la base
client = MongoClient("mongodb://localhost:27017/")
db = client["ecommerceDB"]

produits = db["produits"]
commandes = db["commandes"]
clients = db["clients"]


produits.delete_many({})
clients.delete_many({})
commandes.delete_many({})
produits.insert_many([
    {"nom": "Smartphone XYZ", "categorie": "Électronique", "prix": 599.99, "stock": 10, "disponible": True},
    {"nom": "Chaussures de sport", "categorie": "Mode", "prix": 75.00, "stock": 30, "disponible": True},
    {"nom": "Laptop ABC", "categorie": "Électronique", "prix": 899.99, "stock": 5, "disponible": True},
    {"nom": "Livre de recettes", "categorie": "Livres", "prix": 20.00, "stock": 50, "disponible": True},
    {"nom": "Casque audio", "categorie": "Électronique", "prix": 49.99, "stock": 25, "disponible": True}
])

clients.insert_many([
    {"nom": "Ahmed Ben Saïd", "email": "ahmed.ben.said@mail.com", "adresse": "10 Rue Al Madina, Casablanca, Maroc", "telephone": "+212600123456"},
    {"nom": "Fatima El Khalil", "email": "fatima.el.khalil@mail.com", "adresse": "25 Avenue des Palmiers, Rabat, Maroc", "telephone": "+212600987654"},
    {"nom": "Noura Bakkar", "email": "noura.bakkar@mail.com", "adresse": "22 Rue des Palmiers, Tunis, Tunisie", "telephone": "+216983456789"},
    {"nom": "Aisha Darwish", "email": "aisha.darwish@mail.com", "adresse": "35 Rue Al Kindi, Damas, Syrie", "telephone": "+963991234567"},
    {"nom": "Hassan Al-Haddad", "email": "hassan.haddad@mail.com", "adresse": "12 Rue Al Mutanabi, Bagdad, Irak", "telephone": "+964781223344"}
])

# 1. Créer une commande
def creer_commande():
    client_nom = input("Nom du client : ")
    produit_nom = input("Nom du produit : ")
    quantite = int(input("Quantité : "))

    produit = produits.find_one({"nom": produit_nom})
    if not produit:
        print("Produit introuvable.")
        return

    montant = quantite * produit["prix"]

    commande = {
        "client": client_nom,
        "produit": produit_nom,
        "quantite": quantite,
        "montant_total": montant,
        "statut": "en cours",
        "date_commande": datetime.now()
    }
    commandes.insert_one(commande)
    print("Commande ajoutée avec succès.")

# 2. Afficher tous les produits
def afficher_produits():
    for p in produits.find():
        print(p)

# 3. Rechercher commandes d’un client
def commandes_par_client():
    client_nom = input("Nom du client : ")
    for c in commandes.find({"client": client_nom}):
        print(c)

# 4. Commandes livrées
def commandes_livrees():
    for c in commandes.find({"statut": "livrée"}):
        print(c)

# 5. Mettre à jour produit par nom
def maj_produit():
    nom = input("Nom du produit à modifier : ")
    nouveau_prix = float(input("Nouveau prix : "))
    produits.update_one({"nom": nom}, {"$set": {"prix": nouveau_prix}})
    print("Produit mis à jour.")

# 6. Ajouter champ "disponible" = True
def ajouter_champ_disponible():
    produits.update_many({}, {"$set": {"disponible": True}})
    print("Champ ajouté à tous les produits.")

# 7. Supprimer une commande selon client + produit
def supprimer_commande():
    client_nom = input("Nom du client : ")
    produit_nom = input("Nom du produit : ")
    commandes.delete_one({"client": client_nom, "produit": produit_nom})
    print("Commande supprimée.")

# 8. Supprimer toutes commandes d’un client
def supprimer_commandes_client():
    client_nom = input("Nom du client : ")
    commandes.delete_many({"client": client_nom})
    print("Toutes les commandes supprimées.")

# 9. Afficher commandes triées par date (récent -> ancien)
def commandes_triees_date():
    for c in commandes.find().sort("date_commande", -1):
        print(c)

# 10. Afficher produits disponibles
def produits_disponibles():
    for p in produits.find({"disponible": True}):
        print(p)


# 11. Menu Console
def menu():
    while True:
        print("\n===== MENU =====")
        print("1. Ajouter une commande")
        print("2. Afficher tous les produits")
        print("3. Afficher produits disponibles")
        print("4. Rechercher commandes par client")
        print("5. Mettre à jour un produit")
        print("6. Supprimer une commande")
        print("7. Supprimer toutes les commandes d’un client")
        print("8. Afficher commandes livrées")
        print("9. Trier commandes par date")
        print("10. Quitter")

        choix = input("Votre choix : ")

        if choix == "1": creer_commande()
        elif choix == "2": afficher_produits()
        elif choix == "3": produits_disponibles()
        elif choix == "4": commandes_par_client()
        elif choix == "5": maj_produit()
        elif choix == "6": supprimer_commande()
        elif choix == "7": supprimer_commandes_client()
        elif choix == "8": commandes_livrees()
        elif choix == "9": commandes_triees_date()
        elif choix == "10": break
        else: print("Choix invalide. Réessayez.")


menu()
