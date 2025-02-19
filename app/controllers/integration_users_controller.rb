class IntegrationUsersController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!
  before_action :set_integration_user, only: %i[ show edit update destroy ]

  # GET /integration_users or /integration_users.json
  def index
    if params[:integration_id]
      @integration_users = IntegrationUser.where(integration_id: params[:integration_id])
    else
      @integration_users = IntegrationUser.all
    end
    app_name = App.find(Integration.find(params[:integration_id]).app_id).name.downcase
    render "integration_users/#{app_name}"
  end

  # GET /integration_users/1 or /integration_users/1.json
  def show
  end

  # GET /integration_users/new
  def new
    @integration_user = IntegrationUser.new
  end

  # GET /integration_users/1/edit
  def edit
  end

  # POST /integration_users or /integration_users.json
  def create
    @integration_user = IntegrationUser.new(integration_user_params)

    respond_to do |format|
      if @integration_user.save
        format.html { redirect_to @integration_user, notice: "Integration user was successfully created." }
        format.json { render :show, status: :created, location: @integration_user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @integration_user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /integration_users/1 or /integration_users/1.json
  def update
    respond_to do |format|
      if @integration_user.update(integration_user_params)
        format.html { redirect_to @integration_user, notice: "Integration user was successfully updated." }
        format.json { render :show, status: :ok, location: @integration_user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @integration_user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /integration_users/1 or /integration_users/1.json
  def destroy
    @integration_user.destroy!

    respond_to do |format|
      format.html { redirect_to integration_users_path, status: :see_other, notice: "Integration user was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_integration_user
      @integration_user = IntegrationUser.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def integration_user_params
      params.fetch(:integration_user, {})
    end
end
