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
style_file(list.files(pattern = ".qmd"))

# Update dodo to latest version
sha <- system2(
  "git", 
  c("ls-remote", "https://github.com/Louis-Backstrom/dodo.git", "HEAD"), 
  stdout = TRUE
)
if (
  !requireNamespace("dodo", quietly = TRUE) || 
  !identical(
    packageDescription("dodo", fields = "RemoteSha"), sub("\\s.*", "", sha)
  )
) {
  renv::install("Louis-Backstrom/dodo")
}
renv::snapshot()


# render_safe("Illustrative Figure.qmd")


# render_safe("A - Extinct.qmd")
# render_safe("A - Extant.qmd")
# render_safe("A - Comparison.qmd")


render_safe("B - Extinct.qmd")
# render_safe("B - Extant.qmd")
render_safe("B - Comparison.qmd")


# render_safe("C1 - Extinct.qmd")
# render_safe("C1 - Extant.qmd")
# render_safe("C1 - Comparison.qmd")
# render_safe("C2 - Extinct.qmd")
# render_safe("C2 - Extant.qmd")
# render_safe("C2 - Comparison.qmd")
# render_safe("C3 - Extinct.qmd")
# render_safe("C3 - Extant.qmd")
# render_safe("C3 - Comparison.qmd")
# render_safe("C - Comparison.qmd")


# render_safe("D1 - Extinct.qmd")
# render_safe("D1 - Extant.qmd")
# render_safe("D1 - Comparison.qmd")
# render_safe("D2 - Extinct.qmd")
# render_safe("D2 - Extant.qmd")
# render_safe("D2 - Comparison.qmd")
# render_safe("D3 - Extinct.qmd")
# render_safe("D3 - Extant.qmd")
# render_safe("D3 - Comparison.qmd")
# render_safe("D - Comparison.qmd")


# render_safe("Example - Alaotra Grebe.qmd")
# render_safe("Example - Forest Owlet.qmd")
# render_safe("Example - Slender-billed Curlew.qmd")
# render_safe("Examples - Comparison.qmd")