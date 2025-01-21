# frozen_string_literal: true

class AppCatalogsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_app_catalog, only: [ :show, :edit, :update, :destroy ]
  skip_before_action :verify_authenticity_token, only: [ :create ]

  def index
    @app_catalogs = AppCatalog.all
    render json: @app_catalogs
  end

  def show
    @app_catalog = AppCatalog.find(params[:id])
    render json: @app_catalog
  end

  def new
    @app_catalog = AppCatalog.new
    render json: @app_catalog
  end

  def create
    @app_catalog = AppCatalog.new(app_catalog_params)
    if @app_catalog.save
      render json: @app_catalog, status: :created, location: @app_catalog
    else
      render json: @app_catalog.errors, status: :bad_request
    end
  end

  def edit
    render json: @app_catalog
  end

  def update
    if @app_catalog.update(app_catalog_params)
      render json: @app_catalog, status: :ok, location: @app_catalog
    else
      render json: @app_catalog.errors, status: :bad_request
    end
  end

  def destroy
    @app_catalog.destroy
    head :no_content
  end

  private

  def set_app_catalog
    @app_catalog = AppCatalog.find(params[:id])
  end

  def app_catalog_params
    params.require(:app_catalog).permit(:name, :integration_type)
  end
end
