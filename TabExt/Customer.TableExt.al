#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532036 tableextension70000006 extends Customer
{

    //Unsupported feature: Property Modification (Permissions) on "Customer(Table 18)".

    fields
    {

        //Unsupported feature: Property Modification (Data type) on "County(Field 92)".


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

        TestNoEntriesExist(FIELDCAPTION(Name));
        IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN
          "Search Name" := Name;
        */
        //end;


        //Unsupported feature: Code Insertion on ""Phone No."(Field 9)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        "Phone No.":=DELCHR("Phone No.",'=','A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|-|_');
        */
        //end;


        //Unsupported feature: Code Insertion on ""Customer Posting Group"(Field 21)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*

        TestNoEntriesExist(FIELDCAPTION("Customer Posting Group"));
        */
        //end;


        //Unsupported feature: Code Modification on ""Gen. Bus. Posting Group"(Field 88).OnValidate".

        //trigger  Bus()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group" THEN
          IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN
            VALIDATE("VAT Bus. Posting Group",GenBusPostingGrp."Def. VAT Bus. Posting Group");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3

        //Prevent Changing once entries exist
        TestNoEntriesExist(FIELDCAPTION("Gen. Bus. Posting Group"));
        */
        //end;


        //Unsupported feature: Code Insertion on ""E-Mail"(Field 102)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        IF "E-Mail" <> '' THEN
        IsValidEmailAddress("E-Mail");
        */
        //end;


        //Unsupported feature: Code Modification on ""IC Partner Code"(Field 119).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF xRec."IC Partner Code" <> "IC Partner Code" THEN BEGIN
          IF NOT CustLedgEntry.SETCURRENTKEY("Customer No.",Open) THEN
            CustLedgEntry.SETCURRENTKEY("Customer No.");
          CustLedgEntry.SETRANGE("Customer No.","No.");
          CustLedgEntry.SETRANGE(Open,TRUE);
          IF CustLedgEntry.FINDLAST THEN
            ERROR(Text012,FIELDCAPTION("IC Partner Code"),TABLECAPTION);

          CustLedgEntry.RESET;
          CustLedgEntry.SETCURRENTKEY("Customer No.","Posting Date");
          CustLedgEntry.SETRANGE("Customer No.","No.");
          AccountingPeriod.SETRANGE(Closed,FALSE);
          IF AccountingPeriod.FINDFIRST THEN BEGIN
            CustLedgEntry.SETFILTER("Posting Date",'>=%1',AccountingPeriod."Starting Date");
            IF CustLedgEntry.FINDFIRST THEN
              IF NOT CONFIRM(Text011,FALSE,TABLECAPTION) THEN
                "IC Partner Code" := xRec."IC Partner Code";
          END;
        END;

        IF "IC Partner Code" <> '' THEN BEGIN
        #22..29
          ICPartner."Customer No." := '';
          ICPartner.MODIFY;
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        IF xRec."IC Partner Code" <> "IC Partner Code" THEN BEGIN
        #10..12
          IF AccountingPeriod.FINDFIRST THEN
            CustLedgEntry.SETFILTER("Posting Date",'>=%1',AccountingPeriod."Starting Date");
          IF CustLedgEntry.FINDFIRST THEN
            IF NOT CONFIRM(Text011,FALSE,TABLECAPTION) THEN
              "IC Partner Code" := xRec."IC Partner Code";

          CustLedgEntry.RESET;
        #2..7
        #19..32
        */
        //end;


        //Unsupported feature: Code Modification on ""Primary Contact No."(Field 5049).OnLookup".

        //trigger "(Field 5049)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ContBusRel.SETCURRENTKEY("Link to Table","No.");
        ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Customer);
        ContBusRel.SETRANGE("No.","No.");
        #4..7

        IF "Primary Contact No." <> '' THEN
          IF Cont.GET("Primary Contact No.") THEN ;
        IF PAGE.RUNMODAL(0,Cont) = ACTION::LookupOK THEN BEGIN
          TempCust.COPY(Rec);
          FIND;
          TRANSFERFIELDS(TempCust,FALSE);
          VALIDATE("Primary Contact No.",Cont."No.");
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        IF PAGE.RUNMODAL(0,Cont) = ACTION::LookupOK THEN
          VALIDATE("Primary Contact No.",Cont."No.");
        */
        //end;
        field(50000; "Account Type"; Option)
        {
            OptionMembers = " ","Travel Advance",Partner,"Staff Advance",Others,"Training Advance",Employer,"Cashier Excess","Cashier Shortage";

            trigger OnValidate()
            begin
                //Prevent Changing once entries exist
                //TestNoEntriesExist(FIELDCAPTION("Account Type"));
            end;
        }
        field(50001; "Employee Job Group"; Code[10])
        {
            TableRelation = "Employee Statistics Group".Code;
        }
        field(50002; "Document Limit"; Integer)
        {
        }
        field(50003; "Advice Method"; Option)
        {
            OptionCaption = ' ,Changes,Everything';
            OptionMembers = " ",Changes,Everything;
        }
        field(50004; "Internal Staff Employer"; Boolean)
        {
        }
        field(50005; "Member No."; Code[20])
        {
            TableRelation = Members."No.";
        }
        field(50006; Status; Option)
        {
            OptionCaption = 'New,Pending Approval,Approved';
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(50007; "Dont Charge Transactions"; Boolean)
        {
        }
        field(50008; "Loan Qualification"; Option)
        {
            OptionCaption = 'Basic Pay,Gross Pay,Standing Order';
            OptionMembers = "Basic Pay","Gross Pay","Standing Order";
        }
        field(50009; "Payroll No."; Code[10])
        {
            TableRelation = "HR Employees"."No.";
        }
        field(50010; "Monthly Rent"; Decimal)
        {
        }
        field(50011; "Rent Due"; Decimal)
        {
        }
    }


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    "Last Date Modified" := TODAY;

    IF (Name <> xRec.Name) OR
    #4..23
    THEN BEGIN
      MODIFY;
      UpdateContFromCust.OnModify(Rec);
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
    #1..26
      IF FIND THEN;
    END;
    */
    //end;

    local procedure "**Coretec**"()
    begin
    end;

    procedure TestNoEntriesExist(CurrentFieldName: Text[100])
    var
        ItemLedgEntry: Record "Cust. Ledger Entry";
        Text016: label 'You cannot change the contents of the %1 field because this %2 has one or more posted ledger entries.';
    begin
        //To prevent change of field
        ItemLedgEntry.SetCurrentkey(ItemLedgEntry."Customer No.");
        ItemLedgEntry.SetRange("Customer No.", Rec."No.");
        if ItemLedgEntry.Find('-') then
            Error(
              Text016,
              CurrentFieldName);

    end;

    local procedure IsValidEmailAddress(Mail: Text[80])
    var
        Pos1: Integer;
        Pos2: Integer;
    begin
        Pos1 := 0;
        Pos1 := StrPos(Mail, '@');
        if Pos1 = 0 then begin
            Error(Text016);
        end;

        Pos2 := 0;
        Pos2 := StrPos(Mail, '.');
        if Pos2 = 0 then begin
            Error(Text016);
        end;
    end;

    var
        Text016: label 'Invalid E-Mail Address';
}
