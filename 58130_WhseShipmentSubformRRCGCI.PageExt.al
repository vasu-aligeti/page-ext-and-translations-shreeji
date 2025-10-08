pageextension 58130 WhseShipmentSubformRRCGCI extends "Whse. Shipment Subform"
{
    layout
    {

        addafter("Qty. Outstanding")
        {
            field(WeightRRCGCI; Rec.WeightRRCGCI)
            {
                ApplicationArea = all;
            }
            //1408 ++
            field(RRCGCIType; Rec.RRCGCIType1)
            {
                ApplicationArea = all;
                Caption = 'RRCG CI Type';
            }
            //1408 --
            field(TotalWeightRRCGCI; Rec.TotalWeightRRCGCI)
            {
                ApplicationArea = all;
            }
            field(DimensionRRCGCI; Rec.DimensionRRCGCI)
            {
                ApplicationArea = all;
            }
            field(PalletTypeRRCGCI; Rec.PalletTypeRRCGCI)
            {
                ApplicationArea = all;
            }
            //404 Nachverfolgung von Buchungen im System
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            //404 Nachverfolgung von Buchungen im System
        }
        //101 WS: Change QTY on Warehouse Shipment commit

        //1112  ++
        modify(Quantity)
        {
            Editable = true;

            trigger OnBeforeValidate()
            var
                WarehouseShipmentLine: Record "Warehouse Shipment Line";
                SalesLines: Record "Sales Line";
                CurrentQuantity: Decimal;
            begin
                CurrPage.Update();
                CurrentQuantity := Rec."Qty. Outstanding";
                WarehouseShipmentLine.SetRange("Source Document", Rec."Source Document");
                WarehouseShipmentLine.SetRange("Source No.", Rec."Source No.");
                WarehouseShipmentLine.SetRange("Source Line No.", Rec."Source Line No.");
                WarehouseShipmentLine.SetRange("Item No.", Rec."Item No.");
                WarehouseShipmentLine.CalcSums("Qty. Outstanding");
                SalesLines.SetRange("Document Type", SalesLines."Document Type"::Order);
                SalesLines.SetRange("Line No.", Rec."Source Line No.");
                SalesLines.SetRange("Document No.", Rec."Source No.");
                SalesLines.SetRange("No.", Rec."Item No.");
                SalesLines.SetRange(Type, SalesLines.Type::Item);
                if SalesLines.FindFirst() then
                    if WarehouseShipmentLine."Qty. Outstanding" > SalesLines."Outstanding Quantity" then
                        Error('Please enter below or equal quantity which is defined in sales line. The quantiy must be %1 across all warehouse shipment.', SalesLines."Outstanding Quantity" - (WarehouseShipmentLine."Qty. Outstanding" - CurrentQuantity));

            end;
        }
        //1112  --
        //142 WS - total weight is not updated when QTY is changed commit
        //105 WS: change caption "total weight" commit
        addafter(Control1)
        {
            group(TotalWeight)
            {
                Caption = 'Total Weight';
                field("Total Waight"; TotalWaight)
                {
                    ApplicationArea = all;
                    Caption = 'Total Weight (kg)';
                    Editable = false;
                }
            }
            //105 WS: change caption "total weight" commit
            //142 WS - total weight is not updated when QTY is changed commit
        }
        //101 WS: Change QTY on Warehouse Shipment commit
        //1384  Himalaya ++
        addafter("Source No.")
        {
            field(RRCGLVPos; Rec.RRCGLVPos)
            {
                ApplicationArea = all;
                //Caption = 'Created By';
                Editable = false;
            }
        }
        //1384  Himalaya --
    }

    trigger OnAfterGetCurrRecord()
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        TotalWaight := 0;
        WarehouseShipmentLine.SetRange("No.", Rec."No.");
        IF WarehouseShipmentLine.FindSet() then
            repeat
                TotalWaight += WarehouseShipmentLine.TotalWeightRRCGCI;
            until WarehouseShipmentLine.Next() = 0;
    end;

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;

    var
        TotalWaight: Decimal;
}