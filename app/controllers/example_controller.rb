class ExampleController < ApplicationController
  def index
    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end
end
