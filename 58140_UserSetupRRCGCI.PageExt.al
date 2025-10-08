pageextension 58140 UserSetupRRCGCI extends "User Setup"
{
    layout
    {
        addlast(Control1)
        {
            field(MobileNoRRCGCI; Rec.MobileNoRRCGCI)
            {
                ApplicationArea = all;
            }
            field(JobTitleRRCGCI; Rec.JobTitleRRCGCI)
            {
                ApplicationArea = all;
            }
            //245 Certain User must have access only to PO for vendor K700074
            field("Vendor No. for Purchase Filter"; Rec."Vendor No. for Purchase Filter")
            {
                ApplicationArea = all;
            }
            //245 Certain User must have access only to PO for vendor K700074
            field(ItemModified2xRRCGCI; Rec.ItemModified2xRRCGCI)
            {
                ApplicationArea = all;
            }
            //354 Aktualisierung der Signatur für den Emailversand
            field(DepartmentRRCGCI; rec.DepartmentRRCGCI)
            {
                ApplicationArea = all;
            }
            //354 Aktualisierung der Signatur für den Emailversand

            //477 Sperre OP 10_20_30 für Lagermitarbeiter (WMS-Mobile)
            field(WareHouseEmployee; Rec.WareHouseEmployee)
            {
                ApplicationArea = All;
            }

            field(ProductionEmployee; Rec.ProductionEmployee)
            {
                ApplicationArea = All;
            }
            //477 Sperre OP 10_20_30 für Lagermitarbeiter (WMS-Mobile)
            field(ProductionAdmin; Rec.ProductionAdmin)
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}