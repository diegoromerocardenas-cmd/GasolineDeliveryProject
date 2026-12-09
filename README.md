# GasolineDeliveryProject

Gasoline delivery planning with Python, R and Excel

Gasoline Delivery Cost and Profit Calculator

Diego Romero — ISE325 Final Project

Purpose of my project

When I lived in Peru, I had the opportunity to work with a friend of my family who had a gasoline delivery business. I became very interested in this area. Since then, I have wanted to learn more about this business and how I could do something similar in the United States, especially in New England.

So I used this project as a reason to investigate more about it. My purpose is to estimate the cost of a gasoline delivery and understand how a company can know how many trips it needs to complete an order. I also wanted to see how the company could organize this information with limited resources, like truck capacity and available work hours.

For my example, I selected a route from Chelsea, in the Boston area, to Chatham, Massachusetts.

Programs I used

During this course, we worked with different programs. I found them useful for processing and organizing information, but I also wanted to connect them to solve a problem.

I used:

•	Python, with pandas and Matplotlib, to read my tables, study weekly diesel prices and calculate the cost of one delivery.

•	R, with lpSolve, to plan how many trips my whole order needs within the available hours.

•	Excel, with a VBA macro, to load the latest plan and save it in a history using the Save Delivery button.

The connection works in this order:

Python → DeliveryScenarios.csv → R → DeliveryPlan.csv → Excel

Files needed

\-	Diego\_GasolineProject\_Final.ipynb

\-	Diego\_DeliveryOptimization.R

\-	Diego\_DeliveryCalculator.xlsm

\-	DeliveryResults.csv

\-	DeliveryScenarios.csv

\-	DeliveryPlan.csv

The project needs Python with pandas and Matplotlib, R with lpSolve, and desktop Excel on Windows with macros enabled. The file names and the folder Datos reales need to stay the same because the code uses those names.

How to run the project

1\. Open the project folder in VS Code.

2\. Open the final Python notebook, select the Python kernel and click Run All.

3\. Python creates DeliveryResults.csv and DeliveryScenarios.csv.

4\. Open the R script. Select Session → Set Working Directory → To Source File Location.

5\. Change order gallons to the amount of the order. Select the R code and click Run.

6\. Check that R shows Saved: DeliveryPlan.csv.

7\. Open Diego\_DeliveryCalculator.xlsm and click Save Delivery once.

The button reads the latest plan, updates the Plan sheet, adds a row in History and saves the Excel file. I have to say that It is important to keep DeliveryPlan.csv closed in Excel when running R because the  button opens and closes that CSV automatically.

If R says the file was not updated, I should not save it as a new plan. The CSV still contains the previous successful result.

Inputs and main calculations

I selected public information, put it together in Excel tables and saved the tables as CSV files. Then I used them in the programs, and the weekly diesel price is important because diesel is what the truck uses to move the gasoline. The gasoline purchase price is what I use as a reference for buying the product from a wholesaler. The selling reference is a price that a supplier offered to Chatham. I use it as a reference for what my future business could charge a customer.

Other important inputs are the truck capacity, route, work time and driver pay.

Input	Value used

Truck capacity	2,500 gallons

Round-trip distance	256 miles

Fuel-use reference	5 miles per gallon of diesel

Driver pay	$30.78 per hour

Extra time per delivery	1 hour

Available work hours	40 hours per week

Gasoline purchase reference	$2.5094 per gallon

Gasoline selling reference	$3.5334 per gallon



The extra hour is my estimate for waiting and getting ready. The 40 hours are my weekly planning budget. The 5 MPG value comes from another fuel delivery truck. I use it as a reference, not as a measured result for this exact truck and route. Some operating-time references also come from other businesses. For the selected route, I use $0 in tolls because it avoids the toll facilities checked. I also assume the customer has enough available tank space for each delivery.

The main calculations are:

Truck diesel cost = round-trip miles / MPG × diesel price

Work hours = driving, terminal and customer minutes / 60  + one extra hour

Driver pay = work hours × hourly pay

Delivery expense = truck diesel cost + driver pay

Gasoline purchase = ordered gallons × purchase reference

Reference revenue = ordered gallons × selling reference

