library(lpSolve)

delivery_df <- read.csv("DeliveryScenarios.csv")
last_row <- length(delivery_df$Date)

order_gallons <- 5000

trip_cost <- delivery_df$DieselAndDriverCost[last_row]
trip_hours <- delivery_df$WorkHoursPerDelivery[last_row]
truck_capacity <- delivery_df$TruckCapacityGallons[last_row]
weekly_hours <- delivery_df$AvailableHoursPerWeek[last_row]

reference_gallons <- delivery_df$Gallons[last_row]
purchase_price <- delivery_df$PurchaseCost[last_row] / reference_gallons
selling_price <- delivery_df$ReferenceRevenue[last_row] / reference_gallons

if (order_gallons <= 0) {
  print("Enter more than 0 gallons. DeliveryPlan.csv was not updated.")
} else {
  obj <- c(trip_cost)
  
  con <- matrix(
    c(truck_capacity, trip_hours),
    nrow = 2, byrow = TRUE
  )
  
  dirt <- c(">=", "<=")
  rhs <- c(order_gallons, weekly_hours)
  
  sol <- lp(
    direction = "min",
    objective.in = obj,
    const.mat = con,
    const.dir = dirt,
    const.rhs = rhs,
    all.int = TRUE
  )
  
  if (sol$status == 0) {
    trips <- sol$solution[1]
    work_hours <- trips * trip_hours
    purchase_cost <- order_gallons * purchase_price
    revenue <- order_gallons * selling_price
    delivery_cost <- sol$objval
    considered_cost <- purchase_cost + delivery_cost
    remaining <- revenue - considered_cost
    
    plan <- data.frame(
      OrderGallons = order_gallons,
      Trips = trips,
      WorkHours = round(work_hours, 2),
      GasolinePurchase = round(purchase_cost, 2),
      DieselAndDriverCost = round(delivery_cost, 2),
      ConsideredCost = round(considered_cost, 2),
      ReferenceRevenue = round(revenue, 2),
      RemainingForOtherCosts = round(remaining, 2)
    )
    
    print(plan)
    
    write.table(
      plan,
      file = "DeliveryPlan.csv",
      sep = ",",
      row.names = FALSE
    )
    
    print("Saved: DeliveryPlan.csv")
  } else {
    print("This order doesnt fit in the weekly hours. DeliveryPlan.csv was not updated.")
  }
}

# So now R gives me the trips and the money for my whole order.
# I calculated the gasoline purchase and sale using only the gallons requested.
# Then I took away the gasoline and trip costs to see the money left.
# I used write.table to save this plan as a CSV for Excel.
