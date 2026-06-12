class ContractsController < ApplicationController


  def index
    @contracts = Contract.includes(:client).order(signed_on: :desc)
  end

  def show
    @contract = Contract.find(params[:id])
  end
end
