// Query: Actual_Costs
let
  Source = Excel.Workbook(Web.Contents("https://github.com/bader28-lab/P7-Sanitoral/raw/main/Donnees_Sanitoral.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Actual_Costs", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 1", {{"Column2", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 3),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true]),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Promoted headers", {{"Proj_ID", Int64.Type}, {"Actual_Cost", Int64.Type}}),
  #"Filtered rows" = Table.SelectRows(#"Changed column type 1", each [Proj_ID] <> null and [Proj_ID] <> ""),
  #"Renamed Columns" = Table.RenameColumns(#"Filtered rows", {{"Proj_ID", "Project ID"}}),
  #"Cle Composite" = Table.AddColumn(#"Renamed Columns", "Project_Phase", each Text.From([#"Project ID"]) & "_" & [Phase], type text)
in
  #"Cle Composite"
