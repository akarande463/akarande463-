class ItemsController < ApplicationController
  def index
    @list_of_items = Item.order(created_at: :desc)
    render({ :template => "item_templates/index" })
  end

  def show
    @the_item = Item.where(id: params.fetch("path_id")).at(0)
    render({ :template => "item_templates/show" })
  end

  def create
    an_item = Item.new
    an_item.name = params.fetch("name_param")
    an_item.category = params.fetch("category_param")
    an_item.party_id = params.fetch("party_id_param")

    if an_item.valid?
      an_item.save
      redirect_to("/parties/#{an_item.party_id}", notice: "Item was added successfully.")
    else
      redirect_to("/parties/#{an_item.party_id}", alert: an_item.errors.full_messages.to_sentence)
    end
  end

  def update
    the_item = Item.where(id: params.fetch("path_id")).at(0)
    the_item.name = params.fetch("name_param")
    the_item.category = params.fetch("category_param")

    if the_item.valid?
      the_item.save
      redirect_to("/items/#{the_item.id}", notice: "Item was updated successfully.")
    else
      redirect_to("/items/#{the_item.id}", alert: the_item.errors.full_messages.to_sentence)
    end
  end

  def destroy
    the_item = Item.where(id: params.fetch("path_id")).at(0)
    party_id = the_item.party_id
    the_item.destroy
    redirect_to("/parties/#{party_id}", notice: "Item was deleted successfully.")
  end

  def claim
    the_item = Item.where(id: params.fetch("path_id")).at(0)
    guest_id = session.dig(:guest_ids, the_item.party_id.to_s)

    if guest_id.nil?
      redirect_to("/parties/#{the_item.party_id}", alert: "Pick who you are first, then claim an item!")
    elsif the_item.claimed?
      redirect_to("/parties/#{the_item.party_id}", alert: "Someone already grabbed that one!")
    else
      the_item.guest_id = guest_id
      the_item.save
      redirect_to("/parties/#{the_item.party_id}", notice: "Added to your list!")
    end
  end

  def release
    the_item = Item.where(id: params.fetch("path_id")).at(0)
    the_item.guest_id = nil
    the_item.save
    redirect_to("/parties/#{the_item.party_id}", notice: "Released back to the list.")
  end
end
