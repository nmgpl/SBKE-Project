CREATE PLUGGABLE DATABASE PDB_Bobis_1 
    ADMIN USER admin IDENTIFIED BY admin 
    ROLES = (DBA) 
    FILE_NAME_CONVERT = (
        '/opt/oracle/oradata/XE/pdbseed',
        '/opt/oracle/oradata/XE/PDB_Bobis_1'
    );

CREATE PLUGGABLE DATABASE PDB_Perkolup_2 
    ADMIN USER admin IDENTIFIED BY admin 
    ROLES = (DBA) 
    FILE_NAME_CONVERT = (
        '/opt/oracle/oradata/XE/pdbseed',
        '/opt/oracle/oradata/XE/PDB_Perkolup_2'
    );

CREATE PLUGGABLE DATABASE PDB_Bobis_3 
    ADMIN USER admin IDENTIFIED BY admin 
    ROLES = (DBA) 
    FILE_NAME_CONVERT = (
        '/opt/oracle/oradata/XE/pdbseed',
        '/opt/oracle/oradata/XE/PDB_Bobis_3'
    );