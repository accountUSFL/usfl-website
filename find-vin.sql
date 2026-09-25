select unit_number, vin, unit_type, vendor, location, year_make_model, status
from equipment_units
where vin ilike '%1GRAP0620HK272997%';
