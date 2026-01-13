namespace Braintree.Projects.Project.Resource;

using Microsoft.Projects.Project.Planning;
using Microsoft.Projects.Resources.Resource;

report 50101 "BTR Replace Placeholder Res."
{
    ApplicationArea = All;
    Caption = 'Replace Placeholder Resource';
    ProcessingOnly = true;

    dataset
    {
        dataitem(JobPlanningLine; "Job Planning Line")
        {
            RequestFilterFields = "Job No.", "Line No.", "Planning Date";

            trigger OnPreDataItem()
            begin
                if GetFilter("Job No.") = '' then
                    Error(BlankJobNoFilterErr);
                SetRange(Type, JobPlanningLine.Type::Resource);
                SetRange("No.", FromResourceNo);
            end;

            trigger OnAfterGetRecord()
            begin
                ReplaceResource();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(FromResourceNoCtrl; FromResourceNo)
                    {
                        ApplicationArea = All;
                        Caption = 'From Resource (Placeholder)';
                        ToolTip = 'Specifies the placeholder resource to be replaced.';
                        TableRelation = Resource where("BTR Is Placeholder" = const(true));

                        trigger OnValidate()
                        var
                            Resource: Record Resource;
                        begin
                            if FromResourceNo = '' then
                                exit;

                            Resource.Get(FromResourceNo);
                            FromResourceName := Resource.Name;
                        end;
                    }

                    field(FromResourceNameCtrl; FromResourceName)
                    {
                        ApplicationArea = All;
                        Caption = 'From Resource Name';
                        ToolTip = 'Displays the name of the placeholder resource.';
                        Editable = false;
                    }

                    field(ToResourceNoCtrl; ToResourceNo)
                    {
                        ApplicationArea = All;
                        Caption = 'To Resource (Actual)';
                        ToolTip = 'Specifies the actual resource that will replace the placeholder.';
                        TableRelation = Resource where("BTR Is Placeholder" = const(false));

                        trigger OnValidate()
                        var
                            Resource: Record Resource;
                        begin
                            if ToResourceNo = '' then
                                exit;

                            Resource.Get(ToResourceNo);
                            ToResourceName := Resource.Name;
                        end;
                    }

                    field(ToResourceNameCtrl; ToResourceName)
                    {
                        ApplicationArea = All;
                        Caption = 'To Resource Name';
                        ToolTip = 'Displays the name of the actual resource.';
                        Editable = false;
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if '' in [FromResourceNo, ToResourceNo] then
            error(BlankResourceErr);
    end;

    trigger OnPostReport()
    begin
        Message(AdjustmentsTxt, Adjustments);
    end;

    local procedure ReplaceResource()
    var
        jobPlanningLine2: Record "Job Planning Line";
    begin
        jobPlanningLine2 := jobPlanningLine;
        jobPlanningLine2.Validate("No.", ToResourceNo);
        jobPlanningLine2.Validate("Unit of Measure Code", JobPlanningLine."Unit of Measure Code");
        jobPlanningLine2.Validate(Quantity, JobPlanningLine.Quantity);
        jobPlanningLine2.Modify(true);
        Adjustments += 1;
    end;

    var
        FromResourceNo: Code[20];
        ToResourceNo: Code[20];
        Adjustments: Integer;
        FromResourceName: Text[100];
        ToResourceName: Text[100];
        AdjustmentsTxt: Label '%1 adjustments made.', Comment = '%1 = Number of adjustments made';
        BlankJobNoFilterErr: Label 'You must specify a Job No. filter';
        BlankResourceErr: Label 'You must specify a From Resource and To Resource.';
}
