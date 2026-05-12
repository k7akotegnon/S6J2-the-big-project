class User < ApplicationRecord
  # Un utilisateur appartient à une seule ville [7]
  belongs_to :city

  # Un utilisateur peut avoir écrit plusieurs potins [8]
  has_many :gossips

  # Gestion des messages privés (Le défi class_name) :
  # On précise la clé étrangère car le nom de l'association (sent_messages) 
  # est différent du nom du modèle (PrivateMessage) [5]
  has_many :sent_messages, foreign_key: 'sender_id', class_name: "PrivateMessage"
  has_many :received_messages, foreign_key: 'recipient_id', class_name: "PrivateMessage"
  
  # Un utilisateur peut laisser plusieurs commentaires et likes [7, 9]
  has_many :comments
  has_many :likes
end