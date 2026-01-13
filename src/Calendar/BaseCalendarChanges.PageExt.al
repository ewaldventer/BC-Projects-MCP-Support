namespace Braintree.Projects.Calendar;

using Microsoft.Foundation.Calendar;

pageextension 50120 "BTR BaseCalendarChanges" extends "Base Calendar Changes"
{
    actions
    {
        addlast(processing)
        {
            action("BTR ImportFromOpenHolidays")
            {
                ApplicationArea = All;
                Caption = 'Import Public Holidays';
                Image = Import;
                ToolTip = 'Import public holidays from the OpenHolidays API';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"BTR Holidays Import Dialog");
                    if Rec.FindFirst() then
                        CurrPage.Update(false);
                end;

            }
        }
        addlast(Promoted)
        {
            actionref("BTR ImportFromOpenHolidays_Promoted"; "BTR ImportFromOpenHolidays") { }
        }
    }


}
