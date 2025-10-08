pageextension 58128 WarehouseSetupRRCGCI extends "Warehouse Setup"
{
    layout
    {
        addlast(General)
        {
            //294 Default Email address to send warehouse shipment reports
            field(VendorShipmentEmail; Rec.VendorShipmentEmail)
            {
                ApplicationArea = all;
            }
            //294 Default Email address to send warehouse shipment reports
            group("Warehouse Shipment")
            {
                //85 WAREHOUSE SHIPMENT (WS): Modification on Warehouse Shipment CARD
                field(LocationCodeRRCGCI; Rec.LocationCodeRRCGCI)
                {
                    ApplicationArea = all;
                }
                field(ZoneCodeRRCGCI; Rec.ZoneCodeRRCGCI)
                {
                    ApplicationArea = all;
                }
                field(BinCodeRRCGCI; Rec.BinCodeRRCGCI)
                {
                    ApplicationArea = all;
                }
                //85 WAREHOUSE SHIPMENT (WS): Modification on Warehouse Shipment CARD
            }
            group("Warehouse Receipt")
            {
                field(ReceiptLocationCodeRRCGCI; Rec.ReceiptLocationCodeRRCGCI)
                {
                    ApplicationArea = all;
                }
                field(ReceiptZoneCodeRRCGCI; Rec.ReceiptZoneCodeRRCGCI)
                {
                    ApplicationArea = all;
                }
                field(ReceiptBinCodeRRCGCI; Rec.ReceiptBinCodeRRCGCI)
                {
                    ApplicationArea = all;
                }
            }
            group("Pellet")
            {
                field(PalletLocationCodeRRCGCI; Rec.PalletLocationCodeRRCGCI)
                {
                    ApplicationArea = all;
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                    ApplicationArea = all;
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                    ApplicationArea = all;
                }
                field("Journal Batch Name S/P"; Rec."Journal Batch Name S/P")
                {
                    ApplicationArea = all;
                }
                group(Sales)
                {
                    Caption = 'Sales';
                    field(GLAccountNoRRCGCI; Rec.GLAccountNoRRCGCI)
                    {
                        ApplicationArea = all;
                    }
                }
                group(Purchase)
                {
                    Caption = 'Purchase';
                    field(GLAccountNoPurchaseRRCGCI; Rec.GLAccountNoPurchaseRRCGCI)
                    {
                        ApplicationArea = all;
                    }
                }
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}