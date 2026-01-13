namespace Braintree.Projects.Agents.Documents;

using Braintree.Projects.Project.Documents;

page 50117 "BTR Excel Sheet Data API"
{
    AboutText = 'Provides read-only access to individual Excel sheet cells and their formatting. Exposes cell values, formulas, formatting attributes (bold, italic, underline), and comments for detailed spreadsheet data extraction.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    EntityName = 'excelSheetCell';
    EntitySetName = 'excelSheetCells';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "BTR Excel Sheet Cell";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(documentNo; Rec."Document No.") { }
                field(sheetName; Rec."Sheet Name") { }
                field(bold; Rec.Bold) { }
                field(cellType; Rec."Cell Type") { }
                field(cellValueAsBlob; Rec.GetCellValueContent()) { }
                field(cellValueAsText; Rec."Cell Value as Text") { }
                field(columnNo; Rec."Column No.") { }
                field(comment; Rec.Comment) { }
                field(doubleUnderline; Rec."Double Underline") { }
                field(formula; Rec.Formula) { }
                field(formula2; Rec.Formula2) { }
                field(formula3; Rec.Formula3) { }
                field(formula4; Rec.Formula4) { }
                field(italic; Rec.Italic) { }
                field(numberFormat; Rec.NumberFormat) { }
                field(rowNo; Rec."Row No.") { }
                field(underline; Rec.Underline) { }
                field(xlColID; Rec.xlColID) { }
                field(xlRowID; Rec.xlRowID) { }
            }
        }
    }
}