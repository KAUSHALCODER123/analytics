alias Plausible.Stats.Query
alias Plausible.Stats.SQL.QueryBuilder

site = %Plausible.Site{id: 1, domain: "example.com", timezone: "UTC"}
query = %Query{
  site_id: 1,
  filters: [[:is, "event:page", ["/en/welcome.html"]]],
  metrics: [:visitors, :visits, :pageviews, :bounce_rate, :time_on_page],
  period: "30d",
  date: ~D[2024-01-01],
  timezone: "UTC"
}

IO.puts "--- TOP STATS QUERY ---"
{table_type, q, ecto_query} = List.first(QueryBuilder.build(query, site))
# Since we joined them, let's see the final SQL
sql = Ecto.Adapters.ClickHouse.to_sql(:all, ecto_query)
IO.inspect sql
