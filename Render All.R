library(quarto)
library(styler)

# Import render_safe(), which wraps quarto_render() in a tryCatch() to allow the
# script to continue if one render fails, and notifies progress via ntfy
source("Render Functions.R")

# Style all quarto files before rendering using tidyverse style
style_file(list.files(pattern = ".qmd", recursive = FALSE))


# render_safe("Simulations - A (Extinct).qmd")
# render_safe("Simulations - A (Extant).qmd")
# render_safe("Simulations - A (Comparison).qmd")
# render_safe("Simulations - B (Extinct).qmd")
# render_safe("Simulations - B (Extant).qmd")
# render_safe("Simulations - B (Comparison).qmd")
# render_safe("Simulations - C (Extinct).qmd")
# render_safe("Simulations - C (Extant).qmd")
# render_safe("Simulations - C (Comparison).qmd")
# render_safe("Simulations - D (Extinct).qmd")
# render_safe("Simulations - D (Extant).qmd")
# render_safe("Simulations - D (Comparison).qmd")
# render_safe("Simulations - Summary.qmd")
# 
# 
# render_safe("Sensitivity - Prior Lag.qmd")
render_safe("Sensitivity - Prior Asymptote.qmd")
render_safe("Sensitivity - Prior Rate.qmd")
# render_safe("Sensitivity - Duration.qmd")
# render_safe("Sensitivity - Sighting Rate.qmd")
# render_safe("Sensitivity - Alpha.qmd")
render_safe("Sensitivity - Summary.qmd")
#
#
# render_safe("Case Studies - Alaotra Grebe.qmd")
# render_safe("Case Studies - Forest Owlet.qmd")
# render_safe("Case Studies - Slender-billed Curlew.qmd")
# render_safe("Case Studies - Prigogine's Greenbul.qmd")
# render_safe("Case Studies - Chinese Paddlefish.qmd")
# render_safe("Case Studies - Miss Waldron's Red Colobus.qmd")
# render_safe("Case Studies - Summary.qmd")
