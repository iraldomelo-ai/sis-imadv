// Registro nacional de numeração CNJ e roteamento público.
// Base normativa: Resolução CNJ 65/2008 e tabela de códigos 01-27 da Justiça Estadual.
const STATE_TJS={
 '01':{uf:'AC',tribunal:'TJAC',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO ACRE',publicUrl:'https://www.tjac.jus.br/'},
 '02':{uf:'AL',tribunal:'TJAL',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE ALAGOAS',publicUrl:'https://www.tjal.jus.br/'},
 '03':{uf:'AP',tribunal:'TJAP',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO AMAPÁ',publicUrl:'https://www.tjap.jus.br/'},
 '04':{uf:'AM',tribunal:'TJAM',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO AMAZONAS',publicUrl:'https://www.tjam.jus.br/'},
 '05':{uf:'BA',tribunal:'TJBA',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DA BAHIA',pjeUrl:'https://consultapublicapje.tjba.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjba.jus.br/'},
 '06':{uf:'CE',tribunal:'TJCE',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO CEARÁ',pjeUrl:'https://pje-consulta.tjce.jus.br/pje1grau/ConsultaPublica/listView.seam',publicUrl:'https://www.tjce.jus.br/'},
 '07':{uf:'DF',tribunal:'TJDFT',name:'TRIBUNAL DE JUSTIÇA DO DISTRITO FEDERAL E DOS TERRITÓRIOS',pjeUrl:'https://pje.tjdft.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjdft.jus.br/pje'},
 '08':{uf:'ES',tribunal:'TJES',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO ESPÍRITO SANTO',pjeUrl:'https://sistemas.tjes.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjes.jus.br/'},
 '09':{uf:'GO',tribunal:'TJGO',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE GOIÁS',publicUrl:'https://www.tjgo.jus.br/'},
 '10':{uf:'MA',tribunal:'TJMA',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO MARANHÃO',pjeUrl:'https://pje.tjma.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjma.jus.br/hotsite/pje'},
 '11':{uf:'MT',tribunal:'TJMT',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE MATO GROSSO',pjeUrl:'https://consultaprocessual.tjmt.jus.br/',publicUrl:'https://www.tjmt.jus.br/'},
 '12':{uf:'MS',tribunal:'TJMS',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE MATO GROSSO DO SUL',publicUrl:'https://www.tjms.jus.br/'},
 '13':{uf:'MG',tribunal:'TJMG',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE MINAS GERAIS',pjeUrl:'https://pje-consulta-publica.tjmg.jus.br/',publicUrl:'https://www.tjmg.jus.br/'},
 '14':{uf:'PA',tribunal:'TJPA',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO PARÁ',pjeUrl:'https://pje-consultas.tjpa.jus.br/pje-1g-consultas/ConsultaPublica/listView.seam',publicUrl:'https://www.tjpa.jus.br/'},
 '15':{uf:'PB',tribunal:'TJPB',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DA PARAÍBA',pjeUrl:'https://pje.tjpb.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjpb.jus.br/'},
 '16':{uf:'PR',tribunal:'TJPR',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO PARANÁ',publicUrl:'https://www.tjpr.jus.br/'},
 '17':{uf:'PE',tribunal:'TJPE',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE PERNAMBUCO',pjeUrl:'https://pje.tjpe.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjpe.jus.br/'},
 '18':{uf:'PI',tribunal:'TJPI',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO PIAUÍ',pjeUrl:'https://tjpi.pje.jus.br/1g/ConsultaPublica/listView.seam',publicUrl:'https://www.tjpi.jus.br/'},
 '19':{uf:'RJ',tribunal:'TJRJ',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO RIO DE JANEIRO',pjeUrl:'https://tjrj.pje.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjrj.jus.br/'},
 '20':{uf:'RN',tribunal:'TJRN',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO RIO GRANDE DO NORTE',pjeUrl:'https://pje.tjrn.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjrn.jus.br/'},
 '21':{uf:'RS',tribunal:'TJRS',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO RIO GRANDE DO SUL',publicUrl:'https://www.tjrs.jus.br/'},
 '22':{uf:'RO',tribunal:'TJRO',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE RONDÔNIA',pjeUrl:'https://pje.tjro.jus.br/pje/ConsultaPublica/listView.seam',publicUrl:'https://www.tjro.jus.br/'},
 '23':{uf:'RR',tribunal:'TJRR',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE RORAIMA',publicUrl:'https://www.tjrr.jus.br/'},
 '24':{uf:'SC',tribunal:'TJSC',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE SANTA CATARINA',publicUrl:'https://www.tjsc.jus.br/'},
 '25':{uf:'SE',tribunal:'TJSE',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE SERGIPE',publicUrl:'https://www.tjse.jus.br/'},
 '26':{uf:'SP',tribunal:'TJSP',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DE SÃO PAULO',publicUrl:'https://www.tjsp.jus.br/'},
 '27':{uf:'TO',tribunal:'TJTO',name:'TRIBUNAL DE JUSTIÇA DO ESTADO DO TOCANTINS',publicUrl:'https://www.tjto.jus.br/'},
};
const SEGMENTS={'1':'STF','2':'CNJ','3':'STJ','4':'JUSTIÇA FEDERAL','5':'JUSTIÇA DO TRABALHO','6':'JUSTIÇA ELEITORAL','7':'JUSTIÇA MILITAR DA UNIÃO','8':'JUSTIÇA ESTADUAL/DFT','9':'JUSTIÇA MILITAR ESTADUAL'};
export function digits(v){return String(v||'').replace(/\D/g,'')}
export function formatCNJ(v){const d=digits(v);return d.length===20?`${d.slice(0,7)}-${d.slice(7,9)}.${d.slice(9,13)}.${d.slice(13,14)}.${d.slice(14,16)}.${d.slice(16,20)}`:String(v||'')}
export function resolveCNJ(v){const d=digits(v);if(d.length!==20)throw new Error('CNJ inválido: o número deve possuir 20 dígitos.');const segment=SEGMENTS[d[13]]||'SEGMENTO DESCONHECIDO';const code=d.slice(14,16);const tribunal=d[13]==='8'?STATE_TJS[code]:null;return {digits:d,cnj:formatCNJ(d),segmentCode:d[13],segment,tribunalCode:code,tribunal:tribunal?.tribunal||'',tribunalName:tribunal?.name||'',uf:tribunal?.uf||'',pjeUrl:tribunal?.pjeUrl||'',publicUrl:tribunal?.publicUrl||'',pjeAvailable:!!tribunal?.pjeUrl};}
export function stateTribunals(){return structuredClone(STATE_TJS)}
