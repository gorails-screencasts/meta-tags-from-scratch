class MainController < ApplicationController
  allow_unauthenticated_access

  def index
    #Current.meta_tags.assign_attributes(title: "Homepage", description: "Homepage description")
    Current.meta_tags.assign_from(User.new)
  end

  def about
  end
end
