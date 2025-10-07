SELECT
	root."Name" AS Наименование,
	(SELECT 
		COUNT(*) 
	FROM 
		Каталог_Номенклатуры AS node
	WHERE
		node."Parent_ID" = root."ID" AND
		node."ID" <> node."Parent_ID") AS Количество_Дочерних_Элементов
FROM
	Каталог_Номенклатуры AS root
