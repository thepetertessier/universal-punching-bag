import Config

config :universal_punching_bag, UniversalPunchingBagWeb.Endpoint,
  adapter: Bandit.PhoenixAdapter,
  http: [ip: {127, 0, 0, 1}, port: 4000],
  render_errors: [formats: [txt: UniversalPunchingBagWeb.ErrorText], layout: false]
