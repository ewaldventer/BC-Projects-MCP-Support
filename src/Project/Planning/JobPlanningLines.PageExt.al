namespace Braintree.Projects.Project.Planning;

using Braintree.Projects.Project.Resource;
using Microsoft.Projects.Project.Planning;
using System.Text;

pageextension 50100 "BTR JobPlanningLines" extends "Job Planning Lines"
{
    layout
    {
        addafter("No.")
        {
            field("BTR Resource Is Placeholder"; Rec."BTR Resource Is Placeholder")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the assigned resource is a placeholder that needs to be replaced with an actual resource.';
                Visible = Rec.Type = Rec.Type::Resource;
                Style = Attention;
                StyleExpr = Rec."BTR Resource Is Placeholder";
            }
        }
    }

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
                    selectionFilterManagement: Codeunit SelectionFilterManagement;
                    recRef: RecordRef;
                begin
                    CurrPage.SetSelectionFilter(jobPlanningLine);
                    RecRef.GetTable(jobPlanningLine);
                    jobPlanningLine.SetFilter("Job No.", Rec."Job No.");
                    jobPlanningLine.SetFilter("Line No.", selectionFilterManagement.GetSelectionFilter(RecRef, Rec.FieldNo("Line No.")));
                    Report.Run(Report::"BTR Replace Placeholder Res.", true, false, jobPlanningLine);
                end;
            }

            action("BTR Split Job Planning Line BTR")
            {
                ApplicationArea = All;
                Caption = 'Split Line by Day';
                Enabled = Rec.Type = Rec.Type::Resource;
                Image = Split;
                ToolTip = 'Split the selected Planning Line into multiple lines based on predefined criteria.';

                trigger OnAction()
                var
                    jobPlanningLine: Record "Job Planning Line";
                begin
                    jobPlanningLine := Rec;
                    jobPlanningLine.SetRecFilter();

                    Report.RunModal(Report::"BTR Split Planning Line", true, false, jobPlanningLine);

                    CurrPage.Update(false);
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("BTRReplacePlaceholderResource_Promoted"; "BTR Replace Placeholder Resource") { }
            actionref("BTRSplitJobPlanningLineBTR_Promoted"; "BTR Split Job Planning Line BTR") { }
        }
    }
}