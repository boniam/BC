#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532139 "Control-Information"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Control-Information";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Caption = 'Post Code/City';
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("VAT Registration No."; Rec."VAT Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Company P.I.N"; Rec."Company P.I.N")
                {
                    ApplicationArea = All;
                }
                field("N.S.S.F No."; Rec."N.S.S.F No.")
                {
                    ApplicationArea = All;
                }
                field("N.H.I.F No"; Rec."N.H.I.F No")
                {
                    ApplicationArea = All;
                }
                field("Company code"; Rec."Company code")
                {
                    ApplicationArea = All;
                }
                field(Mission; Rec.Mission)
                {
                    ApplicationArea = All;
                }
                field(Vision; Rec.Vision)
                {
                    ApplicationArea = All;
                }
                field("Mission/Vision Link"; Rec."Mission/Vision Link")
                {
                    ApplicationArea = All;
                }
                field("Multiple Payroll"; Rec."Multiple Payroll")
                {
                    ApplicationArea = All;
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                }
            }
            group(Communication)
            {
                Caption = 'Communication';
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("Fax No."; Rec."Fax No.")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field("Home Page"; Rec."Home Page")
                {
                    ApplicationArea = All;
                }
            }
            group("Physical Address")
            {
                Caption = 'Physical Address';
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    Caption = 'Address';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Caption = 'Address 2';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Caption = 'Post Code/City';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                    Caption = 'Contact';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Company)
            {
                Caption = 'Company';
                action(Committes)
                {
                    ApplicationArea = All;
                    Caption = 'Committes';
// TODO: Replace or verify missing page reference → RunObject = Page UnknownPage52211;
                    Visible = false;
                }
                action("Board Of Directors")
                {
                    ApplicationArea = All;
                    Caption = 'Board Of Directors';
// TODO: Replace or verify missing page reference → RunObject = Page UnknownPage52212;
                    Visible = false;
                }
                action("Rules & Regulations")
                {
                    ApplicationArea = All;
                    Caption = 'Rules & Regulations';
// TODO: Replace or verify missing page reference → RunObject = Page UnknownPage52213;
                    Visible = false;
                }
                action("Company Activities")
                {
                    ApplicationArea = All;
                    Caption = 'Company Activities';
// TODO: Replace or verify missing page reference → RunObject = Page UnknownPage52226;
                }
                action("Base Calendar")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar';
                    Image = Calendar;
                    RunObject = Page "Base Calendar Card";
                }
                action("Vendors & Service Providers")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors & Service Providers';
                    Image = Vendor;
                    RunObject = Page "Vendor Card";
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset;
        if not Rec.Get then begin
            Rec.Init;
            Rec.Insert;
        end;
    end;

    var
        Mail: Codeunit Mail;
        PictureExists: Boolean;
}

