#' Apply gg theme func
#'
#' A reusable ggtheme func
#'
#' @export
sy_ggtheme <- function() {
  th <- ggplot2::theme_minimal() +
    ggplot2::theme(
      plot.title = ggplot2::element_text(hjust = 0.5, face = "bold"),
      plot.subtitle = ggplot2::element_text(hjust = 0.5),
      plot.caption = ggplot2::element_text(hjust = 0, size = 8, lineheight = 1.2),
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
    plt <- ggplot2::last_plot()
  }

  for (t in typ) {
    ggplot2::ggsave(
      filename = here::here(paste0(strName, ".", t)),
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
