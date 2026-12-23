-- Daily average PM2.5 per city
SELECT city, DATE(time) AS day, ROUND(AVG(pm2_5), 1) AS avg_pm25
FROM `weather-bq.weather_tn.hourly_measurements`
GROUP BY city, day
ORDER BY day, city;

-- Daily average temperature per city
SELECT city, DATE(time) AS day, ROUND(AVG(temperature_2m), 1) AS avg_temp
FROM `weather-bq.weather_tn.hourly_measurements`
GROUP BY city, day
ORDER BY day, city;
