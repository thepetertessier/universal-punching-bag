defmodule UniversalPunchingBagWeb.Router do
  use Phoenix.Router, helpers: false

  get "/", UniversalPunchingBagWeb.PageController, :home
end
