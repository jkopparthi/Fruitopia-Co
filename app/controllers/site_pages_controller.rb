# Public "show" pages for About Us, Contact, etc. Content is edited in ActiveAdmin.
class SitePagesController < ApplicationController
  def show
    @page = SitePage.find_by!(slug: params[:slug])
  end
end
