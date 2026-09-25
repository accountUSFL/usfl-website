-- Unit 124280 is no longer on our Penske agreement. Mark inactive (keeps its transaction history).
update equipment_units set status = 'inactive' where unit_number = '124280';
notify pgrst, 'reload schema';
select unit_number, status from equipment_units where unit_number = '124280';
