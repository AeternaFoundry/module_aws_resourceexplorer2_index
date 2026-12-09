resource "aws_resourceexplorer2_index" "resourceexplorer2_indices" {
  for_each = var.resourceexplorer2_indices

  type   = each.value.type
  region = each.value.region
  tags   = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

