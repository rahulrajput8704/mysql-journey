# MySQL - Stored Procedure Notes

## 1. Stored Procedure kya hai?
Lambi query ko ek naam de dena.
Ek baar banao, baar-baar CALL karke use karo.

Example: Roz `SELECT * FROM students;` likhne ke bajaye
procedure banao `sab_dikhao` aur bas `CALL sab_dikhao();` karo.

## 2. Basic Syntax
```sql
CREATE PROCEDURE procedure_naam(IN input_naam TYPE)
kaam_wali_query;