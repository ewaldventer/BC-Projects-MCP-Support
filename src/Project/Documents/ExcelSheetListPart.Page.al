namespace Braintree.Projects.Project.Documents;

page 50118 "BTR Excel Sheet ListPart"
{

    ApplicationArea = All;
    Caption = 'Sheets';
    PageType = ListPart;
    SourceTable = "BTR Excel Sheet";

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
                field("Sheet Name"; Rec."Sheet Name") { }
            }
        }
    }
}
