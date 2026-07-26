Viewing the entire dataset

select * from exchange_rates;

Viewing the column of the base currency, currency code for exchange rate that is between 1 and 2.5 

Select base_currency, currency_code, exchange_rate
from exchange_rates
where exchange_rate between 1 AND 2.5;

Viewing the column of the base currency, currency code and the maximum value in the exhange rate thst is sort using the currency code column from highest to lowest

select base_currency, currency_code, Max(exchange_rate)
from exchange_rates
group by base_currency, currency_code
order by currency_code DESC;

Viewing the column of the base currency, currency code and exchange rate for exchange rate that is greater than 50

select base_currency, currency_code, exchange_rate
from exchange_rates
where exchange_rate > 50;

Viewing the column of the base currency and exchange rate for a new column calculated by dividing the exchange rate by 3

select base_currency, exchange_rate, exchange_rate/3 As new_rate
from exchange_rates;

Viewing the column of the base currency, currency code and exchange rate for the first 3 highest exchange rate

select base_currency, currency_code, exchange_rate
from exchange_rates
order by exchange_rate DESC
limit 3;

Viewing the column of the base currency, currency code and the sum value in the exchange rate

select base_currency, currency_code, Sum(exchange_rate)
from exchange_rates
group by base_currency, currency_code;

Viewing the total sum of all the exchange rate values

select Sum(exchange_rate) As total_sum
from exchange_rates;