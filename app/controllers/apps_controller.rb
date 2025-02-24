class AppsController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_app, only: %i[ show edit update destroy ]

  def index
    if params[:search].present?
      @apps = App.where("name LIKE ? OR integration_type LIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
    else
      @apps = App.all
    end
  end

  def show
  end

  def new
    @app = App.new
  end

  def edit
  end

  def create
    @app = App.new(app_params)

    respond_to do |format|
      if @app.save
        format.html { redirect_to @app, notice: "App was successfully created." }
        format.json { render :show, status: :created, location: @app }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @app.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /apps/1 or /apps/1.json
  def update
    respond_to do |format|
      if @app.update(app_params)
        format.html { redirect_to @app, notice: "App was successfully updated." }
        format.json { render :show, status: :ok, location: @app }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @app.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /apps/1 or /apps/1.json
  def destroy
    @app.destroy!

    respond_to do |format|
      format.html { redirect_to apps_path, status: :see_other, notice: "App was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_app
      @app = App.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def app_params
      params.require(:app).permit(:name, :integration_type)
    end
end
