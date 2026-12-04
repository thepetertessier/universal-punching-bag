defmodule UniversalPunchingBagWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :universal_punching_bag

  plug Plug.Static,
    at: "/",
    from: :universal_punching_bag,
    only: ~w(bag.css bag.js)

  plug UniversalPunchingBagWeb.Router
end
