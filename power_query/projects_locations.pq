// Query: Projects_Locations
let
  Source = Excel.Workbook(Web.Contents("https://github.com/bader28-lab/P7-Sanitoral/raw/main/Donnees_Sanitoral.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Projects_Locations", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 1", {{"Column2", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 1),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true]),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Promoted headers", {{"Project ID", Int64.Type}}),
  #"Filtered rows" = Table.SelectRows(#"Changed column type 1", each [Project ID] <> null and [Project ID] <> "")
in
  #"Filtered rows"