Remaining money = reference revenue - gasoline purchase - delivery expense

Python prepares the cost for one delivery. R uses that trip cost to minimize the diesel and driver expense for the whole order.

R checks two limits:

Truck capacity × trips >= ordered gallons

Work hours per trip × trips <= available weekly hours

Trips are whole numbers. For example, if an order needs more than one truckload, the model adds another whole trip. The purchase and sale calculations use only the gallons requested. A 3,000-gallon order needs two trips, but I still calculate the purchase and sale for 3,000 gallons.

Results and findings

For an example order of 5,000 gallons, using the references in my project:

Result	Value

Result	Value

Trips	2

Work hours	13.48

Gasoline purchase	$12,547.00 

Diesel and driver expense	$1,015.85 

Considered cost	$13,562.85 

Reference revenue	$17,667.00 

Remaining for other costs	$4,104.15 



One thing I noticed is that diesel prices can change the delivery cost even when I use the same route. I also noticed that a partially loaded last trip still has a trip expense in this model. This makes the amount delivered important when calculating the cost per gallon.

The available hours are another limit. An order of 25,000 gallons would need ten trips and about 67.41 hours. So this order cannot fit within my 40-hour weekly budget. To keep the project simple, I did not include all business expenses, like insurance, maintenance, equipment and overhead. The remaining money still has to cover those expenses. It is not full net profit.

The price files are saved references, not live prices. The purchase and selling references also come from different sources and dates, so these results are planning estimates.

Challenges I had

•	One problem was that R could not find the Python results. I checked the file location and selected the project folder as the working directory.

•	Another problem happened when R tried to save DeliveryPlan.csv while I had it open in Excel. R showed Permission denied. I closed the CSV and ran the code again.

•	At first, the Excel button also saved the old values already in Plan. With AI help, I changed the macro so it reads the latest CSV before saving a new history row.

How I worked and AI help

I used the documents and examples from class as my starting point. I followed the professor’s examples for importing tables, making graphs, using optimization and saving information with an Excel button. I chose the topic, prepared the tables, entered the code into my files, ran the programs and tested different orders.



I also used IA to help organize the project, find public sources, explain commands and correct errors. The help included writing and adapting parts of the code, especially additional functions beyond the class examples. For example, AI helped me adapt the model to whole trips and connect the R CSV to the Excel button automatically.

Examples of questions I used, translated into English:

•	When I run this code, I get an error. Help me find what is wrong.

•	Help me organize this code so it is easier to read and understand.

•	Give me the code to update Save Delivery so it loads the latest R plan and saves it automatically in Excel.

Sources

Barnstable County. (2026). \[Contract for services: Terms and conditions (Contract No. BC-26-8119)](Datos%20reales/BC-26-8119\_Gasoline-Diesel\_Sprague\_SCD.pdf) \[Gasoline and diesel supply contract].

Global Partners LP. (n.d.). Global Chelsea Eastern Ave.

Google. (n.d.). \[Driving directions from Chelsea to Chatham, Massachusetts, via Woburn]. Google Maps. Retrieved December 8, 2026, from the selected route.

Greenergy. (n.d.). Service quality KPIs. Retrieved December 8, 2026.

Massachusetts Clean Cities. (2013, January). 2012 transportation technology deployment report: Massachusetts Clean Cities.

Massachusetts Department of Transportation. (n.d.-a). Hazardous material route designation. Mass.gov.

Massachusetts Department of Transportation. (n.d.-b). Toll calculator. EZDriveMA. Retrieved December 8, 2026.

McDaniel, J. (2026, December 2). Report: Tanker productivity trails surging fuel demand. Bulk Transporter.

National Center for ONET Development. (n.d.). Massachusetts wages: 53-3032.00—Heavy and tractor-trailer truck drivers. ONET OnLine. Retrieved December 8, 2026.

Oilmens Truck Tanks. (n.d.). Fuel trucks delivered.

OPIS. (2026, November 23). \[Oil price daily](Datos%20reales/OPIS-Daily-Oil-Price---11-23-26.pdf).

U.S. Energy Information Administration. (n.d.). New England (PADD 1A) gasoline and diesel retail prices \[Data set]. Retrieved December 8, 2026.



