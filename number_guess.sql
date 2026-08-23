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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: user_base; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.user_base (
    username character varying(22),
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.user_base OWNER TO freecodecamp;

--
-- Data for Name: user_base; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.user_base VALUES ('user_1787504339128', 2, 260);
INSERT INTO public.user_base VALUES ('user_1787504339129', 5, 80);
INSERT INTO public.user_base VALUES ('user_1787504351877', 2, 283);
INSERT INTO public.user_base VALUES ('user_1787504351878', 5, 72);
INSERT INTO public.user_base VALUES ('user_1787505194132', 0, NULL);
INSERT INTO public.user_base VALUES ('user_1787505194131', 0, NULL);
INSERT INTO public.user_base VALUES ('user_1787505226564', 2, 155);
INSERT INTO public.user_base VALUES ('user_1787505226565', 5, 318);
INSERT INTO public.user_base VALUES ('user_1787504233987', 2, 236);
INSERT INTO public.user_base VALUES ('user_1787504233988', 5, 136);


--
-- PostgreSQL database dump complete
--

