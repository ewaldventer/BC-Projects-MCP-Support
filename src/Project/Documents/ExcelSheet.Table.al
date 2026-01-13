namespace Braintree.Projects.Project.Documents;

table 50104 "BTR Excel Sheet"
{
    Caption = 'BTR Excel Sheet';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Integer)
        {
            Caption = 'Document No.';
            TableRelation = "BTR Project Document Header"."Document No.";
            ToolTip = 'The unique document identifier.';
        }
        field(2; "Sheet Name"; Text[31])
        {
            Caption = 'Sheet Name';
            ToolTip = 'The name of the Excel sheet.';
        }
    }
    keys
    {
        key(PK; "Document No.", "Sheet Name")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        excelDocCell: Record "BTR Excel Sheet Cell";
    begin
        excelDocCell.SetRange("Document No.", Rec."Document No.");
        excelDocCell.DeleteAll(true);
    end;
}
