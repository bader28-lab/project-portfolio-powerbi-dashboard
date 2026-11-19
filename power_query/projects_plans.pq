// Query: Projects_plans
let
  Source = Excel.Workbook(Web.Contents("https://github.com/bader28-lab/P7-Sanitoral/raw/main/Donnees_Sanitoral.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Projects_plans", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 1", {{"Column2", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 2),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true]),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Promoted headers", {{"Project ID", Int64.Type}, {"Start Date", type date}, {"Planned_Duration", Int64.Type}, {"Planned_Cost", Int64.Type}, {"Planned_Delivrable", Int64.Type}}),
  #"Filtered rows" = Table.SelectRows(#"Changed column type 1", each [Project ID] <> null and [Project ID] <> ""),
  #"Cle Composite" = Table.AddColumn(#"Filtered rows", "Project_Phase", each Text.From([#"Project ID"]) & "_" & [Phase], type text)
in
  #"Cle Composite"
