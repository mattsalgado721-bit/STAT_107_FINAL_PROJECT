##An R source code named 00_requirements.R that installs and imports all libraries used in your analysis

if (!require(tidyverse)) {
  install.packages("tidyverse")
  library(tidyverse)
}

if (!require(knitr)) {
  install.packages("knitr")
  library(knitr)
}


