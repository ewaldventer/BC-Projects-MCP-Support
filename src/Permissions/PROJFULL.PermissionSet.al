namespace Braintree.Projects.Permissions;

using Braintree.Projects.Agents;
using Braintree.Projects.Agents.Documents;
using Braintree.Projects.Agents.Project;
using Braintree.Projects.Agents.Resource;
using Braintree.Projects.Agents.Setup;
using Braintree.Projects.Calendar;
using Braintree.Projects.Project.Documents;
using Braintree.Projects.Project.Planning;
using Braintree.Projects.Project.Resource;
using Braintree.Projects.RestClient;
using Microsoft.CRM.BusinessRelation;
using Microsoft.Projects.Resources.Resource;
using Microsoft.Service.Resources;
using Microsoft.Service.Setup;

permissionset 50101 "BTR PROJ-FULL"
{
    Assignable = true;
    Caption = 'Braintree Projects Agent - Full';
    IncludedPermissionSets = "BTR PROJ-READ";
    Permissions = page "BTR Projects API" = X,
        page "BTR Project Tasks API" = X,
        page "BTR Project Planning Lines API" = X,
        page "BTR Resources API" = X,
        page "BTR Items API" = X,
        page "BTR G/L Accounts API" = X,
        page "BTR Jobs Setup API" = X,
        page "BTR Resource Capacity API" = X,
        page "BTR Holidays Import Dialog" = X,
        page "BTR Base Calendar Changes API" = X,
        page "BTR Resource Skill API" = X,
        page "BTR Skill Codes API" = X,
        page "BTR Configuration Template API" = X,
        page "BTR Config Template Line API" = X,
        tabledata "BTR Project Task Buffer" = RIMD,
        tabledata "BTR Resource Capacity Buffer" = RIMD,
        tabledata Resource = RIMD,
        tabledata "Resource Unit of Measure" = RIMD,
        tabledata "Contact Business Relation" = R,
        tabledata "Resource Skill" = RIMD,
        tabledata "Skill Code" = RIMD,
        table "BTR Project Task Buffer" = X,
        table "BTR Resource Capacity Buffer" = X,
        report "BTR Split Planning Line" = X,
        report "BTR Replace Placeholder Res." = X,
        codeunit "BTR Placeholder Resource Mgmt" = X,
        codeunit "BTR Http Client Handler" = X,
        codeunit "OpenHolidays API Client BTR" = X,
        page "BTR Project Ledger API" = X,
        tabledata "BTR Project Document Header" = RIMD,
        tabledata "BTR Excel Sheet Cell" = RIMD,
        table "BTR Project Document Header" = X,
        table "BTR Excel Sheet Cell" = X,
        page "BTR Project Document API" = X,
        page "BTR Project Documents" = X,
        page "BTR Employee Absence API" = X,
        page "BTR Excel Sheet Data API" = X,
        tabledata "BTR Excel Sheet" = RIMD,
        table "BTR Excel Sheet" = X,
        page "BTR Excel Sheet API" = X,
        page "BTR Excel Sheet Cell ListPart" = X,
        page "BTR Excel Sheet ListPart" = X,
        tabledata "BTR Project Document Line" = RIMD,
        table "BTR Project Document Line" = X,
        page "BTR Project Document Lines" = X,
        page "BTR Project Document Line API" = X;
}