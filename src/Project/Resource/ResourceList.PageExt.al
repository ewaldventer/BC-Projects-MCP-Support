namespace Braintree.Projects.Project.Resource;

using Microsoft.Projects.Resources.Resource;

/// <summary>
/// Extends the Resource List page to display placeholder status and enable filtering.
/// </summary>
pageextension 50111 "BTR ResourceList" extends "Resource List"
{
    layout
    {
        addafter(Type)
        {
            field("BTR Is Placeholder"; Rec."BTR Is Placeholder")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if this resource is a placeholder that can be used for planning before assigning specific team members.';
            }
        }
    }
}
