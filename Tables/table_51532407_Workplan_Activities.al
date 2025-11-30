#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532407 "Workplan Activities"
{
    DataCaptionFields = "Activity Code", "Workplan Code";
    DrillDownPageID = "Workplan Activities";
    LookupPageID = "Workplan Activities";

    fields
    {
        field(1; "Activity Code"; Code[100])
        {
            Caption = 'Activity Code';
        }
        field(2; "Activity Description"; Text[250])
        {
        }
        field(3; "Account Type"; Option)
        {
            Caption = 'Account Type';
            OptionMembers = Posting,Heading,Total,"Begin-Total","End-Total";
        }
        field(4; Indentation; Integer)
        {
            Caption = 'Indentation';
            MinValue = 0;
        }
        field(5; Totaling; Text[250])
        {
            Caption = 'Totaling';
            TableRelation = "Workplan Activities";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                /*IF NOT ("Account Type" IN ["Account Type"::Total,"Account Type"::"End-Total"]) THEN
                  FIELDERROR("Account Type");
                CALCFIELDS(Balance);*/

            end;
        }
        field(6; "Business Unit Filter"; Code[10])
        {
            Caption = 'Business Unit Filter';
            FieldClass = FlowFilter;
            TableRelation = "Business Unit";
        }
        field(7; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(9; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(10; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(11; "Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
        }
        field(12; "Shortcut Dimension 4 Code"; Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
        }
        field(13; "Workplan Code"; Code[60])
        {
            TableRelation = Workplan."Workplan Code" where(Blocked = const(false));
        }
        field(14; "Converted to Budget"; Boolean)
        {
        }
        field(15; "Strategic Plan Code"; Code[20])
        {

            trigger OnValidate()
            begin
                /*
                strategic.RESET;
                strategic.SETRANGE(strategic."Employee Code","Strategic Plan Code");
                IF Medium.FIND('-') THEN BEGIN
                  "Strategic Plan Desc":=FORMAT(strategic."Basic Pay");
                END
                */

            end;
        }
        field(16; "Strategic Plan Desc"; Text[100])
        {
        }
        field(17; "Medium term Plan Code"; Code[60])
        {

            trigger OnValidate()
            begin
                /*
                Medium.RESET;
                Medium.SETRANGE(Medium.Code,"Medium term Plan Code");
                IF Medium.FIND('-') THEN BEGIN
                  "Medium term  Plan Desc":=Medium.Description;
                END
                */

            end;
        }
        field(18; "Medium term  Plan Desc"; Text[100])
        {
        }
        field(19; "PC Code"; Code[60])
        {

            trigger OnValidate()
            begin
                /*
                PC.RESET;
                PC.SETRANGE(PC."PC Code","PC Code");
                IF PC.FIND('-') THEN BEGIN
                  "PC Name":=PC."PC Activities";
                END
                */

            end;
        }
        field(20; "PC Name"; Text[100])
        {
        }
        field(21; "Workplan Description"; Text[150])
        {
            CalcFormula = lookup(Workplan."Workplan Description" where("Workplan Code" = field("Activity Code")));
            FieldClass = FlowField;
        }
        field(22; "Amount to Transfer"; Decimal)
        {
        }
        field(23; "Uploaded to Procurement Workpl"; Boolean)
        {
            Caption = 'Uploaded to Procurement Workplan';
        }
        field(24; "Date to Transfer"; Date)
        {

            trigger OnValidate()
            begin
                //Added to ensure that Dates to be transfered are within budetary Control Dates
                if "Date to Transfer" <> 0D then begin
                    BudgetControl.Reset;
                    if BudgetControl.Get then begin
                        //  MESSAGE(FORMAT("Date to Transfer" ));
                        if ("Date to Transfer" < BudgetControl."Current Budget Start Date") or ("Date to Transfer" > BudgetControl."Current Budget End Date")
                       then begin
                            Error(Text002, "Date to Transfer", BudgetControl."Current Budget Start Date", BudgetControl."Current Budget End Date");
                        end;
                    end;
                end;
            end;
        }
        field(25; Description; Text[100])
        {
            Editable = false;
        }
        field(26; "Converted to Budget by:"; Text[100])
        {
        }
        field(35; Status; Option)
        {
            OptionMembers = Pending,"Pending Approval",Approved,Cancelled;
        }
        field(50000; "Default RFP Code"; Code[60])
        {
            TableRelation = "PR Period Transactions";
        }
        field(50001; "Proc. Method No."; Code[20])
        {
            Caption = 'Procurement Method';
            TableRelation = "Procurement Methods";
        }
        field(50002; "Budgeted Amount"; Decimal)
        {
            CalcFormula = sum("Workplan Entry".Amount where("Activity Code" = field("Activity Code")));
            Caption = 'Current Budgeted Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; Quantity; Decimal)
        {
        }
        field(50004; "Expense Code"; Code[30])
        {
            TableRelation = "Expense Code".Code;
        }
        field(50005; "No."; Code[50])
        {
            TableRelation = if (Type = const("G/L Account")) "G/L Account" where(Blocked = const(false),
                                                                                "Expense Code" = field("Expense Code"))
            else if (Type = const(Item)) Item where(Blocked = const(false));

            trigger OnValidate()
            begin
                if Type = Type::Item then begin
                    Item.Reset;
                    if Item.Get("No.") then begin
                        Description := Item.Description;
                    end else begin
                        Description := '';
                    end;
                end;

                if Type = Type::"G/L Account" then begin
                    GLAccount.Reset;
                    if GLAccount.Get("No.") then begin
                        Description := GLAccount.Name;
                    end else begin
                        Description := '';
                    end;
                end;
            end;
        }
        field(50006; Type; Option)
        {
            OptionCaption = ' ,G/L Account,Item';
            OptionMembers = " ","G/L Account",Item;
        }
        field(50007; "Budget Filter"; Code[10])
        {
        }
        field(50008; "Global Dimension 1 Filter"; Code[10])
        {
        }
        field(50009; "Global Dimension 2 Filter"; Code[10])
        {
        }
        field(50010; Unit; Text[100])
        {
        }
        field(50011; "Source Of Funds"; Text[100])
        {
        }
        field(50012; category; Text[100])
        {
        }
        field(50013; "Unit of Cost"; Decimal)
        {
        }
        field(50014; "Global Dimesnsion 2 Code"; Code[20])
        {
            Description = 'Stores the reference to the first global dimension in the database';
        }
        field(50015; "Unit of Measure"; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; "Activity Code")
        {
            Clustered = true;
        }
        key(Key2; "Shortcut Dimension 2 Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Item: Record Item;
        GLAccount: Record "G/L Account";
        WorkplanActivities: Record "Workplan Activities";
        BudgetControl: Record "Budgetary Control Setup";
        Text002: label 'The current date [%1 ] does not fall within the Budget Dates. Current Budget Dates are between [%2 upto %3]';
}
