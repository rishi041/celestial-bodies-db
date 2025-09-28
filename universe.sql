--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;git push -u origin main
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
    galaxy_id bigint NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(50) NOT NULL,
    age_million_years integer NOT NULL,
    mass_solar numeric(16,2),
    has_supermassive_bh boolean DEFAULT true NOT NULL,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id bigint NOT NULL,
    name character varying(100) NOT NULL,
    planet_id bigint NOT NULL,
    radius_km integer NOT NULL,
    tidally_locked boolean DEFAULT true NOT NULL,
    albedo numeric(4,2),
    description text,
    orbital_period_days integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id bigint NOT NULL,
    name character varying(100) NOT NULL,
    star_id bigint NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    is_habitable boolean DEFAULT false NOT NULL,
    radius_km integer NOT NULL,
    orbital_period_days integer NOT NULL,
    surface_pressure numeric(6,2),
    atmosphere text,
    is_dwarf boolean DEFAULT false NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: spacecraft; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.spacecraft (
    spacecraft_id bigint NOT NULL,
    name character varying(120) NOT NULL,
    launch_year integer NOT NULL,
    agency character varying(80) NOT NULL,
    planet_id bigint,
    is_operational boolean DEFAULT false NOT NULL,
    notes text
);


ALTER TABLE public.spacecraft OWNER TO freecodecamp;

--
-- Name: spacecraft_spacecraft_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.spacecraft ALTER COLUMN spacecraft_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.spacecraft_spacecraft_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id bigint NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id bigint NOT NULL,
    spectral_type character varying(20) NOT NULL,
    mass_solar numeric(8,3) NOT NULL,
    age_million_years integer,
    is_variable boolean DEFAULT false NOT NULL,
    description text
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'Milky Way', 'Barred spiral', 13600, 1500000000000.00, true, 'Our home galaxy');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'Andromeda', 'Spiral', 10000, 1800000000000.00, true, 'M31');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'Triangulum', 'Spiral', 8000, 500000000000.00, true, 'M33');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'Sombrero', 'Unbarred spiral', 9000, 800000000000.00, true, 'M104');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'Whirlpool', 'Spiral', 6000, 400000000000.00, true, 'M51');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'Large Magellanic Cloud', 'Irregular', 13000, 100000000000.00, true, 'LMC companion');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'Moon', 3, 1737, true, 0.12, 'The Moon', 27);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'Phobos', 4, 11, true, 0.07, 'Mars I', 0);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'Deimos', 4, 6, true, 0.08, 'Mars II', 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'Io', 5, 1821, true, 0.63, 'Volcanic', 2);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'Europa', 5, 1560, true, 0.67, 'Ice shell', 4);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'Ganymede', 5, 2634, true, 0.43, 'Largest moon', 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'Callisto', 5, 2410, true, 0.19, 'Cratered', 17);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'Amalthea', 5, 83, true, 0.09, 'Inner moon', 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'Metis', 5, 22, true, 0.06, 'Ring shepherd', 0);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'Adrastea', 5, 8, true, 0.10, 'Small inner', 0);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'Thebe', 5, 49, true, 0.08, 'Inner moon', 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'Leda', 5, 5, true, 0.04, 'Outer irregular', 241);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'Titan', 6, 2575, true, 0.22, 'Thick atmosphere', 16);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'Enceladus', 6, 252, true, 0.81, 'Plumes', 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'Rhea', 6, 764, true, 0.70, 'Icy', 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'Dione', 6, 561, true, 0.70, 'Icy', 3);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'Iapetus', 6, 734, true, 0.19, 'Two-tone', 79);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'Mimas', 6, 198, true, 0.60, 'Herschel crater', 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'Titania', 7, 789, true, 0.27, 'Large Uranian moon', 9);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'Oberon', 7, 761, true, 0.23, 'Large Uranian moon', 13);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (21, 'Triton', 8, 1353, true, 0.76, 'Retrograde', 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'Mercury', 1, false, false, 2440, 88, 0.00, NULL, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'Venus', 1, false, false, 6052, 225, 92.00, 'CO2/N2', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'Earth', 1, true, true, 6371, 365, 1.00, 'N2/O2', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'Mars', 1, false, false, 3390, 687, 0.01, 'CO2', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'Jupiter', 1, false, false, 69911, 4333, NULL, 'H2/He', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'Saturn', 1, false, false, 58232, 10759, NULL, 'H2/He', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'Uranus', 1, false, false, 25362, 30687, NULL, 'H2/He/CH4', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'Neptune', 1, false, false, 24622, 60190, NULL, 'H2/He/CH4', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'Proxima b', 2, false, true, 7160, 11, NULL, 'Unknown', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'Sirius-1', 3, false, false, 10000, 90, NULL, 'Unknown', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'Betelgeuse-1', 4, false, false, 15000, 120, NULL, 'Unknown', false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'M31-World-1', 6, false, false, 13000, 300, NULL, 'Unknown', false);


--
-- Data for Name: spacecraft; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.spacecraft OVERRIDING SYSTEM VALUE VALUES (1, 'Voyager 1', 1977, 'NASA', 5, false, 'Jupiter/Saturn flybys; now interstellar');
INSERT INTO public.spacecraft OVERRIDING SYSTEM VALUE VALUES (2, 'Galileo', 1989, 'NASA', 5, false, 'Jupiter orbiter');
INSERT INTO public.spacecraft OVERRIDING SYSTEM VALUE VALUES (3, 'Cassini', 1997, 'NASA/ESA/ASI', 6, false, 'Saturn orbiter with Huygens');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'Sun', 1, 'G2V', 1.000, 4600, false, 'Our star');
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 0.123, 4800, true, 'Nearest known star');
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'Sirius', 1, 'A1V', 2.020, 250, false, 'Brightest night star');
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'Betelgeuse', 1, 'M1-2Ia', 11.600, 10, true, 'Red supergiant');
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'Rigel', 1, 'B8Ia', 21.000, 8, false, 'Blue supergiant');
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'M31-Star-1', 2, 'G-type', 0.900, 9000, false, 'Example Andromeda star');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: spacecraft_spacecraft_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.spacecraft_spacecraft_id_seq', 3, true);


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
-- Name: spacecraft spacecraft_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.spacecraft
    ADD CONSTRAINT spacecraft_name_key UNIQUE (name);


--
-- Name: spacecraft spacecraft_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.spacecraft
    ADD CONSTRAINT spacecraft_pkey PRIMARY KEY (spacecraft_id);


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
-- Name: spacecraft spacecraft_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.spacecraft
    ADD CONSTRAINT spacecraft_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

