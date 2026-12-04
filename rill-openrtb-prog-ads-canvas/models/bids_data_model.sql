-- Model SQL
-- Reference documentation: https://docs.rilldata.com/reference/project-files/models
-- @materialize: true

select
  *,
  lpad(cast(extract('hour' from __time) as varchar), 2, '0') as hour_of_day,
  dayname(__time) as day_of_week
from bids_data_raw
