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
-- Name: die; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.die (
    die_id integer NOT NULL,
    name character varying(30),
    whenn character varying(30) NOT NULL,
    wheree character varying(30) NOT NULL,
    children boolean
);


ALTER TABLE public.die OWNER TO freecodecamp;

--
-- Name: die_die_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.die_die_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.die_die_id_seq OWNER TO freecodecamp;

--
-- Name: die_die_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.die_die_id_seq OWNED BY public.die.die_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    got_air boolean NOT NULL,
    nbr_planet integer,
    gaz_ml numeric,
    postion integer,
    age integer NOT NULL,
    nbre_planet integer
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
    name character varying(30),
    planet_id integer,
    taille integer NOT NULL,
    age integer NOT NULL,
    color character varying(30)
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
    name character varying(30),
    got_air boolean,
    star_id integer,
    age integer NOT NULL,
    taille integer NOT NULL,
    decouvert_par text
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
    name character varying(30),
    nbr_branch integer,
    galaxy_id integer,
    color character varying(20) NOT NULL,
    age integer NOT NULL,
    filante boolean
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
-- Name: die die_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.die ALTER COLUMN die_id SET DEFAULT nextval('public.die_die_id_seq'::regclass);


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
-- Data for Name: die; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.die VALUES (1, 'modou', 'janvier', 'touba', true);
INSERT INTO public.die VALUES (2, 'zeuk', 'fevrier', 'niagues', false);
INSERT INTO public.die VALUES (3, 'bilal', 'janvier', 'toubab dialaw', true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'lactee', true, NULL, 450.3, 232223445, 10000, 10);
INSERT INTO public.galaxy VALUES (2, 'lactase', false, NULL, 50.3, 233445, 1000000, 1000);
INSERT INTO public.galaxy VALUES (3, 'lactoseum', false, NULL, 830.3, 2443331, 90000, 1300);
INSERT INTO public.galaxy VALUES (4, 'diambarrr', false, NULL, 433, 23331, 5502042, 400);
INSERT INTO public.galaxy VALUES (5, 'satouba', true, NULL, 73, 2321, 2042, 2330);
INSERT INTO public.galaxy VALUES (6, 'tieb', true, NULL, 573, 231, 442, 330);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (6, 'plazza', 4, 1000, 2333, 'blue');
INSERT INTO public.moon VALUES (7, 'ahma', 4, 1233, 2332, 'red');
INSERT INTO public.moon VALUES (8, 'sea', 2, 230, 2233, 'blue');
INSERT INTO public.moon VALUES (9, 'nana', 12, 200, 2333, 'pink');
INSERT INTO public.moon VALUES (10, 'cod', 9, 2221, 2333, 'green');
INSERT INTO public.moon VALUES (11, 'ngor', 4, 1000, 2333, 'blue');
INSERT INTO public.moon VALUES (12, 'rahma', 4, 1233, 2332, 'red');
INSERT INTO public.moon VALUES (13, 'cca', 2, 230, 2233, 'blue');
INSERT INTO public.moon VALUES (14, 'pendz', 12, 200, 2333, 'pink');
INSERT INTO public.moon VALUES (15, 'diagne', 9, 2221, 2333, 'green');
INSERT INTO public.moon VALUES (16, 'anse', 4, 1000, 2333, 'blue');
INSERT INTO public.moon VALUES (17, 'razeu', 4, 1233, 2332, 'red');
INSERT INTO public.moon VALUES (18, 'ccna', 2, 230, 2233, 'blue');
INSERT INTO public.moon VALUES (19, 'wally', 12, 200, 2333, 'pink');
INSERT INTO public.moon VALUES (20, 'diaz', 9, 2221, 2333, 'green');
INSERT INTO public.moon VALUES (21, 'lagon', 4, 1000, 2333, 'blue');
INSERT INTO public.moon VALUES (22, 'snap', 4, 1233, 2332, 'red');
INSERT INTO public.moon VALUES (23, 'insta', 2, 230, 2233, 'blue');
INSERT INTO public.moon VALUES (24, 'diottay', 12, 200, 2333, 'pink');
INSERT INTO public.moon VALUES (25, 'louga', 9, 2221, 2333, 'green');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'terre', true, 2, 10000, 3000, NULL);
INSERT INTO public.planet VALUES (2, 'mars', false, 3, 4000, 2200, NULL);
INSERT INTO public.planet VALUES (4, 'jupyter', true, 2, 2500, 21100, NULL);
INSERT INTO public.planet VALUES (5, 'saturne', false, 3, 2500, 21100, NULL);
INSERT INTO public.planet VALUES (6, 'neptune', false, 3, 2400, 2110, NULL);
INSERT INTO public.planet VALUES (7, 'mercure', false, 3, 2400, 2110, NULL);
INSERT INTO public.planet VALUES (8, 'venus', true, 3, 2110, 3450, NULL);
INSERT INTO public.planet VALUES (9, 'uranus', true, 3, 2110, 3450, NULL);
INSERT INTO public.planet VALUES (10, 'meraa', true, 3, 2110, 50, NULL);
INSERT INTO public.planet VALUES (11, 'colgate', true, 5, 2110, 50, NULL);
INSERT INTO public.planet VALUES (12, 'sony', false, 5, 2310, 50, NULL);
INSERT INTO public.planet VALUES (13, 'canon', false, 3, 210, 250, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'mo', 5, 2, 'red', 200, true);
INSERT INTO public.star VALUES (2, 'fa', 5, 1, 'white', 400, true);
INSERT INTO public.star VALUES (3, 'lex', 5, 1, 'white', 1100, false);
INSERT INTO public.star VALUES (5, 'lobe', 5, 1, 'blue', 1200, false);
INSERT INTO public.star VALUES (6, 'mans', 5, 1, 'blue', 1200, true);
INSERT INTO public.star VALUES (7, 'ndk', 3, 5, 'chocolat', 800, true);
INSERT INTO public.star VALUES (8, 'kab', 4, 2, 'orange', 1100, false);


--
-- Name: die_die_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.die_die_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 25, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: die die_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.die
    ADD CONSTRAINT die_pkey PRIMARY KEY (die_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: planet unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_name UNIQUE (name);


--
-- Name: die unique_name_die; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.die
    ADD CONSTRAINT unique_name_die UNIQUE (name);


--
-- Name: galaxy unique_name_galaxy; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_name_galaxy UNIQUE (name);


--
-- Name: moon unique_name_moon; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_name_moon UNIQUE (name);


--
-- Name: star unique_name_star; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_name_star UNIQUE (name);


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

