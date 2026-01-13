namespace Braintree.Projects.Agents.Documents;

using Braintree.Projects.Project.Documents;

page 50116 "BTR Project Document API"
{
    AboutText = 'Manages supporting documents for projects. Provides read-only access to document headers with associated content lines and Excel sheets. Enables organization and tracking of project-related documentation. Microsoft Word files are converted and represented in HTML format.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    EntityName = 'projectDocument';
    EntitySetName = 'projectDocuments';
    InsertAllowed = false;
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "BTR Project Document Header";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(description; Rec.Description) { }
                field(documentName; Rec."Document Name") { }
                field(documentNo; Rec."Document No.") { }
                field(documentType; Rec."Document Type") { }
                field(projectNo; Rec."Project No.") { }
                field(uploadedTimeStamp; Rec."Uploaded TimeStamp") { }

                part(projectDocumentLines; "BTR Project Document Lines")
                {
                    AboutText = 'Contains the content lines associated with the project document, if the uploaded project document is a Microsoft Word, Text, CSV or XML file.';
                    EntityName = 'projectDocumentLine';
                    EntitySetName = 'projectDocumentLines';
                    SubPageLink = "Document No." = field("Document No.");
                }
            }
        }
    }
}
