namespace Braintree.Projects.Project.Planning;

using Braintree.Projects.Project.Resource;
using Microsoft.Projects.Project.Job;
using Microsoft.Projects.Project.Planning;

/// <summary>
/// Extends the Job Card page to add placeholder resource replacement action.
/// </summary>
pageextension 50113 "BTR JobCard" extends "Job Card"
{
    actions
    {
        addlast("F&unctions")
        {
            action("BTR Replace Placeholder Resource")
            {
                ApplicationArea = All;
                Caption = 'Replace Placeholder Resource';
                Image = ChangeTo;
                ToolTip = 'Replace a placeholder resource with an actual resource in all planning lines for this project.';

                trigger OnAction()
                var
                    jobPlanningLine: Record "Job Planning Line";
                begin
                    jobPlanningLine.SetFilter("Job No.", Rec."No.");
                    Report.Run(Report::"BTR Replace Placeholder Res.", true, false, jobPlanningLine);
                end;
            }
        }
    }
}
