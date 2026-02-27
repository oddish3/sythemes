#' Apply SY gt table theme
#'
#' A reusable gt styling theme used across projects.
#'
#' @param gt_obj A gt table object
#' @return A styled gt table
#' @export
sy_table <- function(gt_obj) {
  gt_obj |>
    gt::tab_options(
      table.font.size = 10,
      table.width = gt::pct(100),
      column_labels.font.weight = "bold",
      column_labels.border.top.style = "solid",
      column_labels.border.top.width = gt::px(1.5),
      column_labels.border.bottom.style = "solid",
      column_labels.border.bottom.width = gt::px(1),
      table.border.top.style = "none",
      table.border.bottom.style = "solid",
      table.border.bottom.width = gt::px(1.5),
      row_group.font.weight = "bold",
      row_group.border.top.style = "none",
      row_group.border.bottom.style = "none",
      stub.border.style = "none",
      data_row.padding = gt::px(4),
      source_notes.border.lr.style = "none"
    )
}
