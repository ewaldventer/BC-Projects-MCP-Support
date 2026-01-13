namespace Braintree.Projects.Project.Documents;

page 50114 "BTR Project Documents"
{
    ApplicationArea = All;
    Caption = 'Project Documents';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BTR Project Document Header";
    SourceTableView = sorting("Document No.") order(descending);
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.") { }
                field("Document Name"; Rec."Document Name") { }
                field(Description; Rec.Description) { }
                field("Project No."; Rec."Project No.") { }
                field("Document Type"; Rec."Document Type") { }
                field("Uploaded TimeStamp"; Rec."Uploaded TimeStamp") { }
                field(HasContentCtrl; ExcelContent or TextContent)
                {
                    Caption = 'Has Content';
                    Editable = false;
                    ToolTip = 'Indicates whether the document has content.';
                }
            }
            part(BTRExcelSheets; "BTR Excel Sheet ListPart")
            {
                SubPageLink = "Document No." = field("Document No.");
                Visible = ExcelContent and ShowContent;
            }
            part(ExcelSheetData; "BTR Excel Sheet Cell ListPart")
            {
                Provider = BTRExcelSheets;
                SubPageLink = "Document No." = field("Document No."), "Sheet Name" = field("Sheet Name");
                Visible = ExcelContent and ShowContent;
            }
            part(ProjectDocumentLines; "BTR Project Document Lines")
            {
                SubPageLink = "Document No." = field("Document No.");
                Visible = TextContent and ShowContent;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(UploadDocument)
            {
                Caption = 'Upload Document';
                Image = MoveUp;
                ToolTip = 'Upload the document content.';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Upload();
                    CurrPage.Update(false);
                end;
            }
            action("Show Content")
            {
                Caption = 'Show Content';
                Image = View;
                ToolTip = 'View the document content.';
                ApplicationArea = All;
                Enabled = ExcelContent or TextContent;

                trigger OnAction()
                begin
                    ShowContent := not ShowContent;
                end;
            }
        }
        area(Promoted)
        {
            actionref(UploadDocument_Promoted; UploadDocument) { }
            actionref(ShowContent_Promoted; "Show Content") { }
        }
    }

    trigger OnAfterGetRecord()
    var
        excelSheetCell: Record "BTR Excel Sheet Cell";
        docContentLine: Record "BTR Project Document Line";
    begin
        ExcelContent := false;
        TextContent := false;

        case Rec."Document Type" of
            Rec."Document Type"::Excel:
                begin
                    excelSheetCell.SetRange("Document No.", Rec."Document No.");
                    ExcelContent := not excelSheetCell.IsEmpty();
                end;
            Rec."Document Type"::Word,
            Rec."Document Type"::Text,
            Rec."Document Type"::XML:
                begin
                    docContentLine.SetRange("Document No.", Rec."Document No.");
                    TextContent := (not docContentLine.IsEmpty());
                end;
        end;
    end;

    var
        ExcelContent, ShowContent, TextContent : Boolean;
}
