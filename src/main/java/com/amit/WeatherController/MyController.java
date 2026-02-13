package com.amit.WeatherController;


import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.client.RestTemplate;

@Controller
public class MyController {

	@GetMapping("/home")
	public String homePage() {
		System.out.println("home /url");
		return "home.jsp";
	}
	
	 
	 @GetMapping("/weather")
	 @ResponseBody
	 public String getWeather(@RequestParam("location") String location) {

	     String apiKey = "2ad0298f55e74fbd8e2181421253003";

	     String url = "https://api.weatherapi.com/v1/current.json?key="
	             + apiKey + "&q=" + location + "&aqi=yes";

	     RestTemplate restTemplate = new RestTemplate();

	     return restTemplate.getForObject(url, String.class);
	 }

	
	

}
