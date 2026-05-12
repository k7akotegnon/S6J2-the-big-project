class GossipsController < ApplicationController
  def index
    # On récupère tous les potins pour les afficher dans la vue index.html.erb
    @gossips = Gossip.all
  end

  def show
    # On trouve le potin à afficher grâce à l'id passé dans l'URL
    @gossip = Gossip.find(params[:id])
  end

  def new
    # On prépare une instance vide pour le formulaire
    @gossip = Gossip.new
  end

  def create
    # On récupère les infos saisies via le hash params
    @gossip = Gossip.new(
      title: params[:title], 
      content: params[:content], 
      user: User.find_by(first_name: "Anonymous") # On force l'auteur
    )

    if @gossip.save
      # Succès : on va sur l'accueil avec un message
      flash[:success] = "Potin créé avec succès !"
      redirect_to root_path
    else
      # Échec : on reste sur le formulaire pour afficher les erreurs
      render :new
    end
  end
end
