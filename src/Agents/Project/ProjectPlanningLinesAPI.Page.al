namespace Braintree.Projects.Agents.Project;

using Braintree.Projects.Project.Planning;
using Microsoft.Projects.Project.Planning;

/// <summary>
/// API page for managing project planning lines in the Braintree Projects system.
/// Provides OData endpoints for creating, reading, updating, and deleting project planning line records.
/// Supports line splitting operations through the SplitLine action to distribute planned quantities across multiple dates.
/// </summary>
page 50102 "BTR Project Planning Lines API"
{
    AboutText = 'Provides full CRUD operations for project planning lines. Enables creation and management of planned resources, items, and G/L accounts for projects. Includes the SplitLine action to distribute planned quantities across multiple dates.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    DelayedInsert = true;
    EntityCaption = 'Project Planning Line';
    EntityName = 'projectPlanningLine';
    EntitySetName = 'projectPlanningLines';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "Job Planning Line";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(lineNo; Rec."Line No.") { }
                field(jobNo; Rec."Job No.") { }
                field(jobTaskNo; Rec."Job Task No.") { }
                field(planningDate; Rec."Planning Date") { }
                field(documentNo; Rec."Document No.") { }
                field(type; Rec.Type) { }
                field(number; Rec."No.") { }
                field(description; Rec.Description) { }
                field(quantity; Rec.Quantity) { }
                field(unitOfMeasureCode; Rec."Unit of Measure Code") { }
                field(unitCost; Rec."Unit Cost") { }
                field(totalCost; Rec."Total Cost") { }
                field(unitPrice; Rec."Unit Price") { }
                field(lineAmount; Rec."Line Amount") { }
                field(lineType; Rec."Line Type") { }
                field(currencyCode; Rec."Currency Code") { }
                field(workTypeCode; Rec."Work Type Code") { }
                field(locationCode; Rec."Location Code") { }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        planningLine: Record "Job Planning Line";
    begin
        if Rec."Line No." = 0 then begin
            planningLine.SetRange("Job No.", Rec."Job No.");
            planningLine.SetRange("Job Task No.", Rec."Job Task No.");
            if planningLine.FindLast() then
                Rec."Line No." := planningLine."Line No." + 10000
            else
                Rec."Line No." := 10000;
        end;
    end;

    /// <summary>
    /// Splits a project planning line across multiple dates based on the Work-Hour Template as a default.
    /// Returns the SystemIds of all newly created lines from the split operation.
    /// Assumption: Line <b>Unit of Measure</b> translates to hours,     
    /// </summary>
    /// <param name="actionContext">The web service action context used to define the response type and entity keys for created records.</param>
    [ServiceEnabled]
    procedure SplitLine(var actionContext: WebServiceActionContext)
    var
        jobPlanningLine: Record "Job Planning Line";
        BTRSplitPlanningLine: Report "BTR Split Planning Line";
    begin
        jobPlanningLine := Rec;
        jobPlanningLine.SetRecFilter();

        BTRSplitPlanningLine.SetTableView(jobPlanningLine);
        BTRSplitPlanningLine.UseRequestPage(false);
        BTRSplitPlanningLine.RunModal();
        BTRSplitPlanningLine.GetTableView(jobPlanningLine);

        if jobPlanningLine.MarkedOnly(true) then begin
            actionContext.SetObjectType(ObjectType::Page);
            actionContext.SetObjectId(Page::"Job Planning Lines");

            repeat
                actionContext.AddEntityKey(Rec.FieldNo(SystemId), jobPlanningLine.SystemId);
            until jobPlanningLine.Next() = 0;
            actionContext.SetResultCode(WebServiceActionResultCode::Created);
        end else
            actionContext.SetResultCode(WebServiceActionResultCode::None);
    end;
}
