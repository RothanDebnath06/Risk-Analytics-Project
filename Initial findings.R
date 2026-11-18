library(ggplot2)

freq <- read.csv("freMTPL2freq.csv")
sev  <- read.csv("freMTPL2sev.csv")

# ---- 1. First look ----
str(freq)
summary(freq)
str(sev)

# ---- 2. Claim frequency ----
table(freq$ClaimNb)                    # how many policies have 0, 1, 2... claims
prop.table(table(freq$ClaimNb))        # same, as proportions

ggplot(freq, aes(x = factor(ClaimNb))) +
  geom_bar() +
  labs(title = "Number of claims per policy",
       x = "Number of claims", y = "Number of policies")

# Log scale so the small bars (2+ claims) are visible
ggplot(freq, aes(x = factor(ClaimNb))) +
  geom_bar() +
  scale_y_log10(labels = scales::comma) +
  labs(title = "Number of claims per policy (log scale)",
       x = "Number of claims", y = "Number of policies (log scale)")

# ---- 3. Exposure ----
summary(freq$Exposure)

ggplot(freq, aes(x = Exposure)) +
  geom_histogram(bins = 50) +
  labs(title = "Policy exposure (years)", x = "Exposure", y = "Count")

# ---- 4. Claim severity ----
summary(sev$ClaimAmount)

# Raw scale: shows a few extreme claims dominate
ggplot(sev, aes(x = ClaimAmount)) +
  geom_histogram(bins = 100) +
  labs(title = "Claim amounts", x = "Claim amount (€)", y = "Number of claims")

# Log scale: shows the shape of typical claims
ggplot(sev, aes(x = log(ClaimAmount))) +
  geom_histogram(bins = 50) +
  labs(title = "Log of claim amounts",
       x = "log(Claim amount)", y = "Number of claims")

# Most common claim amounts (investigating the spike around €1,200)
head(sort(table(sev$ClaimAmount), decreasing = TRUE), 5)

# ---- 5. Mean vs variance of claim counts ----
# If variance > mean, a Poisson model may not be enough
mean(freq$ClaimNb)
var(freq$ClaimNb)