# ============================================
# Blackjack Expected Payout Calculator
# ============================================

# --- Deck Setup ---
create_deck <- function(num_decks = 6) {
  values <- c(2:10, 10, 10, 10, 11)  # J/Q/K = 10, Ace = 11
  deck <- rep(values, 4 * num_decks)
  return(deck)
}

# --- Hand Value Calculator (handles Ace adjustment) ---
hand_value <- function(hand) {
  total <- sum(hand)
  aces <- sum(hand == 11)
  while (total > 21 && aces > 0) {
    total <- total - 10  # Convert Ace from 11 to 1
    aces <- aces - 1
  }
  return(total)
}

# --- Player Strategy: Basic Strategy (Stand on 17+) ---
player_turn <- function(hand, deck) {
  while (hand_value(hand) < 17) {
    hand <- c(hand, sample(deck, 1))
  }
  return(hand)
}

# --- Dealer Strategy: Stands on hard 17+ ---
dealer_turn <- function(hand, deck) {
  while (hand_value(hand) < 17) {
    hand <- c(hand, sample(deck, 1))
  }
  return(hand)
}

# --- Single Round Simulation ---
play_round <- function(deck, bet = 1) {
  # Deal initial hands
  player <- sample(deck, 2)
  dealer <- sample(deck, 2)
  
  player_val <- hand_value(player)
  dealer_val <- hand_value(dealer)
  
  # Check for Blackjack
  if (player_val == 21 && dealer_val != 21) return(bet * 1.5)   # Blackjack pays 3:2
  if (player_val == 21 && dealer_val == 21) return(0)            # Push
  if (dealer_val == 21) return(-bet)                             # Dealer blackjack
  
  # Player plays
  player <- player_turn(player, deck)
  player_val <- hand_value(player)
  if (player_val > 21) return(-bet)  # Player bust
  
  # Dealer plays
  dealer <- dealer_turn(dealer, deck)
  dealer_val <- hand_value(dealer)
  
  # Determine outcome
  if (dealer_val > 21) return(bet)                  # Dealer bust
  if (player_val > dealer_val) return(bet)          # Player wins
  if (player_val == dealer_val) return(0)           # Push
  return(-bet)                                      # Dealer wins
}

# ============================================
# Run Simulation
# ============================================

set.seed(42)
deck <- create_deck(num_decks = 6)
n_rounds <- 100000
bet <- 1

results <- replicate(n_rounds, play_round(deck, bet))

# --- Results Summary ---
cat("=== Blackjack Expected Payout Analysis ===\n\n")
cat(sprintf("Simulated Rounds:     %d\n", n_rounds))
cat(sprintf("Expected Payout:      $%.4f per $%.0f bet\n", mean(results), bet))
cat(sprintf("House Edge:           %.2f%%\n", -mean(results) * 100))
cat(sprintf("Win Rate:             %.2f%%\n", mean(results > 0) * 100))
cat(sprintf("Loss Rate:            %.2f%%\n", mean(results < 0) * 100))
cat(sprintf("Push Rate:            %.2f%%\n", mean(results == 0) * 100))
cat(sprintf("Total Profit/Loss:    $%.2f over %d rounds\n\n", sum(results), n_rounds))

# --- Payout Frequency Table ---
payout_table <- table(results)
cat("Payout Distribution:\n")
print(payout_table)