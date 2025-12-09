--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    is_near_earth boolean NOT NULL,
    size_in_meters numeric,
    orbital_period_years numeric,
    planet_id integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    description text,
    name character varying(100) NOT NULL,
    age_in_million_of_years integer,
    is_spherical boolean NOT NULL,
    has_life boolean NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    size numeric,
    number_of_stars_in_millions integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    distance_orbital_planet_in_km integer,
    description text,
    has_life boolean NOT NULL,
    is_rotating boolean,
    size numeric,
    mass_in_solar_masses numeric
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer NOT NULL,
    description text,
    name character varying(100) NOT NULL,
    has_life boolean NOT NULL,
    is_rotating boolean,
    planet_type character varying(50),
    size numeric,
    no_of_continents integer,
    distance_to_space_in_km integer,
    mass_in_solar_masses numeric
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    description text,
    name character varying(100) NOT NULL,
    distance_from_earth numeric,
    size numeric,
    age_in_millions_of_years integer,
    orbital_planets integer,
    is_spherical boolean NOT NULL,
    is_hot boolean NOT NULL,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.asteroid (asteroid_id, name, description, is_near_earth, size_in_meters, orbital_period_years, planet_id) FROM stdin;
1	Ceres	\N	f	940000.0	\N	2
2	Vesta	\N	f	525000.0	\N	3
3	Pallas	\N	f	512000.0	\N	3
\.


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy (galaxy_id, description, name, age_in_million_of_years, is_spherical, has_life, galaxy_type, size, number_of_stars_in_millions) FROM stdin;
1	\N	Milky Way	13600	f	t	Barred Spiral	200000.0	200000
2	\N	Andromeda	10000	f	f	Spiral	220000.0	1000000
3	\N	Triangulum	12000	f	f	Spiral	60000.0	40000
4	\N	Canis Major Dwarf	13700	f	f	Irregular	10000.0	1000
5	\N	Large Magellanic Cloud	13000	f	f	Irregular	14000.0	30000
6	\N	Black Eye Galaxy	10000	f	f	Spiral	53800.0	100000
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.moon (moon_id, planet_id, name, distance_orbital_planet_in_km, description, has_life, is_rotating, size, mass_in_solar_masses) FROM stdin;
1	1	The Moon	\N	\N	f	t	\N	0.0000000366
2	2	Phobos	\N	\N	f	f	\N	0.0000000000000000000003
3	2	Deimos	\N	\N	f	f	\N	0.00000000000000000000004
4	3	Io	\N	\N	f	t	\N	\N
5	3	Europa	\N	\N	f	t	\N	\N
6	3	Ganymede	\N	\N	f	t	\N	\N
7	3	Callisto	\N	\N	f	t	\N	\N
8	3	Amalthea	\N	\N	f	t	\N	\N
9	3	Himalia	\N	\N	f	t	\N	\N
10	3	Elara	\N	\N	f	t	\N	\N
11	3	Pasiphae	\N	\N	f	t	\N	\N
12	3	Sinope	\N	\N	f	t	\N	\N
13	3	Lysithea	\N	\N	f	t	\N	\N
14	3	Carme	\N	\N	f	t	\N	\N
15	3	Ananke	\N	\N	f	t	\N	\N
16	3	Leda	\N	\N	f	t	\N	\N
17	3	Thebe	\N	\N	f	t	\N	\N
18	3	Adrastea	\N	\N	f	t	\N	\N
19	3	Metis	\N	\N	f	t	\N	\N
20	3	Kore	\N	\N	f	t	\N	\N
21	4	Titan	\N	\N	f	t	\N	\N
22	4	Rhea	\N	\N	f	t	\N	\N
23	4	Iapetus	\N	\N	f	t	\N	\N
24	4	Dione	\N	\N	f	t	\N	\N
25	4	Tethys	\N	\N	f	t	\N	\N
26	4	Enceladus	\N	\N	f	t	\N	\N
27	4	Mimas	\N	\N	f	t	\N	\N
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.planet (planet_id, star_id, description, name, has_life, is_rotating, planet_type, size, no_of_continents, distance_to_space_in_km, mass_in_solar_masses) FROM stdin;
1	1	\N	Earth	t	t	Terrestrial	\N	7	\N	0.000003003
2	1	\N	Mars	f	t	Terrestrial	\N	0	\N	0.000000322
3	1	\N	Jupiter	f	t	Gas Giant	\N	0	\N	0.0009546
4	1	\N	Saturn	f	t	Gas Giant	\N	0	\N	0.0002857
5	1	\N	Mercury	f	t	Terrestrial	\N	0	\N	0.000000166
6	1	\N	Venus	f	t	Terrestrial	\N	0	\N	0.000002447
7	2	\N	Proxima b	f	f	Terrestrial	\N	0	\N	0.000004000
8	2	\N	Proxima c	f	f	Super-Earth	\N	0	\N	0.000020000
9	2	\N	Proxima d	f	f	Terrestrial	\N	0	\N	0.000000700
10	3	\N	Andromeda Prime 1	f	t	Ice Giant	\N	0	\N	0.005
11	3	\N	Andromeda Prime 2	f	t	Super-Jupiter	\N	0	\N	0.003
12	4	\N	Sirius A-b	f	f	White Dwarf	\N	0	\N	0.98
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.star (star_id, description, name, distance_from_earth, size, age_in_millions_of_years, orbital_planets, is_spherical, is_hot, galaxy_id) FROM stdin;
1	\N	Sol	0.0000158	1.0	4600	8	t	t	1
2	\N	Proxima Centauri	4.24	0.15	4850	3	t	f	1
3	\N	Alpheratz	97.0	3.2	60	0	t	t	2
4	\N	NGC 604 Star	2770000.0	50.0	3	0	t	t	3
5	\N	Sirius A	8.6	1.7	240	0	t	t	4
6	\N	Vega	25.0	2.3	455	0	t	t	5
\.


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 27, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: asteroid asteroid_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

