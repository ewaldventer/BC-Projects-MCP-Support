namespace Braintree.Projects.Project.Resource;

using Microsoft.Assembly.Document;
using Microsoft.Projects.Project.Journal;
using Microsoft.Projects.Project.Planning;
using Microsoft.Projects.Project.Posting;
using Microsoft.Projects.Resources.Resource;
using Microsoft.Service.Document;

/// <summary>
/// Manages validation and restrictions for placeholder resources.
/// Prevents placeholder resources from being posted or used in time sheets.
/// </summary>
codeunit 50110 "BTR Placeholder Resource Mgmt"
{
    var
        PlaceholderCannotBeUsedErr: Label 'You cannot use placeholder resources here. Please replace placeholder resource %1 first.', Comment = '%1 = Resource No.';


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", OnBeforePostResource, '', false, false)]
    local procedure PreventPostingPlaceholderResources(var JobJournalLine: Record "Job Journal Line"; var JobJnlLine2: Record "Job Journal Line"; EntryNo: Integer; var IsHandled: Boolean)
    begin
        if JobJournalLine.Type <> JobJournalLine.Type::Resource then
            exit;

        CheckPlaceholderResource(JobJournalLine."No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Transfer Line", OnFromPlanningLineToJnlLineOnBeforeCopyItemTracking, '', false, false)]
    local procedure "Job Transfer Line_OnFromPlanningLineToJnlLineOnBeforeCopyItemTracking"(var JobJournalLine: Record "Job Journal Line"; var JobPlanningLine: Record "Job Planning Line"; var IsHandled: Boolean)
    begin
        if JobPlanningLine.Type <> JobPlanningLine.Type::Resource then
            exit;

        CheckPlaceholderResource(JobPlanningLine."No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Journal Line", OnBeforeCopyFromResource, '', false, false)]
    local procedure "Job Journal Line_OnBeforeCopyFromResource"(var JobJournalLine: Record "Job Journal Line"; Resource: Record Resource; CurrentFieldNo: Integer; var IsHandled: Boolean)
    begin
        if Resource."BTR Is Placeholder" then
            Error(PlaceholderCannotBeUsedErr, Resource."No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Service Line", OnBeforeCopyFromResource, '', false, false)]
    local procedure "Service Line_OnBeforeCopyFromResource"(var ServiceLine: Record "Service Line"; var IsHandled: Boolean)
    begin
        CheckPlaceholderResource(ServiceLine."No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Line", OnBeforeCopyFromResource, '', false, false)]
    local procedure "Assembly Line_OnBeforeCopyFromResource"(var AssemblyLine: Record "Assembly Line")
    begin
        CheckPlaceholderResource(AssemblyLine."No.");
    end;

    local procedure CheckPlaceholderResource(_ResourceNo: Code[20])
    var
        Resource: Record Resource;
    begin
        if not Resource.Get(_ResourceNo) then
            exit;

        if Resource."BTR Is Placeholder" then
            Error(PlaceholderCannotBeUsedErr, Resource."No.");
    end;
}
