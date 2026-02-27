library(ggplot2)
library(here)

#' Apply gg theme func
#'
#' A reusable ggtheme func
#'
#' @export
sy_ggtheme <- function(lw = 0.25, ts = 10, set_global = TRUE) {
  th <- theme_minimal() +
    theme(
      plot.title = element_text(hjust = 0.5, face = "bold"),
      plot.subtitle = element_text(hjust = 0.5),
      plot.caption = element_text(hjust = 0, size = 8, lineheight = 1.2),
      legend.position = "bottom"
    )

  th
}
#' Apply gg save func
#'
#' A reusable ggsave func
#'
#' @export
sy_ggsave <- function(plt, strName, cmW, cmH, dpi = 500, typ = c("svg", "pdf", "png")) {
  if (missing(plt)) {
    plt <- last_plot()
  }

  for (t in typ) {
    ggsave(
      filename = here(paste0(strName, ".", t)),
      plot = plt,
      device = t,
      scale = 1,
      width = cmW,
      height = cmH,
      units = "cm",
      dpi = dpi,
      bg = "transparent"
    )
  }
}
