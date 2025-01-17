class ExampleController < ApplicationController
  def index
    @app_catalogs = AppCatalog.includes(:integrations)
  end
end
