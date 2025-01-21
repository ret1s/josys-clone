class IntegrationController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [ :destroy ]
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
      render json: @integration.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @integration.destroy
    head :no_content
  end

  private

  def set_integration
    @integration = Integration.find_by(id: params[:id])
    render json: { error: "Integration not found" }, status: :not_found unless @integration
  end

  def integration_params
    params.require(:integration).permit(:label, :app_id, :provisioner_id, :last_refresh_at, :credentials)
  end
end
