class ExampleController < ApplicationController
  def index
    @apps = App.includes(:integrations)
  end
end
