class IntegrationController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [ :destroy, :create ]
  before_action :set_integration, only: [ :show, :destroy ]

  def index
    @integrations = Integration.all
    render json: @integrations
  end

  def show
    render json: @integration
  end

  def new
    @integration = Integration.new
    render json: @integration
  end

  def create
    @integration = Integration.new(integration_params)
    if @integration.save
      render json: @integration, status: :created, location: @integration
    else
      render json: @integration.errors, status: :bad_request
    end
  end

  def destroy
    @integration.destroy
    head :no_content
  end

  def user_integrations
    app_id = params[:app_id]

    @integrations = Integration.where(app_id: app_id, provisioner_id: current_user.id)

    respond_to do |format|
      format.json { render json: @integrations }
    end
  end

  def integration_users
    integration = Integration.find_by(id: params[:id])
    if integration
      users = IntegrationUser.where(integration_id: integration.id)
      render json: users
    else
      render json: { error: "Integration not found" }, status: :not_found
    end
  end

  private

  def set_integration
    @integration = Integration.find_by(id: params[:id])
    render json: { error: "Integration not found" }, status: :not_found unless @integration
  end

  def integration_params
    params.require(:integration).permit(:label, :app_id, :provisioner_id, :last_refresh_at, :credentials, :workspace_id)
  end
end
