class IntegrationsController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_integration, only: %i[ edit update destroy ]

  def edit
  end

  def update
    respond_to do |format|
      if @integration.update(integration_params)
        format.html { redirect_to @integration, notice: "Integration was successfully updated." }
        format.json { render :show, status: :ok, location: @integration }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @integration.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @integration.destroy!

    respond_to do |format|
      # format.html { redirect_to apps_path, status: :see_other, notice: "Integration was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def user_integrations
    @integrations = Integration.where(provisioner_id: current_user.id, app_id: params[:app_id])
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_integration
      @integration = Integration.find(params.expect(:id))
    end

  # Only allow a list of trusted parameters through.
  def integration_params
    params.require(:integration).permit!
    end
end
