class DirectorsController < ApplicationController
  def index
    @directors = Director.all
    @nationalities = Director.distinct.pluck(:nationality)
  end
end
