<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Weather App</title>
<style>
body {
	font-family: Arial, sans-serif;
	text-align: center;
	background: linear-gradient(to right, #6dd5ed, #2193b0);
	padding: 20px;
	color: white;
}

.container {
	max-width: 400px;
	margin: auto;
	background: rgba(255, 255, 255, 0.2);
	padding: 20px;
	border-radius: 15px;
	box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.3);
	backdrop-filter: blur(10px);
	border: 3px solid;
	border-image: linear-gradient(to right, #ff9800, #e91e63) 1;
}

input {
	width: 80%;
	padding: 12px;
	margin: 10px 0;
	border-radius: 25px;
	border: 2px solid #ff9800;
	text-align: center;
	outline: none;
	transition: 0.3s;
}

input:focus {
	border-color: #e91e63;
	box-shadow: 0 0 10px #e91e63;
}

button {
	padding: 12px 20px;
	background: linear-gradient(to right, #ff9800, #e91e63);
	color: white;
	border: none;
	cursor: pointer;
	border-radius: 25px;
	transition: transform 0.3s, box-shadow 0.3s;
}

button:hover {
	transform: scale(1.1);
	box-shadow: 0 0 15px rgba(255, 152, 0, 0.6);
}

#result {
	margin-top: 20px;
	font-size: 18px;
	background: rgba(255, 255, 255, 0.3);
	padding: 15px;
	border-radius: 10px;
	box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
	animation: fadeIn 0.5s ease-in-out;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}
}
</style>
</head>
<body>
	<div class="container">
		<h2>🌤️ Weather App</h2>
		<input type="text" id="location" placeholder="Enter Location">
		<button onclick="getWeather()">Get Weather</button>
		<div id="result"></div>
	</div>

	<script>
function getWeather() {

    let location = document.getElementById('location').value.trim();

    if (!location) {
        document.getElementById('result').innerHTML =
            "⚠️ Please enter a location.";
        return;
    }

    let url = "weather?location=" + encodeURIComponent(location);

    fetch(url)
        .then(response => {
            if (!response.ok) {
                throw new Error("Request failed");
            }
            return response.json();
        })
        .then(data => {

            if (data.error) {
                document.getElementById('result').innerHTML =
                    "❌ " + data.error.message;
                return;
            }

            let temp = data.current.temp_c;
            let city = data.location.name;
            let country = data.location.country;
            let condition = data.current.condition.text;
            let icon = data.current.condition.icon;

            document.getElementById('result').innerHTML =
                "<h3>" + city + ", " + country + "</h3>" +
                "<img src='https:" + icon + "' alt='Weather Icon'><br>" +
                "<strong>Condition:</strong> " + condition + "<br>" +
                "<strong>Temperature:</strong> " + temp + "°C";
        })
        .catch(error => {
            document.getElementById('result').innerHTML =
                "❌ Error fetching data.";
            console.error(error);
        });
}
</script>


</body>
</html>