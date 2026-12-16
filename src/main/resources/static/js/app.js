const API = '/api/inventario';
const state = { page: 0, size: 25, totalPages: 0 };
const $ = id => document.getElementById(id);
const esc = value => String(value ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

function filtrosActuales() {
  return {
    q: $('q').value.trim(),
    departamento: $('departamento').value,
    procedencia: $('procedencia').value,
    ubicacion: $('ubicacion').value
  };
}
function queryString(params) {
  const p = new URLSearchParams(params);
  return p.toString();
}
async function api(url) {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`Error HTTP ${response.status}`);
  return response.json();
}
async function cargarFiltros() {
  const data = await api(`${API}/filtros`);
  for (const [id, values] of [['departamento',data.departamentos],['procedencia',data.procedencias],['ubicacion',data.ubicaciones]]) {
    for (const item of values) {
      const option = document.createElement('option');
      option.value = item.valor; option.textContent = item.valor;
      $(id).appendChild(option);
    }
  }
}
async function buscar() {
  $('errorBox').hidden = true;
  const params = {...filtrosActuales(), page:state.page, size:state.size};
  try {
    const data = await api(`${API}?${queryString(params)}`);
    state.totalPages = data.totalPaginas;
    $('resultCount').textContent = `${data.total.toLocaleString('es-ES')} materiales encontrados`;
    $('pageInfo').textContent = `Página ${data.totalPaginas ? state.page+1 : 0} de ${data.totalPaginas}`;
    $('prevBtn').disabled = state.page <= 0;
    $('nextBtn').disabled = state.page + 1 >= state.totalPages;
    $('results').innerHTML = data.contenido.length ? data.contenido.map(row => `
      <tr>
        <td>${esc(row.descripcion || 'Sin descripción')}<small class="subcell">${esc(row.archivo_origen || '')}</small></td>
        <td>${esc(row.departamento)}</td><td>${esc(row.unidades)}</td><td>${esc(row.ubicacion)}</td>
        <td>${esc(row.procedencia)}</td><td>${esc(row.num_serie_isbn)}</td>
      </tr>`).join('') : '<tr><td colspan="6" class="empty">No se han encontrado materiales con esos criterios.</td></tr>';
  } catch (error) {
    $('results').innerHTML = '<tr><td colspan="6" class="empty">No se han podido cargar los datos.</td></tr>';
    $('errorBox').textContent = `No se pudo conectar con la API o con MySQL: ${error.message}. Comprueba que MySQL está iniciado y que la configuración de conexión es correcta.`;
    $('errorBox').hidden = false;
  }
}
function pintarBarras(elementId, rows) {
  const max = Math.max(1, ...rows.map(x => Number(x.cantidad)));
  $(elementId).innerHTML = rows.slice(0,10).map(x => `
    <div class="bar-row"><div class="bar-label"><span>${esc(x.etiqueta || 'Sin datos')}</span><strong>${Number(x.cantidad).toLocaleString('es-ES')}</strong></div>
    <div class="bar-track"><div class="bar-fill" style="width:${Math.max(2,Number(x.cantidad)/max*100)}%"></div></div></div>`).join('') || '<p class="empty">Sin datos</p>';
}
async function cargarEstadisticas() {
  const data = await api(`${API}/estadisticas`);
  $('totalRegistros').textContent = Number(data.totalRegistros).toLocaleString('es-ES');
  $('totalDepartamentos').textContent = data.porDepartamento.length;
  $('totalProcedencias').textContent = data.porProcedencia.length;
  pintarBarras('deptStats', data.porDepartamento);
  pintarBarras('originStats', data.porProcedencia);
}
function exportar() {
  const params = queryString(filtrosActuales());
  window.location.href = `${API}/exportar?${params}`;
}
$('searchBtn').addEventListener('click', () => {state.page=0; buscar();});
$('q').addEventListener('keydown', e => {if(e.key==='Enter'){state.page=0;buscar();}});
['departamento','procedencia','ubicacion'].forEach(id => $(id).addEventListener('change',()=>{state.page=0;buscar();}));
$('resetBtn').addEventListener('click',()=>{$('q').value='';['departamento','procedencia','ubicacion'].forEach(id=>$(id).value='');state.page=0;buscar();});
$('prevBtn').addEventListener('click',()=>{if(state.page>0){state.page--;buscar();}});
$('nextBtn').addEventListener('click',()=>{if(state.page+1<state.totalPages){state.page++;buscar();}});
$('exportBtn').addEventListener('click',exportar);
(async()=>{try{await cargarFiltros();await Promise.all([buscar(),cargarEstadisticas()]);}catch(e){$('errorBox').textContent=`No se ha podido iniciar la aplicación: ${e.message}`;$('errorBox').hidden=false;}})();
