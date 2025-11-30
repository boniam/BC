#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532202 "Savings Account Registration"
{
    LookupPageID = "Savings Account Registration";

    fields
    {
        field(1;"No.";Code[20])
        {
        }
        field(2;"Product Type";Code[10])
        {
            Description = 'LookUp to Product Factory';
            TableRelation = "Product Factory" where ("Product Class Type"=const(Savings),
                                                     Status=const(Active),
                                                     "Product Category"=filter(<>"Fixed Deposit"));

            trigger OnValidate()
            begin
                if ProductFactory.Get("Product Type") then
                 "Product Name":=ProductFactory."Product Description";
                // "Monthly Contribution":=ProductFactory."Minimum Contribution";
                  "Product Category":=ProductFactory."Product Category";

                ProductDocuments.Reset;
                ProductDocuments.SetRange("Product ID","Product Type");
                if ProductDocuments.Find('-') then begin
                  repeat
                 ApplicationDocuments.FindLast;
                  EntryNo:=ApplicationDocuments."Entry No."+1;

                ApplicationDocuments.Reset;
                ApplicationDocuments.SetRange("Document No.",ProductDocuments."Document No.");
                ApplicationDocuments.SetRange("Reference No.","No.");
                if not ApplicationDocuments.Find('-') then begin
                ApplicationDocuments.Init;
                ApplicationDocuments."Entry No.":=EntryNo;
                ApplicationDocuments."Product ID":=ProductDocuments."Product ID";
                ApplicationDocuments.Description:=ProductDocuments.Description;
                ApplicationDocuments."Reference No.":="No.";
                ApplicationDocuments."Document No.":=ProductDocuments."Document No.";
                ApplicationDocuments."Product Name":=ProductFactory."Product Description";
                ApplicationDocuments.Insert;
                end;
                until ProductDocuments.Next=0;

                end;
            end;
        }
        field(3;"Product Name";Text[100])
        {
        }
        field(4;"Pledge Amount";Decimal)
        {
        }
        field(5;"Product Category";Option)
        {
            OptionCaption = ' ,Share Capital,Deposit Contribution,Fixed Deposit,Junior Savings,Registration Fee,Benevolent,Unallocated Fund,Micro Credit Deposits';
            OptionMembers = " ","Share Capital","Deposit Contribution","Fixed Deposit","Junior Savings","Registration Fee",Benevolent,"Unallocated Fund","Micro Credit Deposits";
        }
    }

    keys
    {
        key(Key1;"No.","Product Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        ProductFactory: Record "Product Factory";
        ProductDocuments: Record "Product Documents";
        ApplicationDocuments: Record "Application Documents";
        EntryNo: Integer;
}
