namespace Braintree.Projects.Project.Resource;

using Microsoft.Projects.Resources.Resource;

/// <summary>
/// Extends the Resource table to support placeholder resources for project planning.
/// Placeholder resources allow project managers to plan with generic resources before confirming specific team members.
/// </summary>
tableextension 50110 "BTR Resource" extends Resource
{
    fields
    {
        field(50100; "BTR Is Placeholder"; Boolean)
        {
            Caption = 'Is Placeholder';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if this resource is a placeholder that can be used for planning before assigning specific team members.';

            trigger OnValidate()
            begin
                TestField(Type, Type::Person);
            end;
        }
        modify(Type)
        {
            trigger OnAfterValidate()
            begin
                if Type <> Type::Person then
                    "BTR Is Placeholder" := false;
            end;
        }
    }

    trigger OnAfterInsert()
    var
        ResourceUnitofMeasure: Record "Resource Unit of Measure";
        uomCode: Code[10];
    begin
        /// Due to the nature of the API insert, the Resource Unit of Measure may not exist yet.
        if (Rec."Base Unit of Measure" <> '')
            and (Rec."No." <> '')
            and (not ResourceUnitofMeasure.Get(Rec."No.", Rec."Base Unit of Measure"))
        then begin
            uomCode := Rec."Base Unit of Measure";

            Rec.Validate("Base Unit of Measure", '');
            Rec.Validate("Base Unit of Measure", uomCode);
            Rec.Modify(true);
        end;
    end;
}
