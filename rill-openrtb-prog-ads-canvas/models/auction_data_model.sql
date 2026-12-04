-- Model SQL
-- Reference documentation: https://docs.rilldata.com/reference/project-files/models
-- @materialize: true
-- Adds device_state / device_country from device_region, plus a geo point for US state centroids.

with base as (
  select
    * exclude (device_region),
    case when device_region ilike '%/%' then split(device_region, '/')[2] else 'Unknown' end as device_state,
    case when device_region ilike '%/%' then split(device_region, '/')[1] else 'Unknown' end as device_country
  from auction_data_raw
),
centroids as (
  select * from (values
    ('AL', -86.9023, 32.3182),
    ('AK', -152.4044, 61.3707),
    ('AZ', -111.4312, 33.7298),
    ('AR', -92.3731, 34.9697),
    ('CA', -119.6816, 36.1162),
    ('CO', -105.3111, 39.0598),
    ('CT', -72.7554, 41.5978),
    ('DE', -75.5071, 39.3185),
    ('FL', -81.6868, 27.7663),
    ('GA', -83.6431, 33.0406),
    ('HI', -157.4983, 21.0943),
    ('ID', -114.4788, 44.2405),
    ('IL', -88.9861, 40.3495),
    ('IN', -86.2583, 39.8494),
    ('IA', -93.2105, 42.0115),
    ('KS', -96.7265, 38.5266),
    ('KY', -84.6701, 37.6681),
    ('LA', -91.8678, 31.1695),
    ('ME', -69.3819, 44.3235),
    ('MD', -76.8021, 39.0639),
    ('MA', -71.5301, 42.2302),
    ('MI', -84.5361, 43.3266),
    ('MN', -93.9002, 45.6945),
    ('MS', -89.6787, 32.7416),
    ('MO', -92.2884, 38.4561),
    ('MT', -110.4544, 46.9219),
    ('NE', -98.2681, 41.1254),
    ('NV', -117.0554, 38.3135),
    ('NH', -71.5636, 43.4525),
    ('NJ', -74.5210, 40.2989),
    ('NM', -106.2485, 34.8405),
    ('NY', -74.9481, 42.1657),
    ('NC', -79.8064, 35.6301),
    ('ND', -99.7840, 47.5289),
    ('OH', -82.7649, 40.3888),
    ('OK', -96.9289, 35.5653),
    ('OR', -122.0709, 44.5720),
    ('PA', -77.2098, 40.5908),
    ('RI', -71.5118, 41.6809),
    ('SC', -80.9066, 33.8569),
    ('SD', -99.9018, 44.2998),
    ('TN', -86.6923, 35.7478),
    ('TX', -97.5635, 31.0545),
    ('UT', -111.8624, 40.1500),
    ('VT', -72.7107, 44.0459),
    ('VA', -78.1694, 37.7693),
    ('WA', -121.4905, 47.4009),
    ('WV', -80.9696, 38.4912),
    ('WI', -89.6165, 44.2685),
    ('WY', -107.3025, 42.7559),
    ('DC', -77.0262, 38.9072)
  ) as t(state_code, lon, lat)
)
select
  b.*,
  case
    when c.state_code is not null then st_asgeojson(st_point(c.lon, c.lat))::varchar
    else null
  end as device_state_location
from base b
left join centroids c on b.device_state = c.state_code
