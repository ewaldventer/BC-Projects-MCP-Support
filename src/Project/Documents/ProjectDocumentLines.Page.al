namespace Braintree.Projects.Project.Documents;
page 50122 "BTR Project Document Lines"
{

    ApplicationArea = All;
    Caption = 'Project Document Line';
    PageType = ListPart;
    SourceTable = "BTR Project Document Line";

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
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field(Data; Rec.Data) { }
            }
        }
    }
}
