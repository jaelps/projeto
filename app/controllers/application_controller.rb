class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  require 'csv'

  class UploadsController < ApplicationController
    def index
    end

    def create
      file = params[:file]

      if file.nil?
        redirect_to root_path, alert: 'Please select a CSV file to upload.'
        return
      end
      total = 0

      CSV.foreach(file.path, col_sep:"\t", headers: true) do |row|
        purchaser = Purchaser.find_or_create_by(name: row['0'])

        merchant = Merchant.find_or_create_by(name: row['5'],
        address: row['4'])

        item = Item.find_or_create_by(name: row['1'],price: row['2'], merchant: merchant)
        purchaser = 
        Purchase.create(purchaser: purchaser, item: item, purchase_count: row[3]
        )
      end
      total += row[2].to_f * row[3].to_i

    end
    total 
  end
end
