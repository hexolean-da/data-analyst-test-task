Задание 5
Написать SQL запрос по отчету 2, который выведет клиентов с регионом выдачи онлайн и выданные в 2024 году

select
    client_id,
    SubdivisionName,
    issueDateTimestamp
from report2
where SubdivisionName = 'Онлайн'
    and issueDateTimestamp < '2025-01-01'
    and issueDateTimestamp >= '2024-01-01'


Задание 6
Написать SQL запрос по отчету 2, который выведет три поля: статус, количество клиентов в статусе, сумму выданных займов в статусе

select
    Status,
    count(distinct client_id) as clients_count,
    sum(LoanAmount) as total_loan_amount
from report2
group by Status


Задание 7
Написать SQL запрос, который выведет все поля отчета 1 и отчета 2

select 
    r1.*,
    r2.*
from report1 r1
left join report2 r2 
    on cast(r1.`Номер контракта` as integer) = r2.NumContract
