# Blackjack Expected Payout Simulation
A Monte Carlo simulation in R that estimates the expected value of Blackjack across thousands of simulated hands, created by Benjamin Laughton.

# Overview
This project models Blackjack from first principles — card distributions, dealer and player strategy, and payout rules — and uses Monte Carlo simulation to estimate expected payout (house edge) with statistical confidence.

# Approach
Model: simulated deck, dealer rules, and a defined player strategy.
Method: Monte Carlo over thousands of hands, tracking payouts.
Output: expected-value estimate and payout distribution, with convergence as sample size grows.

# Key takeaways
- Over 100,000 simulated rounds the expected payout converges to roughly −$0.055 per $1 bet (a ~5.5% house edge).
- This is higher than real blackjack's ~0.5% because the player here follows a simplified rule (stand on 17+, no doubling/splitting/surrender) and the model treats each draw independently rather than tracking card removal, a deliberate scope choice that keeps the simulation transparent.

# Tech stack
R · Monte Carlo simulation

# Run it
source("blackjack_simulation.R")

# Repo contents
blackjack_simulation.R — simulation engine and analysis

charts/ — payout distribution / EV convergence

