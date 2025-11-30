#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532204 "Signatory Application"
{
    LookupPageID = "Signatories Application";

    fields
    {
        field(1;"Entry No";Integer)
        {
        }
        field(2;"Account No";Code[20])
        {
            NotBlank = true;
        }
        field(3;Names;Text[50])
        {
            NotBlank = true;
        }
        field(4;"Date Of Birth";Date)
        {

            trigger OnValidate()
            var
                DateofBirthError: label 'This date cannot be greater than today.';
            begin
                if "Date Of Birth" > Today then
                  Error(DateofBirthError);
            end;
        }
        field(5;"Staff/Payroll";Code[20])
        {
        }
        field(6;"ID Number";Code[50])
        {
        }
        field(7;Signatory;Boolean)
        {
        }
        field(8;"Must Sign";Boolean)
        {
        }
        field(9;"Must be Present";Boolean)
        {
        }
        field(10;Picture;Blob)
        {
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(11;Signature;Blob)
        {
            Caption = 'Signature';
            SubType = Bitmap;
        }
        field(12;"Expiry Date";Date)
        {
        }
        field(13;Type;Code[20])
        {
            TableRelation = "Segment/County/Dividend/Signat".Code where (Type=filter("Signatory Type"));
        }
        field(14;"Member No.";Code[10])
        {
            TableRelation = Members where ("Group Account"=const(false));

            trigger OnValidate()
            var
                Members: Record Members;
                ImageData: Record "Image Data";
            begin
                if Members.Get("Member No.") then begin
                  Names:=Members.Name;
                  "ID Number":=Members."ID No.";
                  "Date Of Birth":=Members."Date of Birth";
                  "Staff/Payroll":=Members."Payroll/Staff No./Farm No.";

                   ImageData.Reset;
                   ImageData.SetRange(ImageData."Member No",Members."No.");
                   if ImageData.Find('-') then begin
                    ImageData.CalcFields(Picture,Signature);
                    Picture:=ImageData.Picture;
                    Signature:=ImageData.Signature;
                    end;
                 end;
            end;
        }
        field(15;"Entry Type";Option)
        {
            OptionCaption = 'Initial,Changes';
            OptionMembers = Initial,Changes;
        }
        field(16;"Can Apply Loan";Boolean)
        {
        }
        field(17;"Phone No";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"Account No","Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
