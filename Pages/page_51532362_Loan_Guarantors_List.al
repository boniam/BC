#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532362 "Loan Guarantors List"
{
    PageType = ListPart;
    SourceTable = "Loan Guarantors Sub";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Savings Account No."; Rec."Savings Account No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Loan No"; Rec."Loan No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Loan Balance"; Rec."Loan Balance")
                {
                    ApplicationArea = All;
                }
                field(Shares; Rec.Shares)
                {
                    ApplicationArea = All;
                }
                field("Substituted By"; Rec."Substituted By")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        SavingsAccounts.Get(Rec."Substituted By");
                        if not Confirm('Are You Sure You Want To Substitute %1 With Member %2?. This Will Create An Additional Guarantor Line Below', true, Rec.Name, SavingsAccounts.Name) then begin

                            exit
                        end else begin
                            //IF SavingsAccounts.GET("Substituted By") THEN BEGIN
                            Rec."Substitute Name" := SavingsAccounts.Name;
                            //END;

                            Rec.Substituted := true;

                            LSub.Init;
                            LSub."No." := Rec."No.";
                            LSub."Savings Account No." := Rec."Substituted By";
                            LSub.Validate(LSub."Savings Account No.");
                            LSub."Amount Guaranteed" := Rec."Amount Guaranteed";
                            LSub.Substitute := true;
                            LSub.Insert(true);
                            Rec."Amount Guaranteed" := 0;
                        end;
                        CurrPage.Update;
                    end;
                }
                field("Substitute Name"; Rec."Substitute Name")
                {
                    ApplicationArea = All;
                }
                field(Substitute; Rec.Substitute)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Substituted; Rec.Substituted)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No Of Loans Guaranteed"; Rec."No Of Loans Guaranteed")
                {
                    ApplicationArea = All;
                }
                field("Amount Guaranteed"; Rec."Amount Guaranteed")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Staff/Payroll No."; Rec."Staff/Payroll No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Self Guarantee"; Rec."Self Guarantee")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Member Guaranteed"; Rec."Member Guaranteed")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Group Account No."; Rec."Group Account No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Loan Product Type"; Rec."Loan Product Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    var
        Text001: label 'This Application is not Approved';
        SavingsAccounts: Record "Savings Accounts";
        LSub: Record "Loan Guarantors Sub";
}

