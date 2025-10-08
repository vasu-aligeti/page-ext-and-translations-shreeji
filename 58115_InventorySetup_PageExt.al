pageextension 58115 "Inventory Setup Ext" extends "Inventory Setup"
{
    layout
    {
        addafter("Allow Invt. Doc. Reservation")
        {
            //1453 ++
            field("Bin Code"; Rec."Bin Code")
            {
                ApplicationArea = All;
                Caption = 'Bin Code';
                ToolTip = 'Specifies the bin code for the inventory setup.';
                TableRelation = "Bin".Code;
            }
            field("Bin Code 1"; Rec."Bin Code 1")
            {
                ApplicationArea = All;
                Caption = 'Bin Code 1';
                ToolTip = 'Specifies the first bin code for the inventory setup.';
                TableRelation = "Bin".Code;
            }
            //1453 -- 
        }
        // 1403 ++
        addlast(General)
        {
            field(Materialverbrauchskonto; Rec.Materialverbrauchskonto)
            {
                ApplicationArea = All;
            }
            field(MaterialabweichungRHB; Rec.MaterialabweichungRHB)
            {
                ApplicationArea = All;
            }
            field(JournalTemplate; Rec.JournalTemplate)
            {
                ApplicationArea = All;
            }
            field(JournalBatch; Rec.JournalBatch)
            {
                ApplicationArea = All;
            }
        }
        // 1403 --
    }
}