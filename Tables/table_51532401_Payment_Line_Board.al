#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532401 "Payment Line Board"
{

    fields
    {
        field(1; "Document No"; Code[20])
        {
            NotBlank = true;
        }
        field(2; "Payment Types"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Receipts and Payment Types".Code;

            trigger OnValidate()
            begin

                RecTypes.Reset;
                RecTypes.SetRange(RecTypes.Code, "Payment Types");
                if RecTypes.Find('-') then begin
                    Description := RecTypes.Description;
                    if RecTypes."G/L Account" = '' then
                        Error('The G/L account no. must be specified')
                    else
                        "G/L Account No." := RecTypes."G/L Account";
                end;
                Validate(Amount);
                getDestinationRateAndAmounts;
            end;
        }
        field(3; "Transaction Type"; Option)
        {
            OptionCaption = ' ,Repayment,Deposits Contribution,Rejoining Fee,Registration Fee,Insurance Contribution,Shares Capital,Investment,Un-allocated Funds';
            OptionMembers = " ",Repayment,"Deposits Contribution","Rejoining Fee","Registration Fee","Insurance Contribution","Shares Capital",Investment,"Un-allocated Funds";
        }
        field(4; "Loan No."; Code[20])
        {
        }
        field(5; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                ReceiptsPayments.Reset;
                ReceiptsPayments.SetRange(ReceiptsPayments.Code, "Payment Types");
                ReceiptsPayments.FindFirst;
                if TariffCodes.Get(ReceiptsPayments."Withholding Tax Code") then
                    "W/Tax Amount" := TariffCodes.Percentage / 100 * Amount;
                "Net Amount" := Amount - "W/Tax Amount";
            end;
        }
        field(6; "W/Tax Amount"; Decimal)
        {
            Editable = false;
        }
        field(7; "Net Amount"; Decimal)
        {
            Editable = false;
        }
        field(8; "Amount Balance"; Decimal)
        {
            Enabled = false;
        }
        field(9; "Interest Balance"; Decimal)
        {
            Enabled = false;
        }
        field(10; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
                //  TODO "Dimension Set ID" := DimMgt.ValidateShortcutDimValues2(1,"Shortcut Dimension 1 Code","Dimension Set ID");
            end;
        }
        field(11; Description; Text[50])
        {
        }
        field(12; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
                //TODO  "Dimension Set ID" := DimMgt.ValidateShortcutDimValues2(2,"Shortcut Dimension 2 Code","Dimension Set ID");
            end;
        }
        field(13; "G/L Account No."; Code[20])
        {

            trigger OnValidate()
            begin
                GLAccount.Get("G/L Account No.");
                "Budgetary Control A/C" := GLAccount."Budget Controlled";
            end;
        }
        field(14; "Member No."; Code[20])
        {
            TableRelation = Members."No." where("Account Category" = const("Board Members"));

            trigger OnValidate()
            begin
                if Cust.Get("Member No.") then begin
                    "Member Name" := Cust.Name;
                end;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.", "Member No.");
                if SavingsAccounts.FindSet then
                    "Savings Account" := SavingsAccounts."No.";
                getDestinationRateAndAmounts();



                Member.Reset;
                Member.SetRange(Member."No.", "Member No.");
                if Member.Find('-') then begin
                    "Shortcut Dimension 1 Code" := Member."Global Dimension 1 Code";
                    "Shortcut Dimension 2 Code" := Member."Global Dimension 2 Code";

                end
            end;
        }
        field(15; "Member Name"; Text[30])
        {
        }
        field(16; "Savings Account"; Code[20])
        {
            Description = 'FOSA';
            TableRelation = "Savings Accounts"."No." where("Member No." = field("Member No."),
                                                            "Product Category" = const(" "));
        }
        field(17; "Perdiem Amount"; Decimal)
        {
        }
        field(18; "External DOC No"; Code[35])
        {
        }
        field(19; "SMS Sent"; Boolean)
        {
        }
        field(20; Committed; Boolean)
        {
        }
        field(21; "Budgetary Control A/C"; Boolean)
        {
        }
        field(90; "Employee Job Group"; Code[10])
        {
            Editable = false;
        }
        field(91; "Daily Rate(Amount)"; Decimal)
        {
        }
        field(480; "Dimension Set ID"; Integer)
        {
        }
        field(481; "Destination Code"; Code[20])
        {
            TableRelation = "Travel Destination"."Destination Code";

            trigger OnValidate()
            begin
                getDestinationRateAndAmounts();
            end;
        }
        field(482; "No of Days"; Decimal)
        {

            trigger OnValidate()
            begin
                getDestinationRateAndAmounts();
            end;
        }
        field(483; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(484; "Staff No."; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; "Document No", "Line No")
        {
            Clustered = true;
        }
        key(Key2; "Document No", "Member No.")
        {
            SumIndexFields = Amount, "Net Amount";
        }
    }

    fieldgroups
    {
    }

    var
        Loans: Record Loans;
        Cust: Record Members;
        ReceiptsPayments: Record "Receipts and Payment Types";
        RecTypes: Record "Receipts and Payment Types";
        SavingsAccounts: Record "Savings Accounts";
        TariffCodes: Record "Tariff Code s";
        DimMgt: Codeunit DimensionManagement;
        GLAccount: Record "G/L Account";
        Member: Record Members;
        HREmp: Record "HR Employees";


    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");
    end;


    procedure getDestinationRateAndAmounts()
    var
        Members: Record Members;
        HREmployees: Record "HR Employees";
        EmpGrade: Code[20];
        objDestRateEntry: Record "Destination Rate Entry";
    begin
        //Reset the brare fields
        "Daily Rate(Amount)" := 0;
        Amount := 0;

        if Members.Get("Member No.") then begin
            "Staff No." := Members."Payroll/Staff No./Farm No.";
            //Get the Emp No
            HREmployees.Reset;
            HREmployees.SetRange(HREmployees."No.", Members."Payroll/Staff No./Farm No.");
            if HREmployees.Find('-') then begin
                //EmpNo:=objCust."Employee Job Group"
                EmpGrade := HREmployees.Grade;
            end;



            //get the destination rate for the grade
            objDestRateEntry.Reset;
            objDestRateEntry.SetRange(objDestRateEntry."Employee Job Group", EmpGrade);
            objDestRateEntry.SetRange(objDestRateEntry."Destination Code", "Destination Code");
            objDestRateEntry.SetRange(objDestRateEntry."Advance Code", "Payment Types");
            if objDestRateEntry.Find('-') then begin
                "Daily Rate(Amount)" := objDestRateEntry."Daily Rate (Amount)";
                Validate(Amount, objDestRateEntry."Daily Rate (Amount)" * "No of Days");
            end;
        end
        else begin
            "Daily Rate(Amount)" := RecTypes.Amount;
            Amount := "Daily Rate(Amount)" * "No of Days";
        end;
    end;
}
