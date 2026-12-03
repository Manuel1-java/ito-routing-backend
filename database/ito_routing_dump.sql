--
-- PostgreSQL database dump
--

\restrict Vdgp6mc8PSZV36ibJrWe22UHzMwgpkcIyHN37RIPclWWR0lG5bsSYDMBKIOb8Ja

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: campus_metadata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.campus_metadata (
    id integer DEFAULT 1 NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    ultima_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.campus_metadata OWNER TO postgres;

--
-- Name: edificios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.edificios (
    id character varying(50) NOT NULL,
    codigo character varying(50),
    nombre character varying(150) NOT NULL,
    altura numeric(5,2) DEFAULT 4,
    base numeric(5,2) DEFAULT 0,
    piso character varying(10) DEFAULT 'PB'::character varying,
    geometria jsonb NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.edificios OWNER TO postgres;

--
-- Name: eventos_campus; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.eventos_campus (
    id integer NOT NULL,
    titulo character varying(150) NOT NULL,
    descripcion text,
    organizador character varying(120),
    edificio_id character varying(50) NOT NULL,
    salon_id character varying(80),
    salon_nombre character varying(120),
    piso character varying(10) DEFAULT 'PB'::character varying,
    espacio_detalle character varying(150),
    fecha_inicio timestamp with time zone NOT NULL,
    fecha_fin timestamp with time zone NOT NULL,
    imagen_webp text,
    estado character varying(20) DEFAULT 'pendiente'::character varying NOT NULL,
    pospuesto boolean DEFAULT false NOT NULL,
    creado_por integer,
    creado_en timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.eventos_campus OWNER TO postgres;

--
-- Name: eventos_campus_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.eventos_campus_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.eventos_campus_id_seq OWNER TO postgres;

--
-- Name: eventos_campus_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.eventos_campus_id_seq OWNED BY public.eventos_campus.id;


--
-- Name: lugares; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lugares (
    id character varying(80) NOT NULL,
    nombre character varying(150) NOT NULL,
    descripcion text,
    tipo character varying(60) NOT NULL,
    edificio_id character varying(50),
    longitud double precision NOT NULL,
    latitud double precision NOT NULL,
    palabras_clave text[] DEFAULT '{}'::text[],
    piso character varying(20) DEFAULT 'PB'::character varying
);


ALTER TABLE public.lugares OWNER TO postgres;

--
-- Name: reportes_incidencia; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reportes_incidencia (
    id integer NOT NULL,
    tramo_id integer,
    usuario_id integer,
    motivo text NOT NULL,
    estado character varying(20) DEFAULT 'pendiente'::character varying,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.reportes_incidencia OWNER TO postgres;

--
-- Name: reportes_incidencia_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reportes_incidencia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reportes_incidencia_id_seq OWNER TO postgres;

--
-- Name: reportes_incidencia_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reportes_incidencia_id_seq OWNED BY public.reportes_incidencia.id;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    nombre character varying(30) NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: sugerencias_lugar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sugerencias_lugar (
    id integer NOT NULL,
    nombre character varying(150) NOT NULL,
    descripcion text,
    tipo character varying(60) DEFAULT 'Punto de Interés'::character varying NOT NULL,
    longitud double precision NOT NULL,
    latitud double precision NOT NULL,
    usuario_id integer,
    estado character varying(20) DEFAULT 'pendiente'::character varying NOT NULL,
    creado_en timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.sugerencias_lugar OWNER TO postgres;

--
-- Name: sugerencias_lugar_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sugerencias_lugar_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sugerencias_lugar_id_seq OWNER TO postgres;

--
-- Name: sugerencias_lugar_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sugerencias_lugar_id_seq OWNED BY public.sugerencias_lugar.id;


--
-- Name: tramos_ruta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tramos_ruta (
    id integer NOT NULL,
    tipo character varying(40) DEFAULT 'andador'::character varying,
    piso character varying(20) DEFAULT 'pb'::character varying,
    edificio_id character varying(50),
    habilitado boolean DEFAULT true,
    geometria jsonb NOT NULL,
    piso_fin character varying(20)
);


ALTER TABLE public.tramos_ruta OWNER TO postgres;

--
-- Name: tramos_ruta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tramos_ruta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tramos_ruta_id_seq OWNER TO postgres;

--
-- Name: tramos_ruta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tramos_ruta_id_seq OWNED BY public.tramos_ruta.id;


--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    nombre character varying(120) NOT NULL,
    correo character varying(150) NOT NULL,
    password_hash text NOT NULL,
    rol_id integer NOT NULL,
    activo boolean DEFAULT true,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_id_seq OWNER TO postgres;

--
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- Name: eventos_campus id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos_campus ALTER COLUMN id SET DEFAULT nextval('public.eventos_campus_id_seq'::regclass);


--
-- Name: reportes_incidencia id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_incidencia ALTER COLUMN id SET DEFAULT nextval('public.reportes_incidencia_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: sugerencias_lugar id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sugerencias_lugar ALTER COLUMN id SET DEFAULT nextval('public.sugerencias_lugar_id_seq'::regclass);


--
-- Name: tramos_ruta id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tramos_ruta ALTER COLUMN id SET DEFAULT nextval('public.tramos_ruta_id_seq'::regclass);


--
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- Data for Name: campus_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.campus_metadata (id, version, ultima_actualizacion) FROM stdin;
1	25	2026-11-25 23:41:56.067823
\.


--
-- Data for Name: edificios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.edificios (id, codigo, nombre, altura, base, piso, geometria, actualizado_en) FROM stdin;
8	8	Edificio I	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.7447402023193, 17.075882929415354], [-96.74454105126965, 17.075980660948986], [-96.74474112431491, 17.0763190333343], [-96.74494304135138, 17.076224989783068], [-96.7447402023193, 17.075882929415354]]]}	2026-11-24 16:56:31.183414
9	9	Edificio J	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74464187432223, 17.076372413079316], [-96.7442190758214, 17.076234716699087], [-96.74425173457824, 17.076132327083023], [-96.74467718108639, 17.076266492786832], [-96.74464187432223, 17.076372413079316]]]}	2026-11-24 16:56:31.183414
39	39	Aulas Q8 y Q10	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74420407044663, 17.076216180647904], [-96.74408491011758, 17.076189700574783], [-96.74410609417608, 17.076097902987964], [-96.74422701984332, 17.07613056174481], [-96.74420407044663, 17.076216180647904]]]}	2026-11-24 16:56:31.183414
30	30	AudiLic y Sec. 22	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74482467197608, 17.07650677970005], [-96.74453055537958, 17.076403516192816], [-96.74448722158637, 17.076510467682454], [-96.74477949419166, 17.076609121211686], [-96.74482467197608, 17.07650677970005]]]}	2026-11-24 16:56:31.183414
6	6	Edificio G	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74434523426392, 17.07646436790244], [-96.74401515983901, 17.076351884439198], [-96.74397643602379, 17.076460679920036], [-96.74430651044871, 17.07656578741847], [-96.74434523426392, 17.07646436790244]]]}	2026-11-24 16:56:31.183414
39_fid6	39	Sala de Maestros Ing. Gregorio	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74408891948703, 17.076338054505193], [-96.74392941424817, 17.076284578760376], [-96.74395707411618, 17.076199755165145], [-96.74411750135064, 17.076255074901166], [-96.74408891948703, 17.076338054505193]]]}	2026-11-24 16:56:31.183414
7	7	Edificio H	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74447984562158, 17.076621107154498], [-96.74486984976052, 17.076739122591338], [-96.7448219059893, 17.076828556164568], [-96.74443835581958, 17.076711462723328], [-96.74447984562158, 17.076621107154498]]]}	2026-11-24 16:56:31.183414
001	001	Nuevo Edificio	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74516949833067, 17.076615575180888], [-96.7449721912722, 17.076271670821974], [-96.74477396221813, 17.076369402355606], [-96.7449740352634, 17.07670961873212], [-96.74516949833067, 17.076615575180888]]]}	2026-11-24 16:56:31.183414
5	5	Edificio F	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74393863420426, 17.076605433229286], [-96.74389991038905, 17.076719760683726], [-96.74424842472595, 17.07681472623056], [-96.74429083652358, 17.076716072701323], [-96.74393863420426, 17.076605433229286]]]}	2026-11-24 16:56:31.183414
4	4	Edificio E	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74397182604586, 17.076899549825786], [-96.74393218023505, 17.077012955284623], [-96.74426502064672, 17.077111608813862], [-96.74430097847512, 17.076997281359425], [-96.74397182604586, 17.076899549825786]]]}	2026-11-24 16:56:31.183414
32	32	Edificio de Ciencias Básicas	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74438303608356, 17.07681196024376], [-96.74433970229035, 17.0769253657026], [-96.74467991866686, 17.077027707214235], [-96.74472878443368, 17.076917067742198], [-96.74438303608356, 17.07681196024376]]]}	2026-11-24 16:56:31.183414
10	10	Edificio K	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74376714302258, 17.07624677694077], [-96.74364636159893, 17.076594369282088], [-96.74375976705777, 17.076628483119297], [-96.74389069043302, 17.076283656764783], [-96.74376714302258, 17.07624677694077]]]}	2026-11-24 16:56:31.183414
18	18	Edificio S	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74373671716776, 17.076233869002365], [-96.74366111352855, 17.076208053125555], [-96.74359288585411, 17.076431176060833], [-96.74366295751975, 17.07645330395524], [-96.74373671716776, 17.076233869002365]]]}	2026-11-24 16:56:31.183414
36	36	Dirección	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74524925095008, 17.077557854684397], [-96.74496158832278, 17.077463811133164], [-96.74502151803681, 17.077276646026302], [-96.7453064146773, 17.07738636350274], [-96.74524925095008, 17.077557854684397]]]}	2026-11-24 16:56:31.183414
37	37	División de Estudios Profesionales y Servicios Escolares	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74493392845477, 17.077532960803186], [-96.74487492073635, 17.07772012591005], [-96.74516258336365, 17.07780863748768], [-96.74522527906447, 17.077619628389616], [-96.74493392845477, 17.077532960803186]]]}	2026-11-24 16:56:31.183414
22	22	Laboratorio Industrial	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74368185842953, 17.076717916692527], [-96.74345873549424, 17.076650611013704], [-96.74337575589023, 17.076876499935782], [-96.7436007228167, 17.076951181579407], [-96.74368185842953, 17.076717916692527]]]}	2026-11-24 16:56:31.183414
21	21	Almacén Tec	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74345833212118, 17.07665020764063], [-96.74333501520962, 17.076614710810016], [-96.74325434059459, 17.076839908235417], [-96.74330781633941, 17.076860653136425], [-96.74329490840101, 17.076899837949444], [-96.74336037008864, 17.076919199857052], [-96.74345833212118, 17.07665020764063]]]}	2026-11-24 16:56:31.183414
101	101	Baños 1	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74421160252672, 17.07641048878453], [-96.74414429684788, 17.07639043538022], [-96.74418555615101, 17.076280487404873], [-96.74424871284963, 17.076306072782785], [-96.74421160252672, 17.07641048878453]]]}	2026-11-24 16:56:31.183414
47	47	Cafetería	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74398410011227, 17.077119042403446], [-96.74390573048623, 17.077353229285947], [-96.74409012960632, 17.07740025106157], [-96.74416296725875, 17.077169752161467], [-96.74398410011227, 17.077119042403446]]]}	2026-11-24 16:56:31.183414
12	12	Edificio Q	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74375360121216, 17.077206631985486], [-96.7435719680789, 17.077013934905], [-96.74330735534157, 17.07728961158952], [-96.74349083246605, 17.0774721667184], [-96.74375360121216, 17.077206631985486]]]}	2026-11-24 16:56:31.183414
48	48	Gimnasio	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74387346064022, 17.077529330445625], [-96.74378185117125, 17.077503243969435], [-96.74357473406569, 17.077443584854787], [-96.74343643472564, 17.077848340923364], [-96.74374069327376, 17.077938696492204], [-96.74387346064022, 17.077529330445625]]]}	2026-11-24 16:56:31.183414
40	40	Centro de Información	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74439162216765, 17.07760585608046], [-96.74409012960632, 17.07750996853802], [-96.74396105022227, 17.07789720669019], [-96.74425701080999, 17.07798940625023], [-96.74439162216765, 17.07760585608046]]]}	2026-11-24 16:56:31.183414
41	41	Cubículos de Maestros C	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74461428410517, 17.077792099191743], [-96.74448520472112, 17.077751070387524], [-96.74451885756052, 17.077634898941874], [-96.74465485191159, 17.077684225706495], [-96.74461428410517, 17.077792099191743]]]}	2026-11-24 16:56:31.183414
102	102	Purificadora	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74465496716104, 17.077684340955955], [-96.74471720186406, 17.07770785184375], [-96.74470337193006, 17.077743348674367], [-96.74464067622924, 17.07772214277556], [-96.74465496716104, 17.077684340955955]]]}	2026-11-24 16:56:31.183414
61	61	Aula M1	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74395425050473, 17.07780696637079], [-96.74392474664552, 17.077888101983625], [-96.74386573892708, 17.077867818080417], [-96.7438887888171, 17.077790370449982], [-96.74395425050473, 17.07780696637079]]]}	2026-11-24 16:56:31.183414
62	62	Aula M2	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74381134118666, 17.07796462761846], [-96.74374219151663, 17.07794526571085], [-96.74371821963102, 17.07803193329729], [-96.74378460331425, 17.078053139196097], [-96.74381134118666, 17.07796462761846]]]}	2026-11-24 16:56:31.183414
63	63	Aula M3	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74370899967502, 17.07808356505091], [-96.74351169261654, 17.07804299724449], [-96.74349233070893, 17.078130586826532], [-96.74368687178061, 17.078167466650548], [-96.74370899967502, 17.07808356505091]]]}	2026-11-24 16:56:31.183414
64	64	Aula M4	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.7436573679214, 17.078208034456964], [-96.74352091257254, 17.078179452593353], [-96.74350431665174, 17.07826612017979], [-96.74363431803138, 17.078291014061], [-96.7436573679214, 17.078208034456964]]]}	2026-11-24 16:56:31.183414
17	17	Aula O	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74336693930726, 17.078065125138902], [-96.74328303770764, 17.078044841235695], [-96.74325445584402, 17.078154558712143], [-96.74333466946126, 17.078178530597754], [-96.74336693930726, 17.078065125138902]]]}	2026-11-24 16:56:31.183414
19	19	Aula P, Música	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74340935110489, 17.07795079768445], [-96.74326090981323, 17.07790469790443], [-96.7432277179716, 17.07801718136768], [-96.74337523726767, 17.0780595931653], [-96.74340935110489, 17.07795079768445]]]}	2026-11-24 16:56:31.183414
11	11	Edificio L	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74427602696927, 17.0780863310377], [-96.74388786682151, 17.07796831560085], [-96.74382148313828, 17.078170232637337], [-96.74421056528165, 17.078288248074188], [-96.74427602696927, 17.0780863310377]]]}	2026-11-24 16:56:31.183414
25	25	Laboratorio de Fisicoquímica	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74446319207614, 17.077905619900022], [-96.74432304874489, 17.07833342585861], [-96.74443737619933, 17.078370305682625], [-96.7445802855174, 17.07794249972404], [-96.74446319207614, 17.077905619900022]]]}	2026-11-24 16:56:31.183414
3	3	Edificio C	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74510430429292, 17.078059578554843], [-96.74473273391419, 17.077940972548667], [-96.74469566953726, 17.07805865194542], [-96.74506446008772, 17.07817169829506], [-96.74510430429292, 17.078059578554843]]]}	2026-11-24 16:56:31.183414
42	42	Departamento de Desarrollo Académico	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74571771973112, 17.077938192720392], [-96.7454017459178, 17.077844605168647], [-96.74536838797856, 17.07795162855703], [-96.74568714162015, 17.078043826194644], [-96.74571771973112, 17.077938192720392]]]}	2026-11-24 16:56:31.183414
43	43	Simulación Civil, Sala de Titulación y Orientación Tutorial	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74537116780684, 17.078074404305614], [-96.74526368111374, 17.078043826194644], [-96.74513766223218, 17.078442268246647], [-96.74524514892528, 17.078478406014153], [-96.74537116780684, 17.078074404305614]]]}	2026-11-24 16:56:31.183414
31	31	Audiovisual Ing.	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74600960169946, 17.078254166533725], [-96.74568158196362, 17.07815270280188], [-96.74564173775843, 17.07826343262796], [-96.74596419783772, 17.07836906610221], [-96.74600960169946, 17.078254166533725]]]}	2026-11-24 16:56:31.183414
1	1	Edificio A	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74550181973552, 17.078343584343063], [-96.74545919570205, 17.078454777473855], [-96.74582983947136, 17.078571530261186], [-96.74587894977078, 17.078466823396358], [-96.74550181973552, 17.078343584343063]]]}	2026-11-24 16:56:31.183414
46	46	Maestría en Construcción	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74591601414774, 17.078894916949903], [-96.74587987638023, 17.078808742273537], [-96.7456917746673, 17.078883797636824], [-96.74572883904423, 17.078968119094338], [-96.74591601414774, 17.078894916949903]]]}	2026-11-24 16:56:31.183414
45	45	Edificio de Cátedras CONACYT	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74591277101474, 17.078805730792915], [-96.74594311747335, 17.078877774675576], [-96.74607886575386, 17.078818008367772], [-96.74604944590467, 17.078745732832758], [-96.74591277101474, 17.078805730792915]]]}	2026-11-24 16:56:31.183414
44	44	Edificio 61	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74592782841788, 17.078601413415083], [-96.74606913635492, 17.078661643027594], [-96.74609832455175, 17.078603729938642], [-96.74595470009115, 17.078541647107283], [-96.74592782841788, 17.078601413415083]]]}	2026-11-24 16:56:31.183414
34	34	Departamento de Ingeniería Eléctrica	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74527897688382, 17.078605570847458], [-96.74519002237919, 17.078899306034632], [-96.74543464726693, 17.0789697283508], [-96.74553379447522, 17.078681552820164], [-96.74527897688382, 17.078605570847458]]]}	2026-11-24 16:56:31.183414
15	15	Unidad Académica de Posgrado	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74502879233954, 17.078471212481087], [-96.74489814041085, 17.078859461829435], [-96.74511311379705, 17.078928030926754], [-96.74524005928804, 17.078548121063218], [-96.74502879233954, 17.078471212481087]]]}	2026-11-24 16:56:31.183414
2	2	Edificio B	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74464610264774, 17.07819230304468], [-96.74460996488023, 17.078295156690665], [-96.7449833884778, 17.0784082030403], [-96.74501767302647, 17.078297936518933], [-96.74464610264774, 17.07819230304468]]]}	2026-11-24 16:56:31.183414
24	24	Laboratorio de Química Pesada	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74456453206184, 17.078488847016587], [-96.74452008376622, 17.07862873608304], [-96.74476285543511, 17.078703791446326], [-96.7448101125157, 17.07856572664226], [-96.74456453206184, 17.078488847016587]]]}	2026-11-24 16:56:31.183414
26	26	Laboratorio de Ing. Mecánica	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74452005480951, 17.07862876503955], [-96.74445012475475, 17.078838613117412], [-96.74469567625192, 17.078909962043003], [-96.74476276856544, 17.078703762489756], [-96.74452005480951, 17.07862876503955]]]}	2026-11-24 16:56:31.183414
35	35	Docencia Ing. Eléctrica	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74415638956758, 17.078327124715774], [-96.7441174719718, 17.078435538018297], [-96.74426294965126, 17.078477235442342], [-96.74430650029414, 17.078368822139822], [-96.74415638956758, 17.078327124715774]]]}	2026-11-24 16:56:31.183414
20	20	Laboratorio de Ing. Civil	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74411283892469, 17.07851337320985], [-96.74404334321795, 17.078730199814892], [-96.74427870201146, 17.078804328568754], [-96.74435375737474, 17.07858750196371], [-96.74411283892469, 17.07851337320985]]]}	2026-11-24 16:56:31.183414
67	67	Aula AC	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74406372862526, 17.078645878357374], [-96.74403871017083, 17.0787264933772], [-96.74396828785466, 17.07870425475104], [-96.74399608613736, 17.07862178651237], [-96.74406372862526, 17.078645878357374]]]}	2026-11-24 16:56:31.183414
29	29	Departamento de Ing. Electrónica	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74361154322673, 17.07855785046216], [-96.7439006453668, 17.078650511404486], [-96.74382281017525, 17.078881237150878], [-96.74354204752, 17.078796915693363], [-96.74361154322673, 17.07855785046216]]]}	2026-11-24 16:56:31.183414
28	28	Laboratorio de Ing. Eléctrica	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74511450371124, 17.078982237578007], [-96.74487173204234, 17.078902549167605], [-96.7448022363356, 17.079136054742268], [-96.7450375951291, 17.079206477058435], [-96.74511450371124, 17.078982237578007]]]}	2026-11-24 16:56:31.183414
22_fid51	22	Sala de Simulación Ing. Industrial	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74488655779311, 17.07923334873171], [-96.7447345938477, 17.079187018260544], [-96.74469938268962, 17.079300991219608], [-96.7448504200256, 17.0793445418625], [-96.74488655779311, 17.07923334873171]]]}	2026-11-24 16:56:31.183414
27	27	Centro de Cómputo	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74449367539765, 17.079049880065906], [-96.7442407110251, 17.07897204487435], [-96.74416472905239, 17.079215743152666], [-96.74440935394013, 17.079297284781916], [-96.74449367539765, 17.079049880065906]]]}	2026-11-24 16:56:31.183414
13	13	Aulas 55, 56, 57 y Doctorado	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74402110459178, 17.079155513540154], [-96.74378574579828, 17.07908323800514], [-96.74375053464018, 17.079183311822852], [-96.74398682004312, 17.0792528075296], [-96.74402110459178, 17.079155513540154]]]}	2026-11-24 16:56:31.183414
23	23	Depto. Ing. Química y Depto. Ing. Industrial	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74407114150064, 17.079389019114817], [-96.74392450081933, 17.079345715153767], [-96.74379130545482, 17.079305624266723], [-96.7437264427952, 17.07950669851157], [-96.74400442562217, 17.07959472640678], [-96.74407114150064, 17.079389019114817]]]}	2026-11-24 16:56:31.183414
14	14	Aula Ñ	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74369308485598, 17.079300991219604], [-96.74362914880577, 17.07928338564056], [-96.74361385975031, 17.079347553343126], [-96.74367640588635, 17.079363074050963], [-96.74369308485598, 17.079300991219604]]]}	2026-11-24 16:56:31.183414
33	33	Claustro Doctoral	8.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.74365069247487, 17.07895791408064], [-96.743380585828, 17.078880078889085], [-96.74334305814635, 17.079023703349694], [-96.74360528861314, 17.079094125665858], [-96.74365069247487, 17.07895791408064]]]}	2026-11-24 16:56:31.183414
49	49	GRIQ	4.00	0.00	PB	{"type": "Polygon", "coordinates": [[[-96.7440982574618, 17.079624506710473], [-96.74403734502083, 17.0796062850401], [-96.74401599963554, 17.079678130483284], [-96.74407639145734, 17.079694269677045], [-96.7440982574618, 17.079624506710473]]]}	2026-11-24 16:56:31.183414
\.


