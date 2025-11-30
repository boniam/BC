#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532088 "HR OSInjured Person List"
{
    PageType = ListPart;
    SourceTable = "HR OSInjured Person";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if (Rec.Type = Rec.Type::"Non-Employee") then begin
                            NonEmployee := true;
                        end else
                            NonEmployee := false;
                    end;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Injured Person"; Rec."Injured Person")
                {
                    ApplicationArea = All;
                    Editable = NonEmployee;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                    Editable = NonEmployee;
                }
                field("Phone No"; Rec."Phone No")
                {
                    ApplicationArea = All;
                    Editable = NonEmployee;
                }
                field("ID No"; Rec."ID No")
                {
                    ApplicationArea = All;
                    Editable = NonEmployee;
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                    ApplicationArea = All;
                    Editable = NonEmployee;
                }
                field(Email; Rec.Email)
                {
                    ApplicationArea = All;
                    Editable = NonEmployee;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        NonEmployee := false;
    end;

    var
        NonEmployee: Boolean;
}

