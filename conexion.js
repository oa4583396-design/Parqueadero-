// Solo URL pública y clave publishable/anon. Nunca service_role.
const SUPABASE_URL = 'https://TU-PROYECTO.supabase.co';
const SUPABASE_KEY = 'TU-CLAVE-PUBLICA';
async function api8(path,method='GET',body=null,token=null){if(SUPABASE_KEY==='TU-CLAVE-PUBLICA')throw Error('Configura conexion.js primero.');const headers={apikey:SUPABASE_KEY,'Content-Type':'application/json',Prefer:'return=minimal'};if(token)headers.Authorization='Bearer '+token;let r=await fetch(SUPABASE_URL.replace(/\/$/,'')+path,{method,headers,...(body===null?{}:{body:JSON.stringify(body)})});if(!r.ok){if(r.status===409)throw Error('Ya existe una solicitud pendiente para esa placa.');throw Error('No se pudo completar la operación. Revisa la conexión, permisos o sesión.')}let t=await r.text();return t?JSON.parse(t):null}
