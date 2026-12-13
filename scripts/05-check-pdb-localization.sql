ALTER SESSION SET CONTAINER = PBP_Bobis_1;
SELECT name, value
FROM v$system_parameter
WHERE name IN ('nls_language', 'nls_territory')
ORDER BY name;

ALTER SESSION SET CONTAINER = PBP_Perkolup_2;
SELECT name, value
FROM v$system_parameter
WHERE name IN ('nls_language', 'nls_territory')
ORDER BY name;

ALTER SESSION SET CONTAINER = PBP_Bobis_3;
SELECT name, value
FROM v$system_parameter
WHERE name IN ('nls_language', 'nls_territory')
ORDER BY name;