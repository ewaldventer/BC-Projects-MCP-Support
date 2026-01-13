namespace Braintree.Projects.Agents.Resource;

using Microsoft.Projects.Resources.Resource;

table 50101 "BTR Resource Capacity Buffer"
{
    Caption = 'Resource Capacity';
    DataClassification = CustomerContent;
    TableType = Temporary;


    fields
    {
        field(1; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource;
        }
        field(2; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(3; Day; Text[31])
        {
            Caption = 'Day';
        }
        field(5; "Resource Name"; Text[100])
        {
            Caption = 'Resource Name';
        }
        field(10; "Available Capacity"; Decimal)
        {
            Caption = 'Available Capacity';
            DecimalPlaces = 0 : 5;
        }
        field(11; "Qty. on Order (Project)"; Decimal)
        {
            Caption = 'Qty. on Order (Project)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(12; "Qty. Quoted (Project)"; Decimal)
        {
            Caption = 'Qty. Quoted (Project)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(13; "Qty. Posted (Project)"; Decimal)
        {
            Caption = 'Qty. Posted (Project)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }

    }
    keys
    {
        key(PK; "Resource No.", Date)
        {
            Clustered = true;
        }
    }
}
