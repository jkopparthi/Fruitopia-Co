class CartsController < ApplicationController
  def show
    @lines = cart_lines
  end
end
