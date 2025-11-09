//1. Créer les collections : produits, clients et commandes dans une base de données ecommerceDB
use ecommerceDB
db.createCollection("produits")
db.createCollection("clients")
db.createCollection("commandes")
db.produits.insertMany([{Nom : "Smartphone XYZ", Categorie : "Électronique", Prix : 599.99, Stock : 10},{Nom : "Chaussures de sport", Categorie : "Mode", Prix : 75.00, Stock : 30},{Nom : "Laptop ABC", Categorie : "Électronique", Prix : 899.99, Stock : 5},{Nom : "Livre de recettes", Categorie : "Livres", Prix : 20.00, Stock : 50},{Nom : "Casque audio", Categorie : "Électronique", Prix : 49.99, Stock : 25}])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('690e407dc419a4fee7e10cff'),
    '1': ObjectId('690e407dc419a4fee7e10d00'),
    '2': ObjectId('690e407dc419a4fee7e10d01'),
    '3': ObjectId('690e407dc419a4fee7e10d02'),
    '4': ObjectId('690e407dc419a4fee7e10d03')
  }
}
db.clients.insertMany([{Nom : " Ahmed Ben Saïd", Email : " ahmed.ben.said@mail.com", Adresse : " 10 Rue Al Madina, Casablanca, Maroc", Telephone : " +212600123456"},{Nom : " Fatima El Khalil", Email : "fatima.el.khalil@mail.com", Adresse : " 25 Avenue des Palmiers, Rabat, Maroc", Telephone : "+ 212600987654"},{Nom : " Noura Bakkar", Email : " noura.bakkar@mail.com", Adresse : " 22 Rue des Palmiers, Tunis, Tunisie", Telephone : " +216983456789"},{Nom : " Aisha Darwish", Email : " aisha.darwish@mail.com", Adresse : " 35 Rue Al Kindi, Damas, Syrie", Telephone : " +963991234567"},{Nom : " Hassan Al-Haddad", Email : "hassan.haddad@mail.com", Adresse : "12 Rue Al Mutanabi, Bagdad, Irak", Telephone : " +964781223344"}])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('690e4350c419a4fee7e10d04'),
    '1': ObjectId('690e4350c419a4fee7e10d05'),
    '2': ObjectId('690e4350c419a4fee7e10d06'),
    '3': ObjectId('690e4350c419a4fee7e10d07'),
    '4': ObjectId('690e4350c419a4fee7e10d08')
  }
}


db.commandes.insertMany([{Client: "Fatima El Khalil",Produits: "1x Smartphone XYZ, 2x Livre de recettes",Date_commande: "2024-11-01",Statut: "livrée",Montant_total: 639.99},{Client: "Hassan Al-Haddad",Produits: "1x Laptop ABC, 1x Casque audio",Date_commande: "2024-11-03",Statut: "en cours",Montant_total: 949.98}])
//execution
_id
690faff86a69218e39f9748b
Client
"Fatima El Khalil"
Produits
"1x Smartphone XYZ, 2x Livre de recettes"
Date_commande
"2024-11-01"
Statut
"livrée"
Montant_total
639.99
--------
_id
690faff86a69218e39f9748c
Client
"Hassan Al-Haddad"
Produits
"1x Laptop ABC, 1x Casque audio"
Date_commande
"2024-11-03"
Statut
"en cours"
Montant_total
949.98
//1
db.produits.find()
{
  _id: ObjectId('690e407dc419a4fee7e10cff'),
  Nom: 'Smartphone XYZ',
  Categorie: 'Électronique',
  Prix: 599.99,
  Stock: 10
}
{
  _id: ObjectId('690e407dc419a4fee7e10d00'),
  Nom: 'Chaussures de sport',
  Categorie: 'Mode',
  Prix: 75,
  Stock: 30
}
{
  _id: ObjectId('690e407dc419a4fee7e10d01'),
  Nom: 'Laptop ABC',
  Categorie: 'Électronique',
  Prix: 899.99,
  Stock: 5
}
{
  _id: ObjectId('690e407dc419a4fee7e10d02'),
  Nom: 'Livre de recettes',
  Categorie: 'Livres',
  Prix: 20,
  Stock: 50
}
{
  _id: ObjectId('690e407dc419a4fee7e10d02'),
  Nom: 'Livre de recettes',
  Categorie: 'Livres',
  Prix: 20,
  Stock: 50
}

//3
db.clients.find({Adresse:"Paris"})
//aucun client trouve dans cette Adresse mai pour le Maroc voila execution
{
  _id: ObjectId('690e4350c419a4fee7e10d04'),
  Nom: ' Ahmed Ben Saïd',
  Email: ' ahmed.ben.said@mail.com',
  Adresse: ' 10 Rue Al Madina, Casablanca, Maroc',
  Telephone: ' +212600123456'
}
{
  _id: ObjectId('690e4350c419a4fee7e10d05'),
  Nom: ' Fatima El Khalil',
  Email: 'fatima.el.khalil@mail.com',
  Adresse: ' 25 Avenue des Palmiers, Rabat, Maroc',
  Telephone: '+ 212600987654'
}
//4
db.commandes.find({ Client: "Fatima El Khalil" })
 --execution
 {
  _id: ObjectId('690faff86a69218e39f9748b'),
  Client: 'Fatima El Khalil',
  Produits: '1x Smartphone XYZ, 2x Livre de recettes',
  Date_commande: '2024-11-01',
  Statut: 'livrée',
  Montant_total: 639.99
}
--6Rechercher toutes les commandes livrées.
db.commandes.find({Statut: "livrée"})
--execution
{
  _id: ObjectId('690faff86a69218e39f9748b'),
  Client: 'Fatima El Khalil',
  Produits: '1x Smartphone XYZ, 2x Livre de recettes',
  Date_commande: '2024-11-01',
  Statut: 'livrée',
  Montant_total: 639.99
}


--7. Le stock du produit "Smartphone XYZ" doit être mis à jour suite à une nouvelle livraison (ajoutez 10 unités de stock).
db.produits.updateOne(
  { nom: "Smartphone XYZ" },
  { $inc: { stock: 10 } }
);
--EXECUTION
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
--Modifier le statut de la commande de Hassan Al-Haddad pour passer de "en cours" à "expédiée"
db.commandes.updateOne({Client:"Hassan Al-Haddad"},{$set:{Statut:"expédiée"}})
--execution
{
  acknowledged: true,
  insertedId: null,
  matchedCount: 1,
  modifiedCount: 1,
  upsertedCount: 0
}
--9. Supprimer un produit qui est épuisé (par exemple, un produit dont le stock est égal à 0).
db.produits.deleteMany({ Stock: 0 })
--exeution
{
  acknowledged: true,
  deletedCount: 0
}
--10. Supprimer une commande annulée.
db.commandes.deleteMany({ Statut: "annulée" })
--11. Trouver tous les produits de la catégorie "Électronique" dont le prix est inférieur à 100.
db.produits.find({
  Categorie: "Électronique",
  Prix: { $lt: 100 }
})
--execution
{
  _id: ObjectId('690e407dc419a4fee7e10d03'),
  Nom: 'Casque audio',
  Categorie: 'Électronique',
  Prix: 49.99,
  Stock: 25
}

--12. Compter le nombre total de commandes passées par chaque client.
db.commandes.aggregate([
  { $group: { _id: "$Client", total: { $sum: 1 } } }
])
