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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 3, 800);
INSERT INTO public.games VALUES (2, 3, 985);
INSERT INTO public.games VALUES (3, 4, 80);
INSERT INTO public.games VALUES (4, 4, 16);
INSERT INTO public.games VALUES (5, 3, 255);
INSERT INTO public.games VALUES (6, 3, 32);
INSERT INTO public.games VALUES (7, 3, 11);
INSERT INTO public.games VALUES (8, 5, 642);
INSERT INTO public.games VALUES (9, 5, 105);
INSERT INTO public.games VALUES (10, 6, 580);
INSERT INTO public.games VALUES (11, 6, 456);
INSERT INTO public.games VALUES (12, 5, 816);
INSERT INTO public.games VALUES (13, 5, 828);
INSERT INTO public.games VALUES (14, 5, 346);
INSERT INTO public.games VALUES (15, 7, 948);
INSERT INTO public.games VALUES (16, 7, 585);
INSERT INTO public.games VALUES (17, 8, 794);
INSERT INTO public.games VALUES (18, 8, 817);
INSERT INTO public.games VALUES (19, 7, 30);
INSERT INTO public.games VALUES (20, 7, 965);
INSERT INTO public.games VALUES (21, 7, 779);
INSERT INTO public.games VALUES (22, 9, 376);
INSERT INTO public.games VALUES (23, 9, 494);
INSERT INTO public.games VALUES (24, 10, 614);
INSERT INTO public.games VALUES (25, 10, 969);
INSERT INTO public.games VALUES (26, 9, 108);
INSERT INTO public.games VALUES (27, 9, 259);
INSERT INTO public.games VALUES (28, 9, 1001);
INSERT INTO public.games VALUES (29, 11, 235);
INSERT INTO public.games VALUES (30, 11, 190);
INSERT INTO public.games VALUES (31, 12, 87);
INSERT INTO public.games VALUES (32, 12, 303);
INSERT INTO public.games VALUES (33, 11, 272);
INSERT INTO public.games VALUES (34, 11, 571);
INSERT INTO public.games VALUES (35, 11, 664);
INSERT INTO public.games VALUES (36, 13, 836);
INSERT INTO public.games VALUES (37, 13, 702);
INSERT INTO public.games VALUES (38, 14, 76);
INSERT INTO public.games VALUES (39, 14, 112);
INSERT INTO public.games VALUES (40, 13, 765);
INSERT INTO public.games VALUES (41, 13, 24);
INSERT INTO public.games VALUES (42, 13, 563);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'newuser');
INSERT INTO public.users VALUES (3, 'user_1777627742798');
INSERT INTO public.users VALUES (4, 'user_1777627742797');
INSERT INTO public.users VALUES (5, 'user_1777627829919');
INSERT INTO public.users VALUES (6, 'user_1777627829918');
INSERT INTO public.users VALUES (7, 'user_1777627854126');
INSERT INTO public.users VALUES (8, 'user_1777627854125');
INSERT INTO public.users VALUES (9, 'user_1777627863086');
INSERT INTO public.users VALUES (10, 'user_1777627863085');
INSERT INTO public.users VALUES (11, 'user_1777627875388');
INSERT INTO public.users VALUES (12, 'user_1777627875387');
INSERT INTO public.users VALUES (13, 'user_1777627949091');
INSERT INTO public.users VALUES (14, 'user_1777627949090');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 42, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 14, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