--
-- Data for Name: eventos_campus; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.eventos_campus (id, titulo, descripcion, organizador, edificio_id, salon_id, salon_nombre, piso, espacio_detalle, fecha_inicio, fecha_fin, imagen_webp, estado, pospuesto, creado_por, creado_en) FROM stdin;
\.


--
-- Data for Name: lugares; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lugares (id, nombre, descripcion, tipo, edificio_id, longitud, latitud, palabras_clave, piso) FROM stdin;
acceso-tec	Acceso Principal (Av. Tecnológico)	Entrada Peatonal Norte	Punto de Interés	\N	-96.74475163449951	17.075831796177102	{entrada,caseta,tecnologico,acceso}	PB
acceso-madero	Acceso Calzada Madero	Entrada Oriente / Ferrocarril	Punto de Interés	\N	-96.74320435437524	17.076342002947552	{entrada,madero,ferrocarril,acceso}	PB
acceso-riberas	Acceso Riberas del Atoyac	Entrada Poniente	Punto de Interés	\N	-96.74630669434634	17.078456917290136	{entrada,riberas,atoyac,acceso}	PB
acceso-batiz	Acceso Juan de Dios Bátiz	Entrada Sur	Punto de Interés	\N	-96.74339672315243	17.079301983144862	{entrada,batiz,sur,acceso}	PB
1	Edificio A	Aulas / Administrativo	Edificio	1	-96.74564553758616	17.078390118697474	{"edificio a","aulas a"}	PB
2	Edificio B	Aulas	Edificio	2	-96.74486935580379	17.078228812730476	{"edificio b","aulas b"}	PB
3	Edificio C	Aulas	Edificio	3	-96.74494686668211	17.078009025477108	{"edificio c","aulas c"}	PB
4	Edificio E	Aulas	Edificio	4	-96.74406998979406	17.07689583211677	{"edificio e","aulas e"}	PB
5	Edificio F	Aulas	Edificio	5	-96.74410434736564	17.076787079959377	{"edificio f","aulas f"}	PB
6	Edificio G	Aulas	Edificio	6	-96.74417015534173	17.076535953277563	{"edificio g","aulas g"}	PB
7	Edificio H	Aulas	Edificio	7	-96.74470611472148	17.076602972878188	{"edificio h","aulas h"}	PB
8	Edificio I	Depto. de Ing. en Sistemas y Computación	Edificio	8	-96.74484833950723	17.07626924642078	{isc,sistemas,computacion,"edificio i"}	PB
9	Edificio J	Depto. de Ciencias Económico-Administrativas	Edificio	9	-96.74449548987599	17.07632950808787	{gestion,administracion,cea,"edificio j"}	PB
10	Edificio K	Aulas	Edificio	10	-96.74380306640181	17.07652005469805	{"edificio k","aulas k"}	PB
11	Edificio L	Depto. Ciencias de la Tierra	Edificio	11	-96.74407287727807	17.078023863122965	{civil,"ciencias de la tierra","edificio l"}	PB
12	Edificio Q	Aulas	Edificio	12	-96.74366939743409	17.077114341461748	{"edificio q","aulas q"}	PB
18	Edificio S	Aulas	Edificio	18	-96.7436687466602	17.07648777631054	{"edificio s","aulas s"}	PB
45	Edificio de Cátedras CONACYT	Investigación	Edificio	45	-96.74592940517955	17.078841235194005	{conacyt,catedras,investigacion}	PB
13	Aulas 55, 56 y 57	Cubículos de Doctorado	Aula	13	-96.7439431182231	17.079269855497355	{55,56,57,doctorado}	PB
14	Aula Ñ	Aula	Aula	14	-96.74366367062339	17.079291570761804	{"aula ñ","salon ñ"}	PB
16	Aulas M	Aulas M1, M2, M3 y M4	Aula	61	-96.74385148398306	17.077878350069582	{m1,m2,m3,m4,"aulas m"}	PB
17	Aulas O	Aulas	Aula	17	-96.74338344736405	17.078131370978188	{"aula o","aulas o"}	PB
19	Aulas P	Aulas	Aula	19	-96.7434344680411	17.07793665941477	{"aula p","aulas p"}	PB
38	Aulas Q8 y Q10	Aulas	Aula	39	-96.74410908253533	17.07620929454427	{q8,q10}	PB
20	Laboratorio de Ingeniería Civil	Prácticas Civil	Laboratorio	20	-96.7443035115631	17.078735549505833	{civil,materiales}	PB
21A	Laboratorio de Ingeniería Industrial	Prácticas Industrial	Laboratorio	22	-96.74360835483836	17.076621054813838	{industrial}	PB
22	Sala de Simulación	Ingeniería Industrial	Laboratorio	22	-96.74481319771436	17.07920970339992	{simulacion,industrial}	PB
24	Laboratorio de Química Pesada	Prácticas Química	Laboratorio	24	-96.74454039327796	17.07856270394686	{"quimica pesada"}	PB
25	Laboratorio de Físico-Química	Prácticas Química	Laboratorio	25	-96.74433305670003	17.078036097673085	{fisicoquimica,"fisico quimica"}	PB
26	Laboratorio de Ingeniería Mecánica	Prácticas Mecánica	Laboratorio	26	-96.74448208393277	17.078740235078214	{mecanica,talleres}	PB
27	Centro de Cómputo	Equipos y Sistemas	Laboratorio	27	-96.74436077966999	17.079008874561435	{cc,computadoras,redes}	PB
28	Laboratorio de Ingeniería Eléctrica	Prácticas Eléctrica	Laboratorio	28	-96.74475560113133	17.078995188945793	{electrica}	PB
15	Unidad Académica de Posgrado	DEPI	Departamento	15	-96.74497927522437	17.078615286481373	{depi,posgrado,maestria}	PB
23	Depto. de Ing. Química e Industrial	Jefatura de Química e Industrial	Departamento	23	-96.74392450081933	17.079345715153767	{quimica,industrial,jefatura}	PB
29	Depto. de Ingeniería Electrónica	Jefatura de Electrónica	Departamento	29	-96.74375399804649	17.07860214084775	{electronica,jefatura}	PB
32	Depto. de Ciencias Básicas	Jefatura de Ciencias Básicas	Departamento	32	-96.74468084543714	17.07706362238628	{matematicas,fisica,asesorias}	PB
34	Depto. de Ing. Eléctrica y Mantenimiento	Eléctrica y Servicios Generales	Departamento	34	-96.74538887234341	17.079018506015785	{electrica,mantenimiento}	PB
35	Área Docente de Ingeniería Electrónica	Docencia	Departamento	35	-96.74421963704872	17.078311414679046	{docencia,electronica}	PB
37	División de Estudios Profesionales	Depto. de Servicios Escolares	Departamento	37	-96.7450010110741	17.07755296309863	{"servicios escolares",kardex,constancias,ventanillas}	PB
42	Depto. de Desarrollo Académico	Desarrollo Académico	Departamento	42	-96.74556119728327	17.077760169521728	{tutorias,psicologia}	PB
46	Maestría en Construcción	Posgrado	Departamento	46	-96.74591638970071	17.078848003243003	{maestria,construccion}	PB
33	Claustro Doctoral	Área de Maestros	Administrativo	33	-96.74362826852096	17.07903021994673	{claustro,doctoral}	PB
36	Dirección	Dirección General	Administrativo	36	-96.74507077404066	17.077500901183278	{direccion,subdireccion,planeacion}	PB
39	Sala de Maestros	Ing. Gregorio Gutiérrez López	Administrativo	39	-96.74410908253533	17.07620929454427	{"sala de maestros",gregorio,profesores}	PB
41	Cubículos de Maestros C	Área Docente	Administrativo	41	-96.74449965482916	17.077607107490586	{cubiculos,"maestros c"}	PB
43	Orientación Educativa y Titulación	Acción Tutorial y Simulación Civil	Administrativo	43	-96.74519884635241	17.078238097904652	{titulacion,orientacion,tutorial}	PB
44	Sección 61	Sindicato	Administrativo	44	-96.74609170820065	17.078587433356674	{"seccion 61",sindicato}	PB
49	GRIQ	Área de Investigación	Administrativo	49	-96.74406558860987	17.079613703863053	{griq,quimica}	PB
c-civil	Cubículos Dept. Civil	Área Docente	Administrativo	20	-96.7443035115631	17.078735549505833	{"cubiculos civil"}	PB
gric	GRIC	Área de Investigación	Administrativo	20	-96.7443035115631	17.078735549505833	{gric,civil}	PB
30	Audiovisual de Licenciatura	Sección 22	Audiovisual	30	-96.744712588063	17.076589817664626	{audilic,auditorio,"seccion 22"}	PB
31	Audiovisual de Ingeniería	Sala de Proyecciones	Audiovisual	31	-96.74579372384098	17.078344382603287	{audiovisual,proyecciones}	PB
40	Centro de Información	Biblioteca	Biblioteca	40	-96.7442550939818	17.077561032695478	{biblioteca,libros,lectura,cubiculos}	PB
47	Cafetería	Alimentos y Bebidas	Comida	47	-96.74403682440172	17.07740250416327	{comida,cafe,comedor}	PB
48	Gimnasio	Deportes	Área Común	48	-96.74366627371916	17.077469924343607	{deportes,cancha,gimnasio}	PB
musica	Área de Música	Actividades Extraescolares	Área Común	19	-96.7434344680411	17.07793665941477	{musica,extraescolares}	PB
p-juarez	Plaza Benito Juárez	Explanada	Punto de Interés	\N	-96.74472352106524	17.07742280831027	{plaza,explanada,"benito juarez"}	PB
p-civica	Plaza Cívica	Explanada Central	Punto de Interés	\N	-96.74431743812549	17.07719894207425	{"plaza civica",explanada}	PB
bancas	Bancas y Áreas de Descanso	Puntos de Reunión	Área Común	\N	-96.74433305670003	17.078036097673085	{bancas,descanso,reunion}	PB
50	Planta de Tratamiento	Servicios Hídricos	Servicio	\N	-96.74513108245873	17.078943669647675	{planta,tratamiento,agua}	PB
puri	Purificadora	Agua Potable	Servicio	102	-96.7448193149895	17.077597736345844	{agua,garrafones,purificadora}	PB
medico	Centro Médico	Enfermería / Primeros Auxilios	Servicio	\N	-96.7450607486795	17.077529448240988	{enfermeria,doctor,medico,"primeros auxilios"}	PB
caldera	Caldera	Servicios Generales	Servicio	\N	-96.74366627371916	17.077469924343607	{caldera,"servicios generales"}	PB
bodega	Bodega	Almacén	Servicio	21	-96.74321268428166	17.076858977766992	{almacen,bodega}	PB
ei9	I-9	Edificio I • PB	aula	8	-96.74490491345541	17.076210156147113	{I-9,PB,aula,"Edificio I"}	PB
ei8	I-8	Edificio I • PB	aula	8	-96.74483649054085	17.076133438034045	{I-8,PB,aula,"Edificio I"}	PB
ei5	I-5	Edificio I • PB	aula	8	-96.7447250793264	17.075917257158387	{I-5,PB,aula,"Edificio I"}	PB
ei6	I-6	Edificio I • PB	aula	8	-96.74474220153532	17.07597525251124	{I-6,PB,aula,"Edificio I"}	PB
ei7	I-7	Edificio I • PB	aula	8	-96.74477192325966	17.07602541797006	{I-7,PB,aula,"Edificio I"}	PB
ei4	I-4	Edificio I • PB	aula	8	-96.74460028888484	17.075979168817263	{I-4,PB,aula,"Edificio I"}	PB
ei3	I-3	Edificio I • PB	aula	8	-96.74461639228596	17.07604026022106	{I-3,PB,aula,"Edificio I"}	PB
ei2	I-2	Edificio I • PB	aula	8	-96.74471572642048	17.076174423776898	{I-2,PB,aula,"Edificio I"}	PB
ei1	I-1	Edificio I • PB	aula	8	-96.74476211358703	17.076252256340346	{I-1,PB,aula,"Edificio I"}	PB
csc	Coordinacion de sistemas computacionales	Edificio I • P1	oficina	8	-96.74480435067528	17.07617404167963	{"Coordinacion de sistemas computacionales",P1,oficina,"Edificio I"}	P1
banos	Baños	Sanitarios	baño	8	-96.74466803770599	17.07609320718897	{sanitarios,wc,baños}	P1
ei10	I-10	Edificio I • P1	aula	8	-96.74463773767124	17.076042603007252	{I-10,P1,aula,"Edificio I"}	P1
ei11	I-11	Edificio I • P1	alumno	8	-96.7446065330608	17.075989486838115	{I-11,P1,alumno,"Edificio I"}	P1
ei12	I-12	Edificio I • P1	aula	8	-96.74471134799623	17.07592399917643	{I-12,P1,aula,"Edificio I"}	P1
eip13	I-13	Edificio I • P1	aula	8	-96.74476133245366	17.075977535646103	{I-13,P1,aula,"Edificio I"}	P1
ei14	I-14	Edificio I • P1	aula	8	-96.74479113410642	17.07602807312774	{I-14,P1,aula,"Edificio I"}	P1
\.


