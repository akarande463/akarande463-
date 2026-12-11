class GuestsController < ApplicationController
  def index
    @list_of_guests = Guest.order(created_at: :desc)
    render({ :template => "guest_templates/index" })
  end

  def show
    @the_guest = Guest.where(id: params.fetch("path_id")).at(0)
    render({ :template => "guest_templates/show" })
  end

  def create
    a_guest = Guest.new
    a_guest.name = params.fetch("name_param")
    a_guest.rsvp_status = params.fetch("rsvp_status_param", nil)
    a_guest.party_id = params.fetch("party_id_param")

    if a_guest.valid?
      a_guest.save
      session[:guest_ids] ||= {}
      session[:guest_ids][a_guest.party_id.to_s] = a_guest.id
      redirect_to("/parties/#{a_guest.party_id}", notice: "Guest was added successfully. You're checked in as #{a_guest.name}!")
    else
      redirect_to("/parties/#{a_guest.party_id}", alert: a_guest.errors.full_messages.to_sentence)
    end
  end

  def identify
    the_guest = Guest.where(id: params.fetch("path_id")).at(0)
    session[:guest_ids] ||= {}
    session[:guest_ids][the_guest.party_id.to_s] = the_guest.id
    redirect_to("/parties/#{the_guest.party_id}", notice: "You're checked in as #{the_guest.name}!")
  end

  def forget
    party_id = params.fetch("path_id")
    session[:guest_ids]&.delete(party_id.to_s)
    redirect_to("/parties/#{party_id}")
  end

  def update
    the_guest = Guest.where(id: params.fetch("path_id")).at(0)
    the_guest.name = params.fetch("name_param")
    the_guest.rsvp_status = params.fetch("rsvp_status_param")

    if the_guest.valid?
      the_guest.save
      redirect_to("/guests/#{the_guest.id}", notice: "Guest was updated successfully.")
    else
      redirect_to("/guests/#{the_guest.id}", alert: the_guest.errors.full_messages.to_sentence)
    end
  end

  def destroy
    the_guest = Guest.where(id: params.fetch("path_id")).at(0)
    party_id = the_guest.party_id
    the_guest.destroy
    redirect_to("/parties/#{party_id}", notice: "Guest was deleted successfully.")
  end
end
