#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532213 "Account  Picture & Signature"
{
    Caption = 'Account  Picture & Signature';
    DeleteAllowed = false;
    LinksAllowed = false;
    PageType = Card;
    SourceTable = "Savings Account Application";

    layout
    {
        area(content)
        {
            group(Pictures)
            {
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Caption = 'Picture';
                    ShowMandatory = true;
                }
            }
            group(Signatures)
            {
                field(Signature; Rec.Signature)
                {
                    ApplicationArea = All;
                    Caption = 'Signature';
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Take Picture")
            {
                ApplicationArea = All;
                Caption = 'Take Picture';
                Image = Camera;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = CameraAvailable;

                // trigger OnAction()
                // var
                //     CameraOptions: dotnet CameraOptions;
                // begin
                //     if not CameraAvailable then
                //         exit;
                //     CameraOptions := CameraOptions.CameraOptions;
                //     CameraOptions.Quality := 100;
                //     CameraProvider.RequestPictureAsync(CameraOptions);
                // end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateControl;
    end;

    // trigger OnOpenPage()
    // begin
    //     CameraAvailable := CameraProvider.IsAvailable;
    //     if CameraAvailable then
    //         CameraProvider := CameraProvider.Create;

    //     UpdateControl;
    // end;

    var
        // [RunOnClient]
        // [WithEvents]
        // CameraProvider: dotnet CameraProvider;
        CameraAvailable: Boolean;


    procedure UpdateControl()
    var
        MemberAppl: Record "Member Application";
    begin
        if MemberAppl.Get(Rec."No.") then begin
            case MemberAppl.Status of
                MemberAppl.Status::Pending, MemberAppl.Status::Approved, MemberAppl.Status::Rejected, MemberAppl.Status::Created:
                    begin
                        CurrPage.Editable := false;
                    end;

                MemberAppl.Status::Open:
                    begin
                        CurrPage.Editable := true;
                    end;
            end;
        end;
    end;

    // trigger Cameraprovider::PictureAvailable(PictureName: Text; PictureFilePath: Text)
    var
        File: File;
        OutStream: OutStream;
        Instream: InStream;//TODO 
    // begin
    //     if (PictureName = '') or (PictureFilePath = '') then
    //         exit;
    //     File.Open(PictureFilePath);
    //     File.CreateInstream(Instream);

    //     Picture.CreateOutstream(OutStream);
    //     CopyStream(OutStream, Instream);
    //     Rec.Modify(true);

    //     File.Close;
    //     if Erase(PictureFilePath) then;
    // end;
}

