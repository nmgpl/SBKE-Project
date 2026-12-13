SELECT c.name AS container_name,
       u.con_id,
       u.username,
       u.common,
       u.default_tablespace,
       u.account_status
FROM cdb_users u
JOIN v$containers c ON u.con_id = c.con_id
WHERE u.username IN (
    'USER_1_179454', 
    'USER_2_179583', 
    'USER_3_179454', 
    'C##WSPOLNY_1_179454', 
    'C##WSPOLNY_2_179583'
    )
ORDER BY c.name, u.username;