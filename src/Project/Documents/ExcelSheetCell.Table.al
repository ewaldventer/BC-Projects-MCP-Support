namespace Braintree.Projects.Project.Documents;

table 50103 "BTR Excel Sheet Cell"
{
    Caption = 'Document Content Line';
    DataClassification = CustomerContent;

    fields
    {
        // Numbering this way so we can do transferfields from Excel Buffer
        field(100; "Document No."; Integer)
        {
            DataClassification = SystemMetadata;
            TableRelation = "BTR Project Document Header"."Document No.";
            ToolTip = 'The unique document identifier.';
        }
        // Numbering this way so we can do transferfields from Excel Buffer
        field(101; "Sheet Name"; Text[31])
        {
            Caption = 'Sheet Name';
            DataClassification = CustomerContent;
            TableRelation = "BTR Excel Sheet"."Sheet Name" WHERE("Document No." = FIELD("Document No."));
            ToolTip = 'The name of the Excel sheet.';
        }
        field(1; "Row No."; Integer)
        {
            Caption = 'Row No.';
            DataClassification = SystemMetadata;
            ToolTip = 'The row number of the Excel cell.';

            trigger OnValidate()
            begin
                xlRowID := '';
                if "Row No." <> 0 then
                    xlRowID := Format("Row No.");
            end;
        }
        field(2; xlRowID; Text[10])
        {
            Caption = 'xlRowID';
            DataClassification = SystemMetadata;
            ToolTip = 'The Excel row identifier.';
        }
        field(3; "Column No."; Integer)
        {
            Caption = 'Column No.';
            DataClassification = SystemMetadata;
            ToolTip = 'The column number of the Excel cell.';

            trigger OnValidate()
            var
                x: Integer;
                i: Integer;
                y: Integer;
                c: Char;
                t: Text[30];
            begin
                xlColID := '';
                x := "Column No.";
                while x > 26 do begin
                    y := x mod 26;
                    if y = 0 then
                        y := 26;
                    c := 64 + y;
                    i := i + 1;
                    t[i] := c;
                    x := (x - y) div 26;
                end;
                if x > 0 then begin
                    c := 64 + x;
                    i := i + 1;
                    t[i] := c;
                end;
                for x := 1 to i do
                    xlColID[x] := t[1 + i - x];
            end;
        }
        field(4; xlColID; Text[10])
        {
            Caption = 'xlColID';
            DataClassification = SystemMetadata;
            ToolTip = 'The Excel column identifier.';
        }
        field(5; "Cell Value as Text"; Text[250])
        {
            Caption = 'Cell Value as Text';
            DataClassification = SystemMetadata;
            ToolTip = 'The text value of the Excel cell.';
        }
        field(6; Comment; Text[250])
        {
            Caption = 'Comment';
            DataClassification = SystemMetadata;
            ToolTip = 'The comment or note attached to the cell.';
        }
        field(7; Formula; Text[250])
        {
            Caption = 'Formula';
            DataClassification = SystemMetadata;
            ToolTip = 'The formula contained in the cell.';
        }
        field(8; Bold; Boolean)
        {
            Caption = 'Bold';
            DataClassification = SystemMetadata;
            ToolTip = 'Indicates if the cell text is formatted as bold.';
        }
        field(9; Italic; Boolean)
        {
            Caption = 'Italic';
            DataClassification = SystemMetadata;
            ToolTip = 'Indicates if the cell text is formatted as italic.';
        }
        field(10; Underline; Boolean)
        {
            Caption = 'Underline';
            DataClassification = SystemMetadata;
            ToolTip = 'Indicates if the cell text is underlined.';
        }
        field(11; NumberFormat; Text[30])
        {
            Caption = 'NumberFormat';
            DataClassification = SystemMetadata;
            ToolTip = 'The number format applied to the cell.';
        }
        field(12; Formula2; Text[250])
        {
            Caption = 'Formula2';
            DataClassification = SystemMetadata;
            ToolTip = 'Additional formula data for the cell.';
        }
        field(13; Formula3; Text[250])
        {
            Caption = 'Formula3';
            DataClassification = SystemMetadata;
            ToolTip = 'Additional formula data for the cell.';
        }
        field(14; Formula4; Text[250])
        {
            Caption = 'Formula4';
            DataClassification = SystemMetadata;
            ToolTip = 'Additional formula data for the cell.';
        }
        field(15; "Cell Type"; Option)
        {
            Caption = 'Cell Type';
            DataClassification = SystemMetadata;
            OptionCaption = 'Number,Text,Date,Time';
            OptionMembers = Number,Text,Date,Time;
            ToolTip = 'The data type of the cell value.';
        }
        field(16; "Double Underline"; Boolean)
        {
            Caption = 'Double Underline';
            DataClassification = SystemMetadata;
            ToolTip = 'Indicates if the cell text has a double underline format.';
        }
        field(17; "Cell Value as Blob"; Blob)
        {
            Caption = 'Cell Value as Blob';
            DataClassification = SystemMetadata;
            ToolTip = 'The binary representation of the cell value for large or complex data.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Sheet Name", "Row No.", "Column No.")
        {
            Clustered = true;
        }
    }


    procedure GetCellValueContent() CellValueContent: Text
    var
        InStream: InStream;
    begin
        Rec.CalcFields("Cell Value as Blob");
        if Rec."Cell Value as Blob".HasValue then begin
            Rec."Cell Value as Blob".CreateInStream(InStream);
            InStream.Read(CellValueContent);
            exit(CellValueContent);
        end;
    end;
}