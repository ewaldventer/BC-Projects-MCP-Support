namespace Braintree.Projects.Agents.Project;

using Microsoft.Projects.Project.Job;

page 50100 "BTR Projects API"
{
    AboutText = 'Provides full CRUD operations for project management. Enables creation, modification, and retrieval of projects with support for project tasks as nested entities. Supports filtering by project number and tracking project status.';
    APIVersion = 'v2.0';
    APIPublisher = 'braintree';
    APIGroup = 'projects';
    EntityCaption = 'Project';
    EntityName = 'project';
    EntitySetName = 'projects';
    PageType = API;
    SourceTable = Job;
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(number; Rec."No.") { }
                field(searchDescription; Rec."Search Description") { }
                field(description; Rec.Description) { }
                field(description2; Rec."Description 2") { }
                field(billToCustomerNo; Rec."Bill-to Customer No.") { }
                field(billToName; Rec."Bill-to Name") { }
                field(creationDate; Rec."Creation Date")
                {
                    Editable = false;
                }
                field(startingDate; Rec."Starting Date") { }
                field(endingDate; Rec."Ending Date") { }
                field(status; Rec.Status)
                {
                    Editable = false;
                }
                field(personResponsible; Rec."Person Responsible") { }
                field(projectManager; Rec."Project Manager") { }
                field(blocked; Rec.Blocked) { }
                field(complete; Rec.Complete)
                {
                    Editable = false;
                }
                field(lastDateModified; Rec."Last Date Modified")
                {
                    Editable = false;
                }
                part(taskLines; "BTR Project Tasks API")
                {
                    EntityName = 'projectTask';
                    EntitySetName = 'projectTasks';
                    SubPageLink = "Project No." = field("No.");
                }
            }
        }
    }
}
