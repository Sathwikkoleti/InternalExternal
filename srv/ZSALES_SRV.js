const cds = require('@sap/cds');

module.exports = async (srv) => 
{        
    // Using CDS API      
    const ZSALES_SRV = await cds.connect.to("ZSALES_SRV"); 
      srv.on('READ', 'VBAK001Set', req => ZSALES_SRV.run(req.query)); 
      srv.on('READ', 'VBAP001Set', req => ZSALES_SRV.run(req.query)); 
}