using ZSALES_SRV from './external/ZSALES_SRV.cds';

service ZSALES_SRVSampleService {
    @readonly
    entity VBAK001Set as projection on ZSALES_SRV.VBAK001Set
    {        key Vbeln, Ernam, Netwr, Waerk     }    
;
    @readonly
    entity VBAP001Set as projection on ZSALES_SRV.VBAP001Set
    {        key Vbeln, key Posnr, Werks, Matkl     }    
;
}