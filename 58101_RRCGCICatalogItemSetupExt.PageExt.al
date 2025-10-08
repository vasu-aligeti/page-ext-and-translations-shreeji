pageextension 58101 "RRCG CI Catalog Item Setup Ext" extends "Catalog Item Setup"
{
    Caption = 'Stangl Default Setup';
    layout
    {
        addafter(General)
        {
            group("Defaults")
            {
                Caption = 'Defaults';
                field("RRCG CI Sales Item Category"; Rec."RRCG CI Sales Item Category")
                {
                    //CaptionML = ENU = 'Default Sales Item Category', DEU = 'Standard-Verkaufsartikelkategorie';
                    ApplicationArea = all;
                }
                field("RRCG CI Default Vendor No."; Rec."RRCG CI Default Vendor No.")
                {
                    //CaptionML = ENU = 'Default Vendor No.', DEU = 'Default Vendor No.';
                    ApplicationArea = all;
                }
                field("RRCG CI Def. Sales Charge Acct"; Rec."RRCG CI Def. Sales Charge Acct")
                {
                    // CaptionML = ENU = 'Default Sales Charge(Item) Account.', DEU = 'Default Sales Charge(Item) Account.';
                    ApplicationArea = all;
                }
                field("RRCG CI Def. Dim. Ship C.Addr."; Rec."RRCG CI Def. Dim. Ship C.Addr.")
                {
                    //CaptionML = ENU = 'Default Dimension - Receiver of goods', DEU = 'Default Dimension- Warenempfänger';
                    ApplicationArea = all;
                }
            }
        }
    }
}