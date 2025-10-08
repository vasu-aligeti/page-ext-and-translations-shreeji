pageextension 58132 CompanyInformationRRCGCI extends "Company Information"
{
    layout
    {
        addafter(Picture)
        {
            field(FooterPictureRRCGCI; Rec.FooterPictureRRCGCI)
            {
                ApplicationArea = all;
            }
            //1253
            field(Picture2; Rec.Picture2)
            {
                ApplicationArea = all;
            }
            //1253
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}