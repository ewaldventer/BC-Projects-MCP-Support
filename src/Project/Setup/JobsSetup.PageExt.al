namespace Braintree.Projects.Project.Setup;

using Microsoft.Projects.Project.Setup;

pageextension 50101 "BTR JobsSetup" extends "Jobs Setup"
{
    layout
    {
        addlast(General)
        {
            field("BTR Work Hour Template"; Rec."BTR Work Hour Template Code")
            {
                ApplicationArea = All;
                Caption = 'Work Hour Template';
            }
        }
    }
}
