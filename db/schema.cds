namespace my.sales;

using { managed } from '@sap/cds/common';

// -----------------------------
// Sales Header Entity
// -----------------------------
entity SalesHeader : managed {
  key ID              : String(5)
                        @assert.range: [10000,50000];

  salesOrderNo        : String(12)
                        @assert.format: '^SO-[0-9]{6}$';      // Example: SO-123456
  customerId          : String(15)
                        @assert.format: '^CUST-[0-9]{4}$';    // Example: CUST-1001
  customerName        : String(60);
  orderDate           : Date;
  deliveryDate        : Date;
  totalAmount         : Decimal(15,2);
  status              : String(20)
                        @assert.format: '^(Open|Closed|Cancelled)$';

  items               : Composition of many SalesItem
                        on items.parent = $self;
}



entity SalesItem {
  key ID              : String(6)
                        @assert.range: [100000,500000];
  parent              : Association to SalesHeader;
  materialCode        : String(15)
                        @assert.format: '^MAT-[0-9]{5}$';     // Example: MAT-00010
  description         : String(100);
  quantity            : Integer;
  unitPrice           : Decimal(10,2);
  currency            : String(3)
                        @assert.format: '^[A-Z]{3}$';         // Example: INR, USD
}
