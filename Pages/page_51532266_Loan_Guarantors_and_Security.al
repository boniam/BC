#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532266 "Loan Guarantors and Security"
{
    PageType = List;
    SourceTable = "Loan Guarantors and Security";
    SourceTableView = sorting("Total Sum")
                      order(ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Guarantor Type"; Rec."Guarantor Type")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        UpdateControls;
                    end;
                }
                field("Savings Account No./Member No."; Rec."Savings Account No./Member No.")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("Collateral Reg. No."; Rec."Collateral Reg. No.")
                {
                    ApplicationArea = All;
                }
                field("Loan Type"; Rec."Loan Type")
                {
                    ApplicationArea = All;
                }
                field("Staff/Payroll No."; Rec."Staff/Payroll No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Amount Guaranteed"; Rec."Amount Guaranteed")
                {
                    ApplicationArea = All;
                    Editable = PageEditable;
                }
                field("Deposits/Shares"; Rec."Deposits/Shares")
                {
                    ApplicationArea = All;
                }
                field("Loanee Name"; Rec."Loanee Name")
                {
                    ApplicationArea = All;
                }
                field(Substituted; Rec.Substituted)
                {
                    ApplicationArea = All;
                }
                field("Substituted By"; Rec."Substituted By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Substitute Name"; Rec."Substitute Name")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                }
            }
            group(Control20)
            {
                fixed(Control19)
                {
                    group("Guarantor Name")
                    {
                        Caption = 'Guarantor Name';
                        field("Guarantor Details"; Rec.Name)
                        {
                            ApplicationArea = All;
                            Editable = false;
                        }
                    }
                    group(GuarantorDetails)
                    {
                        Caption = 'Guarantor ID No.';
                        field("ID No."; Rec."ID No.")
                        {
                            ApplicationArea = All;
                            Caption = 'Bal. Account Name';
                            Editable = false;
                        }
                    }
                    group("Guaranteed Amount")
                    {
                        Caption = 'Guaranteed Amount';
                        field(Balance; Rec."Amount Guaranteed")
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Balance';
                            Editable = false;
                            Visible = true;
                        }
                    }
                    group(Balances)
                    {
                        Caption = 'Total Guaranteed Amount';
                        field(TotalBalance; Rec."Total Sum" + Rec."Amount Guaranteed")
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Total Balance';
                            Editable = false;
                            Visible = true;
                        }
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control5; "Member Picture & Signature")
            {
                Caption = 'Approved Images';
                SubPageLink = "Member No" = field("Member No");
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Sent SMS to Guarantors")
            {
                ApplicationArea = All;
                Image = Notes;
                Promoted = true;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin

                    if Confirm('Do you want to send SMS notifications to guarantors?', false) = true then begin

                        if Loan.Get(Rec."Loan No") then begin
                            LoanGua.Reset;
                            LoanGua.SetRange(LoanGua."Loan No", Rec."Loan No");
                            LoanGua.SetRange("SMS Sent", false);
                            if LoanGua.Find('-') then begin
                                repeat
                                    //MESSAGE(FORMAT(LoanGua."Member No")); //Lainisha No point of displaying member No
                                    //MESSAGE('SMS Sent Successfully');
                                    if Members.Get(LoanGua."Member No") then begin

                                        CompInfo.Get;
                                        SendSMS.SendSms(Sourcetype::"Loan Guarantors", Members."Mobile Phone No", 'Your have guaranteed  ' + LoanGua."Loanee Name" + ' ' + Loan."Loan Product Type Name" + ' Loan of ' + Format(Loan."Approved Amount") +
                                       '. If in dispute call' + ' ' + CompInfo."Phone No.", Loan."Loan No.", Loan."Disbursement Account No", false);

                                    end;
                                    LoanGua."SMS Sent" := true;
                                    LoanGua.Modify;
                                until LoanGua.Next = 0;

                                //END;
                            end;
                            if Members.Get(Loan."Member No.") then begin
                                //IF Loan."SMS Sent"=FALSE THEN BEGIN
                                SendSMS.SendSms(Sourcetype::"Loan Application", Members."Mobile Phone No", 'Your loan application of ' + ' ' + Loan."Loan Product Type Name" + ' Loan of ' + ' ' + Format(Loan."Approved Amount") + ' ' + 'is being processed',
                                Loan."Loan No.", Loan."Disbursement Account No", false);
                                Loan."SMS Sent" := true;
                                //Loan.MODIFY;
                            end;
                        end;


                    end;


                    //END;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;

    trigger OnClosePage()
    begin
        /*IF CONFIRM('Do you want to send SMS notifications to guarantors?', FALSE)=TRUE THEN BEGIN
        
         IF Loan.GET("Loan No") THEN BEGIN
          LoanGua.RESET;
          LoanGua.SETRANGE(LoanGua."Loan No","Loan No");
          LoanGua.SETRANGE("SMS Sent",FALSE);
          IF LoanGua.FIND('-') THEN BEGIN
            REPEAT
              MESSAGE(FORMAT('SMS Successfully Sent to Member No ' + FORMAT(LoanGua."Member No") + ' - ' + FORMAT(LoanGua.Name)));
             IF Members.GET(LoanGua."Member No") THEN BEGIN
        
           CompInfo.GET;
            SendSMS.SendSms(SourceType::"Loan Guarantors",Members."Mobile Phone No",'Your have guaranteed  '+LoanGua."Loanee Name"+' '+Loan."Loan Product Type Name"+' Loan of ' +FORMAT(Loan."Approved Amount")+
           '. If in dispute call'+' '+CompInfo."Phone No.",Loan."Loan No.",Loan."Disbursement Account No",FALSE);
        
            END;
            LoanGua."SMS Sent":=TRUE;
            LoanGua.MODIFY;
        
            UNTIL LoanGua.NEXT=0;
        
          //END;
          END;
          IF Members.GET(Loan."Member No.") THEN BEGIN
          //IF Loan."SMS Sent"=FALSE THEN BEGIN
            SendSMS.SendSms(SourceType::"Loan Application",Members."Mobile Phone No",'Your loan application of '+' '+Loan."Loan Product Type Name"+' Loan of '+' '+FORMAT(Loan."Approved Amount")+' '+'is being processed',
            Loan."Loan No.",Loan."Disbursement Account No",FALSE);
            Loan."SMS Sent":=TRUE;
            Loan.MODIFY;
          END;
          END;
          END;
        */

    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        LoanGua: Record "Loan Guarantors and Security";
        Members: Record Members;
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes";
        Loan: Record Loans;
        CompInfo: Record "Company Information";
        PageEditable: Boolean;


    procedure UpdateControls()
    begin
        if Rec."Guarantor Type" = Rec."guarantor type"::Collateral then
            PageEditable := false else
            PageEditable := true;
        if Loan.Get(Rec."Loan No") then begin
            if Loan.Status = Loan.Status::Open then
                CurrPage.Editable := true else
                CurrPage.Editable := false;
        end;
    end;
}

