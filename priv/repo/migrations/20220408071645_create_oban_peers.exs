defmodule Plausible.Repo.Migrations.CreateObanPeers do
  use Ecto.Migration

  def up, do: Oban.Migrations.up(version: 11, prefix: oban_prefix())
  def down, do: Oban.Migrations.down(version: 11, prefix: oban_prefix())

  defp oban_prefix do
    Application.get_env(:plausible, Oban)[:prefix] || "public"
  end
end