--
-- Data for Name: reportes_incidencia; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reportes_incidencia (id, tramo_id, usuario_id, motivo, estado, creado_en) FROM stdin;
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, nombre) FROM stdin;
1	ESTUDIANTE
2	MODERADOR
3	ADMIN
\.


--
-- Data for Name: sugerencias_lugar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sugerencias_lugar (id, nombre, descripcion, tipo, longitud, latitud, usuario_id, estado, creado_en) FROM stdin;
\.


--
-- Data for Name: tramos_ruta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tramos_ruta (id, tipo, piso, edificio_id, habilitado, geometria, piso_fin) FROM stdin;
1	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74630669434634, 17.078456917290136], [-96.74586817120867, 17.07776767733751], [-96.74582751670546, 17.077703779436895], [-96.74571530421996, 17.07771287774653]]}	PB
2	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74571530421996, 17.07771287774653], [-96.74562634297017, 17.077786675146918], [-96.74550907586818, 17.078096017674557]]}	PB
3	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74550907586818, 17.078096017674557], [-96.74522601734618, 17.078006045501485]]}	PB
4	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74550907586818, 17.078096017674557], [-96.74546661708987, 17.078227437702637]]}	PB
5	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74546661708987, 17.078227437702637], [-96.74568089099037, 17.07830404339763], [-96.74579372384098, 17.078344382603287], [-96.7459074090203, 17.0783843918868]]}	PB
6	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74579372384098, 17.078344382603287], [-96.74585817056665, 17.078182157439226], [-96.74550907586818, 17.078096017674557]]}	PB
7	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74546661708987, 17.078227437702637], [-96.74535955112292, 17.07820064102736], [-96.74526654617998, 17.078503918015244]]}	PB
8	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74526654617998, 17.078503918015244], [-96.74526360903589, 17.078513452774043], [-96.74524378975492, 17.07857779148466], [-96.74513108245873, 17.078943669647675]]}	PB
9	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74513108245873, 17.078943669647675], [-96.74480758700498, 17.0788395445485]]}	PB
10	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74571530421996, 17.07771287774653], [-96.74566715787189, 17.077682220281318], [-96.74562160865963, 17.077718362591042], [-96.74544077847034, 17.07767315504372], [-96.74542752940741, 17.077669842777986], [-96.74514620841595, 17.077562160101824], [-96.7450607486795, 17.077529448240988], [-96.74501362569605, 17.077511410735358], [-96.74486707605661, 17.077464871322835]]}	PB
11	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74562634297017, 17.077786675146918], [-96.74550194219158, 17.077736831763165], [-96.74542752940741, 17.077669842777986]]}	PB
12	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74566715787189, 17.077682220281318], [-96.74570957374196, 17.07748267951291], [-96.74564814068184, 17.07737126701406], [-96.74539478432253, 17.077433554775283], [-96.74509150733464, 17.076818913413177], [-96.74496822524175, 17.076768402000116], [-96.74494593438045, 17.076759268938893]]}	PB
13	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74539478432253, 17.077433554775283], [-96.74544077847034, 17.07767315504372]]}	PB
14	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74568089099037, 17.07830404339763], [-96.74564553758616, 17.078390118697474]]}	PB
15	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74526360903589, 17.078513452774043], [-96.74508138713199, 17.078454133780212], [-96.74504786679789, 17.07844322185114]]}	PB
16	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74522601734618, 17.078006045501485], [-96.74512936695938, 17.078305484354576], [-96.74508138713199, 17.078454133780212]]}	PB
17	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74515478082175, 17.078226815111414], [-96.74519884635241, 17.078238097904652]]}	PB
18	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74522601734618, 17.078006045501485], [-96.74497467265924, 17.07792670035647], [-96.74474070149732, 17.077852839731055]]}	PB
19	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74497467265924, 17.07792670035647], [-96.74494686668211, 17.078009025477108]]}	PB
20	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7450607486795, 17.077529448240988], [-96.74507077404066, 17.077500901183278]]}	PB
21	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74501362569605, 17.077511410735358], [-96.7450010110741, 17.07755296309863]]}	PB
22	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74514620841595, 17.077562160101824], [-96.745136372054, 17.077590447677682]]}	PB
23	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74562160865963, 17.077718362591042], [-96.74556119728327, 17.077760169521728]]}	PB
24	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74496822524175, 17.076768402000116], [-96.7449495189815, 17.076727717244285], [-96.74491771200947, 17.07665853939289]]}	PB
25	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74491771200947, 17.07665853939289], [-96.74470611472148, 17.076602972878188], [-96.74442208257533, 17.07652838460451]]}	PB
26	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74470611472148, 17.076602972878188], [-96.744712588063, 17.076589817664626]]}	PB
27	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74491771200947, 17.07665853939289], [-96.74473861902068, 17.076336796756017]]}	PB
28	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74473861902068, 17.076336796756017], [-96.74485503688723, 17.076280541142644], [-96.74497133578228, 17.076224343018858]]}	PB
29	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74497133578228, 17.076224343018858], [-96.74486283421739, 17.076030480033218], [-96.74475163449951, 17.075831796177102]]}	PB
30	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74497133578228, 17.076224343018858], [-96.74509211378232, 17.07643672558898], [-96.74518687211183, 17.076603353762618], [-96.74509150733464, 17.076818913413177]]}	PB
31	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74517645972877, 17.076626261005377], [-96.7449495189815, 17.076727717244285]]}	PB
32	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74475163449951, 17.075831796177102], [-96.744085241983, 17.07609627070709], [-96.74394988100309, 17.07607544594095], [-96.74391810060878, 17.07614987896973], [-96.74387074689174, 17.076260786359605]]}	PB
33	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74442208257533, 17.07652838460451], [-96.74449548987599, 17.07632950808787]]}	PB
34	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74449548987599, 17.07632950808787], [-96.74423030419712, 17.076247007299678], [-96.74410908253533, 17.076209294544274], [-96.74391810060878, 17.07614987896973]]}	PB
35	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74423030419712, 17.076247007299678], [-96.74421435553309, 17.076292023508817]]}	PB
36	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74387074689174, 17.076260786359605], [-96.74375621067799, 17.076220178065633], [-96.7436687466602, 17.07648777631054]]}	PB
37	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74442208257533, 17.07652838460451], [-96.7443939539255, 17.07660710506623], [-96.74435824910935, 17.076707028085288], [-96.74433542620255, 17.076770899965823], [-96.74430575083626, 17.076853949047443], [-96.7442747473549, 17.076940714974107]]}	PB
38	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74435824910935, 17.076707028085288], [-96.74490905978124, 17.076869279206775]]}	PB
39	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74494593438045, 17.076759268938893], [-96.74490905978124, 17.076869279206775], [-96.74488712052374, 17.076934731947812], [-96.74482889788919, 17.077108431127183], [-96.74472352106524, 17.07742280831027]]}	PB
40	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7442747473549, 17.076940714974107], [-96.7443859611968, 17.076974374343862], [-96.74468084543714, 17.07706362238628], [-96.74482889788919, 17.077108431127183]]}	PB
41	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7443859611968, 17.076974374343862], [-96.74431743812549, 17.07719894207425]]}	PB
42	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74431743812549, 17.07719894207425], [-96.74430676543284, 17.077230960152203], [-96.74423622153755, 17.077442591838096]]}	PB
43	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74468084543714, 17.07706362238628], [-96.7445975312301, 17.077314519526333]]}	PB
44	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7445975312301, 17.077314519526333], [-96.74458291070003, 17.0773560966587], [-96.74457660884791, 17.077373992129992], [-96.74453089197844, 17.077504024898214]]}	PB
45	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74472352106524, 17.07742280831027], [-96.74457660884791, 17.077373992129992]]}	PB
46	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74472352106524, 17.07742280831027], [-96.74486707605661, 17.077464871322835]]}	PB
47	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74486707605661, 17.077464871322835], [-96.74482122579668, 17.077592420730916], [-96.7448193149895, 17.077597736345844]]}	PB
48	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74453089197844, 17.077504024898214], [-96.74482122579668, 17.077592420730916]]}	PB
49	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74453089197844, 17.077504024898214], [-96.74429498329089, 17.077454842521654], [-96.74423622153755, 17.077442591838096]]}	PB
50	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74435824910935, 17.076707028085288], [-96.74413644791312, 17.07663411481038], [-96.74396316049526, 17.076577149593994], [-96.74386866441515, 17.07654608565573]]}	PB
51	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7443939539255, 17.07660710506623], [-96.74417015534173, 17.076535953277563], [-96.74399569548861, 17.076480487642385], [-96.74380306640181, 17.07652005469805]]}	PB
52	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74386866441515, 17.07654608565573], [-96.74380306640181, 17.07652005469805], [-96.74380306640181, 17.07652005469805], [-96.7436687466602, 17.07648777631054]]}	PB
53	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74399569548861, 17.076480487642385], [-96.74396316049526, 17.076577149593994]]}	PB
54	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74417015534173, 17.076535953277563], [-96.74413644791312, 17.07663411481038]]}	PB
55	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74386866441515, 17.07654608565573], [-96.74382701488285, 17.076676240444108]]}	PB
56	escalera/rampa	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7436687466602, 17.07648777631054], [-96.74363898947638, 17.076478435490504], [-96.74320435437524, 17.076342002947552]]}	PB
57	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74382701488285, 17.076676240444108], [-96.74379972025088, 17.076669351798895], [-96.74360835483836, 17.076621054813838]]}	PB
58	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74360835483836, 17.076621054813838], [-96.74363898947638, 17.076478435490504]]}	PB
59	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74360835483836, 17.076621054813838], [-96.74322309666476, 17.076516930983136]]}	PB
60	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74322309666476, 17.076516930983136], [-96.74320435437524, 17.076342002947552]]}	PB
61	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7445975312301, 17.077314519526333], [-96.74430676543284, 17.077230960152203]]}	PB
62	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74564814068184, 17.07737126701406], [-96.74518687211183, 17.076603353762618]]}	PB
63	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7448193149895, 17.077597736345844], [-96.74474070149732, 17.077852839731055]]}	PB
64	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74423622153755, 17.077442591838096], [-96.74403682440172, 17.07740250416327]]}	PB
65	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74403682440172, 17.07740250416327], [-96.74387022627259, 17.07735668967776]]}	PB
66	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74403682440172, 17.07740250416327], [-96.74385148398306, 17.077878350069582]]}	PB
67	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74385148398306, 17.077878350069582], [-96.7437692261568, 17.078173020510476]]}	PB
68	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74387022627259, 17.07735668967776], [-96.7438314340089, 17.07734441641919], [-96.74372149351859, 17.077309632987234], [-96.74368592709223, 17.077298380332568]]}	PB
69	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74387022627259, 17.07735668967776], [-96.74395144286052, 17.077094297624388], [-96.74399933982265, 17.077105751245764], [-96.74401391715895, 17.077043276947343], [-96.74390771085163, 17.077010998559825], [-96.74394519543068, 17.076894379869437], [-96.74394936038392, 17.076869390150065]]}	PB
70	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7442747473549, 17.076940714974107], [-96.74406998979406, 17.07689583211677], [-96.74394936038392, 17.076869390150065]]}	PB
71	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74430575083626, 17.076853949047443], [-96.74410434736564, 17.076787079959377], [-96.74384107159999, 17.07669966830602], [-96.74382701488285, 17.076676240444108]]}	PB
72	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74394936038392, 17.076869390150065], [-96.74398580372467, 17.07674860650645]]}	PB
73	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74368592709223, 17.077298380332568], [-96.74379473649532, 17.077170308020793], [-96.74371050851197, 17.077081125450192], [-96.743688530188, 17.077057854283634], [-96.74379972025088, 17.076669351798895]]}	PB
74	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74322309666476, 17.076516930983136], [-96.74321268428166, 17.076858977766992], [-96.74322199237348, 17.076902815876835], [-96.7432772410567, 17.07716301935265], [-96.74328027841447, 17.077287551020824], [-96.74328348848657, 17.07741916397618], [-96.7433767090765, 17.07758588541587], [-96.74339177727049, 17.077612834301288], [-96.74332722049543, 17.07790021607403]]}	PB
75	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74368592709223, 17.077298380332568], [-96.74365238110475, 17.077329988107426], [-96.7435880733165, 17.077390580334566], [-96.74356878778266, 17.077408751593108], [-96.74343967423259, 17.07779817471994], [-96.74332722049543, 17.07790021607403]]}	PB
76	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.743688530188, 17.077057854283634], [-96.74354171558669, 17.07696726655092], [-96.74322199237348, 17.076902815876835]]}	PB
77	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74473861902068, 17.076336796756017], [-96.74464282509639, 17.07637428133506], [-96.74449548987599, 17.07632950808787]]}	PB
78	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74356878778266, 17.077408751593108], [-96.74348606304164, 17.077485039849655], [-96.7433767090765, 17.07758588541587]]}	PB
79	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74348606304164, 17.077485039849655], [-96.74328963690505, 17.077296532242446], [-96.74328027841447, 17.077287551020824]]}	PB
80	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74444134548396, 17.07748632384697], [-96.74441010833476, 17.077575870341374], [-96.74449965482916, 17.077607107490586], [-96.74433305670003, 17.078036097673085]]}	PB
81	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74433305670003, 17.078036097673085], [-96.74409216093177, 17.07795718803224], [-96.74385148398306, 17.077878350069582]]}	PB
82	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74433305670003, 17.078036097673085], [-96.74423205658425, 17.07831514953937]]}	PB
83	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74358232388066, 17.076992256270277], [-96.74328963690505, 17.077296532242446]]}	PB
84	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74332722049543, 17.07790021607403], [-96.7434344680411, 17.07793665941477], [-96.74338344736405, 17.078131370978188]]}	PB
85	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74474070149732, 17.077852839731055], [-96.74462841926437, 17.078157765795048], [-96.74456793310405, 17.0783220287092], [-96.74453193321672, 17.07841979398924]]}	PB
86	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74453193321672, 17.07841979398924], [-96.74423205658425, 17.07831514953937]]}	PB
87	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74423205658425, 17.07831514953937], [-96.74421963704872, 17.078311414679046], [-96.74408836569792, 17.078271938149644]]}	PB
88	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74408836569792, 17.078271938149644], [-96.74402018468228, 17.078250805371553], [-96.7437692261568, 17.078173020510476]]}	PB
89	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7437692261568, 17.078173020510476], [-96.74376182865382, 17.078202801425697], [-96.74368853018801, 17.07849788686227]]}	PB
90	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74408836569792, 17.078271938149644], [-96.74399153053535, 17.078591598309902]]}	PB
91	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74399153053535, 17.078591598309902], [-96.74368853018801, 17.07849788686227]]}	PB
92	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74376182865382, 17.078202801425697], [-96.74338344736405, 17.078131370978188]]}	PB
93	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74399153053535, 17.078591598309902], [-96.7439363449051, 17.07875819643903]]}	PB
94	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74453193321672, 17.07841979398924], [-96.74449437159636, 17.078546774690942], [-96.74444022585598, 17.078729819619234], [-96.74442563179286, 17.078779156265426], [-96.74439240728358, 17.07889147494233]]}	PB
95	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74504786679789, 17.07844322185114], [-96.74456793310405, 17.0783220287092]]}	PB
96	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74515478082175, 17.078226815111414], [-96.74501753072886, 17.078184288866854], [-96.74489909925168, 17.078147551447543], [-96.74478034217184, 17.07811071302636], [-96.74465896429017, 17.078073061632995]]}	PB
97	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74512936695938, 17.078305484354576], [-96.74498884087485, 17.078264046274338], [-96.74486935580379, 17.078228812730476], [-96.74475494292004, 17.078195074864134], [-96.74462841926437, 17.078157765795048]]}	PB
98	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74478034217184, 17.07811071302636], [-96.74475494292004, 17.078195074864134]]}	PB
99	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74489909925168, 17.078147551447543], [-96.74486935580379, 17.078228812730476]]}	PB
100	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74501753072886, 17.078184288866854], [-96.74498884087485, 17.078264046274338]]}	PB
101	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7459074090203, 17.0783843918868], [-96.74589907911385, 17.078506216768726]]}	PB
102	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74589907911385, 17.078506216768726], [-96.74589323844077, 17.0787748877301], [-96.74589323844077, 17.0787748877301], [-96.74589753221791, 17.07878833166648], [-96.74592615130983, 17.07887793884434]]}	PB
103	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74589907911385, 17.078506216768726], [-96.74609170820065, 17.078587433356674]]}	PB
104	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74589323844077, 17.0787748877301], [-96.74524378975492, 17.07857779148466]]}	PB
105	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74513108245873, 17.078943669647675], [-96.74538887234341, 17.079018506015785]]}	PB
106	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74495051101614, 17.078418752750935], [-96.74489348070473, 17.078586659368295], [-96.74480758700498, 17.0788395445485]]}	PB
107	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74480758700498, 17.0788395445485], [-96.74475560113133, 17.078995188945793]]}	PB
108	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74475560113133, 17.078995188945793], [-96.74439240728358, 17.07889147494233]]}	PB
109	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74475560113133, 17.078995188945793], [-96.74471414992043, 17.07914033089771], [-96.74482556241928, 17.07917677423846]]}	PB
110	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74439240728358, 17.07889147494233], [-96.74421490854525, 17.07883960316492], [-96.7439363449051, 17.07875819643903]]}	PB
111	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74421490854525, 17.07883960316492], [-96.74407851825262, 17.0792713137966]]}	PB
112	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7439363449051, 17.07875819643903], [-96.7438405509808, 17.079055990594835], [-96.74373955086502, 17.079023712207317], [-96.74372659745352, 17.07906827194289], [-96.74370106572137, 17.079154200517205]]}	PB
113	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74407851825262, 17.0792713137966], [-96.7441087105185, 17.07934787084229], [-96.74402719294736, 17.079586761821844], [-96.74406988371796, 17.079599777300682]]}	PB
114	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74407851825262, 17.0792713137966], [-96.7439624165364, 17.07923333462853], [-96.74370106572137, 17.079154200517205]]}	PB
115	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74370106572137, 17.079154200517205], [-96.74361538319692, 17.079182240739552], [-96.74357165118803, 17.07934883886868]]}	PB
116	Escalera/rampa	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74357165118803, 17.07934883886868], [-96.74339672315243, 17.079301983144862]]}	PB
117	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74485503688723, 17.076280541142644], [-96.74484833950723, 17.07626924642078]]}	PB
118	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74486283421739, 17.076030480033218], [-96.74483818743374, 17.07604551033955]]}	PB
119	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74485503688723, 17.076280541142644], [-96.74487672952051, 17.076317989389274]]}	PB
120	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74509211378232, 17.07643672558898], [-96.74507767224438, 17.076446387087767]]}	PB
121	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7450781928635, 17.076670253323787], [-96.74507246605282, 17.076662964655636]]}	PB
122	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74488712052374, 17.076934731947812], [-96.74433542620255, 17.076770899965823]]}	PB
123	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74371050851197, 17.077081125450192], [-96.74366939743409, 17.077114341461748]]}	PB
124	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74365238110475, 17.077329988107426], [-96.74364232523811, 17.077321027265697]]}	PB
125	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7438314340089, 17.07734441641919], [-96.74379723342516, 17.077453970353357], [-96.74378185117125, 17.077503243969435]]}	PB
126	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74372149351859, 17.077309632987234], [-96.74368813972362, 17.07742306861979], [-96.74368092219909, 17.077420725325947], [-96.7435880733165, 17.077390580334566]]}	PB
127	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74368092219909, 17.077420725325947], [-96.74366627371916, 17.077469924343607]]}	PB
128	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74368813972362, 17.07742306861979], [-96.74379723342516, 17.077453970353357]]}	PB
129	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74429498329089, 17.077454842521654], [-96.7442550939818, 17.077561032695478]]}	PB
130	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74409216093177, 17.07795718803224], [-96.74409682575914, 17.077942646535014]]}	PB
131	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74409216093177, 17.07795718803224], [-96.74407287727807, 17.078023863122965]]}	PB
132	escalera	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74421963704872, 17.078311414679046], [-96.74425249088603, 17.078199832396855], [-96.74424207850295, 17.078197229301086]]}	PB
133	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74402018468228, 17.078250805371553], [-96.7440244596968, 17.078233672641833]]}	PB
134	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74442563179286, 17.078779156265426], [-96.7443035115631, 17.078735549505833]]}	PB
135	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74444022585598, 17.078729819619234], [-96.74448208393277, 17.078740235078214]]}	PB
136	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74449437159636, 17.078546774690942], [-96.74454039327796, 17.07856270394686]]}	PB
137	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74439240728358, 17.07889147494233], [-96.74436077966999, 17.079008874561435]]}	PB
138	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7439624165364, 17.07923333462853], [-96.74392951970796, 17.079330839387627], [-96.74392450081933, 17.079345715153767]]}	PB
139	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74370106572137, 17.079154200517205], [-96.74369684418947, 17.079169708241515], [-96.74367259328619, 17.079258793514594], [-96.74366367062339, 17.079291570761804]]}	PB
140	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74372659745352, 17.07906827194289], [-96.74362826852096, 17.07903021994673]]}	PB
141	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74489348070473, 17.078586659368295], [-96.74497927522437, 17.078615286481373]]}	PB
142	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.7459007711261, 17.07885373005369], [-96.74591638970071, 17.078848003243003]]}	PB
143	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74591638970071, 17.078848003243003], [-96.74592940517955, 17.078841235194005]]}	PB
144	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74482556241928, 17.07917677423846], [-96.74481319771436, 17.07920970339992]]}	PB
145	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74406988371796, 17.079599777300682], [-96.74406558860987, 17.079613703863053]]}	PB
146	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74377430219347, 17.078525089213027], [-96.74375399804649, 17.07860214084775]]}	PB
147	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74387582292842, 17.078943146393314], [-96.74367278145854, 17.078880151475737], [-96.74368423507993, 17.07884110503922]]}	PB
148	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74582751670546, 17.077703779436895], [-96.74570957374196, 17.07748267951291]]}	PB
149	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74589753221791, 17.07878833166648], [-96.7457984694624, 17.078828089560368], [-96.74580419627308, 17.078839022562594]]}	PB
150	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74589753221791, 17.07878833166648], [-96.74596975316389, 17.07876040907041], [-96.74597704183203, 17.078775507025863]]}	PB
151	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74586817120867, 17.07776767733751], [-96.74586817120867, 17.07776767733751], [-96.74562634297017, 17.077786675146918]]}	PB
152	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74482889788919, 17.077108431127183], [-96.74486707605661, 17.077464871322835]]}	PB
153	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74482889788919, 17.077108431127183], [-96.74470580374475, 17.077250637929325]]}	PB
154	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74470580374475, 17.077250637929325], [-96.74472352106524, 17.07742280831027]]}	PB
155	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74470580374475, 17.077250637929325], [-96.74457660884791, 17.077373992129992]]}	PB
156	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74470580374475, 17.077250637929325], [-96.74470580374475, 17.077250637929325], [-96.74468084543714, 17.07706362238628]]}	PB
157	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74392951970796, 17.079330839387627], [-96.74367259328619, 17.079258793514594]]}	PB
158	andador	PB	\N	t	{"type": "LineString", "coordinates": [[-96.74369684418947, 17.079169708241515], [-96.74374792144515, 17.079279149114033]]}	PB
159	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74484833950723, 17.07626924642078], [-96.74480666557119, 17.076195652022875]]}	PB
160	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74480666557119, 17.076195652022875], [-96.74477803151775, 17.076209969049593]]}	PB
161	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74480666557119, 17.076195652022875], [-96.74483080928441, 17.07618328731798]]}	PB
162	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74480666557119, 17.076195652022875], [-96.74475772737077, 17.076114956054088]]}	PB
163	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74475772737077, 17.076114956054088], [-96.74472987424606, 17.076129793699963]]}	PB
164	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74475772737077, 17.076114956054088], [-96.74477516811241, 17.076105324599748]]}	PB
165	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74475772737077, 17.076114956054088], [-96.74474803083903, 17.076098963284473]]}	PB
166	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74474803083903, 17.076098963284473], [-96.74472330142925, 17.076057574061775]]}	PB
167	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74472330142925, 17.076057574061775], [-96.74469648954285, 17.076072672017222]]}	PB
168	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74472330142925, 17.076057574061775], [-96.74471184780786, 17.07603902700443]]}	PB
169	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74471184780786, 17.07603902700443], [-96.74473547090196, 17.07602457982292]]}	PB
170	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74471184780786, 17.07603902700443], [-96.74470599084239, 17.076030046324032]]}	PB
171	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74470599084239, 17.076030046324032], [-96.74473019963303, 17.07601677053562]]}	PB
172	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74470599084239, 17.076030046324032], [-96.74467969957514, 17.07598240967149]]}	PB
173	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74467969957514, 17.07598240967149], [-96.74465152106346, 17.075995750537295]]}	PB
174	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74467969957514, 17.07598240967149], [-96.7446777472533, 17.075979285956567]]}	PB
175	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.7446777472533, 17.075979285956567], [-96.74470117511521, 17.07596653078731]]}	PB
176	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.7446777472533, 17.075979285956567], [-96.7446487227355, 17.075931779458816]]}	PB
177	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.7446487227355, 17.075931779458816], [-96.74462034899165, 17.075945185402016]]}	PB
178	andador	PB	8	t	{"type": "LineString", "coordinates": [[-96.74483818743374, 17.07604551033955], [-96.74474681063788, 17.076096653036977]]}	PB
179	escaleras	PB	8	t	{"type": "LineString", "coordinates": [[-96.74474316630379, 17.076091186535866], [-96.74465609275038, 17.076139864426715], [-96.74466286079938, 17.076151057738514], [-96.74475058512674, 17.076103811550336]]}	P1
180	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74475058512674, 17.076103811550336], [-96.74475448977041, 17.076110124057575]]}	P1
181	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74475058512674, 17.076103811550336], [-96.7447229272342, 17.07605773675526]]}	P1
182	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.7447229272342, 17.07605773675526], [-96.74469648954285, 17.076072672017222]]}	P1
183	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.7447229272342, 17.07605773675526], [-96.74471163223903, 17.076039134788875]]}	P1
184	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74471163223903, 17.076039134788875], [-96.74473547090196, 17.07602457982292]]}	P1
185	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74471163223903, 17.076039134788875], [-96.74470575900425, 17.076030154108473]]}	P1
186	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74470575900425, 17.076030154108473], [-96.74473019963303, 17.07601677053562]]}	P1
187	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74470575900425, 17.076030154108473], [-96.74467945146765, 17.07598245237854]]}	P1
188	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74467945146765, 17.07598245237854], [-96.74465152106346, 17.075995750537295]]}	P1
189	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74467945146765, 17.07598245237854], [-96.74467756422324, 17.075979410010362]]}	P1
190	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74467756422324, 17.075979410010362], [-96.74470117511521, 17.07596653078731]]}	P1
191	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74467756422324, 17.075979410010362], [-96.74464831193451, 17.07593178962717]]}	P1
192	andador	P1	8	t	{"type": "LineString", "coordinates": [[-96.74464831193451, 17.07593178962717], [-96.74462034899165, 17.075945185402016]]}	P1
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id, nombre, correo, password_hash, rol_id, activo, creado_en) FROM stdin;
7	Administrador ITO	admin@itoaxaca.edu.mx	$2a$10$FJvTOESxUufRL/AqWPCX7ean0BuZF/ir7xCl7wVaACY8aeJe0yHYC	3	t	2026-11-24 16:56:31.183414
8	Moderador Campus	moderador@itoaxaca.edu.mx	$2a$10$C1NGg2iOJ3yx2fefflzFv.GsaUw/zRIf3TseT9rbjt0MLASazR7Dy	2	t	2026-11-24 16:56:31.183414
9	Manuel Lopez	20161247@itoaxaca.edu.mx	$2a$10$LqYl3VTtz7434NyErbrlqePBoTT9bbP8DI7YzX8dW/0X6aDgk7jdi	1	t	2026-11-24 16:56:31.183414
\.


