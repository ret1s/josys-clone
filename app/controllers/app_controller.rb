# frozen_string_literal: true

class AppController < ApplicationController
  before_action :authenticate_user!
  before_action :set_app, only: [ :show, :edit, :update, :destroy ]
  skip_before_action :verify_authenticity_token, only: [ :create ]

  def index
    @apps = App.all
    render json: @apps
  end

  def show
    @app = App.find(params[:id])
    render json: @app
  end

  def new
    @app = App.new
    render json: @app
  end

  def create
    @app = App.new(app_params)
    if @app.save
      render json: @app, status: :created, location: @app
    else
      render json: @app.errors, status: :bad_request
    end
  end

  def edit
    render json: @app
  end

  def update
    if @app.update(app_params)
      render json: @app, status: :ok, location: @app
    else
      render json: @app.errors, status: :bad_request
    end
  end

  def destroy
    @app.destroy
    head :no_content
  end

  private

  def set_app
    @app = App.find(params[:id])
  end

  def app_params
    params.require(:app).permit(:name, :integration_type)
  end
end
