using { my.sales } from '../db/schema';

service MyService {

    entity SalesHeader as projection on sales.SalesHeader;
    entity SalesItem as projection on sales.SalesItem;

}
service NorthwindService {
    entity Products {
        key ID     : Integer;
        Name       : String;
        Price      : Decimal(12,2);
        Stock      : Integer;
    }
}
