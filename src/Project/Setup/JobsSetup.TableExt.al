namespace Braintree.Projects.Project.Setup;

using Microsoft.Projects.Project.Setup;
using Microsoft.Service.Setup;

tableextension 50100 "BTR JobsSetup" extends "Jobs Setup"
{
    fields
    {
        field(50100; "BTR Work Hour Template Code"; Code[10])
        {
            Caption = 'Work-Hour Template Code';
            DataClassification = CustomerContent;
            TableRelation = "Work-Hour Template";
            ToolTip = 'Specifies the Work-Hour Template to be used for job planning lines by default.';
        }
    }
}
