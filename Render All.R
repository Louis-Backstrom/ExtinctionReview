library(quarto)
library(styler)
library(future)

# If running locally, import render_safe(), which wraps quarto_render() in a
# tryCatch() to allow the script to continue if one render fails, and
# notifies progress via ntfy. Otherwise (e.g. if running from GitHub), the
# alternative render_safe function should work - without ntfy integration.
if (file.exists("Render Functions.R")) {
  source("Render Functions.R")
} else if (!exists("render_safe")) {
  render_safe <- function(file) {
    plan(sequential)
    tryCatch(
      {
        quarto_render(file)

        msg <- paste("SUCCESS:", file)
        message(msg)
      },
      error = function(e) {
        msg <- paste("ERROR:", file, "-", e$message)
        message(msg)
      }
    )
    plan(sequential)
  }
}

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


# render_safe("Sensitivity - Prior Lag.qmd")
# render_safe("Sensitivity - Prior Asymptote.qmd")
# render_safe("Sensitivity - Prior Rate.qmd")
# render_safe("Sensitivity - Duration.qmd")
# render_safe("Sensitivity - Sighting Rate.qmd")
# render_safe("Sensitivity - Alpha.qmd")
# render_safe("Sensitivity - Summary.qmd")


# render_safe("Case Studies - Alaotra Grebe.qmd")
# render_safe("Case Studies - Forest Owlet.qmd")
# render_safe("Case Studies - Slender-billed Curlew.qmd")
# render_safe("Case Studies - Prigogine's Greenbul.qmd")
render_safe("Case Studies - Chinese Paddlefish.qmd")
# render_safe("Case Studies - Miss Waldron's Red Colobus.qmd")
render_safe("Case Studies - Summary.qmd")
