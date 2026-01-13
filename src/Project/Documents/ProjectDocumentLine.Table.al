namespace Braintree.Projects.Project.Documents;

table 50105 "BTR Project Document Line"
{
    Caption = 'Project Document Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Integer)
        {
            Caption = 'Document No.';
            TableRelation = "BTR Project Document Header"."Document No.";
            ToolTip = 'The unique document identifier.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'The line number of the document content.';
        }
        field(5; Data; Text[2048])
        {
            Caption = 'Data';
            ToolTip = 'The text content of the document line.';
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
