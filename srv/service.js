const cds = require('@sap/cds');
const axios = require('axios');

module.exports = cds.service.impl(async function () {


    this.on('READ', 'Products', async () => {
        try {
           
            const response = await axios.get(
                'https://services.odata.org/V3/Northwind/Northwind.svc/Products?$format=json'
            );

            
            const data = response?.data?.value ?? [];

            
            return data.map(item => ({
                ID: item.ProductID,
                Name: item.ProductName,
                Price: item.UnitPrice,
                Stock: item.UnitsInStock
            }));

        } catch (error) {
            console.error("Northwind API error:", error.message);
            return [];
        }
    });

});
