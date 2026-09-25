-- Add Penske Las Vegas North day-cab units 551096, 386756, 186322 with VINs
-- (from cab cards / rental agreements). Skips any unit that already exists.
-- Rates from rental agreements: 551096 = $700/wk; 386756 & 186322 = $1,210/wk; all $0.21/mi.
-- License expiration and fee-line total are left blank/0 -- fill in from cab card / next receipt.
insert into equipment_units
  (unit_number, unit_type, vendor, year_make_model, vin, plate_state, location,
   weekly_base_rate, included_miles, per_mile_rate, environmental_fee, status)
select v.* from (values
  ('551096', 'day_cab_truck', 'Penske', '2024 Freightliner', '3AKJHLDV1RSUY9778', '3443935 (IN)', 'Las Vegas North', 700.00,  0, 0.21, 0, 'active'),
  ('386756', 'day_cab_truck', 'Penske', '2022 Volvo',        '4V4NC9EH1NN289694', '3171203 (IN)', 'Las Vegas North', 1210.00, 0, 0.21, 0, 'active'),
  ('186322', 'day_cab_truck', 'Penske', '2023 Freightliner', '3AKJHLDV1PSNU7496', '3329906 (IN)', 'Las Vegas North', 1210.00, 0, 0.21, 0, 'active')
) as v(unit_number, unit_type, vendor, year_make_model, vin, plate_state, location,
       weekly_base_rate, included_miles, per_mile_rate, environmental_fee, status)
where not exists (select 1 from equipment_units u where u.unit_number = v.unit_number);

-- If any of them already existed, just make sure the VIN is saved.
update equipment_units set vin = '3AKJHLDV1RSUY9778' where unit_number = '551096' and (vin is null or trim(vin) = '');
update equipment_units set vin = '4V4NC9EH1NN289694' where unit_number = '386756' and (vin is null or trim(vin) = '');
update equipment_units set vin = '3AKJHLDV1PSNU7496' where unit_number = '186322' and (vin is null or trim(vin) = '');

notify pgrst, 'reload schema';

select unit_number, vin, year_make_model, plate_state, location from equipment_units
where unit_number in ('551096','386756','186322');
