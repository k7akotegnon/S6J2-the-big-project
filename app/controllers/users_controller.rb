class UsersController < ApplicationController
  def show
    # Récupère un utilisateur spécifique pour afficher son profil [12, 15]
    @user = User.find(params[:id])
  end
end
