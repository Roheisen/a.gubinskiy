--
-- PostgreSQL database dump
--

\restrict Ryl7tCSFLziUybD8VBepPY0jcOh4gmadfueSwo91QGwzXytFInycaBDg8S8VrA3

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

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

DROP DATABASE IF EXISTS "a.gubinskiy";
--
-- Name: a.gubinskiy; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE "a.gubinskiy" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'ru_RU.UTF-8';


\unrestrict Ryl7tCSFLziUybD8VBepPY0jcOh4gmadfueSwo91QGwzXytFInycaBDg8S8VrA3
\connect "a.gubinskiy"
\restrict Ryl7tCSFLziUybD8VBepPY0jcOh4gmadfueSwo91QGwzXytFInycaBDg8S8VrA3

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
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: customer; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer (
    customer_id bigint NOT NULL,
    email text NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    country_code character(2) NOT NULL,
    registered_at timestamp with time zone DEFAULT now() NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    CONSTRAINT ck_customers_country CHECK ((country_code ~ '^[A-Z]{2}$'::text)),
    CONSTRAINT ck_customers_email CHECK ((email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'::text)),
    CONSTRAINT ck_customers_name CHECK (((length(TRIM(BOTH FROM first_name)) > 0) AND (length(TRIM(BOTH FROM last_name)) > 0)))
);


--
-- Name: customer_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.customer ALTER COLUMN customer_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.customer_customer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: customer_order; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_order (
    order_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    ordered_at timestamp with time zone DEFAULT now() NOT NULL,
    status character varying(12) NOT NULL,
    currency character(3) NOT NULL,
    CONSTRAINT ck_orders_currency CHECK ((currency ~ '^[A-Z]{3}$'::text)),
    CONSTRAINT ck_orders_status CHECK (((status)::text = ANY (ARRAY[('pending'::character varying)::text, ('paid'::character varying)::text, ('fulfilled'::character varying)::text, ('cancelled'::character varying)::text, ('refunded'::character varying)::text])))
);


--
-- Name: customer_order_order_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.customer_order ALTER COLUMN order_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.customer_order_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: genre; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.genre (
    genre_id bigint NOT NULL,
    name character varying(50) NOT NULL,
    applies_to character varying(8) NOT NULL,
    CONSTRAINT ck_genres_type CHECK (((applies_to)::text = ANY (ARRAY[('film'::character varying)::text, ('game'::character varying)::text, ('both'::character varying)::text])))
);


--
-- Name: genre_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.genre ALTER COLUMN genre_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.genre_genre_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: order_item; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_item (
    order_item_id bigint NOT NULL,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity smallint DEFAULT 1 NOT NULL,
    unit_price numeric(10,2) NOT NULL,
    CONSTRAINT ck_order_items_price CHECK ((unit_price >= (0)::numeric)),
    CONSTRAINT ck_order_items_quantity CHECK ((quantity > 0))
);


--
-- Name: order_item_order_item_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.order_item ALTER COLUMN order_item_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.order_item_order_item_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: product; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product (
    product_id bigint NOT NULL,
    sku character varying(24) NOT NULL,
    product_type character varying(8) NOT NULL,
    title character varying(200) NOT NULL,
    release_date date NOT NULL,
    age_rating character varying(8) NOT NULL,
    price numeric(10,2) NOT NULL,
    description text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    CONSTRAINT ck_products_price CHECK ((price >= (0)::numeric)),
    CONSTRAINT ck_products_rating CHECK (((age_rating)::text = ANY (ARRAY[('G'::character varying)::text, ('PG'::character varying)::text, ('PG-13'::character varying)::text, ('R'::character varying)::text, ('E'::character varying)::text, ('E10+'::character varying)::text, ('T'::character varying)::text, ('M'::character varying)::text, ('AO'::character varying)::text]))),
    CONSTRAINT ck_products_title CHECK ((length(TRIM(BOTH FROM title)) > 0)),
    CONSTRAINT ck_products_type CHECK (((product_type)::text = ANY (ARRAY[('film'::character varying)::text, ('game'::character varying)::text])))
);


--
-- Name: product_detail; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_detail (
    product_id bigint NOT NULL,
    director character varying(120),
    duration_minutes smallint,
    studio character varying(120),
    platform character varying(40),
    developer character varying(120),
    CONSTRAINT ck_product_details_type_fields CHECK ((((director IS NOT NULL) AND (duration_minutes > 0) AND (studio IS NOT NULL) AND (platform IS NULL) AND (developer IS NULL)) OR ((director IS NULL) AND (duration_minutes IS NULL) AND (studio IS NULL) AND (platform IS NOT NULL) AND (developer IS NOT NULL))))
);


--
-- Name: product_genre; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_genre (
    product_id bigint NOT NULL,
    genre_id bigint NOT NULL
);


--
-- Name: product_product_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.product ALTER COLUMN product_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.product_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.customer (customer_id, email, first_name, last_name, country_code, registered_at, is_active) FROM stdin;
1	alex.morgan@example.com	Alex	Morgan	US	2025-01-12 13:15:00+03	t
2	jamie.chen@example.com	Jamie	Chen	CA	2025-02-03 15:00:00+03	t
3	sam.patel@example.com	Sam	Patel	GB	2025-02-18 12:30:00+03	t
4	taylor.kim@example.com	Taylor	Kim	US	2025-03-22 19:45:00+03	t
5	jordan.lee@example.com	Jordan	Lee	AU	2025-04-04 11:10:00+03	t
6	casey.ross@example.com	Casey	Ross	DE	2025-04-19 17:25:00+03	t
7	morgan.diaz@example.com	Morgan	Diaz	ES	2025-05-01 14:05:00+03	t
8	riley.park@example.com	Riley	Park	KR	2025-05-14 21:20:00+03	t
9	drew.wilson@example.com	Drew	Wilson	NZ	2025-06-02 10:55:00+03	t
10	skyler.adams@example.com	Skyler	Adams	US	2025-06-05 12:00:00+03	t
11	robin.foster@example.com	Robin	Foster	IE	2025-06-07 13:30:00+03	t
12	devon.brooks@example.com	Devon	Brooks	CA	2025-06-09 15:15:00+03	t
13	quinn.bell@example.com	Quinn	Bell	GB	2025-06-11 17:45:00+03	t
14	avery.hughes@example.com	Avery	Hughes	US	2025-06-13 19:20:00+03	t
15	blake.turner@example.com	Blake	Turner	AU	2025-06-15 21:05:00+03	t
\.


--
-- Data for Name: customer_order; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.customer_order (order_id, customer_id, ordered_at, status, currency) FROM stdin;
1	1	2025-06-10 13:00:00+03	fulfilled	USD
2	2	2025-06-11 15:30:00+03	fulfilled	CAD
3	3	2025-06-12 12:15:00+03	paid	GBP
4	4	2025-06-13 21:40:00+03	fulfilled	USD
5	5	2025-06-14 10:25:00+03	cancelled	AUD
6	6	2025-06-15 16:05:00+03	fulfilled	EUR
7	7	2025-06-16 23:10:00+03	paid	EUR
8	8	2025-06-17 14:50:00+03	fulfilled	KRW
9	9	2025-06-18 09:35:00+03	pending	NZD
10	1	2025-06-20 18:20:00+03	fulfilled	USD
11	2	2025-06-21 20:45:00+03	refunded	CAD
12	3	2025-06-22 11:55:00+03	fulfilled	GBP
\.


--
-- Data for Name: genre; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.genre (genre_id, name, applies_to) FROM stdin;
1	Drama	film
2	Science Fiction	film
3	Animation	both
4	Action	both
5	Comedy	both
6	Mystery	film
7	Adventure	both
8	Role-Playing	game
9	Puzzle	game
10	Simulation	game
11	Platformer	game
12	Fantasy	both
\.


--
-- Data for Name: order_item; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_item (order_item_id, order_id, product_id, quantity, unit_price) FROM stdin;
1	1	1	1	12.99
2	1	10	1	24.99
3	2	2	1	14.99
4	2	11	1	14.99
5	3	13	1	39.99
6	3	14	1	9.99
7	4	3	1	11.99
8	4	12	1	19.99
9	5	4	1	13.99
10	6	15	1	14.99
11	6	8	1	14.49
12	7	18	1	59.99
13	8	9	1	9.99
14	8	17	1	26.99
15	9	16	1	34.99
16	10	10	1	24.99
17	10	7	1	13.49
18	11	5	1	10.99
19	12	13	1	39.99
20	12	6	1	12.49
21	3	16	1	34.99
22	4	1	1	12.99
23	6	14	1	9.99
24	7	2	1	14.99
25	9	15	1	14.99
\.


--
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product (product_id, sku, product_type, title, release_date, age_rating, price, description, is_active) FROM stdin;
1	MOV-001	film	The Grand Budapest Hotel	2014-03-06	R	12.99	A hotel concierge and his lobby boy become entangled in a European caper.	t
2	MOV-002	film	Arrival	2016-09-01	PG-13	14.99	A linguist works to communicate with visitors from beyond Earth.	t
3	MOV-003	film	Spirited Away	2001-07-20	PG	11.99	A young girl enters a world ruled by spirits.	t
4	MOV-004	film	Mad Max: Fury Road	2015-05-07	R	13.99	A desert chase unfolds in a post-apocalyptic wasteland.	t
5	MOV-005	film	The Social Network	2010-10-01	PG-13	10.99	The origins of a global social networking company.	t
6	MOV-006	film	Moonlight	2016-10-21	R	12.49	A young man searches for identity and belonging across three chapters.	t
7	MOV-007	film	Knives Out	2019-11-27	PG-13	13.49	A detective investigates a celebrated mystery novelist’s death.	t
8	MOV-008	film	Parasite	2019-05-30	R	14.49	Two families become connected through a sequence of unexpected events.	t
9	MOV-009	film	The Incredibles	2004-11-05	PG	9.99	A family of superheroes returns to action.	t
10	GAM-001	game	Hades	2020-09-17	T	24.99	Escape attempts through the Greek underworld.	t
11	GAM-002	game	Stardew Valley	2016-02-26	E10+	14.99	Build a farm and community in a rural valley.	t
12	GAM-003	game	Celeste	2018-01-25	E10+	19.99	A challenging climb becomes a personal journey.	t
13	GAM-004	game	The Witcher 3: Wild Hunt	2015-05-19	M	39.99	Track a child of prophecy across a vast fantasy world.	t
14	GAM-005	game	Portal 2	2011-04-18	E10+	9.99	Solve physics-based puzzles with a portal device.	t
15	GAM-006	game	Hollow Knight	2017-02-24	E10+	14.99	Explore a ruined insect kingdom beneath the surface.	t
16	GAM-007	game	Disco Elysium	2019-10-15	M	34.99	Investigate a murder in a city shaped by political history.	t
17	GAM-008	game	Minecraft	2011-11-18	E10+	26.99	Create and explore worlds built from blocks.	t
18	GAM-009	game	Baldur’s Gate 3	2023-08-03	M	59.99	Gather a party and shape a role-playing adventure.	t
\.


--
-- Data for Name: product_detail; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_detail (product_id, director, duration_minutes, studio, platform, developer) FROM stdin;
1	Wes Anderson	99	Fox Searchlight Pictures	\N	\N
2	Denis Villeneuve	116	Paramount Pictures	\N	\N
3	Hayao Miyazaki	125	Studio Ghibli	\N	\N
4	George Miller	120	Warner Bros. Pictures	\N	\N
5	David Fincher	120	Columbia Pictures	\N	\N
6	Barry Jenkins	111	A24	\N	\N
7	Rian Johnson	130	Lionsgate	\N	\N
8	Bong Joon-ho	132	CJ Entertainment	\N	\N
9	Brad Bird	115	Pixar Animation Studios	\N	\N
10	\N	\N	\N	PC / PlayStation / Switch	Supergiant Games
11	\N	\N	\N	PC / PlayStation / Xbox / Switch	ConcernedApe
12	\N	\N	\N	PC / PlayStation / Xbox / Switch	Maddy Makes Games
13	\N	\N	\N	PC / PlayStation / Xbox / Switch	CD Projekt Red
14	\N	\N	\N	PC / PlayStation / Xbox	Valve
15	\N	\N	\N	PC / PlayStation / Xbox / Switch	Team Cherry
16	\N	\N	\N	PC / PlayStation / Xbox / Switch	ZA/UM
17	\N	\N	\N	PC / PlayStation / Xbox / Switch	Mojang Studios
18	\N	\N	\N	PC / PlayStation / Xbox	Larian Studios
\.


--
-- Data for Name: product_genre; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_genre (product_id, genre_id) FROM stdin;
1	5
1	7
2	1
2	2
3	3
3	7
4	4
4	7
5	1
6	1
7	5
7	6
8	1
8	5
9	3
9	4
10	4
10	7
10	8
11	5
11	10
12	7
12	11
13	4
13	7
13	8
13	12
14	5
14	9
15	7
15	11
16	1
16	8
17	7
17	10
18	7
18	8
18	12
\.


--
-- Name: customer_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.customer_customer_id_seq', 15, true);


--
-- Name: customer_order_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.customer_order_order_id_seq', 12, true);


--
-- Name: genre_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.genre_genre_id_seq', 12, true);


--
-- Name: order_item_order_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.order_item_order_item_id_seq', 25, true);


--
-- Name: product_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.product_product_id_seq', 18, true);


--
-- Name: order_item ex_order_items_one_product_per_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT ex_order_items_one_product_per_order EXCLUDE USING gist (order_id WITH =, product_id WITH =);


--
-- Name: customer pk_customer; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT pk_customer PRIMARY KEY (customer_id);


--
-- Name: customer_order pk_customer_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_order
    ADD CONSTRAINT pk_customer_order PRIMARY KEY (order_id);


--
-- Name: genre pk_genre; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT pk_genre PRIMARY KEY (genre_id);


--
-- Name: order_item pk_order_item; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT pk_order_item PRIMARY KEY (order_item_id);


--
-- Name: product pk_product; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT pk_product PRIMARY KEY (product_id);


--
-- Name: product_detail pk_product_detail; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_detail
    ADD CONSTRAINT pk_product_detail PRIMARY KEY (product_id);


--
-- Name: product_genre pk_product_genre; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_genre
    ADD CONSTRAINT pk_product_genre PRIMARY KEY (product_id, genre_id);


--
-- Name: customer uq_customers_email; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT uq_customers_email UNIQUE (email);


--
-- Name: genre uq_genres_name_type; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT uq_genres_name_type UNIQUE (name, applies_to);


--
-- Name: product uq_products_sku; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT uq_products_sku UNIQUE (sku);


--
-- Name: ix_order_items_product; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_order_items_product ON public.order_item USING btree (product_id, order_id);


--
-- Name: ix_orders_customer_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_orders_customer_date ON public.customer_order USING btree (customer_id, ordered_at DESC);


--
-- Name: ix_orders_status_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_orders_status_date ON public.customer_order USING btree (status, ordered_at DESC);


--
-- Name: ix_product_details_studio; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_product_details_studio ON public.product_detail USING btree (studio) WHERE (studio IS NOT NULL);


--
-- Name: ix_product_genres_genre; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_product_genres_genre ON public.product_genre USING btree (genre_id, product_id);


--
-- Name: ix_products_catalog; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_products_catalog ON public.product USING btree (product_type, is_active, release_date DESC);


--
-- Name: ix_products_title_lower; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_products_title_lower ON public.product USING btree (lower((title)::text));


--
-- Name: order_item fk_order_items_order; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES public.customer_order(order_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: order_item fk_order_items_product; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES public.product(product_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: customer_order fk_orders_customer; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_order
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES public.customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: product_detail fk_product_details_product; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_detail
    ADD CONSTRAINT fk_product_details_product FOREIGN KEY (product_id) REFERENCES public.product(product_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: product_genre fk_product_genres_genre; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_genre
    ADD CONSTRAINT fk_product_genres_genre FOREIGN KEY (genre_id) REFERENCES public.genre(genre_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: product_genre fk_product_genres_product; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_genre
    ADD CONSTRAINT fk_product_genres_product FOREIGN KEY (product_id) REFERENCES public.product(product_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict Ryl7tCSFLziUybD8VBepPY0jcOh4gmadfueSwo91QGwzXytFInycaBDg8S8VrA3

