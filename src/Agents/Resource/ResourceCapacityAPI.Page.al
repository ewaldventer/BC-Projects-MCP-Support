namespace Braintree.Projects.Agents.Resource;

using Microsoft.Projects.Project.Planning;
using Microsoft.Projects.Resources.Resource;
using System.Utilities;

/// <summary>
/// API page for querying resource capacity information in Business Central.
/// Provides OData endpoints for retrieving resource availability, quoted project quantities, and on-order quantities
/// across a specified date range.
/// </summary>
page 50103 "BTR Resource Capacity API"
{
    AboutText = 'Provides read-only access to resource capacity information across date ranges. Enables analysis of available capacity, quoted project quantities, and on-order quantities to support resource planning and allocation decisions.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    Caption = 'resourceCapacityAPI';
    DelayedInsert = true;
    EntityName = 'resourceCapacity';
    EntitySetName = 'resourceCapacity';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "BTR Resource Capacity Buffer";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(resourceNo; Rec."Resource No.") { }
                field("date"; Rec.Date) { }
                field(day; Rec.Day) { }
                field(availableCapacity; Rec."Available Capacity") { }
                field(qtyQuotedProject; Rec."Qty. Quoted (Project)") { }
                field(qtyOnOrderProject; Rec."Qty. on Order (Project)") { }
                field(qtyPostedProject; Rec."Qty. Posted (Project)") { }
            }
        }
    }

    /// <summary>
    /// Populates the resource capacity buffer with calculated capacity data for all matching resources across the specified date range.
    /// Filters resources by ResourceNo and SystemId if provided, then generates capacity records for each resource-date combination.
    /// Retrieves capacity, quoted project quantities, and on-order quantities from the Resource table for each date using CalcFields.
    /// </summary>
    trigger OnOpenPage()
    var
        dateRec: Record Date;
        resource: Record Resource;
    begin
        this.ResourceNoFilter := Rec.GetFilter("Resource No.");
        this.IdFilterPlainText := Rec.GetFilter(SystemId);
        this.StartDateFilter := Rec.GetRangeMin(Date);
        this.EndDateFilter := Rec.GetRangeMax(Date);

        resource.SetFilter("No.", this.ResourceNoFilter);

        if Evaluate(this.IdFilter, this.IdFilterPlainText) then
            resource.SetRange(SystemId, this.IdFilter);

        dateRec.SetRange("Period Type", dateRec."Period Type"::Date);
        dateRec.SetRange("Period Start", this.StartDateFilter, this.EndDateFilter);

        resource.SetLoadFields("No.", Name, SystemId);
        if resource.FindSet() then
            repeat
                dateRec.FindSet();
                repeat
                    resource.SetRange("Date Filter", dateRec."Period Start");
                    resource.CalcFields(Capacity, "Qty. Quoted (Job)", "Qty. on Order (Job)");

                    Rec.Init();
                    Rec."Resource No." := resource."No.";
                    Rec."Resource Name" := resource.Name;
                    Rec.Date := dateRec."Period Start";
                    Rec.Day := dateRec."Period Name";
                    Rec."Available Capacity" := resource.Capacity;
                    Rec."Qty. Quoted (Project)" := resource."Qty. Quoted (Job)";
                    Rec."Qty. on Order (Project)" := resource."Qty. on Order (Job)";
                    CalcPostedQty();
                    Rec.SystemId := resource.SystemId;
                    Rec.Insert();
                until dateRec.Next() = 0;
            until resource.Next() = 0;
    end;

    procedure CalcPostedQty()
    var
        jobPlanningLine: Record "Job Planning Line";
    begin
        jobPlanningLine.SetRange("Planning Date", Rec.Date);
        jobPlanningLine.SetRange(Type, jobPlanningLine.Type::Resource);
        jobPlanningLine.SetRange("No.", Rec."Resource No.");
        jobPlanningLine.SetRange("Schedule Line", true);

        if jobPlanningLine.FindSet() then
            repeat
                Rec."Qty. Posted (Project)" += jobPlanningLine."Qty. Posted";
            until jobPlanningLine.Next() = 0;
    end;

    var
        IdFilter: Guid;
        StartDateFilter, EndDateFilter : Date;
        IdFilterPlainText: Text;
        ResourceNoFilter: Text;
}
