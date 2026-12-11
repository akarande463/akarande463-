class PartiesController < ApplicationController
  before_action :authenticate_user!, only: [:create, :update, :destroy]

  def index
    @list_of_parties = current_user ? current_user.parties.order(created_at: :desc) : Party.none
    render({ :template => "party_templates/index" })
  end

  def show
    @the_party = Party.where(id: params.fetch("path_id")).at(0)
    render({ :template => "party_templates/show" })
  end

  def create
    a_party = Party.new
    a_party.name = params.fetch("name_param")
    a_party.party_type = params.fetch("party_type_param")
    a_party.date = params.fetch("date_param", nil)
    a_party.location = params.fetch("location_param", nil)
    a_party.user = current_user

    if a_party.valid?
      a_party.save
      redirect_to("/parties/#{a_party.id}", notice: "Party was created successfully.")
    else
      redirect_to("/parties", alert: a_party.errors.full_messages.to_sentence)
    end
  end

  def update
    the_party = Party.where(id: params.fetch("path_id")).at(0)
    the_party.name = params.fetch("name_param", the_party.name)
    the_party.party_type = params.fetch("party_type_param", the_party.party_type)
    the_party.date = params.fetch("date_param", the_party.date)
    the_party.location = params.fetch("location_param", the_party.location)
    the_party.vibe = params.fetch("vibe_param", the_party.vibe)

    if the_party.valid?
      the_party.save
      redirect_to("/parties/#{the_party.id}", notice: "Party was updated successfully.")
    else
      redirect_to("/parties/#{the_party.id}", alert: the_party.errors.full_messages.to_sentence)
    end
  end

  def destroy
    the_party = Party.where(id: params.fetch("path_id")).at(0)
    the_party.destroy
    redirect_to("/parties", notice: "Party was deleted successfully.")
  end
end
