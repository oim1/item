--
-- PostgreSQL database dump
--

\restrict TbFlYJJoBbHgG9MgBRrg6jBCtKlVQzNs5wCwjTPn7d4PsY9iJyfglFopdepGcLa

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4 (Homebrew)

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

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: physiologicaldomain; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public.physiologicaldomain (
    date text,
    userid integer NOT NULL,
    entryid integer NOT NULL,
    type text,
    value double precision
);


ALTER TABLE public.physiologicaldomain OWNER TO doadmin;

--
-- Name: physiologicaldomain_entryid_seq; Type: SEQUENCE; Schema: public; Owner: doadmin
--

CREATE SEQUENCE public.physiologicaldomain_entryid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.physiologicaldomain_entryid_seq OWNER TO doadmin;

--
-- Name: physiologicaldomain_entryid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: doadmin
--

ALTER SEQUENCE public.physiologicaldomain_entryid_seq OWNED BY public.physiologicaldomain.entryid;


--
-- Name: physiologicaldomain_userid_seq; Type: SEQUENCE; Schema: public; Owner: doadmin
--

CREATE SEQUENCE public.physiologicaldomain_userid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.physiologicaldomain_userid_seq OWNER TO doadmin;

--
-- Name: physiologicaldomain_userid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: doadmin
--

ALTER SEQUENCE public.physiologicaldomain_userid_seq OWNED BY public.physiologicaldomain.userid;


--
-- Name: activitydomain; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public.activitydomain (
    userid integer DEFAULT nextval('public.physiologicaldomain_userid_seq'::regclass) NOT NULL,
    entryid integer DEFAULT nextval('public.physiologicaldomain_entryid_seq'::regclass) NOT NULL,
    date text,
    value double precision,
    type text
);


ALTER TABLE public.activitydomain OWNER TO doadmin;

--
-- Name: chemotherapy_events; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public.chemotherapy_events (
    chemo_event_id integer NOT NULL,
    timeline_event_id integer NOT NULL,
    drug_type text NOT NULL,
    dosage text NOT NULL,
    route text NOT NULL,
    duration_hours double precision NOT NULL,
    location text NOT NULL
);


ALTER TABLE public.chemotherapy_events OWNER TO doadmin;

--
-- Name: chemotherapy_events_chemo_event_id_seq; Type: SEQUENCE; Schema: public; Owner: doadmin
--

CREATE SEQUENCE public.chemotherapy_events_chemo_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.chemotherapy_events_chemo_event_id_seq OWNER TO doadmin;

--
-- Name: chemotherapy_events_chemo_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: doadmin
--

ALTER SEQUENCE public.chemotherapy_events_chemo_event_id_seq OWNED BY public.chemotherapy_events.chemo_event_id;


--
-- Name: domain_percentages; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public.domain_percentages (
    percentage_id integer NOT NULL,
    entry_date text NOT NULL,
    patient_id integer NOT NULL,
    physiological double precision,
    activity double precision,
    sleep double precision,
    self_reported double precision
);


ALTER TABLE public.domain_percentages OWNER TO doadmin;

--
-- Name: domain_percentages_percentage_id_seq; Type: SEQUENCE; Schema: public; Owner: doadmin
--

CREATE SEQUENCE public.domain_percentages_percentage_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.domain_percentages_percentage_id_seq OWNER TO doadmin;

--
-- Name: domain_percentages_percentage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: doadmin
--

ALTER SEQUENCE public.domain_percentages_percentage_id_seq OWNED BY public.domain_percentages.percentage_id;


--
-- Name: events; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public.events (
    id integer NOT NULL,
    event_id text NOT NULL,
    event_date text NOT NULL,
    notes text,
    doctor_id text,
    title text NOT NULL,
    patient_id integer NOT NULL
);


ALTER TABLE public.events OWNER TO doadmin;

--
-- Name: events_id_seq; Type: SEQUENCE; Schema: public; Owner: doadmin
--

CREATE SEQUENCE public.events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.events_id_seq OWNER TO doadmin;

--
-- Name: events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: doadmin
--

ALTER SEQUENCE public.events_id_seq OWNED BY public.events.id;


--
-- Name: selfreported; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public.selfreported (
    entryid integer NOT NULL,
    userid integer,
    entry_date character varying,
    mood integer NOT NULL
);


ALTER TABLE public.selfreported OWNER TO doadmin;

--
-- Name: sleepdomain; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public.sleepdomain (
    userid integer NOT NULL,
    entryid integer NOT NULL,
    type character varying NOT NULL,
    state character varying NOT NULL,
    start_date character varying,
    start_time character varying,
    end_date character varying,
    end_time character varying NOT NULL
);


ALTER TABLE public.sleepdomain OWNER TO doadmin;

--
-- Name: user; Type: TABLE; Schema: public; Owner: doadmin
--

CREATE TABLE public."user" (
    id integer NOT NULL,
    email text,
    cancer_type text,
    urn text,
    name text,
    cycle_duration_days integer,
    cycle_count integer DEFAULT 0,
    treatment_start_date text,
    sleep_percentage double precision,
    physiological_percentage double precision,
    patient_reported_percentage double precision,
    activity_percentage double precision
);


ALTER TABLE public."user" OWNER TO doadmin;

--
-- Name: user_id_seq; Type: SEQUENCE; Schema: public; Owner: doadmin
--

CREATE SEQUENCE public.user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_id_seq OWNER TO doadmin;

--
-- Name: user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: doadmin
--

ALTER SEQUENCE public.user_id_seq OWNED BY public."user".id;


--
-- Name: chemotherapy_events chemo_event_id; Type: DEFAULT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.chemotherapy_events ALTER COLUMN chemo_event_id SET DEFAULT nextval('public.chemotherapy_events_chemo_event_id_seq'::regclass);


--
-- Name: domain_percentages percentage_id; Type: DEFAULT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.domain_percentages ALTER COLUMN percentage_id SET DEFAULT nextval('public.domain_percentages_percentage_id_seq'::regclass);


--
-- Name: events id; Type: DEFAULT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.events ALTER COLUMN id SET DEFAULT nextval('public.events_id_seq'::regclass);


--
-- Name: physiologicaldomain userid; Type: DEFAULT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.physiologicaldomain ALTER COLUMN userid SET DEFAULT nextval('public.physiologicaldomain_userid_seq'::regclass);


--
-- Name: physiologicaldomain entryid; Type: DEFAULT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.physiologicaldomain ALTER COLUMN entryid SET DEFAULT nextval('public.physiologicaldomain_entryid_seq'::regclass);


--
-- Name: user id; Type: DEFAULT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."user" ALTER COLUMN id SET DEFAULT nextval('public.user_id_seq'::regclass);


--
-- Data for Name: activitydomain; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public.activitydomain (userid, entryid, date, value, type) FROM stdin;
1	1	2025-06-01	176.240032982791	HKQuantityTypeIdentifierActiveEnergyBurned
1	2	2025-06-02	161.516012906309	HKQuantityTypeIdentifierActiveEnergyBurned
1	3	2025-06-03	290.177965105162	HKQuantityTypeIdentifierActiveEnergyBurned
1	4	2025-06-04	357.452992829827	HKQuantityTypeIdentifierActiveEnergyBurned
1	5	2025-06-05	22.9470152963671	HKQuantityTypeIdentifierActiveEnergyBurned
1	6	2025-06-06	274.165967495219	HKQuantityTypeIdentifierActiveEnergyBurned
1	7	2025-06-07	156.35200334608	HKQuantityTypeIdentifierActiveEnergyBurned
1	8	2025-06-08	372.562967973231	HKQuantityTypeIdentifierActiveEnergyBurned
1	9	2025-06-10	139.820006214149	HKQuantityTypeIdentifierActiveEnergyBurned
1	10	2025-06-11	439.862910611854	HKQuantityTypeIdentifierActiveEnergyBurned
1	11	2025-06-13	283.569997131931	HKQuantityTypeIdentifierActiveEnergyBurned
1	12	2025-06-14	116.86403585086	HKQuantityTypeIdentifierActiveEnergyBurned
1	13	2025-06-15	450.243106596558	HKQuantityTypeIdentifierActiveEnergyBurned
1	14	2025-06-16	557.526881453154	HKQuantityTypeIdentifierActiveEnergyBurned
1	15	2025-06-17	383.547046845124	HKQuantityTypeIdentifierActiveEnergyBurned
1	16	2025-06-18	302.855078393881	HKQuantityTypeIdentifierActiveEnergyBurned
1	17	2025-06-19	207.676059751434	HKQuantityTypeIdentifierActiveEnergyBurned
1	18	2025-06-20	400.673011472275	HKQuantityTypeIdentifierActiveEnergyBurned
1	19	2025-06-21	579.795865678776	HKQuantityTypeIdentifierActiveEnergyBurned
1	20	2025-06-22	327.238007170172	HKQuantityTypeIdentifierActiveEnergyBurned
1	21	2025-06-23	227.266018164435	HKQuantityTypeIdentifierActiveEnergyBurned
1	22	2025-06-24	3.57900095602294	HKQuantityTypeIdentifierActiveEnergyBurned
1	23	2025-06-26	148.140028680688	HKQuantityTypeIdentifierActiveEnergyBurned
1	24	2025-06-27	148.480015774378	HKQuantityTypeIdentifierActiveEnergyBurned
1	25	2025-06-28	214.38496128107	HKQuantityTypeIdentifierActiveEnergyBurned
1	26	2025-06-29	208.755971797323	HKQuantityTypeIdentifierActiveEnergyBurned
1	27	2025-06-30	228.095015296367	HKQuantityTypeIdentifierActiveEnergyBurned
1	28	2025-07-03	1.822	HKQuantityTypeIdentifierActiveEnergyBurned
1	29	2025-07-04	223.045040630975	HKQuantityTypeIdentifierActiveEnergyBurned
1	30	2025-07-05	52.1600038240917	HKQuantityTypeIdentifierActiveEnergyBurned
1	31	2025-07-06	310.756045411089	HKQuantityTypeIdentifierActiveEnergyBurned
1	32	2025-07-07	220.996029636711	HKQuantityTypeIdentifierActiveEnergyBurned
1	33	2025-07-08	283.242050669216	HKQuantityTypeIdentifierActiveEnergyBurned
1	34	2025-07-09	2.56699330783938	HKQuantityTypeIdentifierActiveEnergyBurned
1	35	2025-07-11	162.014983269598	HKQuantityTypeIdentifierActiveEnergyBurned
1	36	2025-07-12	150.62001959847	HKQuantityTypeIdentifierActiveEnergyBurned
1	37	2025-07-13	166.09100334608	HKQuantityTypeIdentifierActiveEnergyBurned
1	38	2025-07-14	294.296976577437	HKQuantityTypeIdentifierActiveEnergyBurned
1	39	2025-07-15	326.121001912045	HKQuantityTypeIdentifierActiveEnergyBurned
1	40	2025-07-16	10.9739937858508	HKQuantityTypeIdentifierActiveEnergyBurned
1	41	2025-07-18	272.379005736137	HKQuantityTypeIdentifierActiveEnergyBurned
1	42	2025-07-20	233.397013862332	HKQuantityTypeIdentifierActiveEnergyBurned
1	43	2025-07-21	50.6469942638623	HKQuantityTypeIdentifierActiveEnergyBurned
1	44	2025-07-24	267.61590917782	HKQuantityTypeIdentifierActiveEnergyBurned
1	45	2025-07-25	419.241049235181	HKQuantityTypeIdentifierActiveEnergyBurned
1	46	2025-07-26	554.874080305927	HKQuantityTypeIdentifierActiveEnergyBurned
1	47	2025-07-27	248.944978967495	HKQuantityTypeIdentifierActiveEnergyBurned
1	48	2025-07-28	183.850042543021	HKQuantityTypeIdentifierActiveEnergyBurned
1	49	2025-07-29	211.285041108986	HKQuantityTypeIdentifierActiveEnergyBurned
1	50	2025-07-30	491.518067399617	HKQuantityTypeIdentifierActiveEnergyBurned
1	51	2025-07-31	548.42699378585	HKQuantityTypeIdentifierActiveEnergyBurned
1	52	2025-08-01	243.596955544933	HKQuantityTypeIdentifierActiveEnergyBurned
1	53	2025-08-02	248.663955544933	HKQuantityTypeIdentifierActiveEnergyBurned
1	54	2025-08-03	387.797923518164	HKQuantityTypeIdentifierActiveEnergyBurned
1	55	2025-08-04	398.464015774378	HKQuantityTypeIdentifierActiveEnergyBurned
1	56	2025-08-05	431.360943594646	HKQuantityTypeIdentifierActiveEnergyBurned
1	57	2025-08-07	153.328956022944	HKQuantityTypeIdentifierActiveEnergyBurned
1	58	2025-08-08	294.201981835564	HKQuantityTypeIdentifierActiveEnergyBurned
1	59	2025-08-09	211.123018164435	HKQuantityTypeIdentifierActiveEnergyBurned
1	60	2025-08-10	354.344032026768	HKQuantityTypeIdentifierActiveEnergyBurned
1	61	2025-08-11	219.866960325047	HKQuantityTypeIdentifierActiveEnergyBurned
1	62	2025-08-12	460.415962237093	HKQuantityTypeIdentifierActiveEnergyBurned
1	63	2025-08-13	285.907140057361	HKQuantityTypeIdentifierActiveEnergyBurned
1	64	2025-08-14	208.725018642447	HKQuantityTypeIdentifierActiveEnergyBurned
1	65	2025-08-15	442.035024856596	HKQuantityTypeIdentifierActiveEnergyBurned
1	66	2025-08-16	409.443092256214	HKQuantityTypeIdentifierActiveEnergyBurned
1	67	2025-08-18	362.43903585086	HKQuantityTypeIdentifierActiveEnergyBurned
1	68	2025-08-19	410.72504875717	HKQuantityTypeIdentifierActiveEnergyBurned
1	69	2025-08-20	340.240998087954	HKQuantityTypeIdentifierActiveEnergyBurned
1	70	2025-08-21	231.330000956022	HKQuantityTypeIdentifierActiveEnergyBurned
1	71	2025-08-22	284.517995697896	HKQuantityTypeIdentifierActiveEnergyBurned
1	72	2025-08-23	411.636917304015	HKQuantityTypeIdentifierActiveEnergyBurned
1	73	2025-08-24	378.258974665392	HKQuantityTypeIdentifierActiveEnergyBurned
1	74	2025-08-25	167.673989483747	HKQuantityTypeIdentifierActiveEnergyBurned
1	75	2025-08-26	277.970999043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	76	2025-08-27	481.554845602294	HKQuantityTypeIdentifierActiveEnergyBurned
1	77	2025-08-28	192.871983269598	HKQuantityTypeIdentifierActiveEnergyBurned
1	78	2025-08-29	296.627967973231	HKQuantityTypeIdentifierActiveEnergyBurned
1	79	2025-08-30	586.473147227533	HKQuantityTypeIdentifierActiveEnergyBurned
1	80	2025-08-31	253.547023422562	HKQuantityTypeIdentifierActiveEnergyBurned
1	81	2025-09-01	408.084957456978	HKQuantityTypeIdentifierActiveEnergyBurned
1	82	2025-09-02	3.24500478011472	HKQuantityTypeIdentifierActiveEnergyBurned
1	83	2025-09-03	306.830952676864	HKQuantityTypeIdentifierActiveEnergyBurned
1	84	2025-09-05	543.662066921606	HKQuantityTypeIdentifierActiveEnergyBurned
1	85	2025-09-06	567.663143881453	HKQuantityTypeIdentifierActiveEnergyBurned
1	86	2025-09-07	449.007997609942	HKQuantityTypeIdentifierActiveEnergyBurned
1	87	2025-09-08	257.58297418738	HKQuantityTypeIdentifierActiveEnergyBurned
1	88	2025-09-09	191.983978967495	HKQuantityTypeIdentifierActiveEnergyBurned
1	89	2025-09-10	527.400002868068	HKQuantityTypeIdentifierActiveEnergyBurned
1	90	2025-09-11	91.637034416826	HKQuantityTypeIdentifierActiveEnergyBurned
1	91	2025-09-12	620.484922562141	HKQuantityTypeIdentifierActiveEnergyBurned
1	92	2025-09-13	1.21599904397705	HKQuantityTypeIdentifierActiveEnergyBurned
1	93	2025-09-14	397.63298709369	HKQuantityTypeIdentifierActiveEnergyBurned
1	94	2025-09-15	104.208993307839	HKQuantityTypeIdentifierActiveEnergyBurned
1	95	2025-09-16	251.027094646271	HKQuantityTypeIdentifierActiveEnergyBurned
1	96	2025-09-17	278.308955066921	HKQuantityTypeIdentifierActiveEnergyBurned
1	97	2025-09-19	496.276996175908	HKQuantityTypeIdentifierActiveEnergyBurned
1	98	2025-09-20	435.459020554493	HKQuantityTypeIdentifierActiveEnergyBurned
1	99	2025-09-21	258.005976577437	HKQuantityTypeIdentifierActiveEnergyBurned
1	100	2025-09-22	180.939022466539	HKQuantityTypeIdentifierActiveEnergyBurned
1	101	2025-09-23	586.878952676864	HKQuantityTypeIdentifierActiveEnergyBurned
1	102	2025-09-24	139.490992351816	HKQuantityTypeIdentifierActiveEnergyBurned
1	103	2025-09-25	357.14297753346	HKQuantityTypeIdentifierActiveEnergyBurned
1	104	2025-09-26	296.757900095602	HKQuantityTypeIdentifierActiveEnergyBurned
1	105	2025-09-27	181.559964149139	HKQuantityTypeIdentifierActiveEnergyBurned
1	106	2025-09-28	494.212030592734	HKQuantityTypeIdentifierActiveEnergyBurned
1	107	2025-09-29	317.667978967495	HKQuantityTypeIdentifierActiveEnergyBurned
1	108	2025-09-30	129.650993307839	HKQuantityTypeIdentifierActiveEnergyBurned
1	109	2025-10-01	321.875021510516	HKQuantityTypeIdentifierActiveEnergyBurned
1	110	2025-10-03	220.476023422562	HKQuantityTypeIdentifierActiveEnergyBurned
1	111	2025-10-04	312.427991395793	HKQuantityTypeIdentifierActiveEnergyBurned
1	112	2025-10-05	203.276936902485	HKQuantityTypeIdentifierActiveEnergyBurned
1	113	2025-10-06	293.472043021032	HKQuantityTypeIdentifierActiveEnergyBurned
1	114	2025-10-07	212.33500334608	HKQuantityTypeIdentifierActiveEnergyBurned
1	115	2025-10-08	289.192960325047	HKQuantityTypeIdentifierActiveEnergyBurned
1	116	2025-10-09	316.636023900573	HKQuantityTypeIdentifierActiveEnergyBurned
1	117	2025-10-10	162.902929254302	HKQuantityTypeIdentifierActiveEnergyBurned
1	118	2025-10-11	9.76300525812619	HKQuantityTypeIdentifierActiveEnergyBurned
1	119	2025-10-12	322.296000956022	HKQuantityTypeIdentifierActiveEnergyBurned
1	120	2025-10-13	192.625975621414	HKQuantityTypeIdentifierActiveEnergyBurned
1	121	2025-10-15	204.548995697896	HKQuantityTypeIdentifierActiveEnergyBurned
1	122	2025-10-16	249.251951242829	HKQuantityTypeIdentifierActiveEnergyBurned
1	123	2025-10-17	28.6299636711281	HKQuantityTypeIdentifierActiveEnergyBurned
1	124	2025-10-18	276.018987571701	HKQuantityTypeIdentifierActiveEnergyBurned
1	125	2025-10-19	252.450945984703	HKQuantityTypeIdentifierActiveEnergyBurned
1	126	2025-10-20	257.21599043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	127	2025-10-21	259.678967495219	HKQuantityTypeIdentifierActiveEnergyBurned
1	128	2025-10-22	289.351950286806	HKQuantityTypeIdentifierActiveEnergyBurned
1	129	2025-10-23	378.401060229445	HKQuantityTypeIdentifierActiveEnergyBurned
1	130	2025-10-24	545.943076003824	HKQuantityTypeIdentifierActiveEnergyBurned
1	131	2025-10-25	712.092006214149	HKQuantityTypeIdentifierActiveEnergyBurned
1	132	2025-10-26	139.842962237093	HKQuantityTypeIdentifierActiveEnergyBurned
1	133	2025-10-27	277.102963193116	HKQuantityTypeIdentifierActiveEnergyBurned
1	134	2025-10-28	250.784056405353	HKQuantityTypeIdentifierActiveEnergyBurned
1	135	2025-10-29	266.555025812619	HKQuantityTypeIdentifierActiveEnergyBurned
1	136	2025-10-30	256.290961759082	HKQuantityTypeIdentifierActiveEnergyBurned
1	137	2025-10-31	395.062937380497	HKQuantityTypeIdentifierActiveEnergyBurned
1	138	2025-11-01	19.0450052581261	HKQuantityTypeIdentifierActiveEnergyBurned
1	139	2025-11-02	145.163994741873	HKQuantityTypeIdentifierActiveEnergyBurned
1	140	2025-11-03	204.676012906309	HKQuantityTypeIdentifierActiveEnergyBurned
1	141	2025-11-04	41.9069655831739	HKQuantityTypeIdentifierActiveEnergyBurned
1	142	2025-11-05	254.24093212237	HKQuantityTypeIdentifierActiveEnergyBurned
1	143	2025-11-06	241.066017686424	HKQuantityTypeIdentifierActiveEnergyBurned
1	144	2025-11-07	283.796955066921	HKQuantityTypeIdentifierActiveEnergyBurned
1	145	2025-11-08	23.2380133843212	HKQuantityTypeIdentifierActiveEnergyBurned
1	146	2025-11-09	311.999029158699	HKQuantityTypeIdentifierActiveEnergyBurned
1	147	2025-11-10	185.65602294455	HKQuantityTypeIdentifierActiveEnergyBurned
1	148	2025-11-11	210.144975143403	HKQuantityTypeIdentifierActiveEnergyBurned
1	149	2025-11-12	184.909985181644	HKQuantityTypeIdentifierActiveEnergyBurned
1	150	2025-11-13	158.061053537284	HKQuantityTypeIdentifierActiveEnergyBurned
1	151	2025-11-14	291.09692208413	HKQuantityTypeIdentifierActiveEnergyBurned
1	152	2025-11-15	159.283005736137	HKQuantityTypeIdentifierActiveEnergyBurned
1	153	2025-11-16	177.656014818355	HKQuantityTypeIdentifierActiveEnergyBurned
1	154	2025-11-17	183.998024378585	HKQuantityTypeIdentifierActiveEnergyBurned
1	155	2025-11-18	231.069979445506	HKQuantityTypeIdentifierActiveEnergyBurned
1	156	2025-11-19	249.36599043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	157	2025-11-21	173.093004302103	HKQuantityTypeIdentifierActiveEnergyBurned
1	158	2025-11-22	208.660987571701	HKQuantityTypeIdentifierActiveEnergyBurned
1	159	2025-11-23	286.608049235181	HKQuantityTypeIdentifierActiveEnergyBurned
1	160	2025-11-24	186.844973709369	HKQuantityTypeIdentifierActiveEnergyBurned
1	161	2025-11-25	201.672024378585	HKQuantityTypeIdentifierActiveEnergyBurned
1	162	2025-11-26	217.192917304015	HKQuantityTypeIdentifierActiveEnergyBurned
1	163	2025-11-27	257.306988049713	HKQuantityTypeIdentifierActiveEnergyBurned
1	164	2025-11-28	322.485012428298	HKQuantityTypeIdentifierActiveEnergyBurned
1	165	2025-11-29	210.873060707456	HKQuantityTypeIdentifierActiveEnergyBurned
1	166	2025-11-30	318.957998087954	HKQuantityTypeIdentifierActiveEnergyBurned
1	167	2025-12-01	370.588024856596	HKQuantityTypeIdentifierActiveEnergyBurned
1	168	2025-12-02	252.251936424474	HKQuantityTypeIdentifierActiveEnergyBurned
1	169	2025-12-03	199.80396128107	HKQuantityTypeIdentifierActiveEnergyBurned
1	170	2025-12-04	638.751000478011	HKQuantityTypeIdentifierActiveEnergyBurned
1	171	2025-12-05	138.490044455066	HKQuantityTypeIdentifierActiveEnergyBurned
1	172	2025-12-06	92.2470047801147	HKQuantityTypeIdentifierActiveEnergyBurned
1	173	2025-12-07	125.033965583174	HKQuantityTypeIdentifierActiveEnergyBurned
1	174	2025-12-08	488.136085564053	HKQuantityTypeIdentifierActiveEnergyBurned
1	175	2025-12-09	238.064950286806	HKQuantityTypeIdentifierActiveEnergyBurned
1	176	2025-12-10	437.761988527724	HKQuantityTypeIdentifierActiveEnergyBurned
1	177	2025-12-11	166.26899043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	178	2025-12-12	300.041887189292	HKQuantityTypeIdentifierActiveEnergyBurned
1	179	2025-12-14	142.596953632887	HKQuantityTypeIdentifierActiveEnergyBurned
1	180	2025-12-15	254.373058795411	HKQuantityTypeIdentifierActiveEnergyBurned
1	181	2025-12-16	177.553005258126	HKQuantityTypeIdentifierActiveEnergyBurned
1	182	2025-12-17	204.082966539196	HKQuantityTypeIdentifierActiveEnergyBurned
1	183	2025-12-18	118.212053059273	HKQuantityTypeIdentifierActiveEnergyBurned
1	184	2025-12-19	227.249060229445	HKQuantityTypeIdentifierActiveEnergyBurned
1	185	2025-12-20	237.782002390057	HKQuantityTypeIdentifierActiveEnergyBurned
1	186	2025-12-21	180.53096128107	HKQuantityTypeIdentifierActiveEnergyBurned
1	187	2025-12-22	188.457965105162	HKQuantityTypeIdentifierActiveEnergyBurned
1	188	2025-12-23	144.030972753346	HKQuantityTypeIdentifierActiveEnergyBurned
1	189	2025-12-25	241.34597753346	HKQuantityTypeIdentifierActiveEnergyBurned
1	190	2025-12-26	97.1749980879541	HKQuantityTypeIdentifierActiveEnergyBurned
1	191	2025-12-27	132.955983269598	HKQuantityTypeIdentifierActiveEnergyBurned
1	192	2025-12-28	173.879040152963	HKQuantityTypeIdentifierActiveEnergyBurned
1	193	2025-12-29	212.945039674952	HKQuantityTypeIdentifierActiveEnergyBurned
1	194	2025-12-30	271.759018642447	HKQuantityTypeIdentifierActiveEnergyBurned
1	195	2025-12-31	416.216900573613	HKQuantityTypeIdentifierActiveEnergyBurned
1	196	2026-01-01	593.216066443594	HKQuantityTypeIdentifierActiveEnergyBurned
1	197	2026-01-02	12.7469980879541	HKQuantityTypeIdentifierActiveEnergyBurned
1	198	2026-01-05	69.869990917782	HKQuantityTypeIdentifierActiveEnergyBurned
1	199	2026-01-06	24.8140019120458	HKQuantityTypeIdentifierActiveEnergyBurned
1	200	2026-01-07	320.682000956022	HKQuantityTypeIdentifierActiveEnergyBurned
1	201	2026-01-09	64.8689804015296	HKQuantityTypeIdentifierActiveEnergyBurned
1	202	2026-01-11	45.8239956978967	HKQuantityTypeIdentifierActiveEnergyBurned
1	203	2026-01-12	349.179037762906	HKQuantityTypeIdentifierActiveEnergyBurned
1	204	2026-01-13	354.462017686424	HKQuantityTypeIdentifierActiveEnergyBurned
1	205	2026-01-14	407.236036328871	HKQuantityTypeIdentifierActiveEnergyBurned
1	206	2026-01-15	419.490997609942	HKQuantityTypeIdentifierActiveEnergyBurned
1	207	2026-01-16	614.268028680688	HKQuantityTypeIdentifierActiveEnergyBurned
1	208	2026-01-17	51.0879861376673	HKQuantityTypeIdentifierActiveEnergyBurned
1	209	2026-01-18	93.5600463671128	HKQuantityTypeIdentifierActiveEnergyBurned
1	210	2026-01-19	259.93196128107	HKQuantityTypeIdentifierActiveEnergyBurned
1	211	2026-01-20	354.918017686424	HKQuantityTypeIdentifierActiveEnergyBurned
1	212	2026-01-21	0.096	HKQuantityTypeIdentifierActiveEnergyBurned
1	213	2026-01-22	210.871971797323	HKQuantityTypeIdentifierActiveEnergyBurned
1	214	2026-01-23	328.569973231357	HKQuantityTypeIdentifierActiveEnergyBurned
1	215	2026-01-24	184.977999521988	HKQuantityTypeIdentifierActiveEnergyBurned
1	216	2026-01-25	13.4969995219885	HKQuantityTypeIdentifierActiveEnergyBurned
1	217	2026-01-26	1.98200047801147	HKQuantityTypeIdentifierActiveEnergyBurned
1	218	2026-01-27	170.804991395793	HKQuantityTypeIdentifierActiveEnergyBurned
1	219	2026-01-28	244.259953154875	HKQuantityTypeIdentifierActiveEnergyBurned
1	220	2026-01-30	384.083951242829	HKQuantityTypeIdentifierActiveEnergyBurned
1	221	2026-01-31	211.325980401529	HKQuantityTypeIdentifierActiveEnergyBurned
1	222	2026-02-02	199.965972753346	HKQuantityTypeIdentifierActiveEnergyBurned
1	223	2026-02-03	215.600878585086	HKQuantityTypeIdentifierActiveEnergyBurned
1	224	2026-02-04	212.541006214149	HKQuantityTypeIdentifierActiveEnergyBurned
1	225	2026-02-05	198.723948852772	HKQuantityTypeIdentifierActiveEnergyBurned
1	226	2026-02-06	278.256992829827	HKQuantityTypeIdentifierActiveEnergyBurned
1	227	2026-02-07	22.6219832695984	HKQuantityTypeIdentifierActiveEnergyBurned
1	228	2026-02-09	804.073066443594	HKQuantityTypeIdentifierActiveEnergyBurned
1	229	2026-02-10	866.250981835564	HKQuantityTypeIdentifierActiveEnergyBurned
1	230	2026-02-11	773.393739005736	HKQuantityTypeIdentifierActiveEnergyBurned
1	231	2026-02-12	219.309952676864	HKQuantityTypeIdentifierActiveEnergyBurned
1	232	2026-02-13	254.692999043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	233	2026-02-14	246.479975143403	HKQuantityTypeIdentifierActiveEnergyBurned
1	234	2026-02-15	320.237038718929	HKQuantityTypeIdentifierActiveEnergyBurned
1	235	2026-02-16	216.268975143403	HKQuantityTypeIdentifierActiveEnergyBurned
1	236	2026-02-17	189.922951242829	HKQuantityTypeIdentifierActiveEnergyBurned
1	237	2026-02-18	216.447976099426	HKQuantityTypeIdentifierActiveEnergyBurned
1	238	2026-02-19	193.029988527724	HKQuantityTypeIdentifierActiveEnergyBurned
1	239	2026-02-20	260.935066443594	HKQuantityTypeIdentifierActiveEnergyBurned
1	240	2026-02-21	191.851991873804	HKQuantityTypeIdentifierActiveEnergyBurned
1	241	2026-02-23	145.266059751434	HKQuantityTypeIdentifierActiveEnergyBurned
1	242	2026-02-24	176.420013384321	HKQuantityTypeIdentifierActiveEnergyBurned
1	243	2026-02-25	165.366978489483	HKQuantityTypeIdentifierActiveEnergyBurned
1	244	2026-02-26	197.270980401529	HKQuantityTypeIdentifierActiveEnergyBurned
1	245	2026-02-27	221.932011950286	HKQuantityTypeIdentifierActiveEnergyBurned
1	246	2026-02-28	21.0520004780114	HKQuantityTypeIdentifierActiveEnergyBurned
1	247	2026-03-01	0.076	HKQuantityTypeIdentifierActiveEnergyBurned
1	248	2026-03-02	287.956019120458	HKQuantityTypeIdentifierActiveEnergyBurned
1	249	2026-03-03	131.795981357552	HKQuantityTypeIdentifierActiveEnergyBurned
1	250	2026-03-04	410.692017208413	HKQuantityTypeIdentifierActiveEnergyBurned
1	251	2026-03-05	219.339967495219	HKQuantityTypeIdentifierActiveEnergyBurned
1	252	2026-03-06	150.015006214149	HKQuantityTypeIdentifierActiveEnergyBurned
1	253	2026-03-10	130.394990917782	HKQuantityTypeIdentifierActiveEnergyBurned
1	254	2026-03-11	79.1039651051625	HKQuantityTypeIdentifierActiveEnergyBurned
1	255	2026-03-12	219.420975143403	HKQuantityTypeIdentifierActiveEnergyBurned
1	256	2026-03-13	209.635999043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	257	2026-03-16	395.807004302103	HKQuantityTypeIdentifierActiveEnergyBurned
1	258	2026-03-17	136.733971797323	HKQuantityTypeIdentifierActiveEnergyBurned
1	259	2026-03-18	283.805009560229	HKQuantityTypeIdentifierActiveEnergyBurned
1	260	2026-03-19	201.32599043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	261	2026-03-20	217.474028202676	HKQuantityTypeIdentifierActiveEnergyBurned
1	262	2026-03-22	41.317025334608	HKQuantityTypeIdentifierActiveEnergyBurned
1	263	2026-03-23	190.565060229445	HKQuantityTypeIdentifierActiveEnergyBurned
1	264	2026-03-24	209.460045411089	HKQuantityTypeIdentifierActiveEnergyBurned
1	265	2026-03-25	244.917040152963	HKQuantityTypeIdentifierActiveEnergyBurned
1	266	2026-03-26	200.564934512428	HKQuantityTypeIdentifierActiveEnergyBurned
1	267	2026-03-27	204.819956022944	HKQuantityTypeIdentifierActiveEnergyBurned
1	268	2026-03-30	392.06291586998	HKQuantityTypeIdentifierActiveEnergyBurned
1	269	2026-03-31	174.939001434034	HKQuantityTypeIdentifierActiveEnergyBurned
1	270	2026-04-01	236.656081739961	HKQuantityTypeIdentifierActiveEnergyBurned
1	271	2026-04-02	231.462986137667	HKQuantityTypeIdentifierActiveEnergyBurned
1	272	2026-04-03	116.100982791587	HKQuantityTypeIdentifierActiveEnergyBurned
1	273	2026-04-04	110.124029636711	HKQuantityTypeIdentifierActiveEnergyBurned
1	274	2026-04-05	222.706017208413	HKQuantityTypeIdentifierActiveEnergyBurned
1	275	2026-04-06	74.7160119502868	HKQuantityTypeIdentifierActiveEnergyBurned
1	276	2026-04-10	222.581963193116	HKQuantityTypeIdentifierActiveEnergyBurned
1	277	2026-04-11	93.4230062141491	HKQuantityTypeIdentifierActiveEnergyBurned
1	278	2026-04-12	63.0080133843212	HKQuantityTypeIdentifierActiveEnergyBurned
1	279	2026-04-13	404.354166826003	HKQuantityTypeIdentifierActiveEnergyBurned
1	280	2026-04-15	132.507005736137	HKQuantityTypeIdentifierActiveEnergyBurned
1	281	2026-04-16	226.321943594646	HKQuantityTypeIdentifierActiveEnergyBurned
1	282	2026-04-17	223.69395793499	HKQuantityTypeIdentifierActiveEnergyBurned
1	283	2026-04-18	170.159027246653	HKQuantityTypeIdentifierActiveEnergyBurned
1	284	2026-04-19	122.334986615678	HKQuantityTypeIdentifierActiveEnergyBurned
1	285	2026-04-20	205.425014818355	HKQuantityTypeIdentifierActiveEnergyBurned
1	286	2026-04-21	60.5680114722753	HKQuantityTypeIdentifierActiveEnergyBurned
1	287	2026-04-22	60.311050669216	HKQuantityTypeIdentifierActiveEnergyBurned
1	288	2026-04-23	223.683973231357	HKQuantityTypeIdentifierActiveEnergyBurned
1	289	2026-04-24	480.612041108986	HKQuantityTypeIdentifierActiveEnergyBurned
1	290	2026-04-25	182.203999043977	HKQuantityTypeIdentifierActiveEnergyBurned
1	291	2026-04-26	154.149011472275	HKQuantityTypeIdentifierActiveEnergyBurned
1	292	2026-04-27	60.3070038240917	HKQuantityTypeIdentifierActiveEnergyBurned
1	293	2026-04-28	220.48300669216	HKQuantityTypeIdentifierActiveEnergyBurned
1	294	2025-06-01	4	HKQuantityTypeIdentifierAppleExerciseTime
1	295	2025-06-02	25	HKQuantityTypeIdentifierAppleExerciseTime
1	296	2025-06-03	35	HKQuantityTypeIdentifierAppleExerciseTime
1	297	2025-06-04	28	HKQuantityTypeIdentifierAppleExerciseTime
1	298	2025-06-06	23	HKQuantityTypeIdentifierAppleExerciseTime
1	299	2025-06-07	4	HKQuantityTypeIdentifierAppleExerciseTime
1	300	2025-06-08	7	HKQuantityTypeIdentifierAppleExerciseTime
1	301	2025-06-10	21	HKQuantityTypeIdentifierAppleExerciseTime
1	302	2025-06-11	38	HKQuantityTypeIdentifierAppleExerciseTime
1	303	2025-06-13	19	HKQuantityTypeIdentifierAppleExerciseTime
1	304	2025-06-14	7	HKQuantityTypeIdentifierAppleExerciseTime
1	305	2025-06-15	29	HKQuantityTypeIdentifierAppleExerciseTime
1	306	2025-06-16	42	HKQuantityTypeIdentifierAppleExerciseTime
1	307	2025-06-17	30	HKQuantityTypeIdentifierAppleExerciseTime
1	308	2025-06-18	19	HKQuantityTypeIdentifierAppleExerciseTime
1	309	2025-06-19	3	HKQuantityTypeIdentifierAppleExerciseTime
1	310	2025-06-20	16	HKQuantityTypeIdentifierAppleExerciseTime
1	311	2025-06-21	26	HKQuantityTypeIdentifierAppleExerciseTime
1	312	2025-06-22	16	HKQuantityTypeIdentifierAppleExerciseTime
1	313	2025-06-23	18	HKQuantityTypeIdentifierAppleExerciseTime
1	314	2025-06-24	3	HKQuantityTypeIdentifierAppleExerciseTime
1	315	2025-06-26	18	HKQuantityTypeIdentifierAppleExerciseTime
1	316	2025-06-27	1	HKQuantityTypeIdentifierAppleExerciseTime
1	317	2025-06-28	14	HKQuantityTypeIdentifierAppleExerciseTime
1	318	2025-06-29	10	HKQuantityTypeIdentifierAppleExerciseTime
1	319	2025-06-30	7	HKQuantityTypeIdentifierAppleExerciseTime
1	320	2025-07-04	6	HKQuantityTypeIdentifierAppleExerciseTime
1	321	2025-07-05	3	HKQuantityTypeIdentifierAppleExerciseTime
1	322	2025-07-06	8	HKQuantityTypeIdentifierAppleExerciseTime
1	323	2025-07-07	5	HKQuantityTypeIdentifierAppleExerciseTime
1	324	2025-07-08	6	HKQuantityTypeIdentifierAppleExerciseTime
1	325	2025-07-11	7	HKQuantityTypeIdentifierAppleExerciseTime
1	326	2025-07-12	15	HKQuantityTypeIdentifierAppleExerciseTime
1	327	2025-07-13	9	HKQuantityTypeIdentifierAppleExerciseTime
1	328	2025-07-14	13	HKQuantityTypeIdentifierAppleExerciseTime
1	329	2025-07-15	7	HKQuantityTypeIdentifierAppleExerciseTime
1	330	2025-07-16	2	HKQuantityTypeIdentifierAppleExerciseTime
1	331	2025-07-18	23	HKQuantityTypeIdentifierAppleExerciseTime
1	332	2025-07-20	6	HKQuantityTypeIdentifierAppleExerciseTime
1	333	2025-07-21	15	HKQuantityTypeIdentifierAppleExerciseTime
1	334	2025-07-24	11	HKQuantityTypeIdentifierAppleExerciseTime
1	335	2025-07-25	35	HKQuantityTypeIdentifierAppleExerciseTime
1	336	2025-07-26	66	HKQuantityTypeIdentifierAppleExerciseTime
1	337	2025-07-27	8	HKQuantityTypeIdentifierAppleExerciseTime
1	338	2025-07-28	29	HKQuantityTypeIdentifierAppleExerciseTime
1	339	2025-07-29	30	HKQuantityTypeIdentifierAppleExerciseTime
1	340	2025-07-30	38	HKQuantityTypeIdentifierAppleExerciseTime
1	341	2025-07-31	7	HKQuantityTypeIdentifierAppleExerciseTime
1	342	2025-08-01	9	HKQuantityTypeIdentifierAppleExerciseTime
1	343	2025-08-02	8	HKQuantityTypeIdentifierAppleExerciseTime
1	344	2025-08-03	3	HKQuantityTypeIdentifierAppleExerciseTime
1	345	2025-08-04	32	HKQuantityTypeIdentifierAppleExerciseTime
1	346	2025-08-05	49	HKQuantityTypeIdentifierAppleExerciseTime
1	347	2025-08-07	4	HKQuantityTypeIdentifierAppleExerciseTime
1	348	2025-08-08	20	HKQuantityTypeIdentifierAppleExerciseTime
1	349	2025-08-09	6	HKQuantityTypeIdentifierAppleExerciseTime
1	350	2025-08-10	7	HKQuantityTypeIdentifierAppleExerciseTime
1	351	2025-08-11	17	HKQuantityTypeIdentifierAppleExerciseTime
1	352	2025-08-12	49	HKQuantityTypeIdentifierAppleExerciseTime
1	353	2025-08-13	38	HKQuantityTypeIdentifierAppleExerciseTime
1	354	2025-08-14	6	HKQuantityTypeIdentifierAppleExerciseTime
1	355	2025-08-15	30	HKQuantityTypeIdentifierAppleExerciseTime
1	356	2025-08-16	20	HKQuantityTypeIdentifierAppleExerciseTime
1	357	2025-08-18	36	HKQuantityTypeIdentifierAppleExerciseTime
1	358	2025-08-19	40	HKQuantityTypeIdentifierAppleExerciseTime
1	359	2025-08-20	42	HKQuantityTypeIdentifierAppleExerciseTime
1	360	2025-08-21	32	HKQuantityTypeIdentifierAppleExerciseTime
1	361	2025-08-22	24	HKQuantityTypeIdentifierAppleExerciseTime
1	362	2025-08-23	55	HKQuantityTypeIdentifierAppleExerciseTime
1	363	2025-08-24	10	HKQuantityTypeIdentifierAppleExerciseTime
1	364	2025-08-25	25	HKQuantityTypeIdentifierAppleExerciseTime
1	365	2025-08-26	44	HKQuantityTypeIdentifierAppleExerciseTime
1	366	2025-08-27	42	HKQuantityTypeIdentifierAppleExerciseTime
1	367	2025-08-28	20	HKQuantityTypeIdentifierAppleExerciseTime
1	368	2025-08-29	25	HKQuantityTypeIdentifierAppleExerciseTime
1	369	2025-08-30	64	HKQuantityTypeIdentifierAppleExerciseTime
1	370	2025-08-31	3	HKQuantityTypeIdentifierAppleExerciseTime
1	371	2025-09-01	31	HKQuantityTypeIdentifierAppleExerciseTime
1	372	2025-09-02	1	HKQuantityTypeIdentifierAppleExerciseTime
1	373	2025-09-03	42	HKQuantityTypeIdentifierAppleExerciseTime
1	374	2025-09-05	43	HKQuantityTypeIdentifierAppleExerciseTime
1	375	2025-09-06	59	HKQuantityTypeIdentifierAppleExerciseTime
1	376	2025-09-07	19	HKQuantityTypeIdentifierAppleExerciseTime
1	377	2025-09-08	39	HKQuantityTypeIdentifierAppleExerciseTime
1	378	2025-09-09	29	HKQuantityTypeIdentifierAppleExerciseTime
1	379	2025-09-10	55	HKQuantityTypeIdentifierAppleExerciseTime
1	380	2025-09-11	4	HKQuantityTypeIdentifierAppleExerciseTime
1	381	2025-09-12	52	HKQuantityTypeIdentifierAppleExerciseTime
1	382	2025-09-14	21	HKQuantityTypeIdentifierAppleExerciseTime
1	383	2025-09-15	8	HKQuantityTypeIdentifierAppleExerciseTime
1	384	2025-09-16	35	HKQuantityTypeIdentifierAppleExerciseTime
1	385	2025-09-17	29	HKQuantityTypeIdentifierAppleExerciseTime
1	386	2025-09-19	28	HKQuantityTypeIdentifierAppleExerciseTime
1	387	2025-09-20	19	HKQuantityTypeIdentifierAppleExerciseTime
1	388	2025-09-21	4	HKQuantityTypeIdentifierAppleExerciseTime
1	389	2025-09-22	18	HKQuantityTypeIdentifierAppleExerciseTime
1	390	2025-09-23	49	HKQuantityTypeIdentifierAppleExerciseTime
1	391	2025-09-24	6	HKQuantityTypeIdentifierAppleExerciseTime
1	392	2025-09-25	20	HKQuantityTypeIdentifierAppleExerciseTime
1	393	2025-09-26	34	HKQuantityTypeIdentifierAppleExerciseTime
1	394	2025-09-27	12	HKQuantityTypeIdentifierAppleExerciseTime
1	395	2025-09-28	55	HKQuantityTypeIdentifierAppleExerciseTime
1	396	2025-09-29	38	HKQuantityTypeIdentifierAppleExerciseTime
1	397	2025-09-30	11	HKQuantityTypeIdentifierAppleExerciseTime
1	398	2025-10-01	38	HKQuantityTypeIdentifierAppleExerciseTime
1	399	2025-10-03	14	HKQuantityTypeIdentifierAppleExerciseTime
1	400	2025-10-04	24	HKQuantityTypeIdentifierAppleExerciseTime
1	401	2025-10-05	11	HKQuantityTypeIdentifierAppleExerciseTime
1	402	2025-10-06	24	HKQuantityTypeIdentifierAppleExerciseTime
1	403	2025-10-07	32	HKQuantityTypeIdentifierAppleExerciseTime
1	404	2025-10-08	24	HKQuantityTypeIdentifierAppleExerciseTime
1	405	2025-10-09	41	HKQuantityTypeIdentifierAppleExerciseTime
1	406	2025-10-10	17	HKQuantityTypeIdentifierAppleExerciseTime
1	407	2025-10-11	1	HKQuantityTypeIdentifierAppleExerciseTime
1	408	2025-10-12	21	HKQuantityTypeIdentifierAppleExerciseTime
1	409	2025-10-13	21	HKQuantityTypeIdentifierAppleExerciseTime
1	410	2025-10-15	17	HKQuantityTypeIdentifierAppleExerciseTime
1	411	2025-10-16	11	HKQuantityTypeIdentifierAppleExerciseTime
1	412	2025-10-17	1	HKQuantityTypeIdentifierAppleExerciseTime
1	413	2025-10-18	10	HKQuantityTypeIdentifierAppleExerciseTime
1	414	2025-10-19	19	HKQuantityTypeIdentifierAppleExerciseTime
1	415	2025-10-20	24	HKQuantityTypeIdentifierAppleExerciseTime
1	416	2025-10-21	16	HKQuantityTypeIdentifierAppleExerciseTime
1	417	2025-10-22	25	HKQuantityTypeIdentifierAppleExerciseTime
1	418	2025-10-23	16	HKQuantityTypeIdentifierAppleExerciseTime
1	419	2025-10-24	32	HKQuantityTypeIdentifierAppleExerciseTime
1	420	2025-10-25	52	HKQuantityTypeIdentifierAppleExerciseTime
1	421	2025-10-26	6	HKQuantityTypeIdentifierAppleExerciseTime
1	422	2025-10-27	26	HKQuantityTypeIdentifierAppleExerciseTime
1	423	2025-10-28	27	HKQuantityTypeIdentifierAppleExerciseTime
1	424	2025-10-29	18	HKQuantityTypeIdentifierAppleExerciseTime
1	425	2025-10-30	15	HKQuantityTypeIdentifierAppleExerciseTime
1	426	2025-10-31	15	HKQuantityTypeIdentifierAppleExerciseTime
1	427	2025-11-02	3	HKQuantityTypeIdentifierAppleExerciseTime
1	428	2025-11-03	9	HKQuantityTypeIdentifierAppleExerciseTime
1	429	2025-11-04	3	HKQuantityTypeIdentifierAppleExerciseTime
1	430	2025-11-05	17	HKQuantityTypeIdentifierAppleExerciseTime
1	431	2025-11-06	7	HKQuantityTypeIdentifierAppleExerciseTime
1	432	2025-11-07	10	HKQuantityTypeIdentifierAppleExerciseTime
1	433	2025-11-08	3	HKQuantityTypeIdentifierAppleExerciseTime
1	434	2025-11-09	27	HKQuantityTypeIdentifierAppleExerciseTime
1	435	2025-11-10	6	HKQuantityTypeIdentifierAppleExerciseTime
1	436	2025-11-11	3	HKQuantityTypeIdentifierAppleExerciseTime
1	437	2025-11-12	3	HKQuantityTypeIdentifierAppleExerciseTime
1	438	2025-11-13	3	HKQuantityTypeIdentifierAppleExerciseTime
1	439	2025-11-14	7	HKQuantityTypeIdentifierAppleExerciseTime
1	440	2025-11-15	8	HKQuantityTypeIdentifierAppleExerciseTime
1	441	2025-11-16	10	HKQuantityTypeIdentifierAppleExerciseTime
1	442	2025-11-17	3	HKQuantityTypeIdentifierAppleExerciseTime
1	443	2025-11-18	5	HKQuantityTypeIdentifierAppleExerciseTime
1	444	2025-11-19	20	HKQuantityTypeIdentifierAppleExerciseTime
1	445	2025-11-21	4	HKQuantityTypeIdentifierAppleExerciseTime
1	446	2025-11-22	7	HKQuantityTypeIdentifierAppleExerciseTime
1	447	2025-11-23	20	HKQuantityTypeIdentifierAppleExerciseTime
1	448	2025-11-24	5	HKQuantityTypeIdentifierAppleExerciseTime
1	449	2025-11-25	7	HKQuantityTypeIdentifierAppleExerciseTime
1	450	2025-11-26	5	HKQuantityTypeIdentifierAppleExerciseTime
1	451	2025-11-27	11	HKQuantityTypeIdentifierAppleExerciseTime
1	452	2025-11-28	4	HKQuantityTypeIdentifierAppleExerciseTime
1	453	2025-11-29	9	HKQuantityTypeIdentifierAppleExerciseTime
1	454	2025-11-30	24	HKQuantityTypeIdentifierAppleExerciseTime
1	455	2025-12-01	32	HKQuantityTypeIdentifierAppleExerciseTime
1	456	2025-12-02	7	HKQuantityTypeIdentifierAppleExerciseTime
1	457	2025-12-03	7	HKQuantityTypeIdentifierAppleExerciseTime
1	458	2025-12-04	31	HKQuantityTypeIdentifierAppleExerciseTime
1	459	2025-12-05	4	HKQuantityTypeIdentifierAppleExerciseTime
1	460	2025-12-06	8	HKQuantityTypeIdentifierAppleExerciseTime
1	461	2025-12-07	12	HKQuantityTypeIdentifierAppleExerciseTime
1	462	2025-12-08	19	HKQuantityTypeIdentifierAppleExerciseTime
1	463	2025-12-09	7	HKQuantityTypeIdentifierAppleExerciseTime
1	464	2025-12-10	24	HKQuantityTypeIdentifierAppleExerciseTime
1	465	2025-12-11	13	HKQuantityTypeIdentifierAppleExerciseTime
1	466	2025-12-12	20	HKQuantityTypeIdentifierAppleExerciseTime
1	467	2025-12-14	10	HKQuantityTypeIdentifierAppleExerciseTime
1	468	2025-12-15	18	HKQuantityTypeIdentifierAppleExerciseTime
1	469	2025-12-16	5	HKQuantityTypeIdentifierAppleExerciseTime
1	470	2025-12-17	9	HKQuantityTypeIdentifierAppleExerciseTime
1	471	2025-12-18	16	HKQuantityTypeIdentifierAppleExerciseTime
1	472	2025-12-19	7	HKQuantityTypeIdentifierAppleExerciseTime
1	473	2025-12-20	21	HKQuantityTypeIdentifierAppleExerciseTime
1	474	2025-12-21	22	HKQuantityTypeIdentifierAppleExerciseTime
1	475	2025-12-22	6	HKQuantityTypeIdentifierAppleExerciseTime
1	476	2025-12-23	7	HKQuantityTypeIdentifierAppleExerciseTime
1	477	2025-12-25	11	HKQuantityTypeIdentifierAppleExerciseTime
1	478	2025-12-26	3	HKQuantityTypeIdentifierAppleExerciseTime
1	479	2025-12-27	9	HKQuantityTypeIdentifierAppleExerciseTime
1	480	2025-12-28	7	HKQuantityTypeIdentifierAppleExerciseTime
1	481	2025-12-29	7	HKQuantityTypeIdentifierAppleExerciseTime
1	482	2025-12-30	7	HKQuantityTypeIdentifierAppleExerciseTime
1	483	2025-12-31	34	HKQuantityTypeIdentifierAppleExerciseTime
1	484	2026-01-01	39	HKQuantityTypeIdentifierAppleExerciseTime
1	485	2026-01-05	3	HKQuantityTypeIdentifierAppleExerciseTime
1	486	2026-01-07	28	HKQuantityTypeIdentifierAppleExerciseTime
1	487	2026-01-09	3	HKQuantityTypeIdentifierAppleExerciseTime
1	488	2026-01-12	39	HKQuantityTypeIdentifierAppleExerciseTime
1	489	2026-01-13	46	HKQuantityTypeIdentifierAppleExerciseTime
1	490	2026-01-14	54	HKQuantityTypeIdentifierAppleExerciseTime
1	491	2026-01-15	50	HKQuantityTypeIdentifierAppleExerciseTime
1	492	2026-01-16	83	HKQuantityTypeIdentifierAppleExerciseTime
1	493	2026-01-19	16	HKQuantityTypeIdentifierAppleExerciseTime
1	494	2026-01-20	31	HKQuantityTypeIdentifierAppleExerciseTime
1	495	2026-01-22	7	HKQuantityTypeIdentifierAppleExerciseTime
1	496	2026-01-23	26	HKQuantityTypeIdentifierAppleExerciseTime
1	497	2026-01-24	1	HKQuantityTypeIdentifierAppleExerciseTime
1	498	2026-01-25	9	HKQuantityTypeIdentifierAppleExerciseTime
1	499	2026-01-26	1	HKQuantityTypeIdentifierAppleExerciseTime
1	500	2026-01-27	8	HKQuantityTypeIdentifierAppleExerciseTime
1	501	2026-01-28	10	HKQuantityTypeIdentifierAppleExerciseTime
1	502	2026-01-30	23	HKQuantityTypeIdentifierAppleExerciseTime
1	503	2026-01-31	19	HKQuantityTypeIdentifierAppleExerciseTime
1	504	2026-02-02	10	HKQuantityTypeIdentifierAppleExerciseTime
1	505	2026-02-03	12	HKQuantityTypeIdentifierAppleExerciseTime
1	506	2026-02-04	9	HKQuantityTypeIdentifierAppleExerciseTime
1	507	2026-02-05	5	HKQuantityTypeIdentifierAppleExerciseTime
1	508	2026-02-06	11	HKQuantityTypeIdentifierAppleExerciseTime
1	509	2026-02-07	1	HKQuantityTypeIdentifierAppleExerciseTime
1	510	2026-02-09	97	HKQuantityTypeIdentifierAppleExerciseTime
1	511	2026-02-10	116	HKQuantityTypeIdentifierAppleExerciseTime
1	512	2026-02-11	60	HKQuantityTypeIdentifierAppleExerciseTime
1	513	2026-02-12	11	HKQuantityTypeIdentifierAppleExerciseTime
1	514	2026-02-13	7	HKQuantityTypeIdentifierAppleExerciseTime
1	515	2026-02-14	23	HKQuantityTypeIdentifierAppleExerciseTime
1	516	2026-02-15	46	HKQuantityTypeIdentifierAppleExerciseTime
1	517	2026-02-16	8	HKQuantityTypeIdentifierAppleExerciseTime
1	518	2026-02-17	6	HKQuantityTypeIdentifierAppleExerciseTime
1	519	2026-02-18	9	HKQuantityTypeIdentifierAppleExerciseTime
1	520	2026-02-19	7	HKQuantityTypeIdentifierAppleExerciseTime
1	521	2026-02-20	9	HKQuantityTypeIdentifierAppleExerciseTime
1	522	2026-02-21	5	HKQuantityTypeIdentifierAppleExerciseTime
1	523	2026-02-23	2	HKQuantityTypeIdentifierAppleExerciseTime
1	524	2026-02-24	2	HKQuantityTypeIdentifierAppleExerciseTime
1	525	2026-02-25	3	HKQuantityTypeIdentifierAppleExerciseTime
1	526	2026-02-26	6	HKQuantityTypeIdentifierAppleExerciseTime
1	527	2026-02-27	16	HKQuantityTypeIdentifierAppleExerciseTime
1	528	2026-02-28	1	HKQuantityTypeIdentifierAppleExerciseTime
1	529	2026-03-02	27	HKQuantityTypeIdentifierAppleExerciseTime
1	530	2026-03-03	14	HKQuantityTypeIdentifierAppleExerciseTime
1	531	2026-03-04	49	HKQuantityTypeIdentifierAppleExerciseTime
1	532	2026-03-05	6	HKQuantityTypeIdentifierAppleExerciseTime
1	533	2026-03-06	6	HKQuantityTypeIdentifierAppleExerciseTime
1	534	2026-03-10	14	HKQuantityTypeIdentifierAppleExerciseTime
1	535	2026-03-11	6	HKQuantityTypeIdentifierAppleExerciseTime
1	536	2026-03-12	14	HKQuantityTypeIdentifierAppleExerciseTime
1	537	2026-03-13	6	HKQuantityTypeIdentifierAppleExerciseTime
1	538	2026-03-16	42	HKQuantityTypeIdentifierAppleExerciseTime
1	539	2026-03-17	18	HKQuantityTypeIdentifierAppleExerciseTime
1	540	2026-03-18	35	HKQuantityTypeIdentifierAppleExerciseTime
1	541	2026-03-19	12	HKQuantityTypeIdentifierAppleExerciseTime
1	542	2026-03-20	14	HKQuantityTypeIdentifierAppleExerciseTime
1	543	2026-03-22	1	HKQuantityTypeIdentifierAppleExerciseTime
1	544	2026-03-23	5	HKQuantityTypeIdentifierAppleExerciseTime
1	545	2026-03-24	20	HKQuantityTypeIdentifierAppleExerciseTime
1	546	2026-03-25	31	HKQuantityTypeIdentifierAppleExerciseTime
1	547	2026-03-26	7	HKQuantityTypeIdentifierAppleExerciseTime
1	548	2026-03-27	5	HKQuantityTypeIdentifierAppleExerciseTime
1	549	2026-03-30	44	HKQuantityTypeIdentifierAppleExerciseTime
1	550	2026-03-31	26	HKQuantityTypeIdentifierAppleExerciseTime
1	551	2026-04-01	26	HKQuantityTypeIdentifierAppleExerciseTime
1	552	2026-04-02	9	HKQuantityTypeIdentifierAppleExerciseTime
1	553	2026-04-03	14	HKQuantityTypeIdentifierAppleExerciseTime
1	554	2026-04-04	9	HKQuantityTypeIdentifierAppleExerciseTime
1	555	2026-04-05	6	HKQuantityTypeIdentifierAppleExerciseTime
1	556	2026-04-06	1	HKQuantityTypeIdentifierAppleExerciseTime
1	557	2026-04-10	11	HKQuantityTypeIdentifierAppleExerciseTime
1	558	2026-04-11	11	HKQuantityTypeIdentifierAppleExerciseTime
1	559	2026-04-12	5	HKQuantityTypeIdentifierAppleExerciseTime
1	560	2026-04-13	38	HKQuantityTypeIdentifierAppleExerciseTime
1	561	2026-04-15	14	HKQuantityTypeIdentifierAppleExerciseTime
1	562	2026-04-16	8	HKQuantityTypeIdentifierAppleExerciseTime
1	563	2026-04-17	9	HKQuantityTypeIdentifierAppleExerciseTime
1	564	2026-04-18	16	HKQuantityTypeIdentifierAppleExerciseTime
1	565	2026-04-19	4	HKQuantityTypeIdentifierAppleExerciseTime
1	566	2026-04-20	11	HKQuantityTypeIdentifierAppleExerciseTime
1	567	2026-04-21	2	HKQuantityTypeIdentifierAppleExerciseTime
1	568	2026-04-22	3	HKQuantityTypeIdentifierAppleExerciseTime
1	569	2026-04-23	6	HKQuantityTypeIdentifierAppleExerciseTime
1	570	2026-04-24	45	HKQuantityTypeIdentifierAppleExerciseTime
1	571	2026-04-25	14	HKQuantityTypeIdentifierAppleExerciseTime
1	572	2026-04-26	6	HKQuantityTypeIdentifierAppleExerciseTime
1	573	2026-04-27	9	HKQuantityTypeIdentifierAppleExerciseTime
1	574	2026-04-28	9	HKQuantityTypeIdentifierAppleExerciseTime
1	575	2025-06-01	65	HKQuantityTypeIdentifierAppleStandTime
1	576	2025-06-02	39	HKQuantityTypeIdentifierAppleStandTime
1	577	2025-06-03	88	HKQuantityTypeIdentifierAppleStandTime
1	578	2025-06-04	89	HKQuantityTypeIdentifierAppleStandTime
1	579	2025-06-05	11	HKQuantityTypeIdentifierAppleStandTime
1	580	2025-06-06	63	HKQuantityTypeIdentifierAppleStandTime
1	581	2025-06-07	56	HKQuantityTypeIdentifierAppleStandTime
1	582	2025-06-08	173	HKQuantityTypeIdentifierAppleStandTime
1	583	2025-06-10	32	HKQuantityTypeIdentifierAppleStandTime
1	584	2025-06-11	120	HKQuantityTypeIdentifierAppleStandTime
1	585	2025-06-13	85	HKQuantityTypeIdentifierAppleStandTime
1	586	2025-06-14	22	HKQuantityTypeIdentifierAppleStandTime
1	587	2025-06-15	125	HKQuantityTypeIdentifierAppleStandTime
1	588	2025-06-16	220	HKQuantityTypeIdentifierAppleStandTime
1	589	2025-06-17	110	HKQuantityTypeIdentifierAppleStandTime
1	590	2025-06-18	121	HKQuantityTypeIdentifierAppleStandTime
1	591	2025-06-19	81	HKQuantityTypeIdentifierAppleStandTime
1	592	2025-06-20	171	HKQuantityTypeIdentifierAppleStandTime
1	593	2025-06-21	235	HKQuantityTypeIdentifierAppleStandTime
1	594	2025-06-22	108	HKQuantityTypeIdentifierAppleStandTime
1	595	2025-06-23	80	HKQuantityTypeIdentifierAppleStandTime
1	596	2025-06-24	5	HKQuantityTypeIdentifierAppleStandTime
1	597	2025-06-26	47	HKQuantityTypeIdentifierAppleStandTime
1	598	2025-06-27	20	HKQuantityTypeIdentifierAppleStandTime
1	599	2025-06-28	69	HKQuantityTypeIdentifierAppleStandTime
1	600	2025-06-29	69	HKQuantityTypeIdentifierAppleStandTime
1	601	2025-06-30	54	HKQuantityTypeIdentifierAppleStandTime
1	602	2025-07-04	63	HKQuantityTypeIdentifierAppleStandTime
1	603	2025-07-05	10	HKQuantityTypeIdentifierAppleStandTime
1	604	2025-07-06	140	HKQuantityTypeIdentifierAppleStandTime
1	605	2025-07-07	63	HKQuantityTypeIdentifierAppleStandTime
1	606	2025-07-08	122	HKQuantityTypeIdentifierAppleStandTime
1	607	2025-07-11	53	HKQuantityTypeIdentifierAppleStandTime
1	608	2025-07-12	43	HKQuantityTypeIdentifierAppleStandTime
1	609	2025-07-13	40	HKQuantityTypeIdentifierAppleStandTime
1	610	2025-07-14	83	HKQuantityTypeIdentifierAppleStandTime
1	611	2025-07-15	118	HKQuantityTypeIdentifierAppleStandTime
1	612	2025-07-16	6	HKQuantityTypeIdentifierAppleStandTime
1	613	2025-07-18	58	HKQuantityTypeIdentifierAppleStandTime
1	614	2025-07-20	101	HKQuantityTypeIdentifierAppleStandTime
1	615	2025-07-21	10	HKQuantityTypeIdentifierAppleStandTime
1	616	2025-07-24	75	HKQuantityTypeIdentifierAppleStandTime
1	617	2025-07-25	185	HKQuantityTypeIdentifierAppleStandTime
1	618	2025-07-26	244	HKQuantityTypeIdentifierAppleStandTime
1	619	2025-07-27	96	HKQuantityTypeIdentifierAppleStandTime
1	620	2025-07-28	36	HKQuantityTypeIdentifierAppleStandTime
1	621	2025-07-29	63	HKQuantityTypeIdentifierAppleStandTime
1	622	2025-07-30	144	HKQuantityTypeIdentifierAppleStandTime
1	623	2025-07-31	251	HKQuantityTypeIdentifierAppleStandTime
1	624	2025-08-01	102	HKQuantityTypeIdentifierAppleStandTime
1	625	2025-08-02	82	HKQuantityTypeIdentifierAppleStandTime
1	626	2025-08-03	182	HKQuantityTypeIdentifierAppleStandTime
1	627	2025-08-04	99	HKQuantityTypeIdentifierAppleStandTime
1	628	2025-08-05	141	HKQuantityTypeIdentifierAppleStandTime
1	629	2025-08-07	45	HKQuantityTypeIdentifierAppleStandTime
1	630	2025-08-08	71	HKQuantityTypeIdentifierAppleStandTime
1	631	2025-08-09	57	HKQuantityTypeIdentifierAppleStandTime
1	632	2025-08-10	155	HKQuantityTypeIdentifierAppleStandTime
1	633	2025-08-11	69	HKQuantityTypeIdentifierAppleStandTime
1	634	2025-08-12	181	HKQuantityTypeIdentifierAppleStandTime
1	635	2025-08-13	78	HKQuantityTypeIdentifierAppleStandTime
1	636	2025-08-14	87	HKQuantityTypeIdentifierAppleStandTime
1	637	2025-08-15	131	HKQuantityTypeIdentifierAppleStandTime
1	638	2025-08-16	156	HKQuantityTypeIdentifierAppleStandTime
1	639	2025-08-18	104	HKQuantityTypeIdentifierAppleStandTime
1	640	2025-08-19	122	HKQuantityTypeIdentifierAppleStandTime
1	641	2025-08-20	87	HKQuantityTypeIdentifierAppleStandTime
1	642	2025-08-21	79	HKQuantityTypeIdentifierAppleStandTime
1	643	2025-08-22	70	HKQuantityTypeIdentifierAppleStandTime
1	644	2025-08-23	99	HKQuantityTypeIdentifierAppleStandTime
1	645	2025-08-24	149	HKQuantityTypeIdentifierAppleStandTime
1	646	2025-08-25	42	HKQuantityTypeIdentifierAppleStandTime
1	647	2025-08-26	73	HKQuantityTypeIdentifierAppleStandTime
1	648	2025-08-27	110	HKQuantityTypeIdentifierAppleStandTime
1	649	2025-08-28	49	HKQuantityTypeIdentifierAppleStandTime
1	650	2025-08-29	79	HKQuantityTypeIdentifierAppleStandTime
1	651	2025-08-30	198	HKQuantityTypeIdentifierAppleStandTime
1	652	2025-08-31	116	HKQuantityTypeIdentifierAppleStandTime
1	653	2025-09-01	97	HKQuantityTypeIdentifierAppleStandTime
1	654	2025-09-02	2	HKQuantityTypeIdentifierAppleStandTime
1	655	2025-09-03	75	HKQuantityTypeIdentifierAppleStandTime
1	656	2025-09-05	165	HKQuantityTypeIdentifierAppleStandTime
1	657	2025-09-06	203	HKQuantityTypeIdentifierAppleStandTime
1	658	2025-09-07	194	HKQuantityTypeIdentifierAppleStandTime
1	659	2025-09-08	55	HKQuantityTypeIdentifierAppleStandTime
1	660	2025-09-09	38	HKQuantityTypeIdentifierAppleStandTime
1	661	2025-09-10	147	HKQuantityTypeIdentifierAppleStandTime
1	662	2025-09-11	17	HKQuantityTypeIdentifierAppleStandTime
1	663	2025-09-12	176	HKQuantityTypeIdentifierAppleStandTime
1	664	2025-09-14	162	HKQuantityTypeIdentifierAppleStandTime
1	665	2025-09-15	23	HKQuantityTypeIdentifierAppleStandTime
1	666	2025-09-16	61	HKQuantityTypeIdentifierAppleStandTime
1	667	2025-09-17	81	HKQuantityTypeIdentifierAppleStandTime
1	668	2025-09-19	164	HKQuantityTypeIdentifierAppleStandTime
1	669	2025-09-20	175	HKQuantityTypeIdentifierAppleStandTime
1	670	2025-09-21	92	HKQuantityTypeIdentifierAppleStandTime
1	671	2025-09-22	57	HKQuantityTypeIdentifierAppleStandTime
1	672	2025-09-23	245	HKQuantityTypeIdentifierAppleStandTime
1	673	2025-09-24	41	HKQuantityTypeIdentifierAppleStandTime
1	674	2025-09-25	129	HKQuantityTypeIdentifierAppleStandTime
1	675	2025-09-26	61	HKQuantityTypeIdentifierAppleStandTime
1	676	2025-09-27	43	HKQuantityTypeIdentifierAppleStandTime
1	677	2025-09-28	185	HKQuantityTypeIdentifierAppleStandTime
1	678	2025-09-29	101	HKQuantityTypeIdentifierAppleStandTime
1	679	2025-09-30	41	HKQuantityTypeIdentifierAppleStandTime
1	680	2025-10-01	90	HKQuantityTypeIdentifierAppleStandTime
1	681	2025-10-03	56	HKQuantityTypeIdentifierAppleStandTime
1	682	2025-10-04	102	HKQuantityTypeIdentifierAppleStandTime
1	683	2025-10-05	67	HKQuantityTypeIdentifierAppleStandTime
1	684	2025-10-06	72	HKQuantityTypeIdentifierAppleStandTime
1	685	2025-10-07	65	HKQuantityTypeIdentifierAppleStandTime
1	686	2025-10-08	74	HKQuantityTypeIdentifierAppleStandTime
1	687	2025-10-09	84	HKQuantityTypeIdentifierAppleStandTime
1	688	2025-10-10	36	HKQuantityTypeIdentifierAppleStandTime
1	689	2025-10-11	2	HKQuantityTypeIdentifierAppleStandTime
1	690	2025-10-12	133	HKQuantityTypeIdentifierAppleStandTime
1	691	2025-10-13	47	HKQuantityTypeIdentifierAppleStandTime
1	692	2025-10-15	59	HKQuantityTypeIdentifierAppleStandTime
1	693	2025-10-16	61	HKQuantityTypeIdentifierAppleStandTime
1	694	2025-10-17	8	HKQuantityTypeIdentifierAppleStandTime
1	695	2025-10-18	119	HKQuantityTypeIdentifierAppleStandTime
1	696	2025-10-19	81	HKQuantityTypeIdentifierAppleStandTime
1	697	2025-10-20	62	HKQuantityTypeIdentifierAppleStandTime
1	698	2025-10-21	76	HKQuantityTypeIdentifierAppleStandTime
1	699	2025-10-22	74	HKQuantityTypeIdentifierAppleStandTime
1	700	2025-10-23	141	HKQuantityTypeIdentifierAppleStandTime
1	701	2025-10-24	201	HKQuantityTypeIdentifierAppleStandTime
1	702	2025-10-25	274	HKQuantityTypeIdentifierAppleStandTime
1	703	2025-10-26	50	HKQuantityTypeIdentifierAppleStandTime
1	704	2025-10-27	65	HKQuantityTypeIdentifierAppleStandTime
1	705	2025-10-28	75	HKQuantityTypeIdentifierAppleStandTime
1	706	2025-10-29	78	HKQuantityTypeIdentifierAppleStandTime
1	707	2025-10-30	65	HKQuantityTypeIdentifierAppleStandTime
1	708	2025-10-31	133	HKQuantityTypeIdentifierAppleStandTime
1	709	2025-11-01	2	HKQuantityTypeIdentifierAppleStandTime
1	710	2025-11-02	62	HKQuantityTypeIdentifierAppleStandTime
1	711	2025-11-03	88	HKQuantityTypeIdentifierAppleStandTime
1	712	2025-11-04	10	HKQuantityTypeIdentifierAppleStandTime
1	713	2025-11-05	70	HKQuantityTypeIdentifierAppleStandTime
1	714	2025-11-06	47	HKQuantityTypeIdentifierAppleStandTime
1	715	2025-11-07	63	HKQuantityTypeIdentifierAppleStandTime
1	716	2025-11-08	7	HKQuantityTypeIdentifierAppleStandTime
1	717	2025-11-09	103	HKQuantityTypeIdentifierAppleStandTime
1	718	2025-11-10	43	HKQuantityTypeIdentifierAppleStandTime
1	719	2025-11-11	55	HKQuantityTypeIdentifierAppleStandTime
1	720	2025-11-12	48	HKQuantityTypeIdentifierAppleStandTime
1	721	2025-11-13	34	HKQuantityTypeIdentifierAppleStandTime
1	722	2025-11-14	88	HKQuantityTypeIdentifierAppleStandTime
1	723	2025-11-15	54	HKQuantityTypeIdentifierAppleStandTime
1	724	2025-11-16	60	HKQuantityTypeIdentifierAppleStandTime
1	725	2025-11-17	43	HKQuantityTypeIdentifierAppleStandTime
1	726	2025-11-18	79	HKQuantityTypeIdentifierAppleStandTime
1	727	2025-11-19	59	HKQuantityTypeIdentifierAppleStandTime
1	728	2025-11-21	40	HKQuantityTypeIdentifierAppleStandTime
1	729	2025-11-22	113	HKQuantityTypeIdentifierAppleStandTime
1	730	2025-11-23	100	HKQuantityTypeIdentifierAppleStandTime
1	731	2025-11-24	41	HKQuantityTypeIdentifierAppleStandTime
1	732	2025-11-25	46	HKQuantityTypeIdentifierAppleStandTime
1	733	2025-11-26	61	HKQuantityTypeIdentifierAppleStandTime
1	734	2025-11-27	91	HKQuantityTypeIdentifierAppleStandTime
1	735	2025-11-28	116	HKQuantityTypeIdentifierAppleStandTime
1	736	2025-11-29	64	HKQuantityTypeIdentifierAppleStandTime
1	737	2025-11-30	123	HKQuantityTypeIdentifierAppleStandTime
1	738	2025-12-01	122	HKQuantityTypeIdentifierAppleStandTime
1	739	2025-12-02	102	HKQuantityTypeIdentifierAppleStandTime
1	740	2025-12-03	66	HKQuantityTypeIdentifierAppleStandTime
1	741	2025-12-04	256	HKQuantityTypeIdentifierAppleStandTime
1	742	2025-12-05	71	HKQuantityTypeIdentifierAppleStandTime
1	743	2025-12-06	25	HKQuantityTypeIdentifierAppleStandTime
1	744	2025-12-07	41	HKQuantityTypeIdentifierAppleStandTime
1	745	2025-12-08	260	HKQuantityTypeIdentifierAppleStandTime
1	746	2025-12-09	101	HKQuantityTypeIdentifierAppleStandTime
1	747	2025-12-10	166	HKQuantityTypeIdentifierAppleStandTime
1	748	2025-12-11	59	HKQuantityTypeIdentifierAppleStandTime
1	749	2025-12-12	114	HKQuantityTypeIdentifierAppleStandTime
1	750	2025-12-14	53	HKQuantityTypeIdentifierAppleStandTime
1	751	2025-12-15	69	HKQuantityTypeIdentifierAppleStandTime
1	752	2025-12-16	53	HKQuantityTypeIdentifierAppleStandTime
1	753	2025-12-17	61	HKQuantityTypeIdentifierAppleStandTime
1	754	2025-12-18	21	HKQuantityTypeIdentifierAppleStandTime
1	755	2025-12-19	58	HKQuantityTypeIdentifierAppleStandTime
1	756	2025-12-20	89	HKQuantityTypeIdentifierAppleStandTime
1	757	2025-12-21	58	HKQuantityTypeIdentifierAppleStandTime
1	758	2025-12-22	47	HKQuantityTypeIdentifierAppleStandTime
1	759	2025-12-23	46	HKQuantityTypeIdentifierAppleStandTime
1	760	2025-12-25	85	HKQuantityTypeIdentifierAppleStandTime
1	761	2025-12-26	35	HKQuantityTypeIdentifierAppleStandTime
1	762	2025-12-27	38	HKQuantityTypeIdentifierAppleStandTime
1	763	2025-12-28	69	HKQuantityTypeIdentifierAppleStandTime
1	764	2025-12-29	74	HKQuantityTypeIdentifierAppleStandTime
1	765	2025-12-30	119	HKQuantityTypeIdentifierAppleStandTime
1	766	2025-12-31	147	HKQuantityTypeIdentifierAppleStandTime
1	767	2026-01-01	239	HKQuantityTypeIdentifierAppleStandTime
1	768	2026-01-02	9	HKQuantityTypeIdentifierAppleStandTime
1	769	2026-01-05	25	HKQuantityTypeIdentifierAppleStandTime
1	770	2026-01-06	6	HKQuantityTypeIdentifierAppleStandTime
1	771	2026-01-07	120	HKQuantityTypeIdentifierAppleStandTime
1	772	2026-01-09	16	HKQuantityTypeIdentifierAppleStandTime
1	773	2026-01-11	16	HKQuantityTypeIdentifierAppleStandTime
1	774	2026-01-12	87	HKQuantityTypeIdentifierAppleStandTime
1	775	2026-01-13	86	HKQuantityTypeIdentifierAppleStandTime
1	776	2026-01-14	111	HKQuantityTypeIdentifierAppleStandTime
1	777	2026-01-15	125	HKQuantityTypeIdentifierAppleStandTime
1	778	2026-01-16	185	HKQuantityTypeIdentifierAppleStandTime
1	779	2026-01-17	17	HKQuantityTypeIdentifierAppleStandTime
1	780	2026-01-18	48	HKQuantityTypeIdentifierAppleStandTime
1	781	2026-01-19	75	HKQuantityTypeIdentifierAppleStandTime
1	782	2026-01-20	100	HKQuantityTypeIdentifierAppleStandTime
1	783	2026-01-22	63	HKQuantityTypeIdentifierAppleStandTime
1	784	2026-01-23	85	HKQuantityTypeIdentifierAppleStandTime
1	785	2026-01-24	87	HKQuantityTypeIdentifierAppleStandTime
1	786	2026-01-27	32	HKQuantityTypeIdentifierAppleStandTime
1	787	2026-01-28	76	HKQuantityTypeIdentifierAppleStandTime
1	788	2026-01-30	128	HKQuantityTypeIdentifierAppleStandTime
1	789	2026-01-31	82	HKQuantityTypeIdentifierAppleStandTime
1	790	2026-02-02	43	HKQuantityTypeIdentifierAppleStandTime
1	791	2026-02-03	52	HKQuantityTypeIdentifierAppleStandTime
1	792	2026-02-04	64	HKQuantityTypeIdentifierAppleStandTime
1	793	2026-02-05	53	HKQuantityTypeIdentifierAppleStandTime
1	794	2026-02-06	94	HKQuantityTypeIdentifierAppleStandTime
1	795	2026-02-07	12	HKQuantityTypeIdentifierAppleStandTime
1	796	2026-02-09	263	HKQuantityTypeIdentifierAppleStandTime
1	797	2026-02-10	280	HKQuantityTypeIdentifierAppleStandTime
1	798	2026-02-11	284	HKQuantityTypeIdentifierAppleStandTime
1	799	2026-02-12	63	HKQuantityTypeIdentifierAppleStandTime
1	800	2026-02-13	80	HKQuantityTypeIdentifierAppleStandTime
1	801	2026-02-14	86	HKQuantityTypeIdentifierAppleStandTime
1	802	2026-02-15	106	HKQuantityTypeIdentifierAppleStandTime
1	803	2026-02-16	64	HKQuantityTypeIdentifierAppleStandTime
1	804	2026-02-17	48	HKQuantityTypeIdentifierAppleStandTime
1	805	2026-02-18	72	HKQuantityTypeIdentifierAppleStandTime
1	806	2026-02-19	55	HKQuantityTypeIdentifierAppleStandTime
1	807	2026-02-20	81	HKQuantityTypeIdentifierAppleStandTime
1	808	2026-02-21	79	HKQuantityTypeIdentifierAppleStandTime
1	809	2026-02-23	27	HKQuantityTypeIdentifierAppleStandTime
1	810	2026-02-24	58	HKQuantityTypeIdentifierAppleStandTime
1	811	2026-02-25	38	HKQuantityTypeIdentifierAppleStandTime
1	812	2026-02-26	54	HKQuantityTypeIdentifierAppleStandTime
1	813	2026-02-27	63	HKQuantityTypeIdentifierAppleStandTime
1	814	2026-02-28	7	HKQuantityTypeIdentifierAppleStandTime
1	815	2026-03-02	80	HKQuantityTypeIdentifierAppleStandTime
1	816	2026-03-03	45	HKQuantityTypeIdentifierAppleStandTime
1	817	2026-03-04	157	HKQuantityTypeIdentifierAppleStandTime
1	818	2026-03-05	59	HKQuantityTypeIdentifierAppleStandTime
1	819	2026-03-06	42	HKQuantityTypeIdentifierAppleStandTime
1	820	2026-03-10	44	HKQuantityTypeIdentifierAppleStandTime
1	821	2026-03-11	34	HKQuantityTypeIdentifierAppleStandTime
1	822	2026-03-12	61	HKQuantityTypeIdentifierAppleStandTime
1	823	2026-03-13	64	HKQuantityTypeIdentifierAppleStandTime
1	824	2026-03-16	109	HKQuantityTypeIdentifierAppleStandTime
1	825	2026-03-17	46	HKQuantityTypeIdentifierAppleStandTime
1	826	2026-03-18	95	HKQuantityTypeIdentifierAppleStandTime
1	827	2026-03-19	55	HKQuantityTypeIdentifierAppleStandTime
1	828	2026-03-20	50	HKQuantityTypeIdentifierAppleStandTime
1	829	2026-03-22	12	HKQuantityTypeIdentifierAppleStandTime
1	830	2026-03-23	58	HKQuantityTypeIdentifierAppleStandTime
1	831	2026-03-24	77	HKQuantityTypeIdentifierAppleStandTime
1	832	2026-03-25	92	HKQuantityTypeIdentifierAppleStandTime
1	833	2026-03-26	57	HKQuantityTypeIdentifierAppleStandTime
1	834	2026-03-27	53	HKQuantityTypeIdentifierAppleStandTime
1	835	2026-03-30	110	HKQuantityTypeIdentifierAppleStandTime
1	836	2026-03-31	47	HKQuantityTypeIdentifierAppleStandTime
1	837	2026-04-01	74	HKQuantityTypeIdentifierAppleStandTime
1	838	2026-04-02	70	HKQuantityTypeIdentifierAppleStandTime
1	839	2026-04-03	43	HKQuantityTypeIdentifierAppleStandTime
1	840	2026-04-04	30	HKQuantityTypeIdentifierAppleStandTime
1	841	2026-04-05	109	HKQuantityTypeIdentifierAppleStandTime
1	842	2026-04-06	37	HKQuantityTypeIdentifierAppleStandTime
1	843	2026-04-10	67	HKQuantityTypeIdentifierAppleStandTime
1	844	2026-04-11	35	HKQuantityTypeIdentifierAppleStandTime
1	845	2026-04-12	28	HKQuantityTypeIdentifierAppleStandTime
1	846	2026-04-13	123	HKQuantityTypeIdentifierAppleStandTime
1	847	2026-04-15	46	HKQuantityTypeIdentifierAppleStandTime
1	848	2026-04-16	65	HKQuantityTypeIdentifierAppleStandTime
1	849	2026-04-17	63	HKQuantityTypeIdentifierAppleStandTime
1	850	2026-04-18	69	HKQuantityTypeIdentifierAppleStandTime
1	851	2026-04-19	52	HKQuantityTypeIdentifierAppleStandTime
1	852	2026-04-20	62	HKQuantityTypeIdentifierAppleStandTime
1	853	2026-04-21	24	HKQuantityTypeIdentifierAppleStandTime
1	854	2026-04-22	3	HKQuantityTypeIdentifierAppleStandTime
1	855	2026-04-23	70	HKQuantityTypeIdentifierAppleStandTime
1	856	2026-04-24	157	HKQuantityTypeIdentifierAppleStandTime
1	857	2026-04-25	76	HKQuantityTypeIdentifierAppleStandTime
1	858	2026-04-26	65	HKQuantityTypeIdentifierAppleStandTime
1	859	2026-04-27	16	HKQuantityTypeIdentifierAppleStandTime
1	860	2026-04-28	60	HKQuantityTypeIdentifierAppleStandTime
1	861	2025-06-01	4320.4873	HKQuantityTypeIdentifierDistanceWalkingRunning
1	862	2025-06-02	5160.16246	HKQuantityTypeIdentifierDistanceWalkingRunning
1	863	2025-06-03	9478.71831	HKQuantityTypeIdentifierDistanceWalkingRunning
1	864	2025-06-04	10644.145649	HKQuantityTypeIdentifierDistanceWalkingRunning
1	865	2025-06-05	2853.8633	HKQuantityTypeIdentifierDistanceWalkingRunning
1	866	2025-06-06	7151.64741	HKQuantityTypeIdentifierDistanceWalkingRunning
1	867	2025-06-07	3889.706259	HKQuantityTypeIdentifierDistanceWalkingRunning
1	868	2025-06-08	12672.44229	HKQuantityTypeIdentifierDistanceWalkingRunning
1	869	2025-06-09	432.831	HKQuantityTypeIdentifierDistanceWalkingRunning
1	870	2025-06-10	4963.438	HKQuantityTypeIdentifierDistanceWalkingRunning
1	871	2025-06-11	13347.35344	HKQuantityTypeIdentifierDistanceWalkingRunning
1	872	2025-06-12	1012.784	HKQuantityTypeIdentifierDistanceWalkingRunning
1	873	2025-06-13	8106.90305	HKQuantityTypeIdentifierDistanceWalkingRunning
1	874	2025-06-14	4339.8764	HKQuantityTypeIdentifierDistanceWalkingRunning
1	875	2025-06-15	12762.9714409	HKQuantityTypeIdentifierDistanceWalkingRunning
1	876	2025-06-16	22072.719822983	HKQuantityTypeIdentifierDistanceWalkingRunning
1	877	2025-06-17	5929.70104	HKQuantityTypeIdentifierDistanceWalkingRunning
1	878	2025-06-18	4154.903418	HKQuantityTypeIdentifierDistanceWalkingRunning
1	879	2025-06-19	4042.28328	HKQuantityTypeIdentifierDistanceWalkingRunning
1	880	2025-06-20	7400.502569	HKQuantityTypeIdentifierDistanceWalkingRunning
1	881	2025-06-21	10719.391619	HKQuantityTypeIdentifierDistanceWalkingRunning
1	882	2025-06-22	3847.602	HKQuantityTypeIdentifierDistanceWalkingRunning
1	883	2025-06-23	2965.583969	HKQuantityTypeIdentifierDistanceWalkingRunning
1	884	2025-06-24	77.9344	HKQuantityTypeIdentifierDistanceWalkingRunning
1	885	2025-06-25	1211.679	HKQuantityTypeIdentifierDistanceWalkingRunning
1	886	2025-06-26	5052.463059	HKQuantityTypeIdentifierDistanceWalkingRunning
1	887	2025-06-27	1936.56795	HKQuantityTypeIdentifierDistanceWalkingRunning
1	888	2025-06-28	5623.71037	HKQuantityTypeIdentifierDistanceWalkingRunning
1	889	2025-06-29	5842.07374	HKQuantityTypeIdentifierDistanceWalkingRunning
1	890	2025-06-30	5278.7481	HKQuantityTypeIdentifierDistanceWalkingRunning
1	891	2025-07-01	1594.8091	HKQuantityTypeIdentifierDistanceWalkingRunning
1	892	2025-07-02	608.9806	HKQuantityTypeIdentifierDistanceWalkingRunning
1	893	2025-07-03	1997.09636	HKQuantityTypeIdentifierDistanceWalkingRunning
1	894	2025-07-04	5408.9455	HKQuantityTypeIdentifierDistanceWalkingRunning
1	895	2025-07-05	3094.5311	HKQuantityTypeIdentifierDistanceWalkingRunning
1	896	2025-07-06	5228.04091	HKQuantityTypeIdentifierDistanceWalkingRunning
1	897	2025-07-07	5769.86169	HKQuantityTypeIdentifierDistanceWalkingRunning
1	898	2025-07-08	5380.48207	HKQuantityTypeIdentifierDistanceWalkingRunning
1	899	2025-07-09	1181.494	HKQuantityTypeIdentifierDistanceWalkingRunning
1	900	2025-07-10	828.657	HKQuantityTypeIdentifierDistanceWalkingRunning
1	901	2025-07-11	3515.63213	HKQuantityTypeIdentifierDistanceWalkingRunning
1	902	2025-07-12	5447.112999	HKQuantityTypeIdentifierDistanceWalkingRunning
1	903	2025-07-13	4304.33687	HKQuantityTypeIdentifierDistanceWalkingRunning
1	904	2025-07-14	5790.11153	HKQuantityTypeIdentifierDistanceWalkingRunning
1	905	2025-07-15	6211.97157	HKQuantityTypeIdentifierDistanceWalkingRunning
1	906	2025-07-16	615.2247	HKQuantityTypeIdentifierDistanceWalkingRunning
1	907	2025-07-17	1951.1366	HKQuantityTypeIdentifierDistanceWalkingRunning
1	908	2025-07-18	7286.48607	HKQuantityTypeIdentifierDistanceWalkingRunning
1	909	2025-07-19	841.5576	HKQuantityTypeIdentifierDistanceWalkingRunning
1	910	2025-07-20	6996.87002	HKQuantityTypeIdentifierDistanceWalkingRunning
1	911	2025-07-21	5263.98294	HKQuantityTypeIdentifierDistanceWalkingRunning
1	912	2025-07-22	2041.757	HKQuantityTypeIdentifierDistanceWalkingRunning
1	913	2025-07-23	2343.6155	HKQuantityTypeIdentifierDistanceWalkingRunning
1	914	2025-07-24	6051.25456	HKQuantityTypeIdentifierDistanceWalkingRunning
1	915	2025-07-25	10671.053109	HKQuantityTypeIdentifierDistanceWalkingRunning
1	916	2025-07-26	15479.06168	HKQuantityTypeIdentifierDistanceWalkingRunning
1	917	2025-07-27	7385.919149	HKQuantityTypeIdentifierDistanceWalkingRunning
1	918	2025-07-28	6617.51501	HKQuantityTypeIdentifierDistanceWalkingRunning
1	919	2025-07-29	8126.63946	HKQuantityTypeIdentifierDistanceWalkingRunning
1	920	2025-07-30	15721.04619	HKQuantityTypeIdentifierDistanceWalkingRunning
1	921	2025-07-31	20347.64866	HKQuantityTypeIdentifierDistanceWalkingRunning
1	922	2025-08-01	8179.13431	HKQuantityTypeIdentifierDistanceWalkingRunning
1	923	2025-08-02	5960.89311	HKQuantityTypeIdentifierDistanceWalkingRunning
1	924	2025-08-03	7344.570499	HKQuantityTypeIdentifierDistanceWalkingRunning
1	925	2025-08-04	10991.906219	HKQuantityTypeIdentifierDistanceWalkingRunning
1	926	2025-08-05	14606.697373	HKQuantityTypeIdentifierDistanceWalkingRunning
1	927	2025-08-06	1218.1247	HKQuantityTypeIdentifierDistanceWalkingRunning
1	928	2025-08-07	3883.463068	HKQuantityTypeIdentifierDistanceWalkingRunning
1	929	2025-08-08	9743.027569	HKQuantityTypeIdentifierDistanceWalkingRunning
1	930	2025-08-09	3347.58799	HKQuantityTypeIdentifierDistanceWalkingRunning
1	931	2025-08-10	11014.22138	HKQuantityTypeIdentifierDistanceWalkingRunning
1	932	2025-08-11	4138.61841	HKQuantityTypeIdentifierDistanceWalkingRunning
1	933	2025-08-12	13398.92237	HKQuantityTypeIdentifierDistanceWalkingRunning
1	934	2025-08-13	11332.026689	HKQuantityTypeIdentifierDistanceWalkingRunning
1	935	2025-08-14	6584.59799	HKQuantityTypeIdentifierDistanceWalkingRunning
1	936	2025-08-15	10234.722868	HKQuantityTypeIdentifierDistanceWalkingRunning
1	937	2025-08-16	10869.386828	HKQuantityTypeIdentifierDistanceWalkingRunning
1	938	2025-08-17	5028.894	HKQuantityTypeIdentifierDistanceWalkingRunning
1	939	2025-08-18	11230.261959	HKQuantityTypeIdentifierDistanceWalkingRunning
1	940	2025-08-19	11810.98709	HKQuantityTypeIdentifierDistanceWalkingRunning
1	941	2025-08-20	10567.906939	HKQuantityTypeIdentifierDistanceWalkingRunning
1	942	2025-08-21	8789.08377	HKQuantityTypeIdentifierDistanceWalkingRunning
1	943	2025-08-22	7960.157429	HKQuantityTypeIdentifierDistanceWalkingRunning
1	944	2025-08-23	11397.72287	HKQuantityTypeIdentifierDistanceWalkingRunning
1	945	2025-08-24	8121.433239	HKQuantityTypeIdentifierDistanceWalkingRunning
1	946	2025-08-25	6551.04347	HKQuantityTypeIdentifierDistanceWalkingRunning
1	947	2025-08-26	8995.51505	HKQuantityTypeIdentifierDistanceWalkingRunning
1	948	2025-08-27	12611.75191	HKQuantityTypeIdentifierDistanceWalkingRunning
1	949	2025-08-28	5644.97738	HKQuantityTypeIdentifierDistanceWalkingRunning
1	950	2025-08-29	9567.39617	HKQuantityTypeIdentifierDistanceWalkingRunning
1	951	2025-08-30	16337.90354	HKQuantityTypeIdentifierDistanceWalkingRunning
1	952	2025-08-31	5881.727689	HKQuantityTypeIdentifierDistanceWalkingRunning
1	953	2025-09-01	9358.77168	HKQuantityTypeIdentifierDistanceWalkingRunning
1	954	2025-09-02	2339.7479	HKQuantityTypeIdentifierDistanceWalkingRunning
1	955	2025-09-03	9333.955979	HKQuantityTypeIdentifierDistanceWalkingRunning
1	956	2025-09-04	2001.42	HKQuantityTypeIdentifierDistanceWalkingRunning
1	957	2025-09-05	15093.699789	HKQuantityTypeIdentifierDistanceWalkingRunning
1	958	2025-09-06	18759.312296	HKQuantityTypeIdentifierDistanceWalkingRunning
1	959	2025-09-07	11874.83445	HKQuantityTypeIdentifierDistanceWalkingRunning
1	960	2025-09-08	8434.78544	HKQuantityTypeIdentifierDistanceWalkingRunning
1	961	2025-09-09	6672.291453	HKQuantityTypeIdentifierDistanceWalkingRunning
1	962	2025-09-10	14232.8232	HKQuantityTypeIdentifierDistanceWalkingRunning
1	963	2025-09-11	3141.45955	HKQuantityTypeIdentifierDistanceWalkingRunning
1	964	2025-09-12	20452.528509	HKQuantityTypeIdentifierDistanceWalkingRunning
1	965	2025-09-13	501.21	HKQuantityTypeIdentifierDistanceWalkingRunning
1	966	2025-09-14	9293.748188	HKQuantityTypeIdentifierDistanceWalkingRunning
1	967	2025-09-15	3160.94293	HKQuantityTypeIdentifierDistanceWalkingRunning
1	968	2025-09-16	7013.106285	HKQuantityTypeIdentifierDistanceWalkingRunning
1	969	2025-09-17	8331.963858	HKQuantityTypeIdentifierDistanceWalkingRunning
1	970	2025-09-18	1051.107238	HKQuantityTypeIdentifierDistanceWalkingRunning
1	971	2025-09-19	11013.10702	HKQuantityTypeIdentifierDistanceWalkingRunning
1	972	2025-09-20	12260.963109	HKQuantityTypeIdentifierDistanceWalkingRunning
1	973	2025-09-21	6949.39672	HKQuantityTypeIdentifierDistanceWalkingRunning
1	974	2025-09-22	5949.40288	HKQuantityTypeIdentifierDistanceWalkingRunning
1	975	2025-09-23	20132.382828	HKQuantityTypeIdentifierDistanceWalkingRunning
1	976	2025-09-24	3926.40838	HKQuantityTypeIdentifierDistanceWalkingRunning
1	977	2025-09-25	13082.37216	HKQuantityTypeIdentifierDistanceWalkingRunning
1	978	2025-09-26	7061.579238	HKQuantityTypeIdentifierDistanceWalkingRunning
1	979	2025-09-27	4094.26435	HKQuantityTypeIdentifierDistanceWalkingRunning
1	980	2025-09-28	19444.470726	HKQuantityTypeIdentifierDistanceWalkingRunning
1	981	2025-09-29	10157.317946	HKQuantityTypeIdentifierDistanceWalkingRunning
1	982	2025-09-30	4557.63251	HKQuantityTypeIdentifierDistanceWalkingRunning
1	983	2025-10-01	9871.08353	HKQuantityTypeIdentifierDistanceWalkingRunning
1	984	2025-10-02	1414.759	HKQuantityTypeIdentifierDistanceWalkingRunning
1	985	2025-10-03	6662.115176	HKQuantityTypeIdentifierDistanceWalkingRunning
1	986	2025-10-04	9820.3761	HKQuantityTypeIdentifierDistanceWalkingRunning
1	987	2025-10-05	4341.376759	HKQuantityTypeIdentifierDistanceWalkingRunning
1	988	2025-10-06	6886.379988	HKQuantityTypeIdentifierDistanceWalkingRunning
1	989	2025-10-07	8627.41895999999	HKQuantityTypeIdentifierDistanceWalkingRunning
1	990	2025-10-08	8540.51414	HKQuantityTypeIdentifierDistanceWalkingRunning
1	991	2025-10-09	10110.524019	HKQuantityTypeIdentifierDistanceWalkingRunning
1	992	2025-10-10	4227.842009	HKQuantityTypeIdentifierDistanceWalkingRunning
1	993	2025-10-11	2413.76447	HKQuantityTypeIdentifierDistanceWalkingRunning
1	994	2025-10-12	9072.829859	HKQuantityTypeIdentifierDistanceWalkingRunning
1	995	2025-10-13	5740.119259	HKQuantityTypeIdentifierDistanceWalkingRunning
1	996	2025-10-14	231.628872	HKQuantityTypeIdentifierDistanceWalkingRunning
1	997	2025-10-15	5768.183695	HKQuantityTypeIdentifierDistanceWalkingRunning
1	998	2025-10-16	6800.338689	HKQuantityTypeIdentifierDistanceWalkingRunning
1	999	2025-10-17	1968.08254	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1000	2025-10-18	12769.837315	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1001	2025-10-19	8973.10294	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1002	2025-10-20	6613.1001	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1003	2025-10-21	7101.28396	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1004	2025-10-22	7601.85518	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1005	2025-10-23	14871.024849	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1006	2025-10-24	17758.682404	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1007	2025-10-25	30719.01736	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1008	2025-10-26	4478.50415	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1009	2025-10-27	7395.81864	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1010	2025-10-28	6956.393801	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1011	2025-10-29	7895.941874	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1012	2025-10-30	7475.27772	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1013	2025-10-31	9381.561819	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1014	2025-11-01	743.08616	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1015	2025-11-02	6493.23364	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1016	2025-11-03	9164.567871	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1017	2025-11-04	1009.76434	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1018	2025-11-05	8044.58194	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1019	2025-11-06	4547.63314	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1020	2025-11-07	5867.7565	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1021	2025-11-08	4587.86558	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1022	2025-11-09	10115.66022	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1023	2025-11-10	4424.63776	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1024	2025-11-11	5787.36786	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1025	2025-11-12	3968.4291	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1026	2025-11-13	3236.37941	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1027	2025-11-14	6137.761519	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1028	2025-11-15	5325.442647	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1029	2025-11-16	8002.41447	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1030	2025-11-17	7134.28102	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1031	2025-11-18	6166.07226	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1032	2025-11-19	8313.58101	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1033	2025-11-20	1282.9825	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1034	2025-11-21	3482.47195	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1035	2025-11-22	5131.534219	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1036	2025-11-23	8541.670399	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1037	2025-11-24	4291.38128	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1038	2025-11-25	3562.240829	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1039	2025-11-26	5008.303717	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1040	2025-11-27	7014.111149	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1041	2025-11-28	7254.8566	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1042	2025-11-29	6394.833799	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1043	2025-11-30	9306.940979	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1044	2025-12-01	11033.046494	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1045	2025-12-02	7913.39401	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1046	2025-12-03	4900.89027	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1047	2025-12-04	19699.914404	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1048	2025-12-05	8559.96128	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1049	2025-12-06	4307.22824	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1050	2025-12-07	5029.50604	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1051	2025-12-08	15396.770419	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1052	2025-12-09	5564.8011	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1053	2025-12-10	18572.287658	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1054	2025-12-11	7180.344509	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1055	2025-12-12	8366.43977	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1056	2025-12-13	1830.177	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1057	2025-12-14	6612.06905	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1058	2025-12-15	6543.39293	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1059	2025-12-16	3743.760939	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1060	2025-12-17	5617.817461	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1061	2025-12-18	3107.41681	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1062	2025-12-19	6343.50185	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1063	2025-12-20	9648.973428	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1064	2025-12-21	8947.51611	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1065	2025-12-22	3387.38908	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1066	2025-12-23	7757.3982	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1067	2025-12-24	1738.622	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1068	2025-12-25	7467.8264	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1069	2025-12-26	2056.81549	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1070	2025-12-27	4168.66048	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1071	2025-12-28	5624.20837	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1072	2025-12-29	5871.74368	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1073	2025-12-30	7815.12279	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1074	2025-12-31	16416.412087	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1075	2026-01-01	12268.399039	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1076	2026-01-02	1426.996	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1077	2026-01-03	313.93	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1078	2026-01-04	218.46	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1079	2026-01-05	2674.51157	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1080	2026-01-06	1270.78951	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1081	2026-01-07	8828.02263	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1082	2026-01-08	1504.664	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1083	2026-01-09	2367.0747	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1084	2026-01-10	198.7411	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1085	2026-01-11	1650.214293	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1086	2026-01-12	9665.92445	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1087	2026-01-13	10745.87328	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1088	2026-01-14	13108.64902	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1089	2026-01-15	13839.082482	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1090	2026-01-16	18750.142919	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1091	2026-01-17	1544.56316	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1092	2026-01-18	3817.34475	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1093	2026-01-19	7165.58358	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1094	2026-01-20	11049.80566	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1095	2026-01-21	2243.5202	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1096	2026-01-22	4808.65149	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1097	2026-01-23	9913.15752	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1098	2026-01-24	7402.22376	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1099	2026-01-25	486.88	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1100	2026-01-26	1440.6176	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1101	2026-01-27	4275.17602	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1102	2026-01-28	6339.87932	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1103	2026-01-29	663.2832	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1104	2026-01-30	12832.741559	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1105	2026-01-31	6884.56892	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1106	2026-02-01	1857.2428	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1107	2026-02-02	4865.51882	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1108	2026-02-03	5446.4208	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1109	2026-02-04	4563.05844	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1110	2026-02-05	4017.3524	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1111	2026-02-06	7165.76436	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1112	2026-02-07	2195.2439	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1113	2026-02-08	2063.98299999999	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1114	2026-02-09	30773.4137	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1115	2026-02-10	33100.3804745	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1116	2026-02-11	32118.61793	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1117	2026-02-12	6004.50594	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1118	2026-02-13	6947.36533	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1119	2026-02-14	8710.792476	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1120	2026-02-15	10439.27218	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1121	2026-02-16	6089.764529	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1122	2026-02-17	4371.731198	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1123	2026-02-18	5947.69025	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1124	2026-02-19	4984.73048	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1125	2026-02-20	6551.505709	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1126	2026-02-21	6404.69397	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1127	2026-02-22	1829.2961	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1128	2026-02-23	3313.29798	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1129	2026-02-24	4004.17264	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1130	2026-02-25	3560.79033	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1131	2026-02-26	4711.500019	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1132	2026-02-27	6104.9094275	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1133	2026-02-28	1182.55854	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1134	2026-03-01	2092.7539	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1135	2026-03-02	7336.53928	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1136	2026-03-03	5948.49854	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1137	2026-03-04	14831.899509	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1138	2026-03-05	5183.366309	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1139	2026-03-06	4186.80923	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1140	2026-03-07	571.8956	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1141	2026-03-08	1218.205	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1142	2026-03-09	1658.5	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1143	2026-03-10	5045.1469	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1144	2026-03-11	3018.147679	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1145	2026-03-12	5506.9926	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1146	2026-03-13	4876.2592	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1147	2026-03-14	817.25	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1148	2026-03-15	1553.817	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1149	2026-03-16	11916.89108	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1150	2026-03-17	4615.531879	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1151	2026-03-18	8777.04191	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1152	2026-03-19	4634.62984	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1153	2026-03-20	5454.10785	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1154	2026-03-21	1173.12284	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1155	2026-03-22	2199.96097	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1156	2026-03-23	3454.85435	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1157	2026-03-24	6649.75396	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1158	2026-03-25	7825.7074	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1159	2026-03-26	4281.21191	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1160	2026-03-27	5035.18907	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1161	2026-03-28	1110.558	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1162	2026-03-29	1489.89	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1163	2026-03-30	11862.20148	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1164	2026-03-31	6247.94888	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1165	2026-04-01	6546.03821	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1166	2026-04-02	4992.64837	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1167	2026-04-03	4591.95163	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1168	2026-04-04	2926.1919	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1169	2026-04-05	14188.68812	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1170	2026-04-06	3777.37457	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1171	2026-04-07	1169.296	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1172	2026-04-08	1061.53	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1173	2026-04-09	2120.9993	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1174	2026-04-10	5862.47806	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1175	2026-04-11	5225.340599	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1176	2026-04-12	4775.04004	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1177	2026-04-13	12150.37443	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1178	2026-04-14	801.485	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1179	2026-04-15	4617.378549	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1180	2026-04-16	4420.96834	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1181	2026-04-17	5432.42834	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1182	2026-04-18	5705.159179	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1183	2026-04-19	4529.66138	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1184	2026-04-20	5532.05266	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1185	2026-04-21	3915.78416	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1186	2026-04-22	1036.33666	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1187	2026-04-23	5752.71314	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1188	2026-04-24	12583.812293	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1189	2026-04-25	6262.33901	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1190	2026-04-26	7233.08355	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1191	2026-04-27	6594.1896	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1192	2026-04-28	4355.971838	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1193	2026-04-29	1491.2268	HKQuantityTypeIdentifierDistanceWalkingRunning
1	1194	2025-06-01	7	HKQuantityTypeIdentifierFlightsClimbed
1	1195	2025-06-02	5	HKQuantityTypeIdentifierFlightsClimbed
1	1196	2025-06-03	45	HKQuantityTypeIdentifierFlightsClimbed
1	1197	2025-06-04	13	HKQuantityTypeIdentifierFlightsClimbed
1	1198	2025-06-05	17	HKQuantityTypeIdentifierFlightsClimbed
1	1199	2025-06-06	4	HKQuantityTypeIdentifierFlightsClimbed
1	1200	2025-06-07	8	HKQuantityTypeIdentifierFlightsClimbed
1	1201	2025-06-08	1	HKQuantityTypeIdentifierFlightsClimbed
1	1202	2025-06-09	5	HKQuantityTypeIdentifierFlightsClimbed
1	1203	2025-06-10	36	HKQuantityTypeIdentifierFlightsClimbed
1	1204	2025-06-11	12	HKQuantityTypeIdentifierFlightsClimbed
1	1205	2025-06-12	14	HKQuantityTypeIdentifierFlightsClimbed
1	1206	2025-06-13	5	HKQuantityTypeIdentifierFlightsClimbed
1	1207	2025-06-14	4	HKQuantityTypeIdentifierFlightsClimbed
1	1208	2025-06-15	7	HKQuantityTypeIdentifierFlightsClimbed
1	1209	2025-06-16	1	HKQuantityTypeIdentifierFlightsClimbed
1	1210	2025-06-17	26	HKQuantityTypeIdentifierFlightsClimbed
1	1211	2025-06-18	4	HKQuantityTypeIdentifierFlightsClimbed
1	1212	2025-06-21	1	HKQuantityTypeIdentifierFlightsClimbed
1	1213	2025-06-22	2	HKQuantityTypeIdentifierFlightsClimbed
1	1214	2025-06-23	4	HKQuantityTypeIdentifierFlightsClimbed
1	1215	2025-06-24	1	HKQuantityTypeIdentifierFlightsClimbed
1	1216	2025-06-25	4	HKQuantityTypeIdentifierFlightsClimbed
1	1217	2025-06-26	31	HKQuantityTypeIdentifierFlightsClimbed
1	1218	2025-06-27	4	HKQuantityTypeIdentifierFlightsClimbed
1	1219	2025-06-28	20	HKQuantityTypeIdentifierFlightsClimbed
1	1220	2025-06-29	5	HKQuantityTypeIdentifierFlightsClimbed
1	1221	2025-06-30	12	HKQuantityTypeIdentifierFlightsClimbed
1	1222	2025-07-01	7	HKQuantityTypeIdentifierFlightsClimbed
1	1223	2025-07-02	10	HKQuantityTypeIdentifierFlightsClimbed
1	1224	2025-07-03	13	HKQuantityTypeIdentifierFlightsClimbed
1	1225	2025-07-04	6	HKQuantityTypeIdentifierFlightsClimbed
1	1226	2025-07-05	6	HKQuantityTypeIdentifierFlightsClimbed
1	1227	2025-07-06	9	HKQuantityTypeIdentifierFlightsClimbed
1	1228	2025-07-07	9	HKQuantityTypeIdentifierFlightsClimbed
1	1229	2025-07-08	5	HKQuantityTypeIdentifierFlightsClimbed
1	1230	2025-07-09	8	HKQuantityTypeIdentifierFlightsClimbed
1	1231	2025-07-10	9	HKQuantityTypeIdentifierFlightsClimbed
1	1232	2025-07-11	8	HKQuantityTypeIdentifierFlightsClimbed
1	1233	2025-07-12	5	HKQuantityTypeIdentifierFlightsClimbed
1	1234	2025-07-13	6	HKQuantityTypeIdentifierFlightsClimbed
1	1235	2025-07-14	10	HKQuantityTypeIdentifierFlightsClimbed
1	1236	2025-07-15	4	HKQuantityTypeIdentifierFlightsClimbed
1	1237	2025-07-16	3	HKQuantityTypeIdentifierFlightsClimbed
1	1238	2025-07-17	11	HKQuantityTypeIdentifierFlightsClimbed
1	1239	2025-07-18	5	HKQuantityTypeIdentifierFlightsClimbed
1	1240	2025-07-19	2	HKQuantityTypeIdentifierFlightsClimbed
1	1241	2025-07-20	4	HKQuantityTypeIdentifierFlightsClimbed
1	1242	2025-07-21	15	HKQuantityTypeIdentifierFlightsClimbed
1	1243	2025-07-22	6	HKQuantityTypeIdentifierFlightsClimbed
1	1244	2025-07-23	9	HKQuantityTypeIdentifierFlightsClimbed
1	1245	2025-07-24	23	HKQuantityTypeIdentifierFlightsClimbed
1	1246	2025-07-25	35	HKQuantityTypeIdentifierFlightsClimbed
1	1247	2025-07-26	39	HKQuantityTypeIdentifierFlightsClimbed
1	1248	2025-07-27	10	HKQuantityTypeIdentifierFlightsClimbed
1	1249	2025-07-28	21	HKQuantityTypeIdentifierFlightsClimbed
1	1250	2025-07-29	15	HKQuantityTypeIdentifierFlightsClimbed
1	1251	2025-07-30	46	HKQuantityTypeIdentifierFlightsClimbed
1	1252	2025-07-31	4	HKQuantityTypeIdentifierFlightsClimbed
1	1253	2025-08-01	2	HKQuantityTypeIdentifierFlightsClimbed
1	1254	2025-08-02	9	HKQuantityTypeIdentifierFlightsClimbed
1	1255	2025-08-03	2	HKQuantityTypeIdentifierFlightsClimbed
1	1256	2025-08-04	21	HKQuantityTypeIdentifierFlightsClimbed
1	1257	2025-08-05	56	HKQuantityTypeIdentifierFlightsClimbed
1	1258	2025-08-06	8	HKQuantityTypeIdentifierFlightsClimbed
1	1259	2025-08-07	8	HKQuantityTypeIdentifierFlightsClimbed
1	1260	2025-08-08	6	HKQuantityTypeIdentifierFlightsClimbed
1	1261	2025-08-09	10	HKQuantityTypeIdentifierFlightsClimbed
1	1262	2025-08-10	10	HKQuantityTypeIdentifierFlightsClimbed
1	1263	2025-08-11	23	HKQuantityTypeIdentifierFlightsClimbed
1	1264	2025-08-12	45	HKQuantityTypeIdentifierFlightsClimbed
1	1265	2025-08-13	26	HKQuantityTypeIdentifierFlightsClimbed
1	1266	2025-08-14	10	HKQuantityTypeIdentifierFlightsClimbed
1	1267	2025-08-15	8	HKQuantityTypeIdentifierFlightsClimbed
1	1268	2025-08-16	18	HKQuantityTypeIdentifierFlightsClimbed
1	1269	2025-08-17	6	HKQuantityTypeIdentifierFlightsClimbed
1	1270	2025-08-18	29	HKQuantityTypeIdentifierFlightsClimbed
1	1271	2025-08-19	46	HKQuantityTypeIdentifierFlightsClimbed
1	1272	2025-08-20	33	HKQuantityTypeIdentifierFlightsClimbed
1	1273	2025-08-21	24	HKQuantityTypeIdentifierFlightsClimbed
1	1274	2025-08-22	11	HKQuantityTypeIdentifierFlightsClimbed
1	1275	2025-08-23	33	HKQuantityTypeIdentifierFlightsClimbed
1	1276	2025-08-24	10	HKQuantityTypeIdentifierFlightsClimbed
1	1277	2025-08-25	12	HKQuantityTypeIdentifierFlightsClimbed
1	1278	2025-08-26	34	HKQuantityTypeIdentifierFlightsClimbed
1	1279	2025-08-27	47	HKQuantityTypeIdentifierFlightsClimbed
1	1280	2025-08-28	18	HKQuantityTypeIdentifierFlightsClimbed
1	1281	2025-08-29	10	HKQuantityTypeIdentifierFlightsClimbed
1	1282	2025-08-30	97	HKQuantityTypeIdentifierFlightsClimbed
1	1283	2025-08-31	9	HKQuantityTypeIdentifierFlightsClimbed
1	1284	2025-09-01	11	HKQuantityTypeIdentifierFlightsClimbed
1	1285	2025-09-02	27	HKQuantityTypeIdentifierFlightsClimbed
1	1286	2025-09-03	29	HKQuantityTypeIdentifierFlightsClimbed
1	1287	2025-09-04	10	HKQuantityTypeIdentifierFlightsClimbed
1	1288	2025-09-05	29	HKQuantityTypeIdentifierFlightsClimbed
1	1289	2025-09-06	20	HKQuantityTypeIdentifierFlightsClimbed
1	1290	2025-09-07	11	HKQuantityTypeIdentifierFlightsClimbed
1	1291	2025-09-08	16	HKQuantityTypeIdentifierFlightsClimbed
1	1292	2025-09-09	32	HKQuantityTypeIdentifierFlightsClimbed
1	1293	2025-09-10	37	HKQuantityTypeIdentifierFlightsClimbed
1	1294	2025-09-11	20	HKQuantityTypeIdentifierFlightsClimbed
1	1295	2025-09-12	24	HKQuantityTypeIdentifierFlightsClimbed
1	1296	2025-09-13	7	HKQuantityTypeIdentifierFlightsClimbed
1	1297	2025-09-14	13	HKQuantityTypeIdentifierFlightsClimbed
1	1298	2025-09-15	15	HKQuantityTypeIdentifierFlightsClimbed
1	1299	2025-09-16	22	HKQuantityTypeIdentifierFlightsClimbed
1	1300	2025-09-17	36	HKQuantityTypeIdentifierFlightsClimbed
1	1301	2025-09-18	10	HKQuantityTypeIdentifierFlightsClimbed
1	1302	2025-09-19	13	HKQuantityTypeIdentifierFlightsClimbed
1	1303	2025-09-20	12	HKQuantityTypeIdentifierFlightsClimbed
1	1304	2025-09-21	6	HKQuantityTypeIdentifierFlightsClimbed
1	1305	2025-09-22	14	HKQuantityTypeIdentifierFlightsClimbed
1	1306	2025-09-23	27	HKQuantityTypeIdentifierFlightsClimbed
1	1307	2025-09-24	8	HKQuantityTypeIdentifierFlightsClimbed
1	1308	2025-09-25	10	HKQuantityTypeIdentifierFlightsClimbed
1	1309	2025-09-26	54	HKQuantityTypeIdentifierFlightsClimbed
1	1310	2025-09-27	15	HKQuantityTypeIdentifierFlightsClimbed
1	1311	2025-09-28	19	HKQuantityTypeIdentifierFlightsClimbed
1	1312	2025-09-29	17	HKQuantityTypeIdentifierFlightsClimbed
1	1313	2025-09-30	22	HKQuantityTypeIdentifierFlightsClimbed
1	1314	2025-10-01	32	HKQuantityTypeIdentifierFlightsClimbed
1	1315	2025-10-02	11	HKQuantityTypeIdentifierFlightsClimbed
1	1316	2025-10-03	6	HKQuantityTypeIdentifierFlightsClimbed
1	1317	2025-10-04	5	HKQuantityTypeIdentifierFlightsClimbed
1	1318	2025-10-05	2	HKQuantityTypeIdentifierFlightsClimbed
1	1319	2025-10-06	7	HKQuantityTypeIdentifierFlightsClimbed
1	1320	2025-10-07	20	HKQuantityTypeIdentifierFlightsClimbed
1	1321	2025-10-08	8	HKQuantityTypeIdentifierFlightsClimbed
1	1322	2025-10-09	29	HKQuantityTypeIdentifierFlightsClimbed
1	1323	2025-10-10	9	HKQuantityTypeIdentifierFlightsClimbed
1	1324	2025-10-11	6	HKQuantityTypeIdentifierFlightsClimbed
1	1325	2025-10-12	6	HKQuantityTypeIdentifierFlightsClimbed
1	1326	2025-10-13	7	HKQuantityTypeIdentifierFlightsClimbed
1	1327	2025-10-14	2	HKQuantityTypeIdentifierFlightsClimbed
1	1328	2025-10-15	34	HKQuantityTypeIdentifierFlightsClimbed
1	1329	2025-10-16	2	HKQuantityTypeIdentifierFlightsClimbed
1	1330	2025-10-17	8	HKQuantityTypeIdentifierFlightsClimbed
1	1331	2025-10-18	4	HKQuantityTypeIdentifierFlightsClimbed
1	1332	2025-10-19	8	HKQuantityTypeIdentifierFlightsClimbed
1	1333	2025-10-20	6	HKQuantityTypeIdentifierFlightsClimbed
1	1334	2025-10-21	8	HKQuantityTypeIdentifierFlightsClimbed
1	1335	2025-10-22	20	HKQuantityTypeIdentifierFlightsClimbed
1	1336	2025-10-23	11	HKQuantityTypeIdentifierFlightsClimbed
1	1337	2025-10-24	6	HKQuantityTypeIdentifierFlightsClimbed
1	1338	2025-10-25	10	HKQuantityTypeIdentifierFlightsClimbed
1	1339	2025-10-26	8	HKQuantityTypeIdentifierFlightsClimbed
1	1340	2025-10-27	13	HKQuantityTypeIdentifierFlightsClimbed
1	1341	2025-10-28	8	HKQuantityTypeIdentifierFlightsClimbed
1	1342	2025-10-29	7	HKQuantityTypeIdentifierFlightsClimbed
1	1343	2025-10-30	8	HKQuantityTypeIdentifierFlightsClimbed
1	1344	2025-10-31	2	HKQuantityTypeIdentifierFlightsClimbed
1	1345	2025-11-01	8	HKQuantityTypeIdentifierFlightsClimbed
1	1346	2025-11-02	3	HKQuantityTypeIdentifierFlightsClimbed
1	1347	2025-11-03	11	HKQuantityTypeIdentifierFlightsClimbed
1	1348	2025-11-04	5	HKQuantityTypeIdentifierFlightsClimbed
1	1349	2025-11-05	14	HKQuantityTypeIdentifierFlightsClimbed
1	1350	2025-11-06	8	HKQuantityTypeIdentifierFlightsClimbed
1	1351	2025-11-07	4	HKQuantityTypeIdentifierFlightsClimbed
1	1352	2025-11-08	13	HKQuantityTypeIdentifierFlightsClimbed
1	1353	2025-11-09	9	HKQuantityTypeIdentifierFlightsClimbed
1	1354	2025-11-10	10	HKQuantityTypeIdentifierFlightsClimbed
1	1355	2025-11-11	10	HKQuantityTypeIdentifierFlightsClimbed
1	1356	2025-11-12	6	HKQuantityTypeIdentifierFlightsClimbed
1	1357	2025-11-13	5	HKQuantityTypeIdentifierFlightsClimbed
1	1358	2025-11-14	5	HKQuantityTypeIdentifierFlightsClimbed
1	1359	2025-11-15	9	HKQuantityTypeIdentifierFlightsClimbed
1	1360	2025-11-16	18	HKQuantityTypeIdentifierFlightsClimbed
1	1361	2025-11-17	7	HKQuantityTypeIdentifierFlightsClimbed
1	1362	2025-11-18	3	HKQuantityTypeIdentifierFlightsClimbed
1	1363	2025-11-19	12	HKQuantityTypeIdentifierFlightsClimbed
1	1364	2025-11-20	10	HKQuantityTypeIdentifierFlightsClimbed
1	1365	2025-11-21	4	HKQuantityTypeIdentifierFlightsClimbed
1	1366	2025-11-22	12	HKQuantityTypeIdentifierFlightsClimbed
1	1367	2025-11-23	15	HKQuantityTypeIdentifierFlightsClimbed
1	1368	2025-11-24	10	HKQuantityTypeIdentifierFlightsClimbed
1	1369	2025-11-25	6	HKQuantityTypeIdentifierFlightsClimbed
1	1370	2025-11-26	10	HKQuantityTypeIdentifierFlightsClimbed
1	1371	2025-11-27	7	HKQuantityTypeIdentifierFlightsClimbed
1	1372	2025-11-28	6	HKQuantityTypeIdentifierFlightsClimbed
1	1373	2025-11-29	9	HKQuantityTypeIdentifierFlightsClimbed
1	1374	2025-11-30	7	HKQuantityTypeIdentifierFlightsClimbed
1	1375	2025-12-01	17	HKQuantityTypeIdentifierFlightsClimbed
1	1376	2025-12-02	6	HKQuantityTypeIdentifierFlightsClimbed
1	1377	2025-12-03	10	HKQuantityTypeIdentifierFlightsClimbed
1	1378	2025-12-04	17	HKQuantityTypeIdentifierFlightsClimbed
1	1379	2025-12-05	12	HKQuantityTypeIdentifierFlightsClimbed
1	1380	2025-12-06	8	HKQuantityTypeIdentifierFlightsClimbed
1	1381	2025-12-07	17	HKQuantityTypeIdentifierFlightsClimbed
1	1382	2025-12-08	19	HKQuantityTypeIdentifierFlightsClimbed
1	1383	2025-12-09	12	HKQuantityTypeIdentifierFlightsClimbed
1	1384	2025-12-10	8	HKQuantityTypeIdentifierFlightsClimbed
1	1385	2025-12-11	11	HKQuantityTypeIdentifierFlightsClimbed
1	1386	2025-12-12	16	HKQuantityTypeIdentifierFlightsClimbed
1	1387	2025-12-13	8	HKQuantityTypeIdentifierFlightsClimbed
1	1388	2025-12-14	8	HKQuantityTypeIdentifierFlightsClimbed
1	1389	2025-12-15	6	HKQuantityTypeIdentifierFlightsClimbed
1	1390	2025-12-16	8	HKQuantityTypeIdentifierFlightsClimbed
1	1391	2025-12-17	8	HKQuantityTypeIdentifierFlightsClimbed
1	1392	2025-12-18	16	HKQuantityTypeIdentifierFlightsClimbed
1	1393	2025-12-19	10	HKQuantityTypeIdentifierFlightsClimbed
1	1394	2025-12-20	15	HKQuantityTypeIdentifierFlightsClimbed
1	1395	2025-12-21	12	HKQuantityTypeIdentifierFlightsClimbed
1	1396	2025-12-22	9	HKQuantityTypeIdentifierFlightsClimbed
1	1397	2025-12-23	21	HKQuantityTypeIdentifierFlightsClimbed
1	1398	2025-12-24	15	HKQuantityTypeIdentifierFlightsClimbed
1	1399	2025-12-25	8	HKQuantityTypeIdentifierFlightsClimbed
1	1400	2025-12-26	5	HKQuantityTypeIdentifierFlightsClimbed
1	1401	2025-12-27	12	HKQuantityTypeIdentifierFlightsClimbed
1	1402	2025-12-28	6	HKQuantityTypeIdentifierFlightsClimbed
1	1403	2025-12-29	12	HKQuantityTypeIdentifierFlightsClimbed
1	1404	2025-12-30	7	HKQuantityTypeIdentifierFlightsClimbed
1	1405	2025-12-31	9	HKQuantityTypeIdentifierFlightsClimbed
1	1406	2026-01-01	30	HKQuantityTypeIdentifierFlightsClimbed
1	1407	2026-01-02	13	HKQuantityTypeIdentifierFlightsClimbed
1	1408	2026-01-03	6	HKQuantityTypeIdentifierFlightsClimbed
1	1409	2026-01-04	3	HKQuantityTypeIdentifierFlightsClimbed
1	1410	2026-01-05	3	HKQuantityTypeIdentifierFlightsClimbed
1	1411	2026-01-06	10	HKQuantityTypeIdentifierFlightsClimbed
1	1412	2026-01-07	14	HKQuantityTypeIdentifierFlightsClimbed
1	1413	2026-01-08	6	HKQuantityTypeIdentifierFlightsClimbed
1	1414	2026-01-09	8	HKQuantityTypeIdentifierFlightsClimbed
1	1415	2026-01-10	3	HKQuantityTypeIdentifierFlightsClimbed
1	1416	2026-01-11	11	HKQuantityTypeIdentifierFlightsClimbed
1	1417	2026-01-12	16	HKQuantityTypeIdentifierFlightsClimbed
1	1418	2026-01-13	13	HKQuantityTypeIdentifierFlightsClimbed
1	1419	2026-01-14	18	HKQuantityTypeIdentifierFlightsClimbed
1	1420	2026-01-15	10	HKQuantityTypeIdentifierFlightsClimbed
1	1421	2026-01-16	16	HKQuantityTypeIdentifierFlightsClimbed
1	1422	2026-01-17	4	HKQuantityTypeIdentifierFlightsClimbed
1	1423	2026-01-18	5	HKQuantityTypeIdentifierFlightsClimbed
1	1424	2026-01-19	12	HKQuantityTypeIdentifierFlightsClimbed
1	1425	2026-01-20	17	HKQuantityTypeIdentifierFlightsClimbed
1	1426	2026-01-21	14	HKQuantityTypeIdentifierFlightsClimbed
1	1427	2026-01-22	7	HKQuantityTypeIdentifierFlightsClimbed
1	1428	2026-01-23	9	HKQuantityTypeIdentifierFlightsClimbed
1	1429	2026-01-24	3	HKQuantityTypeIdentifierFlightsClimbed
1	1430	2026-01-25	10	HKQuantityTypeIdentifierFlightsClimbed
1	1431	2026-01-26	9	HKQuantityTypeIdentifierFlightsClimbed
1	1432	2026-01-27	12	HKQuantityTypeIdentifierFlightsClimbed
1	1433	2026-01-28	7	HKQuantityTypeIdentifierFlightsClimbed
1	1434	2026-01-29	7	HKQuantityTypeIdentifierFlightsClimbed
1	1435	2026-01-30	8	HKQuantityTypeIdentifierFlightsClimbed
1	1436	2026-01-31	22	HKQuantityTypeIdentifierFlightsClimbed
1	1437	2026-02-01	11	HKQuantityTypeIdentifierFlightsClimbed
1	1438	2026-02-02	11	HKQuantityTypeIdentifierFlightsClimbed
1	1439	2026-02-03	11	HKQuantityTypeIdentifierFlightsClimbed
1	1440	2026-02-04	6	HKQuantityTypeIdentifierFlightsClimbed
1	1441	2026-02-05	7	HKQuantityTypeIdentifierFlightsClimbed
1	1442	2026-02-06	10	HKQuantityTypeIdentifierFlightsClimbed
1	1443	2026-02-07	15	HKQuantityTypeIdentifierFlightsClimbed
1	1444	2026-02-08	14	HKQuantityTypeIdentifierFlightsClimbed
1	1445	2026-02-09	38	HKQuantityTypeIdentifierFlightsClimbed
1	1446	2026-02-10	43	HKQuantityTypeIdentifierFlightsClimbed
1	1447	2026-02-11	13	HKQuantityTypeIdentifierFlightsClimbed
1	1448	2026-02-12	10	HKQuantityTypeIdentifierFlightsClimbed
1	1449	2026-02-13	9	HKQuantityTypeIdentifierFlightsClimbed
1	1450	2026-02-14	5	HKQuantityTypeIdentifierFlightsClimbed
1	1451	2026-02-15	27	HKQuantityTypeIdentifierFlightsClimbed
1	1452	2026-02-16	11	HKQuantityTypeIdentifierFlightsClimbed
1	1453	2026-02-17	15	HKQuantityTypeIdentifierFlightsClimbed
1	1454	2026-02-18	6	HKQuantityTypeIdentifierFlightsClimbed
1	1455	2026-02-19	11	HKQuantityTypeIdentifierFlightsClimbed
1	1456	2026-02-20	11	HKQuantityTypeIdentifierFlightsClimbed
1	1457	2026-02-21	5	HKQuantityTypeIdentifierFlightsClimbed
1	1458	2026-02-22	14	HKQuantityTypeIdentifierFlightsClimbed
1	1459	2026-02-23	6	HKQuantityTypeIdentifierFlightsClimbed
1	1460	2026-02-24	9	HKQuantityTypeIdentifierFlightsClimbed
1	1461	2026-02-25	7	HKQuantityTypeIdentifierFlightsClimbed
1	1462	2026-02-26	9	HKQuantityTypeIdentifierFlightsClimbed
1	1463	2026-02-27	15	HKQuantityTypeIdentifierFlightsClimbed
1	1464	2026-02-28	11	HKQuantityTypeIdentifierFlightsClimbed
1	1465	2026-03-01	10	HKQuantityTypeIdentifierFlightsClimbed
1	1466	2026-03-02	10	HKQuantityTypeIdentifierFlightsClimbed
1	1467	2026-03-03	31	HKQuantityTypeIdentifierFlightsClimbed
1	1468	2026-03-04	33	HKQuantityTypeIdentifierFlightsClimbed
1	1469	2026-03-05	10	HKQuantityTypeIdentifierFlightsClimbed
1	1470	2026-03-06	5	HKQuantityTypeIdentifierFlightsClimbed
1	1471	2026-03-07	7	HKQuantityTypeIdentifierFlightsClimbed
1	1472	2026-03-08	8	HKQuantityTypeIdentifierFlightsClimbed
1	1473	2026-03-09	10	HKQuantityTypeIdentifierFlightsClimbed
1	1474	2026-03-10	20	HKQuantityTypeIdentifierFlightsClimbed
1	1475	2026-03-11	8	HKQuantityTypeIdentifierFlightsClimbed
1	1476	2026-03-12	5	HKQuantityTypeIdentifierFlightsClimbed
1	1477	2026-03-13	5	HKQuantityTypeIdentifierFlightsClimbed
1	1478	2026-03-14	11	HKQuantityTypeIdentifierFlightsClimbed
1	1479	2026-03-15	8	HKQuantityTypeIdentifierFlightsClimbed
1	1480	2026-03-16	26	HKQuantityTypeIdentifierFlightsClimbed
1	1481	2026-03-17	26	HKQuantityTypeIdentifierFlightsClimbed
1	1482	2026-03-18	39	HKQuantityTypeIdentifierFlightsClimbed
1	1483	2026-03-19	11	HKQuantityTypeIdentifierFlightsClimbed
1	1484	2026-03-20	9	HKQuantityTypeIdentifierFlightsClimbed
1	1485	2026-03-21	6	HKQuantityTypeIdentifierFlightsClimbed
1	1486	2026-03-22	11	HKQuantityTypeIdentifierFlightsClimbed
1	1487	2026-03-23	4	HKQuantityTypeIdentifierFlightsClimbed
1	1488	2026-03-24	18	HKQuantityTypeIdentifierFlightsClimbed
1	1489	2026-03-25	21	HKQuantityTypeIdentifierFlightsClimbed
1	1490	2026-03-26	5	HKQuantityTypeIdentifierFlightsClimbed
1	1491	2026-03-27	6	HKQuantityTypeIdentifierFlightsClimbed
1	1492	2026-03-28	9	HKQuantityTypeIdentifierFlightsClimbed
1	1493	2026-03-29	12	HKQuantityTypeIdentifierFlightsClimbed
1	1494	2026-03-30	20	HKQuantityTypeIdentifierFlightsClimbed
1	1495	2026-03-31	34	HKQuantityTypeIdentifierFlightsClimbed
1	1496	2026-04-01	24	HKQuantityTypeIdentifierFlightsClimbed
1	1497	2026-04-02	8	HKQuantityTypeIdentifierFlightsClimbed
1	1498	2026-04-03	5	HKQuantityTypeIdentifierFlightsClimbed
1	1499	2026-04-04	13	HKQuantityTypeIdentifierFlightsClimbed
1	1500	2026-04-05	26	HKQuantityTypeIdentifierFlightsClimbed
1	1501	2026-04-06	12	HKQuantityTypeIdentifierFlightsClimbed
1	1502	2026-04-07	12	HKQuantityTypeIdentifierFlightsClimbed
1	1503	2026-04-08	17	HKQuantityTypeIdentifierFlightsClimbed
1	1504	2026-04-09	18	HKQuantityTypeIdentifierFlightsClimbed
1	1505	2026-04-10	9	HKQuantityTypeIdentifierFlightsClimbed
1	1506	2026-04-11	17	HKQuantityTypeIdentifierFlightsClimbed
1	1507	2026-04-12	9	HKQuantityTypeIdentifierFlightsClimbed
1	1508	2026-04-13	21	HKQuantityTypeIdentifierFlightsClimbed
1	1509	2026-04-14	10	HKQuantityTypeIdentifierFlightsClimbed
1	1510	2026-04-15	24	HKQuantityTypeIdentifierFlightsClimbed
1	1511	2026-04-16	7	HKQuantityTypeIdentifierFlightsClimbed
1	1512	2026-04-17	9	HKQuantityTypeIdentifierFlightsClimbed
1	1513	2026-04-18	17	HKQuantityTypeIdentifierFlightsClimbed
1	1514	2026-04-19	6	HKQuantityTypeIdentifierFlightsClimbed
1	1515	2026-04-20	10	HKQuantityTypeIdentifierFlightsClimbed
1	1516	2026-04-21	18	HKQuantityTypeIdentifierFlightsClimbed
1	1517	2026-04-22	14	HKQuantityTypeIdentifierFlightsClimbed
1	1518	2026-04-23	10	HKQuantityTypeIdentifierFlightsClimbed
1	1519	2026-04-24	14	HKQuantityTypeIdentifierFlightsClimbed
1	1520	2026-04-25	15	HKQuantityTypeIdentifierFlightsClimbed
1	1521	2026-04-26	22	HKQuantityTypeIdentifierFlightsClimbed
1	1522	2026-04-27	6	HKQuantityTypeIdentifierFlightsClimbed
1	1523	2026-04-28	17	HKQuantityTypeIdentifierFlightsClimbed
1	1524	2026-04-29	9	HKQuantityTypeIdentifierFlightsClimbed
1	1525	2025-06-01	6224	HKQuantityTypeIdentifierStepCount
1	1526	2025-06-02	7285	HKQuantityTypeIdentifierStepCount
1	1527	2025-06-03	13311	HKQuantityTypeIdentifierStepCount
1	1528	2025-06-04	14170	HKQuantityTypeIdentifierStepCount
1	1529	2025-06-05	4409	HKQuantityTypeIdentifierStepCount
1	1530	2025-06-06	9609	HKQuantityTypeIdentifierStepCount
1	1531	2025-06-07	5491	HKQuantityTypeIdentifierStepCount
1	1532	2025-06-08	18930	HKQuantityTypeIdentifierStepCount
1	1533	2025-06-09	551	HKQuantityTypeIdentifierStepCount
1	1534	2025-06-10	6672	HKQuantityTypeIdentifierStepCount
1	1535	2025-06-11	18190	HKQuantityTypeIdentifierStepCount
1	1536	2025-06-12	1513	HKQuantityTypeIdentifierStepCount
1	1537	2025-06-13	11295	HKQuantityTypeIdentifierStepCount
1	1538	2025-06-14	6152	HKQuantityTypeIdentifierStepCount
1	1539	2025-06-15	18993	HKQuantityTypeIdentifierStepCount
1	1540	2025-06-16	30427	HKQuantityTypeIdentifierStepCount
1	1541	2025-06-17	7935	HKQuantityTypeIdentifierStepCount
1	1542	2025-06-18	5398	HKQuantityTypeIdentifierStepCount
1	1543	2025-06-19	5290	HKQuantityTypeIdentifierStepCount
1	1544	2025-06-20	9603	HKQuantityTypeIdentifierStepCount
1	1545	2025-06-21	14062	HKQuantityTypeIdentifierStepCount
1	1546	2025-06-22	4829	HKQuantityTypeIdentifierStepCount
1	1547	2025-06-23	3723	HKQuantityTypeIdentifierStepCount
1	1548	2025-06-24	98	HKQuantityTypeIdentifierStepCount
1	1549	2025-06-25	1780	HKQuantityTypeIdentifierStepCount
1	1550	2025-06-26	7109	HKQuantityTypeIdentifierStepCount
1	1551	2025-06-27	2645	HKQuantityTypeIdentifierStepCount
1	1552	2025-06-28	7336	HKQuantityTypeIdentifierStepCount
1	1553	2025-06-29	8172	HKQuantityTypeIdentifierStepCount
1	1554	2025-06-30	7449	HKQuantityTypeIdentifierStepCount
1	1555	2025-07-01	2393	HKQuantityTypeIdentifierStepCount
1	1556	2025-07-02	961	HKQuantityTypeIdentifierStepCount
1	1557	2025-07-03	2920	HKQuantityTypeIdentifierStepCount
1	1558	2025-07-04	7301	HKQuantityTypeIdentifierStepCount
1	1559	2025-07-05	4439	HKQuantityTypeIdentifierStepCount
1	1560	2025-07-06	7445	HKQuantityTypeIdentifierStepCount
1	1561	2025-07-07	8224	HKQuantityTypeIdentifierStepCount
1	1562	2025-07-08	7340	HKQuantityTypeIdentifierStepCount
1	1563	2025-07-09	1713	HKQuantityTypeIdentifierStepCount
1	1564	2025-07-10	1278	HKQuantityTypeIdentifierStepCount
1	1565	2025-07-11	4838	HKQuantityTypeIdentifierStepCount
1	1566	2025-07-12	8144	HKQuantityTypeIdentifierStepCount
1	1567	2025-07-13	5888	HKQuantityTypeIdentifierStepCount
1	1568	2025-07-14	7868	HKQuantityTypeIdentifierStepCount
1	1569	2025-07-15	8304	HKQuantityTypeIdentifierStepCount
1	1570	2025-07-16	856	HKQuantityTypeIdentifierStepCount
1	1571	2025-07-17	2964	HKQuantityTypeIdentifierStepCount
1	1572	2025-07-18	9665	HKQuantityTypeIdentifierStepCount
1	1573	2025-07-19	1280	HKQuantityTypeIdentifierStepCount
1	1574	2025-07-20	10235	HKQuantityTypeIdentifierStepCount
1	1575	2025-07-21	7760	HKQuantityTypeIdentifierStepCount
1	1576	2025-07-22	3006	HKQuantityTypeIdentifierStepCount
1	1577	2025-07-23	3541	HKQuantityTypeIdentifierStepCount
1	1578	2025-07-24	8557	HKQuantityTypeIdentifierStepCount
1	1579	2025-07-25	14494	HKQuantityTypeIdentifierStepCount
1	1580	2025-07-26	20503	HKQuantityTypeIdentifierStepCount
1	1581	2025-07-27	10342	HKQuantityTypeIdentifierStepCount
1	1582	2025-07-28	9028	HKQuantityTypeIdentifierStepCount
1	1583	2025-07-29	11331	HKQuantityTypeIdentifierStepCount
1	1584	2025-07-30	21681	HKQuantityTypeIdentifierStepCount
1	1585	2025-07-31	30330	HKQuantityTypeIdentifierStepCount
1	1586	2025-08-01	11303	HKQuantityTypeIdentifierStepCount
1	1587	2025-08-02	8833	HKQuantityTypeIdentifierStepCount
1	1588	2025-08-03	10304	HKQuantityTypeIdentifierStepCount
1	1589	2025-08-04	14623	HKQuantityTypeIdentifierStepCount
1	1590	2025-08-05	20795	HKQuantityTypeIdentifierStepCount
1	1591	2025-08-06	1847	HKQuantityTypeIdentifierStepCount
1	1592	2025-08-07	5592	HKQuantityTypeIdentifierStepCount
1	1593	2025-08-08	13424	HKQuantityTypeIdentifierStepCount
1	1594	2025-08-09	4583	HKQuantityTypeIdentifierStepCount
1	1595	2025-08-10	15589	HKQuantityTypeIdentifierStepCount
1	1596	2025-08-11	5659	HKQuantityTypeIdentifierStepCount
1	1597	2025-08-12	18363	HKQuantityTypeIdentifierStepCount
1	1598	2025-08-13	16394	HKQuantityTypeIdentifierStepCount
1	1599	2025-08-14	9307	HKQuantityTypeIdentifierStepCount
1	1600	2025-08-15	13954	HKQuantityTypeIdentifierStepCount
1	1601	2025-08-16	15245	HKQuantityTypeIdentifierStepCount
1	1602	2025-08-17	8090	HKQuantityTypeIdentifierStepCount
1	1603	2025-08-18	15187	HKQuantityTypeIdentifierStepCount
1	1604	2025-08-19	15829	HKQuantityTypeIdentifierStepCount
1	1605	2025-08-20	14480	HKQuantityTypeIdentifierStepCount
1	1606	2025-08-21	12390	HKQuantityTypeIdentifierStepCount
1	1607	2025-08-22	10606	HKQuantityTypeIdentifierStepCount
1	1608	2025-08-23	14985	HKQuantityTypeIdentifierStepCount
1	1609	2025-08-24	11345	HKQuantityTypeIdentifierStepCount
1	1610	2025-08-25	8394	HKQuantityTypeIdentifierStepCount
1	1611	2025-08-26	12547	HKQuantityTypeIdentifierStepCount
1	1612	2025-08-27	17592	HKQuantityTypeIdentifierStepCount
1	1613	2025-08-28	7800	HKQuantityTypeIdentifierStepCount
1	1614	2025-08-29	13027	HKQuantityTypeIdentifierStepCount
1	1615	2025-08-30	22237	HKQuantityTypeIdentifierStepCount
1	1616	2025-08-31	8376	HKQuantityTypeIdentifierStepCount
1	1617	2025-09-01	12601	HKQuantityTypeIdentifierStepCount
1	1618	2025-09-02	3653	HKQuantityTypeIdentifierStepCount
1	1619	2025-09-03	12726	HKQuantityTypeIdentifierStepCount
1	1620	2025-09-04	2672	HKQuantityTypeIdentifierStepCount
1	1621	2025-09-05	21488	HKQuantityTypeIdentifierStepCount
1	1622	2025-09-06	26240	HKQuantityTypeIdentifierStepCount
1	1623	2025-09-07	17248	HKQuantityTypeIdentifierStepCount
1	1624	2025-09-08	10706	HKQuantityTypeIdentifierStepCount
1	1625	2025-09-09	8871	HKQuantityTypeIdentifierStepCount
1	1626	2025-09-10	19443	HKQuantityTypeIdentifierStepCount
1	1627	2025-09-11	4382	HKQuantityTypeIdentifierStepCount
1	1628	2025-09-12	28724	HKQuantityTypeIdentifierStepCount
1	1629	2025-09-13	744	HKQuantityTypeIdentifierStepCount
1	1630	2025-09-14	13001	HKQuantityTypeIdentifierStepCount
1	1631	2025-09-15	4366	HKQuantityTypeIdentifierStepCount
1	1632	2025-09-16	9777	HKQuantityTypeIdentifierStepCount
1	1633	2025-09-17	11269	HKQuantityTypeIdentifierStepCount
1	1634	2025-09-18	1707	HKQuantityTypeIdentifierStepCount
1	1635	2025-09-19	15471	HKQuantityTypeIdentifierStepCount
1	1636	2025-09-20	17850	HKQuantityTypeIdentifierStepCount
1	1637	2025-09-21	10097	HKQuantityTypeIdentifierStepCount
1	1638	2025-09-22	8477	HKQuantityTypeIdentifierStepCount
1	1639	2025-09-23	28701	HKQuantityTypeIdentifierStepCount
1	1640	2025-09-24	5486	HKQuantityTypeIdentifierStepCount
1	1641	2025-09-25	18269	HKQuantityTypeIdentifierStepCount
1	1642	2025-09-26	9749	HKQuantityTypeIdentifierStepCount
1	1643	2025-09-27	5597	HKQuantityTypeIdentifierStepCount
1	1644	2025-09-28	28239	HKQuantityTypeIdentifierStepCount
1	1645	2025-09-29	13982	HKQuantityTypeIdentifierStepCount
1	1646	2025-09-30	6381	HKQuantityTypeIdentifierStepCount
1	1647	2025-10-01	13416	HKQuantityTypeIdentifierStepCount
1	1648	2025-10-02	2120	HKQuantityTypeIdentifierStepCount
1	1649	2025-10-03	8772	HKQuantityTypeIdentifierStepCount
1	1650	2025-10-04	14206	HKQuantityTypeIdentifierStepCount
1	1651	2025-10-05	5941	HKQuantityTypeIdentifierStepCount
1	1652	2025-10-06	9147	HKQuantityTypeIdentifierStepCount
1	1653	2025-10-07	12683	HKQuantityTypeIdentifierStepCount
1	1654	2025-10-08	11485	HKQuantityTypeIdentifierStepCount
1	1655	2025-10-09	13579	HKQuantityTypeIdentifierStepCount
1	1656	2025-10-10	6092	HKQuantityTypeIdentifierStepCount
1	1657	2025-10-11	3783	HKQuantityTypeIdentifierStepCount
1	1658	2025-10-12	12931	HKQuantityTypeIdentifierStepCount
1	1659	2025-10-13	7984	HKQuantityTypeIdentifierStepCount
1	1660	2025-10-14	409	HKQuantityTypeIdentifierStepCount
1	1661	2025-10-15	8694	HKQuantityTypeIdentifierStepCount
1	1662	2025-10-16	9066	HKQuantityTypeIdentifierStepCount
1	1663	2025-10-17	3034	HKQuantityTypeIdentifierStepCount
1	1664	2025-10-18	19044	HKQuantityTypeIdentifierStepCount
1	1665	2025-10-19	12968	HKQuantityTypeIdentifierStepCount
1	1666	2025-10-20	8936	HKQuantityTypeIdentifierStepCount
1	1667	2025-10-21	9704	HKQuantityTypeIdentifierStepCount
1	1668	2025-10-22	10171	HKQuantityTypeIdentifierStepCount
1	1669	2025-10-23	22345	HKQuantityTypeIdentifierStepCount
1	1670	2025-10-24	26589	HKQuantityTypeIdentifierStepCount
1	1671	2025-10-25	44395	HKQuantityTypeIdentifierStepCount
1	1672	2025-10-26	7065	HKQuantityTypeIdentifierStepCount
1	1673	2025-10-27	9994	HKQuantityTypeIdentifierStepCount
1	1674	2025-10-28	9638	HKQuantityTypeIdentifierStepCount
1	1675	2025-10-29	10880	HKQuantityTypeIdentifierStepCount
1	1676	2025-10-30	10160	HKQuantityTypeIdentifierStepCount
1	1677	2025-10-31	13008	HKQuantityTypeIdentifierStepCount
1	1678	2025-11-01	1091	HKQuantityTypeIdentifierStepCount
1	1679	2025-11-02	9690	HKQuantityTypeIdentifierStepCount
1	1680	2025-11-03	13288	HKQuantityTypeIdentifierStepCount
1	1681	2025-11-04	1494	HKQuantityTypeIdentifierStepCount
1	1682	2025-11-05	11450	HKQuantityTypeIdentifierStepCount
1	1683	2025-11-06	6252	HKQuantityTypeIdentifierStepCount
1	1684	2025-11-07	7876	HKQuantityTypeIdentifierStepCount
1	1685	2025-11-08	6445	HKQuantityTypeIdentifierStepCount
1	1686	2025-11-09	13743	HKQuantityTypeIdentifierStepCount
1	1687	2025-11-10	6021	HKQuantityTypeIdentifierStepCount
1	1688	2025-11-11	8027	HKQuantityTypeIdentifierStepCount
1	1689	2025-11-12	5434	HKQuantityTypeIdentifierStepCount
1	1690	2025-11-13	4506	HKQuantityTypeIdentifierStepCount
1	1691	2025-11-14	8686	HKQuantityTypeIdentifierStepCount
1	1692	2025-11-15	7132	HKQuantityTypeIdentifierStepCount
1	1693	2025-11-16	11798	HKQuantityTypeIdentifierStepCount
1	1694	2025-11-17	10267	HKQuantityTypeIdentifierStepCount
1	1695	2025-11-18	8433	HKQuantityTypeIdentifierStepCount
1	1696	2025-11-19	11166	HKQuantityTypeIdentifierStepCount
1	1697	2025-11-20	2010	HKQuantityTypeIdentifierStepCount
1	1698	2025-11-21	4741	HKQuantityTypeIdentifierStepCount
1	1699	2025-11-22	7479	HKQuantityTypeIdentifierStepCount
1	1700	2025-11-23	12872	HKQuantityTypeIdentifierStepCount
1	1701	2025-11-24	6494	HKQuantityTypeIdentifierStepCount
1	1702	2025-11-25	5073	HKQuantityTypeIdentifierStepCount
1	1703	2025-11-26	7285	HKQuantityTypeIdentifierStepCount
1	1704	2025-11-27	10339	HKQuantityTypeIdentifierStepCount
1	1705	2025-11-28	10369	HKQuantityTypeIdentifierStepCount
1	1706	2025-11-29	9385	HKQuantityTypeIdentifierStepCount
1	1707	2025-11-30	14145	HKQuantityTypeIdentifierStepCount
1	1708	2025-12-01	15371	HKQuantityTypeIdentifierStepCount
1	1709	2025-12-02	11138	HKQuantityTypeIdentifierStepCount
1	1710	2025-12-03	6693	HKQuantityTypeIdentifierStepCount
1	1711	2025-12-04	27784	HKQuantityTypeIdentifierStepCount
1	1712	2025-12-05	12653	HKQuantityTypeIdentifierStepCount
1	1713	2025-12-06	6457	HKQuantityTypeIdentifierStepCount
1	1714	2025-12-07	7055	HKQuantityTypeIdentifierStepCount
1	1715	2025-12-08	21636	HKQuantityTypeIdentifierStepCount
1	1716	2025-12-09	7809	HKQuantityTypeIdentifierStepCount
1	1717	2025-12-10	26251	HKQuantityTypeIdentifierStepCount
1	1718	2025-12-11	10079	HKQuantityTypeIdentifierStepCount
1	1719	2025-12-12	11729	HKQuantityTypeIdentifierStepCount
1	1720	2025-12-13	2859	HKQuantityTypeIdentifierStepCount
1	1721	2025-12-14	9280	HKQuantityTypeIdentifierStepCount
1	1722	2025-12-15	8836	HKQuantityTypeIdentifierStepCount
1	1723	2025-12-16	5066	HKQuantityTypeIdentifierStepCount
1	1724	2025-12-17	7786	HKQuantityTypeIdentifierStepCount
1	1725	2025-12-18	4179	HKQuantityTypeIdentifierStepCount
1	1726	2025-12-19	8574	HKQuantityTypeIdentifierStepCount
1	1727	2025-12-20	13823	HKQuantityTypeIdentifierStepCount
1	1728	2025-12-21	11999	HKQuantityTypeIdentifierStepCount
1	1729	2025-12-22	4538	HKQuantityTypeIdentifierStepCount
1	1730	2025-12-23	11519	HKQuantityTypeIdentifierStepCount
1	1731	2025-12-24	2625	HKQuantityTypeIdentifierStepCount
1	1732	2025-12-25	10774	HKQuantityTypeIdentifierStepCount
1	1733	2025-12-26	2961	HKQuantityTypeIdentifierStepCount
1	1734	2025-12-27	6157	HKQuantityTypeIdentifierStepCount
1	1735	2025-12-28	8018	HKQuantityTypeIdentifierStepCount
1	1736	2025-12-29	8121	HKQuantityTypeIdentifierStepCount
1	1737	2025-12-30	11109	HKQuantityTypeIdentifierStepCount
1	1738	2025-12-31	23377	HKQuantityTypeIdentifierStepCount
1	1739	2026-01-01	16085	HKQuantityTypeIdentifierStepCount
1	1740	2026-01-02	2060	HKQuantityTypeIdentifierStepCount
1	1741	2026-01-03	461	HKQuantityTypeIdentifierStepCount
1	1742	2026-01-04	329	HKQuantityTypeIdentifierStepCount
1	1743	2026-01-05	3754	HKQuantityTypeIdentifierStepCount
1	1744	2026-01-06	1762	HKQuantityTypeIdentifierStepCount
1	1745	2026-01-07	12267	HKQuantityTypeIdentifierStepCount
1	1746	2026-01-08	2242	HKQuantityTypeIdentifierStepCount
1	1747	2026-01-09	3626	HKQuantityTypeIdentifierStepCount
1	1748	2026-01-10	349	HKQuantityTypeIdentifierStepCount
1	1749	2026-01-11	2506	HKQuantityTypeIdentifierStepCount
1	1750	2026-01-12	13322	HKQuantityTypeIdentifierStepCount
1	1751	2026-01-13	14629	HKQuantityTypeIdentifierStepCount
1	1752	2026-01-14	18323	HKQuantityTypeIdentifierStepCount
1	1753	2026-01-15	19013	HKQuantityTypeIdentifierStepCount
1	1754	2026-01-16	26595	HKQuantityTypeIdentifierStepCount
1	1755	2026-01-17	2144	HKQuantityTypeIdentifierStepCount
1	1756	2026-01-18	6120	HKQuantityTypeIdentifierStepCount
1	1757	2026-01-19	9944	HKQuantityTypeIdentifierStepCount
1	1758	2026-01-20	14390	HKQuantityTypeIdentifierStepCount
1	1759	2026-01-21	3494	HKQuantityTypeIdentifierStepCount
1	1760	2026-01-22	6436	HKQuantityTypeIdentifierStepCount
1	1761	2026-01-23	13348	HKQuantityTypeIdentifierStepCount
1	1762	2026-01-24	10444	HKQuantityTypeIdentifierStepCount
1	1763	2026-01-25	709	HKQuantityTypeIdentifierStepCount
1	1764	2026-01-26	2193	HKQuantityTypeIdentifierStepCount
1	1765	2026-01-27	6088	HKQuantityTypeIdentifierStepCount
1	1766	2026-01-28	8903	HKQuantityTypeIdentifierStepCount
1	1767	2026-01-29	963	HKQuantityTypeIdentifierStepCount
1	1768	2026-01-30	17804	HKQuantityTypeIdentifierStepCount
1	1769	2026-01-31	9971	HKQuantityTypeIdentifierStepCount
1	1770	2026-02-01	2997	HKQuantityTypeIdentifierStepCount
1	1771	2026-02-02	6662	HKQuantityTypeIdentifierStepCount
1	1772	2026-02-03	7370	HKQuantityTypeIdentifierStepCount
1	1773	2026-02-04	6185	HKQuantityTypeIdentifierStepCount
1	1774	2026-02-05	5488	HKQuantityTypeIdentifierStepCount
1	1775	2026-02-06	9837	HKQuantityTypeIdentifierStepCount
1	1776	2026-02-07	3162	HKQuantityTypeIdentifierStepCount
1	1777	2026-02-08	3048	HKQuantityTypeIdentifierStepCount
1	1778	2026-02-09	42802	HKQuantityTypeIdentifierStepCount
1	1779	2026-02-10	48092	HKQuantityTypeIdentifierStepCount
1	1780	2026-02-11	46113	HKQuantityTypeIdentifierStepCount
1	1781	2026-02-12	8407	HKQuantityTypeIdentifierStepCount
1	1782	2026-02-13	9654	HKQuantityTypeIdentifierStepCount
1	1783	2026-02-14	12282	HKQuantityTypeIdentifierStepCount
1	1784	2026-02-15	14225	HKQuantityTypeIdentifierStepCount
1	1785	2026-02-16	8542	HKQuantityTypeIdentifierStepCount
1	1786	2026-02-17	6075	HKQuantityTypeIdentifierStepCount
1	1787	2026-02-18	8391	HKQuantityTypeIdentifierStepCount
1	1788	2026-02-19	7198	HKQuantityTypeIdentifierStepCount
1	1789	2026-02-20	8923	HKQuantityTypeIdentifierStepCount
1	1790	2026-02-21	9487	HKQuantityTypeIdentifierStepCount
1	1791	2026-02-22	2951	HKQuantityTypeIdentifierStepCount
1	1792	2026-02-23	4713	HKQuantityTypeIdentifierStepCount
1	1793	2026-02-24	5532	HKQuantityTypeIdentifierStepCount
1	1794	2026-02-25	5041	HKQuantityTypeIdentifierStepCount
1	1795	2026-02-26	6603	HKQuantityTypeIdentifierStepCount
1	1796	2026-02-27	7938	HKQuantityTypeIdentifierStepCount
1	1797	2026-02-28	1704	HKQuantityTypeIdentifierStepCount
1	1798	2026-03-01	3059	HKQuantityTypeIdentifierStepCount
1	1799	2026-03-02	9703	HKQuantityTypeIdentifierStepCount
1	1800	2026-03-03	8506	HKQuantityTypeIdentifierStepCount
1	1801	2026-03-04	20659	HKQuantityTypeIdentifierStepCount
1	1802	2026-03-05	7182	HKQuantityTypeIdentifierStepCount
1	1803	2026-03-06	5650	HKQuantityTypeIdentifierStepCount
1	1804	2026-03-07	866	HKQuantityTypeIdentifierStepCount
1	1805	2026-03-08	1872	HKQuantityTypeIdentifierStepCount
1	1806	2026-03-09	2547	HKQuantityTypeIdentifierStepCount
1	1807	2026-03-10	6930	HKQuantityTypeIdentifierStepCount
1	1808	2026-03-11	4483	HKQuantityTypeIdentifierStepCount
1	1809	2026-03-12	7627	HKQuantityTypeIdentifierStepCount
1	1810	2026-03-13	6811	HKQuantityTypeIdentifierStepCount
1	1811	2026-03-14	1236	HKQuantityTypeIdentifierStepCount
1	1812	2026-03-15	2465	HKQuantityTypeIdentifierStepCount
1	1813	2026-03-16	15822	HKQuantityTypeIdentifierStepCount
1	1814	2026-03-17	6845	HKQuantityTypeIdentifierStepCount
1	1815	2026-03-18	12494	HKQuantityTypeIdentifierStepCount
1	1816	2026-03-19	6391	HKQuantityTypeIdentifierStepCount
1	1817	2026-03-20	7469	HKQuantityTypeIdentifierStepCount
1	1818	2026-03-21	1786	HKQuantityTypeIdentifierStepCount
1	1819	2026-03-22	3461	HKQuantityTypeIdentifierStepCount
1	1820	2026-03-23	4633	HKQuantityTypeIdentifierStepCount
1	1821	2026-03-24	9337	HKQuantityTypeIdentifierStepCount
1	1822	2026-03-25	10525	HKQuantityTypeIdentifierStepCount
1	1823	2026-03-26	5828	HKQuantityTypeIdentifierStepCount
1	1824	2026-03-27	6785	HKQuantityTypeIdentifierStepCount
1	1825	2026-03-28	1738	HKQuantityTypeIdentifierStepCount
1	1826	2026-03-29	2359	HKQuantityTypeIdentifierStepCount
1	1827	2026-03-30	15798	HKQuantityTypeIdentifierStepCount
1	1828	2026-03-31	8656	HKQuantityTypeIdentifierStepCount
1	1829	2026-04-01	9178	HKQuantityTypeIdentifierStepCount
1	1830	2026-04-02	6910	HKQuantityTypeIdentifierStepCount
1	1831	2026-04-03	6821	HKQuantityTypeIdentifierStepCount
1	1832	2026-04-04	4335	HKQuantityTypeIdentifierStepCount
1	1833	2026-04-05	21793	HKQuantityTypeIdentifierStepCount
1	1834	2026-04-06	5642	HKQuantityTypeIdentifierStepCount
1	1835	2026-04-07	1861	HKQuantityTypeIdentifierStepCount
1	1836	2026-04-08	1693	HKQuantityTypeIdentifierStepCount
1	1837	2026-04-09	3144	HKQuantityTypeIdentifierStepCount
1	1838	2026-04-10	8029	HKQuantityTypeIdentifierStepCount
1	1839	2026-04-11	7633	HKQuantityTypeIdentifierStepCount
1	1840	2026-04-12	6886	HKQuantityTypeIdentifierStepCount
1	1841	2026-04-13	16549	HKQuantityTypeIdentifierStepCount
1	1842	2026-04-14	1223	HKQuantityTypeIdentifierStepCount
1	1843	2026-04-15	6362	HKQuantityTypeIdentifierStepCount
1	1844	2026-04-16	6060	HKQuantityTypeIdentifierStepCount
1	1845	2026-04-17	7613	HKQuantityTypeIdentifierStepCount
1	1846	2026-04-18	8150	HKQuantityTypeIdentifierStepCount
1	1847	2026-04-19	6713	HKQuantityTypeIdentifierStepCount
1	1848	2026-04-20	7592	HKQuantityTypeIdentifierStepCount
1	1849	2026-04-21	5664	HKQuantityTypeIdentifierStepCount
1	1850	2026-04-22	1582	HKQuantityTypeIdentifierStepCount
1	1851	2026-04-23	7984	HKQuantityTypeIdentifierStepCount
1	1852	2026-04-24	16924	HKQuantityTypeIdentifierStepCount
1	1853	2026-04-25	9320	HKQuantityTypeIdentifierStepCount
1	1854	2026-04-26	10683	HKQuantityTypeIdentifierStepCount
1	1855	2026-04-27	8709	HKQuantityTypeIdentifierStepCount
1	1856	2026-04-28	6493	HKQuantityTypeIdentifierStepCount
1	1857	2026-04-29	2274	HKQuantityTypeIdentifierStepCount
1	1858	2025-06-07	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1859	2025-06-14	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1860	2025-06-21	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1861	2025-06-28	0.974705	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1862	2025-07-05	0.960487	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1863	2025-07-12	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1864	2025-07-19	0.971724	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1865	2025-07-26	0.969993	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1866	2025-08-02	0.993176	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1867	2025-08-09	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1868	2025-08-16	0.990617	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1869	2025-08-23	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1870	2025-08-30	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1871	2025-09-06	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1872	2025-09-13	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1873	2025-09-20	0.972607	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1874	2025-09-27	0.990482	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1875	2025-10-05	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1876	2025-10-12	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1877	2025-10-19	0.999868	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1878	2025-10-26	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1879	2025-11-02	0.986745	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1880	2025-11-09	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1881	2025-11-16	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1882	2025-11-23	0.997431	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1883	2025-11-30	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1884	2025-12-07	0.991182	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1885	2025-12-14	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1886	2025-12-21	0.972046	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1887	2025-12-28	0.962797	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1888	2026-01-04	0.974674	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1889	2026-01-11	0.987164	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1890	2026-01-18	0.982279	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1891	2026-01-25	0.980141	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1892	2026-02-01	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1893	2026-02-08	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1894	2026-02-15	0.959656	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1895	2026-02-22	0.966133	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1896	2026-03-01	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1897	2026-03-08	0.972397	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1898	2026-03-15	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1899	2026-03-22	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1900	2026-03-29	0.993074	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1901	2026-04-05	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1902	2026-04-12	1	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1903	2026-04-19	0.994647	HKQuantityTypeIdentifierAppleWalkingSteadiness
1	1904	2025-06-01	3.56119402985074	HKQuantityTypeIdentifierPhysicalEffort
1	1905	2025-06-02	3.65595238095238	HKQuantityTypeIdentifierPhysicalEffort
1	1906	2025-06-03	4.28870967741935	HKQuantityTypeIdentifierPhysicalEffort
1	1907	2025-06-04	3.76705882352941	HKQuantityTypeIdentifierPhysicalEffort
1	1908	2025-06-05	3.24166666666666	HKQuantityTypeIdentifierPhysicalEffort
1	1909	2025-06-06	3.60977011494252	HKQuantityTypeIdentifierPhysicalEffort
1	1910	2025-06-07	3.46666666666666	HKQuantityTypeIdentifierPhysicalEffort
1	1911	2025-06-08	3.55655021834061	HKQuantityTypeIdentifierPhysicalEffort
1	1912	2025-06-10	4.89696969696969	HKQuantityTypeIdentifierPhysicalEffort
1	1913	2025-06-11	3.67897727272727	HKQuantityTypeIdentifierPhysicalEffort
1	1914	2025-06-13	3.47891891891891	HKQuantityTypeIdentifierPhysicalEffort
1	1915	2025-06-14	3.61827956989247	HKQuantityTypeIdentifierPhysicalEffort
1	1916	2025-06-15	3.58147268408551	HKQuantityTypeIdentifierPhysicalEffort
1	1917	2025-06-16	3.60849557522123	HKQuantityTypeIdentifierPhysicalEffort
1	1918	2025-06-17	3.77653631284916	HKQuantityTypeIdentifierPhysicalEffort
1	1919	2025-06-18	3.39148936170212	HKQuantityTypeIdentifierPhysicalEffort
1	1920	2025-06-19	3.26859504132231	HKQuantityTypeIdentifierPhysicalEffort
1	1921	2025-06-20	3.4516765285996	HKQuantityTypeIdentifierPhysicalEffort
1	1922	2025-06-21	3.38940092165898	HKQuantityTypeIdentifierPhysicalEffort
1	1923	2025-06-22	3.865625	HKQuantityTypeIdentifierPhysicalEffort
1	1924	2025-06-23	3.97643979057591	HKQuantityTypeIdentifierPhysicalEffort
1	1925	2025-06-24	3.25714285714285	HKQuantityTypeIdentifierPhysicalEffort
1	1926	2025-06-26	3.84678899082568	HKQuantityTypeIdentifierPhysicalEffort
1	1927	2025-06-27	3.37586206896551	HKQuantityTypeIdentifierPhysicalEffort
1	1928	2025-06-28	3.73348623853211	HKQuantityTypeIdentifierPhysicalEffort
1	1929	2025-06-29	3.59638009049773	HKQuantityTypeIdentifierPhysicalEffort
1	1930	2025-06-30	3.36981981981981	HKQuantityTypeIdentifierPhysicalEffort
1	1931	2025-07-03	2.92	HKQuantityTypeIdentifierPhysicalEffort
1	1932	2025-07-04	3.37619047619047	HKQuantityTypeIdentifierPhysicalEffort
1	1933	2025-07-05	3.63611111111111	HKQuantityTypeIdentifierPhysicalEffort
1	1934	2025-07-06	3.51402877697841	HKQuantityTypeIdentifierPhysicalEffort
1	1935	2025-07-07	3.34304932735426	HKQuantityTypeIdentifierPhysicalEffort
1	1936	2025-07-08	3.42455089820359	HKQuantityTypeIdentifierPhysicalEffort
1	1937	2025-07-09	2.59999999999999	HKQuantityTypeIdentifierPhysicalEffort
1	1938	2025-07-11	3.35714285714285	HKQuantityTypeIdentifierPhysicalEffort
1	1939	2025-07-12	3.71781609195402	HKQuantityTypeIdentifierPhysicalEffort
1	1940	2025-07-13	3.55038167938931	HKQuantityTypeIdentifierPhysicalEffort
1	1941	2025-07-14	3.59314516129032	HKQuantityTypeIdentifierPhysicalEffort
1	1942	2025-07-15	3.62680115273775	HKQuantityTypeIdentifierPhysicalEffort
1	1943	2025-07-16	3.62222222222222	HKQuantityTypeIdentifierPhysicalEffort
1	1944	2025-07-18	3.81602209944751	HKQuantityTypeIdentifierPhysicalEffort
1	1945	2025-07-20	3.32857142857142	HKQuantityTypeIdentifierPhysicalEffort
1	1946	2025-07-21	2.79107142857142	HKQuantityTypeIdentifierPhysicalEffort
1	1947	2025-07-24	3.39555555555555	HKQuantityTypeIdentifierPhysicalEffort
1	1948	2025-07-25	3.78728323699421	HKQuantityTypeIdentifierPhysicalEffort
1	1949	2025-07-26	4.12627939142462	HKQuantityTypeIdentifierPhysicalEffort
1	1950	2025-07-27	3.43584905660377	HKQuantityTypeIdentifierPhysicalEffort
1	1951	2025-07-28	4.41894736842105	HKQuantityTypeIdentifierPhysicalEffort
1	1952	2025-07-29	3.89668508287292	HKQuantityTypeIdentifierPhysicalEffort
1	1953	2025-07-30	3.85760869565217	HKQuantityTypeIdentifierPhysicalEffort
1	1954	2025-07-31	3.22204007285974	HKQuantityTypeIdentifierPhysicalEffort
1	1955	2025-08-01	3.25822222222222	HKQuantityTypeIdentifierPhysicalEffort
1	1956	2025-08-02	3.18798283261802	HKQuantityTypeIdentifierPhysicalEffort
1	1957	2025-08-03	3.38402203856749	HKQuantityTypeIdentifierPhysicalEffort
1	1958	2025-08-04	3.58195718654434	HKQuantityTypeIdentifierPhysicalEffort
1	1959	2025-08-05	3.94319371727748	HKQuantityTypeIdentifierPhysicalEffort
1	1960	2025-08-07	3.15289855072463	HKQuantityTypeIdentifierPhysicalEffort
1	1961	2025-08-08	3.39226804123711	HKQuantityTypeIdentifierPhysicalEffort
1	1962	2025-08-09	3.43986486486486	HKQuantityTypeIdentifierPhysicalEffort
1	1963	2025-08-10	3.48521505376344	HKQuantityTypeIdentifierPhysicalEffort
1	1964	2025-08-11	3.73915662650602	HKQuantityTypeIdentifierPhysicalEffort
1	1965	2025-08-12	4.13489278752436	HKQuantityTypeIdentifierPhysicalEffort
1	1966	2025-08-13	3.68388888888888	HKQuantityTypeIdentifierPhysicalEffort
1	1967	2025-08-14	3.39590909090909	HKQuantityTypeIdentifierPhysicalEffort
1	1968	2025-08-15	3.59125683060109	HKQuantityTypeIdentifierPhysicalEffort
1	1969	2025-08-16	3.71296296296296	HKQuantityTypeIdentifierPhysicalEffort
1	1970	2025-08-18	4.00719696969697	HKQuantityTypeIdentifierPhysicalEffort
1	1971	2025-08-19	4.04962025316455	HKQuantityTypeIdentifierPhysicalEffort
1	1972	2025-08-20	4.01774891774891	HKQuantityTypeIdentifierPhysicalEffort
1	1973	2025-08-21	4.04457831325301	HKQuantityTypeIdentifierPhysicalEffort
1	1974	2025-08-22	3.57105263157894	HKQuantityTypeIdentifierPhysicalEffort
1	1975	2025-08-23	3.86371951219512	HKQuantityTypeIdentifierPhysicalEffort
1	1976	2025-08-24	3.5328947368421	HKQuantityTypeIdentifierPhysicalEffort
1	1977	2025-08-25	4.38550724637681	HKQuantityTypeIdentifierPhysicalEffort
1	1978	2025-08-26	4.27420814479638	HKQuantityTypeIdentifierPhysicalEffort
1	1979	2025-08-27	4.01666666666666	HKQuantityTypeIdentifierPhysicalEffort
1	1980	2025-08-28	4.1484076433121	HKQuantityTypeIdentifierPhysicalEffort
1	1981	2025-08-29	3.49038461538461	HKQuantityTypeIdentifierPhysicalEffort
1	1982	2025-08-30	3.95354659248956	HKQuantityTypeIdentifierPhysicalEffort
1	1983	2025-08-31	3.49402390438247	HKQuantityTypeIdentifierPhysicalEffort
1	1984	2025-09-01	3.62419928825622	HKQuantityTypeIdentifierPhysicalEffort
1	1985	2025-09-02	3.18	HKQuantityTypeIdentifierPhysicalEffort
1	1986	2025-09-03	4.02568807339449	HKQuantityTypeIdentifierPhysicalEffort
1	1987	2025-09-05	3.75576208178438	HKQuantityTypeIdentifierPhysicalEffort
1	1988	2025-09-06	3.79497098646034	HKQuantityTypeIdentifierPhysicalEffort
1	1989	2025-09-07	3.44966887417218	HKQuantityTypeIdentifierPhysicalEffort
1	1990	2025-09-08	4.14295774647887	HKQuantityTypeIdentifierPhysicalEffort
1	1991	2025-09-09	5.36269841269841	HKQuantityTypeIdentifierPhysicalEffort
1	1992	2025-09-10	4.07658536585365	HKQuantityTypeIdentifierPhysicalEffort
1	1993	2025-09-11	3.80285714285714	HKQuantityTypeIdentifierPhysicalEffort
1	1994	2025-09-12	3.74837662337662	HKQuantityTypeIdentifierPhysicalEffort
1	1995	2025-09-13	1.5	HKQuantityTypeIdentifierPhysicalEffort
1	1996	2025-09-14	3.64815724815724	HKQuantityTypeIdentifierPhysicalEffort
1	1997	2025-09-15	3.84487179487179	HKQuantityTypeIdentifierPhysicalEffort
1	1998	2025-09-16	4.51775147928994	HKQuantityTypeIdentifierPhysicalEffort
1	1999	2025-09-17	4.05675675675675	HKQuantityTypeIdentifierPhysicalEffort
1	2000	2025-09-19	3.48571428571428	HKQuantityTypeIdentifierPhysicalEffort
1	2001	2025-09-20	3.52438356164383	HKQuantityTypeIdentifierPhysicalEffort
1	2002	2025-09-21	3.37570850202429	HKQuantityTypeIdentifierPhysicalEffort
1	2003	2025-09-22	3.632	HKQuantityTypeIdentifierPhysicalEffort
1	2004	2025-09-23	3.67388632872503	HKQuantityTypeIdentifierPhysicalEffort
1	2005	2025-09-24	3.25273972602739	HKQuantityTypeIdentifierPhysicalEffort
1	2006	2025-09-25	3.42522255192878	HKQuantityTypeIdentifierPhysicalEffort
1	2007	2025-09-26	3.75489614243323	HKQuantityTypeIdentifierPhysicalEffort
1	2008	2025-09-27	3.96991869918699	HKQuantityTypeIdentifierPhysicalEffort
1	2009	2025-09-28	3.59615384615384	HKQuantityTypeIdentifierPhysicalEffort
1	2010	2025-09-29	3.82686084142394	HKQuantityTypeIdentifierPhysicalEffort
1	2011	2025-09-30	3.98103448275862	HKQuantityTypeIdentifierPhysicalEffort
1	2012	2025-10-01	4.13	HKQuantityTypeIdentifierPhysicalEffort
1	2013	2025-10-03	3.81941176470588	HKQuantityTypeIdentifierPhysicalEffort
1	2014	2025-10-04	3.66831683168316	HKQuantityTypeIdentifierPhysicalEffort
1	2015	2025-10-05	3.5695652173913	HKQuantityTypeIdentifierPhysicalEffort
1	2016	2025-10-06	3.57511737089201	HKQuantityTypeIdentifierPhysicalEffort
1	2017	2025-10-07	4.19742268041237	HKQuantityTypeIdentifierPhysicalEffort
1	2018	2025-10-08	3.63109243697479	HKQuantityTypeIdentifierPhysicalEffort
1	2019	2025-10-09	4.23985507246376	HKQuantityTypeIdentifierPhysicalEffort
1	2020	2025-10-10	4.11142857142857	HKQuantityTypeIdentifierPhysicalEffort
1	2021	2025-10-11	2.9	HKQuantityTypeIdentifierPhysicalEffort
1	2022	2025-10-12	3.56950549450549	HKQuantityTypeIdentifierPhysicalEffort
1	2023	2025-10-13	3.86016260162601	HKQuantityTypeIdentifierPhysicalEffort
1	2024	2025-10-15	3.83686868686868	HKQuantityTypeIdentifierPhysicalEffort
1	2025	2025-10-16	3.52745098039215	HKQuantityTypeIdentifierPhysicalEffort
1	2026	2025-10-17	3.29655172413793	HKQuantityTypeIdentifierPhysicalEffort
1	2027	2025-10-18	3.40558510638297	HKQuantityTypeIdentifierPhysicalEffort
1	2028	2025-10-19	3.35207547169811	HKQuantityTypeIdentifierPhysicalEffort
1	2029	2025-10-20	3.58775510204081	HKQuantityTypeIdentifierPhysicalEffort
1	2030	2025-10-21	3.55919999999999	HKQuantityTypeIdentifierPhysicalEffort
1	2031	2025-10-22	3.96521739130434	HKQuantityTypeIdentifierPhysicalEffort
1	2032	2025-10-23	3.31013333333333	HKQuantityTypeIdentifierPhysicalEffort
1	2033	2025-10-24	3.46157989228007	HKQuantityTypeIdentifierPhysicalEffort
1	2034	2025-10-25	3.58446808510638	HKQuantityTypeIdentifierPhysicalEffort
1	2035	2025-10-26	3.39338235294117	HKQuantityTypeIdentifierPhysicalEffort
1	2036	2025-10-27	3.68358208955223	HKQuantityTypeIdentifierPhysicalEffort
1	2037	2025-10-28	3.58306010928961	HKQuantityTypeIdentifierPhysicalEffort
1	2038	2025-10-29	3.3561475409836	HKQuantityTypeIdentifierPhysicalEffort
1	2039	2025-10-30	3.42211538461538	HKQuantityTypeIdentifierPhysicalEffort
1	2040	2025-10-31	3.38832487309644	HKQuantityTypeIdentifierPhysicalEffort
1	2041	2025-11-01	3.36153846153846	HKQuantityTypeIdentifierPhysicalEffort
1	2042	2025-11-02	3.3015873015873	HKQuantityTypeIdentifierPhysicalEffort
1	2043	2025-11-03	3.58666666666666	HKQuantityTypeIdentifierPhysicalEffort
1	2044	2025-11-04	3.24	HKQuantityTypeIdentifierPhysicalEffort
1	2045	2025-11-05	3.6089005235602	HKQuantityTypeIdentifierPhysicalEffort
1	2046	2025-11-06	3.44489795918367	HKQuantityTypeIdentifierPhysicalEffort
1	2047	2025-11-07	3.49107142857142	HKQuantityTypeIdentifierPhysicalEffort
1	2048	2025-11-08	4.12272727272727	HKQuantityTypeIdentifierPhysicalEffort
1	2049	2025-11-09	3.76958041958041	HKQuantityTypeIdentifierPhysicalEffort
1	2050	2025-11-10	3.264	HKQuantityTypeIdentifierPhysicalEffort
1	2051	2025-11-11	3.3355	HKQuantityTypeIdentifierPhysicalEffort
1	2052	2025-11-12	3.3404109589041	HKQuantityTypeIdentifierPhysicalEffort
1	2053	2025-11-13	3.23664122137404	HKQuantityTypeIdentifierPhysicalEffort
1	2054	2025-11-14	3.32650602409638	HKQuantityTypeIdentifierPhysicalEffort
1	2055	2025-11-15	3.27482517482517	HKQuantityTypeIdentifierPhysicalEffort
1	2056	2025-11-16	3.55494505494505	HKQuantityTypeIdentifierPhysicalEffort
1	2057	2025-11-17	3.34181818181818	HKQuantityTypeIdentifierPhysicalEffort
1	2058	2025-11-18	3.32914798206278	HKQuantityTypeIdentifierPhysicalEffort
1	2059	2025-11-19	3.53644859813084	HKQuantityTypeIdentifierPhysicalEffort
1	2060	2025-11-21	3.38346456692913	HKQuantityTypeIdentifierPhysicalEffort
1	2061	2025-11-22	3.56751592356687	HKQuantityTypeIdentifierPhysicalEffort
1	2062	2025-11-23	3.6576512455516	HKQuantityTypeIdentifierPhysicalEffort
1	2063	2025-11-24	3.3625	HKQuantityTypeIdentifierPhysicalEffort
1	2064	2025-11-25	3.37791411042944	HKQuantityTypeIdentifierPhysicalEffort
1	2065	2025-11-26	3.21638418079096	HKQuantityTypeIdentifierPhysicalEffort
1	2066	2025-11-27	3.4712802768166	HKQuantityTypeIdentifierPhysicalEffort
1	2067	2025-11-28	3.28333333333333	HKQuantityTypeIdentifierPhysicalEffort
1	2068	2025-11-29	3.49918367346938	HKQuantityTypeIdentifierPhysicalEffort
1	2069	2025-11-30	3.68670886075949	HKQuantityTypeIdentifierPhysicalEffort
1	2070	2025-12-01	3.82066869300911	HKQuantityTypeIdentifierPhysicalEffort
1	2071	2025-12-02	3.51107594936708	HKQuantityTypeIdentifierPhysicalEffort
1	2072	2025-12-03	3.56954022988505	HKQuantityTypeIdentifierPhysicalEffort
1	2073	2025-12-04	3.5693094629156	HKQuantityTypeIdentifierPhysicalEffort
1	2074	2025-12-05	3.4508064516129	HKQuantityTypeIdentifierPhysicalEffort
1	2075	2025-12-06	3.57008547008547	HKQuantityTypeIdentifierPhysicalEffort
1	2076	2025-12-07	3.67089552238806	HKQuantityTypeIdentifierPhysicalEffort
1	2077	2025-12-08	3.44984894259818	HKQuantityTypeIdentifierPhysicalEffort
1	2078	2025-12-09	3.32330508474576	HKQuantityTypeIdentifierPhysicalEffort
1	2079	2025-12-10	3.63285714285714	HKQuantityTypeIdentifierPhysicalEffort
1	2080	2025-12-11	3.6444976076555	HKQuantityTypeIdentifierPhysicalEffort
1	2081	2025-12-12	3.53451957295373	HKQuantityTypeIdentifierPhysicalEffort
1	2082	2025-12-14	3.54472049689441	HKQuantityTypeIdentifierPhysicalEffort
1	2083	2025-12-15	3.6	HKQuantityTypeIdentifierPhysicalEffort
1	2084	2025-12-16	3.43691275167785	HKQuantityTypeIdentifierPhysicalEffort
1	2085	2025-12-17	3.54020618556701	HKQuantityTypeIdentifierPhysicalEffort
1	2086	2025-12-18	3.88431372549019	HKQuantityTypeIdentifierPhysicalEffort
1	2087	2025-12-19	3.4045	HKQuantityTypeIdentifierPhysicalEffort
1	2088	2025-12-20	3.56402877697841	HKQuantityTypeIdentifierPhysicalEffort
1	2089	2025-12-21	3.85079365079365	HKQuantityTypeIdentifierPhysicalEffort
1	2090	2025-12-22	3.6551948051948	HKQuantityTypeIdentifierPhysicalEffort
1	2091	2025-12-23	3.43840579710144	HKQuantityTypeIdentifierPhysicalEffort
1	2092	2025-12-25	3.30486486486486	HKQuantityTypeIdentifierPhysicalEffort
1	2093	2025-12-26	3.48333333333333	HKQuantityTypeIdentifierPhysicalEffort
1	2094	2025-12-27	3.44166666666666	HKQuantityTypeIdentifierPhysicalEffort
1	2095	2025-12-28	3.25590062111801	HKQuantityTypeIdentifierPhysicalEffort
1	2096	2025-12-29	3.54615384615384	HKQuantityTypeIdentifierPhysicalEffort
1	2097	2025-12-30	3.47945205479452	HKQuantityTypeIdentifierPhysicalEffort
1	2098	2025-12-31	3.77529411764705	HKQuantityTypeIdentifierPhysicalEffort
1	2099	2026-01-01	3.63618421052631	HKQuantityTypeIdentifierPhysicalEffort
1	2100	2026-01-02	3.54166666666666	HKQuantityTypeIdentifierPhysicalEffort
1	2101	2026-01-05	3.34605263157894	HKQuantityTypeIdentifierPhysicalEffort
1	2102	2026-01-06	3.64615384615384	HKQuantityTypeIdentifierPhysicalEffort
1	2103	2026-01-07	4.26984536082474	HKQuantityTypeIdentifierPhysicalEffort
1	2104	2026-01-09	3.51403508771929	HKQuantityTypeIdentifierPhysicalEffort
1	2105	2026-01-11	3.25172413793103	HKQuantityTypeIdentifierPhysicalEffort
1	2106	2026-01-12	4.05444015444015	HKQuantityTypeIdentifierPhysicalEffort
1	2107	2026-01-13	3.96302521008403	HKQuantityTypeIdentifierPhysicalEffort
1	2108	2026-01-14	3.74016853932584	HKQuantityTypeIdentifierPhysicalEffort
1	2109	2026-01-15	3.82044609665427	HKQuantityTypeIdentifierPhysicalEffort
1	2110	2026-01-16	3.87152173913043	HKQuantityTypeIdentifierPhysicalEffort
1	2111	2026-01-17	3.13125	HKQuantityTypeIdentifierPhysicalEffort
1	2112	2026-01-18	3.11132075471698	HKQuantityTypeIdentifierPhysicalEffort
1	2113	2026-01-19	3.44978540772532	HKQuantityTypeIdentifierPhysicalEffort
1	2114	2026-01-20	3.90142348754448	HKQuantityTypeIdentifierPhysicalEffort
1	2115	2026-01-21	1.1	HKQuantityTypeIdentifierPhysicalEffort
1	2116	2026-01-22	3.31943127962085	HKQuantityTypeIdentifierPhysicalEffort
1	2117	2026-01-23	3.89368131868131	HKQuantityTypeIdentifierPhysicalEffort
1	2118	2026-01-24	3.38899082568807	HKQuantityTypeIdentifierPhysicalEffort
1	2119	2026-01-25	1.1	HKQuantityTypeIdentifierPhysicalEffort
1	2120	2026-01-26	1.1	HKQuantityTypeIdentifierPhysicalEffort
1	2121	2026-01-27	3.41259259259259	HKQuantityTypeIdentifierPhysicalEffort
1	2122	2026-01-28	3.40043859649122	HKQuantityTypeIdentifierPhysicalEffort
1	2123	2026-01-30	3.46742209631728	HKQuantityTypeIdentifierPhysicalEffort
1	2124	2026-01-31	3.8140243902439	HKQuantityTypeIdentifierPhysicalEffort
1	2125	2026-02-02	3.43782051282051	HKQuantityTypeIdentifierPhysicalEffort
1	2126	2026-02-03	3.58624999999999	HKQuantityTypeIdentifierPhysicalEffort
1	2127	2026-02-04	3.40290697674418	HKQuantityTypeIdentifierPhysicalEffort
1	2128	2026-02-05	3.42272727272727	HKQuantityTypeIdentifierPhysicalEffort
1	2129	2026-02-06	3.39201520912547	HKQuantityTypeIdentifierPhysicalEffort
1	2130	2026-02-07	3.6125	HKQuantityTypeIdentifierPhysicalEffort
1	2131	2026-02-09	3.90608365019011	HKQuantityTypeIdentifierPhysicalEffort
1	2132	2026-02-10	3.93329682365826	HKQuantityTypeIdentifierPhysicalEffort
1	2133	2026-02-11	3.64631101021566	HKQuantityTypeIdentifierPhysicalEffort
1	2134	2026-02-12	3.44155251141552	HKQuantityTypeIdentifierPhysicalEffort
1	2135	2026-02-13	3.41590909090909	HKQuantityTypeIdentifierPhysicalEffort
1	2136	2026-02-14	3.7936	HKQuantityTypeIdentifierPhysicalEffort
1	2137	2026-02-15	4.1	HKQuantityTypeIdentifierPhysicalEffort
1	2138	2026-02-16	3.33504672897196	HKQuantityTypeIdentifierPhysicalEffort
1	2139	2026-02-17	3.24166666666666	HKQuantityTypeIdentifierPhysicalEffort
1	2140	2026-02-18	3.27280701754386	HKQuantityTypeIdentifierPhysicalEffort
1	2141	2026-02-19	3.24639175257731	HKQuantityTypeIdentifierPhysicalEffort
1	2142	2026-02-20	3.41087866108786	HKQuantityTypeIdentifierPhysicalEffort
1	2143	2026-02-21	3.38350515463917	HKQuantityTypeIdentifierPhysicalEffort
1	2144	2026-02-23	3.16741573033707	HKQuantityTypeIdentifierPhysicalEffort
1	2145	2026-02-24	3.20359281437125	HKQuantityTypeIdentifierPhysicalEffort
1	2146	2026-02-25	3.15367647058823	HKQuantityTypeIdentifierPhysicalEffort
1	2147	2026-02-26	3.32568306010928	HKQuantityTypeIdentifierPhysicalEffort
1	2148	2026-02-27	3.48465346534653	HKQuantityTypeIdentifierPhysicalEffort
1	2149	2026-02-28	3.31875	HKQuantityTypeIdentifierPhysicalEffort
1	2150	2026-03-01	1.6	HKQuantityTypeIdentifierPhysicalEffort
1	2151	2026-03-02	3.88384279475982	HKQuantityTypeIdentifierPhysicalEffort
1	2152	2026-03-03	3.68815789473684	HKQuantityTypeIdentifierPhysicalEffort
1	2153	2026-03-04	4.05560344827586	HKQuantityTypeIdentifierPhysicalEffort
1	2154	2026-03-05	3.39896907216494	HKQuantityTypeIdentifierPhysicalEffort
1	2155	2026-03-06	3.225	HKQuantityTypeIdentifierPhysicalEffort
1	2156	2026-03-10	3.8656	HKQuantityTypeIdentifierPhysicalEffort
1	2157	2026-03-11	3.64252873563218	HKQuantityTypeIdentifierPhysicalEffort
1	2158	2026-03-12	3.43937823834196	HKQuantityTypeIdentifierPhysicalEffort
1	2159	2026-03-13	3.35797872340425	HKQuantityTypeIdentifierPhysicalEffort
1	2160	2026-03-16	3.93063583815028	HKQuantityTypeIdentifierPhysicalEffort
1	2161	2026-03-17	4.0064	HKQuantityTypeIdentifierPhysicalEffort
1	2162	2026-03-18	4.16586345381526	HKQuantityTypeIdentifierPhysicalEffort
1	2163	2026-03-19	3.68757763975155	HKQuantityTypeIdentifierPhysicalEffort
1	2164	2026-03-20	3.63254437869822	HKQuantityTypeIdentifierPhysicalEffort
1	2165	2026-03-22	3.66666666666666	HKQuantityTypeIdentifierPhysicalEffort
1	2166	2026-03-23	3.29781420765027	HKQuantityTypeIdentifierPhysicalEffort
1	2167	2026-03-24	3.8945652173913	HKQuantityTypeIdentifierPhysicalEffort
1	2168	2026-03-25	3.95125	HKQuantityTypeIdentifierPhysicalEffort
1	2169	2026-03-26	3.32463768115942	HKQuantityTypeIdentifierPhysicalEffort
1	2170	2026-03-27	3.42135922330097	HKQuantityTypeIdentifierPhysicalEffort
1	2171	2026-03-30	4.03988603988603	HKQuantityTypeIdentifierPhysicalEffort
1	2172	2026-03-31	4.49139072847682	HKQuantityTypeIdentifierPhysicalEffort
1	2173	2026-04-01	4.09276018099547	HKQuantityTypeIdentifierPhysicalEffort
1	2174	2026-04-02	3.38571428571428	HKQuantityTypeIdentifierPhysicalEffort
1	2175	2026-04-03	3.6891304347826	HKQuantityTypeIdentifierPhysicalEffort
1	2176	2026-04-04	3.32054794520547	HKQuantityTypeIdentifierPhysicalEffort
1	2177	2026-04-05	3.44026845637583	HKQuantityTypeIdentifierPhysicalEffort
1	2178	2026-04-06	3.36086956521739	HKQuantityTypeIdentifierPhysicalEffort
1	2179	2026-04-10	3.37018348623853	HKQuantityTypeIdentifierPhysicalEffort
1	2180	2026-04-11	3.8054945054945	HKQuantityTypeIdentifierPhysicalEffort
1	2181	2026-04-12	3.76145833333333	HKQuantityTypeIdentifierPhysicalEffort
1	2182	2026-04-13	3.88583569405099	HKQuantityTypeIdentifierPhysicalEffort
1	2183	2026-04-15	4.16666666666666	HKQuantityTypeIdentifierPhysicalEffort
1	2184	2026-04-16	3.32513089005235	HKQuantityTypeIdentifierPhysicalEffort
1	2185	2026-04-17	3.44279279279279	HKQuantityTypeIdentifierPhysicalEffort
1	2186	2026-04-18	3.975625	HKQuantityTypeIdentifierPhysicalEffort
1	2187	2026-04-19	3.25931034482758	HKQuantityTypeIdentifierPhysicalEffort
1	2188	2026-04-20	3.36397849462365	HKQuantityTypeIdentifierPhysicalEffort
1	2189	2026-04-21	3.34032258064516	HKQuantityTypeIdentifierPhysicalEffort
1	2190	2026-04-22	2.92857142857142	HKQuantityTypeIdentifierPhysicalEffort
1	2191	2026-04-23	3.2147465437788	HKQuantityTypeIdentifierPhysicalEffort
1	2192	2026-04-24	3.77103825136612	HKQuantityTypeIdentifierPhysicalEffort
1	2193	2026-04-25	3.44914285714285	HKQuantityTypeIdentifierPhysicalEffort
1	2194	2026-04-26	3.40927835051546	HKQuantityTypeIdentifierPhysicalEffort
1	2195	2026-04-27	5.56206896551724	HKQuantityTypeIdentifierPhysicalEffort
1	2196	2026-04-28	3.36428571428571	HKQuantityTypeIdentifierPhysicalEffort
1	2197	2025-06-03	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2198	2025-06-10	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2199	2025-06-17	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2200	2025-06-24	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2201	2025-07-02	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2202	2025-07-09	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2203	2025-07-16	485	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2204	2025-07-30	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2205	2025-08-06	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2206	2025-08-13	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2207	2025-08-21	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2208	2025-08-28	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2209	2025-09-04	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2210	2025-09-11	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2211	2025-09-25	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2212	2025-10-24	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2213	2025-11-01	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2214	2025-11-08	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2215	2025-11-15	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2216	2025-11-29	496	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2217	2025-12-07	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2218	2025-12-14	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2219	2025-12-21	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2220	2025-12-28	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2221	2026-01-04	477	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2222	2026-01-18	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2223	2026-01-25	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2224	2026-02-01	498	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2225	2026-02-09	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2226	2026-02-16	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2227	2026-02-23	490	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2228	2026-03-02	487	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2229	2026-03-09	489	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2230	2026-03-16	485	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2231	2026-03-24	480	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2232	2026-03-31	500	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2233	2026-04-21	485	HKQuantityTypeIdentifierSixMinuteWalkTestDistance
1	2234	2025-06-01	0.405426	HKQuantityTypeIdentifierStairAscentSpeed
1	2235	2025-06-02	0.311827	HKQuantityTypeIdentifierStairAscentSpeed
1	2236	2025-06-03	0.409751166666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2237	2025-06-04	0.322199	HKQuantityTypeIdentifierStairAscentSpeed
1	2238	2025-06-06	0.420031	HKQuantityTypeIdentifierStairAscentSpeed
1	2239	2025-06-07	0.633011	HKQuantityTypeIdentifierStairAscentSpeed
1	2240	2025-06-10	0.4182674	HKQuantityTypeIdentifierStairAscentSpeed
1	2241	2025-06-11	0.271223	HKQuantityTypeIdentifierStairAscentSpeed
1	2242	2025-06-15	0.282556	HKQuantityTypeIdentifierStairAscentSpeed
1	2243	2025-06-17	0.345554818181818	HKQuantityTypeIdentifierStairAscentSpeed
1	2244	2025-06-18	0.333119666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2245	2025-06-21	0.241277	HKQuantityTypeIdentifierStairAscentSpeed
1	2246	2025-06-22	0.370426999999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2247	2025-06-23	0.309174	HKQuantityTypeIdentifierStairAscentSpeed
1	2248	2025-06-24	0.287629	HKQuantityTypeIdentifierStairAscentSpeed
1	2249	2025-06-26	0.472224	HKQuantityTypeIdentifierStairAscentSpeed
1	2250	2025-06-27	0.429094333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2251	2025-06-28	0.3766305	HKQuantityTypeIdentifierStairAscentSpeed
1	2252	2025-06-29	0.342504	HKQuantityTypeIdentifierStairAscentSpeed
1	2253	2025-06-30	0.372790499999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2254	2025-07-04	0.314373	HKQuantityTypeIdentifierStairAscentSpeed
1	2255	2025-07-06	0.275663666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2256	2025-07-07	0.33611675	HKQuantityTypeIdentifierStairAscentSpeed
1	2257	2025-07-08	0.441599	HKQuantityTypeIdentifierStairAscentSpeed
1	2258	2025-07-09	0.33748	HKQuantityTypeIdentifierStairAscentSpeed
1	2259	2025-07-11	0.304725	HKQuantityTypeIdentifierStairAscentSpeed
1	2260	2025-07-13	0.429132	HKQuantityTypeIdentifierStairAscentSpeed
1	2261	2025-07-14	0.4270885	HKQuantityTypeIdentifierStairAscentSpeed
1	2262	2025-07-20	0.291640499999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2263	2025-07-21	0.297333	HKQuantityTypeIdentifierStairAscentSpeed
1	2264	2025-07-24	0.3787985	HKQuantityTypeIdentifierStairAscentSpeed
1	2265	2025-07-25	0.257797	HKQuantityTypeIdentifierStairAscentSpeed
1	2266	2025-07-26	0.323802454545454	HKQuantityTypeIdentifierStairAscentSpeed
1	2267	2025-07-27	0.338236	HKQuantityTypeIdentifierStairAscentSpeed
1	2268	2025-07-28	0.52653975	HKQuantityTypeIdentifierStairAscentSpeed
1	2269	2025-07-29	0.295005666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2270	2025-07-30	0.367046	HKQuantityTypeIdentifierStairAscentSpeed
1	2271	2025-07-31	0.3785045	HKQuantityTypeIdentifierStairAscentSpeed
1	2272	2025-08-02	0.4680995	HKQuantityTypeIdentifierStairAscentSpeed
1	2273	2025-08-03	0.327718	HKQuantityTypeIdentifierStairAscentSpeed
1	2274	2025-08-04	0.394681	HKQuantityTypeIdentifierStairAscentSpeed
1	2275	2025-08-05	0.30084975	HKQuantityTypeIdentifierStairAscentSpeed
1	2276	2025-08-07	0.285319	HKQuantityTypeIdentifierStairAscentSpeed
1	2277	2025-08-08	0.4750875	HKQuantityTypeIdentifierStairAscentSpeed
1	2278	2025-08-09	0.331942	HKQuantityTypeIdentifierStairAscentSpeed
1	2279	2025-08-10	0.32492	HKQuantityTypeIdentifierStairAscentSpeed
1	2280	2025-08-11	0.316729666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2281	2025-08-12	0.371392333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2282	2025-08-13	0.591801	HKQuantityTypeIdentifierStairAscentSpeed
1	2283	2025-08-14	0.305564	HKQuantityTypeIdentifierStairAscentSpeed
1	2284	2025-08-15	0.21209	HKQuantityTypeIdentifierStairAscentSpeed
1	2285	2025-08-16	0.3135198	HKQuantityTypeIdentifierStairAscentSpeed
1	2286	2025-08-19	0.3410666	HKQuantityTypeIdentifierStairAscentSpeed
1	2287	2025-08-20	0.4284755	HKQuantityTypeIdentifierStairAscentSpeed
1	2288	2025-08-21	0.371623	HKQuantityTypeIdentifierStairAscentSpeed
1	2289	2025-08-22	0.230967	HKQuantityTypeIdentifierStairAscentSpeed
1	2290	2025-08-23	0.3380842	HKQuantityTypeIdentifierStairAscentSpeed
1	2291	2025-08-24	0.340640222222222	HKQuantityTypeIdentifierStairAscentSpeed
1	2292	2025-08-26	0.4414328	HKQuantityTypeIdentifierStairAscentSpeed
1	2293	2025-08-27	0.4044949	HKQuantityTypeIdentifierStairAscentSpeed
1	2294	2025-08-28	0.3675245	HKQuantityTypeIdentifierStairAscentSpeed
1	2295	2025-08-29	0.381997	HKQuantityTypeIdentifierStairAscentSpeed
1	2296	2025-08-30	0.337567411764705	HKQuantityTypeIdentifierStairAscentSpeed
1	2297	2025-09-01	0.468640666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2298	2025-09-03	0.526546	HKQuantityTypeIdentifierStairAscentSpeed
1	2299	2025-09-05	0.395095333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2300	2025-09-06	0.313412333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2301	2025-09-07	0.407319666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2302	2025-09-08	0.302199	HKQuantityTypeIdentifierStairAscentSpeed
1	2303	2025-09-09	0.396917	HKQuantityTypeIdentifierStairAscentSpeed
1	2304	2025-09-10	0.40379	HKQuantityTypeIdentifierStairAscentSpeed
1	2305	2025-09-11	0.290151333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2306	2025-09-12	0.259385999999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2307	2025-09-14	0.468114666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2308	2025-09-15	0.3791955	HKQuantityTypeIdentifierStairAscentSpeed
1	2309	2025-09-16	0.513614	HKQuantityTypeIdentifierStairAscentSpeed
1	2310	2025-09-17	0.43515075	HKQuantityTypeIdentifierStairAscentSpeed
1	2311	2025-09-19	0.30919025	HKQuantityTypeIdentifierStairAscentSpeed
1	2312	2025-09-20	0.343328142857142	HKQuantityTypeIdentifierStairAscentSpeed
1	2313	2025-09-21	0.3265785	HKQuantityTypeIdentifierStairAscentSpeed
1	2314	2025-09-22	0.315137	HKQuantityTypeIdentifierStairAscentSpeed
1	2315	2025-09-23	0.3183645	HKQuantityTypeIdentifierStairAscentSpeed
1	2316	2025-09-24	0.28823	HKQuantityTypeIdentifierStairAscentSpeed
1	2317	2025-09-26	0.3228847	HKQuantityTypeIdentifierStairAscentSpeed
1	2318	2025-09-27	0.416311333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2319	2025-09-28	0.2890435	HKQuantityTypeIdentifierStairAscentSpeed
1	2320	2025-09-29	0.343057799999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2321	2025-09-30	0.3536605	HKQuantityTypeIdentifierStairAscentSpeed
1	2322	2025-10-01	0.364772599999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2323	2025-10-03	0.32241	HKQuantityTypeIdentifierStairAscentSpeed
1	2324	2025-10-04	0.294658	HKQuantityTypeIdentifierStairAscentSpeed
1	2325	2025-10-05	0.255681	HKQuantityTypeIdentifierStairAscentSpeed
1	2326	2025-10-06	0.299076	HKQuantityTypeIdentifierStairAscentSpeed
1	2327	2025-10-07	0.311767	HKQuantityTypeIdentifierStairAscentSpeed
1	2328	2025-10-09	0.437257666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2329	2025-10-10	0.243883	HKQuantityTypeIdentifierStairAscentSpeed
1	2330	2025-10-11	0.28991	HKQuantityTypeIdentifierStairAscentSpeed
1	2331	2025-10-15	0.452043	HKQuantityTypeIdentifierStairAscentSpeed
1	2332	2025-10-16	0.341278	HKQuantityTypeIdentifierStairAscentSpeed
1	2333	2025-10-18	0.340663	HKQuantityTypeIdentifierStairAscentSpeed
1	2334	2025-10-19	0.289314	HKQuantityTypeIdentifierStairAscentSpeed
1	2335	2025-10-20	0.277261	HKQuantityTypeIdentifierStairAscentSpeed
1	2336	2025-10-22	0.3108635	HKQuantityTypeIdentifierStairAscentSpeed
1	2337	2025-10-23	0.243275499999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2338	2025-10-25	0.459477	HKQuantityTypeIdentifierStairAscentSpeed
1	2339	2025-10-26	0.325942	HKQuantityTypeIdentifierStairAscentSpeed
1	2340	2025-10-27	0.263332	HKQuantityTypeIdentifierStairAscentSpeed
1	2341	2025-10-28	0.253463	HKQuantityTypeIdentifierStairAscentSpeed
1	2342	2025-11-02	0.282778	HKQuantityTypeIdentifierStairAscentSpeed
1	2343	2025-11-05	0.3268035	HKQuantityTypeIdentifierStairAscentSpeed
1	2344	2025-11-06	0.351159999999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2345	2025-11-07	0.287667	HKQuantityTypeIdentifierStairAscentSpeed
1	2346	2025-11-10	0.304524333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2347	2025-11-11	0.357159	HKQuantityTypeIdentifierStairAscentSpeed
1	2348	2025-11-13	0.211448	HKQuantityTypeIdentifierStairAscentSpeed
1	2349	2025-11-16	0.298102	HKQuantityTypeIdentifierStairAscentSpeed
1	2350	2025-11-17	0.341923	HKQuantityTypeIdentifierStairAscentSpeed
1	2351	2025-11-19	0.32575	HKQuantityTypeIdentifierStairAscentSpeed
1	2352	2025-11-21	0.299137	HKQuantityTypeIdentifierStairAscentSpeed
1	2353	2025-11-22	0.496838	HKQuantityTypeIdentifierStairAscentSpeed
1	2354	2025-11-23	0.257307	HKQuantityTypeIdentifierStairAscentSpeed
1	2355	2025-11-24	0.313784	HKQuantityTypeIdentifierStairAscentSpeed
1	2356	2025-11-25	0.51771	HKQuantityTypeIdentifierStairAscentSpeed
1	2357	2025-11-26	0.25311	HKQuantityTypeIdentifierStairAscentSpeed
1	2358	2025-11-27	0.328042	HKQuantityTypeIdentifierStairAscentSpeed
1	2359	2025-11-28	0.260328499999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2360	2025-11-29	0.271032333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2361	2025-11-30	0.27493	HKQuantityTypeIdentifierStairAscentSpeed
1	2362	2025-12-01	0.23807875	HKQuantityTypeIdentifierStairAscentSpeed
1	2363	2025-12-03	0.20462	HKQuantityTypeIdentifierStairAscentSpeed
1	2364	2025-12-04	0.256675	HKQuantityTypeIdentifierStairAscentSpeed
1	2365	2025-12-05	0.316167	HKQuantityTypeIdentifierStairAscentSpeed
1	2366	2025-12-06	0.367346	HKQuantityTypeIdentifierStairAscentSpeed
1	2367	2025-12-07	0.273975666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2368	2025-12-08	0.429016333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2369	2025-12-09	0.3526014	HKQuantityTypeIdentifierStairAscentSpeed
1	2370	2025-12-10	0.416087	HKQuantityTypeIdentifierStairAscentSpeed
1	2371	2025-12-11	0.34762	HKQuantityTypeIdentifierStairAscentSpeed
1	2372	2025-12-12	0.302591999999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2373	2025-12-14	0.347205	HKQuantityTypeIdentifierStairAscentSpeed
1	2374	2025-12-15	0.2502845	HKQuantityTypeIdentifierStairAscentSpeed
1	2375	2025-12-17	0.304787	HKQuantityTypeIdentifierStairAscentSpeed
1	2376	2025-12-18	0.247084	HKQuantityTypeIdentifierStairAscentSpeed
1	2377	2025-12-19	0.3420345	HKQuantityTypeIdentifierStairAscentSpeed
1	2378	2025-12-20	0.305751666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2379	2025-12-22	0.4786715	HKQuantityTypeIdentifierStairAscentSpeed
1	2380	2025-12-23	0.308816999999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2381	2025-12-25	0.3128485	HKQuantityTypeIdentifierStairAscentSpeed
1	2382	2025-12-26	0.309952	HKQuantityTypeIdentifierStairAscentSpeed
1	2383	2025-12-27	0.2940435	HKQuantityTypeIdentifierStairAscentSpeed
1	2384	2025-12-28	0.30342	HKQuantityTypeIdentifierStairAscentSpeed
1	2385	2025-12-29	0.327301	HKQuantityTypeIdentifierStairAscentSpeed
1	2386	2025-12-30	0.301199	HKQuantityTypeIdentifierStairAscentSpeed
1	2387	2025-12-31	0.3051545	HKQuantityTypeIdentifierStairAscentSpeed
1	2388	2026-01-01	0.3679534	HKQuantityTypeIdentifierStairAscentSpeed
1	2389	2026-01-06	0.396328	HKQuantityTypeIdentifierStairAscentSpeed
1	2390	2026-01-07	0.366042	HKQuantityTypeIdentifierStairAscentSpeed
1	2391	2026-01-09	0.271035	HKQuantityTypeIdentifierStairAscentSpeed
1	2392	2026-01-12	0.359546666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2393	2026-01-13	0.490185	HKQuantityTypeIdentifierStairAscentSpeed
1	2394	2026-01-14	0.490136	HKQuantityTypeIdentifierStairAscentSpeed
1	2395	2026-01-15	0.217663	HKQuantityTypeIdentifierStairAscentSpeed
1	2396	2026-01-16	0.37833475	HKQuantityTypeIdentifierStairAscentSpeed
1	2397	2026-01-19	0.212539	HKQuantityTypeIdentifierStairAscentSpeed
1	2398	2026-01-20	0.437479	HKQuantityTypeIdentifierStairAscentSpeed
1	2399	2026-01-22	0.378845	HKQuantityTypeIdentifierStairAscentSpeed
1	2400	2026-01-23	0.291180333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2401	2026-01-24	0.29461	HKQuantityTypeIdentifierStairAscentSpeed
1	2402	2026-01-27	0.281009333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2403	2026-01-28	0.378884333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2404	2026-01-30	0.287446	HKQuantityTypeIdentifierStairAscentSpeed
1	2405	2026-01-31	0.378053333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2406	2026-02-02	0.229499	HKQuantityTypeIdentifierStairAscentSpeed
1	2407	2026-02-03	0.318504	HKQuantityTypeIdentifierStairAscentSpeed
1	2408	2026-02-04	0.330156	HKQuantityTypeIdentifierStairAscentSpeed
1	2409	2026-02-05	0.313505	HKQuantityTypeIdentifierStairAscentSpeed
1	2410	2026-02-06	0.294095	HKQuantityTypeIdentifierStairAscentSpeed
1	2411	2026-02-07	0.346492	HKQuantityTypeIdentifierStairAscentSpeed
1	2412	2026-02-09	0.2822194	HKQuantityTypeIdentifierStairAscentSpeed
1	2413	2026-02-10	0.298570857142857	HKQuantityTypeIdentifierStairAscentSpeed
1	2414	2026-02-11	0.3440614	HKQuantityTypeIdentifierStairAscentSpeed
1	2415	2026-02-12	0.36882	HKQuantityTypeIdentifierStairAscentSpeed
1	2416	2026-02-14	0.493665	HKQuantityTypeIdentifierStairAscentSpeed
1	2417	2026-02-15	0.300714833333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2418	2026-02-16	0.265714	HKQuantityTypeIdentifierStairAscentSpeed
1	2419	2026-02-17	0.280658	HKQuantityTypeIdentifierStairAscentSpeed
1	2420	2026-02-19	0.3075415	HKQuantityTypeIdentifierStairAscentSpeed
1	2421	2026-02-20	0.2725284	HKQuantityTypeIdentifierStairAscentSpeed
1	2422	2026-02-21	0.310708	HKQuantityTypeIdentifierStairAscentSpeed
1	2423	2026-02-23	0.256718666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2424	2026-02-24	0.2396595	HKQuantityTypeIdentifierStairAscentSpeed
1	2425	2026-02-26	0.30543375	HKQuantityTypeIdentifierStairAscentSpeed
1	2426	2026-02-27	0.387297666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2427	2026-02-28	0.300069	HKQuantityTypeIdentifierStairAscentSpeed
1	2428	2026-03-02	0.439255	HKQuantityTypeIdentifierStairAscentSpeed
1	2429	2026-03-04	0.363958333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2430	2026-03-05	0.222071499999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2431	2026-03-06	0.280491	HKQuantityTypeIdentifierStairAscentSpeed
1	2432	2026-03-10	0.238586	HKQuantityTypeIdentifierStairAscentSpeed
1	2433	2026-03-11	0.374023	HKQuantityTypeIdentifierStairAscentSpeed
1	2434	2026-03-12	0.269233	HKQuantityTypeIdentifierStairAscentSpeed
1	2435	2026-03-13	0.332385	HKQuantityTypeIdentifierStairAscentSpeed
1	2436	2026-03-16	0.264345	HKQuantityTypeIdentifierStairAscentSpeed
1	2437	2026-03-17	0.2329815	HKQuantityTypeIdentifierStairAscentSpeed
1	2438	2026-03-18	0.383993166666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2439	2026-03-19	0.288991	HKQuantityTypeIdentifierStairAscentSpeed
1	2440	2026-03-20	0.333207	HKQuantityTypeIdentifierStairAscentSpeed
1	2441	2026-03-22	0.325285	HKQuantityTypeIdentifierStairAscentSpeed
1	2442	2026-03-24	0.4524715	HKQuantityTypeIdentifierStairAscentSpeed
1	2443	2026-03-25	0.431543666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2444	2026-03-26	0.3079665	HKQuantityTypeIdentifierStairAscentSpeed
1	2445	2026-03-27	0.271374	HKQuantityTypeIdentifierStairAscentSpeed
1	2446	2026-03-30	0.305849666666666	HKQuantityTypeIdentifierStairAscentSpeed
1	2447	2026-03-31	0.3309918	HKQuantityTypeIdentifierStairAscentSpeed
1	2448	2026-04-01	0.286415	HKQuantityTypeIdentifierStairAscentSpeed
1	2449	2026-04-02	0.301862	HKQuantityTypeIdentifierStairAscentSpeed
1	2450	2026-04-03	0.365951	HKQuantityTypeIdentifierStairAscentSpeed
1	2451	2026-04-04	0.278793	HKQuantityTypeIdentifierStairAscentSpeed
1	2452	2026-04-05	0.270096	HKQuantityTypeIdentifierStairAscentSpeed
1	2453	2026-04-10	0.300489	HKQuantityTypeIdentifierStairAscentSpeed
1	2454	2026-04-11	0.3458985	HKQuantityTypeIdentifierStairAscentSpeed
1	2455	2026-04-13	0.3114825	HKQuantityTypeIdentifierStairAscentSpeed
1	2456	2026-04-15	0.296072	HKQuantityTypeIdentifierStairAscentSpeed
1	2457	2026-04-16	0.375222	HKQuantityTypeIdentifierStairAscentSpeed
1	2458	2026-04-17	0.306378999999999	HKQuantityTypeIdentifierStairAscentSpeed
1	2459	2026-04-18	0.31050175	HKQuantityTypeIdentifierStairAscentSpeed
1	2460	2026-04-19	0.400157	HKQuantityTypeIdentifierStairAscentSpeed
1	2461	2026-04-21	0.317139	HKQuantityTypeIdentifierStairAscentSpeed
1	2462	2026-04-22	0.297124	HKQuantityTypeIdentifierStairAscentSpeed
1	2463	2026-04-23	0.342752	HKQuantityTypeIdentifierStairAscentSpeed
1	2464	2026-04-24	0.301810833333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2465	2026-04-25	0.48129	HKQuantityTypeIdentifierStairAscentSpeed
1	2466	2026-04-26	0.352791333333333	HKQuantityTypeIdentifierStairAscentSpeed
1	2467	2026-04-28	0.3124	HKQuantityTypeIdentifierStairAscentSpeed
1	2468	2025-06-02	0.20142	HKQuantityTypeIdentifierStairDescentSpeed
1	2469	2025-06-03	0.414900999999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2470	2025-06-04	0.4782185	HKQuantityTypeIdentifierStairDescentSpeed
1	2471	2025-06-06	0.373893	HKQuantityTypeIdentifierStairDescentSpeed
1	2472	2025-06-07	0.330193666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2473	2025-06-08	0.409346	HKQuantityTypeIdentifierStairDescentSpeed
1	2474	2025-06-10	0.523942399999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2475	2025-06-11	0.447777	HKQuantityTypeIdentifierStairDescentSpeed
1	2476	2025-06-13	0.381288	HKQuantityTypeIdentifierStairDescentSpeed
1	2477	2025-06-15	0.264314	HKQuantityTypeIdentifierStairDescentSpeed
1	2478	2025-06-16	0.2878745	HKQuantityTypeIdentifierStairDescentSpeed
1	2479	2025-06-17	0.391272105263157	HKQuantityTypeIdentifierStairDescentSpeed
1	2480	2025-06-18	0.402652	HKQuantityTypeIdentifierStairDescentSpeed
1	2481	2025-06-19	0.329783	HKQuantityTypeIdentifierStairDescentSpeed
1	2482	2025-06-22	0.658258999999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2483	2025-06-23	0.4440745	HKQuantityTypeIdentifierStairDescentSpeed
1	2484	2025-06-26	0.376885	HKQuantityTypeIdentifierStairDescentSpeed
1	2485	2025-06-28	0.5035404	HKQuantityTypeIdentifierStairDescentSpeed
1	2486	2025-06-30	0.367413666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2487	2025-07-06	0.3171665	HKQuantityTypeIdentifierStairDescentSpeed
1	2488	2025-07-07	0.492307	HKQuantityTypeIdentifierStairDescentSpeed
1	2489	2025-07-08	0.489791	HKQuantityTypeIdentifierStairDescentSpeed
1	2490	2025-07-13	0.40916225	HKQuantityTypeIdentifierStairDescentSpeed
1	2491	2025-07-14	0.38723225	HKQuantityTypeIdentifierStairDescentSpeed
1	2492	2025-07-15	0.566599	HKQuantityTypeIdentifierStairDescentSpeed
1	2493	2025-07-18	0.361442	HKQuantityTypeIdentifierStairDescentSpeed
1	2494	2025-07-20	0.447253	HKQuantityTypeIdentifierStairDescentSpeed
1	2495	2025-07-21	0.232387999999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2496	2025-07-24	0.503030166666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2497	2025-07-25	0.296606666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2498	2025-07-26	0.346329846153846	HKQuantityTypeIdentifierStairDescentSpeed
1	2499	2025-07-27	0.363081	HKQuantityTypeIdentifierStairDescentSpeed
1	2500	2025-07-28	0.416614333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2501	2025-07-29	0.2778894	HKQuantityTypeIdentifierStairDescentSpeed
1	2502	2025-07-30	0.543054571428571	HKQuantityTypeIdentifierStairDescentSpeed
1	2503	2025-07-31	0.284942374999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2504	2025-08-02	0.4984895	HKQuantityTypeIdentifierStairDescentSpeed
1	2505	2025-08-03	0.53661	HKQuantityTypeIdentifierStairDescentSpeed
1	2506	2025-08-04	0.538819333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2507	2025-08-05	0.315767928571428	HKQuantityTypeIdentifierStairDescentSpeed
1	2508	2025-08-07	0.48195	HKQuantityTypeIdentifierStairDescentSpeed
1	2509	2025-08-08	0.3786675	HKQuantityTypeIdentifierStairDescentSpeed
1	2510	2025-08-09	0.5035725	HKQuantityTypeIdentifierStairDescentSpeed
1	2511	2025-08-10	0.414213	HKQuantityTypeIdentifierStairDescentSpeed
1	2512	2025-08-11	0.3885856	HKQuantityTypeIdentifierStairDescentSpeed
1	2513	2025-08-12	0.37338	HKQuantityTypeIdentifierStairDescentSpeed
1	2514	2025-08-13	0.465615666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2515	2025-08-14	0.4837525	HKQuantityTypeIdentifierStairDescentSpeed
1	2516	2025-08-15	0.36876725	HKQuantityTypeIdentifierStairDescentSpeed
1	2517	2025-08-16	0.440560625	HKQuantityTypeIdentifierStairDescentSpeed
1	2518	2025-08-18	0.534069	HKQuantityTypeIdentifierStairDescentSpeed
1	2519	2025-08-19	0.524497888888888	HKQuantityTypeIdentifierStairDescentSpeed
1	2520	2025-08-20	0.52955775	HKQuantityTypeIdentifierStairDescentSpeed
1	2521	2025-08-22	0.428691999999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2522	2025-08-23	0.508143285714285	HKQuantityTypeIdentifierStairDescentSpeed
1	2523	2025-08-24	0.4621885	HKQuantityTypeIdentifierStairDescentSpeed
1	2524	2025-08-25	0.444221	HKQuantityTypeIdentifierStairDescentSpeed
1	2525	2025-08-26	0.4724468	HKQuantityTypeIdentifierStairDescentSpeed
1	2526	2025-08-27	0.446222142857142	HKQuantityTypeIdentifierStairDescentSpeed
1	2527	2025-08-28	0.3869874	HKQuantityTypeIdentifierStairDescentSpeed
1	2528	2025-08-29	0.476592	HKQuantityTypeIdentifierStairDescentSpeed
1	2529	2025-08-30	0.306067769230769	HKQuantityTypeIdentifierStairDescentSpeed
1	2530	2025-08-31	0.454611	HKQuantityTypeIdentifierStairDescentSpeed
1	2531	2025-09-01	0.42389475	HKQuantityTypeIdentifierStairDescentSpeed
1	2532	2025-09-03	0.422655	HKQuantityTypeIdentifierStairDescentSpeed
1	2533	2025-09-05	0.364	HKQuantityTypeIdentifierStairDescentSpeed
1	2534	2025-09-06	0.335830666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2535	2025-09-07	0.2717195	HKQuantityTypeIdentifierStairDescentSpeed
1	2536	2025-09-08	0.343055285714285	HKQuantityTypeIdentifierStairDescentSpeed
1	2537	2025-09-09	0.661318	HKQuantityTypeIdentifierStairDescentSpeed
1	2538	2025-09-10	0.480911272727272	HKQuantityTypeIdentifierStairDescentSpeed
1	2539	2025-09-11	0.639217	HKQuantityTypeIdentifierStairDescentSpeed
1	2540	2025-09-12	0.3310075	HKQuantityTypeIdentifierStairDescentSpeed
1	2541	2025-09-14	0.546140666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2542	2025-09-16	0.525418666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2543	2025-09-17	0.4429144	HKQuantityTypeIdentifierStairDescentSpeed
1	2544	2025-09-19	0.313640999999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2545	2025-09-21	0.350834	HKQuantityTypeIdentifierStairDescentSpeed
1	2546	2025-09-22	0.294603666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2547	2025-09-23	0.487527699999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2548	2025-09-25	0.437041	HKQuantityTypeIdentifierStairDescentSpeed
1	2549	2025-09-26	0.2606215	HKQuantityTypeIdentifierStairDescentSpeed
1	2550	2025-09-27	0.370102	HKQuantityTypeIdentifierStairDescentSpeed
1	2551	2025-09-28	0.272106199999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2552	2025-09-29	0.371569333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2553	2025-09-30	0.599672333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2554	2025-10-01	0.589191199999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2555	2025-10-03	0.463184	HKQuantityTypeIdentifierStairDescentSpeed
1	2556	2025-10-04	0.330174666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2557	2025-10-05	0.470674	HKQuantityTypeIdentifierStairDescentSpeed
1	2558	2025-10-07	0.595814	HKQuantityTypeIdentifierStairDescentSpeed
1	2559	2025-10-08	0.32342	HKQuantityTypeIdentifierStairDescentSpeed
1	2560	2025-10-09	0.46269925	HKQuantityTypeIdentifierStairDescentSpeed
1	2561	2025-10-10	0.634966	HKQuantityTypeIdentifierStairDescentSpeed
1	2562	2025-10-12	0.48841	HKQuantityTypeIdentifierStairDescentSpeed
1	2563	2025-10-15	0.439999	HKQuantityTypeIdentifierStairDescentSpeed
1	2564	2025-10-16	0.549048	HKQuantityTypeIdentifierStairDescentSpeed
1	2565	2025-10-19	0.277269	HKQuantityTypeIdentifierStairDescentSpeed
1	2566	2025-10-20	0.552278	HKQuantityTypeIdentifierStairDescentSpeed
1	2567	2025-10-21	0.41677	HKQuantityTypeIdentifierStairDescentSpeed
1	2568	2025-10-22	0.321125714285714	HKQuantityTypeIdentifierStairDescentSpeed
1	2569	2025-10-24	0.327091	HKQuantityTypeIdentifierStairDescentSpeed
1	2570	2025-10-25	0.338696	HKQuantityTypeIdentifierStairDescentSpeed
1	2571	2025-10-26	0.3491425	HKQuantityTypeIdentifierStairDescentSpeed
1	2572	2025-10-27	0.30779225	HKQuantityTypeIdentifierStairDescentSpeed
1	2573	2025-10-29	0.338038	HKQuantityTypeIdentifierStairDescentSpeed
1	2574	2025-10-31	0.3604815	HKQuantityTypeIdentifierStairDescentSpeed
1	2575	2025-11-02	0.4622325	HKQuantityTypeIdentifierStairDescentSpeed
1	2576	2025-11-03	0.408333	HKQuantityTypeIdentifierStairDescentSpeed
1	2577	2025-11-05	0.4510965	HKQuantityTypeIdentifierStairDescentSpeed
1	2578	2025-11-06	0.569291	HKQuantityTypeIdentifierStairDescentSpeed
1	2579	2025-11-07	0.320301	HKQuantityTypeIdentifierStairDescentSpeed
1	2580	2025-11-09	0.205396	HKQuantityTypeIdentifierStairDescentSpeed
1	2581	2025-11-10	0.34876	HKQuantityTypeIdentifierStairDescentSpeed
1	2582	2025-11-11	0.412408	HKQuantityTypeIdentifierStairDescentSpeed
1	2583	2025-11-12	0.414188	HKQuantityTypeIdentifierStairDescentSpeed
1	2584	2025-11-16	0.371292	HKQuantityTypeIdentifierStairDescentSpeed
1	2585	2025-11-18	0.530864	HKQuantityTypeIdentifierStairDescentSpeed
1	2586	2025-11-19	0.3755095	HKQuantityTypeIdentifierStairDescentSpeed
1	2587	2025-11-21	0.448721	HKQuantityTypeIdentifierStairDescentSpeed
1	2588	2025-11-22	0.540641	HKQuantityTypeIdentifierStairDescentSpeed
1	2589	2025-11-23	0.2846808	HKQuantityTypeIdentifierStairDescentSpeed
1	2590	2025-11-24	0.497324	HKQuantityTypeIdentifierStairDescentSpeed
1	2591	2025-11-25	0.503722	HKQuantityTypeIdentifierStairDescentSpeed
1	2592	2025-11-26	0.435102	HKQuantityTypeIdentifierStairDescentSpeed
1	2593	2025-11-28	0.435209	HKQuantityTypeIdentifierStairDescentSpeed
1	2594	2025-11-29	0.518275	HKQuantityTypeIdentifierStairDescentSpeed
1	2595	2025-11-30	0.461603	HKQuantityTypeIdentifierStairDescentSpeed
1	2596	2025-12-01	0.352834	HKQuantityTypeIdentifierStairDescentSpeed
1	2597	2025-12-02	0.5228	HKQuantityTypeIdentifierStairDescentSpeed
1	2598	2025-12-04	0.321314333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2599	2025-12-05	0.493607	HKQuantityTypeIdentifierStairDescentSpeed
1	2600	2025-12-06	0.5693035	HKQuantityTypeIdentifierStairDescentSpeed
1	2601	2025-12-07	0.296562	HKQuantityTypeIdentifierStairDescentSpeed
1	2602	2025-12-08	0.415476	HKQuantityTypeIdentifierStairDescentSpeed
1	2603	2025-12-09	0.49411	HKQuantityTypeIdentifierStairDescentSpeed
1	2604	2025-12-10	0.32552025	HKQuantityTypeIdentifierStairDescentSpeed
1	2605	2025-12-11	0.310543	HKQuantityTypeIdentifierStairDescentSpeed
1	2606	2025-12-12	0.4149864	HKQuantityTypeIdentifierStairDescentSpeed
1	2607	2025-12-14	0.3118315	HKQuantityTypeIdentifierStairDescentSpeed
1	2608	2025-12-15	0.35377	HKQuantityTypeIdentifierStairDescentSpeed
1	2609	2025-12-16	0.376231333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2610	2025-12-17	0.345489666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2611	2025-12-18	0.33905125	HKQuantityTypeIdentifierStairDescentSpeed
1	2612	2025-12-19	0.420518	HKQuantityTypeIdentifierStairDescentSpeed
1	2613	2025-12-20	0.384749333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2614	2025-12-21	0.4469795	HKQuantityTypeIdentifierStairDescentSpeed
1	2615	2025-12-22	0.302391	HKQuantityTypeIdentifierStairDescentSpeed
1	2616	2025-12-23	0.347894	HKQuantityTypeIdentifierStairDescentSpeed
1	2617	2025-12-25	0.463412333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2618	2025-12-26	0.387246	HKQuantityTypeIdentifierStairDescentSpeed
1	2619	2025-12-27	0.336931	HKQuantityTypeIdentifierStairDescentSpeed
1	2620	2025-12-30	0.501474	HKQuantityTypeIdentifierStairDescentSpeed
1	2621	2025-12-31	0.4279555	HKQuantityTypeIdentifierStairDescentSpeed
1	2622	2026-01-01	0.510197	HKQuantityTypeIdentifierStairDescentSpeed
1	2623	2026-01-02	0.485569	HKQuantityTypeIdentifierStairDescentSpeed
1	2624	2026-01-07	0.4091575	HKQuantityTypeIdentifierStairDescentSpeed
1	2625	2026-01-11	0.26154	HKQuantityTypeIdentifierStairDescentSpeed
1	2626	2026-01-12	0.3206745	HKQuantityTypeIdentifierStairDescentSpeed
1	2627	2026-01-13	0.411502	HKQuantityTypeIdentifierStairDescentSpeed
1	2628	2026-01-14	0.509622666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2629	2026-01-15	0.36053675	HKQuantityTypeIdentifierStairDescentSpeed
1	2630	2026-01-16	0.27784175	HKQuantityTypeIdentifierStairDescentSpeed
1	2631	2026-01-19	0.536282	HKQuantityTypeIdentifierStairDescentSpeed
1	2632	2026-01-20	0.556053	HKQuantityTypeIdentifierStairDescentSpeed
1	2633	2026-01-22	0.370925	HKQuantityTypeIdentifierStairDescentSpeed
1	2634	2026-01-23	0.242395	HKQuantityTypeIdentifierStairDescentSpeed
1	2635	2026-01-24	0.347907666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2636	2026-01-27	0.393904	HKQuantityTypeIdentifierStairDescentSpeed
1	2637	2026-01-28	0.259992	HKQuantityTypeIdentifierStairDescentSpeed
1	2638	2026-01-30	0.3641225	HKQuantityTypeIdentifierStairDescentSpeed
1	2639	2026-01-31	0.4132855	HKQuantityTypeIdentifierStairDescentSpeed
1	2640	2026-02-02	0.52805	HKQuantityTypeIdentifierStairDescentSpeed
1	2641	2026-02-03	0.454902	HKQuantityTypeIdentifierStairDescentSpeed
1	2642	2026-02-04	0.339951	HKQuantityTypeIdentifierStairDescentSpeed
1	2643	2026-02-05	0.274764499999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2644	2026-02-06	0.3868405	HKQuantityTypeIdentifierStairDescentSpeed
1	2645	2026-02-09	0.340910333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2646	2026-02-10	0.290669	HKQuantityTypeIdentifierStairDescentSpeed
1	2647	2026-02-11	0.314162166666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2648	2026-02-12	0.403315	HKQuantityTypeIdentifierStairDescentSpeed
1	2649	2026-02-13	0.371733	HKQuantityTypeIdentifierStairDescentSpeed
1	2650	2026-02-14	0.378118	HKQuantityTypeIdentifierStairDescentSpeed
1	2651	2026-02-15	0.424596285714285	HKQuantityTypeIdentifierStairDescentSpeed
1	2652	2026-02-16	0.398035	HKQuantityTypeIdentifierStairDescentSpeed
1	2653	2026-02-18	0.35367025	HKQuantityTypeIdentifierStairDescentSpeed
1	2654	2026-02-19	0.388559	HKQuantityTypeIdentifierStairDescentSpeed
1	2655	2026-02-20	0.332884	HKQuantityTypeIdentifierStairDescentSpeed
1	2656	2026-02-21	0.331431	HKQuantityTypeIdentifierStairDescentSpeed
1	2657	2026-02-23	0.362823	HKQuantityTypeIdentifierStairDescentSpeed
1	2658	2026-02-24	0.429229	HKQuantityTypeIdentifierStairDescentSpeed
1	2659	2026-02-25	0.396897	HKQuantityTypeIdentifierStairDescentSpeed
1	2660	2026-02-26	0.348460666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2661	2026-02-27	0.525101	HKQuantityTypeIdentifierStairDescentSpeed
1	2662	2026-03-02	0.6028635	HKQuantityTypeIdentifierStairDescentSpeed
1	2663	2026-03-03	0.455507666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2664	2026-03-04	0.40991975	HKQuantityTypeIdentifierStairDescentSpeed
1	2665	2026-03-05	0.403845499999999	HKQuantityTypeIdentifierStairDescentSpeed
1	2666	2026-03-06	0.404085	HKQuantityTypeIdentifierStairDescentSpeed
1	2667	2026-03-10	0.50668525	HKQuantityTypeIdentifierStairDescentSpeed
1	2668	2026-03-16	0.316947333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2669	2026-03-18	0.2807765	HKQuantityTypeIdentifierStairDescentSpeed
1	2670	2026-03-19	0.3952805	HKQuantityTypeIdentifierStairDescentSpeed
1	2671	2026-03-20	0.482887	HKQuantityTypeIdentifierStairDescentSpeed
1	2672	2026-03-23	0.430323	HKQuantityTypeIdentifierStairDescentSpeed
1	2673	2026-03-24	0.528265666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2674	2026-03-25	0.484360428571428	HKQuantityTypeIdentifierStairDescentSpeed
1	2675	2026-03-26	0.411852	HKQuantityTypeIdentifierStairDescentSpeed
1	2676	2026-03-27	0.329479666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2677	2026-03-30	0.350108	HKQuantityTypeIdentifierStairDescentSpeed
1	2678	2026-03-31	0.52856	HKQuantityTypeIdentifierStairDescentSpeed
1	2679	2026-04-03	0.333574	HKQuantityTypeIdentifierStairDescentSpeed
1	2680	2026-04-10	0.497771	HKQuantityTypeIdentifierStairDescentSpeed
1	2681	2026-04-13	0.434946333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2682	2026-04-15	0.573097	HKQuantityTypeIdentifierStairDescentSpeed
1	2683	2026-04-16	0.342547	HKQuantityTypeIdentifierStairDescentSpeed
1	2684	2026-04-17	0.324094	HKQuantityTypeIdentifierStairDescentSpeed
1	2685	2026-04-18	0.547565666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2686	2026-04-20	0.4096415	HKQuantityTypeIdentifierStairDescentSpeed
1	2687	2026-04-21	0.3458305	HKQuantityTypeIdentifierStairDescentSpeed
1	2688	2026-04-22	0.404556	HKQuantityTypeIdentifierStairDescentSpeed
1	2689	2026-04-23	0.389544	HKQuantityTypeIdentifierStairDescentSpeed
1	2690	2026-04-24	0.384166166666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2691	2026-04-25	0.490895333333333	HKQuantityTypeIdentifierStairDescentSpeed
1	2692	2026-04-26	0.434084	HKQuantityTypeIdentifierStairDescentSpeed
1	2693	2026-04-28	0.377206666666666	HKQuantityTypeIdentifierStairDescentSpeed
1	2694	2025-06-01	0.0118181818181818	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2695	2025-06-02	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2696	2025-06-03	0.0048148148148148	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2697	2025-06-04	0.0155555555555555	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2698	2025-06-05	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2699	2025-06-06	0.002	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2700	2025-06-07	0.0266666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2701	2025-06-08	0.0151219512195121	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2702	2025-06-10	0.0071428571428571	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2703	2025-06-11	0.0388	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2704	2025-06-12	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2705	2025-06-13	0.0171428571428571	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2706	2025-06-14	0.023076923076923	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2707	2025-06-15	0.0320754716981132	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2708	2025-06-16	0.0192957746478873	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2709	2025-06-17	0.044	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2710	2025-06-18	0.0147619047619047	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2711	2025-06-19	0.0216129032258064	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2712	2025-06-20	0.032027027027027	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2713	2025-06-21	0.0410227272727272	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2714	2025-06-22	0.06	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2715	2025-06-23	0.0046153846153846	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2716	2025-06-24	0.03125	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2717	2025-06-25	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2718	2025-06-26	0.010625	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2719	2025-06-27	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2720	2025-06-28	0.055	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2721	2025-06-29	0.0141666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2722	2025-06-30	0.02	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2723	2025-07-01	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2724	2025-07-03	0.0116666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2725	2025-07-04	0.0836363636363636	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2726	2025-07-05	0.0699999999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2727	2025-07-06	0.0146153846153846	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2728	2025-07-07	0.0371428571428571	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2729	2025-07-08	0.0333333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2730	2025-07-09	0.012	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2731	2025-07-10	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2732	2025-07-11	0.0175	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2733	2025-07-12	0.0038888888888888	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2734	2025-07-13	0.0249999999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2735	2025-07-14	0.007	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2736	2025-07-15	0.0125	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2737	2025-07-16	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2738	2025-07-17	0.01875	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2739	2025-07-18	0.0038461538461538	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2740	2025-07-19	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2741	2025-07-20	0.0252631578947368	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2742	2025-07-21	0.0238888888888888	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2743	2025-07-22	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2744	2025-07-23	0.0072727272727272	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2745	2025-07-24	0.03	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2746	2025-07-25	0.100714285714285	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2747	2025-07-26	0.0741666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2748	2025-07-27	0.02	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2749	2025-07-28	0.0015384615384615	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2750	2025-07-29	0.0108333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2751	2025-07-30	0.0259183673469387	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2752	2025-07-31	0.0180327868852459	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2753	2025-08-01	0.0292592592592592	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2754	2025-08-02	0.0338461538461538	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2755	2025-08-03	0.009	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2756	2025-08-04	0.0692857142857143	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2757	2025-08-05	0.0031249999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2758	2025-08-06	0.01	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2759	2025-08-07	0.01625	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2760	2025-08-08	0.0026086956521739	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2761	2025-08-09	0.0122222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2762	2025-08-10	0.0277777777777777	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2763	2025-08-11	0.0242857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2764	2025-08-12	0.0134482758620689	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2765	2025-08-13	0.0086111111111111	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2766	2025-08-14	0.0248	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2767	2025-08-15	0.0095	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2768	2025-08-16	0.0296875	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2769	2025-08-17	0.0409523809523809	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2770	2025-08-18	0.006774193548387	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2771	2025-08-19	0.0141666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2772	2025-08-20	0.0172222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2773	2025-08-21	0.0155172413793103	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2774	2025-08-22	0.01875	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2775	2025-08-23	0.0107142857142857	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2776	2025-08-24	0.0364705882352941	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2777	2025-08-25	0.0086666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2778	2025-08-26	0.0039130434782608	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2779	2025-08-27	0.0118181818181818	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2780	2025-08-28	0.0153333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2781	2025-08-29	0.0167857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2782	2025-08-30	0.0722222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2783	2025-08-31	0.0369230769230769	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2784	2025-09-01	0.02625	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2785	2025-09-02	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2786	2025-09-03	0.0214285714285714	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2787	2025-09-04	0.0328571428571428	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2788	2025-09-05	0.0204651162790697	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2789	2025-09-06	0.0185507246376811	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2790	2025-09-07	0.161724137931034	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2791	2025-09-08	0.011578947368421	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2792	2025-09-09	0.0088888888888888	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2793	2025-09-10	0.0021621621621621	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2794	2025-09-11	0.0185714285714285	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2795	2025-09-12	0.0164583333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2796	2025-09-14	0.0122222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2797	2025-09-15	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2798	2025-09-16	0.0068421052631578	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2799	2025-09-17	0.027037037037037	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2800	2025-09-18	0.03	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2801	2025-09-19	0.0107692307692307	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2802	2025-09-20	0.0163157894736842	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2803	2025-09-21	0.143333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2804	2025-09-22	0.01125	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2805	2025-09-23	0.0303389830508474	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2806	2025-09-24	0.015	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2807	2025-09-25	0.0228888888888888	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2808	2025-09-26	0.0316666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2809	2025-09-27	0.0091666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2810	2025-09-28	0.0117567567567567	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2811	2025-09-29	0.0046875	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2812	2025-09-30	0.0108333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2813	2025-10-01	0.0054545454545454	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2814	2025-10-02	0.006	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2815	2025-10-03	0.0035294117647058	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2816	2025-10-04	0.0067857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2817	2025-10-05	0.003	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2818	2025-10-06	0.007	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2819	2025-10-07	0.0035714285714285	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2820	2025-10-08	0.0143478260869565	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2821	2025-10-09	0.0074074074074074	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2822	2025-10-10	0.0042857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2823	2025-10-11	0.0175	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2824	2025-10-12	0.0173076923076923	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2825	2025-10-13	0.0025	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2826	2025-10-14	0.05	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2827	2025-10-15	0.0108695652173913	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2828	2025-10-16	0.0057142857142857	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2829	2025-10-17	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2830	2025-10-18	0.0047457627118644	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2831	2025-10-19	0.014090909090909	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2832	2025-10-20	0.0028571428571428	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2833	2025-10-21	0.0058823529411764	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2834	2025-10-22	0.0058823529411764	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2835	2025-10-23	0.0080701754385964	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2836	2025-10-24	0.0192307692307692	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2837	2025-10-25	0.0161016949152542	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2838	2025-10-26	0.003076923076923	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2839	2025-10-27	0.0233333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2840	2025-10-28	0.0093333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2841	2025-10-29	0.0133333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2842	2025-10-30	0.0081818181818181	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2843	2025-10-31	0.0138095238095238	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2844	2025-11-01	0.0333333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2845	2025-11-02	0.0041666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2846	2025-11-03	0.0117142857142857	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2847	2025-11-04	0.03	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2848	2025-11-05	0.0152173913043478	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2849	2025-11-06	0.0144444444444444	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2850	2025-11-07	0.06	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2851	2025-11-08	0.032	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2852	2025-11-09	0.0046428571428571	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2853	2025-11-10	0.03	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2854	2025-11-11	0.0422222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2855	2025-11-12	0.0208333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2856	2025-11-13	0.0128571428571428	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2857	2025-11-14	0.0289473684210526	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2858	2025-11-15	0.0355555555555555	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2859	2025-11-16	0.0045833333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2860	2025-11-17	0.0293103448275862	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2861	2025-11-18	0.0099999999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2862	2025-11-19	0.0116666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2863	2025-11-20	0.0442857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2864	2025-11-21	0.0583333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2865	2025-11-22	0.0158333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2866	2025-11-23	0.013030303030303	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2867	2025-11-24	0.032	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2868	2025-11-25	0.0208333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2869	2025-11-26	0.0381818181818181	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2870	2025-11-27	0.035	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2871	2025-11-28	0.0536363636363636	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2872	2025-11-29	0.0119047619047619	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2873	2025-11-30	0.0214285714285714	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2874	2025-12-01	0.0196296296296296	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2875	2025-12-02	0.109130434782608	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2876	2025-12-03	0.026	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2877	2025-12-04	0.0298148148148148	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2878	2025-12-05	0.0064102564102564	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2879	2025-12-06	0.045	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2880	2025-12-07	0.0076923076923076	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2881	2025-12-08	0.022	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2882	2025-12-09	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2883	2025-12-10	0.0227272727272727	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2884	2025-12-11	0.0034285714285714	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2885	2025-12-12	0.0195454545454545	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2886	2025-12-13	0.028	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2887	2025-12-14	0.0052380952380952	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2888	2025-12-15	0.009	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2889	2025-12-16	0.0257142857142857	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2890	2025-12-17	0.0266666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2891	2025-12-18	0.0042857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2892	2025-12-19	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2893	2025-12-20	0.0123333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2894	2025-12-21	0.0117391304347826	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2895	2025-12-22	0.014	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2896	2025-12-23	0.0088	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2897	2025-12-24	0.02	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2898	2025-12-25	0.019047619047619	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2899	2025-12-26	0.0466666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2900	2025-12-27	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2901	2025-12-28	0.0146666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2902	2025-12-29	0.0289999999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2903	2025-12-30	0.0168421052631578	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2904	2025-12-31	0.0104347826086956	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2905	2026-01-01	0.0175	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2906	2026-01-02	0.008	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2907	2026-01-05	0.0055555555555555	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2908	2026-01-06	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2909	2026-01-07	0.0156521739130434	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2910	2026-01-08	0.003	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2911	2026-01-09	0.03	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2912	2026-01-11	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2913	2026-01-12	0.0017647058823529	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2914	2026-01-13	0.0094444444444444	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2915	2026-01-14	0.0034782608695652	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2916	2026-01-15	0.0036	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2917	2026-01-16	0.00625	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2918	2026-01-17	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2919	2026-01-18	0.04375	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2920	2026-01-19	0.005	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2921	2026-01-20	0.0052631578947368	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2922	2026-01-21	0.0116666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2923	2026-01-22	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2924	2026-01-23	0.0124999999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2925	2026-01-24	0.0177272727272727	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2926	2026-01-26	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2927	2026-01-27	0.0223076923076923	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2928	2026-01-28	0.009375	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2929	2026-01-29	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2930	2026-01-30	0.0145714285714285	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2931	2026-01-31	0.0017647058823529	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2932	2026-02-01	0.0128571428571428	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2933	2026-02-02	0.0087499999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2934	2026-02-03	0.0075	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2935	2026-02-04	0.01	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2936	2026-02-05	0.025	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2937	2026-02-06	0.0164285714285714	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2938	2026-02-07	0.0042857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2939	2026-02-08	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2940	2026-02-09	0.0089583333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2941	2026-02-10	0.0187777777777777	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2942	2026-02-11	0.0103738317757009	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2943	2026-02-12	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2944	2026-02-13	0.01625	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2945	2026-02-14	0.0122222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2946	2026-02-15	0.0139999999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2947	2026-02-16	0.0135714285714285	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2948	2026-02-17	0.04	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2949	2026-02-18	0.02	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2950	2026-02-19	0.0084615384615384	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2951	2026-02-20	0.0053846153846153	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2952	2026-02-21	0.0472222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2953	2026-02-22	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2954	2026-02-23	0.0055555555555555	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2955	2026-02-24	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2956	2026-02-25	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2957	2026-02-26	0.0277777777777777	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2958	2026-02-27	0.008	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2959	2026-02-28	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2960	2026-03-01	0.0099999999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2961	2026-03-02	0.012	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2962	2026-03-03	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2963	2026-03-04	0.0160377358490566	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2964	2026-03-05	0.028235294117647	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2965	2026-03-06	0.0284615384615384	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2966	2026-03-07	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2967	2026-03-08	0.0422222222222222	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2968	2026-03-09	0.0375	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2969	2026-03-10	0.0235294117647058	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2970	2026-03-11	0.0153846153846153	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2971	2026-03-12	0.006	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2972	2026-03-13	0.0383333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2973	2026-03-14	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2974	2026-03-15	0.0063636363636363	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2975	2026-03-16	0.0082758620689655	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2976	2026-03-17	0.0623809523809523	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2977	2026-03-18	0.0042857142857142	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2978	2026-03-19	0.0233333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2979	2026-03-20	0.0553846153846153	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2980	2026-03-21	0.00125	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2981	2026-03-22	0.049090909090909	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2982	2026-03-23	0.014	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2983	2026-03-24	0.0104	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2984	2026-03-25	0.0038709677419354	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2985	2026-03-26	0.03125	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2986	2026-03-27	0.0444444444444444	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2987	2026-03-28	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2988	2026-03-29	0.0085714285714285	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2989	2026-03-30	0.0175862068965517	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2990	2026-03-31	0.0078260869565217	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2991	2026-04-01	0.018	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2992	2026-04-02	0.016	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2993	2026-04-03	0.0242105263157894	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2994	2026-04-04	0.0533333333333333	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2995	2026-04-05	0.0171111111111111	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2996	2026-04-06	0.0138461538461538	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2997	2026-04-07	0.025	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2998	2026-04-09	0	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	2999	2026-04-10	0.0144444444444444	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3000	2026-04-11	0.0108695652173913	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3001	2026-04-12	0.01	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3002	2026-04-13	0.0084848484848484	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3003	2026-04-14	0.0185714285714285	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3004	2026-04-15	0.013125	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3005	2026-04-16	0.0216666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3006	2026-04-17	0.0114285714285714	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3007	2026-04-18	0.007391304347826	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3008	2026-04-19	0.0247058823529411	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3009	2026-04-20	0.0088888888888888	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3010	2026-04-21	0.0170588235294117	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3011	2026-04-22	0.02	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3012	2026-04-23	0.0106249999999999	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3013	2026-04-24	0.0064516129032258	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3014	2026-04-25	0.0163157894736842	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3015	2026-04-26	0.0506666666666666	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3016	2026-04-27	0.01375	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3017	2026-04-28	0.01	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3018	2026-04-29	0.0178571428571428	HKQuantityTypeIdentifierWalkingAsymmetryPercentage
1	3019	2025-06-01	0.2801	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3020	2025-06-02	0.268388888888888	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3021	2025-06-03	0.270219512195121	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3022	2025-06-04	0.264978260869565	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3023	2025-06-05	0.27525	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3024	2025-06-06	0.264666666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3025	2025-06-07	0.2911	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3026	2025-06-08	0.28940909090909	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3027	2025-06-09	0.298333333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3028	2025-06-10	0.266818181818181	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3029	2025-06-11	0.2658	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3030	2025-06-12	0.279375	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3031	2025-06-13	0.269111111111111	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3032	2025-06-14	0.282685714285714	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3033	2025-06-15	0.28281690140845	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3034	2025-06-16	0.280454545454545	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3035	2025-06-17	0.293716981132075	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3036	2025-06-18	0.291933333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3037	2025-06-19	0.288485294117647	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3038	2025-06-20	0.289229007633587	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3039	2025-06-21	0.291843537414965	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3040	2025-06-22	0.285389830508474	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3041	2025-06-23	0.280393939393939	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3042	2025-06-24	0.276125	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3043	2025-06-25	0.2810625	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3044	2025-06-26	0.27776923076923	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3045	2025-06-27	0.2842	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3046	2025-06-28	0.278272727272727	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3047	2025-06-29	0.282923076923076	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3048	2025-06-30	0.28078947368421	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3049	2025-07-01	0.2814	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3050	2025-07-02	0.289666666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3051	2025-07-03	0.275999999999999	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3052	2025-07-04	0.279055555555555	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3053	2025-07-05	0.286629629629629	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3054	2025-07-06	0.281172413793103	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3055	2025-07-07	0.281618181818181	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3056	2025-07-08	0.286	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3057	2025-07-09	0.263333333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3058	2025-07-10	0.2728	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3059	2025-07-11	0.275107142857142	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3060	2025-07-12	0.283826086956521	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3061	2025-07-13	0.275176470588235	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3062	2025-07-14	0.27244	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3063	2025-07-15	0.284916666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3064	2025-07-16	0.264666666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3065	2025-07-17	0.27447619047619	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3066	2025-07-18	0.271586206896551	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3067	2025-07-19	0.280125	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3068	2025-07-20	0.293896551724137	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3069	2025-07-21	0.289272727272727	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3070	2025-07-22	0.285875	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3071	2025-07-23	0.288095238095238	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3072	2025-07-24	0.284777777777777	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3073	2025-07-25	0.291525	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3074	2025-07-26	0.27952	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3075	2025-07-27	0.2874	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3076	2025-07-28	0.269541666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3077	2025-07-29	0.277521739130434	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3078	2025-07-30	0.285850746268656	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3079	2025-07-31	0.291618181818181	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3080	2025-08-01	0.290360655737704	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3081	2025-08-02	0.287815789473684	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3082	2025-08-03	0.296717948717948	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3083	2025-08-04	0.27064	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3084	2025-08-05	0.277435897435897	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3085	2025-08-06	0.262642857142857	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3086	2025-08-07	0.274916666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3087	2025-08-08	0.278634146341463	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3088	2025-08-09	0.2815	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3089	2025-08-10	0.28025352112676	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3090	2025-08-11	0.271739130434782	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3091	2025-08-12	0.280949152542372	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3092	2025-08-13	0.277692307692307	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3093	2025-08-14	0.290857142857142	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3094	2025-08-15	0.271172413793103	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3095	2025-08-16	0.280186440677966	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3096	2025-08-17	0.283852459016393	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3097	2025-08-18	0.2725625	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3098	2025-08-19	0.275892857142857	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3099	2025-08-20	0.271541666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3100	2025-08-21	0.279487804878048	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3101	2025-08-22	0.266257142857142	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3102	2025-08-23	0.26897619047619	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3103	2025-08-24	0.2806875	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3104	2025-08-25	0.26190909090909	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3105	2025-08-26	0.2768125	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3106	2025-08-27	0.275865384615384	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3107	2025-08-28	0.26790909090909	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3108	2025-08-29	0.270873015873015	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3109	2025-08-30	0.27990909090909	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3110	2025-08-31	0.27954054054054	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3111	2025-09-01	0.273764705882352	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3112	2025-09-02	0.281153846153846	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3113	2025-09-03	0.273736842105263	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3114	2025-09-04	0.282764705882353	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3115	2025-09-05	0.287115384615384	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3116	2025-09-06	0.285166666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3117	2025-09-07	0.292951219512195	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3118	2025-09-08	0.267878787878787	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3119	2025-09-09	0.273970588235294	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3120	2025-09-10	0.27422033898305	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3121	2025-09-11	0.27615	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3122	2025-09-12	0.28503	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3123	2025-09-13	0.289	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3124	2025-09-14	0.288155555555555	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3125	2025-09-15	0.275466666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3126	2025-09-16	0.27348	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3127	2025-09-17	0.272171428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3128	2025-09-18	0.270625	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3129	2025-09-19	0.274065217391304	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3130	2025-09-20	0.28978	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3131	2025-09-21	0.286153846153846	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3132	2025-09-22	0.271290322580645	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3133	2025-09-23	0.281266055045871	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3134	2025-09-24	0.274	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3135	2025-09-25	0.272830769230769	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3136	2025-09-26	0.287428571428571	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3137	2025-09-27	0.27625	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3138	2025-09-28	0.284281818181818	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3139	2025-09-29	0.268186046511627	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3140	2025-09-30	0.277583333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3141	2025-10-01	0.262771428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3142	2025-10-02	0.252555555555555	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3143	2025-10-03	0.268771428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3144	2025-10-04	0.28941304347826	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3145	2025-10-05	0.295944444444444	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3146	2025-10-06	0.254764705882352	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3147	2025-10-07	0.265526315789473	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3148	2025-10-08	0.270697674418604	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3149	2025-10-09	0.267842105263157	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3150	2025-10-10	0.275842105263157	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3151	2025-10-11	0.280363636363636	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3152	2025-10-12	0.282216666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3153	2025-10-13	0.26091304347826	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3154	2025-10-14	0.2645	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3155	2025-10-15	0.268965517241379	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3156	2025-10-16	0.260583333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3157	2025-10-17	0.281444444444444	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3158	2025-10-18	0.285988888888888	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3159	2025-10-19	0.293185185185185	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3160	2025-10-20	0.266695652173913	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3161	2025-10-21	0.268966666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3162	2025-10-22	0.26946875	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3163	2025-10-23	0.290925925925925	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3164	2025-10-24	0.289019801980198	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3165	2025-10-25	0.282339181286549	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3166	2025-10-26	0.290173913043478	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3167	2025-10-27	0.269222222222222	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3168	2025-10-28	0.2626	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3169	2025-10-29	0.262170731707317	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3170	2025-10-30	0.270179487179487	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3171	2025-10-31	0.270378378378378	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3172	2025-11-01	0.270571428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3173	2025-11-02	0.28095744680851	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3174	2025-11-03	0.272872340425531	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3175	2025-11-04	0.280666666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3176	2025-11-05	0.271171428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3177	2025-11-06	0.266884615384615	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3178	2025-11-07	0.278103448275862	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3179	2025-11-08	0.278866666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3180	2025-11-09	0.275549019607843	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3181	2025-11-10	0.275096774193548	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3182	2025-11-11	0.271923076923076	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3183	2025-11-12	0.271035714285714	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3184	2025-11-13	0.271086956521739	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3185	2025-11-14	0.28154054054054	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3186	2025-11-15	0.28485294117647	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3187	2025-11-16	0.2805	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3188	2025-11-17	0.28343396226415	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3189	2025-11-18	0.277096774193548	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3190	2025-11-19	0.266525	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3191	2025-11-20	0.274647058823529	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3192	2025-11-21	0.275111111111111	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3193	2025-11-22	0.285347826086956	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3194	2025-11-23	0.27898245614035	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3195	2025-11-24	0.270866666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3196	2025-11-25	0.271391304347826	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3197	2025-11-26	0.272514285714285	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3198	2025-11-27	0.276976744186046	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3199	2025-11-28	0.276474999999999	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3200	2025-11-29	0.285054054054054	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3201	2025-11-30	0.279244897959183	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3202	2025-12-01	0.26995744680851	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3203	2025-12-02	0.275981818181818	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3204	2025-12-03	0.27276	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3205	2025-12-04	0.277984496124031	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3206	2025-12-05	0.274913793103448	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3207	2025-12-06	0.287875	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3208	2025-12-07	0.274285714285714	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3209	2025-12-08	0.278814814814814	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3210	2025-12-09	0.279645161290322	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3211	2025-12-10	0.283199999999999	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3212	2025-12-11	0.269523809523809	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3213	2025-12-12	0.2775	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3214	2025-12-13	0.278538461538461	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3215	2025-12-14	0.283333333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3216	2025-12-15	0.27070731707317	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3217	2025-12-16	0.274333333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3218	2025-12-17	0.276878048780487	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3219	2025-12-18	0.268235294117647	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3220	2025-12-19	0.267794871794871	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3221	2025-12-20	0.284177419354838	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3222	2025-12-21	0.2734	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3223	2025-12-22	0.279583333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3224	2025-12-23	0.276520547945205	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3225	2025-12-24	0.280928571428571	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3226	2025-12-25	0.299636363636363	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3227	2025-12-26	0.291375	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3228	2025-12-27	0.29325	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3229	2025-12-28	0.290124999999999	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3230	2025-12-29	0.279666666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3231	2025-12-30	0.291068181818181	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3232	2025-12-31	0.283955882352941	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3233	2026-01-01	0.282461538461538	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3234	2026-01-02	0.271999999999999	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3235	2026-01-03	0.256	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3236	2026-01-04	0.261	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3237	2026-01-05	0.2942	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3238	2026-01-06	0.279499999999999	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3239	2026-01-07	0.280272727272727	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3240	2026-01-08	0.261071428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3241	2026-01-09	0.29	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3242	2026-01-10	0.299	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3243	2026-01-11	0.286833333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3244	2026-01-12	0.267103448275862	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3245	2026-01-13	0.273857142857142	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3246	2026-01-14	0.269923076923076	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3247	2026-01-15	0.272108108108108	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3248	2026-01-16	0.281972972972972	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3249	2026-01-17	0.288285714285714	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3250	2026-01-18	0.28448	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3251	2026-01-19	0.266785714285714	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3252	2026-01-20	0.266951219512195	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3253	2026-01-21	0.271933333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3254	2026-01-22	0.2748	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3255	2026-01-23	0.270654545454545	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3256	2026-01-24	0.292125	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3257	2026-01-25	0.29	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3258	2026-01-26	0.269307692307692	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3259	2026-01-27	0.275342105263157	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3260	2026-01-28	0.274414634146341	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3261	2026-01-29	0.287714285714285	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3262	2026-01-30	0.285193548387096	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3263	2026-01-31	0.278954545454545	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3264	2026-02-01	0.287904761904761	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3265	2026-02-02	0.277310344827586	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3266	2026-02-03	0.272166666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3267	2026-02-04	0.272454545454545	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3268	2026-02-05	0.278368421052631	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3269	2026-02-06	0.280242424242424	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3270	2026-02-07	0.2845	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3271	2026-02-08	0.276047619047619	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3272	2026-02-09	0.282637037037037	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3273	2026-02-10	0.288	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3274	2026-02-11	0.28768345323741	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3275	2026-02-12	0.278097560975609	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3276	2026-02-13	0.279024390243902	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3277	2026-02-14	0.282121951219512	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3278	2026-02-15	0.270846153846153	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3279	2026-02-16	0.273935483870967	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3280	2026-02-17	0.279380952380952	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3281	2026-02-18	0.280648648648648	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3282	2026-02-19	0.28274074074074	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3283	2026-02-20	0.276657142857142	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3284	2026-02-21	0.301451612903225	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3285	2026-02-22	0.276055555555555	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3286	2026-02-23	0.274433333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3287	2026-02-24	0.28096	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3288	2026-02-25	0.281	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3289	2026-02-26	0.279346153846153	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3290	2026-02-27	0.273081081081081	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3291	2026-02-28	0.278777777777777	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3292	2026-03-01	0.275384615384615	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3293	2026-03-02	0.272105263157894	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3294	2026-03-03	0.275459459459459	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3295	2026-03-04	0.284565789473684	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3296	2026-03-05	0.278714285714285	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3297	2026-03-06	0.277833333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3298	2026-03-07	0.291333333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3299	2026-03-08	0.2749375	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3300	2026-03-09	0.277714285714285	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3301	2026-03-10	0.275851851851851	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3302	2026-03-11	0.281111111111111	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3303	2026-03-12	0.272571428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3304	2026-03-13	0.275821428571428	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3305	2026-03-14	0.282625	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3306	2026-03-15	0.279999999999999	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3307	2026-03-16	0.275509433962264	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3308	2026-03-17	0.274428571428571	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3309	2026-03-18	0.273934782608695	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3310	2026-03-19	0.273296296296296	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3311	2026-03-20	0.27232	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3312	2026-03-21	0.276142857142857	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3313	2026-03-22	0.2865	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3314	2026-03-23	0.275	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3315	2026-03-24	0.278432432432432	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3316	2026-03-25	0.27080487804878	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3317	2026-03-26	0.274590909090909	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3318	2026-03-27	0.269380952380952	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3319	2026-03-28	0.279	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3320	2026-03-29	0.283	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3321	2026-03-30	0.269270833333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3322	2026-03-31	0.267566666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3323	2026-04-01	0.276736842105263	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3324	2026-04-02	0.278612903225806	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3325	2026-04-03	0.29064	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3326	2026-04-04	0.296384615384615	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3327	2026-04-05	0.282572727272727	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3328	2026-04-06	0.28708	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3329	2026-04-07	0.278333333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3330	2026-04-08	0.286846153846153	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3331	2026-04-09	0.2749	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3332	2026-04-10	0.280533333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3333	2026-04-11	0.27325	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3334	2026-04-12	0.282275	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3335	2026-04-13	0.276	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3336	2026-04-14	0.270666666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3337	2026-04-15	0.26515	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3338	2026-04-16	0.276458333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3339	2026-04-17	0.281692307692307	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3340	2026-04-18	0.273617647058823	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3341	2026-04-19	0.29253125	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3342	2026-04-20	0.276555555555555	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3343	2026-04-21	0.26625	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3344	2026-04-22	0.271666666666666	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3345	2026-04-23	0.280219512195122	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3346	2026-04-24	0.2705	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3347	2026-04-25	0.293233333333333	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3348	2026-04-26	0.298181818181818	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3349	2026-04-27	0.279731707317073	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3350	2026-04-28	0.273483870967741	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3351	2026-04-29	0.2693125	HKQuantityTypeIdentifierWalkingDoubleSupportPercentage
1	3352	2025-06-01	1.10666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3353	2025-06-02	1.32611111111111	HKQuantityTypeIdentifierWalkingSpeed
1	3354	2025-06-03	1.26738095238095	HKQuantityTypeIdentifierWalkingSpeed
1	3355	2025-06-04	1.29166666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3356	2025-06-05	1.1175	HKQuantityTypeIdentifierWalkingSpeed
1	3357	2025-06-06	1.3032	HKQuantityTypeIdentifierWalkingSpeed
1	3358	2025-06-07	1.02523809523809	HKQuantityTypeIdentifierWalkingSpeed
1	3359	2025-06-08	1.04097826086956	HKQuantityTypeIdentifierWalkingSpeed
1	3360	2025-06-09	0.943333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3361	2025-06-10	1.325	HKQuantityTypeIdentifierWalkingSpeed
1	3362	2025-06-11	1.2622033898305	HKQuantityTypeIdentifierWalkingSpeed
1	3363	2025-06-12	1.07199999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3364	2025-06-13	1.25128205128205	HKQuantityTypeIdentifierWalkingSpeed
1	3365	2025-06-14	1.1460975609756	HKQuantityTypeIdentifierWalkingSpeed
1	3366	2025-06-15	1.08202531645569	HKQuantityTypeIdentifierWalkingSpeed
1	3367	2025-06-16	1.13693548387096	HKQuantityTypeIdentifierWalkingSpeed
1	3368	2025-06-17	1.02929824561403	HKQuantityTypeIdentifierWalkingSpeed
1	3369	2025-06-18	0.981176470588235	HKQuantityTypeIdentifierWalkingSpeed
1	3370	2025-06-19	1.03657894736842	HKQuantityTypeIdentifierWalkingSpeed
1	3371	2025-06-20	1.05685714285714	HKQuantityTypeIdentifierWalkingSpeed
1	3372	2025-06-21	0.980424242424242	HKQuantityTypeIdentifierWalkingSpeed
1	3373	2025-06-22	1.06727272727272	HKQuantityTypeIdentifierWalkingSpeed
1	3374	2025-06-23	1.17057142857142	HKQuantityTypeIdentifierWalkingSpeed
1	3375	2025-06-24	1.19888888888888	HKQuantityTypeIdentifierWalkingSpeed
1	3376	2025-06-25	1.146875	HKQuantityTypeIdentifierWalkingSpeed
1	3377	2025-06-26	1.26961538461538	HKQuantityTypeIdentifierWalkingSpeed
1	3378	2025-06-27	1.1090909090909	HKQuantityTypeIdentifierWalkingSpeed
1	3379	2025-06-28	1.1916	HKQuantityTypeIdentifierWalkingSpeed
1	3380	2025-06-29	1.13678571428571	HKQuantityTypeIdentifierWalkingSpeed
1	3381	2025-06-30	1.09975609756097	HKQuantityTypeIdentifierWalkingSpeed
1	3382	2025-07-01	1.10391304347826	HKQuantityTypeIdentifierWalkingSpeed
1	3383	2025-07-02	1.03333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3384	2025-07-03	1.16423076923076	HKQuantityTypeIdentifierWalkingSpeed
1	3385	2025-07-04	1.14195121951219	HKQuantityTypeIdentifierWalkingSpeed
1	3386	2025-07-05	1.08096774193548	HKQuantityTypeIdentifierWalkingSpeed
1	3387	2025-07-06	1.08225806451612	HKQuantityTypeIdentifierWalkingSpeed
1	3388	2025-07-07	1.0993220338983	HKQuantityTypeIdentifierWalkingSpeed
1	3389	2025-07-08	1.1045	HKQuantityTypeIdentifierWalkingSpeed
1	3390	2025-07-09	1.36416666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3391	2025-07-10	1.038	HKQuantityTypeIdentifierWalkingSpeed
1	3392	2025-07-11	1.19275862068965	HKQuantityTypeIdentifierWalkingSpeed
1	3393	2025-07-12	1.0536	HKQuantityTypeIdentifierWalkingSpeed
1	3394	2025-07-13	1.21941176470588	HKQuantityTypeIdentifierWalkingSpeed
1	3395	2025-07-14	1.21892857142857	HKQuantityTypeIdentifierWalkingSpeed
1	3396	2025-07-15	1.07571428571428	HKQuantityTypeIdentifierWalkingSpeed
1	3397	2025-07-16	1.3875	HKQuantityTypeIdentifierWalkingSpeed
1	3398	2025-07-17	1.21272727272727	HKQuantityTypeIdentifierWalkingSpeed
1	3399	2025-07-18	1.24448275862068	HKQuantityTypeIdentifierWalkingSpeed
1	3400	2025-07-19	1.13888888888888	HKQuantityTypeIdentifierWalkingSpeed
1	3401	2025-07-20	0.973225806451612	HKQuantityTypeIdentifierWalkingSpeed
1	3402	2025-07-21	1.08125	HKQuantityTypeIdentifierWalkingSpeed
1	3403	2025-07-22	1.05807692307692	HKQuantityTypeIdentifierWalkingSpeed
1	3404	2025-07-23	1.13904761904761	HKQuantityTypeIdentifierWalkingSpeed
1	3405	2025-07-24	1.01571428571428	HKQuantityTypeIdentifierWalkingSpeed
1	3406	2025-07-25	0.998085106382978	HKQuantityTypeIdentifierWalkingSpeed
1	3407	2025-07-26	1.09393939393939	HKQuantityTypeIdentifierWalkingSpeed
1	3408	2025-07-27	1.08666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3409	2025-07-28	1.27653846153846	HKQuantityTypeIdentifierWalkingSpeed
1	3410	2025-07-29	1.21936170212765	HKQuantityTypeIdentifierWalkingSpeed
1	3411	2025-07-30	1.13901408450704	HKQuantityTypeIdentifierWalkingSpeed
1	3412	2025-07-31	1.02857142857142	HKQuantityTypeIdentifierWalkingSpeed
1	3413	2025-08-01	1.05016393442622	HKQuantityTypeIdentifierWalkingSpeed
1	3414	2025-08-02	1.01333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3415	2025-08-03	1.00475	HKQuantityTypeIdentifierWalkingSpeed
1	3416	2025-08-04	1.13294117647058	HKQuantityTypeIdentifierWalkingSpeed
1	3417	2025-08-05	1.21121951219512	HKQuantityTypeIdentifierWalkingSpeed
1	3418	2025-08-06	1.27642857142857	HKQuantityTypeIdentifierWalkingSpeed
1	3419	2025-08-07	1.14037037037037	HKQuantityTypeIdentifierWalkingSpeed
1	3420	2025-08-08	1.16837209302325	HKQuantityTypeIdentifierWalkingSpeed
1	3421	2025-08-09	1.13473684210526	HKQuantityTypeIdentifierWalkingSpeed
1	3422	2025-08-10	1.12139240506329	HKQuantityTypeIdentifierWalkingSpeed
1	3423	2025-08-11	1.18115384615384	HKQuantityTypeIdentifierWalkingSpeed
1	3424	2025-08-12	1.1555737704918	HKQuantityTypeIdentifierWalkingSpeed
1	3425	2025-08-13	1.16573529411764	HKQuantityTypeIdentifierWalkingSpeed
1	3426	2025-08-14	1.05046511627907	HKQuantityTypeIdentifierWalkingSpeed
1	3427	2025-08-15	1.24903225806451	HKQuantityTypeIdentifierWalkingSpeed
1	3428	2025-08-16	1.14359375	HKQuantityTypeIdentifierWalkingSpeed
1	3429	2025-08-17	1.06892307692307	HKQuantityTypeIdentifierWalkingSpeed
1	3430	2025-08-18	1.2248	HKQuantityTypeIdentifierWalkingSpeed
1	3431	2025-08-19	1.20271186440677	HKQuantityTypeIdentifierWalkingSpeed
1	3432	2025-08-20	1.24183673469387	HKQuantityTypeIdentifierWalkingSpeed
1	3433	2025-08-21	1.18095238095238	HKQuantityTypeIdentifierWalkingSpeed
1	3434	2025-08-22	1.30777777777777	HKQuantityTypeIdentifierWalkingSpeed
1	3435	2025-08-23	1.29333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3436	2025-08-24	1.10472222222222	HKQuantityTypeIdentifierWalkingSpeed
1	3437	2025-08-25	1.3690909090909	HKQuantityTypeIdentifierWalkingSpeed
1	3438	2025-08-26	1.23	HKQuantityTypeIdentifierWalkingSpeed
1	3439	2025-08-27	1.23924528301886	HKQuantityTypeIdentifierWalkingSpeed
1	3440	2025-08-28	1.30363636363636	HKQuantityTypeIdentifierWalkingSpeed
1	3441	2025-08-29	1.25349206349206	HKQuantityTypeIdentifierWalkingSpeed
1	3442	2025-08-30	1.12210526315789	HKQuantityTypeIdentifierWalkingSpeed
1	3443	2025-08-31	1.111	HKQuantityTypeIdentifierWalkingSpeed
1	3444	2025-09-01	1.23805555555555	HKQuantityTypeIdentifierWalkingSpeed
1	3445	2025-09-02	1.10923076923076	HKQuantityTypeIdentifierWalkingSpeed
1	3446	2025-09-03	1.23710526315789	HKQuantityTypeIdentifierWalkingSpeed
1	3447	2025-09-04	1.135	HKQuantityTypeIdentifierWalkingSpeed
1	3448	2025-09-05	1.07759493670886	HKQuantityTypeIdentifierWalkingSpeed
1	3449	2025-09-06	1.10617021276595	HKQuantityTypeIdentifierWalkingSpeed
1	3450	2025-09-07	0.984807692307692	HKQuantityTypeIdentifierWalkingSpeed
1	3451	2025-09-08	1.27484848484848	HKQuantityTypeIdentifierWalkingSpeed
1	3452	2025-09-09	1.22324324324324	HKQuantityTypeIdentifierWalkingSpeed
1	3453	2025-09-10	1.24749999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3454	2025-09-11	1.18454545454545	HKQuantityTypeIdentifierWalkingSpeed
1	3455	2025-09-12	1.08590476190476	HKQuantityTypeIdentifierWalkingSpeed
1	3456	2025-09-13	0.97	HKQuantityTypeIdentifierWalkingSpeed
1	3457	2025-09-14	1.02434782608695	HKQuantityTypeIdentifierWalkingSpeed
1	3458	2025-09-15	1.14625	HKQuantityTypeIdentifierWalkingSpeed
1	3459	2025-09-16	1.20730769230769	HKQuantityTypeIdentifierWalkingSpeed
1	3460	2025-09-17	1.23307692307692	HKQuantityTypeIdentifierWalkingSpeed
1	3461	2025-09-18	1.144	HKQuantityTypeIdentifierWalkingSpeed
1	3462	2025-09-19	1.21217391304347	HKQuantityTypeIdentifierWalkingSpeed
1	3463	2025-09-20	1.02368421052631	HKQuantityTypeIdentifierWalkingSpeed
1	3464	2025-09-21	1.02441176470588	HKQuantityTypeIdentifierWalkingSpeed
1	3465	2025-09-22	1.21882352941176	HKQuantityTypeIdentifierWalkingSpeed
1	3466	2025-09-23	1.14778761061946	HKQuantityTypeIdentifierWalkingSpeed
1	3467	2025-09-24	1.19178571428571	HKQuantityTypeIdentifierWalkingSpeed
1	3468	2025-09-25	1.25246376811594	HKQuantityTypeIdentifierWalkingSpeed
1	3469	2025-09-26	1.09260869565217	HKQuantityTypeIdentifierWalkingSpeed
1	3470	2025-09-27	1.15666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3471	2025-09-28	1.10830357142857	HKQuantityTypeIdentifierWalkingSpeed
1	3472	2025-09-29	1.29311111111111	HKQuantityTypeIdentifierWalkingSpeed
1	3473	2025-09-30	1.17192307692307	HKQuantityTypeIdentifierWalkingSpeed
1	3474	2025-10-01	1.35675675675675	HKQuantityTypeIdentifierWalkingSpeed
1	3475	2025-10-02	1.42666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3476	2025-10-03	1.29142857142857	HKQuantityTypeIdentifierWalkingSpeed
1	3477	2025-10-04	1.020625	HKQuantityTypeIdentifierWalkingSpeed
1	3478	2025-10-05	0.943333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3479	2025-10-06	1.385	HKQuantityTypeIdentifierWalkingSpeed
1	3480	2025-10-07	1.28853658536585	HKQuantityTypeIdentifierWalkingSpeed
1	3481	2025-10-08	1.24111111111111	HKQuantityTypeIdentifierWalkingSpeed
1	3482	2025-10-09	1.31052631578947	HKQuantityTypeIdentifierWalkingSpeed
1	3483	2025-10-10	1.1565	HKQuantityTypeIdentifierWalkingSpeed
1	3484	2025-10-11	1.14083333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3485	2025-10-12	1.09809523809523	HKQuantityTypeIdentifierWalkingSpeed
1	3486	2025-10-13	1.39608695652173	HKQuantityTypeIdentifierWalkingSpeed
1	3487	2025-10-14	1.2625	HKQuantityTypeIdentifierWalkingSpeed
1	3488	2025-10-15	1.31206896551724	HKQuantityTypeIdentifierWalkingSpeed
1	3489	2025-10-16	1.3636	HKQuantityTypeIdentifierWalkingSpeed
1	3490	2025-10-17	1.14888888888888	HKQuantityTypeIdentifierWalkingSpeed
1	3491	2025-10-18	1.10395604395604	HKQuantityTypeIdentifierWalkingSpeed
1	3492	2025-10-19	0.990892857142857	HKQuantityTypeIdentifierWalkingSpeed
1	3493	2025-10-20	1.30521739130434	HKQuantityTypeIdentifierWalkingSpeed
1	3494	2025-10-21	1.25272727272727	HKQuantityTypeIdentifierWalkingSpeed
1	3495	2025-10-22	1.23757575757575	HKQuantityTypeIdentifierWalkingSpeed
1	3496	2025-10-23	1.03172839506172	HKQuantityTypeIdentifierWalkingSpeed
1	3497	2025-10-24	1.01633027522935	HKQuantityTypeIdentifierWalkingSpeed
1	3498	2025-10-25	1.08945355191256	HKQuantityTypeIdentifierWalkingSpeed
1	3499	2025-10-26	1.01999999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3500	2025-10-27	1.25448275862068	HKQuantityTypeIdentifierWalkingSpeed
1	3501	2025-10-28	1.34925925925925	HKQuantityTypeIdentifierWalkingSpeed
1	3502	2025-10-29	1.32279069767441	HKQuantityTypeIdentifierWalkingSpeed
1	3503	2025-10-30	1.26717948717948	HKQuantityTypeIdentifierWalkingSpeed
1	3504	2025-10-31	1.2478947368421	HKQuantityTypeIdentifierWalkingSpeed
1	3505	2025-11-01	1.21285714285714	HKQuantityTypeIdentifierWalkingSpeed
1	3506	2025-11-02	1.14702127659574	HKQuantityTypeIdentifierWalkingSpeed
1	3507	2025-11-03	1.27297872340425	HKQuantityTypeIdentifierWalkingSpeed
1	3508	2025-11-04	1.14666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3509	2025-11-05	1.25694444444444	HKQuantityTypeIdentifierWalkingSpeed
1	3510	2025-11-06	1.29259259259259	HKQuantityTypeIdentifierWalkingSpeed
1	3511	2025-11-07	1.1540625	HKQuantityTypeIdentifierWalkingSpeed
1	3512	2025-11-08	1.11117647058823	HKQuantityTypeIdentifierWalkingSpeed
1	3513	2025-11-09	1.16946428571428	HKQuantityTypeIdentifierWalkingSpeed
1	3514	2025-11-10	1.18272727272727	HKQuantityTypeIdentifierWalkingSpeed
1	3515	2025-11-11	1.18738095238095	HKQuantityTypeIdentifierWalkingSpeed
1	3516	2025-11-12	1.20935483870967	HKQuantityTypeIdentifierWalkingSpeed
1	3517	2025-11-13	1.21919999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3518	2025-11-14	1.106	HKQuantityTypeIdentifierWalkingSpeed
1	3519	2025-11-15	1.07314285714285	HKQuantityTypeIdentifierWalkingSpeed
1	3520	2025-11-16	1.12434782608695	HKQuantityTypeIdentifierWalkingSpeed
1	3521	2025-11-17	1.08910714285714	HKQuantityTypeIdentifierWalkingSpeed
1	3522	2025-11-18	1.1621875	HKQuantityTypeIdentifierWalkingSpeed
1	3523	2025-11-19	1.28024390243902	HKQuantityTypeIdentifierWalkingSpeed
1	3524	2025-11-20	1.22705882352941	HKQuantityTypeIdentifierWalkingSpeed
1	3525	2025-11-21	1.16925925925925	HKQuantityTypeIdentifierWalkingSpeed
1	3526	2025-11-22	1.1096	HKQuantityTypeIdentifierWalkingSpeed
1	3527	2025-11-23	1.15736842105263	HKQuantityTypeIdentifierWalkingSpeed
1	3528	2025-11-24	1.23633333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3529	2025-11-25	1.25375	HKQuantityTypeIdentifierWalkingSpeed
1	3530	2025-11-26	1.18777777777777	HKQuantityTypeIdentifierWalkingSpeed
1	3531	2025-11-27	1.16886363636363	HKQuantityTypeIdentifierWalkingSpeed
1	3532	2025-11-28	1.15522727272727	HKQuantityTypeIdentifierWalkingSpeed
1	3533	2025-11-29	1.12351351351351	HKQuantityTypeIdentifierWalkingSpeed
1	3534	2025-11-30	1.15479999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3535	2025-12-01	1.24604166666666	HKQuantityTypeIdentifierWalkingSpeed
1	3536	2025-12-02	1.12064516129032	HKQuantityTypeIdentifierWalkingSpeed
1	3537	2025-12-03	1.17037037037037	HKQuantityTypeIdentifierWalkingSpeed
1	3538	2025-12-04	1.11538461538461	HKQuantityTypeIdentifierWalkingSpeed
1	3539	2025-12-05	1.19145161290322	HKQuantityTypeIdentifierWalkingSpeed
1	3540	2025-12-06	1.02571428571428	HKQuantityTypeIdentifierWalkingSpeed
1	3541	2025-12-07	1.23714285714285	HKQuantityTypeIdentifierWalkingSpeed
1	3542	2025-12-08	1.11586206896551	HKQuantityTypeIdentifierWalkingSpeed
1	3543	2025-12-09	1.1571875	HKQuantityTypeIdentifierWalkingSpeed
1	3544	2025-12-10	1.1308	HKQuantityTypeIdentifierWalkingSpeed
1	3545	2025-12-11	1.30999999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3546	2025-12-12	1.15101694915254	HKQuantityTypeIdentifierWalkingSpeed
1	3547	2025-12-13	1.15214285714285	HKQuantityTypeIdentifierWalkingSpeed
1	3548	2025-12-14	1.11725	HKQuantityTypeIdentifierWalkingSpeed
1	3549	2025-12-15	1.24209302325581	HKQuantityTypeIdentifierWalkingSpeed
1	3550	2025-12-16	1.19777777777777	HKQuantityTypeIdentifierWalkingSpeed
1	3551	2025-12-17	1.14744186046511	HKQuantityTypeIdentifierWalkingSpeed
1	3552	2025-12-18	1.245	HKQuantityTypeIdentifierWalkingSpeed
1	3553	2025-12-19	1.21119047619047	HKQuantityTypeIdentifierWalkingSpeed
1	3554	2025-12-20	1.11359375	HKQuantityTypeIdentifierWalkingSpeed
1	3555	2025-12-21	1.25	HKQuantityTypeIdentifierWalkingSpeed
1	3556	2025-12-22	1.1452	HKQuantityTypeIdentifierWalkingSpeed
1	3557	2025-12-23	1.16227848101265	HKQuantityTypeIdentifierWalkingSpeed
1	3558	2025-12-24	1.09411764705882	HKQuantityTypeIdentifierWalkingSpeed
1	3559	2025-12-25	0.921428571428571	HKQuantityTypeIdentifierWalkingSpeed
1	3560	2025-12-26	1.025	HKQuantityTypeIdentifierWalkingSpeed
1	3561	2025-12-27	0.975714285714285	HKQuantityTypeIdentifierWalkingSpeed
1	3562	2025-12-28	1.040625	HKQuantityTypeIdentifierWalkingSpeed
1	3563	2025-12-29	1.09833333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3564	2025-12-30	1.02106382978723	HKQuantityTypeIdentifierWalkingSpeed
1	3565	2025-12-31	1.1231884057971	HKQuantityTypeIdentifierWalkingSpeed
1	3566	2026-01-01	1.14481481481481	HKQuantityTypeIdentifierWalkingSpeed
1	3567	2026-01-02	1.16666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3568	2026-01-03	1.48	HKQuantityTypeIdentifierWalkingSpeed
1	3569	2026-01-04	1.29	HKQuantityTypeIdentifierWalkingSpeed
1	3570	2026-01-05	0.986	HKQuantityTypeIdentifierWalkingSpeed
1	3571	2026-01-06	1.08222222222222	HKQuantityTypeIdentifierWalkingSpeed
1	3572	2026-01-07	1.148	HKQuantityTypeIdentifierWalkingSpeed
1	3573	2026-01-08	1.35	HKQuantityTypeIdentifierWalkingSpeed
1	3574	2026-01-09	1.01615384615384	HKQuantityTypeIdentifierWalkingSpeed
1	3575	2026-01-10	0.789999999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3576	2026-01-11	1.04428571428571	HKQuantityTypeIdentifierWalkingSpeed
1	3577	2026-01-12	1.32379310344827	HKQuantityTypeIdentifierWalkingSpeed
1	3578	2026-01-13	1.21081081081081	HKQuantityTypeIdentifierWalkingSpeed
1	3579	2026-01-14	1.25169811320754	HKQuantityTypeIdentifierWalkingSpeed
1	3580	2026-01-15	1.24864864864864	HKQuantityTypeIdentifierWalkingSpeed
1	3581	2026-01-16	1.1425	HKQuantityTypeIdentifierWalkingSpeed
1	3582	2026-01-17	1.01857142857142	HKQuantityTypeIdentifierWalkingSpeed
1	3583	2026-01-18	1.01655172413793	HKQuantityTypeIdentifierWalkingSpeed
1	3584	2026-01-19	1.30482758620689	HKQuantityTypeIdentifierWalkingSpeed
1	3585	2026-01-20	1.28928571428571	HKQuantityTypeIdentifierWalkingSpeed
1	3586	2026-01-21	1.23588235294117	HKQuantityTypeIdentifierWalkingSpeed
1	3587	2026-01-22	1.2025	HKQuantityTypeIdentifierWalkingSpeed
1	3588	2026-01-23	1.23981818181818	HKQuantityTypeIdentifierWalkingSpeed
1	3589	2026-01-24	0.98095238095238	HKQuantityTypeIdentifierWalkingSpeed
1	3590	2026-01-25	1.01999999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3591	2026-01-26	1.22333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3592	2026-01-27	1.17589743589743	HKQuantityTypeIdentifierWalkingSpeed
1	3593	2026-01-28	1.19714285714285	HKQuantityTypeIdentifierWalkingSpeed
1	3594	2026-01-29	1.01142857142857	HKQuantityTypeIdentifierWalkingSpeed
1	3595	2026-01-30	1.09246153846153	HKQuantityTypeIdentifierWalkingSpeed
1	3596	2026-01-31	1.1308	HKQuantityTypeIdentifierWalkingSpeed
1	3597	2026-02-01	1.03545454545454	HKQuantityTypeIdentifierWalkingSpeed
1	3598	2026-02-02	1.17793103448275	HKQuantityTypeIdentifierWalkingSpeed
1	3599	2026-02-03	1.22633333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3600	2026-02-04	1.25227272727272	HKQuantityTypeIdentifierWalkingSpeed
1	3601	2026-02-05	1.1115	HKQuantityTypeIdentifierWalkingSpeed
1	3602	2026-02-06	1.15558823529411	HKQuantityTypeIdentifierWalkingSpeed
1	3603	2026-02-07	1.061	HKQuantityTypeIdentifierWalkingSpeed
1	3604	2026-02-08	1.1475	HKQuantityTypeIdentifierWalkingSpeed
1	3605	2026-02-09	1.14635714285714	HKQuantityTypeIdentifierWalkingSpeed
1	3606	2026-02-10	1.07429629629629	HKQuantityTypeIdentifierWalkingSpeed
1	3607	2026-02-11	1.08765957446808	HKQuantityTypeIdentifierWalkingSpeed
1	3608	2026-02-12	1.16585365853658	HKQuantityTypeIdentifierWalkingSpeed
1	3609	2026-02-13	1.13046511627906	HKQuantityTypeIdentifierWalkingSpeed
1	3610	2026-02-14	1.11047619047619	HKQuantityTypeIdentifierWalkingSpeed
1	3611	2026-02-15	1.23024390243902	HKQuantityTypeIdentifierWalkingSpeed
1	3612	2026-02-16	1.17294117647058	HKQuantityTypeIdentifierWalkingSpeed
1	3613	2026-02-17	1.13136363636363	HKQuantityTypeIdentifierWalkingSpeed
1	3614	2026-02-18	1.12684210526315	HKQuantityTypeIdentifierWalkingSpeed
1	3615	2026-02-19	1.10444444444444	HKQuantityTypeIdentifierWalkingSpeed
1	3616	2026-02-20	1.19783783783783	HKQuantityTypeIdentifierWalkingSpeed
1	3617	2026-02-21	0.827435897435897	HKQuantityTypeIdentifierWalkingSpeed
1	3618	2026-02-22	1.17944444444444	HKQuantityTypeIdentifierWalkingSpeed
1	3619	2026-02-23	1.20333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3620	2026-02-24	1.172	HKQuantityTypeIdentifierWalkingSpeed
1	3621	2026-02-25	1.09258064516129	HKQuantityTypeIdentifierWalkingSpeed
1	3622	2026-02-26	1.13846153846153	HKQuantityTypeIdentifierWalkingSpeed
1	3623	2026-02-27	1.21756756756756	HKQuantityTypeIdentifierWalkingSpeed
1	3624	2026-02-28	1.11	HKQuantityTypeIdentifierWalkingSpeed
1	3625	2026-03-01	1.19111111111111	HKQuantityTypeIdentifierWalkingSpeed
1	3626	2026-03-02	1.21871794871794	HKQuantityTypeIdentifierWalkingSpeed
1	3627	2026-03-03	1.19699999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3628	2026-03-04	1.10371794871794	HKQuantityTypeIdentifierWalkingSpeed
1	3629	2026-03-05	1.13903225806451	HKQuantityTypeIdentifierWalkingSpeed
1	3630	2026-03-06	1.11735294117647	HKQuantityTypeIdentifierWalkingSpeed
1	3631	2026-03-07	1.04666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3632	2026-03-08	1.18647058823529	HKQuantityTypeIdentifierWalkingSpeed
1	3633	2026-03-09	1.15666666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3634	2026-03-10	1.17689655172413	HKQuantityTypeIdentifierWalkingSpeed
1	3635	2026-03-11	1.14111111111111	HKQuantityTypeIdentifierWalkingSpeed
1	3636	2026-03-12	1.19838709677419	HKQuantityTypeIdentifierWalkingSpeed
1	3637	2026-03-13	1.18966666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3638	2026-03-14	1.037	HKQuantityTypeIdentifierWalkingSpeed
1	3639	2026-03-15	1.15727272727272	HKQuantityTypeIdentifierWalkingSpeed
1	3640	2026-03-16	1.19792452830188	HKQuantityTypeIdentifierWalkingSpeed
1	3641	2026-03-17	1.20241379310344	HKQuantityTypeIdentifierWalkingSpeed
1	3642	2026-03-18	1.24847826086956	HKQuantityTypeIdentifierWalkingSpeed
1	3643	2026-03-19	1.21888888888888	HKQuantityTypeIdentifierWalkingSpeed
1	3644	2026-03-20	1.16285714285714	HKQuantityTypeIdentifierWalkingSpeed
1	3645	2026-03-21	1.18866666666666	HKQuantityTypeIdentifierWalkingSpeed
1	3646	2026-03-22	1.05052631578947	HKQuantityTypeIdentifierWalkingSpeed
1	3647	2026-03-23	1.1855	HKQuantityTypeIdentifierWalkingSpeed
1	3648	2026-03-24	1.16525	HKQuantityTypeIdentifierWalkingSpeed
1	3649	2026-03-25	1.23325581395348	HKQuantityTypeIdentifierWalkingSpeed
1	3650	2026-03-26	1.21954545454545	HKQuantityTypeIdentifierWalkingSpeed
1	3651	2026-03-27	1.22565217391304	HKQuantityTypeIdentifierWalkingSpeed
1	3652	2026-03-28	1.1275	HKQuantityTypeIdentifierWalkingSpeed
1	3653	2026-03-29	1.10578947368421	HKQuantityTypeIdentifierWalkingSpeed
1	3654	2026-03-30	1.26877551020408	HKQuantityTypeIdentifierWalkingSpeed
1	3655	2026-03-31	1.3071875	HKQuantityTypeIdentifierWalkingSpeed
1	3656	2026-04-01	1.18549999999999	HKQuantityTypeIdentifierWalkingSpeed
1	3657	2026-04-02	1.1509375	HKQuantityTypeIdentifierWalkingSpeed
1	3658	2026-04-03	1.02192307692307	HKQuantityTypeIdentifierWalkingSpeed
1	3659	2026-04-04	0.921333333333333	HKQuantityTypeIdentifierWalkingSpeed
1	3660	2026-04-05	1.07128	HKQuantityTypeIdentifierWalkingSpeed
1	3661	2026-04-06	1.02241379310344	HKQuantityTypeIdentifierWalkingSpeed
1	3662	2026-04-07	1.055	HKQuantityTypeIdentifierWalkingSpeed
1	3663	2026-04-08	0.984	HKQuantityTypeIdentifierWalkingSpeed
1	3664	2026-04-09	1.20318181818181	HKQuantityTypeIdentifierWalkingSpeed
1	3665	2026-04-10	1.1321875	HKQuantityTypeIdentifierWalkingSpeed
1	3666	2026-04-11	1.2135	HKQuantityTypeIdentifierWalkingSpeed
1	3667	2026-04-12	1.1380487804878	HKQuantityTypeIdentifierWalkingSpeed
1	3668	2026-04-13	1.22641509433962	HKQuantityTypeIdentifierWalkingSpeed
1	3669	2026-04-14	1.239	HKQuantityTypeIdentifierWalkingSpeed
1	3670	2026-04-15	1.338	HKQuantityTypeIdentifierWalkingSpeed
1	3671	2026-04-16	1.1536	HKQuantityTypeIdentifierWalkingSpeed
1	3672	2026-04-17	1.14	HKQuantityTypeIdentifierWalkingSpeed
1	3673	2026-04-18	1.24918918918918	HKQuantityTypeIdentifierWalkingSpeed
1	3674	2026-04-19	0.993939393939394	HKQuantityTypeIdentifierWalkingSpeed
1	3675	2026-04-20	1.20814814814814	HKQuantityTypeIdentifierWalkingSpeed
1	3676	2026-04-21	1.30939393939393	HKQuantityTypeIdentifierWalkingSpeed
1	3677	2026-04-22	1.19571428571428	HKQuantityTypeIdentifierWalkingSpeed
1	3678	2026-04-23	1.13065217391304	HKQuantityTypeIdentifierWalkingSpeed
1	3679	2026-04-24	1.2870909090909	HKQuantityTypeIdentifierWalkingSpeed
1	3680	2026-04-25	0.962121212121212	HKQuantityTypeIdentifierWalkingSpeed
1	3681	2026-04-26	0.881538461538461	HKQuantityTypeIdentifierWalkingSpeed
1	3682	2026-04-27	1.16116279069767	HKQuantityTypeIdentifierWalkingSpeed
1	3683	2026-04-28	1.22935483870967	HKQuantityTypeIdentifierWalkingSpeed
1	3684	2026-04-29	1.28882352941176	HKQuantityTypeIdentifierWalkingSpeed
1	3685	2025-06-01	0.603636363636363	HKQuantityTypeIdentifierWalkingStepLength
1	3686	2025-06-02	0.7	HKQuantityTypeIdentifierWalkingStepLength
1	3687	2025-06-03	0.701666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3688	2025-06-04	0.688958333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3689	2025-06-05	0.61875	HKQuantityTypeIdentifierWalkingStepLength
1	3690	2025-06-06	0.6988	HKQuantityTypeIdentifierWalkingStepLength
1	3691	2025-06-07	0.572857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3692	2025-06-08	0.587065217391304	HKQuantityTypeIdentifierWalkingStepLength
1	3693	2025-06-09	0.529999999999999	HKQuantityTypeIdentifierWalkingStepLength
1	3694	2025-06-10	0.72590909090909	HKQuantityTypeIdentifierWalkingStepLength
1	3695	2025-06-11	0.706101694915254	HKQuantityTypeIdentifierWalkingStepLength
1	3696	2025-06-12	0.569	HKQuantityTypeIdentifierWalkingStepLength
1	3697	2025-06-13	0.658461538461538	HKQuantityTypeIdentifierWalkingStepLength
1	3698	2025-06-14	0.633170731707317	HKQuantityTypeIdentifierWalkingStepLength
1	3699	2025-06-15	0.62886075949367	HKQuantityTypeIdentifierWalkingStepLength
1	3700	2025-06-16	0.644516129032258	HKQuantityTypeIdentifierWalkingStepLength
1	3701	2025-06-17	0.593859649122807	HKQuantityTypeIdentifierWalkingStepLength
1	3702	2025-06-18	0.578676470588235	HKQuantityTypeIdentifierWalkingStepLength
1	3703	2025-06-19	0.619210526315789	HKQuantityTypeIdentifierWalkingStepLength
1	3704	2025-06-20	0.625357142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3705	2025-06-21	0.591515151515151	HKQuantityTypeIdentifierWalkingStepLength
1	3706	2025-06-22	0.608333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3707	2025-06-23	0.659142857142857	HKQuantityTypeIdentifierWalkingStepLength
1	3708	2025-06-24	0.653333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3709	2025-06-25	0.566875	HKQuantityTypeIdentifierWalkingStepLength
1	3710	2025-06-26	0.699230769230769	HKQuantityTypeIdentifierWalkingStepLength
1	3711	2025-06-27	0.627272727272727	HKQuantityTypeIdentifierWalkingStepLength
1	3712	2025-06-28	0.65	HKQuantityTypeIdentifierWalkingStepLength
1	3713	2025-06-29	0.650357142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3714	2025-06-30	0.610243902439024	HKQuantityTypeIdentifierWalkingStepLength
1	3715	2025-07-01	0.606086956521739	HKQuantityTypeIdentifierWalkingStepLength
1	3716	2025-07-02	0.526666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3717	2025-07-03	0.643461538461538	HKQuantityTypeIdentifierWalkingStepLength
1	3718	2025-07-04	0.643658536585365	HKQuantityTypeIdentifierWalkingStepLength
1	3719	2025-07-05	0.63516129032258	HKQuantityTypeIdentifierWalkingStepLength
1	3720	2025-07-06	0.587096774193548	HKQuantityTypeIdentifierWalkingStepLength
1	3721	2025-07-07	0.611864406779661	HKQuantityTypeIdentifierWalkingStepLength
1	3722	2025-07-08	0.621	HKQuantityTypeIdentifierWalkingStepLength
1	3723	2025-07-09	0.737499999999999	HKQuantityTypeIdentifierWalkingStepLength
1	3724	2025-07-10	0.59	HKQuantityTypeIdentifierWalkingStepLength
1	3725	2025-07-11	0.642758620689655	HKQuantityTypeIdentifierWalkingStepLength
1	3726	2025-07-12	0.5936	HKQuantityTypeIdentifierWalkingStepLength
1	3727	2025-07-13	0.656470588235294	HKQuantityTypeIdentifierWalkingStepLength
1	3728	2025-07-14	0.640357142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3729	2025-07-15	0.603571428571428	HKQuantityTypeIdentifierWalkingStepLength
1	3730	2025-07-16	0.735	HKQuantityTypeIdentifierWalkingStepLength
1	3731	2025-07-17	0.641363636363636	HKQuantityTypeIdentifierWalkingStepLength
1	3732	2025-07-18	0.676206896551724	HKQuantityTypeIdentifierWalkingStepLength
1	3733	2025-07-19	0.616666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3734	2025-07-20	0.566129032258064	HKQuantityTypeIdentifierWalkingStepLength
1	3735	2025-07-21	0.64125	HKQuantityTypeIdentifierWalkingStepLength
1	3736	2025-07-22	0.601923076923076	HKQuantityTypeIdentifierWalkingStepLength
1	3737	2025-07-23	0.660952380952381	HKQuantityTypeIdentifierWalkingStepLength
1	3738	2025-07-24	0.568571428571428	HKQuantityTypeIdentifierWalkingStepLength
1	3739	2025-07-25	0.589574468085106	HKQuantityTypeIdentifierWalkingStepLength
1	3740	2025-07-26	0.617575757575757	HKQuantityTypeIdentifierWalkingStepLength
1	3741	2025-07-27	0.611944444444444	HKQuantityTypeIdentifierWalkingStepLength
1	3742	2025-07-28	0.688076923076923	HKQuantityTypeIdentifierWalkingStepLength
1	3743	2025-07-29	0.669361702127659	HKQuantityTypeIdentifierWalkingStepLength
1	3744	2025-07-30	0.650422535211267	HKQuantityTypeIdentifierWalkingStepLength
1	3745	2025-07-31	0.632767857142857	HKQuantityTypeIdentifierWalkingStepLength
1	3746	2025-08-01	0.658524590163934	HKQuantityTypeIdentifierWalkingStepLength
1	3747	2025-08-02	0.610714285714285	HKQuantityTypeIdentifierWalkingStepLength
1	3748	2025-08-03	0.61075	HKQuantityTypeIdentifierWalkingStepLength
1	3749	2025-08-04	0.660588235294117	HKQuantityTypeIdentifierWalkingStepLength
1	3750	2025-08-05	0.698658536585365	HKQuantityTypeIdentifierWalkingStepLength
1	3751	2025-08-06	0.662142857142857	HKQuantityTypeIdentifierWalkingStepLength
1	3752	2025-08-07	0.647407407407407	HKQuantityTypeIdentifierWalkingStepLength
1	3753	2025-08-08	0.680232558139534	HKQuantityTypeIdentifierWalkingStepLength
1	3754	2025-08-09	0.641578947368421	HKQuantityTypeIdentifierWalkingStepLength
1	3755	2025-08-10	0.647721518987341	HKQuantityTypeIdentifierWalkingStepLength
1	3756	2025-08-11	0.651538461538461	HKQuantityTypeIdentifierWalkingStepLength
1	3757	2025-08-12	0.65	HKQuantityTypeIdentifierWalkingStepLength
1	3758	2025-08-13	0.640882352941176	HKQuantityTypeIdentifierWalkingStepLength
1	3759	2025-08-14	0.613255813953488	HKQuantityTypeIdentifierWalkingStepLength
1	3760	2025-08-15	0.692903225806451	HKQuantityTypeIdentifierWalkingStepLength
1	3761	2025-08-16	0.650625	HKQuantityTypeIdentifierWalkingStepLength
1	3762	2025-08-17	0.609076923076923	HKQuantityTypeIdentifierWalkingStepLength
1	3763	2025-08-18	0.6722	HKQuantityTypeIdentifierWalkingStepLength
1	3764	2025-08-19	0.664237288135593	HKQuantityTypeIdentifierWalkingStepLength
1	3765	2025-08-20	0.682857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3766	2025-08-21	0.683571428571428	HKQuantityTypeIdentifierWalkingStepLength
1	3767	2025-08-22	0.712499999999999	HKQuantityTypeIdentifierWalkingStepLength
1	3768	2025-08-23	0.692888888888888	HKQuantityTypeIdentifierWalkingStepLength
1	3769	2025-08-24	0.626944444444444	HKQuantityTypeIdentifierWalkingStepLength
1	3770	2025-08-25	0.736363636363636	HKQuantityTypeIdentifierWalkingStepLength
1	3771	2025-08-26	0.6853125	HKQuantityTypeIdentifierWalkingStepLength
1	3772	2025-08-27	0.683018867924528	HKQuantityTypeIdentifierWalkingStepLength
1	3773	2025-08-28	0.72	HKQuantityTypeIdentifierWalkingStepLength
1	3774	2025-08-29	0.678888888888889	HKQuantityTypeIdentifierWalkingStepLength
1	3775	2025-08-30	0.657631578947368	HKQuantityTypeIdentifierWalkingStepLength
1	3776	2025-08-31	0.6165	HKQuantityTypeIdentifierWalkingStepLength
1	3777	2025-09-01	0.678888888888888	HKQuantityTypeIdentifierWalkingStepLength
1	3778	2025-09-02	0.618461538461538	HKQuantityTypeIdentifierWalkingStepLength
1	3779	2025-09-03	0.683684210526315	HKQuantityTypeIdentifierWalkingStepLength
1	3780	2025-09-04	0.63	HKQuantityTypeIdentifierWalkingStepLength
1	3781	2025-09-05	0.607468354430379	HKQuantityTypeIdentifierWalkingStepLength
1	3782	2025-09-06	0.626170212765957	HKQuantityTypeIdentifierWalkingStepLength
1	3783	2025-09-07	0.569423076923076	HKQuantityTypeIdentifierWalkingStepLength
1	3784	2025-09-08	0.697575757575757	HKQuantityTypeIdentifierWalkingStepLength
1	3785	2025-09-09	0.672702702702702	HKQuantityTypeIdentifierWalkingStepLength
1	3786	2025-09-10	0.711499999999999	HKQuantityTypeIdentifierWalkingStepLength
1	3787	2025-09-11	0.641363636363636	HKQuantityTypeIdentifierWalkingStepLength
1	3788	2025-09-12	0.624571428571428	HKQuantityTypeIdentifierWalkingStepLength
1	3789	2025-09-13	0.503333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3790	2025-09-14	0.59391304347826	HKQuantityTypeIdentifierWalkingStepLength
1	3791	2025-09-15	0.62125	HKQuantityTypeIdentifierWalkingStepLength
1	3792	2025-09-16	0.639230769230769	HKQuantityTypeIdentifierWalkingStepLength
1	3793	2025-09-17	0.675641025641025	HKQuantityTypeIdentifierWalkingStepLength
1	3794	2025-09-18	0.633	HKQuantityTypeIdentifierWalkingStepLength
1	3795	2025-09-19	0.669130434782608	HKQuantityTypeIdentifierWalkingStepLength
1	3796	2025-09-20	0.606140350877193	HKQuantityTypeIdentifierWalkingStepLength
1	3797	2025-09-21	0.574117647058823	HKQuantityTypeIdentifierWalkingStepLength
1	3798	2025-09-22	0.654705882352941	HKQuantityTypeIdentifierWalkingStepLength
1	3799	2025-09-23	0.65858407079646	HKQuantityTypeIdentifierWalkingStepLength
1	3800	2025-09-24	0.665	HKQuantityTypeIdentifierWalkingStepLength
1	3801	2025-09-25	0.699130434782608	HKQuantityTypeIdentifierWalkingStepLength
1	3802	2025-09-26	0.668695652173913	HKQuantityTypeIdentifierWalkingStepLength
1	3803	2025-09-27	0.665	HKQuantityTypeIdentifierWalkingStepLength
1	3804	2025-09-28	0.636517857142857	HKQuantityTypeIdentifierWalkingStepLength
1	3805	2025-09-29	0.712444444444444	HKQuantityTypeIdentifierWalkingStepLength
1	3806	2025-09-30	0.673076923076923	HKQuantityTypeIdentifierWalkingStepLength
1	3807	2025-10-01	0.735405405405405	HKQuantityTypeIdentifierWalkingStepLength
1	3808	2025-10-02	0.722222222222222	HKQuantityTypeIdentifierWalkingStepLength
1	3809	2025-10-03	0.698285714285714	HKQuantityTypeIdentifierWalkingStepLength
1	3810	2025-10-04	0.597083333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3811	2025-10-05	0.573333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3812	2025-10-06	0.749444444444444	HKQuantityTypeIdentifierWalkingStepLength
1	3813	2025-10-07	0.69780487804878	HKQuantityTypeIdentifierWalkingStepLength
1	3814	2025-10-08	0.689777777777777	HKQuantityTypeIdentifierWalkingStepLength
1	3815	2025-10-09	0.716578947368421	HKQuantityTypeIdentifierWalkingStepLength
1	3816	2025-10-10	0.651	HKQuantityTypeIdentifierWalkingStepLength
1	3817	2025-10-11	0.615833333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3818	2025-10-12	0.635079365079365	HKQuantityTypeIdentifierWalkingStepLength
1	3819	2025-10-13	0.732173913043478	HKQuantityTypeIdentifierWalkingStepLength
1	3820	2025-10-14	0.6525	HKQuantityTypeIdentifierWalkingStepLength
1	3821	2025-10-15	0.72551724137931	HKQuantityTypeIdentifierWalkingStepLength
1	3822	2025-10-16	0.7484	HKQuantityTypeIdentifierWalkingStepLength
1	3823	2025-10-17	0.655555555555555	HKQuantityTypeIdentifierWalkingStepLength
1	3824	2025-10-18	0.643516483516483	HKQuantityTypeIdentifierWalkingStepLength
1	3825	2025-10-19	0.596428571428571	HKQuantityTypeIdentifierWalkingStepLength
1	3826	2025-10-20	0.726086956521739	HKQuantityTypeIdentifierWalkingStepLength
1	3827	2025-10-21	0.712727272727272	HKQuantityTypeIdentifierWalkingStepLength
1	3828	2025-10-22	0.68	HKQuantityTypeIdentifierWalkingStepLength
1	3829	2025-10-23	0.612469135802469	HKQuantityTypeIdentifierWalkingStepLength
1	3830	2025-10-24	0.605321100917431	HKQuantityTypeIdentifierWalkingStepLength
1	3831	2025-10-25	0.651530054644808	HKQuantityTypeIdentifierWalkingStepLength
1	3832	2025-10-26	0.60625	HKQuantityTypeIdentifierWalkingStepLength
1	3833	2025-10-27	0.705862068965517	HKQuantityTypeIdentifierWalkingStepLength
1	3834	2025-10-28	0.749259259259259	HKQuantityTypeIdentifierWalkingStepLength
1	3835	2025-10-29	0.731627906976744	HKQuantityTypeIdentifierWalkingStepLength
1	3836	2025-10-30	0.712307692307692	HKQuantityTypeIdentifierWalkingStepLength
1	3837	2025-10-31	0.689736842105263	HKQuantityTypeIdentifierWalkingStepLength
1	3838	2025-11-01	0.652857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3839	2025-11-02	0.669787234042553	HKQuantityTypeIdentifierWalkingStepLength
1	3840	2025-11-03	0.705531914893617	HKQuantityTypeIdentifierWalkingStepLength
1	3841	2025-11-04	0.673333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3842	2025-11-05	0.699166666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3843	2025-11-06	0.705555555555555	HKQuantityTypeIdentifierWalkingStepLength
1	3844	2025-11-07	0.6559375	HKQuantityTypeIdentifierWalkingStepLength
1	3845	2025-11-08	0.630882352941176	HKQuantityTypeIdentifierWalkingStepLength
1	3846	2025-11-09	0.654821428571428	HKQuantityTypeIdentifierWalkingStepLength
1	3847	2025-11-10	0.669696969696969	HKQuantityTypeIdentifierWalkingStepLength
1	3848	2025-11-11	0.656428571428571	HKQuantityTypeIdentifierWalkingStepLength
1	3849	2025-11-12	0.683225806451612	HKQuantityTypeIdentifierWalkingStepLength
1	3850	2025-11-13	0.6848	HKQuantityTypeIdentifierWalkingStepLength
1	3851	2025-11-14	0.62925	HKQuantityTypeIdentifierWalkingStepLength
1	3852	2025-11-15	0.645142857142857	HKQuantityTypeIdentifierWalkingStepLength
1	3853	2025-11-16	0.643260869565217	HKQuantityTypeIdentifierWalkingStepLength
1	3854	2025-11-17	0.634464285714285	HKQuantityTypeIdentifierWalkingStepLength
1	3855	2025-11-18	0.6803125	HKQuantityTypeIdentifierWalkingStepLength
1	3856	2025-11-19	0.703170731707317	HKQuantityTypeIdentifierWalkingStepLength
1	3857	2025-11-20	0.679411764705882	HKQuantityTypeIdentifierWalkingStepLength
1	3858	2025-11-21	0.648148148148148	HKQuantityTypeIdentifierWalkingStepLength
1	3859	2025-11-22	0.6544	HKQuantityTypeIdentifierWalkingStepLength
1	3860	2025-11-23	0.663684210526315	HKQuantityTypeIdentifierWalkingStepLength
1	3861	2025-11-24	0.682	HKQuantityTypeIdentifierWalkingStepLength
1	3862	2025-11-25	0.69625	HKQuantityTypeIdentifierWalkingStepLength
1	3863	2025-11-26	0.665277777777777	HKQuantityTypeIdentifierWalkingStepLength
1	3864	2025-11-27	0.675681818181818	HKQuantityTypeIdentifierWalkingStepLength
1	3865	2025-11-28	0.653863636363636	HKQuantityTypeIdentifierWalkingStepLength
1	3866	2025-11-29	0.64081081081081	HKQuantityTypeIdentifierWalkingStepLength
1	3867	2025-11-30	0.6554	HKQuantityTypeIdentifierWalkingStepLength
1	3868	2025-12-01	0.69625	HKQuantityTypeIdentifierWalkingStepLength
1	3869	2025-12-02	0.642258064516129	HKQuantityTypeIdentifierWalkingStepLength
1	3870	2025-12-03	0.65	HKQuantityTypeIdentifierWalkingStepLength
1	3871	2025-12-04	0.621118881118881	HKQuantityTypeIdentifierWalkingStepLength
1	3872	2025-12-05	0.681451612903225	HKQuantityTypeIdentifierWalkingStepLength
1	3873	2025-12-06	0.610571428571428	HKQuantityTypeIdentifierWalkingStepLength
1	3874	2025-12-07	0.711904761904761	HKQuantityTypeIdentifierWalkingStepLength
1	3875	2025-12-08	0.636551724137931	HKQuantityTypeIdentifierWalkingStepLength
1	3876	2025-12-09	0.64	HKQuantityTypeIdentifierWalkingStepLength
1	3877	2025-12-10	0.666133333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3878	2025-12-11	0.722142857142857	HKQuantityTypeIdentifierWalkingStepLength
1	3879	2025-12-12	0.639661016949152	HKQuantityTypeIdentifierWalkingStepLength
1	3880	2025-12-13	0.619285714285714	HKQuantityTypeIdentifierWalkingStepLength
1	3881	2025-12-14	0.671	HKQuantityTypeIdentifierWalkingStepLength
1	3882	2025-12-15	0.681162790697674	HKQuantityTypeIdentifierWalkingStepLength
1	3883	2025-12-16	0.665925925925925	HKQuantityTypeIdentifierWalkingStepLength
1	3884	2025-12-17	0.637906976744186	HKQuantityTypeIdentifierWalkingStepLength
1	3885	2025-12-18	0.678888888888888	HKQuantityTypeIdentifierWalkingStepLength
1	3886	2025-12-19	0.67547619047619	HKQuantityTypeIdentifierWalkingStepLength
1	3887	2025-12-20	0.63546875	HKQuantityTypeIdentifierWalkingStepLength
1	3888	2025-12-21	0.705833333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3889	2025-12-22	0.633599999999999	HKQuantityTypeIdentifierWalkingStepLength
1	3890	2025-12-23	0.64886075949367	HKQuantityTypeIdentifierWalkingStepLength
1	3891	2025-12-24	0.585882352941176	HKQuantityTypeIdentifierWalkingStepLength
1	3892	2025-12-25	0.571714285714285	HKQuantityTypeIdentifierWalkingStepLength
1	3893	2025-12-26	0.59625	HKQuantityTypeIdentifierWalkingStepLength
1	3894	2025-12-27	0.592857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3895	2025-12-28	0.631875	HKQuantityTypeIdentifierWalkingStepLength
1	3896	2025-12-29	0.644722222222222	HKQuantityTypeIdentifierWalkingStepLength
1	3897	2025-12-30	0.621914893617021	HKQuantityTypeIdentifierWalkingStepLength
1	3898	2025-12-31	0.656666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3899	2026-01-01	0.669629629629629	HKQuantityTypeIdentifierWalkingStepLength
1	3900	2026-01-02	0.648888888888888	HKQuantityTypeIdentifierWalkingStepLength
1	3901	2026-01-03	0.78	HKQuantityTypeIdentifierWalkingStepLength
1	3902	2026-01-04	0.745	HKQuantityTypeIdentifierWalkingStepLength
1	3903	2026-01-05	0.604	HKQuantityTypeIdentifierWalkingStepLength
1	3904	2026-01-06	0.604444444444444	HKQuantityTypeIdentifierWalkingStepLength
1	3905	2026-01-07	0.668857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3906	2026-01-08	0.7125	HKQuantityTypeIdentifierWalkingStepLength
1	3907	2026-01-09	0.605384615384615	HKQuantityTypeIdentifierWalkingStepLength
1	3908	2026-01-10	0.45	HKQuantityTypeIdentifierWalkingStepLength
1	3909	2026-01-11	0.598571428571428	HKQuantityTypeIdentifierWalkingStepLength
1	3910	2026-01-12	0.725172413793103	HKQuantityTypeIdentifierWalkingStepLength
1	3911	2026-01-13	0.681621621621621	HKQuantityTypeIdentifierWalkingStepLength
1	3912	2026-01-14	0.684716981132075	HKQuantityTypeIdentifierWalkingStepLength
1	3913	2026-01-15	0.706216216216216	HKQuantityTypeIdentifierWalkingStepLength
1	3914	2026-01-16	0.676973684210526	HKQuantityTypeIdentifierWalkingStepLength
1	3915	2026-01-17	0.611428571428571	HKQuantityTypeIdentifierWalkingStepLength
1	3916	2026-01-18	0.608275862068965	HKQuantityTypeIdentifierWalkingStepLength
1	3917	2026-01-19	0.707586206896551	HKQuantityTypeIdentifierWalkingStepLength
1	3918	2026-01-20	0.712857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3919	2026-01-21	0.694705882352941	HKQuantityTypeIdentifierWalkingStepLength
1	3920	2026-01-22	0.6578125	HKQuantityTypeIdentifierWalkingStepLength
1	3921	2026-01-23	0.691272727272727	HKQuantityTypeIdentifierWalkingStepLength
1	3922	2026-01-24	0.59	HKQuantityTypeIdentifierWalkingStepLength
1	3923	2026-01-25	0.513333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3924	2026-01-26	0.660666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3925	2026-01-27	0.655641025641025	HKQuantityTypeIdentifierWalkingStepLength
1	3926	2026-01-28	0.677142857142857	HKQuantityTypeIdentifierWalkingStepLength
1	3927	2026-01-29	0.595714285714285	HKQuantityTypeIdentifierWalkingStepLength
1	3928	2026-01-30	0.64676923076923	HKQuantityTypeIdentifierWalkingStepLength
1	3929	2026-01-31	0.644	HKQuantityTypeIdentifierWalkingStepLength
1	3930	2026-02-01	0.59090909090909	HKQuantityTypeIdentifierWalkingStepLength
1	3931	2026-02-02	0.653448275862069	HKQuantityTypeIdentifierWalkingStepLength
1	3932	2026-02-03	0.679666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3933	2026-02-04	0.688181818181818	HKQuantityTypeIdentifierWalkingStepLength
1	3934	2026-02-05	0.6435	HKQuantityTypeIdentifierWalkingStepLength
1	3935	2026-02-06	0.656176470588235	HKQuantityTypeIdentifierWalkingStepLength
1	3936	2026-02-07	0.622	HKQuantityTypeIdentifierWalkingStepLength
1	3937	2026-02-08	0.667083333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3938	2026-02-09	0.688	HKQuantityTypeIdentifierWalkingStepLength
1	3939	2026-02-10	0.65	HKQuantityTypeIdentifierWalkingStepLength
1	3940	2026-02-11	0.659219858156028	HKQuantityTypeIdentifierWalkingStepLength
1	3941	2026-02-12	0.657073170731707	HKQuantityTypeIdentifierWalkingStepLength
1	3942	2026-02-13	0.632790697674418	HKQuantityTypeIdentifierWalkingStepLength
1	3943	2026-02-14	0.652857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	3944	2026-02-15	0.663658536585365	HKQuantityTypeIdentifierWalkingStepLength
1	3945	2026-02-16	0.689705882352941	HKQuantityTypeIdentifierWalkingStepLength
1	3946	2026-02-17	0.693181818181818	HKQuantityTypeIdentifierWalkingStepLength
1	3947	2026-02-18	0.687368421052631	HKQuantityTypeIdentifierWalkingStepLength
1	3948	2026-02-19	0.658888888888888	HKQuantityTypeIdentifierWalkingStepLength
1	3949	2026-02-20	0.668918918918919	HKQuantityTypeIdentifierWalkingStepLength
1	3950	2026-02-21	0.526666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3951	2026-02-22	0.671111111111111	HKQuantityTypeIdentifierWalkingStepLength
1	3952	2026-02-23	0.706333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3953	2026-02-24	0.69	HKQuantityTypeIdentifierWalkingStepLength
1	3954	2026-02-25	0.645806451612903	HKQuantityTypeIdentifierWalkingStepLength
1	3955	2026-02-26	0.665384615384615	HKQuantityTypeIdentifierWalkingStepLength
1	3956	2026-02-27	0.702972972972972	HKQuantityTypeIdentifierWalkingStepLength
1	3957	2026-02-28	0.624	HKQuantityTypeIdentifierWalkingStepLength
1	3958	2026-03-01	0.661851851851851	HKQuantityTypeIdentifierWalkingStepLength
1	3959	2026-03-02	0.708205128205128	HKQuantityTypeIdentifierWalkingStepLength
1	3960	2026-03-03	0.6755	HKQuantityTypeIdentifierWalkingStepLength
1	3961	2026-03-04	0.651538461538461	HKQuantityTypeIdentifierWalkingStepLength
1	3962	2026-03-05	0.663548387096774	HKQuantityTypeIdentifierWalkingStepLength
1	3963	2026-03-06	0.657058823529411	HKQuantityTypeIdentifierWalkingStepLength
1	3964	2026-03-07	0.62	HKQuantityTypeIdentifierWalkingStepLength
1	3965	2026-03-08	0.647058823529411	HKQuantityTypeIdentifierWalkingStepLength
1	3966	2026-03-09	0.640666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3967	2026-03-10	0.683793103448275	HKQuantityTypeIdentifierWalkingStepLength
1	3968	2026-03-11	0.654999999999999	HKQuantityTypeIdentifierWalkingStepLength
1	3969	2026-03-12	0.698709677419354	HKQuantityTypeIdentifierWalkingStepLength
1	3970	2026-03-13	0.673333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3971	2026-03-14	0.565	HKQuantityTypeIdentifierWalkingStepLength
1	3972	2026-03-15	0.648636363636363	HKQuantityTypeIdentifierWalkingStepLength
1	3973	2026-03-16	0.684528301886792	HKQuantityTypeIdentifierWalkingStepLength
1	3974	2026-03-17	0.672758620689655	HKQuantityTypeIdentifierWalkingStepLength
1	3975	2026-03-18	0.69391304347826	HKQuantityTypeIdentifierWalkingStepLength
1	3976	2026-03-19	0.702962962962963	HKQuantityTypeIdentifierWalkingStepLength
1	3977	2026-03-20	0.636785714285714	HKQuantityTypeIdentifierWalkingStepLength
1	3978	2026-03-21	0.650666666666666	HKQuantityTypeIdentifierWalkingStepLength
1	3979	2026-03-22	0.626842105263157	HKQuantityTypeIdentifierWalkingStepLength
1	3980	2026-03-23	0.686	HKQuantityTypeIdentifierWalkingStepLength
1	3981	2026-03-24	0.667	HKQuantityTypeIdentifierWalkingStepLength
1	3982	2026-03-25	0.690465116279069	HKQuantityTypeIdentifierWalkingStepLength
1	3983	2026-03-26	0.691818181818181	HKQuantityTypeIdentifierWalkingStepLength
1	3984	2026-03-27	0.671739130434782	HKQuantityTypeIdentifierWalkingStepLength
1	3985	2026-03-28	0.62125	HKQuantityTypeIdentifierWalkingStepLength
1	3986	2026-03-29	0.613157894736842	HKQuantityTypeIdentifierWalkingStepLength
1	3987	2026-03-30	0.70734693877551	HKQuantityTypeIdentifierWalkingStepLength
1	3988	2026-03-31	0.7209375	HKQuantityTypeIdentifierWalkingStepLength
1	3989	2026-04-01	0.646	HKQuantityTypeIdentifierWalkingStepLength
1	3990	2026-04-02	0.670625	HKQuantityTypeIdentifierWalkingStepLength
1	3991	2026-04-03	0.608846153846153	HKQuantityTypeIdentifierWalkingStepLength
1	3992	2026-04-04	0.569333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3993	2026-04-05	0.62344	HKQuantityTypeIdentifierWalkingStepLength
1	3994	2026-04-06	0.622758620689655	HKQuantityTypeIdentifierWalkingStepLength
1	3995	2026-04-07	0.595625	HKQuantityTypeIdentifierWalkingStepLength
1	3996	2026-04-08	0.551333333333333	HKQuantityTypeIdentifierWalkingStepLength
1	3997	2026-04-09	0.654090909090909	HKQuantityTypeIdentifierWalkingStepLength
1	3998	2026-04-10	0.6609375	HKQuantityTypeIdentifierWalkingStepLength
1	3999	2026-04-11	0.65875	HKQuantityTypeIdentifierWalkingStepLength
1	4000	2026-04-12	0.652195121951219	HKQuantityTypeIdentifierWalkingStepLength
1	4001	2026-04-13	0.701132075471698	HKQuantityTypeIdentifierWalkingStepLength
1	4002	2026-04-14	0.662	HKQuantityTypeIdentifierWalkingStepLength
1	4003	2026-04-15	0.7155	HKQuantityTypeIdentifierWalkingStepLength
1	4004	2026-04-16	0.6632	HKQuantityTypeIdentifierWalkingStepLength
1	4005	2026-04-17	0.650714285714285	HKQuantityTypeIdentifierWalkingStepLength
1	4006	2026-04-18	0.688918918918918	HKQuantityTypeIdentifierWalkingStepLength
1	4007	2026-04-19	0.602424242424242	HKQuantityTypeIdentifierWalkingStepLength
1	4008	2026-04-20	0.689629629629629	HKQuantityTypeIdentifierWalkingStepLength
1	4009	2026-04-21	0.711818181818181	HKQuantityTypeIdentifierWalkingStepLength
1	4010	2026-04-22	0.642857142857142	HKQuantityTypeIdentifierWalkingStepLength
1	4011	2026-04-23	0.657391304347826	HKQuantityTypeIdentifierWalkingStepLength
1	4012	2026-04-24	0.722727272727272	HKQuantityTypeIdentifierWalkingStepLength
1	4013	2026-04-25	0.586363636363636	HKQuantityTypeIdentifierWalkingStepLength
1	4014	2026-04-26	0.551282051282051	HKQuantityTypeIdentifierWalkingStepLength
1	4015	2026-04-27	0.687209302325581	HKQuantityTypeIdentifierWalkingStepLength
1	4016	2026-04-28	0.678064516129032	HKQuantityTypeIdentifierWalkingStepLength
1	4017	2026-04-29	0.698235294117647	HKQuantityTypeIdentifierWalkingStepLength
\.


--
-- Data for Name: chemotherapy_events; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public.chemotherapy_events (chemo_event_id, timeline_event_id, drug_type, dosage, route, duration_hours, location) FROM stdin;
1	1	Oxaliplatin	85mg/m2	IV	2	Oncology Ward Floor 3
2	2	Oxaliplatin	85mg/m2	IV	2	Oncology Ward Floor 3
3	3	Oxaliplatin	85mg/m2	IV	2	Oncology Ward Floor 3
4	5	Oxaliplatin	85mg/m2	IV	2	Oncology Ward Floor 3
5	6	Oxaliplatin	85mg/m2	IV	2	Oncology Ward Floor 3
\.


--
-- Data for Name: domain_percentages; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public.domain_percentages (percentage_id, entry_date, patient_id, physiological, activity, sleep, self_reported) FROM stdin;
1	2026-04-22	1	45	33	\N	\N
\.


--
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public.events (id, event_id, event_date, notes, doctor_id, title, patient_id) FROM stdin;
1	chemotherapy	2026-02-20	adrian chai 22y male CNS - patient is alert and orientated, GCS 15. Complaining of intermittent nausea and fatigue post chemotherapy treatment. Pain currently 2/10. Patient appears withdrawn at times but engages appropriately with staff and family. GIT - Oral intake reduced due to nausea and altered taste sensation secondary to chemotherapy. Encouraged small frequent meals and increased fluid intake.	12342	Chemotherapy	1
2	chemotherapy	2026-03-06	adrian chai 22y male CNS - patient is alert and orientated, GCS 15. Complaining of nausea post treatment. Pain currently 3/10.	12342	Chemotherapy	1
3	chemotherapy	2026-03-20	adrian chai 22y male CNS - patient is alert and orientated, GCS 15. Complaining of nausea post treatment. Pain currently 3/10.	12342	Chemotherapy	1
5	chemotherapy	2026-04-03	adrian chai 22y male CNS - patient is alert and orientated, GCS 15. Complaining of nausea post treatment. Pain currently 3/10.	12342	Chemotherapy	1
6	chemotherapy	2026-04-17	adrian chai 22y male CNS - patient is alert and orientated, GCS 15. Complaining of nausea post treatment. Pain currently 3/10.	12342	Chemotherapy	1
4	emergency	2026-03-25	adrian chai 22y male admitted to ED for pain and swelling in lower leg. CNS - patient is alert and orientated, GCS 15. Complaining of severe pain in lower leg after a fall down stairs. Pain currently 7/10, paracetamol administered for baseline pain relief with oral oxycodone given for breakthrough pain as charted. Pain score to be reassessed 30–60 minutes post administration. Limb elevated and ice applied to assist with pain and swelling reduction. Consider escalation to IV analgesia if pain worsens or remains uncontrolled. Ongoing neurovascular and sedation observations to continue. CVS - HR 102 bpm, BP 128/76 mmHg. Peripheral perfusion intact. Mild tachycardia likely secondary to pain. Respirations even and unlaboured. RR 18 breaths/min, SpO2 99% on room air. No respiratory distress noted. MSK - Significant swelling and tenderness noted to lower right leg with reduced range of motion secondary to pain. Patient unable to fully weight bear. No obvious open fracture or deformity observed. Distal pulses present, capillary refill <2 seconds, sensation intact distally. Integumentary - Bruising and soft tissue swelling present over lower leg. Skin warm and intact. Care plan - X-ray ordered to exclude fracture. Ongoing neurovascular observations and pain assessment to continue.	35922	Emergency	1
7	appointment	2026-04-03	Patient reviewed prior to Cycle 4 FOLFOX chemotherapy. Reports ongoing mild nausea and fatigue for 2–3 days post infusion, manageable with ondansetron. No vomiting. Oral intake adequate. Denies fevers, rigors, chest pain or shortness of breath. Bowels regular. Mild peripheral neuropathy affecting fingertips, unchanged from prior cycle.\n\nExamination unremarkable. ECOG 1. Bloods reviewed — neutrophils and platelets within acceptable range to proceed with treatment.\n\nDiscussed ongoing neuropathy risk associated with oxaliplatin. Plan to continue current dosing this cycle with close monitoring. Proceed with Cycle 4 today. Follow-up prior to next cycle.	12342	Appointment	1
\.


--
-- Data for Name: physiologicaldomain; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public.physiologicaldomain (date, userid, entryid, type, value) FROM stdin;
2025-06-01	1	1	HKQuantityTypeIdentifierBasalEnergyBurned	20.2044663855503
2025-06-02	1	2	HKQuantityTypeIdentifierBasalEnergyBurned	13.3817102900713
2025-06-03	1	3	HKQuantityTypeIdentifierBasalEnergyBurned	11.6896991187084
2025-06-04	1	4	HKQuantityTypeIdentifierBasalEnergyBurned	9.0380333965542
2025-06-05	1	5	HKQuantityTypeIdentifierBasalEnergyBurned	24.2452848565965
2025-06-06	1	6	HKQuantityTypeIdentifierBasalEnergyBurned	12.6098728742974
2025-06-07	1	7	HKQuantityTypeIdentifierBasalEnergyBurned	21.6051476533982
2025-06-08	1	8	HKQuantityTypeIdentifierBasalEnergyBurned	6.65936584919777
2025-06-09	1	9	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-06-10	1	10	HKQuantityTypeIdentifierBasalEnergyBurned	20.0643334188313
2025-06-11	1	11	HKQuantityTypeIdentifierBasalEnergyBurned	6.50759393856621
2025-06-12	1	12	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-06-13	1	13	HKQuantityTypeIdentifierBasalEnergyBurned	10.0251263230674
2025-06-14	1	14	HKQuantityTypeIdentifierBasalEnergyBurned	31.9384834810266
2025-06-15	1	15	HKQuantityTypeIdentifierBasalEnergyBurned	6.49523962697202
2025-06-16	1	16	HKQuantityTypeIdentifierBasalEnergyBurned	7.26822380376624
2025-06-17	1	17	HKQuantityTypeIdentifierBasalEnergyBurned	17.4546850587271
2025-06-18	1	18	HKQuantityTypeIdentifierBasalEnergyBurned	13.5443786615678
2025-06-19	1	19	HKQuantityTypeIdentifierBasalEnergyBurned	15.758672625275
2025-06-20	1	20	HKQuantityTypeIdentifierBasalEnergyBurned	11.1617994276278
2025-06-21	1	21	HKQuantityTypeIdentifierBasalEnergyBurned	13.713900073019
2025-06-22	1	22	HKQuantityTypeIdentifierBasalEnergyBurned	11.1484792611308
2025-06-23	1	23	HKQuantityTypeIdentifierBasalEnergyBurned	22.6507849144817
2025-06-24	1	24	HKQuantityTypeIdentifierBasalEnergyBurned	10.8972574091778
2025-06-25	1	25	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-06-26	1	26	HKQuantityTypeIdentifierBasalEnergyBurned	7.06985538233939
2025-06-27	1	27	HKQuantityTypeIdentifierBasalEnergyBurned	21.6247537150716
2025-06-28	1	28	HKQuantityTypeIdentifierBasalEnergyBurned	22.778893038294
2025-06-29	1	29	HKQuantityTypeIdentifierBasalEnergyBurned	14.214944121269
2025-06-30	1	30	HKQuantityTypeIdentifierBasalEnergyBurned	21.9833124891361
2025-07-02	1	31	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-07-03	1	32	HKQuantityTypeIdentifierBasalEnergyBurned	58.0502706253098
2025-07-04	1	33	HKQuantityTypeIdentifierBasalEnergyBurned	8.58154835344426
2025-07-05	1	34	HKQuantityTypeIdentifierBasalEnergyBurned	40.45156625239
2025-07-06	1	35	HKQuantityTypeIdentifierBasalEnergyBurned	18.6403156330534
2025-07-07	1	36	HKQuantityTypeIdentifierBasalEnergyBurned	12.6541621922191
2025-07-08	1	37	HKQuantityTypeIdentifierBasalEnergyBurned	9.9281173134048
2025-07-09	1	38	HKQuantityTypeIdentifierBasalEnergyBurned	2.07599665391969
2025-07-10	1	39	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-07-11	1	40	HKQuantityTypeIdentifierBasalEnergyBurned	21.8121617607594
2025-07-12	1	41	HKQuantityTypeIdentifierBasalEnergyBurned	9.86380851028144
2025-07-13	1	42	HKQuantityTypeIdentifierBasalEnergyBurned	18.7449915408082
2025-07-14	1	43	HKQuantityTypeIdentifierBasalEnergyBurned	15.715982079166
2025-07-15	1	44	HKQuantityTypeIdentifierBasalEnergyBurned	12.3706818833652
2025-07-16	1	45	HKQuantityTypeIdentifierBasalEnergyBurned	52.7837587635436
2025-07-17	1	46	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-07-18	1	47	HKQuantityTypeIdentifierBasalEnergyBurned	7.8446372886196
2025-07-19	1	48	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-07-20	1	49	HKQuantityTypeIdentifierBasalEnergyBurned	12.7859330379467
2025-07-21	1	50	HKQuantityTypeIdentifierBasalEnergyBurned	28.1225873595112
2025-07-23	1	51	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-07-24	1	52	HKQuantityTypeIdentifierBasalEnergyBurned	23.6206033938814
2025-07-25	1	53	HKQuantityTypeIdentifierBasalEnergyBurned	9.56181654524076
2025-07-26	1	54	HKQuantityTypeIdentifierBasalEnergyBurned	5.72342127151051
2025-07-27	1	55	HKQuantityTypeIdentifierBasalEnergyBurned	11.5834617527087
2025-07-28	1	56	HKQuantityTypeIdentifierBasalEnergyBurned	11.2149457206273
2025-07-29	1	57	HKQuantityTypeIdentifierBasalEnergyBurned	6.52163503972542
2025-07-30	1	58	HKQuantityTypeIdentifierBasalEnergyBurned	4.00223916948401
2025-07-31	1	59	HKQuantityTypeIdentifierBasalEnergyBurned	6.68882357227894
2025-08-01	1	60	HKQuantityTypeIdentifierBasalEnergyBurned	8.07080249582028
2025-08-02	1	61	HKQuantityTypeIdentifierBasalEnergyBurned	20.4982381976691
2025-08-03	1	62	HKQuantityTypeIdentifierBasalEnergyBurned	17.3989260772157
2025-08-04	1	63	HKQuantityTypeIdentifierBasalEnergyBurned	8.12407947782296
2025-08-05	1	64	HKQuantityTypeIdentifierBasalEnergyBurned	3.83775235993058
2025-08-06	1	65	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-08-07	1	66	HKQuantityTypeIdentifierBasalEnergyBurned	30.0183508691117
2025-08-08	1	67	HKQuantityTypeIdentifierBasalEnergyBurned	10.8079888047886
2025-08-09	1	68	HKQuantityTypeIdentifierBasalEnergyBurned	22.1621299088101
2025-08-10	1	69	HKQuantityTypeIdentifierBasalEnergyBurned	9.92292713404262
2025-08-11	1	70	HKQuantityTypeIdentifierBasalEnergyBurned	15.6626377793379
2025-08-12	1	71	HKQuantityTypeIdentifierBasalEnergyBurned	4.38234801504672
2025-08-13	1	72	HKQuantityTypeIdentifierBasalEnergyBurned	3.64897591691291
2025-08-14	1	73	HKQuantityTypeIdentifierBasalEnergyBurned	10.4699881795434
2025-08-15	1	74	HKQuantityTypeIdentifierBasalEnergyBurned	8.74505506157322
2025-08-16	1	75	HKQuantityTypeIdentifierBasalEnergyBurned	12.6052665722359
2025-08-17	1	76	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-08-18	1	77	HKQuantityTypeIdentifierBasalEnergyBurned	6.74058868193741
2025-08-19	1	78	HKQuantityTypeIdentifierBasalEnergyBurned	5.99573468061752
2025-08-20	1	79	HKQuantityTypeIdentifierBasalEnergyBurned	8.88630799113782
2025-08-21	1	80	HKQuantityTypeIdentifierBasalEnergyBurned	13.1954433951611
2025-08-22	1	81	HKQuantityTypeIdentifierBasalEnergyBurned	10.3608388860829
2025-08-23	1	82	HKQuantityTypeIdentifierBasalEnergyBurned	7.34396234423419
2025-08-24	1	83	HKQuantityTypeIdentifierBasalEnergyBurned	12.7632585939633
2025-08-25	1	84	HKQuantityTypeIdentifierBasalEnergyBurned	9.59777442118016
2025-08-26	1	85	HKQuantityTypeIdentifierBasalEnergyBurned	4.47683745549548
2025-08-27	1	86	HKQuantityTypeIdentifierBasalEnergyBurned	12.7144577862054
2025-08-28	1	87	HKQuantityTypeIdentifierBasalEnergyBurned	15.2905377974019
2025-08-29	1	88	HKQuantityTypeIdentifierBasalEnergyBurned	7.65061750820291
2025-08-30	1	89	HKQuantityTypeIdentifierBasalEnergyBurned	11.8948803161704
2025-08-31	1	90	HKQuantityTypeIdentifierBasalEnergyBurned	16.7324564792282
2025-09-01	1	91	HKQuantityTypeIdentifierBasalEnergyBurned	4.79807569530672
2025-09-02	1	92	HKQuantityTypeIdentifierBasalEnergyBurned	63.2189537172421
2025-09-03	1	93	HKQuantityTypeIdentifierBasalEnergyBurned	6.07428280896923
2025-09-04	1	94	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-09-05	1	95	HKQuantityTypeIdentifierBasalEnergyBurned	7.1449130795889
2025-09-06	1	96	HKQuantityTypeIdentifierBasalEnergyBurned	4.53459024598212
2025-09-07	1	97	HKQuantityTypeIdentifierBasalEnergyBurned	8.01641963916593
2025-09-08	1	98	HKQuantityTypeIdentifierBasalEnergyBurned	5.71305366598029
2025-09-09	1	99	HKQuantityTypeIdentifierBasalEnergyBurned	9.74391869252481
2025-09-10	1	100	HKQuantityTypeIdentifierBasalEnergyBurned	6.14096566312016
2025-09-11	1	101	HKQuantityTypeIdentifierBasalEnergyBurned	27.0914513879404
2025-09-12	1	102	HKQuantityTypeIdentifierBasalEnergyBurned	4.27873364173118
2025-09-13	1	103	HKQuantityTypeIdentifierBasalEnergyBurned	34.5980066921606
2025-09-14	1	104	HKQuantityTypeIdentifierBasalEnergyBurned	8.97559590150774
2025-09-15	1	105	HKQuantityTypeIdentifierBasalEnergyBurned	27.8288735898661
2025-09-16	1	106	HKQuantityTypeIdentifierBasalEnergyBurned	6.94648418379541
2025-09-17	1	107	HKQuantityTypeIdentifierBasalEnergyBurned	8.57440559685501
2025-09-18	1	108	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-09-19	1	109	HKQuantityTypeIdentifierBasalEnergyBurned	9.06255860672235
2025-09-20	1	110	HKQuantityTypeIdentifierBasalEnergyBurned	6.34063699949387
2025-09-21	1	111	HKQuantityTypeIdentifierBasalEnergyBurned	13.8951526336155
2025-09-22	1	112	HKQuantityTypeIdentifierBasalEnergyBurned	9.08429887667304
2025-09-23	1	113	HKQuantityTypeIdentifierBasalEnergyBurned	3.85370150793389
2025-09-24	1	114	HKQuantityTypeIdentifierBasalEnergyBurned	21.1820340930117
2025-09-25	1	115	HKQuantityTypeIdentifierBasalEnergyBurned	4.97403586517214
2025-09-26	1	116	HKQuantityTypeIdentifierBasalEnergyBurned	13.0463281904723
2025-09-27	1	117	HKQuantityTypeIdentifierBasalEnergyBurned	17.7937989072435
2025-09-28	1	118	HKQuantityTypeIdentifierBasalEnergyBurned	3.94942564200253
2025-09-29	1	119	HKQuantityTypeIdentifierBasalEnergyBurned	10.64103260399
2025-09-30	1	120	HKQuantityTypeIdentifierBasalEnergyBurned	30.6480795003894
2025-10-01	1	121	HKQuantityTypeIdentifierBasalEnergyBurned	8.04276657961938
2025-10-02	1	122	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-10-03	1	123	HKQuantityTypeIdentifierBasalEnergyBurned	15.6348552107635
2025-10-04	1	124	HKQuantityTypeIdentifierBasalEnergyBurned	5.79824753640241
2025-10-05	1	125	HKQuantityTypeIdentifierBasalEnergyBurned	13.3718006952894
2025-10-06	1	126	HKQuantityTypeIdentifierBasalEnergyBurned	9.06901937684686
2025-10-07	1	127	HKQuantityTypeIdentifierBasalEnergyBurned	9.33889160256125
2025-10-08	1	128	HKQuantityTypeIdentifierBasalEnergyBurned	11.3880003868119
2025-10-09	1	129	HKQuantityTypeIdentifierBasalEnergyBurned	11.250593054022
2025-10-10	1	130	HKQuantityTypeIdentifierBasalEnergyBurned	27.7937836552484
2025-10-11	1	131	HKQuantityTypeIdentifierBasalEnergyBurned	61.6447339069471
2025-10-12	1	132	HKQuantityTypeIdentifierBasalEnergyBurned	10.406351388286
2025-10-13	1	133	HKQuantityTypeIdentifierBasalEnergyBurned	5.74254162608078
2025-10-14	1	134	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-10-15	1	135	HKQuantityTypeIdentifierBasalEnergyBurned	11.7663641449372
2025-10-16	1	136	HKQuantityTypeIdentifierBasalEnergyBurned	12.827135974885
2025-10-17	1	137	HKQuantityTypeIdentifierBasalEnergyBurned	45.6724662660475
2025-10-18	1	138	HKQuantityTypeIdentifierBasalEnergyBurned	8.0989312404061
2025-10-19	1	139	HKQuantityTypeIdentifierBasalEnergyBurned	10.5355914079781
2025-10-20	1	140	HKQuantityTypeIdentifierBasalEnergyBurned	15.2924566247268
2025-10-21	1	141	HKQuantityTypeIdentifierBasalEnergyBurned	15.4752408388443
2025-10-22	1	142	HKQuantityTypeIdentifierBasalEnergyBurned	10.5261854442481
2025-10-23	1	143	HKQuantityTypeIdentifierBasalEnergyBurned	7.3526244635649
2025-10-24	1	144	HKQuantityTypeIdentifierBasalEnergyBurned	5.39563303248153
2025-10-25	1	145	HKQuantityTypeIdentifierBasalEnergyBurned	7.60268749259716
2025-10-26	1	146	HKQuantityTypeIdentifierBasalEnergyBurned	14.412756763443
2025-10-27	1	147	HKQuantityTypeIdentifierBasalEnergyBurned	12.7219784716474
2025-10-28	1	148	HKQuantityTypeIdentifierBasalEnergyBurned	7.97497184535299
2025-10-29	1	149	HKQuantityTypeIdentifierBasalEnergyBurned	12.0440154442411
2025-10-30	1	150	HKQuantityTypeIdentifierBasalEnergyBurned	13.0910617030147
2025-10-31	1	151	HKQuantityTypeIdentifierBasalEnergyBurned	12.0123149959027
2025-11-01	1	152	HKQuantityTypeIdentifierBasalEnergyBurned	40.9793888870574
2025-11-02	1	153	HKQuantityTypeIdentifierBasalEnergyBurned	27.2920202923579
2025-11-03	1	154	HKQuantityTypeIdentifierBasalEnergyBurned	12.2245400189756
2025-11-04	1	155	HKQuantityTypeIdentifierBasalEnergyBurned	41.7910824091778
2025-11-05	1	156	HKQuantityTypeIdentifierBasalEnergyBurned	10.5890458860173
2025-11-06	1	157	HKQuantityTypeIdentifierBasalEnergyBurned	15.1830889656173
2025-11-07	1	158	HKQuantityTypeIdentifierBasalEnergyBurned	10.1622882551443
2025-11-08	1	159	HKQuantityTypeIdentifierBasalEnergyBurned	33.088226471213
2025-11-09	1	160	HKQuantityTypeIdentifierBasalEnergyBurned	8.51338529173185
2025-11-10	1	161	HKQuantityTypeIdentifierBasalEnergyBurned	22.9803368520288
2025-11-11	1	162	HKQuantityTypeIdentifierBasalEnergyBurned	25.6687005113274
2025-11-12	1	163	HKQuantityTypeIdentifierBasalEnergyBurned	27.6838428344538
2025-11-13	1	164	HKQuantityTypeIdentifierBasalEnergyBurned	24.730441436352
2025-11-14	1	165	HKQuantityTypeIdentifierBasalEnergyBurned	12.6033452705402
2025-11-15	1	166	HKQuantityTypeIdentifierBasalEnergyBurned	21.2844519721037
2025-11-16	1	167	HKQuantityTypeIdentifierBasalEnergyBurned	13.0748892285511
2025-11-17	1	168	HKQuantityTypeIdentifierBasalEnergyBurned	26.1822966171495
2025-11-18	1	169	HKQuantityTypeIdentifierBasalEnergyBurned	15.2812879632158
2025-11-19	1	170	HKQuantityTypeIdentifierBasalEnergyBurned	10.3883210259115
2025-11-20	1	171	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-11-21	1	172	HKQuantityTypeIdentifierBasalEnergyBurned	29.0938153392233
2025-11-22	1	173	HKQuantityTypeIdentifierBasalEnergyBurned	28.1033827635656
2025-11-23	1	174	HKQuantityTypeIdentifierBasalEnergyBurned	16.8365673522897
2025-11-24	1	175	HKQuantityTypeIdentifierBasalEnergyBurned	21.0804702906793
2025-11-25	1	176	HKQuantityTypeIdentifierBasalEnergyBurned	18.6750223586011
2025-11-26	1	177	HKQuantityTypeIdentifierBasalEnergyBurned	15.9331595676548
2025-11-27	1	178	HKQuantityTypeIdentifierBasalEnergyBurned	11.7138177768239
2025-11-28	1	179	HKQuantityTypeIdentifierBasalEnergyBurned	18.2836517686424
2025-11-29	1	180	HKQuantityTypeIdentifierBasalEnergyBurned	6.69191624494796
2025-11-30	1	181	HKQuantityTypeIdentifierBasalEnergyBurned	11.8042614251474
2025-12-01	1	182	HKQuantityTypeIdentifierBasalEnergyBurned	12.8993562730919
2025-12-02	1	183	HKQuantityTypeIdentifierBasalEnergyBurned	21.2964815693298
2025-12-03	1	184	HKQuantityTypeIdentifierBasalEnergyBurned	25.4862804603618
2025-12-04	1	185	HKQuantityTypeIdentifierBasalEnergyBurned	5.82789799045243
2025-12-05	1	186	HKQuantityTypeIdentifierBasalEnergyBurned	25.519786718635
2025-12-06	1	187	HKQuantityTypeIdentifierBasalEnergyBurned	26.8854154311506
2025-12-07	1	188	HKQuantityTypeIdentifierBasalEnergyBurned	20.0093468656104
2025-12-08	1	189	HKQuantityTypeIdentifierBasalEnergyBurned	4.73984891140149
2025-12-09	1	190	HKQuantityTypeIdentifierBasalEnergyBurned	21.8606756817953
2025-12-10	1	191	HKQuantityTypeIdentifierBasalEnergyBurned	8.89169149139579
2025-12-11	1	192	HKQuantityTypeIdentifierBasalEnergyBurned	6.3268429893441
2025-12-12	1	193	HKQuantityTypeIdentifierBasalEnergyBurned	5.78775576021018
2025-12-13	1	194	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-12-14	1	195	HKQuantityTypeIdentifierBasalEnergyBurned	15.9787675411464
2025-12-15	1	196	HKQuantityTypeIdentifierBasalEnergyBurned	18.8025025584477
2025-12-16	1	197	HKQuantityTypeIdentifierBasalEnergyBurned	24.8280885072384
2025-12-17	1	198	HKQuantityTypeIdentifierBasalEnergyBurned	28.5331413512889
2025-12-18	1	199	HKQuantityTypeIdentifierBasalEnergyBurned	24.8687204774407
2025-12-19	1	200	HKQuantityTypeIdentifierBasalEnergyBurned	14.5709247379178
2025-12-20	1	201	HKQuantityTypeIdentifierBasalEnergyBurned	8.66437967805281
2025-12-21	1	202	HKQuantityTypeIdentifierBasalEnergyBurned	16.6159840287931
2025-12-22	1	203	HKQuantityTypeIdentifierBasalEnergyBurned	24.5098695801934
2025-12-23	1	204	HKQuantityTypeIdentifierBasalEnergyBurned	20.5640038023639
2025-12-24	1	205	HKQuantityTypeIdentifierBasalEnergyBurned	67.1410133843212
2025-12-25	1	206	HKQuantityTypeIdentifierBasalEnergyBurned	11.0099524564823
2025-12-26	1	207	HKQuantityTypeIdentifierBasalEnergyBurned	37.2270695228778
2025-12-27	1	208	HKQuantityTypeIdentifierBasalEnergyBurned	24.2574593409065
2025-12-28	1	209	HKQuantityTypeIdentifierBasalEnergyBurned	10.5549127433649
2025-12-29	1	210	HKQuantityTypeIdentifierBasalEnergyBurned	17.0050542343849
2025-12-30	1	211	HKQuantityTypeIdentifierBasalEnergyBurned	20.3767926097203
2025-12-31	1	212	HKQuantityTypeIdentifierBasalEnergyBurned	6.04470320303358
2026-01-01	1	213	HKQuantityTypeIdentifierBasalEnergyBurned	8.23379556308429
2026-01-02	1	214	HKQuantityTypeIdentifierBasalEnergyBurned	9.32433556405353
2026-01-05	1	215	HKQuantityTypeIdentifierBasalEnergyBurned	20.549419298006
2026-01-06	1	216	HKQuantityTypeIdentifierBasalEnergyBurned	48.3849946856371
2026-01-07	1	217	HKQuantityTypeIdentifierBasalEnergyBurned	7.97960745765699
2026-01-08	1	218	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-01-09	1	219	HKQuantityTypeIdentifierBasalEnergyBurned	17.8983119925008
2026-01-10	1	220	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-01-11	1	221	HKQuantityTypeIdentifierBasalEnergyBurned	33.0927510633316
2026-01-12	1	222	HKQuantityTypeIdentifierBasalEnergyBurned	7.77413160387921
2026-01-13	1	223	HKQuantityTypeIdentifierBasalEnergyBurned	7.86941488638035
2026-01-14	1	224	HKQuantityTypeIdentifierBasalEnergyBurned	8.9875574246057
2026-01-15	1	225	HKQuantityTypeIdentifierBasalEnergyBurned	6.98956490615366
2026-01-16	1	226	HKQuantityTypeIdentifierBasalEnergyBurned	3.61306023992821
2026-01-17	1	227	HKQuantityTypeIdentifierBasalEnergyBurned	31.6542142991039
2026-01-18	1	228	HKQuantityTypeIdentifierBasalEnergyBurned	38.2602741006714
2026-01-19	1	229	HKQuantityTypeIdentifierBasalEnergyBurned	11.407969479821
2026-01-20	1	230	HKQuantityTypeIdentifierBasalEnergyBurned	7.75543485127187
2026-01-21	1	231	HKQuantityTypeIdentifierBasalEnergyBurned	64.0374661567877
2026-01-22	1	232	HKQuantityTypeIdentifierBasalEnergyBurned	17.4433502868068
2026-01-23	1	233	HKQuantityTypeIdentifierBasalEnergyBurned	11.0711133543283
2026-01-24	1	234	HKQuantityTypeIdentifierBasalEnergyBurned	32.4398447587448
2026-01-25	1	235	HKQuantityTypeIdentifierBasalEnergyBurned	40.4984928801449
2026-01-26	1	236	HKQuantityTypeIdentifierBasalEnergyBurned	63.1387706414044
2026-01-27	1	237	HKQuantityTypeIdentifierBasalEnergyBurned	22.0727941726055
2026-01-28	1	238	HKQuantityTypeIdentifierBasalEnergyBurned	11.2433680506236
2026-01-29	1	239	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-01-30	1	240	HKQuantityTypeIdentifierBasalEnergyBurned	7.26766394976385
2026-01-31	1	241	HKQuantityTypeIdentifierBasalEnergyBurned	11.8966413143545
2026-02-01	1	242	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-02-02	1	243	HKQuantityTypeIdentifierBasalEnergyBurned	14.1731812109083
2026-02-03	1	244	HKQuantityTypeIdentifierBasalEnergyBurned	20.3284372365177
2026-02-04	1	245	HKQuantityTypeIdentifierBasalEnergyBurned	16.8442523613766
2026-02-05	1	246	HKQuantityTypeIdentifierBasalEnergyBurned	17.8158744406248
2026-02-06	1	247	HKQuantityTypeIdentifierBasalEnergyBurned	11.2090407247028
2026-02-07	1	248	HKQuantityTypeIdentifierBasalEnergyBurned	41.5563696622052
2026-02-08	1	249	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-02-09	1	250	HKQuantityTypeIdentifierBasalEnergyBurned	4.19855290337519
2026-02-10	1	251	HKQuantityTypeIdentifierBasalEnergyBurned	4.39059509675352
2026-02-11	1	252	HKQuantityTypeIdentifierBasalEnergyBurned	5.56255637238742
2026-02-12	1	253	HKQuantityTypeIdentifierBasalEnergyBurned	20.3835160483607
2026-02-13	1	254	HKQuantityTypeIdentifierBasalEnergyBurned	14.2346214554234
2026-02-14	1	255	HKQuantityTypeIdentifierBasalEnergyBurned	6.95487009430599
2026-02-15	1	256	HKQuantityTypeIdentifierBasalEnergyBurned	8.73844119521613
2026-02-16	1	257	HKQuantityTypeIdentifierBasalEnergyBurned	14.4477716623551
2026-02-17	1	258	HKQuantityTypeIdentifierBasalEnergyBurned	26.6276522081046
2026-02-18	1	259	HKQuantityTypeIdentifierBasalEnergyBurned	15.3219931600903
2026-02-19	1	260	HKQuantityTypeIdentifierBasalEnergyBurned	25.5474603178052
2026-02-20	1	261	HKQuantityTypeIdentifierBasalEnergyBurned	10.9548106787762
2026-02-21	1	262	HKQuantityTypeIdentifierBasalEnergyBurned	21.5250734517289
2026-02-22	1	263	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-02-23	1	264	HKQuantityTypeIdentifierBasalEnergyBurned	25.4934803426974
2026-02-24	1	265	HKQuantityTypeIdentifierBasalEnergyBurned	21.7626948816002
2026-02-25	1	266	HKQuantityTypeIdentifierBasalEnergyBurned	23.7004790538028
2026-02-26	1	267	HKQuantityTypeIdentifierBasalEnergyBurned	15.3940779650113
2026-02-27	1	268	HKQuantityTypeIdentifierBasalEnergyBurned	12.7065212258987
2026-02-28	1	269	HKQuantityTypeIdentifierBasalEnergyBurned	51.82831894159
2026-03-01	1	270	HKQuantityTypeIdentifierBasalEnergyBurned	63.6731918929254
2026-03-02	1	271	HKQuantityTypeIdentifierBasalEnergyBurned	9.19683930241499
2026-03-03	1	272	HKQuantityTypeIdentifierBasalEnergyBurned	21.3638159781624
2026-03-04	1	273	HKQuantityTypeIdentifierBasalEnergyBurned	9.48014772444934
2026-03-05	1	274	HKQuantityTypeIdentifierBasalEnergyBurned	14.6666790530341
2026-03-06	1	275	HKQuantityTypeIdentifierBasalEnergyBurned	14.0415082921712
2026-03-10	1	276	HKQuantityTypeIdentifierBasalEnergyBurned	4.84434373008285
2026-03-11	1	277	HKQuantityTypeIdentifierBasalEnergyBurned	15.5896616873805
2026-03-12	1	278	HKQuantityTypeIdentifierBasalEnergyBurned	15.1588661008044
2026-03-13	1	279	HKQuantityTypeIdentifierBasalEnergyBurned	14.0405259588347
2026-03-15	1	280	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-03-16	1	281	HKQuantityTypeIdentifierBasalEnergyBurned	14.8764088849844
2026-03-17	1	282	HKQuantityTypeIdentifierBasalEnergyBurned	11.2248272334673
2026-03-18	1	283	HKQuantityTypeIdentifierBasalEnergyBurned	6.19320201615728
2026-03-19	1	284	HKQuantityTypeIdentifierBasalEnergyBurned	16.4598506088356
2026-03-20	1	285	HKQuantityTypeIdentifierBasalEnergyBurned	16.6398215770221
2026-03-21	1	286	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-03-22	1	287	HKQuantityTypeIdentifierBasalEnergyBurned	48.4229314194129
2026-03-23	1	288	HKQuantityTypeIdentifierBasalEnergyBurned	24.054426926594
2026-03-24	1	289	HKQuantityTypeIdentifierBasalEnergyBurned	7.85435809062208
2026-03-25	1	290	HKQuantityTypeIdentifierBasalEnergyBurned	9.06261286173115
2026-03-26	1	291	HKQuantityTypeIdentifierBasalEnergyBurned	17.4802030693368
2026-03-27	1	292	HKQuantityTypeIdentifierBasalEnergyBurned	14.9548527476347
2026-03-29	1	293	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-03-30	1	294	HKQuantityTypeIdentifierBasalEnergyBurned	19.13536738984
2026-03-31	1	295	HKQuantityTypeIdentifierBasalEnergyBurned	9.20344740567762
2026-04-01	1	296	HKQuantityTypeIdentifierBasalEnergyBurned	9.3511388664773
2026-04-02	1	297	HKQuantityTypeIdentifierBasalEnergyBurned	16.8918512128937
2026-04-03	1	298	HKQuantityTypeIdentifierBasalEnergyBurned	19.0033825981591
2026-04-04	1	299	HKQuantityTypeIdentifierBasalEnergyBurned	30.8923982376709
2026-04-05	1	300	HKQuantityTypeIdentifierBasalEnergyBurned	20.2542902307794
2026-04-06	1	301	HKQuantityTypeIdentifierBasalEnergyBurned	29.456183925157
2026-04-10	1	302	HKQuantityTypeIdentifierBasalEnergyBurned	10.9267101527914
2026-04-11	1	303	HKQuantityTypeIdentifierBasalEnergyBurned	14.7760793972749
2026-04-12	1	304	HKQuantityTypeIdentifierBasalEnergyBurned	18.6549271173096
2026-04-13	1	305	HKQuantityTypeIdentifierBasalEnergyBurned	8.00620330341035
2026-04-14	1	306	HKQuantityTypeIdentifierBasalEnergyBurned	66.8979445506692
2026-04-15	1	307	HKQuantityTypeIdentifierBasalEnergyBurned	15.1243805492786
2026-04-16	1	308	HKQuantityTypeIdentifierBasalEnergyBurned	19.2203052402007
2026-04-17	1	309	HKQuantityTypeIdentifierBasalEnergyBurned	9.01294581508665
2026-04-18	1	310	HKQuantityTypeIdentifierBasalEnergyBurned	7.84195173364517
2026-04-19	1	311	HKQuantityTypeIdentifierBasalEnergyBurned	23.8817676181371
2026-04-20	1	312	HKQuantityTypeIdentifierBasalEnergyBurned	21.3324444885898
2026-04-21	1	313	HKQuantityTypeIdentifierBasalEnergyBurned	47.2196697503093
2026-04-22	1	314	HKQuantityTypeIdentifierBasalEnergyBurned	36.7451505840053
2026-04-23	1	315	HKQuantityTypeIdentifierBasalEnergyBurned	22.5872392676602
2026-04-24	1	316	HKQuantityTypeIdentifierBasalEnergyBurned	5.29366142934564
2026-04-25	1	317	HKQuantityTypeIdentifierBasalEnergyBurned	14.3340571840498
2026-04-26	1	318	HKQuantityTypeIdentifierBasalEnergyBurned	25.9947592234486
2026-04-27	1	319	HKQuantityTypeIdentifierBasalEnergyBurned	30.2296791569293
2026-04-28	1	320	HKQuantityTypeIdentifierBasalEnergyBurned	17.2860105836642
2025-06-01	1	321	HKQuantityTypeIdentifierHeartRate	91.7529924528301
2025-06-02	1	322	HKQuantityTypeIdentifierHeartRate	96.2365124137931
2025-06-03	1	323	HKQuantityTypeIdentifierHeartRate	108.897887323943
2025-06-04	1	324	HKQuantityTypeIdentifierHeartRate	100.989650591716
2025-06-05	1	325	HKQuantityTypeIdentifierHeartRate	89.7894736842105
2025-06-06	1	326	HKQuantityTypeIdentifierHeartRate	100.98196490566
2025-06-07	1	327	HKQuantityTypeIdentifierHeartRate	99.1867344086021
2025-06-08	1	328	HKQuantityTypeIdentifierHeartRate	92.9988173913043
2025-06-10	1	329	HKQuantityTypeIdentifierHeartRate	96.0911329787234
2025-06-11	1	330	HKQuantityTypeIdentifierHeartRate	100.25806275
2025-06-13	1	331	HKQuantityTypeIdentifierHeartRate	98.4281391752577
2025-06-14	1	332	HKQuantityTypeIdentifierHeartRate	101.80996226415
2025-06-15	1	333	HKQuantityTypeIdentifierHeartRate	106.196315608919
2025-06-16	1	334	HKQuantityTypeIdentifierHeartRate	111.086304899777
2025-06-17	1	335	HKQuantityTypeIdentifierHeartRate	84.7059505
2025-06-18	1	336	HKQuantityTypeIdentifierHeartRate	81.4089045685279
2025-06-19	1	337	HKQuantityTypeIdentifierHeartRate	92.5308167938931
2025-06-20	1	338	HKQuantityTypeIdentifierHeartRate	99.5363717842323
2025-06-21	1	339	HKQuantityTypeIdentifierHeartRate	98.9013954838709
2025-06-22	1	340	HKQuantityTypeIdentifierHeartRate	90.4898272727272
2025-06-23	1	341	HKQuantityTypeIdentifierHeartRate	106.9797625
2025-06-24	1	342	HKQuantityTypeIdentifierHeartRate	104.8
2025-06-26	1	343	HKQuantityTypeIdentifierHeartRate	109.989727014218
2025-06-27	1	344	HKQuantityTypeIdentifierHeartRate	81.0634496062992
2025-06-28	1	345	HKQuantityTypeIdentifierHeartRate	91.6467827067669
2025-06-29	1	346	HKQuantityTypeIdentifierHeartRate	98.253822513089
2025-06-30	1	347	HKQuantityTypeIdentifierHeartRate	85.1013244604316
2025-07-04	1	348	HKQuantityTypeIdentifierHeartRate	89.4842446902654
2025-07-05	1	349	HKQuantityTypeIdentifierHeartRate	86.0029454545454
2025-07-06	1	350	HKQuantityTypeIdentifierHeartRate	91.7185018181818
2025-07-07	1	351	HKQuantityTypeIdentifierHeartRate	86.8122840236686
2025-07-08	1	352	HKQuantityTypeIdentifierHeartRate	94.820132735426
2025-07-09	1	353	HKQuantityTypeIdentifierHeartRate	95.3333333333333
2025-07-11	1	354	HKQuantityTypeIdentifierHeartRate	95.0885985074626
2025-07-12	1	355	HKQuantityTypeIdentifierHeartRate	105.062731212121
2025-07-13	1	356	HKQuantityTypeIdentifierHeartRate	96.1563840336134
2025-07-14	1	357	HKQuantityTypeIdentifierHeartRate	97.5653218446602
2025-07-15	1	358	HKQuantityTypeIdentifierHeartRate	90.1713515837104
2025-07-16	1	359	HKQuantityTypeIdentifierHeartRate	96.6
2025-07-18	1	360	HKQuantityTypeIdentifierHeartRate	102.9086816
2025-07-20	1	361	HKQuantityTypeIdentifierHeartRate	110.149960784313
2025-07-21	1	362	HKQuantityTypeIdentifierHeartRate	101.1862
2025-07-24	1	363	HKQuantityTypeIdentifierHeartRate	94.873948076923
2025-07-25	1	364	HKQuantityTypeIdentifierHeartRate	114.076531372549
2025-07-26	1	365	HKQuantityTypeIdentifierHeartRate	132.919807157894
2025-07-27	1	366	HKQuantityTypeIdentifierHeartRate	97.5540894977169
2025-07-28	1	367	HKQuantityTypeIdentifierHeartRate	105.758148589341
2025-07-29	1	368	HKQuantityTypeIdentifierHeartRate	99.9085986062717
2025-07-30	1	369	HKQuantityTypeIdentifierHeartRate	98.2088082352941
2025-07-31	1	370	HKQuantityTypeIdentifierHeartRate	95.4023100257069
2025-08-01	1	371	HKQuantityTypeIdentifierHeartRate	87.7228353191489
2025-08-02	1	372	HKQuantityTypeIdentifierHeartRate	97.0289073446327
2025-08-03	1	373	HKQuantityTypeIdentifierHeartRate	93.1725827411167
2025-08-04	1	374	HKQuantityTypeIdentifierHeartRate	100.285573068432
2025-08-05	1	375	HKQuantityTypeIdentifierHeartRate	110.472112162162
2025-08-07	1	376	HKQuantityTypeIdentifierHeartRate	99.371723853211
2025-08-08	1	377	HKQuantityTypeIdentifierHeartRate	93.0339571942446
2025-08-09	1	378	HKQuantityTypeIdentifierHeartRate	86.9163033057851
2025-08-10	1	379	HKQuantityTypeIdentifierHeartRate	97.1868276
2025-08-11	1	380	HKQuantityTypeIdentifierHeartRate	87.3638967741935
2025-08-12	1	381	HKQuantityTypeIdentifierHeartRate	109.46764594017
2025-08-13	1	382	HKQuantityTypeIdentifierHeartRate	102.474298717948
2025-08-14	1	383	HKQuantityTypeIdentifierHeartRate	89.5422
2025-08-15	1	384	HKQuantityTypeIdentifierHeartRate	97.130135
2025-08-16	1	385	HKQuantityTypeIdentifierHeartRate	97.4146567010309
2025-08-18	1	386	HKQuantityTypeIdentifierHeartRate	106.604114588859
2025-08-19	1	387	HKQuantityTypeIdentifierHeartRate	103.312084650112
2025-08-20	1	388	HKQuantityTypeIdentifierHeartRate	99.1367215686274
2025-08-21	1	389	HKQuantityTypeIdentifierHeartRate	104.555621917808
2025-08-22	1	390	HKQuantityTypeIdentifierHeartRate	93.9050559055118
2025-08-23	1	391	HKQuantityTypeIdentifierHeartRate	110.022660382513
2025-08-24	1	392	HKQuantityTypeIdentifierHeartRate	98.2822163934426
2025-08-25	1	393	HKQuantityTypeIdentifierHeartRate	115.354421511627
2025-08-26	1	394	HKQuantityTypeIdentifierHeartRate	104.892533589743
2025-08-27	1	395	HKQuantityTypeIdentifierHeartRate	93.252555
2025-08-28	1	396	HKQuantityTypeIdentifierHeartRate	97.4067730434782
2025-08-29	1	397	HKQuantityTypeIdentifierHeartRate	93.4951215339233
2025-08-30	1	398	HKQuantityTypeIdentifierHeartRate	109.965296680497
2025-08-31	1	399	HKQuantityTypeIdentifierHeartRate	89.7392296296296
2025-09-01	1	400	HKQuantityTypeIdentifierHeartRate	95.4446368209255
2025-09-02	1	401	HKQuantityTypeIdentifierHeartRate	80
2025-09-03	1	402	HKQuantityTypeIdentifierHeartRate	102.078995049504
2025-09-05	1	403	HKQuantityTypeIdentifierHeartRate	101.049166252588
2025-09-06	1	404	HKQuantityTypeIdentifierHeartRate	100.391535213675
2025-09-07	1	405	HKQuantityTypeIdentifierHeartRate	88.291934439834
2025-09-08	1	406	HKQuantityTypeIdentifierHeartRate	96.6444366132723
2025-09-09	1	407	HKQuantityTypeIdentifierHeartRate	118.662604026845
2025-09-10	1	408	HKQuantityTypeIdentifierHeartRate	104.185828834355
2025-09-11	1	409	HKQuantityTypeIdentifierHeartRate	90.7805640625
2025-09-12	1	410	HKQuantityTypeIdentifierHeartRate	98.3775725877193
2025-09-13	1	411	HKQuantityTypeIdentifierHeartRate	79
2025-09-14	1	412	HKQuantityTypeIdentifierHeartRate	95.1595930232558
2025-09-15	1	413	HKQuantityTypeIdentifierHeartRate	100.061653260869
2025-09-16	1	414	HKQuantityTypeIdentifierHeartRate	102.148143717277
2025-09-17	1	415	HKQuantityTypeIdentifierHeartRate	99.655702614379
2025-09-19	1	416	HKQuantityTypeIdentifierHeartRate	90.7697221991701
2025-09-20	1	417	HKQuantityTypeIdentifierHeartRate	90.5950128125
2025-09-21	1	418	HKQuantityTypeIdentifierHeartRate	96.6719513888888
2025-09-22	1	419	HKQuantityTypeIdentifierHeartRate	87.9217098484848
2025-09-23	1	420	HKQuantityTypeIdentifierHeartRate	106.312276355748
2025-09-24	1	421	HKQuantityTypeIdentifierHeartRate	86.4515747747747
2025-09-25	1	422	HKQuantityTypeIdentifierHeartRate	92.3951359550561
2025-09-26	1	423	HKQuantityTypeIdentifierHeartRate	120.986045622119
2025-09-27	1	424	HKQuantityTypeIdentifierHeartRate	102.574069948186
2025-09-28	1	425	HKQuantityTypeIdentifierHeartRate	114.174517913043
2025-09-29	1	426	HKQuantityTypeIdentifierHeartRate	100.625225762711
2025-09-30	1	427	HKQuantityTypeIdentifierHeartRate	95.3432688888889
2025-10-01	1	428	HKQuantityTypeIdentifierHeartRate	101.895252380952
2025-10-03	1	429	HKQuantityTypeIdentifierHeartRate	100.842498660714
2025-10-04	1	430	HKQuantityTypeIdentifierHeartRate	105.087354449152
2025-10-05	1	431	HKQuantityTypeIdentifierHeartRate	93.2693419117647
2025-10-06	1	432	HKQuantityTypeIdentifierHeartRate	99.3171087412587
2025-10-07	1	433	HKQuantityTypeIdentifierHeartRate	104.282347706422
2025-10-08	1	434	HKQuantityTypeIdentifierHeartRate	94.415734006734
2025-10-09	1	435	HKQuantityTypeIdentifierHeartRate	103.0721665625
2025-10-10	1	436	HKQuantityTypeIdentifierHeartRate	88.5879827956989
2025-10-11	1	437	HKQuantityTypeIdentifierHeartRate	83.7142857142857
2025-10-12	1	438	HKQuantityTypeIdentifierHeartRate	102.397934169279
2025-10-13	1	439	HKQuantityTypeIdentifierHeartRate	99.3701186119873
2025-10-15	1	440	HKQuantityTypeIdentifierHeartRate	104.099225
2025-10-16	1	441	HKQuantityTypeIdentifierHeartRate	88.758316080402
2025-10-17	1	442	HKQuantityTypeIdentifierHeartRate	91.202378125
2025-10-18	1	443	HKQuantityTypeIdentifierHeartRate	96.1249864734299
2025-10-19	1	444	HKQuantityTypeIdentifierHeartRate	98.902294375
2025-10-20	1	445	HKQuantityTypeIdentifierHeartRate	95.8314833922261
2025-10-21	1	446	HKQuantityTypeIdentifierHeartRate	94.7101285714285
2025-10-22	1	447	HKQuantityTypeIdentifierHeartRate	98.992777946768
2025-10-23	1	448	HKQuantityTypeIdentifierHeartRate	98.0098768398268
2025-10-24	1	449	HKQuantityTypeIdentifierHeartRate	98.8146954423592
2025-10-25	1	450	HKQuantityTypeIdentifierHeartRate	102.882647908745
2025-10-26	1	451	HKQuantityTypeIdentifierHeartRate	82.4309216666666
2025-10-27	1	452	HKQuantityTypeIdentifierHeartRate	94.167887394958
2025-10-28	1	453	HKQuantityTypeIdentifierHeartRate	93.4136144607843
2025-10-29	1	454	HKQuantityTypeIdentifierHeartRate	97.8451065934066
2025-10-30	1	455	HKQuantityTypeIdentifierHeartRate	93.4701746031746
2025-10-31	1	456	HKQuantityTypeIdentifierHeartRate	97.6562787356321
2025-11-01	1	457	HKQuantityTypeIdentifierHeartRate	109.394736842105
2025-11-02	1	458	HKQuantityTypeIdentifierHeartRate	92.8523830357142
2025-11-03	1	459	HKQuantityTypeIdentifierHeartRate	103.857533962264
2025-11-04	1	460	HKQuantityTypeIdentifierHeartRate	89.1035621621621
2025-11-05	1	461	HKQuantityTypeIdentifierHeartRate	103.08377109375
2025-11-06	1	462	HKQuantityTypeIdentifierHeartRate	98.2537356223176
2025-11-07	1	463	HKQuantityTypeIdentifierHeartRate	93.5835112149532
2025-11-08	1	464	HKQuantityTypeIdentifierHeartRate	100.476278787878
2025-11-09	1	465	HKQuantityTypeIdentifierHeartRate	109.683251515151
2025-11-10	1	466	HKQuantityTypeIdentifierHeartRate	81.3109287581699
2025-11-11	1	467	HKQuantityTypeIdentifierHeartRate	86.552604109589
2025-11-12	1	468	HKQuantityTypeIdentifierHeartRate	81.1441641666666
2025-11-13	1	469	HKQuantityTypeIdentifierHeartRate	85.9132986111111
2025-11-14	1	470	HKQuantityTypeIdentifierHeartRate	89.7431786163522
2025-11-15	1	471	HKQuantityTypeIdentifierHeartRate	96.8341363636363
2025-11-16	1	472	HKQuantityTypeIdentifierHeartRate	103.270467099567
2025-11-17	1	473	HKQuantityTypeIdentifierHeartRate	88.08054765625
2025-11-18	1	474	HKQuantityTypeIdentifierHeartRate	88.9548089820359
2025-11-19	1	475	HKQuantityTypeIdentifierHeartRate	102.336104255319
2025-11-21	1	476	HKQuantityTypeIdentifierHeartRate	84.7273692307692
2025-11-22	1	477	HKQuantityTypeIdentifierHeartRate	92.8769913978494
2025-11-23	1	478	HKQuantityTypeIdentifierHeartRate	90.4239916201117
2025-11-24	1	479	HKQuantityTypeIdentifierHeartRate	83.068013986014
2025-11-25	1	480	HKQuantityTypeIdentifierHeartRate	87.2948687861271
2025-11-26	1	481	HKQuantityTypeIdentifierHeartRate	90.9235289855072
2025-11-27	1	482	HKQuantityTypeIdentifierHeartRate	99.9051592727272
2025-11-28	1	483	HKQuantityTypeIdentifierHeartRate	91.7475201877934
2025-11-29	1	484	HKQuantityTypeIdentifierHeartRate	94.7641504132231
2025-11-30	1	485	HKQuantityTypeIdentifierHeartRate	104.454957222222
2025-12-01	1	486	HKQuantityTypeIdentifierHeartRate	106.157341729323
2025-12-02	1	487	HKQuantityTypeIdentifierHeartRate	96.2828817567567
2025-12-03	1	488	HKQuantityTypeIdentifierHeartRate	85.7215271929824
2025-12-04	1	489	HKQuantityTypeIdentifierHeartRate	112.038644584837
2025-12-05	1	490	HKQuantityTypeIdentifierHeartRate	88.4029448275862
2025-12-06	1	491	HKQuantityTypeIdentifierHeartRate	83.5095774193548
2025-12-07	1	492	HKQuantityTypeIdentifierHeartRate	96.6371798076923
2025-12-08	1	493	HKQuantityTypeIdentifierHeartRate	121.480958389261
2025-12-09	1	494	HKQuantityTypeIdentifierHeartRate	86.5794226027397
2025-12-10	1	495	HKQuantityTypeIdentifierHeartRate	99.6416681318681
2025-12-11	1	496	HKQuantityTypeIdentifierHeartRate	98.3898161870503
2025-12-12	1	497	HKQuantityTypeIdentifierHeartRate	102.346307746478
2025-12-14	1	498	HKQuantityTypeIdentifierHeartRate	94.6089054054054
2025-12-15	1	499	HKQuantityTypeIdentifierHeartRate	102.381400975609
2025-12-16	1	500	HKQuantityTypeIdentifierHeartRate	88.6775592307692
2025-12-17	1	501	HKQuantityTypeIdentifierHeartRate	85.9355417910447
2025-12-18	1	502	HKQuantityTypeIdentifierHeartRate	114.400969491525
2025-12-19	1	503	HKQuantityTypeIdentifierHeartRate	88.6481047393365
2025-12-20	1	504	HKQuantityTypeIdentifierHeartRate	93.7814448504983
2025-12-21	1	505	HKQuantityTypeIdentifierHeartRate	103.646881818181
2025-12-22	1	506	HKQuantityTypeIdentifierHeartRate	84.7622726618705
2025-12-23	1	507	HKQuantityTypeIdentifierHeartRate	84.4953694736842
2025-12-25	1	508	HKQuantityTypeIdentifierHeartRate	82.8220516339869
2025-12-26	1	509	HKQuantityTypeIdentifierHeartRate	81.7701142857142
2025-12-27	1	510	HKQuantityTypeIdentifierHeartRate	88.36231875
2025-12-28	1	511	HKQuantityTypeIdentifierHeartRate	97.8915606425702
2025-12-29	1	512	HKQuantityTypeIdentifierHeartRate	101.50680670391
2025-12-30	1	513	HKQuantityTypeIdentifierHeartRate	90.6623891156462
2025-12-31	1	514	HKQuantityTypeIdentifierHeartRate	112.797465967365
2026-01-01	1	515	HKQuantityTypeIdentifierHeartRate	106.669223037974
2026-01-02	1	516	HKQuantityTypeIdentifierHeartRate	115
2026-01-05	1	517	HKQuantityTypeIdentifierHeartRate	100.748886274509
2026-01-06	1	518	HKQuantityTypeIdentifierHeartRate	94.30219375
2026-01-07	1	519	HKQuantityTypeIdentifierHeartRate	113.522888095238
2026-01-09	1	520	HKQuantityTypeIdentifierHeartRate	100.79892585034
2026-01-11	1	521	HKQuantityTypeIdentifierHeartRate	83.8788542372881
2026-01-12	1	522	HKQuantityTypeIdentifierHeartRate	110.235666806722
2026-01-13	1	523	HKQuantityTypeIdentifierHeartRate	106.329215691489
2026-01-14	1	524	HKQuantityTypeIdentifierHeartRate	112.967469727891
2026-01-15	1	525	HKQuantityTypeIdentifierHeartRate	111.853096565656
2026-01-16	1	526	HKQuantityTypeIdentifierHeartRate	102.113114044943
2026-01-17	1	527	HKQuantityTypeIdentifierHeartRate	84.5362838709677
2026-01-18	1	528	HKQuantityTypeIdentifierHeartRate	94.6446866666666
2026-01-19	1	529	HKQuantityTypeIdentifierHeartRate	96.1790146017699
2026-01-20	1	530	HKQuantityTypeIdentifierHeartRate	100.506497721518
2026-01-22	1	531	HKQuantityTypeIdentifierHeartRate	83.5879100591715
2026-01-23	1	532	HKQuantityTypeIdentifierHeartRate	92.9336
2026-01-24	1	533	HKQuantityTypeIdentifierHeartRate	97.7071301204819
2026-01-27	1	534	HKQuantityTypeIdentifierHeartRate	83.3886261194029
2026-01-28	1	535	HKQuantityTypeIdentifierHeartRate	92.8942479508196
2026-01-30	1	536	HKQuantityTypeIdentifierHeartRate	100.212581149425
2026-01-31	1	537	HKQuantityTypeIdentifierHeartRate	108.542204605263
2026-02-02	1	538	HKQuantityTypeIdentifierHeartRate	91.0758289017341
2026-02-03	1	539	HKQuantityTypeIdentifierHeartRate	93.2418911111111
2026-02-04	1	540	HKQuantityTypeIdentifierHeartRate	85.467988
2026-02-05	1	541	HKQuantityTypeIdentifierHeartRate	83.1124959064327
2026-02-06	1	542	HKQuantityTypeIdentifierHeartRate	88.8370036036036
2026-02-07	1	543	HKQuantityTypeIdentifierHeartRate	83.14336
2026-02-09	1	544	HKQuantityTypeIdentifierHeartRate	114.282715537848
2026-02-10	1	545	HKQuantityTypeIdentifierHeartRate	118.555957286432
2026-02-11	1	546	HKQuantityTypeIdentifierHeartRate	107.103295787545
2026-02-12	1	547	HKQuantityTypeIdentifierHeartRate	79.4641711656441
2026-02-13	1	548	HKQuantityTypeIdentifierHeartRate	79.3607477528089
2026-02-14	1	549	HKQuantityTypeIdentifierHeartRate	104.202426804123
2026-02-15	1	550	HKQuantityTypeIdentifierHeartRate	109.867145422535
2026-02-16	1	551	HKQuantityTypeIdentifierHeartRate	82.8111857142857
2026-02-17	1	552	HKQuantityTypeIdentifierHeartRate	79.6205884892086
2026-02-18	1	553	HKQuantityTypeIdentifierHeartRate	83.0858886792452
2026-02-19	1	554	HKQuantityTypeIdentifierHeartRate	80.0476452702702
2026-02-20	1	555	HKQuantityTypeIdentifierHeartRate	86.9738087336244
2026-02-21	1	556	HKQuantityTypeIdentifierHeartRate	84.7798857142857
2026-02-23	1	557	HKQuantityTypeIdentifierHeartRate	84.0191170542635
2026-02-24	1	558	HKQuantityTypeIdentifierHeartRate	85.0572739130434
2026-02-25	1	559	HKQuantityTypeIdentifierHeartRate	86.9561166666666
2026-02-26	1	560	HKQuantityTypeIdentifierHeartRate	86.7669554404145
2026-02-27	1	561	HKQuantityTypeIdentifierHeartRate	100.837687313432
2026-02-28	1	562	HKQuantityTypeIdentifierHeartRate	81.2983352941176
2026-03-02	1	563	HKQuantityTypeIdentifierHeartRate	111.632318615751
2026-03-03	1	564	HKQuantityTypeIdentifierHeartRate	93.5828306122448
2026-03-04	1	565	HKQuantityTypeIdentifierHeartRate	124.670475285171
2026-03-05	1	566	HKQuantityTypeIdentifierHeartRate	88.2409587570621
2026-03-06	1	567	HKQuantityTypeIdentifierHeartRate	83.7094601694915
2026-03-10	1	568	HKQuantityTypeIdentifierHeartRate	103.860994736842
2026-03-11	1	569	HKQuantityTypeIdentifierHeartRate	98.9494664
2026-03-12	1	570	HKQuantityTypeIdentifierHeartRate	91.0626871485943
2026-03-13	1	571	HKQuantityTypeIdentifierHeartRate	89.6083628205128
2026-03-16	1	572	HKQuantityTypeIdentifierHeartRate	103.183065234375
2026-03-17	1	573	HKQuantityTypeIdentifierHeartRate	101.131500602409
2026-03-18	1	574	HKQuantityTypeIdentifierHeartRate	104.09927993311
2026-03-19	1	575	HKQuantityTypeIdentifierHeartRate	89.7195340136054
2026-03-20	1	576	HKQuantityTypeIdentifierHeartRate	82.3766732026143
2026-03-22	1	577	HKQuantityTypeIdentifierHeartRate	89.495809090909
2026-03-23	1	578	HKQuantityTypeIdentifierHeartRate	86.8356895424836
2026-03-24	1	579	HKQuantityTypeIdentifierHeartRate	110.489885294117
2026-03-25	1	580	HKQuantityTypeIdentifierHeartRate	104.857334323432
2026-03-26	1	581	HKQuantityTypeIdentifierHeartRate	82.0542745341615
2026-03-27	1	582	HKQuantityTypeIdentifierHeartRate	79.7154696428571
2026-03-30	1	583	HKQuantityTypeIdentifierHeartRate	99.5283433497537
2026-03-31	1	584	HKQuantityTypeIdentifierHeartRate	102.40503076923
2026-04-01	1	585	HKQuantityTypeIdentifierHeartRate	106.599961728395
2026-04-02	1	586	HKQuantityTypeIdentifierHeartRate	88.5804183783783
2026-04-03	1	587	HKQuantityTypeIdentifierHeartRate	87.8259242105263
2026-04-04	1	588	HKQuantityTypeIdentifierHeartRate	95.8277352941176
2026-04-05	1	589	HKQuantityTypeIdentifierHeartRate	100.573893076923
2026-04-06	1	590	HKQuantityTypeIdentifierHeartRate	94.3604285714285
2026-04-10	1	591	HKQuantityTypeIdentifierHeartRate	86.747548275862
2026-04-11	1	592	HKQuantityTypeIdentifierHeartRate	104.038961764705
2026-04-12	1	593	HKQuantityTypeIdentifierHeartRate	108.30182051282
2026-04-13	1	594	HKQuantityTypeIdentifierHeartRate	99.9797436734694
2026-04-15	1	595	HKQuantityTypeIdentifierHeartRate	104.866997777777
2026-04-16	1	596	HKQuantityTypeIdentifierHeartRate	88.4674922077922
2026-04-17	1	597	HKQuantityTypeIdentifierHeartRate	90.4244753086419
2026-04-18	1	598	HKQuantityTypeIdentifierHeartRate	107.391522325581
2026-04-19	1	599	HKQuantityTypeIdentifierHeartRate	96.0691595238095
2026-04-20	1	600	HKQuantityTypeIdentifierHeartRate	88.868007051282
2026-04-21	1	601	HKQuantityTypeIdentifierHeartRate	120.2044
2026-04-22	1	602	HKQuantityTypeIdentifierHeartRate	80.3135555555555
2026-04-23	1	603	HKQuantityTypeIdentifierHeartRate	85.4622611111111
2026-04-24	1	604	HKQuantityTypeIdentifierHeartRate	119.697218018018
2026-04-25	1	605	HKQuantityTypeIdentifierHeartRate	99.7699950980392
2026-04-26	1	606	HKQuantityTypeIdentifierHeartRate	87.5869636363636
2026-04-27	1	607	HKQuantityTypeIdentifierHeartRate	148.660714285714
2026-04-28	1	608	HKQuantityTypeIdentifierHeartRate	95.1862405063291
2025-06-01	1	609	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.5227
2025-06-02	1	610	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	49.88705
2025-06-03	1	611	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	22.5601
2025-06-04	1	612	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	28.935025
2025-06-06	1	613	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	27.3965333333333
2025-06-07	1	614	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	20.3435
2025-06-08	1	615	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.0515666666666
2025-06-10	1	616	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.6301
2025-06-11	1	617	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.93595
2025-06-13	1	618	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	47.1235
2025-06-14	1	619	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	17.5682
2025-06-15	1	620	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	36.6468
2025-06-16	1	621	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.558125
2025-06-17	1	622	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.79816
2025-06-18	1	623	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	49.681825
2025-06-19	1	624	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	27.1275
2025-06-20	1	625	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	56.561825
2025-06-21	1	626	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.406475
2025-06-22	1	627	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.4555249999999
2025-06-23	1	628	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	24.60705
2025-06-26	1	629	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	27.1265
2025-06-27	1	630	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	49.1502999999999
2025-06-28	1	631	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.3891
2025-06-29	1	632	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.4830333333333
2025-06-30	1	633	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.4651666666666
2025-07-04	1	634	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.7769
2025-07-05	1	635	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.1491
2025-07-06	1	636	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.9611333333333
2025-07-07	1	637	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.3297
2025-07-08	1	638	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.852775
2025-07-11	1	639	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.1010333333333
2025-07-12	1	640	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.12635
2025-07-13	1	641	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	23.82
2025-07-14	1	642	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.7371166666666
2025-07-15	1	643	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.51002
2025-07-18	1	644	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	54.3340333333333
2025-07-20	1	645	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	22.7140333333333
2025-07-21	1	646	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.5511
2025-07-24	1	647	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.861625
2025-07-25	1	648	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.65076
2025-07-26	1	649	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	25.84762
2025-07-27	1	650	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	51.6227333333333
2025-07-28	1	651	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	46.2924666666666
2025-07-29	1	652	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	32.3207
2025-07-30	1	653	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.891
2025-07-31	1	654	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.8546525
2025-08-01	1	655	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	50.5539
2025-08-02	1	656	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.0989
2025-08-03	1	657	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	36.16792
2025-08-04	1	658	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.90218
2025-08-05	1	659	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	42.5553
2025-08-07	1	660	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.6857666666666
2025-08-08	1	661	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.6201666666666
2025-08-09	1	662	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	25.7431
2025-08-10	1	663	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.16145
2025-08-11	1	664	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	46.199775
2025-08-12	1	665	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.90266
2025-08-13	1	666	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.8788333333333
2025-08-14	1	667	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	44.0649666666666
2025-08-15	1	668	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	32.308375
2025-08-16	1	669	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.5136
2025-08-18	1	670	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	42.175275
2025-08-19	1	671	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	47.0497
2025-08-20	1	672	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.423975
2025-08-21	1	673	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.4499666666666
2025-08-22	1	674	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	53.8324
2025-08-23	1	675	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.75285
2025-08-24	1	676	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	28.59256
2025-08-25	1	677	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	25.64855
2025-08-26	1	678	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.5896
2025-08-27	1	679	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	49.0301
2025-08-28	1	680	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.4206333333333
2025-08-29	1	681	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	56.8927
2025-08-30	1	682	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.78496
2025-08-31	1	683	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	55.7952666666666
2025-09-01	1	684	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	55.7195
2025-09-03	1	685	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.36935
2025-09-05	1	686	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	32.58288
2025-09-06	1	687	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	42.3036
2025-09-07	1	688	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.8601599999999
2025-09-08	1	689	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	62.2976333333333
2025-09-09	1	690	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	23.1629
2025-09-10	1	691	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.96496
2025-09-11	1	692	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	57.5141
2025-09-12	1	693	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.2842
2025-09-14	1	694	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.31948
2025-09-15	1	695	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.82655
2025-09-16	1	696	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.9605666666666
2025-09-17	1	697	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.5019
2025-09-19	1	698	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.54076
2025-09-20	1	699	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.76024
2025-09-21	1	700	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.3910333333333
2025-09-22	1	701	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	57.6308333333333
2025-09-23	1	702	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.17176
2025-09-24	1	703	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	51.9984
2025-09-25	1	704	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.943475
2025-09-26	1	705	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	27.609385
2025-09-27	1	706	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.3593333333333
2025-09-28	1	707	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	23.1823
2025-09-29	1	708	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	44.6961
2025-09-30	1	709	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	64.69395
2025-10-01	1	710	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.6694
2025-10-03	1	711	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.6530333333333
2025-10-04	1	712	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.14395
2025-10-05	1	713	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	56.6622666666666
2025-10-06	1	714	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	50.9094
2025-10-07	1	715	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.1177
2025-10-08	1	716	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	46.3005749999999
2025-10-09	1	717	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.42485
2025-10-10	1	718	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.6321333333333
2025-10-12	1	719	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.6465333333333
2025-10-13	1	720	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.23805
2025-10-15	1	721	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	20.92695
2025-10-16	1	722	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	53.8436333333333
2025-10-17	1	723	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	55.9342
2025-10-18	1	724	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.8102
2025-10-19	1	725	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	42.0571666666666
2025-10-20	1	726	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	51.4283666666666
2025-10-21	1	727	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.5914
2025-10-22	1	728	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.6926333333333
2025-10-23	1	729	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.900475
2025-10-24	1	730	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.1602
2025-10-25	1	731	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.4938
2025-10-26	1	732	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	28.4623
2025-10-27	1	733	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	53.5194999999999
2025-10-28	1	734	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.6156
2025-10-29	1	735	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.3005333333333
2025-10-30	1	736	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.2633
2025-10-31	1	737	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	24.95791
2025-11-02	1	738	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	32.0336666666666
2025-11-03	1	739	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	63.0199499999999
2025-11-04	1	740	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	72.3312
2025-11-05	1	741	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.0571666666666
2025-11-06	1	742	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.651125
2025-11-07	1	743	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	50.18695
2025-11-08	1	744	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	65.0138
2025-11-09	1	745	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	70.3641
2025-11-10	1	746	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	51.6771
2025-11-11	1	747	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	26.8279666666666
2025-11-12	1	748	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	53.9484
2025-11-13	1	749	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.9503
2025-11-14	1	750	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.84292
2025-11-15	1	751	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.0341666666666
2025-11-16	1	752	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.2419
2025-11-17	1	753	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.5612333333333
2025-11-18	1	754	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.5997999999999
2025-11-19	1	755	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.2625666666666
2025-11-21	1	756	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	36.1605333333333
2025-11-22	1	757	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.1566
2025-11-23	1	758	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.814825
2025-11-24	1	759	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.9307333333333
2025-11-25	1	760	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.3788333333333
2025-11-26	1	761	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	36.8402
2025-11-27	1	762	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.3516
2025-11-28	1	763	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.6344
2025-11-29	1	764	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	61.5380666666666
2025-11-30	1	765	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	56.60415
2025-12-01	1	766	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.0581333333333
2025-12-02	1	767	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.9447666666666
2025-12-03	1	768	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	55.04065
2025-12-04	1	769	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.009225
2025-12-05	1	770	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	49.9017
2025-12-06	1	771	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	50.2397
2025-12-07	1	772	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	36.26515
2025-12-08	1	773	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	25.636825
2025-12-09	1	774	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.4690666666666
2025-12-10	1	775	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.4453
2025-12-11	1	776	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	46.4575333333333
2025-12-12	1	777	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	46.2185
2025-12-14	1	778	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.2815
2025-12-15	1	779	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	54.9342666666666
2025-12-16	1	780	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.9968666666666
2025-12-17	1	781	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.6861333333333
2025-12-18	1	782	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.1506
2025-12-19	1	783	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	47.2091666666666
2025-12-20	1	784	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.0364
2025-12-21	1	785	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	50.3427
2025-12-22	1	786	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	59.2826666666666
2025-12-23	1	787	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.15315
2025-12-25	1	788	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.0584666666666
2025-12-26	1	789	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.9196
2025-12-27	1	790	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	55.35735
2025-12-28	1	791	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	28.0201
2025-12-29	1	792	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	27.1674333333333
2025-12-30	1	793	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	47.384425
2025-12-31	1	794	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.2252
2026-01-01	1	795	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	30.2318
2026-01-05	1	796	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.6715
2026-01-06	1	797	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	47.5052
2026-01-07	1	798	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.77115
2026-01-09	1	799	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	44.3895
2026-01-11	1	800	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.0406
2026-01-12	1	801	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	44.110525
2026-01-13	1	802	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	58.97115
2026-01-14	1	803	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.66605
2026-01-15	1	804	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.58345
2026-01-16	1	805	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.20418
2026-01-17	1	806	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	46.55695
2026-01-18	1	807	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	51.47195
2026-01-19	1	808	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	32.705575
2026-01-20	1	809	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.291825
2026-01-22	1	810	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	50.403175
2026-01-23	1	811	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.5644999999999
2026-01-24	1	812	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.792
2026-01-27	1	813	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	36.9014
2026-01-28	1	814	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.62495
2026-01-30	1	815	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.5493
2026-01-31	1	816	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.5182
2026-02-02	1	817	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	42.0635666666666
2026-02-03	1	818	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.6804333333333
2026-02-04	1	819	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.8334999999999
2026-02-05	1	820	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.2035
2026-02-06	1	821	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.2284
2026-02-07	1	822	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.0753
2026-02-09	1	823	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	27.68635
2026-02-10	1	824	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	22.99156
2026-02-11	1	825	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.23122
2026-02-12	1	826	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	51.2660999999999
2026-02-13	1	827	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.2475333333333
2026-02-14	1	828	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.9171
2026-02-15	1	829	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.0086
2026-02-16	1	830	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.6662
2026-02-17	1	831	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.1459666666666
2026-02-18	1	832	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.8835666666666
2026-02-19	1	833	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	77.875
2026-02-20	1	834	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	44.7553
2026-02-21	1	835	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.7879499999999
2026-02-23	1	836	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.83255
2026-02-24	1	837	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.39
2026-02-25	1	838	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.5737333333333
2026-02-26	1	839	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.4957
2026-02-27	1	840	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.8066333333333
2026-02-28	1	841	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	61.6859
2026-03-02	1	842	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	28.1212
2026-03-03	1	843	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.7293
2026-03-04	1	844	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	23.8785333333333
2026-03-05	1	845	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	52.0756333333333
2026-03-06	1	846	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.5228
2026-03-10	1	847	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.9455
2026-03-11	1	848	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	54.3544
2026-03-12	1	849	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	57.1861333333333
2026-03-13	1	850	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.1867333333333
2026-03-16	1	851	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.4967
2026-03-17	1	852	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.1742
2026-03-18	1	853	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.131
2026-03-19	1	854	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.6176666666666
2026-03-20	1	855	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.8033666666666
2026-03-22	1	856	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	51.4592
2026-03-23	1	857	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.7396333333333
2026-03-24	1	858	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	33.3275666666666
2026-03-25	1	859	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.3506
2026-03-26	1	860	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	48.1474833333333
2026-03-27	1	861	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.9445799999999
2026-03-30	1	862	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.1450942857142
2026-03-31	1	863	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	29.72965
2026-04-01	1	864	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	44.30395
2026-04-02	1	865	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.47935
2026-04-03	1	866	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	41.7432333333333
2026-04-04	1	867	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.46985
2026-04-05	1	868	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	25.0566333333333
2026-04-06	1	869	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	32.7004
2026-04-10	1	870	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	39.06275
2026-04-11	1	871	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	64.6845
2026-04-12	1	872	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	31.4732
2026-04-13	1	873	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	38.4843714285714
2026-04-15	1	874	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	45.8655
2026-04-16	1	875	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.9125666666666
2026-04-17	1	876	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.6459166666666
2026-04-18	1	877	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	34.5883666666666
2026-04-19	1	878	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	36.9942333333333
2026-04-20	1	879	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	40.30875
2026-04-21	1	880	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	21.6699
2026-04-22	1	881	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	47.217425
2026-04-23	1	882	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.1833714285714
2026-04-24	1	883	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	28.7619666666666
2026-04-25	1	884	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	37.1737
2026-04-26	1	885	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	43.4379333333333
2026-04-28	1	886	HKQuantityTypeIdentifierHeartRateVariabilitySDNN	35.5514333333333
2025-06-01	1	887	HKQuantityTypeIdentifierOxygenSaturation	0.966666666666666
2025-06-02	1	888	HKQuantityTypeIdentifierOxygenSaturation	0.953333333333333
2025-06-03	1	889	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-06-04	1	890	HKQuantityTypeIdentifierOxygenSaturation	0.965
2025-06-05	1	891	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-06-06	1	892	HKQuantityTypeIdentifierOxygenSaturation	0.982
2025-06-07	1	893	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-06-08	1	894	HKQuantityTypeIdentifierOxygenSaturation	0.975
2025-06-10	1	895	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-06-11	1	896	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-06-13	1	897	HKQuantityTypeIdentifierOxygenSaturation	0.972
2025-06-14	1	898	HKQuantityTypeIdentifierOxygenSaturation	0.965
2025-06-15	1	899	HKQuantityTypeIdentifierOxygenSaturation	0.9375
2025-06-16	1	900	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-06-17	1	901	HKQuantityTypeIdentifierOxygenSaturation	0.973
2025-06-18	1	902	HKQuantityTypeIdentifierOxygenSaturation	0.965
2025-06-20	1	903	HKQuantityTypeIdentifierOxygenSaturation	0.964285714285714
2025-06-21	1	904	HKQuantityTypeIdentifierOxygenSaturation	0.9625
2025-06-22	1	905	HKQuantityTypeIdentifierOxygenSaturation	0.938888888888888
2025-06-23	1	906	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2025-06-27	1	907	HKQuantityTypeIdentifierOxygenSaturation	0.975714285714285
2025-06-28	1	908	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-06-29	1	909	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-06-30	1	910	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-07-04	1	911	HKQuantityTypeIdentifierOxygenSaturation	0.983333333333333
2025-07-06	1	912	HKQuantityTypeIdentifierOxygenSaturation	0.986666666666666
2025-07-07	1	913	HKQuantityTypeIdentifierOxygenSaturation	0.9775
2025-07-08	1	914	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2025-07-11	1	915	HKQuantityTypeIdentifierOxygenSaturation	0.978571428571428
2025-07-12	1	916	HKQuantityTypeIdentifierOxygenSaturation	0.966666666666666
2025-07-13	1	917	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-07-14	1	918	HKQuantityTypeIdentifierOxygenSaturation	0.986
2025-07-15	1	919	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-07-18	1	920	HKQuantityTypeIdentifierOxygenSaturation	0.9675
2025-07-20	1	921	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-07-24	1	922	HKQuantityTypeIdentifierOxygenSaturation	0.985
2025-07-25	1	923	HKQuantityTypeIdentifierOxygenSaturation	0.966666666666666
2025-07-26	1	924	HKQuantityTypeIdentifierOxygenSaturation	0.96
2025-07-27	1	925	HKQuantityTypeIdentifierOxygenSaturation	0.95
2025-07-28	1	926	HKQuantityTypeIdentifierOxygenSaturation	0.961666666666666
2025-07-29	1	927	HKQuantityTypeIdentifierOxygenSaturation	0.983333333333333
2025-07-30	1	928	HKQuantityTypeIdentifierOxygenSaturation	0.965
2025-07-31	1	929	HKQuantityTypeIdentifierOxygenSaturation	0.982857142857142
2025-08-01	1	930	HKQuantityTypeIdentifierOxygenSaturation	0.983333333333333
2025-08-02	1	931	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-08-03	1	932	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-08-04	1	933	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-08-05	1	934	HKQuantityTypeIdentifierOxygenSaturation	0.968
2025-08-07	1	935	HKQuantityTypeIdentifierOxygenSaturation	0.966666666666666
2025-08-08	1	936	HKQuantityTypeIdentifierOxygenSaturation	0.97125
2025-08-09	1	937	HKQuantityTypeIdentifierOxygenSaturation	0.96
2025-08-10	1	938	HKQuantityTypeIdentifierOxygenSaturation	0.982
2025-08-11	1	939	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-08-12	1	940	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-08-13	1	941	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-08-15	1	942	HKQuantityTypeIdentifierOxygenSaturation	0.983333333333333
2025-08-16	1	943	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-08-18	1	944	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-08-19	1	945	HKQuantityTypeIdentifierOxygenSaturation	0.975714285714285
2025-08-20	1	946	HKQuantityTypeIdentifierOxygenSaturation	0.974285714285714
2025-08-21	1	947	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-08-22	1	948	HKQuantityTypeIdentifierOxygenSaturation	0.975
2025-08-23	1	949	HKQuantityTypeIdentifierOxygenSaturation	0.9675
2025-08-24	1	950	HKQuantityTypeIdentifierOxygenSaturation	0.963333333333333
2025-08-25	1	951	HKQuantityTypeIdentifierOxygenSaturation	0.948
2025-08-26	1	952	HKQuantityTypeIdentifierOxygenSaturation	0.966666666666666
2025-08-27	1	953	HKQuantityTypeIdentifierOxygenSaturation	0.978571428571428
2025-08-28	1	954	HKQuantityTypeIdentifierOxygenSaturation	0.95
2025-08-29	1	955	HKQuantityTypeIdentifierOxygenSaturation	0.978333333333333
2025-08-30	1	956	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-09-01	1	957	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-09-03	1	958	HKQuantityTypeIdentifierOxygenSaturation	0.965714285714285
2025-09-05	1	959	HKQuantityTypeIdentifierOxygenSaturation	0.976
2025-09-06	1	960	HKQuantityTypeIdentifierOxygenSaturation	0.983636363636363
2025-09-07	1	961	HKQuantityTypeIdentifierOxygenSaturation	0.963333333333333
2025-09-08	1	962	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-09-09	1	963	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-09-10	1	964	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-09-11	1	965	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-09-12	1	966	HKQuantityTypeIdentifierOxygenSaturation	0.974285714285714
2025-09-14	1	967	HKQuantityTypeIdentifierOxygenSaturation	0.964
2025-09-15	1	968	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-09-16	1	969	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-09-17	1	970	HKQuantityTypeIdentifierOxygenSaturation	0.975
2025-09-19	1	971	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-09-20	1	972	HKQuantityTypeIdentifierOxygenSaturation	0.995
2025-09-21	1	973	HKQuantityTypeIdentifierOxygenSaturation	0.96
2025-09-22	1	974	HKQuantityTypeIdentifierOxygenSaturation	0.985
2025-09-23	1	975	HKQuantityTypeIdentifierOxygenSaturation	0.985
2025-09-24	1	976	HKQuantityTypeIdentifierOxygenSaturation	0.972
2025-09-25	1	977	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-09-26	1	978	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-09-27	1	979	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2025-09-28	1	980	HKQuantityTypeIdentifierOxygenSaturation	0.966666666666666
2025-09-29	1	981	HKQuantityTypeIdentifierOxygenSaturation	0.958333333333333
2025-09-30	1	982	HKQuantityTypeIdentifierOxygenSaturation	0.9875
2025-10-01	1	983	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-10-03	1	984	HKQuantityTypeIdentifierOxygenSaturation	0.978333333333333
2025-10-04	1	985	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2025-10-05	1	986	HKQuantityTypeIdentifierOxygenSaturation	0.972
2025-10-06	1	987	HKQuantityTypeIdentifierOxygenSaturation	0.9825
2025-10-07	1	988	HKQuantityTypeIdentifierOxygenSaturation	0.9875
2025-10-08	1	989	HKQuantityTypeIdentifierOxygenSaturation	0.977272727272727
2025-10-09	1	990	HKQuantityTypeIdentifierOxygenSaturation	0.983333333333333
2025-10-10	1	991	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-10-12	1	992	HKQuantityTypeIdentifierOxygenSaturation	0.975
2025-10-13	1	993	HKQuantityTypeIdentifierOxygenSaturation	0.9675
2025-10-15	1	994	HKQuantityTypeIdentifierOxygenSaturation	0.945
2025-10-16	1	995	HKQuantityTypeIdentifierOxygenSaturation	0.971111111111111
2025-10-17	1	996	HKQuantityTypeIdentifierOxygenSaturation	1
2025-10-18	1	997	HKQuantityTypeIdentifierOxygenSaturation	0.975
2025-10-19	1	998	HKQuantityTypeIdentifierOxygenSaturation	0.975
2025-10-20	1	999	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-10-21	1	1000	HKQuantityTypeIdentifierOxygenSaturation	0.981666666666666
2025-10-22	1	1001	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-10-23	1	1002	HKQuantityTypeIdentifierOxygenSaturation	0.974
2025-10-24	1	1003	HKQuantityTypeIdentifierOxygenSaturation	0.971428571428571
2025-10-25	1	1004	HKQuantityTypeIdentifierOxygenSaturation	0.974
2025-10-26	1	1005	HKQuantityTypeIdentifierOxygenSaturation	0.936666666666666
2025-10-27	1	1006	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-10-28	1	1007	HKQuantityTypeIdentifierOxygenSaturation	0.986666666666666
2025-10-29	1	1008	HKQuantityTypeIdentifierOxygenSaturation	0.978333333333333
2025-10-30	1	1009	HKQuantityTypeIdentifierOxygenSaturation	0.97375
2025-10-31	1	1010	HKQuantityTypeIdentifierOxygenSaturation	0.974615384615384
2025-11-01	1	1011	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-11-02	1	1012	HKQuantityTypeIdentifierOxygenSaturation	0.976
2025-11-03	1	1013	HKQuantityTypeIdentifierOxygenSaturation	0.94
2025-11-04	1	1014	HKQuantityTypeIdentifierOxygenSaturation	0.955
2025-11-05	1	1015	HKQuantityTypeIdentifierOxygenSaturation	0.9675
2025-11-06	1	1016	HKQuantityTypeIdentifierOxygenSaturation	0.968
2025-11-07	1	1017	HKQuantityTypeIdentifierOxygenSaturation	0.95125
2025-11-09	1	1018	HKQuantityTypeIdentifierOxygenSaturation	0.978
2025-11-10	1	1019	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-11-11	1	1020	HKQuantityTypeIdentifierOxygenSaturation	0.9725
2025-11-12	1	1021	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-11-13	1	1022	HKQuantityTypeIdentifierOxygenSaturation	0.964
2025-11-14	1	1023	HKQuantityTypeIdentifierOxygenSaturation	0.978571428571428
2025-11-15	1	1024	HKQuantityTypeIdentifierOxygenSaturation	0.945
2025-11-16	1	1025	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-11-17	1	1026	HKQuantityTypeIdentifierOxygenSaturation	0.985
2025-11-18	1	1027	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2025-11-19	1	1028	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-11-21	1	1029	HKQuantityTypeIdentifierOxygenSaturation	0.976
2025-11-22	1	1030	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-11-23	1	1031	HKQuantityTypeIdentifierOxygenSaturation	0.986
2025-11-24	1	1032	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-11-25	1	1033	HKQuantityTypeIdentifierOxygenSaturation	0.971111111111111
2025-11-26	1	1034	HKQuantityTypeIdentifierOxygenSaturation	0.978571428571428
2025-11-27	1	1035	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-11-28	1	1036	HKQuantityTypeIdentifierOxygenSaturation	0.972222222222222
2025-11-29	1	1037	HKQuantityTypeIdentifierOxygenSaturation	0.966666666666666
2025-11-30	1	1038	HKQuantityTypeIdentifierOxygenSaturation	1
2025-12-01	1	1039	HKQuantityTypeIdentifierOxygenSaturation	0.968
2025-12-02	1	1040	HKQuantityTypeIdentifierOxygenSaturation	0.976363636363636
2025-12-03	1	1041	HKQuantityTypeIdentifierOxygenSaturation	0.993333333333333
2025-12-04	1	1042	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2025-12-07	1	1043	HKQuantityTypeIdentifierOxygenSaturation	1
2025-12-08	1	1044	HKQuantityTypeIdentifierOxygenSaturation	0.983333333333333
2025-12-09	1	1045	HKQuantityTypeIdentifierOxygenSaturation	0.967142857142857
2025-12-10	1	1046	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-12-11	1	1047	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-12-12	1	1048	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-12-14	1	1049	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-12-15	1	1050	HKQuantityTypeIdentifierOxygenSaturation	0.9775
2025-12-16	1	1051	HKQuantityTypeIdentifierOxygenSaturation	0.97
2025-12-17	1	1052	HKQuantityTypeIdentifierOxygenSaturation	0.977777777777778
2025-12-18	1	1053	HKQuantityTypeIdentifierOxygenSaturation	0.96
2025-12-19	1	1054	HKQuantityTypeIdentifierOxygenSaturation	0.974
2025-12-20	1	1055	HKQuantityTypeIdentifierOxygenSaturation	0.95
2025-12-21	1	1056	HKQuantityTypeIdentifierOxygenSaturation	0.96
2025-12-22	1	1057	HKQuantityTypeIdentifierOxygenSaturation	0.96
2025-12-23	1	1058	HKQuantityTypeIdentifierOxygenSaturation	0.98
2025-12-25	1	1059	HKQuantityTypeIdentifierOxygenSaturation	0.985
2025-12-26	1	1060	HKQuantityTypeIdentifierOxygenSaturation	0.99
2025-12-27	1	1061	HKQuantityTypeIdentifierOxygenSaturation	0.985
2025-12-28	1	1062	HKQuantityTypeIdentifierOxygenSaturation	0.975
2025-12-29	1	1063	HKQuantityTypeIdentifierOxygenSaturation	0.952
2025-12-30	1	1064	HKQuantityTypeIdentifierOxygenSaturation	0.96
2025-12-31	1	1065	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-01-01	1	1066	HKQuantityTypeIdentifierOxygenSaturation	0.9725
2026-01-05	1	1067	HKQuantityTypeIdentifierOxygenSaturation	0.95
2026-01-07	1	1068	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-01-11	1	1069	HKQuantityTypeIdentifierOxygenSaturation	1
2026-01-12	1	1070	HKQuantityTypeIdentifierOxygenSaturation	0.9675
2026-01-13	1	1071	HKQuantityTypeIdentifierOxygenSaturation	0.977142857142857
2026-01-14	1	1072	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-01-15	1	1073	HKQuantityTypeIdentifierOxygenSaturation	0.983
2026-01-16	1	1074	HKQuantityTypeIdentifierOxygenSaturation	0.977777777777778
2026-01-17	1	1075	HKQuantityTypeIdentifierOxygenSaturation	0.955
2026-01-18	1	1076	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-01-19	1	1077	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2026-01-20	1	1078	HKQuantityTypeIdentifierOxygenSaturation	0.957142857142857
2026-01-22	1	1079	HKQuantityTypeIdentifierOxygenSaturation	0.98625
2026-01-23	1	1080	HKQuantityTypeIdentifierOxygenSaturation	0.9725
2026-01-24	1	1081	HKQuantityTypeIdentifierOxygenSaturation	0.975
2026-01-27	1	1082	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-01-28	1	1083	HKQuantityTypeIdentifierOxygenSaturation	1
2026-01-30	1	1084	HKQuantityTypeIdentifierOxygenSaturation	0.965
2026-01-31	1	1085	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-02-02	1	1086	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-02-03	1	1087	HKQuantityTypeIdentifierOxygenSaturation	0.974
2026-02-04	1	1088	HKQuantityTypeIdentifierOxygenSaturation	0.9825
2026-02-05	1	1089	HKQuantityTypeIdentifierOxygenSaturation	0.985
2026-02-06	1	1090	HKQuantityTypeIdentifierOxygenSaturation	0.985714285714285
2026-02-07	1	1091	HKQuantityTypeIdentifierOxygenSaturation	0.96
2026-02-09	1	1092	HKQuantityTypeIdentifierOxygenSaturation	0.9675
2026-02-10	1	1093	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2026-02-11	1	1094	HKQuantityTypeIdentifierOxygenSaturation	0.955714285714285
2026-02-12	1	1095	HKQuantityTypeIdentifierOxygenSaturation	0.985
2026-02-13	1	1096	HKQuantityTypeIdentifierOxygenSaturation	0.97375
2026-02-14	1	1097	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-02-15	1	1098	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2026-02-16	1	1099	HKQuantityTypeIdentifierOxygenSaturation	0.977
2026-02-17	1	1100	HKQuantityTypeIdentifierOxygenSaturation	0.9525
2026-02-18	1	1101	HKQuantityTypeIdentifierOxygenSaturation	0.975
2026-02-19	1	1102	HKQuantityTypeIdentifierOxygenSaturation	0.9825
2026-02-20	1	1103	HKQuantityTypeIdentifierOxygenSaturation	0.97875
2026-02-21	1	1104	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-02-23	1	1105	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-02-24	1	1106	HKQuantityTypeIdentifierOxygenSaturation	0.978888888888888
2026-02-25	1	1107	HKQuantityTypeIdentifierOxygenSaturation	0.983333333333333
2026-02-26	1	1108	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-02-27	1	1109	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-02-28	1	1110	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-03-02	1	1111	HKQuantityTypeIdentifierOxygenSaturation	0.9675
2026-03-03	1	1112	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2026-03-04	1	1113	HKQuantityTypeIdentifierOxygenSaturation	0.967142857142857
2026-03-05	1	1114	HKQuantityTypeIdentifierOxygenSaturation	0.972222222222222
2026-03-06	1	1115	HKQuantityTypeIdentifierOxygenSaturation	0.972
2026-03-10	1	1116	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-03-11	1	1117	HKQuantityTypeIdentifierOxygenSaturation	0.965
2026-03-12	1	1118	HKQuantityTypeIdentifierOxygenSaturation	0.974285714285714
2026-03-13	1	1119	HKQuantityTypeIdentifierOxygenSaturation	0.984285714285714
2026-03-16	1	1120	HKQuantityTypeIdentifierOxygenSaturation	0.978333333333333
2026-03-17	1	1121	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-03-18	1	1122	HKQuantityTypeIdentifierOxygenSaturation	0.975714285714285
2026-03-19	1	1123	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-03-20	1	1124	HKQuantityTypeIdentifierOxygenSaturation	0.984285714285714
2026-03-22	1	1125	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-03-23	1	1126	HKQuantityTypeIdentifierOxygenSaturation	0.975
2026-03-24	1	1127	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-03-25	1	1128	HKQuantityTypeIdentifierOxygenSaturation	0.974
2026-03-26	1	1129	HKQuantityTypeIdentifierOxygenSaturation	0.975
2026-03-27	1	1130	HKQuantityTypeIdentifierOxygenSaturation	0.981428571428571
2026-03-30	1	1131	HKQuantityTypeIdentifierOxygenSaturation	0.973
2026-03-31	1	1132	HKQuantityTypeIdentifierOxygenSaturation	0.973333333333333
2026-04-01	1	1133	HKQuantityTypeIdentifierOxygenSaturation	0.985
2026-04-02	1	1134	HKQuantityTypeIdentifierOxygenSaturation	0.976
2026-04-03	1	1135	HKQuantityTypeIdentifierOxygenSaturation	0.986666666666666
2026-04-05	1	1136	HKQuantityTypeIdentifierOxygenSaturation	0.976666666666666
2026-04-10	1	1137	HKQuantityTypeIdentifierOxygenSaturation	0.965555555555555
2026-04-11	1	1138	HKQuantityTypeIdentifierOxygenSaturation	1
2026-04-13	1	1139	HKQuantityTypeIdentifierOxygenSaturation	0.977272727272727
2026-04-15	1	1140	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-04-16	1	1141	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-04-17	1	1142	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-04-18	1	1143	HKQuantityTypeIdentifierOxygenSaturation	0.965
2026-04-19	1	1144	HKQuantityTypeIdentifierOxygenSaturation	0.956666666666666
2026-04-20	1	1145	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-04-21	1	1146	HKQuantityTypeIdentifierOxygenSaturation	0.98
2026-04-22	1	1147	HKQuantityTypeIdentifierOxygenSaturation	0.965714285714285
2026-04-23	1	1148	HKQuantityTypeIdentifierOxygenSaturation	0.975
2026-04-24	1	1149	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-04-25	1	1150	HKQuantityTypeIdentifierOxygenSaturation	0.97
2026-04-26	1	1151	HKQuantityTypeIdentifierOxygenSaturation	1
2026-04-28	1	1152	HKQuantityTypeIdentifierOxygenSaturation	0.977142857142857
2025-06-22	1	1153	HKQuantityTypeIdentifierRespiratoryRate	12.4090909090909
2025-07-26	1	1154	HKQuantityTypeIdentifierRespiratoryRate	8
2025-07-31	1	1155	HKQuantityTypeIdentifierRespiratoryRate	20.5
2025-06-01	1	1156	HKQuantityTypeIdentifierRestingHeartRate	73
2025-06-02	1	1157	HKQuantityTypeIdentifierRestingHeartRate	69
2025-06-03	1	1158	HKQuantityTypeIdentifierRestingHeartRate	72
2025-06-04	1	1159	HKQuantityTypeIdentifierRestingHeartRate	73
2025-06-06	1	1160	HKQuantityTypeIdentifierRestingHeartRate	72
2025-06-07	1	1161	HKQuantityTypeIdentifierRestingHeartRate	81
2025-06-08	1	1162	HKQuantityTypeIdentifierRestingHeartRate	76
2025-06-10	1	1163	HKQuantityTypeIdentifierRestingHeartRate	70
2025-06-11	1	1164	HKQuantityTypeIdentifierRestingHeartRate	72
2025-06-13	1	1165	HKQuantityTypeIdentifierRestingHeartRate	74
2025-06-14	1	1166	HKQuantityTypeIdentifierRestingHeartRate	99
2025-06-15	1	1167	HKQuantityTypeIdentifierRestingHeartRate	80
2025-06-16	1	1168	HKQuantityTypeIdentifierRestingHeartRate	73
2025-06-17	1	1169	HKQuantityTypeIdentifierRestingHeartRate	68
2025-06-18	1	1170	HKQuantityTypeIdentifierRestingHeartRate	63
2025-06-19	1	1171	HKQuantityTypeIdentifierRestingHeartRate	71
2025-06-20	1	1172	HKQuantityTypeIdentifierRestingHeartRate	79
2025-06-21	1	1173	HKQuantityTypeIdentifierRestingHeartRate	72
2025-06-22	1	1174	HKQuantityTypeIdentifierRestingHeartRate	72
2025-06-23	1	1175	HKQuantityTypeIdentifierRestingHeartRate	90
2025-06-26	1	1176	HKQuantityTypeIdentifierRestingHeartRate	79
2025-06-27	1	1177	HKQuantityTypeIdentifierRestingHeartRate	71
2025-06-28	1	1178	HKQuantityTypeIdentifierRestingHeartRate	73
2025-06-29	1	1179	HKQuantityTypeIdentifierRestingHeartRate	74
2025-06-30	1	1180	HKQuantityTypeIdentifierRestingHeartRate	72
2025-07-04	1	1181	HKQuantityTypeIdentifierRestingHeartRate	76
2025-07-05	1	1182	HKQuantityTypeIdentifierRestingHeartRate	74
2025-07-06	1	1183	HKQuantityTypeIdentifierRestingHeartRate	75
2025-07-07	1	1184	HKQuantityTypeIdentifierRestingHeartRate	74
2025-07-08	1	1185	HKQuantityTypeIdentifierRestingHeartRate	75
2025-07-11	1	1186	HKQuantityTypeIdentifierRestingHeartRate	84
2025-07-12	1	1187	HKQuantityTypeIdentifierRestingHeartRate	82
2025-07-13	1	1188	HKQuantityTypeIdentifierRestingHeartRate	80
2025-07-14	1	1189	HKQuantityTypeIdentifierRestingHeartRate	74
2025-07-15	1	1190	HKQuantityTypeIdentifierRestingHeartRate	71
2025-07-18	1	1191	HKQuantityTypeIdentifierRestingHeartRate	80
2025-07-20	1	1192	HKQuantityTypeIdentifierRestingHeartRate	91
2025-07-21	1	1193	HKQuantityTypeIdentifierRestingHeartRate	91
2025-07-24	1	1194	HKQuantityTypeIdentifierRestingHeartRate	75
2025-07-25	1	1195	HKQuantityTypeIdentifierRestingHeartRate	76
2025-07-26	1	1196	HKQuantityTypeIdentifierRestingHeartRate	91
2025-07-27	1	1197	HKQuantityTypeIdentifierRestingHeartRate	74
2025-07-28	1	1198	HKQuantityTypeIdentifierRestingHeartRate	67
2025-07-29	1	1199	HKQuantityTypeIdentifierRestingHeartRate	71
2025-07-30	1	1200	HKQuantityTypeIdentifierRestingHeartRate	73
2025-07-31	1	1201	HKQuantityTypeIdentifierRestingHeartRate	71
2025-08-01	1	1202	HKQuantityTypeIdentifierRestingHeartRate	68
2025-08-02	1	1203	HKQuantityTypeIdentifierRestingHeartRate	83
2025-08-03	1	1204	HKQuantityTypeIdentifierRestingHeartRate	76
2025-08-04	1	1205	HKQuantityTypeIdentifierRestingHeartRate	71
2025-08-05	1	1206	HKQuantityTypeIdentifierRestingHeartRate	80
2025-08-07	1	1207	HKQuantityTypeIdentifierRestingHeartRate	84
2025-08-08	1	1208	HKQuantityTypeIdentifierRestingHeartRate	73
2025-08-09	1	1209	HKQuantityTypeIdentifierRestingHeartRate	73
2025-08-10	1	1210	HKQuantityTypeIdentifierRestingHeartRate	79
2025-08-11	1	1211	HKQuantityTypeIdentifierRestingHeartRate	71
2025-08-12	1	1212	HKQuantityTypeIdentifierRestingHeartRate	84
2025-08-13	1	1213	HKQuantityTypeIdentifierRestingHeartRate	69
2025-08-14	1	1214	HKQuantityTypeIdentifierRestingHeartRate	74
2025-08-15	1	1215	HKQuantityTypeIdentifierRestingHeartRate	71
2025-08-16	1	1216	HKQuantityTypeIdentifierRestingHeartRate	80
2025-08-18	1	1217	HKQuantityTypeIdentifierRestingHeartRate	69
2025-08-19	1	1218	HKQuantityTypeIdentifierRestingHeartRate	72
2025-08-20	1	1219	HKQuantityTypeIdentifierRestingHeartRate	72
2025-08-21	1	1220	HKQuantityTypeIdentifierRestingHeartRate	77
2025-08-22	1	1221	HKQuantityTypeIdentifierRestingHeartRate	72
2025-08-23	1	1222	HKQuantityTypeIdentifierRestingHeartRate	72
2025-08-24	1	1223	HKQuantityTypeIdentifierRestingHeartRate	80
2025-08-25	1	1224	HKQuantityTypeIdentifierRestingHeartRate	74
2025-08-26	1	1225	HKQuantityTypeIdentifierRestingHeartRate	73
2025-08-27	1	1226	HKQuantityTypeIdentifierRestingHeartRate	73
2025-08-28	1	1227	HKQuantityTypeIdentifierRestingHeartRate	72
2025-08-29	1	1228	HKQuantityTypeIdentifierRestingHeartRate	69
2025-08-30	1	1229	HKQuantityTypeIdentifierRestingHeartRate	85
2025-08-31	1	1230	HKQuantityTypeIdentifierRestingHeartRate	74
2025-09-01	1	1231	HKQuantityTypeIdentifierRestingHeartRate	66
2025-09-03	1	1232	HKQuantityTypeIdentifierRestingHeartRate	71
2025-09-05	1	1233	HKQuantityTypeIdentifierRestingHeartRate	74
2025-09-06	1	1234	HKQuantityTypeIdentifierRestingHeartRate	74
2025-09-07	1	1235	HKQuantityTypeIdentifierRestingHeartRate	74
2025-09-08	1	1236	HKQuantityTypeIdentifierRestingHeartRate	69
2025-09-09	1	1237	HKQuantityTypeIdentifierRestingHeartRate	79
2025-09-10	1	1238	HKQuantityTypeIdentifierRestingHeartRate	79
2025-09-11	1	1239	HKQuantityTypeIdentifierRestingHeartRate	74
2025-09-12	1	1240	HKQuantityTypeIdentifierRestingHeartRate	71
2025-09-14	1	1241	HKQuantityTypeIdentifierRestingHeartRate	80
2025-09-15	1	1242	HKQuantityTypeIdentifierRestingHeartRate	77
2025-09-16	1	1243	HKQuantityTypeIdentifierRestingHeartRate	75
2025-09-17	1	1244	HKQuantityTypeIdentifierRestingHeartRate	75
2025-09-19	1	1245	HKQuantityTypeIdentifierRestingHeartRate	72
2025-09-20	1	1246	HKQuantityTypeIdentifierRestingHeartRate	74
2025-09-21	1	1247	HKQuantityTypeIdentifierRestingHeartRate	80
2025-09-22	1	1248	HKQuantityTypeIdentifierRestingHeartRate	66
2025-09-23	1	1249	HKQuantityTypeIdentifierRestingHeartRate	79
2025-09-24	1	1250	HKQuantityTypeIdentifierRestingHeartRate	69
2025-09-25	1	1251	HKQuantityTypeIdentifierRestingHeartRate	69
2025-09-26	1	1252	HKQuantityTypeIdentifierRestingHeartRate	80
2025-09-27	1	1253	HKQuantityTypeIdentifierRestingHeartRate	71
2025-09-28	1	1254	HKQuantityTypeIdentifierRestingHeartRate	82
2025-09-29	1	1255	HKQuantityTypeIdentifierRestingHeartRate	71
2025-09-30	1	1256	HKQuantityTypeIdentifierRestingHeartRate	71
2025-10-01	1	1257	HKQuantityTypeIdentifierRestingHeartRate	78
2025-10-03	1	1258	HKQuantityTypeIdentifierRestingHeartRate	79
2025-10-04	1	1259	HKQuantityTypeIdentifierRestingHeartRate	79
2025-10-05	1	1260	HKQuantityTypeIdentifierRestingHeartRate	79
2025-10-06	1	1261	HKQuantityTypeIdentifierRestingHeartRate	73
2025-10-07	1	1262	HKQuantityTypeIdentifierRestingHeartRate	76
2025-10-08	1	1263	HKQuantityTypeIdentifierRestingHeartRate	71
2025-10-09	1	1264	HKQuantityTypeIdentifierRestingHeartRate	73
2025-10-10	1	1265	HKQuantityTypeIdentifierRestingHeartRate	67
2025-10-12	1	1266	HKQuantityTypeIdentifierRestingHeartRate	81
2025-10-13	1	1267	HKQuantityTypeIdentifierRestingHeartRate	72
2025-10-15	1	1268	HKQuantityTypeIdentifierRestingHeartRate	79
2025-10-16	1	1269	HKQuantityTypeIdentifierRestingHeartRate	67
2025-10-17	1	1270	HKQuantityTypeIdentifierRestingHeartRate	79
2025-10-18	1	1271	HKQuantityTypeIdentifierRestingHeartRate	81
2025-10-19	1	1272	HKQuantityTypeIdentifierRestingHeartRate	77
2025-10-20	1	1273	HKQuantityTypeIdentifierRestingHeartRate	68
2025-10-21	1	1274	HKQuantityTypeIdentifierRestingHeartRate	72
2025-10-22	1	1275	HKQuantityTypeIdentifierRestingHeartRate	70
2025-10-23	1	1276	HKQuantityTypeIdentifierRestingHeartRate	76
2025-10-24	1	1277	HKQuantityTypeIdentifierRestingHeartRate	74
2025-10-25	1	1278	HKQuantityTypeIdentifierRestingHeartRate	77
2025-10-26	1	1279	HKQuantityTypeIdentifierRestingHeartRate	66
2025-10-27	1	1280	HKQuantityTypeIdentifierRestingHeartRate	66
2025-10-28	1	1281	HKQuantityTypeIdentifierRestingHeartRate	66
2025-10-29	1	1282	HKQuantityTypeIdentifierRestingHeartRate	70
2025-10-30	1	1283	HKQuantityTypeIdentifierRestingHeartRate	72
2025-10-31	1	1284	HKQuantityTypeIdentifierRestingHeartRate	71
2025-11-01	1	1285	HKQuantityTypeIdentifierRestingHeartRate	105
2025-11-02	1	1286	HKQuantityTypeIdentifierRestingHeartRate	67
2025-11-03	1	1287	HKQuantityTypeIdentifierRestingHeartRate	68
2025-11-04	1	1288	HKQuantityTypeIdentifierRestingHeartRate	74
2025-11-05	1	1289	HKQuantityTypeIdentifierRestingHeartRate	76
2025-11-06	1	1290	HKQuantityTypeIdentifierRestingHeartRate	80
2025-11-07	1	1291	HKQuantityTypeIdentifierRestingHeartRate	73
2025-11-08	1	1292	HKQuantityTypeIdentifierRestingHeartRate	81
2025-11-09	1	1293	HKQuantityTypeIdentifierRestingHeartRate	89
2025-11-10	1	1294	HKQuantityTypeIdentifierRestingHeartRate	71
2025-11-11	1	1295	HKQuantityTypeIdentifierRestingHeartRate	73
2025-11-12	1	1296	HKQuantityTypeIdentifierRestingHeartRate	71
2025-11-13	1	1297	HKQuantityTypeIdentifierRestingHeartRate	74
2025-11-14	1	1298	HKQuantityTypeIdentifierRestingHeartRate	71
2025-11-15	1	1299	HKQuantityTypeIdentifierRestingHeartRate	80
2025-11-16	1	1300	HKQuantityTypeIdentifierRestingHeartRate	79
2025-11-17	1	1301	HKQuantityTypeIdentifierRestingHeartRate	75
2025-11-18	1	1302	HKQuantityTypeIdentifierRestingHeartRate	73
2025-11-19	1	1303	HKQuantityTypeIdentifierRestingHeartRate	76
2025-11-21	1	1304	HKQuantityTypeIdentifierRestingHeartRate	73
2025-11-22	1	1305	HKQuantityTypeIdentifierRestingHeartRate	80
2025-11-23	1	1306	HKQuantityTypeIdentifierRestingHeartRate	74
2025-11-24	1	1307	HKQuantityTypeIdentifierRestingHeartRate	70
2025-11-25	1	1308	HKQuantityTypeIdentifierRestingHeartRate	73
2025-11-26	1	1309	HKQuantityTypeIdentifierRestingHeartRate	73
2025-11-27	1	1310	HKQuantityTypeIdentifierRestingHeartRate	71
2025-11-28	1	1311	HKQuantityTypeIdentifierRestingHeartRate	75
2025-11-29	1	1312	HKQuantityTypeIdentifierRestingHeartRate	71
2025-11-30	1	1313	HKQuantityTypeIdentifierRestingHeartRate	80
2025-12-01	1	1314	HKQuantityTypeIdentifierRestingHeartRate	75
2025-12-02	1	1315	HKQuantityTypeIdentifierRestingHeartRate	76
2025-12-03	1	1316	HKQuantityTypeIdentifierRestingHeartRate	72
2025-12-04	1	1317	HKQuantityTypeIdentifierRestingHeartRate	72
2025-12-05	1	1318	HKQuantityTypeIdentifierRestingHeartRate	73
2025-12-06	1	1319	HKQuantityTypeIdentifierRestingHeartRate	71
2025-12-07	1	1320	HKQuantityTypeIdentifierRestingHeartRate	75
2025-12-08	1	1321	HKQuantityTypeIdentifierRestingHeartRate	83
2025-12-09	1	1322	HKQuantityTypeIdentifierRestingHeartRate	70
2025-12-10	1	1323	HKQuantityTypeIdentifierRestingHeartRate	75
2025-12-11	1	1324	HKQuantityTypeIdentifierRestingHeartRate	71
2025-12-12	1	1325	HKQuantityTypeIdentifierRestingHeartRate	71
2025-12-14	1	1326	HKQuantityTypeIdentifierRestingHeartRate	73
2025-12-15	1	1327	HKQuantityTypeIdentifierRestingHeartRate	74
2025-12-16	1	1328	HKQuantityTypeIdentifierRestingHeartRate	75
2025-12-17	1	1329	HKQuantityTypeIdentifierRestingHeartRate	73
2025-12-18	1	1330	HKQuantityTypeIdentifierRestingHeartRate	79
2025-12-19	1	1331	HKQuantityTypeIdentifierRestingHeartRate	71
2025-12-20	1	1332	HKQuantityTypeIdentifierRestingHeartRate	75
2025-12-21	1	1333	HKQuantityTypeIdentifierRestingHeartRate	71
2025-12-22	1	1334	HKQuantityTypeIdentifierRestingHeartRate	72
2025-12-23	1	1335	HKQuantityTypeIdentifierRestingHeartRate	69
2025-12-25	1	1336	HKQuantityTypeIdentifierRestingHeartRate	69
2025-12-26	1	1337	HKQuantityTypeIdentifierRestingHeartRate	70
2025-12-27	1	1338	HKQuantityTypeIdentifierRestingHeartRate	72
2025-12-28	1	1339	HKQuantityTypeIdentifierRestingHeartRate	74
2025-12-29	1	1340	HKQuantityTypeIdentifierRestingHeartRate	84
2025-12-30	1	1341	HKQuantityTypeIdentifierRestingHeartRate	76
2025-12-31	1	1342	HKQuantityTypeIdentifierRestingHeartRate	78
2026-01-01	1	1343	HKQuantityTypeIdentifierRestingHeartRate	77
2026-01-05	1	1344	HKQuantityTypeIdentifierRestingHeartRate	85
2026-01-06	1	1345	HKQuantityTypeIdentifierRestingHeartRate	84
2026-01-07	1	1346	HKQuantityTypeIdentifierRestingHeartRate	76
2026-01-09	1	1347	HKQuantityTypeIdentifierRestingHeartRate	79
2026-01-11	1	1348	HKQuantityTypeIdentifierRestingHeartRate	70
2026-01-12	1	1349	HKQuantityTypeIdentifierRestingHeartRate	74
2026-01-13	1	1350	HKQuantityTypeIdentifierRestingHeartRate	71
2026-01-14	1	1351	HKQuantityTypeIdentifierRestingHeartRate	80
2026-01-15	1	1352	HKQuantityTypeIdentifierRestingHeartRate	75
2026-01-16	1	1353	HKQuantityTypeIdentifierRestingHeartRate	69
2026-01-17	1	1354	HKQuantityTypeIdentifierRestingHeartRate	63
2026-01-18	1	1355	HKQuantityTypeIdentifierRestingHeartRate	66
2026-01-19	1	1356	HKQuantityTypeIdentifierRestingHeartRate	67
2026-01-20	1	1357	HKQuantityTypeIdentifierRestingHeartRate	75
2026-01-22	1	1358	HKQuantityTypeIdentifierRestingHeartRate	72
2026-01-23	1	1359	HKQuantityTypeIdentifierRestingHeartRate	73
2026-01-24	1	1360	HKQuantityTypeIdentifierRestingHeartRate	80
2026-01-27	1	1361	HKQuantityTypeIdentifierRestingHeartRate	73
2026-01-28	1	1362	HKQuantityTypeIdentifierRestingHeartRate	72
2026-01-30	1	1363	HKQuantityTypeIdentifierRestingHeartRate	71
2026-01-31	1	1364	HKQuantityTypeIdentifierRestingHeartRate	77
2026-02-02	1	1365	HKQuantityTypeIdentifierRestingHeartRate	74
2026-02-03	1	1366	HKQuantityTypeIdentifierRestingHeartRate	73
2026-02-04	1	1367	HKQuantityTypeIdentifierRestingHeartRate	71
2026-02-05	1	1368	HKQuantityTypeIdentifierRestingHeartRate	70
2026-02-06	1	1369	HKQuantityTypeIdentifierRestingHeartRate	70
2026-02-07	1	1370	HKQuantityTypeIdentifierRestingHeartRate	72
2026-02-09	1	1371	HKQuantityTypeIdentifierRestingHeartRate	72
2026-02-10	1	1372	HKQuantityTypeIdentifierRestingHeartRate	84
2026-02-11	1	1373	HKQuantityTypeIdentifierRestingHeartRate	75
2026-02-12	1	1374	HKQuantityTypeIdentifierRestingHeartRate	65
2026-02-13	1	1375	HKQuantityTypeIdentifierRestingHeartRate	68
2026-02-14	1	1376	HKQuantityTypeIdentifierRestingHeartRate	70
2026-02-15	1	1377	HKQuantityTypeIdentifierRestingHeartRate	80
2026-02-16	1	1378	HKQuantityTypeIdentifierRestingHeartRate	68
2026-02-17	1	1379	HKQuantityTypeIdentifierRestingHeartRate	67
2026-02-18	1	1380	HKQuantityTypeIdentifierRestingHeartRate	67
2026-02-19	1	1381	HKQuantityTypeIdentifierRestingHeartRate	68
2026-02-20	1	1382	HKQuantityTypeIdentifierRestingHeartRate	70
2026-02-21	1	1383	HKQuantityTypeIdentifierRestingHeartRate	71
2026-02-23	1	1384	HKQuantityTypeIdentifierRestingHeartRate	73
2026-02-24	1	1385	HKQuantityTypeIdentifierRestingHeartRate	72
2026-02-25	1	1386	HKQuantityTypeIdentifierRestingHeartRate	79
2026-02-26	1	1387	HKQuantityTypeIdentifierRestingHeartRate	72
2026-02-27	1	1388	HKQuantityTypeIdentifierRestingHeartRate	73
2026-02-28	1	1389	HKQuantityTypeIdentifierRestingHeartRate	71
2026-03-02	1	1390	HKQuantityTypeIdentifierRestingHeartRate	71
2026-03-03	1	1391	HKQuantityTypeIdentifierRestingHeartRate	74
2026-03-04	1	1392	HKQuantityTypeIdentifierRestingHeartRate	92
2026-03-05	1	1393	HKQuantityTypeIdentifierRestingHeartRate	74
2026-03-06	1	1394	HKQuantityTypeIdentifierRestingHeartRate	70
2026-03-10	1	1395	HKQuantityTypeIdentifierRestingHeartRate	81
2026-03-11	1	1396	HKQuantityTypeIdentifierRestingHeartRate	84
2026-03-12	1	1397	HKQuantityTypeIdentifierRestingHeartRate	70
2026-03-13	1	1398	HKQuantityTypeIdentifierRestingHeartRate	73
2026-03-16	1	1399	HKQuantityTypeIdentifierRestingHeartRate	79
2026-03-17	1	1400	HKQuantityTypeIdentifierRestingHeartRate	79
2026-03-18	1	1401	HKQuantityTypeIdentifierRestingHeartRate	72
2026-03-19	1	1402	HKQuantityTypeIdentifierRestingHeartRate	73
2026-03-20	1	1403	HKQuantityTypeIdentifierRestingHeartRate	69
2026-03-22	1	1404	HKQuantityTypeIdentifierRestingHeartRate	82
2026-03-23	1	1405	HKQuantityTypeIdentifierRestingHeartRate	72
2026-03-24	1	1406	HKQuantityTypeIdentifierRestingHeartRate	84
2026-03-25	1	1407	HKQuantityTypeIdentifierRestingHeartRate	79
2026-03-26	1	1408	HKQuantityTypeIdentifierRestingHeartRate	69
2026-03-27	1	1409	HKQuantityTypeIdentifierRestingHeartRate	67
2026-03-30	1	1410	HKQuantityTypeIdentifierRestingHeartRate	77
2026-03-31	1	1411	HKQuantityTypeIdentifierRestingHeartRate	78
2026-04-01	1	1412	HKQuantityTypeIdentifierRestingHeartRate	78
2026-04-02	1	1413	HKQuantityTypeIdentifierRestingHeartRate	72
2026-04-03	1	1414	HKQuantityTypeIdentifierRestingHeartRate	71
2026-04-04	1	1415	HKQuantityTypeIdentifierRestingHeartRate	73
2026-04-05	1	1416	HKQuantityTypeIdentifierRestingHeartRate	74
2026-04-06	1	1417	HKQuantityTypeIdentifierRestingHeartRate	79
2026-04-10	1	1418	HKQuantityTypeIdentifierRestingHeartRate	72
2026-04-11	1	1419	HKQuantityTypeIdentifierRestingHeartRate	82
2026-04-12	1	1420	HKQuantityTypeIdentifierRestingHeartRate	80
2026-04-13	1	1421	HKQuantityTypeIdentifierRestingHeartRate	74
2026-04-15	1	1422	HKQuantityTypeIdentifierRestingHeartRate	83
2026-04-16	1	1423	HKQuantityTypeIdentifierRestingHeartRate	79
2026-04-17	1	1424	HKQuantityTypeIdentifierRestingHeartRate	73
2026-04-18	1	1425	HKQuantityTypeIdentifierRestingHeartRate	92
2026-04-19	1	1426	HKQuantityTypeIdentifierRestingHeartRate	84
2026-04-20	1	1427	HKQuantityTypeIdentifierRestingHeartRate	74
2026-04-21	1	1428	HKQuantityTypeIdentifierRestingHeartRate	85
2026-04-22	1	1429	HKQuantityTypeIdentifierRestingHeartRate	72
2026-04-23	1	1430	HKQuantityTypeIdentifierRestingHeartRate	73
2026-04-24	1	1431	HKQuantityTypeIdentifierRestingHeartRate	83
2026-04-25	1	1432	HKQuantityTypeIdentifierRestingHeartRate	84
2026-04-26	1	1433	HKQuantityTypeIdentifierRestingHeartRate	72
2026-04-28	1	1434	HKQuantityTypeIdentifierRestingHeartRate	80
2025-06-06	1	1435	HKQuantityTypeIdentifierVO2Max	41.26
2025-06-16	1	1436	HKQuantityTypeIdentifierVO2Max	38.79
2025-07-18	1	1437	HKQuantityTypeIdentifierVO2Max	37.67
2025-07-28	1	1438	HKQuantityTypeIdentifierVO2Max	37.69
2025-09-19	1	1439	HKQuantityTypeIdentifierVO2Max	42.58
2025-10-12	1	1440	HKQuantityTypeIdentifierVO2Max	41.3
2025-10-20	1	1441	HKQuantityTypeIdentifierVO2Max	42.18
2025-10-28	1	1442	HKQuantityTypeIdentifierVO2Max	42.27
2025-11-19	1	1443	HKQuantityTypeIdentifierVO2Max	41.88
2025-12-21	1	1444	HKQuantityTypeIdentifierVO2Max	40.94
2025-12-29	1	1445	HKQuantityTypeIdentifierVO2Max	40.3
2025-12-31	1	1446	HKQuantityTypeIdentifierVO2Max	39.44
2026-01-01	1	1447	HKQuantityTypeIdentifierVO2Max	39.65
2026-01-15	1	1448	HKQuantityTypeIdentifierVO2Max	38.46
2026-01-16	1	1449	HKQuantityTypeIdentifierVO2Max	37.88
2026-01-20	1	1450	HKQuantityTypeIdentifierVO2Max	37.72
2026-01-30	1	1451	HKQuantityTypeIdentifierVO2Max	37.76
2026-02-15	1	1452	HKQuantityTypeIdentifierVO2Max	38.29
2025-06-01	1	1453	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-06-02	1	1454	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2025-06-03	1	1455	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-06-04	1	1456	HKQuantityTypeIdentifierWalkingHeartRateAverage	96
2025-06-05	1	1457	HKQuantityTypeIdentifierWalkingHeartRateAverage	89
2025-06-06	1	1458	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2025-06-07	1	1459	HKQuantityTypeIdentifierWalkingHeartRateAverage	144.5
2025-06-08	1	1460	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-06-10	1	1461	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-06-11	1	1462	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-06-13	1	1463	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-06-14	1	1464	HKQuantityTypeIdentifierWalkingHeartRateAverage	145
2025-06-15	1	1465	HKQuantityTypeIdentifierWalkingHeartRateAverage	121
2025-06-16	1	1466	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-06-17	1	1467	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-06-18	1	1468	HKQuantityTypeIdentifierWalkingHeartRateAverage	90
2025-06-20	1	1469	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-06-21	1	1470	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-06-22	1	1471	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-06-23	1	1472	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2025-06-24	1	1473	HKQuantityTypeIdentifierWalkingHeartRateAverage	118.5
2025-06-26	1	1474	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-06-27	1	1475	HKQuantityTypeIdentifierWalkingHeartRateAverage	100.5
2025-06-28	1	1476	HKQuantityTypeIdentifierWalkingHeartRateAverage	119
2025-06-29	1	1477	HKQuantityTypeIdentifierWalkingHeartRateAverage	105.5
2025-06-30	1	1478	HKQuantityTypeIdentifierWalkingHeartRateAverage	97.5
2025-07-04	1	1479	HKQuantityTypeIdentifierWalkingHeartRateAverage	98.5
2025-07-05	1	1480	HKQuantityTypeIdentifierWalkingHeartRateAverage	107.5
2025-07-06	1	1481	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-07-07	1	1482	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2025-07-08	1	1483	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2025-07-11	1	1484	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-07-12	1	1485	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-07-13	1	1486	HKQuantityTypeIdentifierWalkingHeartRateAverage	110
2025-07-14	1	1487	HKQuantityTypeIdentifierWalkingHeartRateAverage	100.5
2025-07-15	1	1488	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2025-07-18	1	1489	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-07-20	1	1490	HKQuantityTypeIdentifierWalkingHeartRateAverage	122
2025-07-24	1	1491	HKQuantityTypeIdentifierWalkingHeartRateAverage	118
2025-07-25	1	1492	HKQuantityTypeIdentifierWalkingHeartRateAverage	95
2025-07-27	1	1493	HKQuantityTypeIdentifierWalkingHeartRateAverage	112
2025-07-28	1	1494	HKQuantityTypeIdentifierWalkingHeartRateAverage	110.5
2025-07-29	1	1495	HKQuantityTypeIdentifierWalkingHeartRateAverage	112
2025-07-30	1	1496	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-07-31	1	1497	HKQuantityTypeIdentifierWalkingHeartRateAverage	92.5
2025-08-02	1	1498	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2025-08-03	1	1499	HKQuantityTypeIdentifierWalkingHeartRateAverage	107.5
2025-08-04	1	1500	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-08-05	1	1501	HKQuantityTypeIdentifierWalkingHeartRateAverage	117
2025-08-07	1	1502	HKQuantityTypeIdentifierWalkingHeartRateAverage	119
2025-08-08	1	1503	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2025-08-09	1	1504	HKQuantityTypeIdentifierWalkingHeartRateAverage	107.5
2025-08-10	1	1505	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-08-11	1	1506	HKQuantityTypeIdentifierWalkingHeartRateAverage	104.5
2025-08-12	1	1507	HKQuantityTypeIdentifierWalkingHeartRateAverage	117
2025-08-13	1	1508	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2025-08-14	1	1509	HKQuantityTypeIdentifierWalkingHeartRateAverage	95.5
2025-08-15	1	1510	HKQuantityTypeIdentifierWalkingHeartRateAverage	94
2025-08-16	1	1511	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2025-08-18	1	1512	HKQuantityTypeIdentifierWalkingHeartRateAverage	117
2025-08-19	1	1513	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2025-08-20	1	1514	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-08-21	1	1515	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-08-22	1	1516	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2025-08-23	1	1517	HKQuantityTypeIdentifierWalkingHeartRateAverage	112
2025-08-24	1	1518	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-08-25	1	1519	HKQuantityTypeIdentifierWalkingHeartRateAverage	119
2025-08-26	1	1520	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-08-27	1	1521	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2025-08-28	1	1522	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-08-29	1	1523	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2025-08-30	1	1524	HKQuantityTypeIdentifierWalkingHeartRateAverage	137
2025-08-31	1	1525	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-09-01	1	1526	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-09-03	1	1527	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-09-05	1	1528	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-09-06	1	1529	HKQuantityTypeIdentifierWalkingHeartRateAverage	106.5
2025-09-07	1	1530	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2025-09-08	1	1531	HKQuantityTypeIdentifierWalkingHeartRateAverage	113
2025-09-09	1	1532	HKQuantityTypeIdentifierWalkingHeartRateAverage	131.5
2025-09-10	1	1533	HKQuantityTypeIdentifierWalkingHeartRateAverage	110
2025-09-11	1	1534	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-09-12	1	1535	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-09-14	1	1536	HKQuantityTypeIdentifierWalkingHeartRateAverage	105.5
2025-09-15	1	1537	HKQuantityTypeIdentifierWalkingHeartRateAverage	114
2025-09-16	1	1538	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-09-17	1	1539	HKQuantityTypeIdentifierWalkingHeartRateAverage	114
2025-09-19	1	1540	HKQuantityTypeIdentifierWalkingHeartRateAverage	97.5
2025-09-20	1	1541	HKQuantityTypeIdentifierWalkingHeartRateAverage	93.5
2025-09-21	1	1542	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-09-22	1	1543	HKQuantityTypeIdentifierWalkingHeartRateAverage	105.5
2025-09-23	1	1544	HKQuantityTypeIdentifierWalkingHeartRateAverage	92
2025-09-24	1	1545	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2025-09-25	1	1546	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2025-09-26	1	1547	HKQuantityTypeIdentifierWalkingHeartRateAverage	147.5
2025-09-27	1	1548	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-09-28	1	1549	HKQuantityTypeIdentifierWalkingHeartRateAverage	114.5
2025-09-29	1	1550	HKQuantityTypeIdentifierWalkingHeartRateAverage	110
2025-09-30	1	1551	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2025-10-01	1	1552	HKQuantityTypeIdentifierWalkingHeartRateAverage	110
2025-10-03	1	1553	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-10-04	1	1554	HKQuantityTypeIdentifierWalkingHeartRateAverage	112.5
2025-10-05	1	1555	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2025-10-06	1	1556	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2025-10-07	1	1557	HKQuantityTypeIdentifierWalkingHeartRateAverage	117
2025-10-08	1	1558	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2025-10-09	1	1559	HKQuantityTypeIdentifierWalkingHeartRateAverage	110
2025-10-10	1	1560	HKQuantityTypeIdentifierWalkingHeartRateAverage	101.5
2025-10-11	1	1561	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-10-12	1	1562	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-10-13	1	1563	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2025-10-15	1	1564	HKQuantityTypeIdentifierWalkingHeartRateAverage	131.5
2025-10-16	1	1565	HKQuantityTypeIdentifierWalkingHeartRateAverage	103.5
2025-10-18	1	1566	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2025-10-19	1	1567	HKQuantityTypeIdentifierWalkingHeartRateAverage	104
2025-10-20	1	1568	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2025-10-21	1	1569	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-10-22	1	1570	HKQuantityTypeIdentifierWalkingHeartRateAverage	106.5
2025-10-23	1	1571	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2025-10-24	1	1572	HKQuantityTypeIdentifierWalkingHeartRateAverage	100.5
2025-10-25	1	1573	HKQuantityTypeIdentifierWalkingHeartRateAverage	113
2025-10-26	1	1574	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2025-10-27	1	1575	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2025-10-28	1	1576	HKQuantityTypeIdentifierWalkingHeartRateAverage	87
2025-10-29	1	1577	HKQuantityTypeIdentifierWalkingHeartRateAverage	104
2025-10-30	1	1578	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-10-31	1	1579	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2025-11-01	1	1580	HKQuantityTypeIdentifierWalkingHeartRateAverage	131
2025-11-02	1	1581	HKQuantityTypeIdentifierWalkingHeartRateAverage	118
2025-11-03	1	1582	HKQuantityTypeIdentifierWalkingHeartRateAverage	112
2025-11-05	1	1583	HKQuantityTypeIdentifierWalkingHeartRateAverage	114
2025-11-06	1	1584	HKQuantityTypeIdentifierWalkingHeartRateAverage	122
2025-11-07	1	1585	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-11-09	1	1586	HKQuantityTypeIdentifierWalkingHeartRateAverage	117
2025-11-10	1	1587	HKQuantityTypeIdentifierWalkingHeartRateAverage	95.5
2025-11-11	1	1588	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2025-11-12	1	1589	HKQuantityTypeIdentifierWalkingHeartRateAverage	94
2025-11-13	1	1590	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-11-14	1	1591	HKQuantityTypeIdentifierWalkingHeartRateAverage	99.5
2025-11-15	1	1592	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-11-16	1	1593	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-11-17	1	1594	HKQuantityTypeIdentifierWalkingHeartRateAverage	100.5
2025-11-18	1	1595	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-11-19	1	1596	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2025-11-21	1	1597	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2025-11-22	1	1598	HKQuantityTypeIdentifierWalkingHeartRateAverage	101.5
2025-11-23	1	1599	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-11-24	1	1600	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2025-11-25	1	1601	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2025-11-26	1	1602	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2025-11-27	1	1603	HKQuantityTypeIdentifierWalkingHeartRateAverage	118
2025-11-28	1	1604	HKQuantityTypeIdentifierWalkingHeartRateAverage	108.5
2025-11-29	1	1605	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-11-30	1	1606	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2025-12-01	1	1607	HKQuantityTypeIdentifierWalkingHeartRateAverage	119
2025-12-02	1	1608	HKQuantityTypeIdentifierWalkingHeartRateAverage	115
2025-12-03	1	1609	HKQuantityTypeIdentifierWalkingHeartRateAverage	96
2025-12-04	1	1610	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2025-12-05	1	1611	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2025-12-06	1	1612	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2025-12-07	1	1613	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2025-12-08	1	1614	HKQuantityTypeIdentifierWalkingHeartRateAverage	112
2025-12-09	1	1615	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2025-12-10	1	1616	HKQuantityTypeIdentifierWalkingHeartRateAverage	115
2025-12-11	1	1617	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2025-12-12	1	1618	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2025-12-14	1	1619	HKQuantityTypeIdentifierWalkingHeartRateAverage	96
2025-12-15	1	1620	HKQuantityTypeIdentifierWalkingHeartRateAverage	113
2025-12-16	1	1621	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2025-12-17	1	1622	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2025-12-18	1	1623	HKQuantityTypeIdentifierWalkingHeartRateAverage	123.5
2025-12-19	1	1624	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2025-12-20	1	1625	HKQuantityTypeIdentifierWalkingHeartRateAverage	97.5
2025-12-21	1	1626	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2025-12-22	1	1627	HKQuantityTypeIdentifierWalkingHeartRateAverage	95.5
2025-12-23	1	1628	HKQuantityTypeIdentifierWalkingHeartRateAverage	108.5
2025-12-25	1	1629	HKQuantityTypeIdentifierWalkingHeartRateAverage	91
2025-12-26	1	1630	HKQuantityTypeIdentifierWalkingHeartRateAverage	91
2025-12-27	1	1631	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2025-12-28	1	1632	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2025-12-29	1	1633	HKQuantityTypeIdentifierWalkingHeartRateAverage	115
2025-12-30	1	1634	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2025-12-31	1	1635	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2026-01-05	1	1636	HKQuantityTypeIdentifierWalkingHeartRateAverage	108
2026-01-06	1	1637	HKQuantityTypeIdentifierWalkingHeartRateAverage	116
2026-01-07	1	1638	HKQuantityTypeIdentifierWalkingHeartRateAverage	116
2026-01-09	1	1639	HKQuantityTypeIdentifierWalkingHeartRateAverage	100.5
2026-01-11	1	1640	HKQuantityTypeIdentifierWalkingHeartRateAverage	93
2026-01-12	1	1641	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2026-01-13	1	1642	HKQuantityTypeIdentifierWalkingHeartRateAverage	110
2026-01-14	1	1643	HKQuantityTypeIdentifierWalkingHeartRateAverage	126
2026-01-15	1	1644	HKQuantityTypeIdentifierWalkingHeartRateAverage	108.5
2026-01-16	1	1645	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2026-01-17	1	1646	HKQuantityTypeIdentifierWalkingHeartRateAverage	109.5
2026-01-18	1	1647	HKQuantityTypeIdentifierWalkingHeartRateAverage	111.5
2026-01-19	1	1648	HKQuantityTypeIdentifierWalkingHeartRateAverage	104
2026-01-20	1	1649	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2026-01-22	1	1650	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2026-01-23	1	1651	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2026-01-24	1	1652	HKQuantityTypeIdentifierWalkingHeartRateAverage	104.5
2026-01-27	1	1653	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2026-01-28	1	1654	HKQuantityTypeIdentifierWalkingHeartRateAverage	102
2026-01-30	1	1655	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2026-01-31	1	1656	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2026-02-02	1	1657	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2026-02-03	1	1658	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2026-02-04	1	1659	HKQuantityTypeIdentifierWalkingHeartRateAverage	104
2026-02-05	1	1660	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2026-02-06	1	1661	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2026-02-07	1	1662	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2026-02-09	1	1663	HKQuantityTypeIdentifierWalkingHeartRateAverage	118
2026-02-11	1	1664	HKQuantityTypeIdentifierWalkingHeartRateAverage	112.5
2026-02-12	1	1665	HKQuantityTypeIdentifierWalkingHeartRateAverage	96
2026-02-13	1	1666	HKQuantityTypeIdentifierWalkingHeartRateAverage	93
2026-02-14	1	1667	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2026-02-15	1	1668	HKQuantityTypeIdentifierWalkingHeartRateAverage	112.5
2026-02-16	1	1669	HKQuantityTypeIdentifierWalkingHeartRateAverage	96
2026-02-17	1	1670	HKQuantityTypeIdentifierWalkingHeartRateAverage	98.5
2026-02-18	1	1671	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2026-02-19	1	1672	HKQuantityTypeIdentifierWalkingHeartRateAverage	100
2026-02-20	1	1673	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2026-02-21	1	1674	HKQuantityTypeIdentifierWalkingHeartRateAverage	89
2026-02-23	1	1675	HKQuantityTypeIdentifierWalkingHeartRateAverage	104
2026-02-24	1	1676	HKQuantityTypeIdentifierWalkingHeartRateAverage	99.5
2026-02-25	1	1677	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2026-02-26	1	1678	HKQuantityTypeIdentifierWalkingHeartRateAverage	98
2026-02-27	1	1679	HKQuantityTypeIdentifierWalkingHeartRateAverage	104
2026-02-28	1	1680	HKQuantityTypeIdentifierWalkingHeartRateAverage	103
2026-03-02	1	1681	HKQuantityTypeIdentifierWalkingHeartRateAverage	119
2026-03-03	1	1682	HKQuantityTypeIdentifierWalkingHeartRateAverage	106
2026-03-04	1	1683	HKQuantityTypeIdentifierWalkingHeartRateAverage	120
2026-03-05	1	1684	HKQuantityTypeIdentifierWalkingHeartRateAverage	112
2026-03-06	1	1685	HKQuantityTypeIdentifierWalkingHeartRateAverage	103.5
2026-03-10	1	1686	HKQuantityTypeIdentifierWalkingHeartRateAverage	114
2026-03-11	1	1687	HKQuantityTypeIdentifierWalkingHeartRateAverage	114
2026-03-12	1	1688	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2026-03-13	1	1689	HKQuantityTypeIdentifierWalkingHeartRateAverage	110.5
2026-03-16	1	1690	HKQuantityTypeIdentifierWalkingHeartRateAverage	129
2026-03-17	1	1691	HKQuantityTypeIdentifierWalkingHeartRateAverage	111
2026-03-18	1	1692	HKQuantityTypeIdentifierWalkingHeartRateAverage	112
2026-03-19	1	1693	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2026-03-20	1	1694	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2026-03-22	1	1695	HKQuantityTypeIdentifierWalkingHeartRateAverage	110
2026-03-23	1	1696	HKQuantityTypeIdentifierWalkingHeartRateAverage	92.5
2026-03-24	1	1697	HKQuantityTypeIdentifierWalkingHeartRateAverage	117
2026-03-25	1	1698	HKQuantityTypeIdentifierWalkingHeartRateAverage	118.5
2026-03-26	1	1699	HKQuantityTypeIdentifierWalkingHeartRateAverage	97
2026-03-27	1	1700	HKQuantityTypeIdentifierWalkingHeartRateAverage	95
2026-03-30	1	1701	HKQuantityTypeIdentifierWalkingHeartRateAverage	118.5
2026-03-31	1	1702	HKQuantityTypeIdentifierWalkingHeartRateAverage	105
2026-04-01	1	1703	HKQuantityTypeIdentifierWalkingHeartRateAverage	119
2026-04-02	1	1704	HKQuantityTypeIdentifierWalkingHeartRateAverage	101
2026-04-03	1	1705	HKQuantityTypeIdentifierWalkingHeartRateAverage	93
2026-04-04	1	1706	HKQuantityTypeIdentifierWalkingHeartRateAverage	114
2026-04-05	1	1707	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2026-04-06	1	1708	HKQuantityTypeIdentifierWalkingHeartRateAverage	100.5
2026-04-10	1	1709	HKQuantityTypeIdentifierWalkingHeartRateAverage	99
2026-04-11	1	1710	HKQuantityTypeIdentifierWalkingHeartRateAverage	114.5
2026-04-12	1	1711	HKQuantityTypeIdentifierWalkingHeartRateAverage	111.5
2026-04-13	1	1712	HKQuantityTypeIdentifierWalkingHeartRateAverage	104
2026-04-15	1	1713	HKQuantityTypeIdentifierWalkingHeartRateAverage	119
2026-04-16	1	1714	HKQuantityTypeIdentifierWalkingHeartRateAverage	103.5
2026-04-17	1	1715	HKQuantityTypeIdentifierWalkingHeartRateAverage	114
2026-04-18	1	1716	HKQuantityTypeIdentifierWalkingHeartRateAverage	109
2026-04-19	1	1717	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2026-04-20	1	1718	HKQuantityTypeIdentifierWalkingHeartRateAverage	109.5
2026-04-21	1	1719	HKQuantityTypeIdentifierWalkingHeartRateAverage	122
2026-04-23	1	1720	HKQuantityTypeIdentifierWalkingHeartRateAverage	100.5
2026-04-24	1	1721	HKQuantityTypeIdentifierWalkingHeartRateAverage	121
2026-04-25	1	1722	HKQuantityTypeIdentifierWalkingHeartRateAverage	107
2026-04-26	1	1723	HKQuantityTypeIdentifierWalkingHeartRateAverage	93
2026-04-27	1	1724	HKQuantityTypeIdentifierWalkingHeartRateAverage	128
2026-04-28	1	1725	HKQuantityTypeIdentifierWalkingHeartRateAverage	115
\.


--
-- Data for Name: selfreported; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public.selfreported (entryid, userid, entry_date, mood) FROM stdin;
1	1	2026-02-20	6
2	1	2026-02-21	1
3	1	2026-02-22	1
4	1	2026-02-23	6
5	1	2026-02-24	3
6	1	2026-02-25	2
7	1	2026-02-26	2
8	1	2026-02-27	2
9	1	2026-02-28	6
10	1	2026-03-01	1
11	1	2026-03-02	6
12	1	2026-03-03	6
13	1	2026-03-04	5
14	1	2026-03-05	1
15	1	2026-03-06	5
16	1	2026-03-07	4
17	1	2026-03-08	1
18	1	2026-03-09	1
19	1	2026-03-10	1
20	1	2026-03-11	2
21	1	2026-03-12	2
22	1	2026-03-13	5
23	1	2026-03-14	5
24	1	2026-03-15	1
25	1	2026-03-16	5
26	1	2026-03-17	2
27	1	2026-03-18	6
28	1	2026-03-19	6
29	1	2026-03-20	6
30	1	2026-03-21	5
31	1	2026-03-22	4
32	1	2026-03-23	2
33	1	2026-03-24	4
34	1	2026-03-25	5
35	1	2026-03-26	3
36	1	2026-03-27	7
37	1	2026-03-28	7
38	1	2026-03-29	1
39	1	2026-03-30	7
40	1	2026-03-31	7
41	1	2026-04-01	2
42	1	2026-04-02	6
43	1	2026-04-03	4
44	1	2026-04-04	3
45	1	2026-04-05	3
46	1	2026-04-06	2
47	1	2026-04-07	2
48	1	2026-04-08	7
49	1	2026-04-09	3
50	1	2026-04-10	1
51	1	2026-04-11	1
52	1	2026-04-12	4
53	1	2026-04-13	1
54	1	2026-04-14	3
55	1	2026-04-15	7
56	1	2026-04-16	3
57	1	2026-04-17	5
58	1	2026-04-18	3
59	1	2026-04-19	7
60	1	2026-04-20	1
61	1	2026-04-21	6
62	1	2026-04-22	4
63	1	2026-04-23	5
64	1	2026-04-24	1
65	1	2026-04-25	4
66	1	2026-04-26	1
67	1	2026-04-27	5
68	1	2026-04-28	3
69	1	2026-04-29	7
70	1	2026-04-30	6
\.


--
-- Data for Name: sleepdomain; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public.sleepdomain (userid, entryid, type, state, start_date, start_time, end_date, end_time) FROM stdin;
1	1	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/2/2026	23:52	21/2/2026	00:30
1	2	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/2/2026	00:30	21/2/2026	00:44
1	3	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/2/2026	00:44	21/2/2026	01:07
1	4	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/2/2026	01:07	21/2/2026	01:11
1	5	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	01:11	21/2/2026	01:41
1	6	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	01:41	21/2/2026	01:45
1	7	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/2/2026	01:45	21/2/2026	01:59
1	8	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/2/2026	01:59	21/2/2026	02:06
1	9	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/2/2026	02:06	21/2/2026	02:08
1	10	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/2/2026	02:08	21/2/2026	02:37
1	11	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/2/2026	02:37	21/2/2026	02:46
1	12	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/2/2026	02:46	21/2/2026	02:54
1	13	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/2/2026	02:54	21/2/2026	03:20
1	14	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	03:20	21/2/2026	03:26
1	15	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/2/2026	03:26	21/2/2026	03:43
1	16	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	03:43	21/2/2026	04:16
1	17	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	04:16	21/2/2026	04:43
1	18	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	04:43	21/2/2026	05:28
1	19	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/2/2026	05:28	21/2/2026	05:31
1	20	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	05:31	21/2/2026	06:04
1	21	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/2/2026	06:04	21/2/2026	06:42
1	22	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	06:42	21/2/2026	06:49
1	23	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/2/2026	06:49	21/2/2026	07:05
1	24	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	07:05	21/2/2026	07:45
1	25	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	07:45	21/2/2026	08:20
1	26	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	23:18	21/2/2026	23:56
1	27	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/2/2026	23:56	22/2/2026	00:37
1	28	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/2/2026	00:37	22/2/2026	00:57
1	29	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	00:57	22/2/2026	01:08
1	30	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/2/2026	01:08	22/2/2026	01:11
1	31	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	01:11	22/2/2026	01:19
1	32	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	01:19	22/2/2026	01:52
1	33	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/2/2026	01:52	22/2/2026	02:02
1	34	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	02:02	22/2/2026	02:23
1	35	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	02:23	22/2/2026	02:45
1	36	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	02:45	22/2/2026	03:05
1	37	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/2/2026	03:05	22/2/2026	03:14
1	38	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	03:14	22/2/2026	03:58
1	39	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	03:58	22/2/2026	04:25
1	40	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	04:25	22/2/2026	05:02
1	41	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/2/2026	05:02	22/2/2026	05:06
1	42	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/2/2026	05:06	22/2/2026	05:12
1	43	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/2/2026	05:12	22/2/2026	05:30
1	44	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/2/2026	05:30	22/2/2026	05:32
1	45	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	05:32	22/2/2026	05:40
1	46	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	05:40	22/2/2026	05:52
1	47	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/2/2026	05:52	22/2/2026	06:01
1	48	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	06:01	22/2/2026	06:38
1	49	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	06:38	22/2/2026	06:55
1	50	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	22:16	22/2/2026	22:43
1	51	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	22:43	22/2/2026	22:54
1	52	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/2/2026	22:54	22/2/2026	23:16
1	53	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	23:16	22/2/2026	23:20
1	54	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/2/2026	23:20	22/2/2026	23:21
1	55	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/2/2026	23:21	22/2/2026	23:28
1	56	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/2/2026	23:28	22/2/2026	23:38
1	57	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/2/2026	23:38	23/2/2026	00:18
1	58	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	00:18	23/2/2026	00:52
1	59	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	00:52	23/2/2026	01:02
1	60	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	01:02	23/2/2026	01:32
1	61	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	01:32	23/2/2026	02:17
1	62	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	23/2/2026	02:17	23/2/2026	02:44
1	63	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/2/2026	02:44	23/2/2026	02:59
1	64	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	02:59	23/2/2026	03:30
1	65	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	03:30	23/2/2026	03:38
1	66	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/2/2026	03:38	23/2/2026	03:47
1	67	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/2/2026	03:47	23/2/2026	03:57
1	68	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/2/2026	03:57	23/2/2026	04:10
1	69	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	04:10	23/2/2026	04:39
1	70	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	04:39	23/2/2026	04:43
1	71	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	04:43	23/2/2026	05:16
1	72	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/2/2026	05:16	23/2/2026	05:35
1	73	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	23:29	23/2/2026	23:36
1	74	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/2/2026	23:36	23/2/2026	23:45
1	75	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/2/2026	23:45	23/2/2026	23:59
1	76	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/2/2026	23:59	24/2/2026	00:16
1	77	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/2/2026	00:16	24/2/2026	00:41
1	78	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	00:41	24/2/2026	01:21
1	79	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	01:21	24/2/2026	02:04
1	80	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/2/2026	02:04	24/2/2026	02:14
1	81	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/2/2026	02:14	24/2/2026	02:25
1	82	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	02:25	24/2/2026	03:10
1	83	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	03:10	24/2/2026	03:18
1	84	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/2/2026	03:18	24/2/2026	03:28
1	85	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	03:28	24/2/2026	03:40
1	86	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/2/2026	03:40	24/2/2026	04:06
1	87	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	04:06	24/2/2026	04:44
1	88	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	04:44	24/2/2026	05:29
1	89	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	05:29	24/2/2026	06:08
1	90	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/2/2026	06:08	24/2/2026	06:27
1	91	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/2/2026	06:27	24/2/2026	06:29
1	92	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	06:29	24/2/2026	06:51
1	93	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/2/2026	06:51	24/2/2026	07:10
1	94	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	07:10	24/2/2026	07:17
1	95	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/2/2026	07:17	24/2/2026	07:25
1	96	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	07:25	24/2/2026	07:50
1	97	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/2/2026	07:50	24/2/2026	08:03
1	98	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	08:03	24/2/2026	08:34
1	99	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/2/2026	23:13	24/2/2026	23:35
1	100	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	23:35	24/2/2026	23:41
1	101	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/2/2026	23:41	24/2/2026	23:47
1	102	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/2/2026	23:47	25/2/2026	00:12
1	103	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/2/2026	00:12	25/2/2026	00:22
1	104	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	00:22	25/2/2026	01:05
1	105	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	01:05	25/2/2026	01:18
1	106	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	01:18	25/2/2026	01:48
1	107	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/2/2026	01:48	25/2/2026	01:54
1	108	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	01:54	25/2/2026	02:13
1	109	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	02:13	25/2/2026	02:40
1	110	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	02:40	25/2/2026	02:55
1	111	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	02:55	25/2/2026	03:18
1	112	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	03:18	25/2/2026	03:22
1	113	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	03:22	25/2/2026	03:43
1	114	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	03:43	25/2/2026	04:08
1	115	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	04:08	25/2/2026	04:46
1	116	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/2/2026	04:46	25/2/2026	04:55
1	117	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	04:55	25/2/2026	05:04
1	118	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	05:04	25/2/2026	05:28
1	119	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	05:28	25/2/2026	05:55
1	120	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	05:55	25/2/2026	06:01
1	121	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/2/2026	06:01	25/2/2026	06:26
1	122	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	06:26	25/2/2026	06:52
1	123	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	06:52	25/2/2026	07:15
1	124	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/2/2026	07:15	25/2/2026	07:38
1	125	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/2/2026	07:38	25/2/2026	07:42
1	126	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	01:07	26/2/2026	01:22
1	127	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/2/2026	01:22	26/2/2026	01:52
1	128	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/2/2026	01:52	26/2/2026	01:57
1	129	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	01:57	26/2/2026	02:39
1	130	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	02:39	26/2/2026	03:11
1	131	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	03:11	26/2/2026	03:25
1	132	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	03:25	26/2/2026	04:09
1	133	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/2/2026	04:09	26/2/2026	04:34
1	134	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/2/2026	04:34	26/2/2026	04:38
1	135	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/2/2026	04:38	26/2/2026	04:47
1	136	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/2/2026	04:47	26/2/2026	05:16
1	137	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	05:16	26/2/2026	05:44
1	138	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	05:44	26/2/2026	06:29
1	139	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/2/2026	06:29	26/2/2026	06:59
1	140	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/2/2026	06:59	26/2/2026	07:31
1	141	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/2/2026	07:31	26/2/2026	07:35
1	142	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	07:35	26/2/2026	07:47
1	143	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/2/2026	07:47	26/2/2026	08:10
1	144	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/2/2026	08:10	26/2/2026	08:45
1	145	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/2/2026	08:45	26/2/2026	08:58
1	146	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/2/2026	08:58	26/2/2026	09:06
1	147	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	27/2/2026	01:27	27/2/2026	01:33
1	148	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	27/2/2026	01:33	27/2/2026	01:47
1	149	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	27/2/2026	01:47	27/2/2026	01:58
1	150	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	27/2/2026	01:58	27/2/2026	02:04
1	151	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	27/2/2026	02:04	27/2/2026	02:21
1	152	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/2/2026	02:21	27/2/2026	02:29
1	153	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	02:29	27/2/2026	02:34
1	154	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	02:34	27/2/2026	03:02
1	155	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/2/2026	03:02	27/2/2026	03:29
1	156	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/2/2026	03:29	27/2/2026	04:06
1	157	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	04:06	27/2/2026	04:48
1	158	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	04:48	27/2/2026	05:09
1	159	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	27/2/2026	05:09	27/2/2026	05:34
1	160	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	05:34	27/2/2026	05:48
1	161	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/2/2026	05:48	27/2/2026	06:25
1	162	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/2/2026	06:25	27/2/2026	06:33
1	163	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/2/2026	06:33	27/2/2026	07:03
1	164	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/2/2026	07:03	27/2/2026	07:12
1	165	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	07:12	27/2/2026	07:36
1	166	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	07:36	27/2/2026	08:04
1	167	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/2/2026	08:04	27/2/2026	08:23
1	168	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	08:23	27/2/2026	09:01
1	169	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/2/2026	09:01	27/2/2026	09:07
1	170	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/2/2026	09:07	27/2/2026	09:11
1	171	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/2/2026	22:34	28/2/2026	22:45
1	172	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	28/2/2026	22:45	28/2/2026	23:13
1	173	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/2/2026	23:13	28/2/2026	23:24
1	174	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	28/2/2026	23:24	28/2/2026	23:31
1	175	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	28/2/2026	23:31	28/2/2026	23:58
1	176	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/2/2026	23:58	1/3/2026	00:06
1	177	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	00:06	1/3/2026	00:25
1	178	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/3/2026	00:25	1/3/2026	00:30
1	179	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	00:30	1/3/2026	00:41
1	180	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	00:41	1/3/2026	00:47
1	181	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	00:47	1/3/2026	01:14
1	182	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/3/2026	01:14	1/3/2026	01:31
1	183	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/3/2026	01:31	1/3/2026	02:01
1	184	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	02:01	1/3/2026	02:34
1	185	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	02:34	1/3/2026	03:11
1	186	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	03:11	1/3/2026	03:49
1	187	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	03:49	1/3/2026	04:30
1	188	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/3/2026	04:30	1/3/2026	04:50
1	189	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	04:50	1/3/2026	05:23
1	190	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/3/2026	05:23	1/3/2026	05:27
1	191	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/3/2026	05:27	1/3/2026	06:02
1	192	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/3/2026	06:02	1/3/2026	06:22
1	193	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/3/2026	06:22	1/3/2026	06:41
1	194	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	00:34	2/3/2026	01:08
1	195	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	01:08	2/3/2026	01:13
1	196	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/3/2026	01:13	2/3/2026	01:17
1	197	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/3/2026	01:17	2/3/2026	01:32
1	198	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	01:32	2/3/2026	02:03
1	199	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	02:03	2/3/2026	02:29
1	200	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/3/2026	02:29	2/3/2026	02:40
1	201	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/3/2026	02:40	2/3/2026	02:44
1	202	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	02:44	2/3/2026	02:59
1	203	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	02:59	2/3/2026	03:20
1	204	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	03:20	2/3/2026	03:41
1	205	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	03:41	2/3/2026	03:58
1	206	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	03:58	2/3/2026	04:36
1	207	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/3/2026	04:36	2/3/2026	04:37
1	208	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	04:37	2/3/2026	04:49
1	209	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	04:49	2/3/2026	04:52
1	210	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	04:52	2/3/2026	05:24
1	211	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	05:24	2/3/2026	05:57
1	212	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/3/2026	05:57	2/3/2026	05:59
1	213	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/3/2026	05:59	2/3/2026	06:24
1	214	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/3/2026	06:24	2/3/2026	06:27
1	215	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	06:27	2/3/2026	06:45
1	216	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/3/2026	06:45	2/3/2026	06:53
1	217	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	06:53	2/3/2026	07:29
1	218	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	07:29	2/3/2026	07:59
1	219	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/3/2026	07:59	2/3/2026	08:08
1	220	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	08:08	2/3/2026	08:25
1	221	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	08:25	2/3/2026	08:44
1	222	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/3/2026	08:44	2/3/2026	08:46
1	223	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/3/2026	08:46	2/3/2026	09:03
1	224	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	4/3/2026	01:41	4/3/2026	02:03
1	225	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/3/2026	02:03	4/3/2026	02:13
1	226	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	02:13	4/3/2026	02:34
1	227	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	4/3/2026	02:34	4/3/2026	03:03
1	228	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	03:03	4/3/2026	03:43
1	229	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	03:43	4/3/2026	04:16
1	230	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	04:16	4/3/2026	04:37
1	231	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	04:37	4/3/2026	04:46
1	232	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/3/2026	04:46	4/3/2026	05:05
1	233	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/3/2026	05:05	4/3/2026	05:09
1	234	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/3/2026	05:09	4/3/2026	05:13
1	235	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	05:13	4/3/2026	05:34
1	236	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/3/2026	05:34	4/3/2026	06:07
1	237	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	06:07	4/3/2026	06:28
1	238	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/3/2026	06:28	4/3/2026	06:36
1	239	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	06:36	4/3/2026	06:45
1	240	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	06:45	4/3/2026	07:09
1	241	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/3/2026	07:09	4/3/2026	07:38
1	242	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	07:38	4/3/2026	08:07
1	243	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	08:07	4/3/2026	08:40
1	244	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/3/2026	08:40	4/3/2026	08:45
1	245	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/3/2026	08:45	4/3/2026	09:20
1	246	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	4/3/2026	09:20	4/3/2026	09:38
1	247	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/3/2026	09:38	4/3/2026	09:49
1	248	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	4/3/2026	23:51	5/3/2026	00:09
1	249	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	00:09	5/3/2026	00:14
1	250	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	00:14	5/3/2026	00:33
1	251	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	5/3/2026	00:33	5/3/2026	00:54
1	252	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	5/3/2026	00:54	5/3/2026	01:12
1	253	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	01:12	5/3/2026	01:25
1	254	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	01:25	5/3/2026	02:01
1	255	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	02:01	5/3/2026	02:35
1	256	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	02:35	5/3/2026	03:14
1	257	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/3/2026	03:14	5/3/2026	03:18
1	258	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	03:18	5/3/2026	03:30
1	259	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	03:30	5/3/2026	04:00
1	260	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/3/2026	04:00	5/3/2026	04:03
1	261	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	04:03	5/3/2026	04:44
1	262	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/3/2026	04:44	5/3/2026	05:15
1	263	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	05:15	5/3/2026	05:54
1	264	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	05:54	5/3/2026	06:18
1	265	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/3/2026	06:18	5/3/2026	06:45
1	266	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/3/2026	06:45	5/3/2026	07:01
1	267	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	22:50	5/3/2026	23:03
1	268	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	5/3/2026	23:03	5/3/2026	23:37
1	269	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/3/2026	23:37	6/3/2026	00:09
1	270	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/3/2026	00:09	6/3/2026	00:25
1	271	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	00:25	6/3/2026	01:10
1	272	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	6/3/2026	01:10	6/3/2026	01:24
1	273	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	01:24	6/3/2026	01:33
1	274	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/3/2026	01:33	6/3/2026	02:00
1	275	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	02:00	6/3/2026	02:35
1	276	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	6/3/2026	02:35	6/3/2026	02:46
1	277	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/3/2026	02:46	6/3/2026	02:54
1	278	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	6/3/2026	02:54	6/3/2026	03:20
1	279	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	03:20	6/3/2026	03:43
1	280	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	6/3/2026	03:43	6/3/2026	03:56
1	281	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	03:56	6/3/2026	04:15
1	282	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/3/2026	04:15	6/3/2026	04:28
1	283	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/3/2026	04:28	6/3/2026	04:36
1	284	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	04:36	6/3/2026	05:17
1	285	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/3/2026	05:17	6/3/2026	05:26
1	286	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	05:26	6/3/2026	05:30
1	287	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	05:30	6/3/2026	05:52
1	288	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/3/2026	05:52	6/3/2026	06:24
1	289	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/3/2026	06:24	6/3/2026	06:50
1	290	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/3/2026	03:23	7/3/2026	03:45
1	291	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/3/2026	03:45	7/3/2026	03:49
1	292	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	03:49	7/3/2026	04:10
1	293	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	7/3/2026	04:10	7/3/2026	04:11
1	294	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	04:11	7/3/2026	04:33
1	295	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/3/2026	04:33	7/3/2026	04:44
1	296	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	04:44	7/3/2026	04:56
1	297	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/3/2026	04:56	7/3/2026	05:01
1	298	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	05:01	7/3/2026	05:42
1	299	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	05:42	7/3/2026	06:04
1	300	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	06:04	7/3/2026	06:20
1	301	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	7/3/2026	06:20	7/3/2026	06:30
1	302	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	06:30	7/3/2026	07:06
1	303	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/3/2026	07:06	7/3/2026	07:39
1	304	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	07:39	7/3/2026	08:04
1	305	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	08:04	7/3/2026	08:12
1	306	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	7/3/2026	08:12	7/3/2026	08:16
1	307	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/3/2026	08:16	7/3/2026	08:54
1	308	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/3/2026	08:54	7/3/2026	09:13
1	309	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	09:13	7/3/2026	09:33
1	310	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/3/2026	09:33	7/3/2026	09:42
1	311	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/3/2026	09:42	7/3/2026	10:11
1	312	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/3/2026	23:23	7/3/2026	23:52
1	313	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	7/3/2026	23:52	7/3/2026	23:53
1	314	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/3/2026	23:53	8/3/2026	00:00
1	315	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	8/3/2026	00:00	8/3/2026	00:10
1	316	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	00:10	8/3/2026	00:48
1	317	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	00:48	8/3/2026	01:01
1	318	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	01:01	8/3/2026	01:36
1	319	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	01:36	8/3/2026	01:41
1	320	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	8/3/2026	01:41	8/3/2026	02:15
1	321	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	02:15	8/3/2026	02:42
1	322	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	02:42	8/3/2026	02:48
1	323	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	02:48	8/3/2026	02:59
1	324	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	02:59	8/3/2026	03:15
1	325	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	03:15	8/3/2026	03:20
1	326	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	8/3/2026	03:20	8/3/2026	03:26
1	327	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	03:26	8/3/2026	04:06
1	328	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	04:06	8/3/2026	04:22
1	329	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	04:22	8/3/2026	04:46
1	330	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	04:46	8/3/2026	04:49
1	331	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	04:49	8/3/2026	05:26
1	332	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	05:26	8/3/2026	05:31
1	333	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	8/3/2026	05:31	8/3/2026	05:37
1	334	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	05:37	8/3/2026	06:01
1	335	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	8/3/2026	06:01	8/3/2026	06:22
1	336	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	06:22	8/3/2026	06:33
1	337	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	06:33	8/3/2026	07:00
1	338	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	07:00	8/3/2026	07:36
1	339	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	07:36	8/3/2026	07:58
1	340	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	07:58	8/3/2026	08:31
1	341	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	08:31	8/3/2026	08:41
1	342	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/3/2026	08:41	8/3/2026	08:49
1	343	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	08:49	8/3/2026	08:55
1	344	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/3/2026	23:29	9/3/2026	00:02
1	345	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	00:02	9/3/2026	00:13
1	346	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	00:13	9/3/2026	00:52
1	347	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/3/2026	00:52	9/3/2026	01:24
1	348	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	01:24	9/3/2026	01:57
1	349	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	01:57	9/3/2026	02:21
1	350	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	02:21	9/3/2026	02:48
1	351	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	02:48	9/3/2026	03:22
1	352	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	9/3/2026	03:22	9/3/2026	03:30
1	353	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/3/2026	03:30	9/3/2026	03:41
1	354	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	03:41	9/3/2026	04:20
1	355	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/3/2026	04:20	9/3/2026	04:45
1	356	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/3/2026	04:45	9/3/2026	04:51
1	357	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/3/2026	04:51	9/3/2026	05:00
1	358	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	05:00	9/3/2026	05:34
1	359	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	05:34	9/3/2026	06:13
1	360	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/3/2026	06:13	9/3/2026	06:21
1	361	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	23:27	9/3/2026	23:32
1	362	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/3/2026	23:32	9/3/2026	23:53
1	363	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	9/3/2026	23:53	9/3/2026	23:58
1	364	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/3/2026	23:58	10/3/2026	00:13
1	365	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/3/2026	00:13	10/3/2026	00:16
1	366	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	00:16	10/3/2026	00:29
1	367	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/3/2026	00:29	10/3/2026	01:05
1	368	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	01:05	10/3/2026	01:30
1	369	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/3/2026	01:30	10/3/2026	01:35
1	370	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	01:35	10/3/2026	02:15
1	371	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/3/2026	02:15	10/3/2026	02:28
1	372	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	10/3/2026	02:28	10/3/2026	02:40
1	373	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	02:40	10/3/2026	03:22
1	374	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	03:22	10/3/2026	03:58
1	375	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/3/2026	03:58	10/3/2026	04:06
1	376	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	04:06	10/3/2026	04:47
1	377	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	04:47	10/3/2026	04:53
1	378	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/3/2026	04:53	10/3/2026	04:56
1	379	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/3/2026	04:56	10/3/2026	05:15
1	380	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	05:15	10/3/2026	05:50
1	381	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	05:50	10/3/2026	06:18
1	382	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	06:18	10/3/2026	06:57
1	383	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/3/2026	06:57	10/3/2026	07:25
1	384	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	07:25	10/3/2026	07:30
1	385	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	07:30	10/3/2026	07:54
1	386	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/3/2026	07:54	10/3/2026	07:59
1	387	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/3/2026	23:37	11/3/2026	00:04
1	388	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	11/3/2026	00:04	11/3/2026	00:06
1	389	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	00:06	11/3/2026	00:43
1	390	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	11/3/2026	00:43	11/3/2026	00:48
1	391	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/3/2026	00:48	11/3/2026	00:54
1	392	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/3/2026	00:54	11/3/2026	01:04
1	393	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/3/2026	01:04	11/3/2026	01:34
1	394	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	11/3/2026	01:34	11/3/2026	01:36
1	395	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/3/2026	01:36	11/3/2026	01:44
1	396	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	01:44	11/3/2026	01:59
1	397	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	01:59	11/3/2026	02:32
1	398	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/3/2026	02:32	11/3/2026	02:55
1	399	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	02:55	11/3/2026	03:08
1	400	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	03:08	11/3/2026	03:52
1	401	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	03:52	11/3/2026	03:59
1	402	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/3/2026	03:59	11/3/2026	04:17
1	403	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	11/3/2026	04:17	11/3/2026	04:23
1	404	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/3/2026	04:23	11/3/2026	04:46
1	405	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	04:46	11/3/2026	05:27
1	406	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/3/2026	05:27	11/3/2026	05:58
1	407	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/3/2026	05:58	11/3/2026	06:21
1	408	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	06:21	11/3/2026	06:28
1	409	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/3/2026	06:28	11/3/2026	06:36
1	410	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	06:36	11/3/2026	06:55
1	411	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/3/2026	06:55	11/3/2026	07:21
1	412	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	23:15	11/3/2026	23:22
1	413	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	23:22	11/3/2026	23:30
1	414	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	23:30	11/3/2026	23:58
1	415	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/3/2026	23:58	12/3/2026	00:40
1	416	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	12/3/2026	00:40	12/3/2026	01:05
1	417	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/3/2026	01:05	12/3/2026	01:11
1	418	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	01:11	12/3/2026	01:40
1	419	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/3/2026	01:40	12/3/2026	01:42
1	420	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	01:42	12/3/2026	02:07
1	421	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	02:07	12/3/2026	02:44
1	422	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/3/2026	02:44	12/3/2026	02:52
1	423	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	12/3/2026	02:52	12/3/2026	03:01
1	424	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	03:01	12/3/2026	03:36
1	425	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/3/2026	03:36	12/3/2026	03:39
1	426	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	03:39	12/3/2026	03:49
1	427	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	03:49	12/3/2026	04:26
1	428	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/3/2026	04:26	12/3/2026	04:32
1	429	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	04:32	12/3/2026	05:14
1	430	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	05:14	12/3/2026	05:57
1	431	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	05:57	12/3/2026	06:29
1	432	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/3/2026	06:29	12/3/2026	06:35
1	433	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	06:35	12/3/2026	07:07
1	434	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/3/2026	07:07	12/3/2026	07:23
1	435	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	22:42	12/3/2026	23:22
1	436	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	23:22	12/3/2026	23:44
1	437	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/3/2026	23:44	13/3/2026	00:14
1	438	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	00:14	13/3/2026	00:56
1	439	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	00:56	13/3/2026	01:13
1	440	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/3/2026	01:13	13/3/2026	01:22
1	441	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	01:22	13/3/2026	01:33
1	442	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/3/2026	01:33	13/3/2026	02:04
1	443	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	02:04	13/3/2026	02:35
1	444	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	02:35	13/3/2026	02:39
1	445	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/3/2026	02:39	13/3/2026	03:08
1	446	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	03:08	13/3/2026	03:18
1	447	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	03:18	13/3/2026	03:27
1	448	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	13/3/2026	03:27	13/3/2026	03:57
1	449	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	03:57	13/3/2026	04:10
1	450	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	04:10	13/3/2026	04:15
1	451	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	04:15	13/3/2026	04:27
1	452	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	04:27	13/3/2026	05:10
1	453	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	05:10	13/3/2026	05:20
1	454	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/3/2026	05:20	13/3/2026	05:56
1	455	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/3/2026	05:56	13/3/2026	06:18
1	456	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	06:18	13/3/2026	06:22
1	457	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/3/2026	06:22	13/3/2026	06:29
1	458	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	06:29	13/3/2026	06:38
1	459	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	13/3/2026	06:38	13/3/2026	07:00
1	460	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	07:00	13/3/2026	07:02
1	461	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/3/2026	23:28	13/3/2026	23:55
1	462	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/3/2026	23:55	14/3/2026	00:05
1	463	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/3/2026	00:05	14/3/2026	00:41
1	464	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/3/2026	00:41	14/3/2026	01:15
1	465	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/3/2026	01:15	14/3/2026	01:23
1	466	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	14/3/2026	01:23	14/3/2026	01:38
1	467	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	14/3/2026	01:38	14/3/2026	01:45
1	468	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/3/2026	01:45	14/3/2026	02:10
1	469	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/3/2026	02:10	14/3/2026	02:16
1	470	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/3/2026	02:16	14/3/2026	02:48
1	471	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/3/2026	02:48	14/3/2026	03:03
1	472	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	14/3/2026	03:03	14/3/2026	03:08
1	473	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	14/3/2026	03:08	14/3/2026	03:40
1	474	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/3/2026	03:40	14/3/2026	03:45
1	475	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/3/2026	03:45	14/3/2026	04:18
1	476	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/3/2026	04:18	14/3/2026	04:39
1	477	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/3/2026	04:39	14/3/2026	05:03
1	478	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/3/2026	05:03	14/3/2026	05:31
1	479	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/3/2026	05:31	14/3/2026	05:55
1	480	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/3/2026	05:55	14/3/2026	06:30
1	481	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/3/2026	06:30	14/3/2026	06:38
1	482	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/3/2026	06:38	14/3/2026	06:44
1	483	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	15/3/2026	00:11	15/3/2026	00:34
1	484	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	15/3/2026	00:34	15/3/2026	00:49
1	485	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	00:49	15/3/2026	01:15
1	486	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	01:15	15/3/2026	01:59
1	487	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/3/2026	01:59	15/3/2026	02:27
1	488	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/3/2026	02:27	15/3/2026	02:31
1	489	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	15/3/2026	02:31	15/3/2026	02:46
1	490	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	02:46	15/3/2026	03:31
1	491	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	03:31	15/3/2026	04:11
1	492	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	15/3/2026	04:11	15/3/2026	04:14
1	493	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/3/2026	04:14	15/3/2026	04:45
1	494	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	04:45	15/3/2026	05:22
1	495	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	05:22	15/3/2026	05:43
1	496	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	05:43	15/3/2026	05:58
1	497	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	05:58	15/3/2026	06:37
1	498	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	15/3/2026	06:37	15/3/2026	06:42
1	499	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/3/2026	06:42	15/3/2026	07:25
1	500	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/3/2026	07:25	15/3/2026	07:35
1	501	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	16/3/2026	00:23	16/3/2026	00:48
1	502	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	16/3/2026	00:48	16/3/2026	01:01
1	503	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	01:01	16/3/2026	01:45
1	504	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	16/3/2026	01:45	16/3/2026	01:51
1	505	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	16/3/2026	01:51	16/3/2026	02:20
1	506	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	16/3/2026	02:20	16/3/2026	02:42
1	507	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	02:42	16/3/2026	03:15
1	508	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	03:15	16/3/2026	03:58
1	509	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	16/3/2026	03:58	16/3/2026	04:24
1	510	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	04:24	16/3/2026	04:54
1	511	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	04:54	16/3/2026	05:18
1	512	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	05:18	16/3/2026	05:55
1	513	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	16/3/2026	05:55	16/3/2026	06:09
1	514	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	06:09	16/3/2026	06:45
1	515	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/3/2026	06:45	16/3/2026	06:47
1	516	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/3/2026	01:44	17/3/2026	02:05
1	517	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	17/3/2026	02:05	17/3/2026	02:39
1	518	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	17/3/2026	02:39	17/3/2026	03:02
1	519	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	03:02	17/3/2026	03:16
1	520	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	03:16	17/3/2026	03:30
1	521	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	03:30	17/3/2026	04:12
1	522	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/3/2026	04:12	17/3/2026	04:16
1	523	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	17/3/2026	04:16	17/3/2026	04:21
1	524	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/3/2026	04:21	17/3/2026	04:25
1	525	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	04:25	17/3/2026	04:47
1	526	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	04:47	17/3/2026	05:06
1	527	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	05:06	17/3/2026	05:29
1	528	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	05:29	17/3/2026	05:43
1	529	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	05:43	17/3/2026	06:00
1	530	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	06:00	17/3/2026	06:24
1	531	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/3/2026	06:24	17/3/2026	06:35
1	532	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	06:35	17/3/2026	06:45
1	533	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	06:45	17/3/2026	07:06
1	534	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	07:06	17/3/2026	07:13
1	535	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	07:13	17/3/2026	07:56
1	536	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/3/2026	07:56	17/3/2026	08:19
1	537	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/3/2026	08:19	17/3/2026	08:32
1	538	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	08:32	17/3/2026	09:07
1	539	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	09:07	17/3/2026	09:16
1	540	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/3/2026	09:16	17/3/2026	09:32
1	541	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	00:06	18/3/2026	00:40
1	542	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/3/2026	00:40	18/3/2026	00:57
1	543	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/3/2026	00:57	18/3/2026	01:02
1	544	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	01:02	18/3/2026	01:29
1	545	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/3/2026	01:29	18/3/2026	01:30
1	546	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/3/2026	01:30	18/3/2026	01:43
1	547	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/3/2026	01:43	18/3/2026	01:53
1	548	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	01:53	18/3/2026	02:36
1	549	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/3/2026	02:36	18/3/2026	02:52
1	550	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/3/2026	02:52	18/3/2026	03:18
1	551	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	03:18	18/3/2026	03:54
1	552	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/3/2026	03:54	18/3/2026	04:02
1	553	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/3/2026	04:02	18/3/2026	04:34
1	554	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/3/2026	04:34	18/3/2026	04:44
1	555	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/3/2026	04:44	18/3/2026	04:57
1	556	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	04:57	18/3/2026	05:20
1	557	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	05:20	18/3/2026	05:56
1	558	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/3/2026	05:56	18/3/2026	06:29
1	559	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	06:29	18/3/2026	06:40
1	560	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/3/2026	06:40	18/3/2026	06:44
1	561	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	06:44	18/3/2026	07:29
1	562	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/3/2026	07:29	18/3/2026	07:46
1	563	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/3/2026	07:46	18/3/2026	08:10
1	564	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/3/2026	23:16	18/3/2026	23:26
1	565	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/3/2026	23:26	18/3/2026	23:32
1	566	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	23:32	18/3/2026	23:49
1	567	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/3/2026	23:49	19/3/2026	00:23
1	568	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	00:23	19/3/2026	00:30
1	569	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	00:30	19/3/2026	01:09
1	570	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	01:09	19/3/2026	01:46
1	571	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/3/2026	01:46	19/3/2026	02:23
1	572	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	02:23	19/3/2026	03:08
1	573	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	03:08	19/3/2026	03:42
1	574	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/3/2026	03:42	19/3/2026	03:46
1	575	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	03:46	19/3/2026	04:09
1	576	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/3/2026	04:09	19/3/2026	04:32
1	577	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/3/2026	04:32	19/3/2026	04:53
1	578	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/3/2026	04:53	19/3/2026	05:03
1	579	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/3/2026	05:03	19/3/2026	05:15
1	580	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	05:15	19/3/2026	05:24
1	581	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	05:24	19/3/2026	05:44
1	582	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/3/2026	05:44	19/3/2026	06:22
1	583	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/3/2026	06:22	19/3/2026	06:33
1	584	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/3/2026	06:33	19/3/2026	06:37
1	585	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/3/2026	06:37	19/3/2026	06:51
1	586	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	20/3/2026	00:34	20/3/2026	01:07
1	587	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/3/2026	01:07	20/3/2026	01:16
1	588	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	20/3/2026	01:16	20/3/2026	01:30
1	589	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	20/3/2026	01:30	20/3/2026	01:54
1	590	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	01:54	20/3/2026	02:00
1	591	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	20/3/2026	02:00	20/3/2026	02:33
1	592	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/3/2026	02:33	20/3/2026	03:07
1	593	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/3/2026	03:07	20/3/2026	03:12
1	594	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	20/3/2026	03:12	20/3/2026	03:35
1	595	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/3/2026	03:35	20/3/2026	03:41
1	596	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/3/2026	03:41	20/3/2026	04:17
1	597	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/3/2026	04:17	20/3/2026	04:49
1	598	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/3/2026	04:49	20/3/2026	05:02
1	599	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	05:02	20/3/2026	05:17
1	600	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/3/2026	05:17	20/3/2026	05:23
1	601	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	05:23	20/3/2026	05:39
1	602	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/3/2026	05:39	20/3/2026	05:47
1	603	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	05:47	20/3/2026	05:56
1	604	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	20/3/2026	05:56	20/3/2026	06:15
1	605	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	06:15	20/3/2026	06:35
1	606	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	06:35	20/3/2026	06:56
1	607	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	06:56	20/3/2026	07:36
1	608	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/3/2026	07:36	20/3/2026	07:42
1	609	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	07:42	20/3/2026	07:53
1	610	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/3/2026	07:53	20/3/2026	08:29
1	611	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/3/2026	08:29	20/3/2026	08:39
1	612	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/3/2026	08:39	20/3/2026	08:42
1	613	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	01:06	21/3/2026	01:45
1	614	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	01:45	21/3/2026	02:02
1	615	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	02:02	21/3/2026	02:44
1	616	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/3/2026	02:44	21/3/2026	03:04
1	617	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/3/2026	03:04	21/3/2026	03:11
1	618	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/3/2026	03:11	21/3/2026	03:21
1	619	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/3/2026	03:21	21/3/2026	03:29
1	620	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/3/2026	03:29	21/3/2026	03:39
1	621	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	03:39	21/3/2026	04:20
1	622	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/3/2026	04:20	21/3/2026	04:26
1	623	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	04:26	21/3/2026	04:59
1	624	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	04:59	21/3/2026	05:22
1	625	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	05:22	21/3/2026	05:26
1	626	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	05:26	21/3/2026	05:32
1	627	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	05:32	21/3/2026	06:10
1	628	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/3/2026	06:10	21/3/2026	06:43
1	629	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/3/2026	06:43	21/3/2026	06:51
1	630	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	06:51	21/3/2026	07:36
1	631	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/3/2026	07:36	21/3/2026	08:02
1	632	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	08:02	21/3/2026	08:30
1	633	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/3/2026	08:30	21/3/2026	08:41
1	634	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	08:41	21/3/2026	08:56
1	635	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	08:56	21/3/2026	09:04
1	636	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/3/2026	23:45	22/3/2026	00:23
1	637	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	00:23	22/3/2026	00:41
1	638	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/3/2026	00:41	22/3/2026	00:51
1	639	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	00:51	22/3/2026	01:02
1	640	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/3/2026	01:02	22/3/2026	01:10
1	641	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/3/2026	01:10	22/3/2026	01:28
1	642	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/3/2026	01:28	22/3/2026	01:30
1	643	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	01:30	22/3/2026	01:37
1	644	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/3/2026	01:37	22/3/2026	01:48
1	645	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	01:48	22/3/2026	01:55
1	646	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/3/2026	01:55	22/3/2026	02:00
1	647	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/3/2026	02:00	22/3/2026	02:23
1	648	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/3/2026	02:23	22/3/2026	02:41
1	649	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	02:41	22/3/2026	03:18
1	650	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/3/2026	03:18	22/3/2026	03:23
1	651	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	03:23	22/3/2026	04:04
1	652	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/3/2026	04:04	22/3/2026	04:34
1	653	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/3/2026	04:34	22/3/2026	05:08
1	654	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	05:08	22/3/2026	05:45
1	655	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	05:45	22/3/2026	05:58
1	656	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/3/2026	05:58	22/3/2026	06:36
1	657	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/3/2026	06:36	22/3/2026	06:48
1	658	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/3/2026	06:48	22/3/2026	07:09
1	659	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	00:18	23/3/2026	00:50
1	660	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	23/3/2026	00:50	23/3/2026	00:55
1	661	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	00:55	23/3/2026	01:37
1	662	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/3/2026	01:37	23/3/2026	01:39
1	663	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	01:39	23/3/2026	02:18
1	664	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/3/2026	02:18	23/3/2026	02:22
1	665	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	23/3/2026	02:22	23/3/2026	02:32
1	666	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/3/2026	02:32	23/3/2026	03:05
1	667	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	03:05	23/3/2026	03:22
1	668	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	03:22	23/3/2026	03:46
1	669	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	03:46	23/3/2026	04:24
1	670	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	04:24	23/3/2026	04:51
1	671	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	04:51	23/3/2026	05:01
1	672	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	05:01	23/3/2026	05:25
1	673	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/3/2026	05:25	23/3/2026	05:55
1	674	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/3/2026	05:55	23/3/2026	05:59
1	675	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	23/3/2026	05:59	23/3/2026	06:32
1	676	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/3/2026	06:32	23/3/2026	06:44
1	677	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/3/2026	06:44	23/3/2026	06:48
1	678	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/3/2026	06:48	23/3/2026	07:26
1	679	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/3/2026	07:26	23/3/2026	07:44
1	680	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	23/3/2026	23:47	24/3/2026	00:06
1	681	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/3/2026	00:06	24/3/2026	00:16
1	682	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/3/2026	00:16	24/3/2026	00:21
1	683	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/3/2026	00:21	24/3/2026	00:49
1	684	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/3/2026	00:49	24/3/2026	00:52
1	685	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/3/2026	00:52	24/3/2026	00:56
1	686	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/3/2026	00:56	24/3/2026	01:05
1	687	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	01:05	24/3/2026	01:48
1	688	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	01:48	24/3/2026	01:53
1	689	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/3/2026	01:53	24/3/2026	02:03
1	690	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/3/2026	02:03	24/3/2026	02:24
1	691	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/3/2026	02:24	24/3/2026	02:53
1	692	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	02:53	24/3/2026	03:03
1	693	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	03:03	24/3/2026	03:46
1	694	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/3/2026	03:46	24/3/2026	04:14
1	695	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/3/2026	04:14	24/3/2026	04:22
1	696	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	04:22	24/3/2026	04:40
1	697	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/3/2026	04:40	24/3/2026	04:45
1	698	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/3/2026	04:45	24/3/2026	04:53
1	699	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	04:53	24/3/2026	05:37
1	700	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/3/2026	05:37	24/3/2026	05:58
1	701	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	05:58	24/3/2026	06:23
1	702	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/3/2026	06:23	24/3/2026	06:59
1	703	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/3/2026	06:59	24/3/2026	07:31
1	704	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	00:46	25/3/2026	00:52
1	705	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/3/2026	00:52	25/3/2026	01:06
1	706	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	01:06	25/3/2026	01:35
1	707	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/3/2026	01:35	25/3/2026	01:46
1	708	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	01:46	25/3/2026	02:24
1	709	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	02:24	25/3/2026	02:36
1	710	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	02:36	25/3/2026	02:45
1	711	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/3/2026	02:45	25/3/2026	02:54
1	712	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	02:54	25/3/2026	03:19
1	713	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	03:19	25/3/2026	04:01
1	714	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/3/2026	04:01	25/3/2026	04:21
1	715	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	04:21	25/3/2026	04:39
1	716	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/3/2026	04:39	25/3/2026	04:53
1	717	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	04:53	25/3/2026	05:02
1	718	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	05:02	25/3/2026	05:21
1	719	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/3/2026	05:21	25/3/2026	05:37
1	720	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	05:37	25/3/2026	06:05
1	721	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/3/2026	06:05	25/3/2026	06:39
1	722	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	06:39	25/3/2026	07:00
1	723	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/3/2026	07:00	25/3/2026	07:02
1	724	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	07:02	25/3/2026	07:41
1	725	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	07:41	25/3/2026	07:50
1	726	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/3/2026	07:50	25/3/2026	08:32
1	727	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/3/2026	08:32	25/3/2026	08:53
1	728	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/3/2026	08:53	25/3/2026	09:03
1	729	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	00:07	26/3/2026	00:15
1	730	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/3/2026	00:15	26/3/2026	00:20
1	731	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	00:20	26/3/2026	00:28
1	732	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/3/2026	00:28	26/3/2026	01:02
1	733	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/3/2026	01:02	26/3/2026	01:10
1	734	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/3/2026	01:10	26/3/2026	01:37
1	735	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/3/2026	01:37	26/3/2026	01:54
1	736	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	01:54	26/3/2026	02:36
1	737	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/3/2026	02:36	26/3/2026	02:42
1	738	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	02:42	26/3/2026	03:16
1	739	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/3/2026	03:16	26/3/2026	03:37
1	740	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	03:37	26/3/2026	04:17
1	741	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	04:17	26/3/2026	04:38
1	742	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	04:38	26/3/2026	04:49
1	743	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	04:49	26/3/2026	05:27
1	744	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/3/2026	05:27	26/3/2026	05:53
1	745	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	05:53	26/3/2026	06:10
1	746	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	06:10	26/3/2026	06:18
1	747	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/3/2026	06:18	26/3/2026	06:52
1	748	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/3/2026	06:52	26/3/2026	06:57
1	749	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/3/2026	06:57	26/3/2026	07:24
1	750	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/3/2026	07:24	26/3/2026	07:33
1	751	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/3/2026	07:33	26/3/2026	07:38
1	752	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	01:23	27/3/2026	01:32
1	753	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/3/2026	01:32	27/3/2026	01:36
1	754	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	01:36	27/3/2026	02:21
1	755	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	02:21	27/3/2026	03:06
1	756	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	03:06	27/3/2026	03:31
1	757	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	03:31	27/3/2026	03:35
1	758	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/3/2026	03:35	27/3/2026	03:39
1	759	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	03:39	27/3/2026	04:20
1	760	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	04:20	27/3/2026	04:47
1	761	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/3/2026	04:47	27/3/2026	05:22
1	762	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/3/2026	05:22	27/3/2026	05:23
1	763	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	05:23	27/3/2026	05:32
1	764	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/3/2026	05:32	27/3/2026	05:35
1	765	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	05:35	27/3/2026	05:52
1	766	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	05:52	27/3/2026	06:02
1	767	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/3/2026	06:02	27/3/2026	06:09
1	768	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/3/2026	06:09	27/3/2026	06:13
1	769	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/3/2026	06:13	27/3/2026	06:31
1	770	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	06:31	27/3/2026	06:56
1	771	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/3/2026	06:56	27/3/2026	07:24
1	772	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	07:24	27/3/2026	07:42
1	773	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	27/3/2026	23:01	27/3/2026	23:11
1	774	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	23:11	27/3/2026	23:19
1	775	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/3/2026	23:19	27/3/2026	23:57
1	776	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/3/2026	23:57	28/3/2026	00:03
1	777	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	28/3/2026	00:03	28/3/2026	00:23
1	778	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	28/3/2026	00:23	28/3/2026	00:46
1	779	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	28/3/2026	00:46	28/3/2026	01:17
1	780	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	01:17	28/3/2026	01:40
1	781	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	01:40	28/3/2026	01:52
1	782	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	01:52	28/3/2026	02:03
1	783	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	28/3/2026	02:03	28/3/2026	02:06
1	784	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	02:06	28/3/2026	02:18
1	785	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	02:18	28/3/2026	02:53
1	786	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	02:53	28/3/2026	03:38
1	787	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	03:38	28/3/2026	03:52
1	788	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	03:52	28/3/2026	04:16
1	789	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	28/3/2026	04:16	28/3/2026	04:19
1	790	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	04:19	28/3/2026	04:47
1	791	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	04:47	28/3/2026	05:22
1	792	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	05:22	28/3/2026	05:54
1	793	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	05:54	28/3/2026	05:59
1	794	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	05:59	28/3/2026	06:05
1	795	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/3/2026	06:05	28/3/2026	06:19
1	796	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	28/3/2026	06:19	28/3/2026	06:27
1	797	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	00:59	29/3/2026	01:05
1	798	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	01:05	29/3/2026	01:22
1	799	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/3/2026	01:22	29/3/2026	01:50
1	800	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	01:50	29/3/2026	01:56
1	801	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/3/2026	01:56	29/3/2026	02:14
1	802	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/3/2026	02:14	29/3/2026	02:24
1	803	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	02:24	29/3/2026	02:50
1	804	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	02:50	29/3/2026	03:21
1	805	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/3/2026	03:21	29/3/2026	03:24
1	806	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/3/2026	03:24	29/3/2026	03:49
1	807	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	03:49	29/3/2026	04:03
1	808	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	04:03	29/3/2026	04:25
1	809	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/3/2026	04:25	29/3/2026	04:34
1	810	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/3/2026	04:34	29/3/2026	04:42
1	811	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/3/2026	04:42	29/3/2026	04:53
1	812	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	04:53	29/3/2026	05:06
1	813	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/3/2026	05:06	29/3/2026	05:40
1	814	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/3/2026	05:40	29/3/2026	05:45
1	815	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	05:45	29/3/2026	05:53
1	816	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/3/2026	05:53	29/3/2026	06:21
1	817	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	06:21	29/3/2026	06:48
1	818	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	06:48	29/3/2026	07:29
1	819	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/3/2026	07:29	29/3/2026	07:31
1	820	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	07:31	29/3/2026	07:57
1	821	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/3/2026	07:57	29/3/2026	08:02
1	822	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	23:46	29/3/2026	23:58
1	823	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/3/2026	23:58	30/3/2026	00:23
1	824	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	00:23	30/3/2026	00:29
1	825	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/3/2026	00:29	30/3/2026	00:56
1	826	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	00:56	30/3/2026	01:00
1	827	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	01:00	30/3/2026	01:12
1	828	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	01:12	30/3/2026	01:18
1	829	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	01:18	30/3/2026	01:43
1	830	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	01:43	30/3/2026	02:07
1	831	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	02:07	30/3/2026	02:25
1	832	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	02:25	30/3/2026	02:29
1	833	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/3/2026	02:29	30/3/2026	02:39
1	834	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	02:39	30/3/2026	03:11
1	835	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/3/2026	03:11	30/3/2026	03:17
1	836	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	30/3/2026	03:17	30/3/2026	03:28
1	837	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	03:28	30/3/2026	03:37
1	838	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	03:37	30/3/2026	03:52
1	839	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	03:52	30/3/2026	04:04
1	840	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	04:04	30/3/2026	04:12
1	841	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	04:12	30/3/2026	04:21
1	842	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	04:21	30/3/2026	05:05
1	843	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	30/3/2026	05:05	30/3/2026	05:36
1	844	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	05:36	30/3/2026	05:46
1	845	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/3/2026	05:46	30/3/2026	05:48
1	846	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	05:48	30/3/2026	06:19
1	847	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	06:19	30/3/2026	06:40
1	848	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	06:40	30/3/2026	06:50
1	849	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	22:14	30/3/2026	22:37
1	850	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/3/2026	22:37	30/3/2026	22:47
1	851	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/3/2026	22:47	30/3/2026	23:32
1	852	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/3/2026	23:32	30/3/2026	23:36
1	853	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	30/3/2026	23:36	31/3/2026	00:00
1	854	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	00:00	31/3/2026	00:04
1	855	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	31/3/2026	00:04	31/3/2026	00:31
1	856	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	00:31	31/3/2026	00:58
1	857	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	00:58	31/3/2026	01:32
1	858	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	31/3/2026	01:32	31/3/2026	01:39
1	859	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	31/3/2026	01:39	31/3/2026	01:48
1	860	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	31/3/2026	01:48	31/3/2026	02:23
1	861	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	02:23	31/3/2026	02:53
1	862	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	02:53	31/3/2026	03:37
1	863	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	31/3/2026	03:37	31/3/2026	03:45
1	864	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	03:45	31/3/2026	04:02
1	865	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	04:02	31/3/2026	04:26
1	866	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	31/3/2026	04:26	31/3/2026	04:33
1	867	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	04:33	31/3/2026	04:52
1	868	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	31/3/2026	04:52	31/3/2026	04:54
1	869	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	04:54	31/3/2026	05:35
1	870	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	22:06	31/3/2026	22:20
1	871	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	31/3/2026	22:20	31/3/2026	22:49
1	872	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	31/3/2026	22:49	31/3/2026	22:57
1	873	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	31/3/2026	22:57	31/3/2026	23:08
1	874	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	31/3/2026	23:08	31/3/2026	23:20
1	875	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	31/3/2026	23:20	31/3/2026	23:44
1	876	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	31/3/2026	23:44	31/3/2026	23:53
1	877	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	31/3/2026	23:53	1/4/2026	00:02
1	878	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	1/4/2026	00:02	1/4/2026	00:34
1	879	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	00:34	1/4/2026	00:52
1	880	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	1/4/2026	00:52	1/4/2026	01:03
1	881	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/4/2026	01:03	1/4/2026	01:09
1	882	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	01:09	1/4/2026	01:15
1	883	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/4/2026	01:15	1/4/2026	01:44
1	884	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/4/2026	01:44	1/4/2026	01:48
1	885	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	01:48	1/4/2026	02:09
1	886	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	02:09	1/4/2026	02:20
1	887	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/4/2026	02:20	1/4/2026	02:37
1	888	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/4/2026	02:37	1/4/2026	02:44
1	889	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/4/2026	02:44	1/4/2026	03:07
1	890	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/4/2026	03:07	1/4/2026	03:24
1	891	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	03:24	1/4/2026	03:47
1	892	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	03:47	1/4/2026	04:14
1	893	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	04:14	1/4/2026	04:30
1	894	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	04:30	1/4/2026	04:49
1	895	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/4/2026	04:49	1/4/2026	05:10
1	896	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	05:10	1/4/2026	05:14
1	897	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	1/4/2026	05:14	1/4/2026	05:45
1	898	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	05:45	1/4/2026	06:02
1	899	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	06:02	1/4/2026	06:37
1	900	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/4/2026	06:37	1/4/2026	06:56
1	901	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	23:01	1/4/2026	23:10
1	902	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/4/2026	23:10	1/4/2026	23:54
1	903	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	1/4/2026	23:54	1/4/2026	23:59
1	904	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/4/2026	23:59	2/4/2026	00:20
1	905	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/4/2026	00:20	2/4/2026	00:46
1	906	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/4/2026	00:46	2/4/2026	00:58
1	907	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/4/2026	00:58	2/4/2026	01:19
1	908	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	01:19	2/4/2026	01:32
1	909	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/4/2026	01:32	2/4/2026	01:41
1	910	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	01:41	2/4/2026	02:19
1	911	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/4/2026	02:19	2/4/2026	02:41
1	912	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/4/2026	02:41	2/4/2026	02:54
1	913	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	02:54	2/4/2026	03:36
1	914	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/4/2026	03:36	2/4/2026	03:42
1	915	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	03:42	2/4/2026	04:08
1	916	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/4/2026	04:08	2/4/2026	04:20
1	917	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	04:20	2/4/2026	04:49
1	918	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	04:49	2/4/2026	05:28
1	919	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	05:28	2/4/2026	05:40
1	920	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/4/2026	05:40	2/4/2026	05:41
1	921	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/4/2026	05:41	2/4/2026	05:56
1	922	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	05:56	2/4/2026	06:40
1	923	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	06:40	2/4/2026	06:55
1	924	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/4/2026	23:47	2/4/2026	23:59
1	925	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/4/2026	23:59	3/4/2026	00:17
1	926	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	3/4/2026	00:17	3/4/2026	00:34
1	927	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	00:34	3/4/2026	00:39
1	928	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	00:39	3/4/2026	01:05
1	929	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	3/4/2026	01:05	3/4/2026	01:08
1	930	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	01:08	3/4/2026	01:21
1	931	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	3/4/2026	01:21	3/4/2026	01:25
1	932	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	01:25	3/4/2026	02:04
1	933	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	3/4/2026	02:04	3/4/2026	02:12
1	934	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	02:12	3/4/2026	02:49
1	935	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	02:49	3/4/2026	02:53
1	936	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	02:53	3/4/2026	03:26
1	937	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	03:26	3/4/2026	04:06
1	938	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	04:06	3/4/2026	04:21
1	939	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	3/4/2026	04:21	3/4/2026	04:42
1	940	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	04:42	3/4/2026	05:15
1	941	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	05:15	3/4/2026	05:28
1	942	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	3/4/2026	05:28	3/4/2026	05:32
1	943	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	05:32	3/4/2026	05:49
1	944	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	05:49	3/4/2026	06:14
1	945	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	06:14	3/4/2026	06:28
1	946	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	3/4/2026	06:28	3/4/2026	06:34
1	947	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	06:34	3/4/2026	06:38
1	948	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	06:38	3/4/2026	07:18
1	949	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	3/4/2026	07:18	3/4/2026	07:39
1	950	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	3/4/2026	23:49	3/4/2026	23:53
1	951	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	3/4/2026	23:53	4/4/2026	00:05
1	952	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	4/4/2026	00:05	4/4/2026	00:10
1	953	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/4/2026	00:10	4/4/2026	00:13
1	954	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	00:13	4/4/2026	00:40
1	955	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	00:40	4/4/2026	01:09
1	956	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	4/4/2026	01:09	4/4/2026	01:17
1	957	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	01:17	4/4/2026	01:48
1	958	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	01:48	4/4/2026	02:11
1	959	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/4/2026	02:11	4/4/2026	02:21
1	960	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	02:21	4/4/2026	02:38
1	961	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	02:38	4/4/2026	03:00
1	962	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	03:00	4/4/2026	03:15
1	963	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	03:15	4/4/2026	03:43
1	964	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	03:43	4/4/2026	03:48
1	965	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/4/2026	03:48	4/4/2026	03:54
1	966	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	03:54	4/4/2026	04:03
1	967	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	04:03	4/4/2026	04:11
1	968	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/4/2026	04:11	4/4/2026	04:17
1	969	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	04:17	4/4/2026	04:41
1	970	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	04:41	4/4/2026	05:00
1	971	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	05:00	4/4/2026	05:10
1	972	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	05:10	4/4/2026	05:42
1	973	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	05:42	4/4/2026	06:16
1	974	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	4/4/2026	06:16	4/4/2026	06:44
1	975	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	4/4/2026	06:44	4/4/2026	06:53
1	976	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	06:53	4/4/2026	07:06
1	977	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	4/4/2026	07:06	4/4/2026	07:17
1	978	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	5/4/2026	00:18	5/4/2026	00:39
1	979	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/4/2026	00:39	5/4/2026	01:12
1	980	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	01:12	5/4/2026	01:57
1	981	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/4/2026	01:57	5/4/2026	02:05
1	982	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	5/4/2026	02:05	5/4/2026	02:15
1	983	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	02:15	5/4/2026	02:53
1	984	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	02:53	5/4/2026	03:12
1	985	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/4/2026	03:12	5/4/2026	03:20
1	986	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/4/2026	03:20	5/4/2026	03:26
1	987	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	03:26	5/4/2026	03:48
1	988	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	03:48	5/4/2026	04:22
1	989	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/4/2026	04:22	5/4/2026	04:23
1	990	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	04:23	5/4/2026	04:32
1	991	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	5/4/2026	04:32	5/4/2026	04:51
1	992	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	04:51	5/4/2026	05:00
1	993	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	05:00	5/4/2026	05:27
1	994	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	05:27	5/4/2026	05:59
1	995	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/4/2026	05:59	5/4/2026	06:08
1	996	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	06:08	5/4/2026	06:29
1	997	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	06:29	5/4/2026	06:39
1	998	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/4/2026	06:39	5/4/2026	06:45
1	999	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	06:45	5/4/2026	07:26
1	1000	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/4/2026	07:26	5/4/2026	07:27
1	1001	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/4/2026	07:27	5/4/2026	07:56
1	1002	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	5/4/2026	23:25	5/4/2026	23:31
1	1003	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/4/2026	23:31	5/4/2026	23:43
1	1004	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	5/4/2026	23:43	5/4/2026	23:52
1	1005	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	5/4/2026	23:52	6/4/2026	00:07
1	1006	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/4/2026	00:07	6/4/2026	00:30
1	1007	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/4/2026	00:30	6/4/2026	01:14
1	1008	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/4/2026	01:14	6/4/2026	01:19
1	1009	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/4/2026	01:19	6/4/2026	01:27
1	1010	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/4/2026	01:27	6/4/2026	01:37
1	1011	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	6/4/2026	01:37	6/4/2026	01:57
1	1012	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/4/2026	01:57	6/4/2026	02:40
1	1013	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/4/2026	02:40	6/4/2026	03:09
1	1014	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/4/2026	03:09	6/4/2026	03:11
1	1015	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/4/2026	03:11	6/4/2026	03:21
1	1016	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/4/2026	03:21	6/4/2026	03:50
1	1017	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/4/2026	03:50	6/4/2026	04:30
1	1018	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	6/4/2026	04:30	6/4/2026	04:46
1	1019	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/4/2026	04:46	6/4/2026	05:04
1	1020	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/4/2026	05:04	6/4/2026	05:37
1	1021	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/4/2026	05:37	6/4/2026	06:01
1	1022	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/4/2026	06:01	6/4/2026	06:22
1	1023	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	6/4/2026	06:22	6/4/2026	06:39
1	1024	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	6/4/2026	06:39	6/4/2026	06:48
1	1025	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	6/4/2026	06:48	6/4/2026	07:00
1	1026	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	00:32	7/4/2026	01:09
1	1027	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	01:09	7/4/2026	01:45
1	1028	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/4/2026	01:45	7/4/2026	02:01
1	1029	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	7/4/2026	02:01	7/4/2026	02:11
1	1030	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/4/2026	02:11	7/4/2026	02:43
1	1031	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/4/2026	02:43	7/4/2026	02:48
1	1032	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/4/2026	02:48	7/4/2026	03:08
1	1033	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	03:08	7/4/2026	03:37
1	1034	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	03:37	7/4/2026	03:42
1	1035	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	7/4/2026	03:42	7/4/2026	03:51
1	1036	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	03:51	7/4/2026	04:25
1	1037	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	04:25	7/4/2026	04:39
1	1038	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	04:39	7/4/2026	04:48
1	1039	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	04:48	7/4/2026	05:02
1	1040	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/4/2026	05:02	7/4/2026	05:19
1	1041	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/4/2026	05:19	7/4/2026	05:48
1	1042	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/4/2026	05:48	7/4/2026	06:21
1	1043	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	7/4/2026	06:21	7/4/2026	06:22
1	1044	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/4/2026	23:11	7/4/2026	23:42
1	1045	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	7/4/2026	23:42	7/4/2026	23:55
1	1046	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	7/4/2026	23:55	8/4/2026	00:24
1	1047	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	8/4/2026	00:24	8/4/2026	00:45
1	1048	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	00:45	8/4/2026	01:08
1	1049	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	01:08	8/4/2026	01:33
1	1050	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	01:33	8/4/2026	01:54
1	1051	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	01:54	8/4/2026	02:39
1	1052	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	02:39	8/4/2026	02:58
1	1053	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/4/2026	02:58	8/4/2026	03:26
1	1054	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	03:26	8/4/2026	03:31
1	1055	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/4/2026	03:31	8/4/2026	04:00
1	1056	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	04:00	8/4/2026	04:41
1	1057	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/4/2026	04:41	8/4/2026	05:05
1	1058	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	05:05	8/4/2026	05:43
1	1059	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	05:43	8/4/2026	06:09
1	1060	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	8/4/2026	06:09	8/4/2026	06:23
1	1061	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	06:23	8/4/2026	06:38
1	1062	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	22:29	8/4/2026	22:47
1	1063	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	22:47	8/4/2026	23:10
1	1064	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	8/4/2026	23:10	8/4/2026	23:37
1	1065	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	8/4/2026	23:37	8/4/2026	23:42
1	1066	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	8/4/2026	23:42	9/4/2026	00:13
1	1067	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	00:13	9/4/2026	00:56
1	1068	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	9/4/2026	00:56	9/4/2026	01:00
1	1069	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/4/2026	01:00	9/4/2026	01:36
1	1070	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/4/2026	01:36	9/4/2026	01:44
1	1071	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	01:44	9/4/2026	02:24
1	1072	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/4/2026	02:24	9/4/2026	02:47
1	1073	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	02:47	9/4/2026	02:56
1	1074	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	02:56	9/4/2026	03:11
1	1075	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/4/2026	03:11	9/4/2026	03:23
1	1076	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	9/4/2026	03:23	9/4/2026	03:26
1	1077	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	03:26	9/4/2026	03:35
1	1078	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	9/4/2026	03:35	9/4/2026	03:43
1	1079	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	03:43	9/4/2026	04:17
1	1080	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/4/2026	04:17	9/4/2026	04:44
1	1081	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/4/2026	04:44	9/4/2026	05:12
1	1082	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	05:12	9/4/2026	05:16
1	1083	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	05:16	9/4/2026	05:42
1	1084	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	05:42	9/4/2026	06:18
1	1085	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	06:18	9/4/2026	06:24
1	1086	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	06:24	9/4/2026	06:34
1	1087	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	9/4/2026	21:37	9/4/2026	21:52
1	1088	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	9/4/2026	21:52	9/4/2026	22:08
1	1089	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	22:08	9/4/2026	22:20
1	1090	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	9/4/2026	22:20	9/4/2026	22:21
1	1091	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/4/2026	22:21	9/4/2026	22:47
1	1092	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	9/4/2026	22:47	9/4/2026	22:59
1	1093	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	22:59	9/4/2026	23:41
1	1094	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	9/4/2026	23:41	10/4/2026	00:26
1	1095	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	10/4/2026	00:26	10/4/2026	00:43
1	1096	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	00:43	10/4/2026	01:03
1	1097	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	01:03	10/4/2026	01:47
1	1098	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/4/2026	01:47	10/4/2026	01:55
1	1099	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	01:55	10/4/2026	02:16
1	1100	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	02:16	10/4/2026	02:46
1	1101	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	10/4/2026	02:46	10/4/2026	02:53
1	1102	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/4/2026	02:53	10/4/2026	03:08
1	1103	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/4/2026	03:08	10/4/2026	03:23
1	1104	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	03:23	10/4/2026	03:37
1	1105	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/4/2026	03:37	10/4/2026	03:46
1	1106	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/4/2026	03:46	10/4/2026	04:10
1	1107	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/4/2026	04:10	10/4/2026	04:11
1	1108	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/4/2026	04:11	10/4/2026	04:45
1	1109	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/4/2026	04:45	10/4/2026	04:47
1	1110	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	04:47	10/4/2026	04:57
1	1111	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/4/2026	04:57	10/4/2026	05:18
1	1112	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	05:18	10/4/2026	05:33
1	1113	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	10/4/2026	05:33	10/4/2026	05:56
1	1114	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	05:56	10/4/2026	06:02
1	1115	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	10/4/2026	06:02	10/4/2026	06:05
1	1116	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	10/4/2026	06:05	10/4/2026	06:16
1	1117	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/4/2026	01:21	11/4/2026	01:37
1	1118	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	01:37	11/4/2026	02:05
1	1119	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	02:05	11/4/2026	02:35
1	1120	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	02:35	11/4/2026	02:46
1	1121	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	11/4/2026	02:46	11/4/2026	02:47
1	1122	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	02:47	11/4/2026	02:57
1	1123	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	02:57	11/4/2026	03:37
1	1124	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	03:37	11/4/2026	04:05
1	1125	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	04:05	11/4/2026	04:17
1	1126	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	04:17	11/4/2026	04:47
1	1127	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	11/4/2026	04:47	11/4/2026	05:01
1	1128	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	11/4/2026	05:01	11/4/2026	05:11
1	1129	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	05:11	11/4/2026	05:51
1	1130	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	11/4/2026	05:51	11/4/2026	05:57
1	1131	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/4/2026	05:57	11/4/2026	06:06
1	1132	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/4/2026	06:06	11/4/2026	06:31
1	1133	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/4/2026	06:31	11/4/2026	07:09
1	1134	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	11/4/2026	07:09	11/4/2026	07:22
1	1135	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	07:22	11/4/2026	07:57
1	1136	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	11/4/2026	07:57	11/4/2026	08:07
1	1137	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	00:55	12/4/2026	01:14
1	1138	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/4/2026	01:14	12/4/2026	01:23
1	1139	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	01:23	12/4/2026	01:58
1	1140	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	12/4/2026	01:58	12/4/2026	02:25
1	1141	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	12/4/2026	02:25	12/4/2026	02:30
1	1142	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	12/4/2026	02:30	12/4/2026	02:59
1	1143	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	02:59	12/4/2026	03:22
1	1144	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	03:22	12/4/2026	04:07
1	1145	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	04:07	12/4/2026	04:13
1	1146	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	04:13	12/4/2026	04:51
1	1147	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	04:51	12/4/2026	05:18
1	1148	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	05:18	12/4/2026	05:36
1	1149	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/4/2026	05:36	12/4/2026	05:42
1	1150	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	05:42	12/4/2026	06:20
1	1151	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	06:20	12/4/2026	06:33
1	1152	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	06:33	12/4/2026	06:42
1	1153	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/4/2026	06:42	12/4/2026	06:46
1	1154	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	06:46	12/4/2026	07:02
1	1155	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	07:02	12/4/2026	07:11
1	1156	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	07:11	12/4/2026	07:41
1	1157	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	12/4/2026	22:39	12/4/2026	23:13
1	1158	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	12/4/2026	23:13	12/4/2026	23:14
1	1159	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	23:14	12/4/2026	23:55
1	1160	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	12/4/2026	23:55	13/4/2026	00:10
1	1161	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	13/4/2026	00:10	13/4/2026	00:17
1	1162	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/4/2026	00:17	13/4/2026	00:41
1	1163	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/4/2026	00:41	13/4/2026	01:23
1	1164	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/4/2026	01:23	13/4/2026	01:51
1	1165	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/4/2026	01:51	13/4/2026	02:02
1	1166	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/4/2026	02:02	13/4/2026	02:12
1	1167	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/4/2026	02:12	13/4/2026	02:36
1	1168	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/4/2026	02:36	13/4/2026	02:52
1	1169	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/4/2026	02:52	13/4/2026	02:57
1	1170	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/4/2026	02:57	13/4/2026	03:11
1	1171	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/4/2026	03:11	13/4/2026	03:35
1	1172	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/4/2026	03:35	13/4/2026	04:08
1	1173	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/4/2026	04:08	13/4/2026	04:45
1	1174	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	13/4/2026	04:45	13/4/2026	05:21
1	1175	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	13/4/2026	05:21	13/4/2026	05:44
1	1176	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	13/4/2026	05:44	13/4/2026	05:56
1	1177	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	00:29	14/4/2026	00:51
1	1178	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/4/2026	00:51	14/4/2026	01:19
1	1179	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	01:19	14/4/2026	02:02
1	1180	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	02:02	14/4/2026	02:20
1	1181	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	02:20	14/4/2026	02:39
1	1182	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	02:39	14/4/2026	03:01
1	1183	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	14/4/2026	03:01	14/4/2026	03:17
1	1184	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/4/2026	03:17	14/4/2026	03:55
1	1185	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/4/2026	03:55	14/4/2026	04:00
1	1186	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/4/2026	04:00	14/4/2026	04:17
1	1187	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	04:17	14/4/2026	05:02
1	1188	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	05:02	14/4/2026	05:44
1	1189	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/4/2026	05:44	14/4/2026	05:48
1	1190	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	05:48	14/4/2026	05:56
1	1191	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/4/2026	05:56	14/4/2026	05:59
1	1192	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	05:59	14/4/2026	06:05
1	1193	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	06:05	14/4/2026	06:17
1	1194	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/4/2026	06:17	14/4/2026	06:34
1	1195	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/4/2026	06:34	14/4/2026	06:39
1	1196	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	14/4/2026	06:39	14/4/2026	06:45
1	1197	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/4/2026	06:45	14/4/2026	07:07
1	1198	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	14/4/2026	07:07	14/4/2026	07:14
1	1199	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	07:14	14/4/2026	07:32
1	1200	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	14/4/2026	07:32	14/4/2026	07:58
1	1201	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	00:16	15/4/2026	00:41
1	1202	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	15/4/2026	00:41	15/4/2026	01:01
1	1203	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	01:01	15/4/2026	01:46
1	1204	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	15/4/2026	01:46	15/4/2026	01:52
1	1205	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/4/2026	01:52	15/4/2026	02:10
1	1206	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	02:10	15/4/2026	02:34
1	1207	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/4/2026	02:34	15/4/2026	03:01
1	1208	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	15/4/2026	03:01	15/4/2026	03:19
1	1209	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/4/2026	03:19	15/4/2026	03:54
1	1210	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	03:54	15/4/2026	04:00
1	1211	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	04:00	15/4/2026	04:24
1	1212	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/4/2026	04:24	15/4/2026	05:01
1	1213	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/4/2026	05:01	15/4/2026	05:17
1	1214	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	05:17	15/4/2026	05:27
1	1215	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	15/4/2026	05:27	15/4/2026	05:35
1	1216	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/4/2026	05:35	15/4/2026	05:39
1	1217	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	05:39	15/4/2026	05:48
1	1218	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	15/4/2026	05:48	15/4/2026	05:51
1	1219	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	15/4/2026	05:51	15/4/2026	06:31
1	1220	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	15/4/2026	06:31	15/4/2026	06:56
1	1221	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	00:39	16/4/2026	00:47
1	1222	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	00:47	16/4/2026	00:55
1	1223	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	00:55	16/4/2026	01:17
1	1224	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	16/4/2026	01:17	16/4/2026	01:30
1	1225	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	01:30	16/4/2026	01:59
1	1226	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	16/4/2026	01:59	16/4/2026	02:20
1	1227	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	16/4/2026	02:20	16/4/2026	02:28
1	1228	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	02:28	16/4/2026	02:50
1	1229	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	02:50	16/4/2026	03:35
1	1230	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	16/4/2026	03:35	16/4/2026	04:13
1	1231	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	16/4/2026	04:13	16/4/2026	04:28
1	1232	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	04:28	16/4/2026	05:07
1	1233	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	05:07	16/4/2026	05:33
1	1234	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	16/4/2026	05:33	16/4/2026	05:50
1	1235	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	05:50	16/4/2026	06:10
1	1236	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	16/4/2026	06:10	16/4/2026	06:13
1	1237	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	16/4/2026	06:13	16/4/2026	06:51
1	1238	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	06:51	16/4/2026	07:13
1	1239	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	07:13	16/4/2026	07:29
1	1240	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	07:29	16/4/2026	07:54
1	1241	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	16/4/2026	07:54	16/4/2026	08:03
1	1242	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	08:03	16/4/2026	08:14
1	1243	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	23:10	16/4/2026	23:37
1	1244	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	16/4/2026	23:37	16/4/2026	23:40
1	1245	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	16/4/2026	23:40	17/4/2026	00:25
1	1246	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/4/2026	00:25	17/4/2026	00:37
1	1247	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	17/4/2026	00:37	17/4/2026	00:55
1	1248	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/4/2026	00:55	17/4/2026	01:33
1	1249	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	17/4/2026	01:33	17/4/2026	01:35
1	1250	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/4/2026	01:35	17/4/2026	02:12
1	1251	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	17/4/2026	02:12	17/4/2026	02:14
1	1252	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/4/2026	02:14	17/4/2026	02:18
1	1253	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/4/2026	02:18	17/4/2026	02:59
1	1254	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	17/4/2026	02:59	17/4/2026	03:00
1	1255	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/4/2026	03:00	17/4/2026	03:38
1	1256	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/4/2026	03:38	17/4/2026	04:06
1	1257	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	17/4/2026	04:06	17/4/2026	04:24
1	1258	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	17/4/2026	04:24	17/4/2026	04:53
1	1259	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	17/4/2026	04:53	17/4/2026	05:24
1	1260	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	17/4/2026	05:24	17/4/2026	05:40
1	1261	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	17/4/2026	23:13	17/4/2026	23:47
1	1262	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	17/4/2026	23:47	17/4/2026	23:58
1	1263	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	17/4/2026	23:58	18/4/2026	00:04
1	1264	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/4/2026	00:04	18/4/2026	00:41
1	1265	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/4/2026	00:41	18/4/2026	01:15
1	1266	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/4/2026	01:15	18/4/2026	01:38
1	1267	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/4/2026	01:38	18/4/2026	01:48
1	1268	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/4/2026	01:48	18/4/2026	02:08
1	1269	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/4/2026	02:08	18/4/2026	02:36
1	1270	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/4/2026	02:36	18/4/2026	03:21
1	1271	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/4/2026	03:21	18/4/2026	03:41
1	1272	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/4/2026	03:41	18/4/2026	04:09
1	1273	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/4/2026	04:09	18/4/2026	04:42
1	1274	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/4/2026	04:42	18/4/2026	05:00
1	1275	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/4/2026	05:00	18/4/2026	05:02
1	1276	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	18/4/2026	05:02	18/4/2026	05:15
1	1277	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/4/2026	05:15	18/4/2026	05:21
1	1278	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	18/4/2026	05:21	18/4/2026	05:25
1	1279	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/4/2026	23:52	18/4/2026	23:56
1	1280	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	18/4/2026	23:56	18/4/2026	23:59
1	1281	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	18/4/2026	23:59	19/4/2026	00:19
1	1282	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/4/2026	00:19	19/4/2026	00:31
1	1283	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/4/2026	00:31	19/4/2026	00:59
1	1284	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	00:59	19/4/2026	01:04
1	1285	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	01:04	19/4/2026	01:26
1	1286	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	19/4/2026	01:26	19/4/2026	01:45
1	1287	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	01:45	19/4/2026	02:15
1	1288	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/4/2026	02:15	19/4/2026	02:50
1	1289	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/4/2026	02:50	19/4/2026	02:56
1	1290	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	02:56	19/4/2026	03:04
1	1291	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/4/2026	03:04	19/4/2026	03:17
1	1292	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	03:17	19/4/2026	03:53
1	1293	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/4/2026	03:53	19/4/2026	04:02
1	1294	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/4/2026	04:02	19/4/2026	04:03
1	1295	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	04:03	19/4/2026	04:14
1	1296	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/4/2026	04:14	19/4/2026	04:17
1	1297	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	04:17	19/4/2026	04:21
1	1298	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/4/2026	04:21	19/4/2026	04:51
1	1299	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	04:51	19/4/2026	04:57
1	1300	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	04:57	19/4/2026	05:31
1	1301	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	05:31	19/4/2026	06:12
1	1302	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	19/4/2026	06:12	19/4/2026	06:19
1	1303	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	21:33	19/4/2026	21:53
1	1304	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	19/4/2026	21:53	19/4/2026	21:54
1	1305	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	19/4/2026	21:54	19/4/2026	22:10
1	1306	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	22:10	19/4/2026	22:34
1	1307	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	19/4/2026	22:34	19/4/2026	22:58
1	1308	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	19/4/2026	22:58	19/4/2026	23:15
1	1309	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	23:15	19/4/2026	23:44
1	1310	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	19/4/2026	23:44	20/4/2026	00:23
1	1311	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	00:23	20/4/2026	01:02
1	1312	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/4/2026	01:02	20/4/2026	01:27
1	1313	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	01:27	20/4/2026	01:39
1	1314	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	01:39	20/4/2026	01:57
1	1315	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	01:57	20/4/2026	02:11
1	1316	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/4/2026	02:11	20/4/2026	02:21
1	1317	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	02:21	20/4/2026	03:00
1	1318	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/4/2026	03:00	20/4/2026	03:13
1	1319	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/4/2026	03:13	20/4/2026	03:25
1	1320	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/4/2026	03:25	20/4/2026	03:32
1	1321	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/4/2026	03:32	20/4/2026	03:43
1	1322	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/4/2026	03:43	20/4/2026	04:19
1	1323	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/4/2026	04:19	20/4/2026	04:33
1	1324	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	04:33	20/4/2026	04:49
1	1325	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	20/4/2026	04:49	20/4/2026	05:10
1	1326	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	20/4/2026	05:10	20/4/2026	05:20
1	1327	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	05:20	20/4/2026	05:34
1	1328	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	05:34	20/4/2026	05:42
1	1329	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	20/4/2026	23:42	21/4/2026	00:23
1	1330	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	00:23	21/4/2026	00:24
1	1331	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/4/2026	00:24	21/4/2026	00:45
1	1332	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	00:45	21/4/2026	00:55
1	1333	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/4/2026	00:55	21/4/2026	01:06
1	1334	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/4/2026	01:06	21/4/2026	01:28
1	1335	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	01:28	21/4/2026	01:31
1	1336	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	21/4/2026	01:31	21/4/2026	01:51
1	1337	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	01:51	21/4/2026	02:10
1	1338	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	02:10	21/4/2026	02:29
1	1339	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	02:29	21/4/2026	03:02
1	1340	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	03:02	21/4/2026	03:34
1	1341	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	03:34	21/4/2026	03:44
1	1342	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	03:44	21/4/2026	03:52
1	1343	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	03:52	21/4/2026	04:15
1	1344	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	04:15	21/4/2026	04:53
1	1345	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	04:53	21/4/2026	04:58
1	1346	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	04:58	21/4/2026	05:23
1	1347	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	05:23	21/4/2026	05:26
1	1348	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	05:26	21/4/2026	06:06
1	1349	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	06:06	21/4/2026	06:10
1	1350	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	06:10	21/4/2026	06:29
1	1351	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	06:29	21/4/2026	06:45
1	1352	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	06:45	21/4/2026	06:57
1	1353	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	06:57	21/4/2026	07:06
1	1354	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	07:06	21/4/2026	07:09
1	1355	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	07:09	21/4/2026	07:15
1	1356	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	07:15	21/4/2026	07:37
1	1357	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	21/4/2026	22:32	21/4/2026	22:52
1	1358	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	22:52	21/4/2026	23:04
1	1359	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	21/4/2026	23:04	21/4/2026	23:12
1	1360	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	23:12	21/4/2026	23:48
1	1361	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	21/4/2026	23:48	22/4/2026	00:03
1	1362	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/4/2026	00:03	22/4/2026	00:21
1	1363	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/4/2026	00:21	22/4/2026	00:37
1	1364	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/4/2026	00:37	22/4/2026	01:08
1	1365	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/4/2026	01:08	22/4/2026	01:18
1	1366	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	01:18	22/4/2026	02:01
1	1367	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	02:01	22/4/2026	02:32
1	1368	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/4/2026	02:32	22/4/2026	02:38
1	1369	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	02:38	22/4/2026	03:10
1	1370	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/4/2026	03:10	22/4/2026	03:13
1	1371	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	03:13	22/4/2026	03:23
1	1372	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/4/2026	03:23	22/4/2026	03:53
1	1373	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	03:53	22/4/2026	04:06
1	1374	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	22/4/2026	04:06	22/4/2026	04:25
1	1375	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/4/2026	04:25	22/4/2026	04:35
1	1376	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	04:35	22/4/2026	05:10
1	1377	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/4/2026	05:10	22/4/2026	05:16
1	1378	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/4/2026	05:16	22/4/2026	05:32
1	1379	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	05:32	22/4/2026	06:16
1	1380	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	22/4/2026	06:16	22/4/2026	06:22
1	1381	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	22/4/2026	06:22	22/4/2026	06:31
1	1382	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	22/4/2026	23:48	23/4/2026	00:25
1	1383	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/4/2026	00:25	23/4/2026	00:30
1	1384	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	00:30	23/4/2026	01:05
1	1385	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	01:05	23/4/2026	01:14
1	1386	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	23/4/2026	01:14	23/4/2026	01:48
1	1387	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/4/2026	01:48	23/4/2026	01:51
1	1388	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/4/2026	01:51	23/4/2026	02:19
1	1389	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	23/4/2026	02:19	23/4/2026	02:33
1	1390	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/4/2026	02:33	23/4/2026	02:39
1	1391	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	02:39	23/4/2026	03:21
1	1392	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	03:21	23/4/2026	03:53
1	1393	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/4/2026	03:53	23/4/2026	04:29
1	1394	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	04:29	23/4/2026	04:44
1	1395	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	04:44	23/4/2026	05:03
1	1396	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	23/4/2026	05:03	23/4/2026	05:19
1	1397	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/4/2026	05:19	23/4/2026	05:33
1	1398	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	05:33	23/4/2026	05:38
1	1399	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	05:38	23/4/2026	05:47
1	1400	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/4/2026	05:47	23/4/2026	06:01
1	1401	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	06:01	23/4/2026	06:20
1	1402	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	06:20	23/4/2026	06:32
1	1403	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	23/4/2026	06:32	23/4/2026	06:50
1	1404	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	06:50	23/4/2026	07:14
1	1405	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	23/4/2026	07:14	23/4/2026	07:26
1	1406	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	01:34	24/4/2026	02:07
1	1407	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	02:07	24/4/2026	02:47
1	1408	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	02:47	24/4/2026	03:25
1	1409	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/4/2026	03:25	24/4/2026	03:36
1	1410	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	03:36	24/4/2026	04:03
1	1411	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	04:03	24/4/2026	04:07
1	1412	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/4/2026	04:07	24/4/2026	04:10
1	1413	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	04:10	24/4/2026	04:14
1	1414	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	04:14	24/4/2026	04:48
1	1415	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/4/2026	04:48	24/4/2026	05:05
1	1416	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	05:05	24/4/2026	05:21
1	1417	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	05:21	24/4/2026	05:50
1	1418	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/4/2026	05:50	24/4/2026	05:58
1	1419	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	05:58	24/4/2026	06:07
1	1420	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	06:07	24/4/2026	06:50
1	1421	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/4/2026	06:50	24/4/2026	07:27
1	1422	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	07:27	24/4/2026	07:35
1	1423	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/4/2026	07:35	24/4/2026	07:52
1	1424	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/4/2026	07:52	24/4/2026	08:26
1	1425	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/4/2026	08:26	24/4/2026	08:40
1	1426	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/4/2026	08:40	24/4/2026	08:53
1	1427	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/4/2026	08:53	24/4/2026	09:02
1	1428	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	09:02	24/4/2026	09:15
1	1429	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/4/2026	09:15	24/4/2026	09:19
1	1430	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	09:19	24/4/2026	09:43
1	1431	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	24/4/2026	22:53	24/4/2026	23:13
1	1432	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	24/4/2026	23:13	24/4/2026	23:22
1	1433	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	24/4/2026	23:22	24/4/2026	23:27
1	1434	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	23:27	24/4/2026	23:38
1	1435	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	24/4/2026	23:38	25/4/2026	00:06
1	1436	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	00:06	25/4/2026	00:12
1	1437	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	00:12	25/4/2026	00:14
1	1438	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/4/2026	00:14	25/4/2026	00:41
1	1439	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/4/2026	00:41	25/4/2026	00:50
1	1440	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/4/2026	00:50	25/4/2026	01:10
1	1441	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	01:10	25/4/2026	01:19
1	1442	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	01:19	25/4/2026	01:26
1	1443	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	01:26	25/4/2026	01:37
1	1444	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	01:37	25/4/2026	01:45
1	1445	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	01:45	25/4/2026	02:06
1	1446	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	02:06	25/4/2026	02:25
1	1447	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	02:25	25/4/2026	02:26
1	1448	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	02:26	25/4/2026	03:08
1	1449	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	03:08	25/4/2026	03:10
1	1450	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	03:10	25/4/2026	03:53
1	1451	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/4/2026	03:53	25/4/2026	03:59
1	1452	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	03:59	25/4/2026	04:02
1	1453	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/4/2026	04:02	25/4/2026	04:36
1	1454	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	04:36	25/4/2026	04:46
1	1455	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/4/2026	04:46	25/4/2026	05:01
1	1456	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	05:01	25/4/2026	05:09
1	1457	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	05:09	25/4/2026	05:15
1	1458	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	05:15	25/4/2026	05:37
1	1459	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	05:37	25/4/2026	06:08
1	1460	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	25/4/2026	22:57	25/4/2026	23:10
1	1461	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	25/4/2026	23:10	25/4/2026	23:13
1	1462	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	25/4/2026	23:13	25/4/2026	23:51
1	1463	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	25/4/2026	23:51	26/4/2026	00:11
1	1464	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/4/2026	00:11	26/4/2026	00:34
1	1465	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	00:34	26/4/2026	00:53
1	1466	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/4/2026	00:53	26/4/2026	01:23
1	1467	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	01:23	26/4/2026	01:58
1	1468	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	01:58	26/4/2026	02:20
1	1469	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	02:20	26/4/2026	02:31
1	1470	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/4/2026	02:31	26/4/2026	02:40
1	1471	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	02:40	26/4/2026	02:46
1	1472	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/4/2026	02:46	26/4/2026	02:55
1	1473	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/4/2026	02:55	26/4/2026	03:25
1	1474	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	03:25	26/4/2026	04:08
1	1475	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	04:08	26/4/2026	04:35
1	1476	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	26/4/2026	04:35	26/4/2026	04:45
1	1477	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	26/4/2026	04:45	26/4/2026	05:17
1	1478	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	05:17	26/4/2026	05:43
1	1479	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	22:09	26/4/2026	22:17
1	1480	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/4/2026	22:17	26/4/2026	22:51
1	1481	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/4/2026	22:51	26/4/2026	23:12
1	1482	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/4/2026	23:12	26/4/2026	23:34
1	1483	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	26/4/2026	23:34	26/4/2026	23:51
1	1484	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	26/4/2026	23:51	27/4/2026	00:31
1	1485	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	00:31	27/4/2026	01:02
1	1486	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	01:02	27/4/2026	01:17
1	1487	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	01:17	27/4/2026	01:31
1	1488	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	01:31	27/4/2026	01:57
1	1489	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	01:57	27/4/2026	02:21
1	1490	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	02:21	27/4/2026	03:05
1	1491	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	03:05	27/4/2026	03:47
1	1492	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/4/2026	03:47	27/4/2026	03:57
1	1493	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/4/2026	03:57	27/4/2026	04:23
1	1494	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	04:23	27/4/2026	04:52
1	1495	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/4/2026	04:52	27/4/2026	04:53
1	1496	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	27/4/2026	04:53	27/4/2026	05:04
1	1497	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	05:04	27/4/2026	05:27
1	1498	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	05:27	27/4/2026	05:51
1	1499	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	27/4/2026	05:51	27/4/2026	05:56
1	1500	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	05:56	27/4/2026	06:13
1	1501	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	27/4/2026	23:58	28/4/2026	00:39
1	1502	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	28/4/2026	00:39	28/4/2026	00:44
1	1503	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	28/4/2026	00:44	28/4/2026	01:06
1	1504	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	01:06	28/4/2026	01:30
1	1505	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	28/4/2026	01:30	28/4/2026	02:00
1	1506	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	02:00	28/4/2026	02:23
1	1507	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	28/4/2026	02:23	28/4/2026	02:36
1	1508	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	28/4/2026	02:36	28/4/2026	03:01
1	1509	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	03:01	28/4/2026	03:12
1	1510	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	03:12	28/4/2026	03:57
1	1511	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	28/4/2026	03:57	28/4/2026	04:24
1	1512	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	28/4/2026	04:24	28/4/2026	04:47
1	1513	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	04:47	28/4/2026	05:11
1	1514	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	05:11	28/4/2026	05:18
1	1515	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	28/4/2026	05:18	28/4/2026	05:53
1	1516	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	28/4/2026	05:53	28/4/2026	06:01
1	1517	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	06:01	28/4/2026	06:13
1	1518	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	06:13	28/4/2026	06:20
1	1519	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	06:20	28/4/2026	06:49
1	1520	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	28/4/2026	06:49	28/4/2026	07:00
1	1521	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	07:00	28/4/2026	07:29
1	1522	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	28/4/2026	07:29	28/4/2026	07:33
1	1523	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	00:32	29/4/2026	01:12
1	1524	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/4/2026	01:12	29/4/2026	01:20
1	1525	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/4/2026	01:20	29/4/2026	01:35
1	1526	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/4/2026	01:35	29/4/2026	01:44
1	1527	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	01:44	29/4/2026	02:16
1	1528	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	02:16	29/4/2026	02:34
1	1529	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/4/2026	02:34	29/4/2026	02:56
1	1530	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/4/2026	02:56	29/4/2026	03:02
1	1531	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/4/2026	03:02	29/4/2026	03:05
1	1532	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/4/2026	03:05	29/4/2026	03:29
1	1533	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/4/2026	03:29	29/4/2026	03:48
1	1534	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/4/2026	03:48	29/4/2026	03:52
1	1535	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	03:52	29/4/2026	04:30
1	1536	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	04:30	29/4/2026	05:04
1	1537	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/4/2026	05:04	29/4/2026	05:31
1	1538	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/4/2026	05:31	29/4/2026	05:50
1	1539	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/4/2026	05:50	29/4/2026	05:55
1	1540	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/4/2026	05:55	29/4/2026	06:01
1	1541	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/4/2026	06:01	29/4/2026	06:28
1	1542	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	29/4/2026	06:28	29/4/2026	06:37
1	1543	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	29/4/2026	06:37	29/4/2026	06:45
1	1544	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	06:45	29/4/2026	06:55
1	1545	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	06:55	29/4/2026	07:37
1	1546	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	29/4/2026	07:37	29/4/2026	07:38
1	1547	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/4/2026	23:28	29/4/2026	23:44
1	1548	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/4/2026	23:44	29/4/2026	23:59
1	1549	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	29/4/2026	23:59	30/4/2026	00:11
1	1550	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	00:11	30/4/2026	00:39
1	1551	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	00:39	30/4/2026	00:44
1	1552	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	30/4/2026	00:44	30/4/2026	00:56
1	1553	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	00:56	30/4/2026	01:08
1	1554	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/4/2026	01:08	30/4/2026	01:16
1	1555	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	01:16	30/4/2026	02:00
1	1556	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	02:00	30/4/2026	02:40
1	1557	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/4/2026	02:40	30/4/2026	02:45
1	1558	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	02:45	30/4/2026	03:23
1	1559	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/4/2026	03:23	30/4/2026	03:26
1	1560	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	03:26	30/4/2026	03:42
1	1561	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	03:42	30/4/2026	04:19
1	1562	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	04:19	30/4/2026	04:32
1	1563	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	30/4/2026	04:32	30/4/2026	04:55
1	1564	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/4/2026	04:55	30/4/2026	05:05
1	1565	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	05:05	30/4/2026	05:29
1	1566	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	05:29	30/4/2026	05:34
1	1567	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	30/4/2026	05:34	30/4/2026	06:03
1	1568	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/4/2026	06:03	30/4/2026	06:16
1	1569	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	06:16	30/4/2026	06:19
1	1570	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	22:50	30/4/2026	23:08
1	1571	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	23:08	30/4/2026	23:42
1	1572	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	30/4/2026	23:42	30/4/2026	23:51
1	1573	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	30/4/2026	23:51	1/5/2026	00:19
1	1574	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	1/5/2026	00:19	1/5/2026	00:30
1	1575	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/5/2026	00:30	1/5/2026	00:31
1	1576	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/5/2026	00:31	1/5/2026	00:46
1	1577	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	1/5/2026	00:46	1/5/2026	01:17
1	1578	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/5/2026	01:17	1/5/2026	01:50
1	1579	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/5/2026	01:50	1/5/2026	01:56
1	1580	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/5/2026	01:56	1/5/2026	02:24
1	1581	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/5/2026	02:24	1/5/2026	03:01
1	1582	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	1/5/2026	03:01	1/5/2026	03:37
1	1583	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	1/5/2026	03:37	1/5/2026	03:46
1	1584	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/5/2026	03:46	1/5/2026	04:05
1	1585	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/5/2026	04:05	1/5/2026	04:11
1	1586	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	1/5/2026	04:11	1/5/2026	04:48
1	1587	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/5/2026	00:31	2/5/2026	00:48
1	1588	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/5/2026	00:48	2/5/2026	00:49
1	1589	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/5/2026	00:49	2/5/2026	01:20
1	1590	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/5/2026	01:20	2/5/2026	01:47
1	1591	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	01:47	2/5/2026	02:25
1	1592	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/5/2026	02:25	2/5/2026	02:33
1	1593	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/5/2026	02:33	2/5/2026	02:55
1	1594	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/5/2026	02:55	2/5/2026	03:03
1	1595	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/5/2026	03:03	2/5/2026	03:06
1	1596	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	03:06	2/5/2026	03:17
1	1597	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	03:17	2/5/2026	03:26
1	1598	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	03:26	2/5/2026	04:02
1	1599	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	04:02	2/5/2026	04:41
1	1600	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/5/2026	04:41	2/5/2026	04:53
1	1601	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/5/2026	04:53	2/5/2026	05:12
1	1602	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	05:12	2/5/2026	05:35
1	1603	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAwake	2/5/2026	05:35	2/5/2026	05:44
1	1604	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	05:44	2/5/2026	05:56
1	1605	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepDeep	2/5/2026	05:56	2/5/2026	06:00
1	1606	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepREM	2/5/2026	06:00	2/5/2026	06:03
1	1607	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	06:03	2/5/2026	06:20
1	1608	HKCategoryTypeIdentifierSleepAnalysis	HKCategoryValueSleepAnalysisAsleepCore	2/5/2026	06:20	2/5/2026	06:46
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: doadmin
--

COPY public."user" (id, email, cancer_type, urn, name, cycle_duration_days, cycle_count, treatment_start_date, sleep_percentage, physiological_percentage, patient_reported_percentage, activity_percentage) FROM stdin;
1	adrian@gmail.com	Some Cancer	121536	Adrian Chai	14	5	2026-02-20	54	72	83	91
\.


--
-- Name: chemotherapy_events_chemo_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: doadmin
--

SELECT pg_catalog.setval('public.chemotherapy_events_chemo_event_id_seq', 1, false);


--
-- Name: domain_percentages_percentage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: doadmin
--

SELECT pg_catalog.setval('public.domain_percentages_percentage_id_seq', 1, true);


--
-- Name: events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: doadmin
--

SELECT pg_catalog.setval('public.events_id_seq', 1, false);


--
-- Name: physiologicaldomain_entryid_seq; Type: SEQUENCE SET; Schema: public; Owner: doadmin
--

SELECT pg_catalog.setval('public.physiologicaldomain_entryid_seq', 1, false);


--
-- Name: physiologicaldomain_userid_seq; Type: SEQUENCE SET; Schema: public; Owner: doadmin
--

SELECT pg_catalog.setval('public.physiologicaldomain_userid_seq', 1, false);


--
-- Name: user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: doadmin
--

SELECT pg_catalog.setval('public.user_id_seq', 1, false);


--
-- Name: domain_percentages domain_percentages_pk; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.domain_percentages
    ADD CONSTRAINT domain_percentages_pk PRIMARY KEY (percentage_id);


--
-- Name: events events_pk; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pk PRIMARY KEY (id);


--
-- Name: selfreported selfreported_pk; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.selfreported
    ADD CONSTRAINT selfreported_pk PRIMARY KEY (entryid);


--
-- Name: sleepdomain sleepdomain_pk; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.sleepdomain
    ADD CONSTRAINT sleepdomain_pk PRIMARY KEY (entryid);


--
-- Name: user user_pk; Type: CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pk PRIMARY KEY (id);


--
-- Name: chemotherapy_events chemotherapy_events_events_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.chemotherapy_events
    ADD CONSTRAINT chemotherapy_events_events_id_fk FOREIGN KEY (chemo_event_id) REFERENCES public.events(id);


--
-- Name: domain_percentages domain_percentages_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.domain_percentages
    ADD CONSTRAINT domain_percentages_user_id_fk FOREIGN KEY (patient_id) REFERENCES public."user"(id);


--
-- Name: events events_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_user_id_fk FOREIGN KEY (patient_id) REFERENCES public."user"(id);


--
-- Name: activitydomain physiologicaldomain_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.activitydomain
    ADD CONSTRAINT physiologicaldomain_user_id_fk FOREIGN KEY (userid) REFERENCES public."user"(id);


--
-- Name: physiologicaldomain physiologicaldomain_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.physiologicaldomain
    ADD CONSTRAINT physiologicaldomain_user_id_fk FOREIGN KEY (userid) REFERENCES public."user"(id);


--
-- Name: selfreported selfreported_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.selfreported
    ADD CONSTRAINT selfreported_user_id_fk FOREIGN KEY (userid) REFERENCES public."user"(id);


--
-- Name: sleepdomain sleepdomain_user_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: doadmin
--

ALTER TABLE ONLY public.sleepdomain
    ADD CONSTRAINT sleepdomain_user_id_fk FOREIGN KEY (userid) REFERENCES public."user"(id);


--
-- PostgreSQL database dump complete
--

\unrestrict TbFlYJJoBbHgG9MgBRrg6jBCtKlVQzNs5wCwjTPn7d4PsY9iJyfglFopdepGcLa

