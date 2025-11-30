page 51532956 "Member Joint List"
{
    CardPageID = "Member Joint";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Members;
    //SourceTableView = WHERE("Customer Type" = CONST(member));

    layout
    {
        area(content)
        {
            repeater(Control13)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;

                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Second Name"; Rec."Second Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }

                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                }
                // field("Form No."; Rec."Form No.")
                // {
                //     ApplicationArea = All;
                // }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ValuesAllowed = New, Active, Frozen, "Withdrawal Application", Deceased, Defaulter, Closed;//, Blocked;
                }
                field(Classification; Rec.Classification)
                {
                    ApplicationArea = All;
                }
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                }
                // field("Payroll/Staff No."; Rec."Payroll/Staff No.")
                // {
                //     ApplicationArea = All;
                // }
                field(Type; Rec."Type")
                {
                    ApplicationArea = All;
                }
                field("Dividend Payment Method"; Rec."Dividend Payment Method")
                {
                    ApplicationArea = All;
                }
                field("Membership Type"; Rec."Membership Type")
                {
                    ApplicationArea = All;
                }
                field("Old Member No."; Rec."Old Member No.")
                {
                    ApplicationArea = All;
                }
                field("Group Account"; Rec."Group Account")
                {
                    ApplicationArea = All;
                }
                // field("Group Code"; Rec."Group Code")
                // {
                //     ApplicationArea = All;
                // }
                field(Source; Rec.Source)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Update Special Member")
            {

                trigger OnAction()
                begin
                    /*
                    UserSetup.Get(UserId);
                    if UserSetup."View Special Accounts" then  begin
                        if Confirm('Are you sure you want to update this Special Account?') then begin
                            if "Special Member" then begin
                                "Special Member" := false;
                                Savings.Reset;
                                Savings.SetRange("Member No.","No.");
                                if Savings.FindFirst then begin
                                    Savings.ModifyAll("Special Account",false);
                                end;
                            end;
                            if not "Special Member" then begin
                                "Special Member" := true;
                                Savings.Reset;
                                Savings.SetRange("Member No.","No.");
                                if Savings.FindFirst then begin
                                    Savings.ModifyAll("Special Account",true);
                                end;
                            end;


                            Modify;
                            Message('Updated');
                        end;
                    end;
                    */
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin

        /*

        UserSetup.Get(UserId);
        if not UserSetup."View Special Accounts" then begin
            FilterGroup(2);
            SetRange("Special Member", false);
        end;
        */
    end;

    var
        UserSetup: Record "User Setup";
        Savings: Record "Savings Accounts";
}

