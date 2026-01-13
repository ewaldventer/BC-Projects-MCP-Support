namespace Braintree.Projects.Project.Documents;

page 50119 "BTR Excel Sheet Cell ListPart"
{

    ApplicationArea = All;
    Caption = 'Sheet Data';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BTR Excel Sheet Cell";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;
                }
                field("Sheet Name"; Rec."Sheet Name")
                {
                    Visible = false;
                }
                field("Row No."; Rec."Row No.") { }
                field(xlRowID; Rec.xlRowID) { }
                field("Column No."; Rec."Column No.") { }
                field(xlColID; Rec.xlColID) { }
                field("Cell Value as Text"; Rec."Cell Value as Text") { }
                field("Cell Type"; Rec."Cell Type") { }
                field(Comment; Rec.Comment)
                {
                    Visible = false;
                }
                field(Formula; Rec.Formula)
                {
                    Visible = false;
                }
                field(Bold; Rec.Bold)
                {
                    Visible = false;
                }
                field(Italic; Rec.Italic)
                {
                    Visible = false;
                }
                field(Underline; Rec.Underline)
                {
                    Visible = false;
                }
                field(NumberFormat; Rec.NumberFormat)
                {
                    Visible = false;
                }
                field(Formula2; Rec.Formula2)
                {
                    Visible = false;
                }
                field(Formula3; Rec.Formula3)
                {
                    Visible = false;
                }
                field(Formula4; Rec.Formula4)
                {
                    Visible = false;
                }
                field("Double Underline"; Rec."Double Underline")
                {
                    Visible = false;
                }
            }
        }
    }
}
