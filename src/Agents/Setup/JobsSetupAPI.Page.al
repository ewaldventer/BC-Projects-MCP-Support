namespace Braintree.Projects.Agents.Setup;

using Microsoft.Projects.Project.Setup;

page 50107 "BTR Jobs Setup API"
{
    AboutText = 'Provides full CRUD operations for project setup configuration. Enables management of job number series, default posting groups, WIP methods, and system-level project configuration settings.';
    APIVersion = 'v2.0';
    APIPublisher = 'braintree';
    APIGroup = 'projects';
    EntityCaption = 'Jobs Setup';
    EntityName = 'jobsSetup';
    EntitySetName = 'jobsSetup';
    PageType = API;
    SourceTable = "Jobs Setup";
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(primaryKey; Rec."Primary Key") { }
                field(jobNos; Rec."Job Nos.") { }
                field(logoPositionOnDocuments; Rec."Logo Position on Documents") { }
                field(defaultJobPostingGroup; Rec."Default Job Posting Group") { }
                field(defaultWIPMethod; Rec."Default WIP Method") { }
                field(defaultWIPPostingMethod; Rec."Default WIP Posting Method") { }
                field(documentNoIsJobNo; Rec."Document No. Is Job No.") { }
            }
        }
    }
}
