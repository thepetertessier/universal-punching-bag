defmodule UniversalPunchingBag.MixProject do
  use Mix.Project

  def project do
    [
      app: :universal_punching_bag,
      version: "0.1.0",
      elixir: "~> 1.15",
      deps: [{:phoenix, "~> 1.8.0"}, {:bandit, "~> 1.5"}]
    ]
  end

  def application do
    [extra_applications: [:logger], mod: {UniversalPunchingBag.Application, []}]
  end
end
