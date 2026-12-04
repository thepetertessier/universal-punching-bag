import Config

if System.get_env("BAG_LAN") == "1" do
  config :universal_punching_bag, UniversalPunchingBagWeb.Endpoint, http: [ip: {0, 0, 0, 0}]
end
