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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    type_of_comet character varying(30) NOT NULL,
    diameter numeric,
    star_id integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer NOT NULL,
    number_of_star_systems integer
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
    name character varying(50) NOT NULL,
    description text,
    distance_from_planet numeric NOT NULL,
    diameter numeric,
    has_minerals boolean,
    type_of_minerals character varying(50),
    planet_id integer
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
    name character varying(50) NOT NULL,
    description text,
    type_of_planet character varying(30) NOT NULL,
    number_of_moons integer,
    has_life boolean,
    has_water boolean,
    has_oxygen boolean,
    star_id integer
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
    name character varying(50) NOT NULL,
    description text,
    diameter numeric NOT NULL,
    number_of_planets integer,
    galaxy_id integer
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 'short period', 11, 1);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 'long period', 60, 2);
INSERT INTO public.comet VALUES (3, 'Encke', 'short period', 4.8, 1);
INSERT INTO public.comet VALUES (4, 'Hyakutake', 'short period', 2.5, 3);
INSERT INTO public.comet VALUES (5, 'Tempel 1', 'short period', 7.6, 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our galaxy. This is a spiral shape galaxy', true, 13000, 100000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest galaxy', false, 10000, 200000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small galaxy', false, 9000, 40000);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Satellite galaxy of Milky Way', false, 330000, 400000);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'Dwarf irregular galaxy', false, 8000, 20000);
INSERT INTO public.galaxy VALUES (6, 'M32', 'A compact elliptical dwarf galaxy', false, 15000, 7500);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Satellite of our home', 384400, 3474, true, 'silicates', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Moon of Mars', 6000, 22, true, 'rocky', 3);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Small moon of Mars', 2300, 12, true, 'rocky', 3);
INSERT INTO public.moon VALUES (4, 'Europa', 'Icy moon of Jupiter', 670900, 3121, true, 'ice', 2);
INSERT INTO public.moon VALUES (5, 'Ganymide', 'Largest moon in the solar system', 1070400, 5268, true, 'rock and ice', 2);
INSERT INTO public.moon VALUES (6, 'Callisto', 'Heavily cratered moon', 1882700, 4820, true, 'sulfur', 2);
INSERT INTO public.moon VALUES (7, 'Io', 'Volcanic active moon', 421700, 3643, true, 'sulfur', 2);
INSERT INTO public.moon VALUES (8, 'Titan', 'Largest moon of Saturn', 1221870, 5150, true, 'hidrocarbons', 7);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon with geysers', 238000, 504, true, 'ice', 7);
INSERT INTO public.moon VALUES (10, 'Mimas', 'small icy moon', 185000, 396, true, 'ice', 7);
INSERT INTO public.moon VALUES (11, 'Triton', 'Largest moon of Neptune', 354800, 2706, true, 'ice', 9);
INSERT INTO public.moon VALUES (12, 'Shepard', 'Famous for its misterious canyon that divide the moon in two', 100000, 10000, true, 'iron', 10);
INSERT INTO public.moon VALUES (13, 'Zerucia', 'living moon', 200000, 30000, false, 'none', 11);
INSERT INTO public.moon VALUES (14, 'Moon x3', 'Home of the rabbit moon tribe', 140000, 900, true, 'cheese', 13);
INSERT INTO public.moon VALUES (15, 'Moon x4', 'Home of the repliforce', 160000, 700, true, 'titanium', 12);
INSERT INTO public.moon VALUES (16, 'Moon x5', 'Redacted', 180000, 600, false, 'none', 12);
INSERT INTO public.moon VALUES (17, 'Luna', 'Eye of goddess', 200000, 500, true, 'ice', 12);
INSERT INTO public.moon VALUES (18, 'Moon x7', 'Fictional moon', 220000, 400, false, 'none', 13);
INSERT INTO public.moon VALUES (19, 'Moon x8', 'Fictional moon', 240000, 300, true, 'iron', 13);
INSERT INTO public.moon VALUES (20, 'Test Moon', 'Artificial moon', 200000, 20000, false, 'none', 13);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Our home and the only planet with life in the solar system', 'rocky planet', 1, true, true, true, 1);
INSERT INTO public.planet VALUES (2, 'Jupiter', 'Biggest planet in our solar system', 'gas giant', 115, false, true, true, 1);
INSERT INTO public.planet VALUES (3, 'Mars', 'Best candidate for terraformation', 'rocky planet', 2, false, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Proxima Centauri b', 'Earth like planet', 'rocky planet', 0, false, true, true, 2);
INSERT INTO public.planet VALUES (5, 'Proxima Centauri d', 'Sub Earth planet, orbiting very close to his star', 'rocky planet', 0, false, false, false, 2);
INSERT INTO public.planet VALUES (6, 'Venus', 'Hottest planet in our solar system', 'rocky planet', 0, false, false, true, 1);
INSERT INTO public.planet VALUES (7, 'Saturn', 'Planet mostly known for its rings', 'gas giant', 274, false, true, false, 1);
INSERT INTO public.planet VALUES (8, 'Mercury', 'Closest planet to the Sun', 'rocky planet', 0, false, true, false, 1);
INSERT INTO public.planet VALUES (9, 'Neptune', 'Blue giant of the solar system', 'gas giant', 14, false, true, true, 1);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 'A super Earth like planet', 'rocky planet', 0, false, true, true, 2);
INSERT INTO public.planet VALUES (11, 'Zerus', 'Volcanic jungle planet, near the center of the Milky Way', 'rocky planet', 1, true, true, true, 6);
INSERT INTO public.planet VALUES (12, 'Auir', 'Jungle like planet, home of the ancient race Protoss', 'rocky planet', 1, true, true, true, 3);
INSERT INTO public.planet VALUES (13, 'Hoth', 'A planet cover in ice', 'rocky planet', 2, true, true, true, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star of our solar system', 1392000, 8, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest star to the Sun', 200000, 1, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star in the night sky', 2400000, 2, 1);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 'Binary star system', 1500000, 3, 2);
INSERT INTO public.star VALUES (5, 'Betelguese', 'Red supergiant star', 887000000, 5, 2);
INSERT INTO public.star VALUES (6, 'Beta Trianguli', 'Brightest star of the binary system', 888000000, 4, 3);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: comet comet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

