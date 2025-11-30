#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532037 tableextension70000007 extends Vendor 
{
    fields
    {

        //Unsupported feature: Property Insertion (Editable) on "Blocked(Field 39)".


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
            //Prevent Changing once entries exist
            //TestNoEntriesExist(FIELDCAPTION(Name));

            IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN
              "Search Name" := Name;
            */
        //end;


        //Unsupported feature: Code Insertion on ""Phone No."(Field 9)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
            /*

            "Phone No." := DELCHR("Phone No.",'=', 'abcdefghijklmnopqrstuvwxyz');
            */
        //end;


        //Unsupported feature: Code Insertion on ""Vendor Posting Group"(Field 21)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
            /*
            //Prevent Changing once entries exist
            TestNoEntriesExist(FIELDCAPTION("Vendor Posting Group"));
            TESTFIELD("KRA Pin No.");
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
            {//Prevent Changing once entries exist
            TestNoEntriesExist(FIELDCAPTION("Gen. Bus. Posting Group"));

            #1..3
            }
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
              IF NOT VendLedgEntry.SETCURRENTKEY("Vendor No.",Open) THEN
                VendLedgEntry.SETCURRENTKEY("Vendor No.");
              VendLedgEntry.SETRANGE("Vendor No.","No.");
              VendLedgEntry.SETRANGE(Open,TRUE);
              IF VendLedgEntry.FINDLAST THEN
                ERROR(Text010,FIELDCAPTION("IC Partner Code"),TABLECAPTION);

              VendLedgEntry.RESET;
              VendLedgEntry.SETCURRENTKEY("Vendor No.","Posting Date");
              VendLedgEntry.SETRANGE("Vendor No.","No.");
              AccountingPeriod.SETRANGE(Closed,FALSE);
              IF AccountingPeriod.FINDFIRST THEN BEGIN
                VendLedgEntry.SETFILTER("Posting Date",'>=%1',AccountingPeriod."Starting Date");
                IF VendLedgEntry.FINDFIRST THEN
                  IF NOT CONFIRM(Text009,FALSE,TABLECAPTION) THEN
                    "IC Partner Code" := xRec."IC Partner Code";
              END;
            END;

            IF "IC Partner Code" <> '' THEN BEGIN
            #22..29
              ICPartner."Vendor No." := '';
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
                VendLedgEntry.SETFILTER("Posting Date",'>=%1',AccountingPeriod."Starting Date");
              IF VendLedgEntry.FINDFIRST THEN
                IF NOT CONFIRM(Text009,FALSE,TABLECAPTION) THEN
                  "IC Partner Code" := xRec."IC Partner Code";

              VendLedgEntry.RESET;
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
            ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Vendor);
            ContBusRel.SETRANGE("No.","No.");
            #4..7

            IF "Primary Contact No." <> '' THEN
              IF Cont.GET("Primary Contact No.") THEN ;
            IF PAGE.RUNMODAL(0,Cont) = ACTION::LookupOK THEN BEGIN
              TempVend.COPY(Rec);
              FIND;
              TRANSFERFIELDS(TempVend,FALSE);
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
        field(50000;Status;Option)
        {
            OptionCaption = 'New,Pending Approval,Approved';
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(50145;"Vendor Credit Limit(LCY)";Decimal)
        {
        }
        field(50146;"Requisition Default Vendor";Boolean)
        {
        }
        field(50147;"Vendor Retention Account";Code[20])
        {
            TableRelation = Vendor."No." where (Retention=const(true));
        }
        field(50148;Retention;Boolean)
        {
        }
        field(50149;"Vendor Type";Option)
        {
            OptionMembers = " ","Implementing Partner",Institution,"Source of Funds";
        }
        field(50150;Trainers;Boolean)
        {
        }
        field(50151;"KRA Pin No.";Code[20])
        {

            trigger OnValidate()
            var
                Vend: Record Vendor;
            begin
                if Rec."KRA Pin No." = '' then exit;
                Vend.Reset;
                Vend.SetFilter("No.",'<>%1',Rec."No.");
                Vend.SetRange("KRA Pin No.",Rec."KRA Pin No.");
                if Vend.FindSet then Error('PIN No. already used by vendor %1',Vend.Name);
            end;
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF "No." = '' THEN BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("Vendor Nos.");
        #4..11
        DimMgt.UpdateDefaultDim(
          DATABASE::Vendor,"No.",
          "Global Dimension 1 Code","Global Dimension 2 Code");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..14
        Blocked := Blocked::All;
        */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        "Last Date Modified" := TODAY;

        IF (Name <> xRec.Name) OR
        #4..22
        THEN BEGIN
          MODIFY;
          UpdateContFromVend.OnModify(Rec);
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
        #1..25
          IF FIND THEN;
        END;
        */
    //end;

    local procedure "**coretec**"()
    begin
    end;

    procedure TestNoEntriesExist(CurrentFieldName: Text[100])
    var
        ItemLedgEntry: Record "Vendor Ledger Entry";
        Text012: label 'You cannot change the contents of the %1 field because this %2 has one or more posted ledger entries.';
    begin
        ItemLedgEntry.SetCurrentkey("Vendor No.");
        ItemLedgEntry.SetRange("Vendor No.",Rec."No.");
        if ItemLedgEntry.Find('-') then
          Error(
            Text012,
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
        Error(Text012);
        end;

        Pos2 := 0;
        Pos2 := StrPos(Mail, '.');
        if Pos2 = 0 then begin
        Error(Text012);
        end;
    end;

    var
        Text012: label 'Invalid E-Mail Address';
}
