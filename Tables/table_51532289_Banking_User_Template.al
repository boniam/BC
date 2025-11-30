#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532289 "Banking User Template"
{
    DrillDownPageID = "Banking User Setup";
    LookupPageID = "Banking User Setup";

    fields
    {
        field(1; UserID; Code[50])
        {
            TableRelation = "User Setup";

            NotBlank = true;


            // trigger OnLookup()
            // begin
            //     LoginMgt.DisplayUserInformation(UserID);
            // end;

            // trigger OnValidate()
            // begin
            //     LoginMgt.DisplayUserInformationBySID(UserID);
            // end;

        }
        field(2; "Cashier Journal Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const("Cash Receipts"));
        }
        field(3; "Cashier Journal Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Cashier Journal Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Cashier Journal Template", "Cashier Journal Template");
                UserTemp.SetRange(UserTemp."Cashier Journal Batch", "Cashier Journal Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Cashier Journal Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(4; "Salary Journal Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const("Cash Receipts"));
        }
        field(5; "Salary Journal Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Salary Journal Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Salary Journal Template", "Salary Journal Template");
                UserTemp.SetRange(UserTemp."Salary Journal Batch", "Salary Journal Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Salary Journal Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(6; "Default  Bank"; Code[20])
        {
            TableRelation = "Bank Account" where("Bank Type" = filter(Cashier | Treasury));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Default  Bank", "Default  Bank");
                if UserTemp.FindFirst then begin
                    repeat
                        if UserTemp.UserID <> Rec.UserID then begin
                            Error('Please note that another user has been assigned the same bank.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(7; "Loans Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const("Cash Receipts"));
        }
        field(8; "Loans Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Loans Template"));
        }
        field(9; "Check Off Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const("Cash Receipts"));
        }
        field(10; "Check Off Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Check Off Template"));
        }
        field(11; "Max. Deposit Limit"; Decimal)
        {
        }
        field(12; "Max. Withdrawal Limit"; Decimal)
        {
        }
        field(13; "Max. Cashier Withholding"; Decimal)
        {
        }
        field(14; "Min. Balance"; Decimal)
        {
        }
        field(15; "Member No."; Code[20])
        {
            TableRelation = Members;

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Member No.", "Member No.");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Member No." <> '') then begin
                            Error('Please note that another user has been assigned the same member No.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(16; "Bankers Cheque Account"; Code[20])
        {
            TableRelation = "Bank Account" where("Bank Type" = filter(Normal));
        }
        field(17; Type; Option)
        {
            OptionCaption = ' ,Cashier,Treasury';
            OptionMembers = " ",Cashier,Treasury;

            trigger OnValidate()
            begin
                "Default  Bank" := '';
            end;
        }
        field(18; "MPESA Disbursement A/c"; Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(19; "Cheque Disbursement A/c"; Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(20; "Bills Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const(General));
        }
        field(21; "Bills Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Bills Template"));
        }
        field(22; "Over Draft Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const("Cash Receipts"));
        }
        field(23; "Over Draft Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Cashier Journal Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Over Draft Template", "Over Draft Template");
                UserTemp.SetRange(UserTemp."Over Draft Batch", "Over Draft Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Over Draft Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(24; "No of Open Transactions"; Integer)
        {
        }
        field(25; "Interest Account Template"; Code[20])
        {
            Caption = 'Interest Account Template';
            TableRelation = "Gen. Journal Template".Name where(Type = const(General));
        }
        field(26; "Interest Account Batch"; Code[20])
        {
            Caption = 'Interest Account Batch';
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Interest Account Template"));
        }
        field(27; "Transfer Journal Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const("Cash Receipts"));
        }
        field(28; "Transfer Journal Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Transfer Journal Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Transfer Journal Template", "Transfer Journal Template");
                UserTemp.SetRange(UserTemp."Transfer Journal Batch", "Transfer Journal Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Transfer Journal Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(29; "Excess Account"; Code[20])
        {
            TableRelation = Customer."No." where("Account Type" = const("Cashier Excess"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Excess Account", "Excess Account");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Excess Account" <> '') then begin
                            Error('Please note that another user has been assigned the same Account');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(30; "Shortage Account"; Code[20])
        {
            TableRelation = Customer."No." where("Account Type" = const("Cashier Shortage"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Shortage Account", "Shortage Account");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Shortage Account" <> '') then begin
                            Error('Please note that another user has been assigned the same Account');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(31; "Cheque Clearance Account"; Code[20])
        {
            TableRelation = "Bank Account" where("Bank Type" = filter(Normal));
        }
        field(32; "ATM Charges Journal Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const(Purchases));
        }
        field(33; "ATM Charges Journal Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("ATM Charges Journal Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Salary Journal Template", "Salary Journal Template");
                UserTemp.SetRange(UserTemp."Salary Journal Batch", "Salary Journal Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Salary Journal Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(34; "Cheque Discounting Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const("Cash Receipts"));
        }
        field(35; "Cheque Discounting Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Cheque Discounting Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Cheque Discounting Template", "Cheque Discounting Template");
                UserTemp.SetRange(UserTemp."Cheque Discounting Batch", "Cheque Discounting Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Cheque Discounting Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;

            end;
        }
        field(36; "Supervisor Mobile No"; Code[13])
        {
            CharAllowed = '0123456789';
        }
        field(37; "Supervisor E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(38; "Autorecovery Journal Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const(Purchases));
        }
        field(39; "Autorecovery Journal Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Autorecovery Journal Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Salary Journal Template", "Salary Journal Template");
                UserTemp.SetRange(UserTemp."Salary Journal Batch", "Salary Journal Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Salary Journal Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
        field(40; "Accrual. Fee.Journal Template"; Code[20])
        {
            TableRelation = "Gen. Journal Template".Name where(Type = const(Purchases));
        }
        field(41; "Accrual. Fee. Journal Batch"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Accrual. Fee.Journal Template"));

            trigger OnValidate()
            begin
                UserTemp.Reset;
                UserTemp.SetRange(UserTemp."Salary Journal Template", "Salary Journal Template");
                UserTemp.SetRange(UserTemp."Salary Journal Batch", "Salary Journal Batch");
                if UserTemp.FindFirst then begin
                    repeat
                        if (UserTemp.UserID <> Rec.UserID) and ("Salary Journal Batch" <> '') then begin
                            Error('Please note that another user has been assigned the same batch.');
                        end;
                    until UserTemp.Next = 0;
                end;
            end;
        }
    }

    keys
    {
        key(Key1; UserID)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; UserID, "Default  Bank", Type)
        {
        }
    }

    var
        LoginMgt: Codeunit "User Management";
        UserTemp: Record "Banking User Template";
}
