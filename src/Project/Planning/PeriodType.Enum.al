namespace Braintree.Projects.Project.Planning;

enum 50100 "BTR Period Type"
{
    Extensible = true;

    value(0; Day)
    {
        Caption = 'Day';
    }
    value(1; Week)
    {
        Caption = 'Week';
    }
    value(2; Month)
    {
        Caption = 'Month';
    }
}
