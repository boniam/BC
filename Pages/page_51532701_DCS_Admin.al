#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532701 "DCS Admin"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Home)
            {
                part(Control1; "DCS Product Parameter Matrix")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Parameter List")
            {
                ApplicationArea = All;
                Caption = 'Parameter List';
                Image = "Report";
                RunObject = Page "DCS Parameter List";
            }
            action("DCS Member Transaction")
            {
                ApplicationArea = All;
                RunObject = Page "DCS Member Transaction List";
            }
            action("DCS Loan Summary")
            {
                ApplicationArea = All;
                RunObject = Page "DCS Loan Summary List";
            }
            action("DCS Parameter")
            {
                ApplicationArea = All;
                RunObject = Page "DCS Product Parameter Matrix";
            }
        }
    }
}