--
-- Name: eventos_campus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.eventos_campus_id_seq', 1, false);


--
-- Name: reportes_incidencia_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reportes_incidencia_id_seq', 1, false);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 3, true);


--
-- Name: sugerencias_lugar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sugerencias_lugar_id_seq', 1, false);


--
-- Name: tramos_ruta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tramos_ruta_id_seq', 192, true);


--
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 9, true);


--
-- Name: campus_metadata campus_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campus_metadata
    ADD CONSTRAINT campus_metadata_pkey PRIMARY KEY (id);


--
-- Name: edificios edificios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edificios
    ADD CONSTRAINT edificios_pkey PRIMARY KEY (id);


--
-- Name: eventos_campus eventos_campus_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos_campus
    ADD CONSTRAINT eventos_campus_pkey PRIMARY KEY (id);


--
-- Name: lugares lugares_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lugares
    ADD CONSTRAINT lugares_pkey PRIMARY KEY (id);


--
-- Name: reportes_incidencia reportes_incidencia_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_incidencia
    ADD CONSTRAINT reportes_incidencia_pkey PRIMARY KEY (id);


--
-- Name: roles roles_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_nombre_key UNIQUE (nombre);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: sugerencias_lugar sugerencias_lugar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sugerencias_lugar
    ADD CONSTRAINT sugerencias_lugar_pkey PRIMARY KEY (id);


