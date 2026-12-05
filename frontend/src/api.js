const API = import.meta.env.VITE_API_URL || "http://localhost:8000/api/v1";
let token = localStorage.getItem("tm_token");
export const setToken = value => { token=value; value?localStorage.setItem("tm_token",value):localStorage.removeItem("tm_token"); };
export async function api(path, options={}) {
  const headers={...(options.body instanceof FormData?{}:{"Content-Type":"application/json"}),...(token?{Authorization:`Bearer ${token}`}:{}) ,...(options.headers||{})};
  const res=await fetch(`${API}${path}`,{...options,headers});
  if(!res.ok){let msg=`Request failed (${res.status})`;try{const d=await res.json();msg=d.detail||d.message||msg}catch{};throw new Error(msg)}
  const type=res.headers.get("content-type")||"";
  return type.includes("application/json")?res.json():res.blob();
}
export const downloadCsv=async path=>{const blob=await api(path);const url=URL.createObjectURL(blob);const a=document.createElement("a");a.href=url;a.download="teammatch-teams.csv";a.click();URL.revokeObjectURL(url)};
