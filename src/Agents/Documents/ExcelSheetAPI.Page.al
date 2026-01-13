namespace Braintree.Projects.Agents.Documents;

using Braintree.Projects.Project.Documents;

page 50121 "BTR Excel Sheet API"
{
    AboutText = 'Provides read-only access to Excel sheets attached to project documents. Returns sheet metadata and enables retrieval of individual cell data through linked sheet cell entries.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    EntityName = 'excelSheet';
    EntitySetName = 'excelSheets';
    InsertAllowed = false;
    ModifyAllowed = false;
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "BTR Excel Sheet";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(documentNo; Rec."Document No.") { }
                field(sheetName; Rec."Sheet Name") { }
                part(excelSheetCells; "BTR Excel Sheet Data API")
                {
                    EntityName = 'excelSheetCell';
                    EntitySetName = 'excelSheetCells';
                    SubPageLink = "Document No." = field("Document No."), "Sheet Name" = field("Sheet Name");
                }
            }
        }
    }
}
