import fs from 'fs';
import path from 'path';
import { pool } from '../config/db.js';

const rutaPublic = process.argv[2] || '/home/vicky/LabGames/Proyectos/Vue/Proyecto integrador/ito-routing-app/public';

const leerGeojson = (archivo) => {
  const rutaCompleta = path.join(rutaPublic, archivo);
  if (!fs.existsSync(rutaCompleta)) return null;
  return JSON.parse(fs.readFileSync(rutaCompleta, 'utf-8'));
};

const normalizarPiso = (valor) => {
  const txt = String(valor || 'PB').trim().toUpperCase();
  if (txt === '1' || txt === 'P1') return 'P1';
  if (txt === '2' || txt === 'P2') return 'P2';
  return 'PB';
};

const centroidePoligono = (geometry) => {
  if (!geometry) return null;
  if (geometry.type === 'Point') return geometry.coordinates;
  const anillo =
    geometry.type === 'Polygon'
      ? geometry.coordinates[0]
      : geometry.type === 'MultiPolygon'
        ? geometry.coordinates[0][0]
        : null;
  if (!anillo || !anillo.length) return null;

  let lng = 0;
  let lat = 0;
  for (const pt of anillo) {
    lng += pt[0];
    lat += pt[1];
  }
  return [lng / anillo.length, lat / anillo.length];
};

const sincronizar = async () => {
  const rutasData = leerGeojson('rutas.geojson');
  const salonesData = leerGeojson('salones.geojson');

  if (!rutasData?.features?.length) {
    console.error('No se encontro rutas.geojson en:', rutaPublic);
    process.exit(1);
  }

  const client = await pool.connect();

  try {
    await client.query('BEGIN');

    await client.query('TRUNCATE TABLE reportes_incidencia, tramos_ruta RESTART IDENTITY');

    let tramosInsertados = 0;
    for (const feat of rutasData.features) {
      if (feat.geometry?.type !== 'LineString') continue;
      const props = feat.properties || {};
      const tipo = String(props.Tipo || props.tipo || 'andador').trim();
      const piso = normalizarPiso(props.Piso || props.piso || 'PB');
      const pisoFin = normalizarPiso(props.Piso_fin || props.piso_fin || piso);
      const edificioId = props.edificio_id ?? props.Edificio_id ?? null;
      const habilitado = props.habilitado !== false;

      await client.query(
        `INSERT INTO tramos_ruta (tipo, piso, piso_fin, edificio_id, habilitado, geometria)
         VALUES ($1, $2, $3, $4, $5, $6)`,
        [
          tipo,
          piso,
          pisoFin,
          edificioId ? String(edificioId) : null,
          habilitado,
          JSON.stringify(feat.geometry)
        ]
      );
      tramosInsertados++;
    }

    let salonesActualizados = 0;
    if (salonesData?.features?.length) {
      const edifRes = await client.query('SELECT id, codigo, nombre FROM edificios');
      const mapaEdificios = new Map();
      for (const e of edifRes.rows) {
        mapaEdificios.set(String(e.id), e);
        if (e.codigo) mapaEdificios.set(String(e.codigo), e);
      }

      for (let i = 0; i < salonesData.features.length; i++) {
        const feat = salonesData.features[i];
        const props = feat.properties || {};
        const nombre = String(props.nombre || props.Nombre || '').trim();
        if (!nombre || nombre === 'Ejemplo Salon') continue;

        const coords = centroidePoligono(feat.geometry);
        if (!coords) continue;

        const idSalon = String(props.id || props.ID || `salon-${i + 1}`).trim();
        const piso = normalizarPiso(props.piso || props.Piso || 'PB');
        const tipo = String(props.tipo || props.Tipo || 'Aula').trim();
        const rawEdif = props.edificio_id ?? props.Edificio_id ?? null;
        const edifObj = rawEdif ? mapaEdificios.get(String(rawEdif)) : null;
        const edifId = edifObj ? String(edifObj.id) : (rawEdif ? String(rawEdif) : null);
        const descripcion = edifObj ? `${edifObj.nombre} • ${piso}` : `Nivel ${piso}`;

        const existente = await client.query(
          'SELECT id FROM lugares WHERE id = $1 OR LOWER(nombre) = LOWER($2) LIMIT 1',
          [idSalon, nombre]
        );

        if (existente.rows.length > 0) {
          await client.query(
            `UPDATE lugares
             SET longitud = $1, latitud = $2, piso = $3, edificio_id = COALESCE($4, edificio_id), tipo = $5
             WHERE id = $6`,
            [coords[0], coords[1], piso, edifId, tipo, existente.rows[0].id]
          );
        } else {
          await client.query(
            `INSERT INTO lugares (id, nombre, descripcion, tipo, edificio_id, piso, longitud, latitud, palabras_clave)
             VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)`,
            [
              idSalon,
              nombre,
              descripcion,
              tipo,
              edifId,
              piso,
              coords[0],
              coords[1],
              [nombre, piso, tipo, edifObj?.nombre || ''].filter(Boolean)
            ]
          );
        }
        salonesActualizados++;
      }
    }

    const meta = await client.query(
      `UPDATE campus_metadata
       SET version = version + 1, ultima_actualizacion = NOW()
       WHERE id = 1
       RETURNING version`
    );

    await client.query('COMMIT');
    console.log(
      `Sincronizacion completa: ${tramosInsertados} tramos, ${salonesActualizados} salones, version campus = ${meta.rows[0]?.version}`
    );
  } catch (error) {
    await client.query('ROLLBACK');
    console.error('Error sincronizando GeoJSON:', error.message);
  } finally {
    client.release();
    await pool.end();
  }
};

sincronizar();