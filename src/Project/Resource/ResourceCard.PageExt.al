namespace Braintree.Projects.Project.Resource;

using Microsoft.Projects.Resources.Resource;

/// <summary>
/// Extends the Resource Card page to display and edit placeholder status.
/// </summary>
pageextension 50110 "BTR ResourceCard" extends "Resource Card"
{
    layout
    {
        addafter(Type)
        {
            field("BTR Is Placeholder"; Rec."BTR Is Placeholder")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if this resource is a placeholder that can be used for planning before assigning specific team members.';
                Importance = Promoted;
            }
        }
    }
}
