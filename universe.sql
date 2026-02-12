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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    diameter_km integer,
    distance_from_earth numeric,
    is_potentially_hazardous boolean,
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
    name character varying(100) NOT NULL,
    description text,
    galaxy_type character varying(50),
    age_in_millions_of_years numeric,
    distance_from_earth numeric,
    has_life boolean,
    is_spherical boolean,
    number_of_stars integer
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
    description text,
    diameter_km integer,
    distance_from_planet numeric,
    has_life boolean,
    is_spherical boolean,
    orbital_period_days numeric,
    planet_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    description text,
    planet_type character varying(50),
    age_in_millions_of_years numeric,
    distance_from_earth numeric,
    has_life boolean,
    is_spherical boolean,
    number_of_moons integer,
    star_id integer NOT NULL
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
    description text,
    star_type character varying(50),
    age_in_millions_of_years numeric,
    distance_from_earth numeric,
    has_life boolean,
    is_spherical boolean,
    temperature integer,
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

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Largest asteroid', 940, 2.77, false, 4.6, 5);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Second largest', 525, 2.36, false, 3.63, 5);
INSERT INTO public.asteroid VALUES (3, 'Apophis', 'Near-Earth asteroid', 0, 0.1, true, 0.89, NULL);
INSERT INTO public.asteroid VALUES (4, 'Bennu', 'Sample return mission', 0, 0.1, true, 1.2, NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Spiral', 13600, 0, true, true, 100000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', 'Spiral', 10000, 2.537, false, true, 1000000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest in Local Group', 'Spiral', 10000, 3.2, false, true, 40000000);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Giant elliptical galaxy', 'Elliptical', 12500, 53.5, false, true, 1000000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Unusual spiral galaxy', 'Spiral', 13250, 29.3, false, true, 100000000);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Interacting galaxy', 'Spiral', 400, 23, false, true, 100000000);
INSERT INTO public.galaxy VALUES (7, 'Cartwheel', 'Ring galaxy', 'Ring', 500, 500, false, false, 50000000);
INSERT INTO public.galaxy VALUES (8, 'Centaurus A', 'Radio galaxy', 'Lenticular', 12000, 13, false, true, 200000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth''s moon', 3474, 384400, false, true, 27.3, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger Mars moon', 22, 9378, false, false, 0.32, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller Mars moon', 12, 23460, false, false, 1.26, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanic moon', 3643, 421800, false, true, 1.77, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon', 3122, 671100, false, true, 3.55, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon', 5268, 1070400, false, true, 7.15, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered', 4821, 1882700, false, true, 16.69, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Has atmosphere', 5150, 1221870, false, true, 15.95, 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 'Second largest Saturn moon', 1528, 527040, false, true, 4.52, 6);
INSERT INTO public.moon VALUES (10, 'Dione', 'Ice-rich moon', 1123, 377400, false, true, 2.74, 6);
INSERT INTO public.moon VALUES (11, 'Tethys', 'Heavily cratered', 1062, 294660, false, true, 1.89, 6);
INSERT INTO public.moon VALUES (12, 'Enceladus', 'Has water geysers', 504, 237948, false, true, 1.37, 6);
INSERT INTO public.moon VALUES (13, 'Mimas', 'Death Star moon', 396, 185540, false, true, 0.94, 6);
INSERT INTO public.moon VALUES (14, 'Titania', 'Largest Uranus moon', 1578, 436300, false, true, 8.71, 7);
INSERT INTO public.moon VALUES (15, 'Oberon', 'Outer Uranus moon', 1523, 583500, false, true, 13.46, 7);
INSERT INTO public.moon VALUES (16, 'Umbriel', 'Dark Uranus moon', 1169, 266000, false, true, 4.14, 7);
INSERT INTO public.moon VALUES (17, 'Ariel', 'Bright Uranus moon', 1158, 190900, false, true, 2.52, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 'Neptune''s large moon', 2707, 354800, false, true, 5.88, 8);
INSERT INTO public.moon VALUES (19, 'Nereid', 'Irregular Neptune moon', 340, 5513800, false, false, 360.14, 8);
INSERT INTO public.moon VALUES (20, 'Proxima b Moon', 'Hypothetical moon', 1000, 50000, false, true, 5.0, 9);
INSERT INTO public.moon VALUES (21, 'Andromeda Moon 1', 'Hypothetical moon', 500, 80000, false, true, 10.5, 12);
INSERT INTO public.moon VALUES (22, 'Betelgeuse Moon', 'Hypothetical moon', 1500, 200000, false, true, 30.0, 15);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet', 'Terrestrial', 4500, 0.000006, false, true, 0, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hottest planet', 'Terrestrial', 4500, 0.0000027, false, true, 0, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home', 'Terrestrial', 4500, 0, true, true, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet', 'Terrestrial', 4500, 0.000005, false, true, 2, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet', 'Gas giant', 4500, 0.00009, false, true, 79, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Ringed planet', 'Gas giant', 4500, 0.00015, false, true, 83, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant', 'Ice giant', 4500, 0.0003, false, true, 27, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Windiest planet', 'Ice giant', 4500, 0.00045, false, true, 14, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Exoplanet', 'Terrestrial', 4850, 4.24, false, true, 0, 2);
INSERT INTO public.planet VALUES (10, 'Proxima c', 'Super-Earth', 'Terrestrial', 4850, 4.24, false, true, 0, 2);
INSERT INTO public.planet VALUES (11, 'Sirius b', 'White dwarf companion', 'Stellar remnant', 120, 8.6, false, true, 0, 4);
INSERT INTO public.planet VALUES (12, 'Andromeda Planet 1', 'Hypothetical planet', 'Gas giant', 5000, 2540000, false, true, 5, 5);
INSERT INTO public.planet VALUES (13, 'Andromeda Planet 2', 'Rocky planet', 'Terrestrial', 4500, 2540000, false, true, 0, 5);
INSERT INTO public.planet VALUES (14, 'Triangulum Planet 1', 'Hot Jupiter', 'Gas giant', 4000, 3000000, false, true, 10, 7);
INSERT INTO public.planet VALUES (15, 'Betelgeuse Planet', 'Imaginary planet', 'Gas giant', 8, 642.5, false, true, 3, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our solar system''s star', 'G-type', 4600, 0.0000158, true, true, 5778, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest star to Sun', 'M-type', 4850, 4.24, false, true, 3042, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant', 'M-type', 8, 642.5, false, true, 3500, 1);
INSERT INTO public.star VALUES (4, 'Sirius', 'Brightest star in night sky', 'A-type', 200, 8.6, false, true, 9940, 1);
INSERT INTO public.star VALUES (5, 'Andromeda Star 1', 'Star in Andromeda', 'B-type', 1000, 2540000, false, true, 20000, 2);
INSERT INTO public.star VALUES (6, 'Andromeda Star 2', 'Another star in Andromeda', 'K-type', 5000, 2537000, false, true, 4500, 2);
INSERT INTO public.star VALUES (7, 'Triangulum Star 1', 'Star in Triangulum', 'O-type', 5, 3000000, false, true, 30000, 3);
INSERT INTO public.star VALUES (8, 'M87 Star 1', 'Star in Messier 87', 'G-type', 8000, 53500000, false, true, 5500, 4);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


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

