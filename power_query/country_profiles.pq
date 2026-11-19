// Query: Country_Profiles
let
  Source = Excel.Workbook(Web.Contents("https://github.com/bader28-lab/P7-Sanitoral/raw/main/Donnees_Sanitoral.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Country_Profiles", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 1", {{"Column1", type text}, {"Column2", type text}, {"Column3", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 1),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true]),
  #"Removed columns" = Table.RemoveColumns(#"Promoted headers", {"Column4", "Column5", "Column6", "Column7", "Column8", "Column9", "Column10", "Column11", "Column12", "Column13", "Column14", "Column15", "Column16", "Column17", "Column18", "Column19", "Column20", "Column21", "Column22", "Column23", "Column24", "Column25", "Column26"}),
  #"Filtered rows" = Table.SelectRows(#"Removed columns", each [Country] <> null and [Country] <> "")
in
  #"Filtered rows"
