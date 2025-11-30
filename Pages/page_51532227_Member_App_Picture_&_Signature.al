#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532227 "Member App Picture & Signature"
{
    Caption = 'Member App Picture & Signature';
    DeleteAllowed = false;
    LinksAllowed = false;
    PageType = Card;
    SourceTable = "Member Application";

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
            group("Sketch Map")
            {
                field("Sketch Map."; Rec."Sketch Map")
                {
                    ApplicationArea = All;
                    Caption = 'Sketch Map.';
                    Visible = false;
                }
            }
            group("ID Cards")
            {
                Visible = false;
                field(IDCard; Rec.IDCard)
                {
                    ApplicationArea = All;
                }
                field("IDCard Back"; Rec."IDCard Back")
                {
                    ApplicationArea = All;
                }
            }
            group("Finger Prints")
            {
                Visible = false;
                field(FingerOne; Rec.FingerOne)
                {
                    ApplicationArea = All;
                }
                field(FingerTwo; Rec.FingerTwo)
                {
                    ApplicationArea = All;
                }
                field(FingerThree; Rec.FingerThree)
                {
                    ApplicationArea = All;
                }
                field(FingerFour; Rec.FingerFour)
                {
                    ApplicationArea = All;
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
                //TODO  CameraOptions: dotnet CameraOptions;
                //TODO begin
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

    //TODO trigger OnOpenPage()
    // begin
    //     CameraAvailable := CameraProvider.IsAvailable;
    //     if CameraAvailable then
    //         CameraProvider := CameraProvider.Create;

    //     UpdateControl;
    // end;

    var
        // [RunOnClient]
        //[WithEvents]
        //TODO CameraProvider: dotnet CameraProvider;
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

    //TODO trigger Cameraprovider::PictureAvailable(PictureName: Text; PictureFilePath: Text)
    // var
    //     File: File;
    //     OutStream: OutStream;
    //     Instream: InStream;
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

