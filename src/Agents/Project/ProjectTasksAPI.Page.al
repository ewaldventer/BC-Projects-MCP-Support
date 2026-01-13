namespace Braintree.Projects.Agents.Project;

using Microsoft.Projects.Project.Job;

/// <summary>
/// API page for managing Project Tasks via REST API.
/// Provides full CRUD operations on project tasks with filtering by project number and system ID.
/// </summary>
/// <remarks>
/// This API enables external systems to:
/// - List project tasks for a specific project
/// - Create new project tasks
/// - Modify existing project task details
/// - Delete project tasks
/// 
/// The page uses a buffer table (BTR Project Task Buffer) to manage data transfer between the API
/// and the underlying Job Task table. All operations are synchronized with the Job Task table.
/// 
/// Supported filters:
/// - projectNo: Filter tasks by project number
/// - id (SystemId): Filter by specific task system ID
/// </remarks>
page 50101 "BTR Project Tasks API"
{
    AboutText = 'Provides full CRUD operations for project task management. Enables creation, modification, and deletion of project task hierarchies with support for task types, WIP methods, and task posting groups.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    DelayedInsert = true;
    EntityCaption = 'Project Task';
    EntityName = 'projectTask';
    EntitySetName = 'projectTasks';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "BTR Project Task Buffer";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(projectNo; Rec."Project No.") { }
                field(taskNo; Rec."Project Task No.") { }
                field(description; Rec.Description) { }
                field(taskType; Rec."Project Task Type") { }
                field(wipTotal; Rec."WIP-Total") { }
                field(postingGroup; Rec."Project Posting Group") { }
                field(wipMethod; Rec."WIP Method") { }
                field(totaling; Rec.Totaling) { }
                field(indentation; Rec.Indentation) { }
            }
        }
    }

    /// <summary>
    /// Initializes the API page by loading project tasks from the Job Task table.
    /// </summary>
    /// <remarks>
    /// This trigger:
    /// 1. Captures filter values for project number and system ID
    /// 2. Applies filters to the source Job Task table
    /// 3. Transfers all matching job tasks to the buffer table for API exposure
    /// 4. Preserves the SystemId field to maintain referential integrity
    /// 
    /// Filter precedence:
    /// - If SystemId filter is provided, only that specific task is loaded
    /// - Otherwise, all tasks for the filtered project number are loaded
    /// - If no filters are provided, all tasks are available
    /// </remarks>
    trigger OnOpenPage()
    var
        jobTask: Record "Job Task";
    begin
        this.ProjectNoFilter := Rec.GetFilter("Project No.");
        this.IdFilterPlainText := Rec.GetFilter(SystemId);

        if Evaluate(this.IdFilter, this.IdFilterPlainText) then
            jobTask.SetRange(SystemId, this.IdFilter);

        jobTask.SetFilter("Job No.", this.ProjectNoFilter);
        if jobTask.FindSet() then
            repeat
                Rec.Init();
                Rec.TransferFields(jobTask);
                Rec.SystemId := jobTask.SystemId;
                Rec.Insert();
            until jobTask.Next() = 0;
    end;

    /// <summary>
    /// Handles creation of new project tasks via the API.
    /// </summary>
    /// <remarks>
    /// This trigger:
    /// 1. Creates a new Job Task record
    /// 2. Transfers field values from the buffer record
    /// 3. Inserts the record into the Job Task table
    /// 4. Returns true to indicate successful insertion
    /// 
    /// Prerequisites:
    /// - Project number must be specified
    /// - Task number must be unique within the project
    /// - All required fields must be populated
    /// </remarks>
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        jobTask: Record "Job Task";
    begin
        jobTask.Init();
        jobTask.TransferFields(Rec);
        jobTask.Insert(true);
    end;

    /// <summary>
    /// Handles updates to existing project tasks via the API.
    /// </summary>
    /// <remarks>
    /// This trigger:
    /// 1. Retrieves the existing Job Task record using project number and task number
    /// 2. Transfers updated field values from the buffer record
    /// 3. Applies the modifications to the Job Task table
    /// 4. Returns true to indicate successful modification
    /// 
    /// The underlying Job Task record must exist before modification.
    /// </remarks>
    trigger OnModifyRecord(): Boolean
    var
        jobTask: Record "Job Task";
    begin
        jobTask.Get(Rec."Project No.", Rec."Project Task No.");
        jobTask.TransferFields(Rec);
        jobTask.Modify(true);
    end;

    /// <summary>
    /// Handles deletion of project tasks via the API.
    /// </summary>
    /// <remarks>
    /// This trigger:
    /// 1. Retrieves the Job Task record to be deleted
    /// 2. Deletes the record from the Job Task table
    /// 3. The parameter 'true' ensures validation rules are applied during deletion
    /// 4. Returns true to indicate successful deletion
    /// 
    /// Cascade behavior:
    /// - Dependent planning lines may be affected based on Job Task deletion rules
    /// - All related records should be handled appropriately
    /// </remarks>
    trigger OnDeleteRecord(): Boolean
    var
        jobTask: Record "Job Task";
    begin
        jobTask.Get(Rec."Project No.", Rec."Project Task No.");
        jobTask.Delete(true);
    end;

    var
        ProjectNoFilter: Text;
        IdFilterPlainText: Text;
        IdFilter: Guid;
}
