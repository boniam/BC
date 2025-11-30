#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532100 tableextension70000070 extends "Fixed Asset" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""No."(Field 1)".


        //Unsupported feature: Property Modification (Data type) on "Description(Field 2)".


        //Unsupported feature: Property Modification (Data type) on ""Search Description"(Field 3)".


        //Unsupported feature: Property Modification (Data type) on ""Description 2"(Field 4)".


        //Unsupported feature: Code Modification on ""No."(Field 1).OnValidate".

        //trigger "(Field 1)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF "No." <> xRec."No." THEN BEGIN
              FASetup.GET;
              NoSeriesMgt.TestManual(FASetup."Fixed Asset Nos.");
              "No. Series" := '';
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..3
             "No. Series" := '';
            END;
            */
        //end;


        //Unsupported feature: Code Modification on "Description(Field 2).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF ("Search Description" = UPPERCASE(xRec.Description)) OR ("Search Description" = '') THEN
              "Search Description" := Description;
            IF Description <> xRec.Description THEN BEGIN
              FADeprBook.SETCURRENTKEY("FA No.");
              FADeprBook.SETRANGE("FA No.","No.");
              FADeprBook.MODIFYALL(Description,Description);
            END;
            MODIFY(TRUE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            {
            #1..8
            }
            */
        //end;
        field(50000;"Asset Model";Text[30])
        {
        }
        field(50001;"Asset Tag";Text[30])
        {
        }
        field(50010;"Budget Controlled";Boolean)
        {
        }
        field(50011;"Date Filter";Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(50012;"Global Dimension 1 Filter";Code[20])
        {
            CaptionClass = '1,3,1';
            Caption = 'Global Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(50013;"Global Dimension 2 Filter";Code[20])
        {
            CaptionClass = '1,3,2';
            Caption = 'Global Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(50014;"Location Filter";Code[10])
        {
            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(50015;"Budget Name";Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "G/L Budget Name";
        }
        field(50016;"Budget Qty";Decimal)
        {
            CalcFormula = sum("FA Budget Entry"."Cost Amount" where ("FA No."=field("No."),
                                                                     "Budget Name"=field("Budget Name"),
                                                                     Date=field("Date Filter")));
            FieldClass = FlowField;
        }
        field(50017;No2;Code[20])
        {
        }
        field(50018;Donated;Boolean)
        {
        }
        field(50051;"WIP No.";Code[20])
        {
            TableRelation = Job;
        }
        field(39003930;"Unit Of Measure";Code[20])
        {
            TableRelation = "Unit of Measure";
        }
        field(39003931;"Vendor Name";Text[60])
        {
        }
        field(39003932;"LPO No.";Code[20])
        {
            TableRelation = "Purchase Header"."No." where (Status=const(Released));

            trigger OnValidate()
            begin
                Vendor.Reset;
                Vendor.SetRange(Vendor."No.",Rec."LPO No.");
                if Vendor.Find('-') then
                Rec."Vendor Name":=Vendor."Buy-from Vendor Name";
            end;
        }
        field(39003933;"Brand Name";Text[100])
        {
        }
        field(39003934;"REG No.";Code[40])
        {
        }
        field(39003935;"Chasis No";Code[40])
        {
        }
        field(39003936;"Engine No";Code[60])
        {
        }
        field(39003937;"Asset Type";Option)
        {
            OptionMembers = " ",Vehicles,"Other Assets";
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF "No." = '' THEN BEGIN
          FASetup.GET;
          FASetup.TESTFIELD("Fixed Asset Nos.");
          NoSeriesMgt.InitSeries(FASetup."Fixed Asset Nos.",xRec."No. Series",0D,"No.","No. Series");
        END;

        "Main Asset/Component" := "Main Asset/Component"::" ";
        "Component of Main Asset" := '';

        DimMgt.UpdateDefaultDim(
          DATABASE::"Fixed Asset","No.",
          "Global Dimension 1 Code","Global Dimension 2 Code");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
         IF "No." = '' THEN BEGIN
        #2..6
         "Main Asset/Component" := "Main Asset/Component"::" ";
         "Component of Main Asset" := '';

         DimMgt.UpdateDefaultDim(
          DATABASE::"Fixed Asset","No.",
         "Global Dimension 1 Code","Global Dimension 2 Code");
        */
    //end;

    var
        Vendor: Record "Purchase Header";
}
