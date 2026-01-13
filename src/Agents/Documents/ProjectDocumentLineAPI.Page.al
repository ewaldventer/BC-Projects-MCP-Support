namespace Braintree.Projects.Agents.Documents;

using Braintree.Projects.Project.Documents;

page 50123 "BTR Project Document Line API"
{
    AboutText = 'Provides read-only access to supporting document content lines. Enables retrieval of text data and detailed content associated with project documentation.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    EntityName = 'projectDocumentLine';
    EntitySetName = 'projectDocumentLines';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "BTR Project Document Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(documentNo; Rec."Document No.") { }
                field(lineNo; Rec."Line No.") { }
                field(documentName; ProjectDocumentHeader."Document Name") { }
                field(description; ProjectDocumentHeader.Description) { }
                field(documentType; ProjectDocumentHeader."Document Type") { }
                field(projectNo; ProjectDocumentHeader."Project No.") { }
                field(uploadedTimeStamp; ProjectDocumentHeader."Uploaded TimeStamp") { }
                field(lineText; Rec.Data) { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Document No." <> ProjectDocumentHeader."Document No." then
            ProjectDocumentHeader.Get(Rec."Document No.");
    end;

    var
        ProjectDocumentHeader: Record "BTR Project Document Header";
}
