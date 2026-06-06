class HomesController < ApplicationController
    def top
    redirect_to tweets_path if user_signed_in?
    end  
end
