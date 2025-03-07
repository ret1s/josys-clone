class EmployeesController < ApplicationController
  def index
    @employees = Employee.where(organization_id: current_user.organization_id)
  end

  def new
    @employee = Employee.new
  end

  def create
    if Employee.find_by(email: params[:employee][:email]).present?
      redirect_to apps_path, notice: "Employee already exists!"
      return
    end
    @employee = Employee.new(employee_params)
    if params[:employee][:user_id].present?
      if params[:employee][:email] != User.find(params[:employee][:user_id]).email
        redirect_to apps_path, notice: "User ID does not match email!"
        return
      end
    end
    if @employee.save
      redirect_to apps_path, notice: "Employee created successfully!"
    else
      redirect_to apps_path, notice: "Employee could not be created!"
    end
  end

  def integration_accounts
    @integration_user = IntegrationUser.where(employee_id: params[:id])
  end

  def edit
    @employee = Employee.find(params[:id])
  end

  def update
    @employee = Employee.find(params[:id])
    user_email = User.find(params[:employee][:user_id]).email
    if user_email == @employee.email
      if @employee.update(user_id: params[:employee][:user_id])
        redirect_to employees_path
      else
        render :edit, status: :unprocessable_entity
      end
    else
      redirect_to edit_employee_path(@employee), notice: "Email of this employee does not match email of the chosen admin account!"
    end
  end

  def destroy
    @employee = Employee.find(params[:id])
    @employee.destroy!

    respond_to do |format|
      format.json { head :no_content }
    end
  end

  private

  def employee_params
    params.require(:employee).permit(:email, :organization_id, :user_id)
  end
end
