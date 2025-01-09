# frozen_string_literal: true

class TestController < ApplicationController
  def hello
    render plain: "Hello, World!"
  end
end
