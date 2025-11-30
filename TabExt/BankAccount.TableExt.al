#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532067 tableextension70000037 extends "Bank Account" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "County(Field 92)".

        modify("Bank Branch No.")
        {
            TableRelation = "Bank Code Structure"."Branch Code" where ("Bank Code"=field("Bank No."));
        }
        modify("Check Report ID")
        {
            TableRelation = AllObj."Object ID" where ("Object Type"=const(Report));
        }

        //Unsupported feature: Code Insertion on ""Bank Acc. Posting Group"(Field 21)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
            /*
            TestNoEntriesExist("Bank Acc. Posting Group");
            */
        //end;


        //Unsupported feature: Code Insertion on ""Bank Branch No."(Field 101)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //var
            //BankCodeStructure: Record "Bank Code Structure";
        //begin
            /*
            BankCodeStructure.RESET;
            BankCodeStructure.SETRANGE(BankCodeStructure."Branch Code","Bank Branch No.");
            IF BankCodeStructure.FIND('-') THEN
             "Bank Branch Name":=BankCodeStructure.Branch;
            */
        //end;
        field(39005975;"Bank Type";Option)
        {
            OptionCaption = 'Normal,Cash,Fixed Deposit,SMPA,Chq Collection,Cashier,Treasury';
            OptionMembers = Normal,Cash,"Fixed Deposit",SMPA,"Chq Collection",Cashier,Treasury;

            trigger OnValidate()
            begin

                Rec.TestNoEntriesExist(Rec.FieldCaption(Rec."Bank Type"));
            end;
        }
        field(39005976;"Pending Voucher Amount";Decimal)
        {
        }
        field(39005977;"Responsibility Center";Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility CenterBR";

            trigger OnValidate()
            begin
                if not UserMgt.CheckRespCenter(1,Rec."Responsibility Center") then
                  Error(
                    Text005,
                    RespCenter.TableCaption,UserMgt.GetPurchasesFilter);
            end;
        }
        field(39005978;"Bank Branch Name";Text[250])
        {
        }
        field(39005979;"Bank No.";Code[10])
        {
            TableRelation = "Bank Code Structure"."Bank Code";
        }
        field(39005980;"Previous Statement No.";Code[10])
        {
        }
        field(39005981;"Teller Type";Option)
        {
            OptionCaption = ' ,Cashier,Agent';
            OptionMembers = " ",Cashier,Agent;
        }
        field(39005982;"Reconciliation Type";Option)
        {
            OptionCaption = ' ,Auto,Manual';
            OptionMembers = " ",Auto,Manual;
        }
    }


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        "Last Date Modified" := TODAY;

        IF (Name <> xRec.Name) OR
        #4..21
        THEN BEGIN
          MODIFY;
          UpdateContFromBank.OnModify(Rec);
          IF NOT FIND THEN BEGIN
            RESET;
            IF FIND THEN;
          END;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..24
        END;
        */
    //end;

    procedure TestNoEntriesExist(CurrentFieldName: Text[100])
    var
        ItemLedgEntry: Record "Bank Account Ledger Entry";
    begin

         //To prevent change of field
         ItemLedgEntry.SetCurrentkey(ItemLedgEntry."Bank Account No.");
        ItemLedgEntry.SetRange("Bank Account No.",Rec."No.");
        if ItemLedgEntry.Find('-') then
          Error(
            Text006,
            CurrentFieldName);
    end;

    var
        UserMgt: Codeunit "User Setup Management BR";
        RespCenter: Record "Responsibility CenterBR";
        BankLedEntry: Record "Bank Account Ledger Entry";
        Text006: label 'You cannot change %1 because there are one or more ledger entries for this bank account.';
        Text005: label 'Your identification is set up to process from %1 %2 only.';
}
