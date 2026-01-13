namespace Braintree.Projects.Agents.Resource;

using Microsoft.Foundation.Calendar;

page 50111 "BTR Base Calendar Changes API"
{
    AboutText = 'Provides read-only access to base calendar changes including holidays and non-working days. Enables external systems to retrieve calendar exceptions for capacity planning and resource scheduling.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'btrBaseCalendarChanges';
    DelayedInsert = true;
    EntityName = 'baseCalendarChange';
    EntitySetName = 'baseCalendarChanges';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "Base Calendar Change";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(baseCalendarCode; Rec."Base Calendar Code") { }
                field(recurringSystem; Rec."Recurring System") { }
                field("date"; Rec."Date") { }
                field(day; Rec.Day) { }
                field(description; Rec.Description) { }
                field(nonworking; Rec.Nonworking) { }
            }
        }
    }
}