--
-- Name: tramos_ruta tramos_ruta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tramos_ruta
    ADD CONSTRAINT tramos_ruta_pkey PRIMARY KEY (id);


--
-- Name: usuarios usuarios_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_correo_key UNIQUE (correo);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- Name: idx_eventos_campus_estado_fechas; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_eventos_campus_estado_fechas ON public.eventos_campus USING btree (estado, fecha_inicio, fecha_fin);


--
-- Name: eventos_campus eventos_campus_creado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos_campus
    ADD CONSTRAINT eventos_campus_creado_por_fkey FOREIGN KEY (creado_por) REFERENCES public.usuarios(id) ON DELETE SET NULL;


--
-- Name: lugares lugares_edificio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lugares
    ADD CONSTRAINT lugares_edificio_id_fkey FOREIGN KEY (edificio_id) REFERENCES public.edificios(id) ON DELETE SET NULL;


--
-- Name: reportes_incidencia reportes_incidencia_tramo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_incidencia
    ADD CONSTRAINT reportes_incidencia_tramo_id_fkey FOREIGN KEY (tramo_id) REFERENCES public.tramos_ruta(id) ON DELETE CASCADE;


--
-- Name: reportes_incidencia reportes_incidencia_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_incidencia
    ADD CONSTRAINT reportes_incidencia_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


--
-- Name: sugerencias_lugar sugerencias_lugar_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sugerencias_lugar
    ADD CONSTRAINT sugerencias_lugar_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


--
-- Name: usuarios usuarios_rol_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_rol_id_fkey FOREIGN KEY (rol_id) REFERENCES public.roles(id);


--
-- PostgreSQL database dump complete
--

\unrestrict Vdgp6mc8PSZV36ibJrWe22UHzMwgpkcIyHN37RIPclWWR0lG5bsSYDMBKIOb8Ja

