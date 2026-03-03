namespace Braintree.Projects.Project.Planning;

using Microsoft.Foundation.Calendar;
using Microsoft.Foundation.Company;
using Microsoft.Projects.Project.Planning;
using Microsoft.Projects.Project.Setup;
using Microsoft.Service.Setup;

report 50100 "BTR Split Planning Line"
{
    Caption = 'Split Project Planning Line';
    ProcessingOnly = true;
    ApplicationArea = All;

    dataset
    {
        dataitem(JobPlanningLine; "Job Planning Line") { }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(General)
                {
                    field("Period Length"; PeriodLength)
                    {
                        CaptionClass = StrSubstNo(PeriodLengthTxt, JobPlanningLine."Unit of Measure Code");
                        ToolTip = 'Enter the number of units per unit of measure to split the planning line into.';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            CalculateSplit();
                        end;
                    }
                }
                group(Summary)
                {

                    field("Quantity To Split"; JobPlanningLine.Quantity)
                    {
                        Caption = 'Quantity to Split';
                        Editable = false;
                        Style = Strong;
                        ToolTip = 'Total quantity that will be split across the new planning lines.';
                        ApplicationArea = All;
                    }
                    field("Periods To Create (Full)"; PeriodsToCreateFull)
                    {
                        Caption = 'Periods to Create (Full)';
                        Editable = false;
                        ToolTip = 'Number of periods that will have a full quantity assigned.';
                        ApplicationArea = All;
                    }
                    field("Periods To Create (Partial)"; PeriodsToCreatePartial)
                    {
                        Caption = 'Periods to Create (Partial)';
                        Editable = false;
                        ToolTip = 'Number of periods that will have a partial quantity assigned.';
                        ApplicationArea = All;
                    }
                    field("Periods To Create (Total)"; TotalPeriods)
                    {
                        Caption = 'Periods to Create (Total)';
                        Editable = false;
                        Style = Strong;
                        ToolTip = 'Total number of periods that the planning line will be split into.';
                        ApplicationArea = All;
                    }
                    field("Partial Qty"; PartialQty)
                    {
                        Caption = 'Partial Quantity';
                        Editable = false;
                        ToolTip = 'Remainder Quantity, that didn''t fit evenly into the split lines.';
                        ApplicationArea = All;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            GetWorkHoursSetup(true);
            CalculateSplit();
        end;
    }

    trigger OnPostReport()
    var
        confirmSplitTxt: Label 'Are you sure you want to split the selected planning line?';
        zeroTotalPeriodsErr: Label 'No periods to create. Please check the Period Length and Quantity values.';
    begin
        if GuiAllowed() then begin
            if TotalPeriods = 0 then
                Error(zeroTotalPeriodsErr);

            if not Confirm(confirmSplitTxt, false) then
                exit;
        end else begin
            GetWorkHoursSetup(false);
            CalculateSplit();
        end;

        SplitPlanningLine();
    end;

    local procedure CalculateSplit()
    begin
        if not LineFetched then begin
            JobPlanningLine.FindFirst();
            LineFetched := true;
        end;

        if PeriodLength = 0 then
            exit;

        PeriodsToCreateFull := Round(JobPlanningLine.Quantity / PeriodLength, 1, '<');
        PeriodsToCreatePartial := Round(JobPlanningLine.Quantity / PeriodLength, 1, '>') - PeriodsToCreateFull;
        TotalPeriods := PeriodsToCreateFull + PeriodsToCreatePartial;
        PartialQty := JobPlanningLine.Quantity mod PeriodLength;
    end;

    local procedure GetWorkHoursSetup(_Quiet: Boolean)
    var
        jobsSetup: Record "Jobs Setup";
        missingSetupTxt: Label 'You must specify a %1 in %2', Comment = '%1=Field Caption, %2=Table Caption';
        ok: Boolean;
    begin
        jobsSetup.Get();
        ok := WorkHourTemplate.Get(jobsSetup."BTR Work Hour Template Code");
        if (not ok) and (not _Quiet) then
            Error(ErrorInfo.Create(StrSubstNo(missingSetupTxt, jobsSetup.FieldCaption("BTR Work Hour Template Code"), jobsSetup.TableCaption())
                , false, jobsSetup, jobsSetup.FieldNo("BTR Work Hour Template Code"), Page::"Jobs Setup", 'BTR Work Hour Template'));

        PeriodLength := WorkHourTemplate.Monday;
    end;

    local procedure SplitPlanningLine()
    var
        companyInfo: Record "Company Information";
        // jobPlanningLine2: Record "Job Planning Line";
        newCustomCalendarChanges: array[2] of Record "Customized Calendar Change";
        calendarManagement: Codeunit "Calendar Management";
        nextLineNo, i : Integer;
    begin
        OriginalJobPlanningLine := JobPlanningLine;
        JobPlanningLine.Reset();
        JobPlanningLine.TestField("Job No.");
        JobPlanningLine.TestField("Job Task No.");
        JobPlanningLine.TestField(Type, JobPlanningLine.Type::Resource);
        JobPlanningLine.Validate(Quantity, JobPlanningLine.Quantity <= PeriodLength ? JobPlanningLine.Quantity : PeriodLength);
        JobPlanningLine.Modify();
        JobPlanningLine.Mark(true);

        companyInfo.Get();
        companyInfo.TestField("Base Calendar Code");
        calendarManagement.SetSource(companyInfo, newCustomCalendarChanges[1]);

        for i := 2 to TotalPeriods do begin

            // jobPlanningLine2 := JobPlanningLine;
            // jobPlanningLine2.SetRange("Job No.", OriginalJobPlanningLine."Job No.");
            // jobPlanningLine2.SetRange("Job Task No.", OriginalJobPlanningLine."Job Task No.");
            // nextLineNo := JobPlanningLine."Line No." + 10000;
            // if jobPlanningLine2.Next() <> 0 then
            //     nextLineNo := (JobPlanningLine."Line No." + jobPlanningLine2."Line No.") div 2;
            nextLineNo := JobPlanningLine."Line No." + 10;

            if (i = TotalPeriods) and (PeriodsToCreatePartial > 0) then
                JobPlanningLine.Validate(Quantity, PartialQty);

            JobPlanningLine."Line No." := nextLineNo;
            JobPlanningLine.Validate("Planning Date",
                calendarManagement.CalcDateBOC('<+1D>', JobPlanningLine."Planning Date", newCustomCalendarChanges, false));
            JobPlanningLine.InitJobPlanningLine();
            JobPlanningLine.Insert(true);
            JobPlanningLine.Mark(true);
        end;
    end;

    procedure GetTableView(var _JobPlanningLine: Record "Job Planning Line")
    begin
        _JobPlanningLine.Copy(JobPlanningLine);
    end;

    var
        OriginalJobPlanningLine: Record "Job Planning Line";
        WorkHourTemplate: Record "Work-Hour Template";
        LineFetched: Boolean;
        PeriodLength, PartialQty : Decimal;
        PeriodsToCreateFull, PeriodsToCreatePartial, TotalPeriods : Integer;
        PeriodLengthTxt: Label 'Period Length (%1)', Comment = '%1=Unit of Measure Code';
}
