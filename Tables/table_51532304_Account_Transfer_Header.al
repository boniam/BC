#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532304 "Account Transfer Header"
{
    DrillDownPageID = "Account Transfer List";
    LookupPageID = "Account Transfer List";

    fields
    {
        field(1; No; Code[10])
        {

            trigger OnValidate()
            begin
                if No <> xRec.No then begin
                    NoSetup.Get(0);
                    NoSeriesMgt.TestManual(No);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Transaction Date"; Date)
        {
        }
        field(3; "Transaction Type"; Code[20])
        {
            TableRelation = "Transaction Types".Code where(Type = const(Transfers));
        }
        field(4; Posted; Boolean)
        {
            Editable = false;
        }
        field(5; "No. Series"; Code[20])
        {
        }
        field(6; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility CenterBR";
        }
        field(7; Remarks; Text[50])
        {
        }
        field(8; Status; Option)
        {
            Editable = true;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(9; "Created By"; Code[80])
        {
            Editable = false;
            TableRelation = "User Setup";
        }
        field(10; "Transaction Time"; Time)
        {
            Editable = false;
        }
        field(11; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
        }
        field(12; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(13; "Total Debits"; Decimal)
        {
            CalcFormula = sum("Account Transfer Source"."Source Amount" where("No." = field(No)));
            FieldClass = FlowField;
        }
        field(14; "Total Credits"; Decimal)
        {
            CalcFormula = sum("Account Transfer Destination"."Destination Amount" where("No." = field(No)));
            FieldClass = FlowField;
        }
        field(15; "Member No"; Code[20])
        {
            TableRelation = Members;

            trigger OnValidate()
            begin

                TransSource.Reset;
                TransSource.SetRange(TransSource."No.", No);
                if TransSource.Find('-') then
                    TransSource.DeleteAll;

                TransDestin.Reset;
                TransDestin.SetRange(TransDestin."No.", No);
                if TransDestin.Find('-') then
                    TransDestin.DeleteAll;
                //Savings
                SavingsREC.Reset;
                SavingsREC.SetRange(SavingsREC."Member No.", "Member No");
                if SavingsREC.Find('-') then begin
                    repeat

                        if (SavingsREC."Product Category" = SavingsREC."product category"::"Junior Savings") or
                          (SavingsREC."Product Category" = SavingsREC."product category"::" ") then begin

                            TransSource.Init;
                            TransSource."Entry No." := TransSource."Entry No." + 1;
                            TransSource."No." := No;
                            TransSource."Source Account Type" := TransSource."source account type"::Savings;
                            TransSource."Source Account No." := SavingsREC."No.";
                            TransSource."Source Account Name" := SavingsREC.Name;
                            TransSource."Product Name" := SavingsREC."Product Name";
                            TransSource."Product Code" := SavingsREC."Product Type";
                            TransSource.Insert(true);
                            TransSource.Validate(TransSource."Source Account No.");
                            TransSource.Modify;
                        end;

                        if (SavingsREC."Product Category" <> SavingsREC."product category"::"Registration Fee")
                           then begin
                            TransDestin.Init;
                            TransDestin."Entry No." := TransDestin."Entry No." + 1;
                            TransDestin."No." := No;
                            TransDestin."Destination Account Type" := TransDestin."destination account type"::Savings;
                            TransDestin."Destination Account No." := SavingsREC."No.";
                            TransDestin."Destination Account Name" := SavingsREC.Name;
                            TransDestin."Product Name" := SavingsREC."Product Name";
                            TransDestin."Product Code" := SavingsREC."Product Type";
                            TransDestin.Insert(true);
                            TransDestin.Validate(TransDestin."Destination Account No.");
                            TransDestin.Modify;
                        end;

                    until SavingsREC.Next = 0;
                end;

                //Savings

                //Credit
                CreditREC.Reset;
                CreditREC.SetRange(CreditREC."Member No.", "Member No");
                if CreditREC.Find('-') then begin
                    repeat
                        CreditREC.CalcFields(CreditREC.Balance);

                        if CreditREC.Balance > 0 then begin
                            TransDestin.Init;
                            TransDestin."Entry No." := TransDestin."Entry No." + 1;
                            TransDestin."No." := No;
                            TransDestin."Destination Account Type" := TransDestin."destination account type"::Credit;
                            TransDestin."Destination Account No." := CreditREC."No.";
                            TransDestin."Destination Account Name" := CreditREC.Name;
                            TransDestin."Product Name" := CreditREC."Product Name";
                            TransDestin."Product Code" := CreditREC."Product Type";
                            TransDestin.Insert(true);
                            TransDestin.Validate(TransDestin."Destination Account No.");
                            TransDestin.Modify;
                        end;


                    until CreditREC.Next = 0;
                end;
                //Credit
            end;
        }
        field(16; "Transfer Type"; Option)
        {
            OptionCaption = 'Self,Other';
            OptionMembers = Self,Other;

            trigger OnValidate()
            begin
                if "Transfer Type" = "transfer type"::Other then begin
                    TransDestin.Reset;
                    TransDestin.SetRange(TransDestin."No.", No);
                    if TransDestin.Find('-') then
                        TransDestin.DeleteAll
                end else begin

                    SavingsREC.Reset;
                    SavingsREC.SetRange(SavingsREC."Member No.", "Member No");
                    SavingsREC.SetFilter(SavingsREC."Product Category", '<>%1', SavingsREC."product category"::"Registration Fee");
                    if SavingsREC.Find('-') then begin
                        repeat
                            TransDestin.Init;
                            TransDestin."Entry No." := TransDestin."Entry No." + 1;
                            TransDestin."No." := No;
                            TransDestin."Destination Account Type" := TransDestin."destination account type"::Savings;
                            TransDestin."Destination Account No." := SavingsREC."No.";
                            TransDestin."Destination Account Name" := SavingsREC.Name;
                            TransDestin."Product Name" := SavingsREC."Product Name";
                            TransDestin."Product Code" := SavingsREC."Product Type";
                            TransDestin.Insert(true);
                            TransDestin.Validate(TransDestin."Destination Account No.");
                            TransDestin.Modify;
                        until SavingsREC.Next = 0;
                    end;

                    //Credit
                    CreditREC.Reset;
                    CreditREC.SetRange(CreditREC."Member No.", "Member No");
                    if CreditREC.Find('-') then begin
                        repeat

                            CreditREC.CalcFields(CreditREC.Balance);

                            if CreditREC.Balance > 0 then begin
                                TransDestin.Init;
                                TransDestin."Entry No." := TransDestin."Entry No." + 1;
                                TransDestin."No." := No;
                                TransDestin."Destination Account Type" := TransDestin."destination account type"::Credit;
                                TransDestin."Destination Account No." := CreditREC."No.";
                                TransDestin."Destination Account Name" := CreditREC.Name;
                                TransDestin."Product Name" := CreditREC."Product Name";
                                TransDestin."Product Code" := CreditREC."Product Type";
                                TransDestin.Insert(true);
                                TransDestin.Validate(TransDestin."Destination Account No.");
                                TransDestin.Modify;
                            end;

                        until CreditREC.Next = 0;
                    end;
                    //Credit

                end;

            end;
        }
        field(17; "Authorizer User ID"; Code[30])
        {
        }
        field(18; "Authorizer Payroll Number"; Code[10])
        {
            TableRelation = "HR Employees"."No.";

            trigger OnValidate()
            var
                HREmployees: Record "HR Employees";
            begin
                if HREmployees.Get("Authorizer Payroll Number") then
                    "Authorizer User ID" := HREmployees."User ID";
            end;
        }
    }

    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if Posted then
            Error('Cannot delete posted or approved batch');
    end;

    trigger OnInsert()
    begin
        if No = '' then begin
            NoSetup.Get;
            NoSetup.TestField(NoSetup."Account Transfer Nos");
            NoSeriesMgt.InitSeries(NoSetup."Account Transfer Nos", xRec."No. Series", 0D, No, "No. Series");
        end;
        "Transaction Date" := Today;
        "Transaction Time" := Time;
        "Created By" := UserId;



        UserSetup.Reset;
        UserSetup.SetRange(UserSetup."User ID", UserId);
        if UserSetup.Find('-') then begin
            UserSetup.TestField(UserSetup."Global Dimension 1 Code");
            UserSetup.TestField(UserSetup."Global Dimension 2 Code");
            UserSetup.TestField(UserSetup."Responsibility Centre");
            "Global Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
            "Global Dimension 2 Code" := UserSetup."Global Dimension 2 Code";
            "Responsibility Center" := UserSetup."Responsibility Centre";
        end;
    end;

    trigger OnModify()
    begin
        if Posted then
            Error('Cannot modify a posted batch');
    end;

    trigger OnRename()
    begin
        if Posted then
            Error('Cannot rename a posted batch');
    end;

    var
        NoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        SavingsREC: Record "Savings Accounts";
        TransSource: Record "Account Transfer Source";
        TransDestin: Record "Account Transfer Destination";
        CreditREC: Record "Credit Accounts";
}
