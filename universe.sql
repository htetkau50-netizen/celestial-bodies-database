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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric(12,2),
    description text,
    has_life boolean DEFAULT false NOT NULL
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km integer NOT NULL,
    orbital_period_days numeric,
    description text,
    is_spherical boolean DEFAULT true NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon_mission (
    moon_mission_id integer NOT NULL,
    name character varying(100) NOT NULL,
    moon_id integer NOT NULL,
    launch_year integer NOT NULL,
    is_crewed boolean DEFAULT false NOT NULL
);


ALTER TABLE public.moon_mission OWNER TO freecodecamp;

--
-- Name: moon_mission_moon_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_mission_moon_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_mission_moon_mission_id_seq OWNER TO freecodecamp;

--
-- Name: moon_mission_moon_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_mission_moon_mission_id_seq OWNED BY public.moon_mission.moon_mission_id;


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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    population bigint,
    distance_from_star numeric(12,3),
    description text,
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(50) NOT NULL,
    age_in_millions_of_years integer,
    mass_solar numeric(10,3),
    is_visible boolean DEFAULT true NOT NULL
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon_mission moon_mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission ALTER COLUMN moon_mission_id SET DEFAULT nextval('public.moon_mission_moon_mission_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13600, 0.00, 'Our home galaxy', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 2537000.00, 'Nearest major spiral galaxy', false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, 2730000.00, 'Third-largest member of the Local Group', false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 13250, 29350000.00, 'Bright nucleus with large bulge', false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 400, 23000000.00, 'Interacting grand-design spiral galaxy', false);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Lenticular', 13270, 13050000.00, 'Prominent dust lane and active galactic nucleus', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Moon', 3, 1737, 27.32, 'Earth natural satellite', true);
INSERT INTO public.moon VALUES (22, 'Phobos', 4, 11, 0.32, 'Inner moon of Mars', false);
INSERT INTO public.moon VALUES (23, 'Deimos', 4, 6, 1.26, 'Outer moon of Mars', false);
INSERT INTO public.moon VALUES (24, 'Io', 5, 1821, 1.77, 'Volcanically active moon of Jupiter', true);
INSERT INTO public.moon VALUES (25, 'Europa', 5, 1560, 3.55, 'Icy moon with subsurface ocean', true);
INSERT INTO public.moon VALUES (26, 'Ganymede', 5, 2634, 7.15, 'Largest moon in the Solar System', true);
INSERT INTO public.moon VALUES (27, 'Callisto', 5, 2410, 16.69, 'Heavily cratered moon of Jupiter', true);
INSERT INTO public.moon VALUES (28, 'Amalthea', 5, 83, 0.50, 'Irregular inner moon of Jupiter', false);
INSERT INTO public.moon VALUES (29, 'Himalia', 5, 85, 250.56, 'Largest irregular moon of Jupiter', false);
INSERT INTO public.moon VALUES (30, 'Titan', 6, 2575, 15.95, 'Largest moon of Saturn with dense atmosphere', true);
INSERT INTO public.moon VALUES (31, 'Enceladus', 6, 252, 1.37, 'Icy moon with water plumes', true);
INSERT INTO public.moon VALUES (32, 'Rhea', 6, 764, 4.52, 'Second-largest moon of Saturn', true);
INSERT INTO public.moon VALUES (33, 'Iapetus', 6, 734, 79.32, 'Two-tone coloration moon', true);
INSERT INTO public.moon VALUES (34, 'Dione', 6, 561, 2.74, 'Icy moon of Saturn', true);
INSERT INTO public.moon VALUES (35, 'Tethys', 6, 531, 1.89, 'Mid-sized icy moon of Saturn', true);
INSERT INTO public.moon VALUES (36, 'Mimas', 6, 198, 0.94, 'Features large Herschel crater', true);
INSERT INTO public.moon VALUES (37, 'Titania', 7, 788, 8.71, 'Largest moon of Uranus', true);
INSERT INTO public.moon VALUES (38, 'Oberon', 7, 761, 13.46, 'Outermost major moon of Uranus', true);
INSERT INTO public.moon VALUES (39, 'Ariel', 7, 578, 2.52, 'Brightest moon of Uranus', true);
INSERT INTO public.moon VALUES (40, 'Triton', 8, 1353, 5.88, 'Largest moon of Neptune with retrograde orbit', true);


--
-- Data for Name: moon_mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon_mission VALUES (7, 'Apollo 11', 21, 1969, true);
INSERT INTO public.moon_mission VALUES (8, 'Luna 2', 21, 1959, false);
INSERT INTO public.moon_mission VALUES (9, 'Cassini-Huygens', 30, 1997, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 0, 0.390, 'Closest planet to the Sun', false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 0, 0.720, 'Hottest planet with thick CO2 atmosphere', false, true);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 8000000000, 1.000, 'Home world with liquid oceans', true, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 0, 1.520, 'The Red Planet', false, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 0, 5.200, 'Largest planet in the Solar System', false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 0, 9.580, 'Famous for its ring system', false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 0, 19.200, 'Rotates on its side', false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 0, 30.050, 'Windiest planet in the Solar System', false, true);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 2, 'Exoplanet', 0, 0.049, 'Orbits in the habitable zone', false, true);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 2, 'Super-Earth', 0, 1.489, 'Distant candidate exoplanet', false, true);
INSERT INTO public.planet VALUES (11, 'Alpheratz I', 5, 'Gas Giant', 0, 2.100, 'Large outer planet', false, true);
INSERT INTO public.planet VALUES (12, 'Mirach I', 6, 'Terrestrial', 0, 0.850, 'Rocky inner planet', false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-Type Main-Sequence', 4600, 1.000, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Red Dwarf', 4850, 0.122, false);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'Main-Sequence', 242, 2.063, true);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'Red Supergiant', 10, 16.500, true);
INSERT INTO public.star VALUES (5, 'Alpheratz', 2, 'Binary Star', 60, 3.800, true);
INSERT INTO public.star VALUES (6, 'Mirach', 2, 'Red Giant', 1000, 3.000, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_mission_moon_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_mission_moon_mission_id_seq', 9, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon_mission moon_mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission
    ADD CONSTRAINT moon_mission_name_key UNIQUE (name);


--
-- Name: moon_mission moon_mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission
    ADD CONSTRAINT moon_mission_pkey PRIMARY KEY (moon_mission_id);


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
-- Name: moon_mission moon_mission_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission
    ADD CONSTRAINT moon_mission_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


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

