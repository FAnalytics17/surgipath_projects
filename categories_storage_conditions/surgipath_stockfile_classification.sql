-- CREATE VIEW stockfile_001_serial AS

SELECT 
			category,
			product_id,
			description,
			stock_mgt,
			CASE 
				WHEN category = 'analyser' OR category = 'spare parts' THEN 'No' ELSE 'Unclassified'
					END AS lot_mgt,
			/*CASE 
				WHEN category = 'analyser' THEN 'Yes' ELSE 'No'
					END AS serial_mgt,*/
			CASE 
				WHEN category IS NULL OR category NOT LIKE '%reagent%'  
					THEN 'Not reagent'
				WHEN description REGEXP 'calib|(^|[^a-z])cal(s?([^a-z]|$)|set)'
					THEN 'Calibrator'
				WHEN description REGEXP 'control|ctrl|(^|[^a-z])(ctl|cont([^a-z]|$))'
					THEN 'Control'
				WHEN description REGEXP '[0-9] ?(''?t([^a-z0-9]|$)|(''s )?tests?)'
					THEN 'Kit' ELSE 'Unclassified'
					END AS reagent_subset,
			hazard_id,
			CASE 
				WHEN product_id IN ('110718','110611') THEN 'Cold room'
				WHEN category = 'analyser' 
				  OR category = 'spare parts'
                  OR category =  'consumable' THEN 'Ambient'
				ELSE 'Unclassified'
			END AS storage_condition

FROM surgipath_stockfile
-- WHERE storage_condition = 'unclassified' 
-- WHERE product_id = '110611';
