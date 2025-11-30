#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532034 tableextension70000004 extends "G/L Account"
{
    fields
    {

        //Unsupported feature: Property Modification (CalcFormula) on ""Net Change"(Field 32)".


        //Unsupported feature: Property Modification (CalcFormula) on ""Budgeted Amount"(Field 33)".


        //Unsupported feature: Code Modification on "Name(Field 2).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN
          "Search Name" := Name;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN
          "Search Name" := Name;

        //Prevent Changing once entries exist
        //TestNoEntriesExist(FIELDCAPTION(Name));
        */
        //end;


        //Unsupported feature: Code Modification on ""Income/Balance"(Field 9).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF ("Income/Balance" = "Income/Balance"::"Balance Sheet") AND ("Cost Type No." <> '') THEN BEGIN
          IF CostType.GET("No.") THEN BEGIN
            CostType."G/L Account Range" := '';
            CostType.MODIFY;
          END;
          "Cost Type No." := '';
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7

        //Prevent Changing once entries exist
        TestNoEntriesExist(FIELDCAPTION("Income/Balance"));
        */
        //end;


        //Unsupported feature: Code Insertion on ""Direct Posting"(Field 14)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*

        //Prevent Changing once entries exist
        //TestNoEntriesExist(FIELDCAPTION("Direct Posting"));
        */
        //end;
        field(50000; "Budget Controlled"; Boolean)
        {
        }
        // field(50001;"Account Category";Option)
        // {
        //     OptionMembers = " ","Capital Fund","Revaluation Reserve","Revenue Reserve","Year PL ","Prior year","Long Term Liability","Current Liability","Fixed Asset","Current Asset",Revenue,"Direct Costs",Expense;

        //TODO ALL     trigger OnValidate()
        //     begin
        //         //Prevent Changing once entries exist
        //         Rec.TestNoEntriesExist(Rec.FieldCaption(Rec."Account Category"));
        //     end;
        // }
        field(50002; "Global Dimension 3 Filter"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Global Dimension 3 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
        }
        field(50003; "Global Dimension 4 Filter"; Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Global Dimension 4 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
        }
        field(50004; "Expense Code"; Code[10])
        {
            TableRelation = "Expense Code";

            trigger OnValidate()
            begin
                //Expense code only applicable if account type is posting and Budgetary control is applicable
                Rec.TestField(Rec."Account Type", Rec."account type"::Posting);
                Rec.TestField(Rec."Budget Controlled", true);
            end;
        }
        field(50005; "Grant Expense"; Boolean)
        {
        }
        field(50006; "Budget Control Account"; Code[20])
        {
            TableRelation = "G/L Account";

            trigger OnValidate()
            var
                GLAcc: Record "G/L Account";
            begin
                if GLAcc.Get(Rec."Budget Control Account") then begin
                    if GLAcc."Account Type" <> GLAcc."account type"::Total then
                        Error('The Budget Control Account can only be of Account Type Total');
                end;
            end;
        }
        field(50007; "Budget Reporting"; Boolean)
        {
        }
        //TODO field(50008; "Dimension Set ID Filter"; Integer)
        // {
        //     Editable = false;
        //     FieldClass = FlowFilter;
        //     TableRelation = "Dimension Set Entry"."Dimension Set ID";
        // }
        field(50090; "Active accounts Balance"; Decimal)
        {
            FieldClass = Normal;
        }
        field(39004249; "Tea Proceeds"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("G/L Entry".Amount where("G/L Account No." = field("No."),
                                                        "G/L Account No." = field(filter(Totaling)),
                                                        "Business Unit Code" = field("Business Unit Filter"),
                                                        "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                        "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                        "Document No." = field("Document Filter")));
            Caption = 'Tea Proceeds';
            Editable = false;
            FieldClass = FlowField;
        }
        field(39004250; "Document Filter"; Code[20])
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(39004251; Bills; Boolean)
        {
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    MoveEntries.MoveGLEntries(Rec);

    GLBudgetEntry.SETCURRENTKEY("Budget Name","G/L Account No.");
    #4..18
    AnalysisViewBudgetEntry.DELETEALL;

    DimMgt.DeleteDefaultDim(DATABASE::"G/L Account","No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    //TestNoEntriesExist(FIELDCAPTION(Name));

    #1..21
    */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    "Last Date Modified" := TODAY;

    IF CostAccSetup.GET THEN
      CostAccMgt.UpdateCostTypeFromGLAcc(Rec,xRec,1);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    //TestNoEntriesExist(FIELDCAPTION(Name));
    */
    //end;

    local procedure "***CoreTEC***"()
    begin
    end;

    procedure TestNoEntriesExist(CurrentFieldName: Text[100])
    var
        GLLedgEntry: Record "G/L Entry";
    begin
        //To prevent change of field
        GLLedgEntry.SetCurrentkey(GLLedgEntry."G/L Account No.");
        GLLedgEntry.SetRange("G/L Account No.", Rec."No.");
        if GLLedgEntry.Find('-') then
            Error(
              // Text000,
              CurrentFieldName);
    end;
}
