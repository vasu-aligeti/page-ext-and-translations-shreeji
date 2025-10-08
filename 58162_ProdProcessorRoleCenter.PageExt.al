//382 Create 3 new views for firm planned prod orders incl. tiles on dashboard
pageextension 58162 ProdProcessorRoleCenterRRCGCI extends "Production Planner Role Center"
{
    layout
    {
        addafter(ApprovalsActivities)
        {
            //1159 ++
            part("CDC Doc. Capture Activities"; "CDC Doc. Capture Activities")
            {
                ApplicationArea = all;
                Caption = 'Continia Document Capture Activities';
            }
            //1159 --
            part(STAProduction; STAProductionRRCGCI)
            {
                ApplicationArea = all;
                Caption = 'Production Orders';
            }
            //755  Add new tiles for production team
            part(ReleasedProdCuesRRCGCI; ReleasedProdCuesRRCGCI)
            {
                ApplicationArea = all;
                Caption = 'Freigegebene FA’s'; //755
            }
            //755  Add new tiles for production team
        }
    }

    /*
    trigger OnAfterGetCurrRecord()
    var
        UserPersonalization: Record "User Personalization";
    begin
        UserPersonalization.SetRange("User ID", UserId);
        if UserPersonalization.FindFirst() then begin
            if UserPersonalization.Role = 'STA-PRODUKTION' then
                editbool := true
            else
                editbool := false;
        end;
    end;

    var
        editbool: Boolean;
*/
}