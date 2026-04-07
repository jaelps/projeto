class IndexController < ApplicationController
  def index
  end

  def create
    file = params[:file]

    if file.nil?
      redirect_to root_path, alert: 'Please select a CSV file to upload.'
      return
    end
    total = FileImport.call(file)

    render :index

  end
end
