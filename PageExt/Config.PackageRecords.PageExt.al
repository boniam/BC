#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532337 pageextension70000209 extends "Config. Package Records" 
{

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        MatrixColumnOrdinal := 0;

        ConfigPackageField.SETRANGE("Package Code","Package Code");
        #4..11
              MatrixCellData[MatrixColumnOrdinal] := ConfigPackageData.Value;
              PackageColumnField[MatrixColumnOrdinal] := ConfigPackageData."Field ID";
              MatrixDimension[MatrixColumnOrdinal] := ConfigPackageField.Dimension;
            END ELSE
              IF ConfigPackageField."Field ID" = DATABASE::"Dimension Set Entry" THEN
                MatrixColumnOrdinal := MatrixColumnOrdinal + 1;
          UNTIL ConfigPackageField.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..14
            END;
          UNTIL ConfigPackageField.NEXT = 0;
        */
    //end;
}
