-- Without this row the API returned the zh name as country_en, so Maldives
-- never matched the GeoJSON and was left unshaded on the map.
insert into country_translations (zh, en) values
  ('馬爾地夫', 'Maldives')
on conflict (zh) do nothing;
