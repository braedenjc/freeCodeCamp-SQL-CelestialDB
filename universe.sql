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
    name character varying(30) NOT NULL,
    mass numeric,
    amount_of_stars bigint,
    has_been_radio_telescoped boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    mass numeric,
    amount_of_visits_by_astronauts integer,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    mass numeric,
    amount_of_moons_around_planet integer,
    has_life boolean,
    planet_description text,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    mass numeric,
    amount_of_planets_around_star integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: star_systems; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_systems (
    star_systems_id integer NOT NULL,
    star_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.star_systems OWNER TO freecodecamp;

--
-- Name: star_systems_star_systems_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_systems_star_systems_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_systems_star_systems_id_seq OWNER TO freecodecamp;

--
-- Name: star_systems_star_systems_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_systems_star_systems_id_seq OWNED BY public.star_systems.star_systems_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Name: star_systems star_systems_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_systems ALTER COLUMN star_systems_id SET DEFAULT nextval('public.star_systems_star_systems_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 1.15000000000000, 400000000000, true);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 1.70000000000000, 100000000000, true);
INSERT INTO public.galaxy VALUES (4, 'Spider', NULL, NULL, true);
INSERT INTO public.galaxy VALUES (5, 'Andromeda', 1.50000000000000, 1000000000000, true);
INSERT INTO public.galaxy VALUES (6, 'Backward', NULL, NULL, true);
INSERT INTO public.galaxy VALUES (7, 'Needle', NULL, NULL, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 0.0123, 10, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 0.000000001774890325173303, 0, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 0.0000000002528381500954422, 0, 4);
INSERT INTO public.moon VALUES (4, 'Io', 0.015, 0, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 0.008, 0, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 0.025, 0, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 0.018, 0, 5);
INSERT INTO public.moon VALUES (8, 'Mimas', 0.00000063, 0, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 0.000018, 0, 6);
INSERT INTO public.moon VALUES (10, 'Tethys', 0.000103, 0, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 0.0001834, 0, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 0.00039, 0, 6);
INSERT INTO public.moon VALUES (13, 'Titan', 0.0225, 0, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 0.000302344027, 0, 6);
INSERT INTO public.moon VALUES (15, 'Cordelia', 0.000000001018, 0, 7);
INSERT INTO public.moon VALUES (16, 'Ophelia', 0.0000000005979, 0, 7);
INSERT INTO public.moon VALUES (17, 'Bianca', 0.00000000115577, 0, 7);
INSERT INTO public.moon VALUES (18, 'Cressidia', 0.0000000030804, 0, 7);
INSERT INTO public.moon VALUES (19, 'Desdemona', 0.000000002345, 0, 7);
INSERT INTO public.moon VALUES (20, 'Juliet', 0.00000000720268, 0, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0.055, 0, false, 'A hot, small planet, closest to the sun.', 7);
INSERT INTO public.planet VALUES (2, 'Venus', 0.815, 0, false, 'An acidic hellhole.', 7);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 1, true, 'Home.', 7);
INSERT INTO public.planet VALUES (4, 'Mars', 0.107, 2, true, 'Our neighbor. Iron heavy, and may have had life!', 7);
INSERT INTO public.planet VALUES (5, 'Jupiter', 317.8, 115, false, 'A massive gas giant. It could have been a sun!', 7);
INSERT INTO public.planet VALUES (6, 'Saturn', 95.159, 292, false, 'Another massive gas giant. It has many many moons!', 7);
INSERT INTO public.planet VALUES (7, 'Uranus', 14.536, 29, false, 'A gas giant that swaps places Neptune!', 7);
INSERT INTO public.planet VALUES (8, 'Neptune', 17.147, 16, false, 'A gas giant, and coldest of them all!', 7);
INSERT INTO public.planet VALUES (9, 'Kepler-7b', 1.347, 16, false, 'One of the first exoplanets. As light as styrofoam!', 8);
INSERT INTO public.planet VALUES (10, 'HR 8799e', 7.4, 0, false, 'Identified as part of 4', 9);
INSERT INTO public.planet VALUES (11, 'HR 8799d', 9.2, 0, false, 'Identified as part of 4', 9);
INSERT INTO public.planet VALUES (12, 'HR 8799c', 8.5, 0, false, 'Identified as part of 4', 9);
INSERT INTO public.planet VALUES (13, 'HR 8799b', 6.0, 0, false, 'Identified as part of 4', 9);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Antares', 13, 0, 1);
INSERT INTO public.star VALUES (2, 'Betelgeuse', 16.5, 0, 1);
INSERT INTO public.star VALUES (3, 'KW Sagittarii', 20, 0, 1);
INSERT INTO public.star VALUES (4, 'VV Cephei A', 2.5, 0, 1);
INSERT INTO public.star VALUES (5, 'Mu Cephei', 25, 0, 1);
INSERT INTO public.star VALUES (6, 'KY Cygni', 19, 0, 1);
INSERT INTO public.star VALUES (7, 'Sol', 1, 8, 1);
INSERT INTO public.star VALUES (8, 'Kepler', 1.347, 1, 1);
INSERT INTO public.star VALUES (9, 'HR 8799', 1.43, 4, 1);


--
-- Data for Name: star_systems; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_systems VALUES (1, 7, 1, 'Sol 1');
INSERT INTO public.star_systems VALUES (2, 7, 2, 'Sol 2');
INSERT INTO public.star_systems VALUES (3, 7, 3, 'Sol 3');
INSERT INTO public.star_systems VALUES (4, 7, 4, 'Sol 4');


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 7, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 13, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 9, true);


--
-- Name: star_systems_star_systems_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_systems_star_systems_id_seq', 4, true);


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
-- Name: star_systems star_systems_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_systems
    ADD CONSTRAINT star_systems_name_key UNIQUE (name);


--
-- Name: star_systems star_systems_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_systems
    ADD CONSTRAINT star_systems_pkey PRIMARY KEY (star_systems_id);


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
