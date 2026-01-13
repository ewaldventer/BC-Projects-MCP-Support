namespace Braintree.Projects.Project.Planning;

using Microsoft.Projects.Project.Planning;
using Microsoft.Projects.Resources.Resource;

/// <summary>
/// Extends the Job Planning Line table to show if the assigned resource is a placeholder.
/// This helps identify planning lines that need resource confirmation before posting.
/// </summary>
tableextension 50111 "BTR JobPlanningLine" extends "Job Planning Line"
{
    fields
    {
        field(50100; "BTR Resource Is Placeholder"; Boolean)
        {
            Caption = 'Resource Is Placeholder';
            FieldClass = FlowField;
            CalcFormula = lookup(Resource."BTR Is Placeholder" where("No." = field("No.")));
            Editable = false;
            ToolTip = 'Specifies if the assigned resource is a placeholder that needs to be replaced with an actual resource.';
        }
    }
}
