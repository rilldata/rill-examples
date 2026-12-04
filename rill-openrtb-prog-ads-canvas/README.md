# OpenRTB Programmatic Advertising

This is a demo project designed to illustrate using Rill to analyze programmatic bid logs using the canonical open RTB framework.

If you have added the full Rill Example project, run `rill start` from this directory to get started.

To run this example specifically:

```
git clone https://github.com/rilldata/rill-examples.git
cd rill-examples/rill-openrtb-prog-ads-canvas
rill start
```

Rill will build your project from data sources to dashboard and then launch in a new browser window.

## Overview
This dataset contains a week of sampled programmatic bid stream data in two data sources - Auctions and Bids.

Advertisers, DSPs, SSPs, and Publishers will all recognize the familiar metrics (auctions, bids, wins, bid price, bid floor) and dimensions (domain, device details, app/site, etc). Rill’s was born out of a long history with programmatic data via Metamarkets and is well-suited for this type of analysis. More details on OpenRTB via the IAB: https://iabtechlab.com/standards/openrtb/.

## Data Model
In these datasets, you’ll see:

Auction Data:
  - Illustrative Bid Requests sent to advertisers for programmatic bidding

Bid Data:
  - Illustrative Bid Responses to those requests including bid prices, winning bids, and advertiser information

## Dashboard Details

For Buyers:
  - Manage all campaigns across multiple supply sources
  - View inventory and audience availability to avoid missing key opportunities and to optimize spend

For Sellers:
  - See both direct and indirect channels across your digital assets
  - Quickly slice and dice inventory to find trends and discover revenue opportunities

For Marketplaces/Technology Providers:
  - Troubleshoot campaigns and quickly identify ad server issues
  - Instantly view top-line revenue, volume, eCPM, and other key metrics without pulling complex reports

## Extra Dashboard

An additional dashboard is created with row policies enabled for specific emails. This is used in our embed examples found, [here](https://rill-embedding-example.netlify.app/).

## Feature demo guide

Open the canvas **What's New (v0.90 to v0.92)** (`dashboards/whats_new_canvas.yaml`). Each tab is one feature.

| Feature | Version | Files | How to demo | Caveats |
| --- | --- | --- | --- | --- |
| Custom visualizations | v0.91 beta | `viz/win_rate_heat_grid.yaml`, canvas tab **Custom viz**, `rill.yaml` `custom_components: true` | Open the heat grid of win rate by hour and weekday | Beta. Authoring UI needs the flag. Referenced components still render without it. |
| Canvas Excel export | v0.92 beta | `rill.yaml` `canvas_excel_export: true`, canvas tab **Excel export** | In Rill Cloud, export the canvas to Excel from the UI | Cloud only. Not available from local `rill start`. |
| Custom time grains | v0.92 | `metrics/bids_metrics.yaml`, `metrics/auction_metrics.yaml` `time_grains`, canvas tab **Time grains** | Change the grain selector to 2h, 6h, or 12h on the spend chart | Source parquet is hour-aligned. Sub-hour grains are omitted on purpose. |
| Canvas maps | v0.90 | `models/auction_data_model.sql` `device_state_location`, `metrics/auction_metrics.yaml` geo dim, canvas tab **Maps** | Pan and zoom the US state point map of auction requests | Points use state centroids. Non-US or unknown regions have no point. |
| Fine-grained canvas security | v0.91 | canvas tab **Security**, `rill.yaml` `mock_users` | Use **View as** for admin, partners, and default users | Hiding UI is not a data ACL. Add metrics view security to restrict queries. |
| Table click-to-filter off and column settings | v0.91 | canvas tab **Tables** | Click rows (canvas filters stay put) and note column widths and sort | `click_to_filter: false` is per widget. |
| Report and alert attachments | v0.91 | `reports/weekly_bids_report.yaml`, `alerts/low_win_rate_alert.yaml` | Open the YAML and show `export.attach`. In Cloud, create a similar schedule | Local `rill start` does not send email. Recipient is `demo@example.com` only. |
| Resource status `where_resource` | v0.91+ | `alerts/resource_status_demo.yaml` | Show the `data.resource_status.where_resource` filter | Demo alert only. Will not email locally. |

### Show in UI (default-on, no YAML needed)

- MCP charts in AI chat
- AI chat memory
- AI conversation rename and delete
- Adaptive time grain (default in canvas and explore)
- PNG download of canvas widgets (widget menu)
- Korean locale support where applicable

### Beta notes

- `custom_components` and `canvas_excel_export` are experimental feature flags. Expect UI and YAML details to evolve.
- Keep existing explores and the executive overview canvas unchanged when demoing this project.
