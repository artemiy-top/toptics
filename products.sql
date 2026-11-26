--
-- PostgreSQL database dump
--

\restrict Eyexm5VeLEac29uvh1w6SmCJ7D3JSYSdNoQgs3uKYqUpcMJl2SLB0ddkiMZkXeT

-- Dumped from database version 19.0 (Debian 19.0-2.pgdg13+1)
-- Dumped by pg_dump version 19.0 (Debian 19.0-2.pgdg13+1)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    title character varying NOT NULL,
    order_id integer DEFAULT 0 NOT NULL
);


--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    id integer NOT NULL,
    title character varying NOT NULL,
    image character varying NOT NULL,
    price numeric NOT NULL,
    discount smallint,
    description text,
    kcal integer,
    proteins real,
    fats real,
    carbohydrates real,
    category_id integer,
    new_product boolean DEFAULT false NOT NULL
);


--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.categories (id, title, order_id) FROM stdin;
1	Новинки	0
2	Чикен марафон	0
3	Осеннее меню	0
4	Сэндвичи	0
7	Баскеты	0
8	Бургеры	0
9	Роллы	0
10	Сочная курица	0
12	Кофе и чай	0
13	Холодные Напитки и Милкшейки	0
14	Десерты и Мороженое	0
15	Комбо с игрушкой	0
16	Соусы	0
5	Комбо и Ланчи	0
11	Картофель и Снэки	0
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (id, title, image, price, discount, description, kcal, proteins, fats, carbohydrates, category_id, new_product) FROM stdin;
1	Маэстро Бургер Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b7776150-3fd1-45bf-9a3d-1ba4442d10a0-1793258008288	514	\N	\N	\N	\N	\N	\N	1	f
2	Ростмастер Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b0742b6a-2305-4423-bd84-1c8555be74c9-1793258133595	530	\N	\N	\N	\N	\N	\N	1	f
3	Картофель фри Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/60c84821-800f-4a45-a0d5-2b44eadc20b9-1793258295511	238	\N	\N	\N	\N	\N	\N	1	f
4	Картофельные дольки Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6a737c31-0ddc-45a4-8bcd-ee085e1f108e-1793258316301	235	\N	\N	\N	\N	\N	\N	1	f
5	Чикенбургер с грибной булочкой	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1207b49a-54c8-426e-9d97-a0271fa8f5ba-1794316240324	67	\N	\N	\N	\N	\N	\N	1	f
6	Шеф Баскет с Doritos®️	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/155e60d1-59fb-4d8c-82de-6b1c0194d422-1793196197334	502	\N	\N	\N	\N	\N	\N	1	f
7	Кесадилья с Doritos®️	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/34202b2a-570d-4cd7-a7db-811e19c9e0d1-1793196092805	256	\N	\N	\N	\N	\N	\N	1	f
8	Комбо Мимимишки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8c66bd74-92ed-493a-a623-56ba8dd36d0b-1790157188766	362	\N	\N	\N	\N	\N	\N	1	f
9	Комбо Агент Времени	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8ca588e6-4e53-44dd-96d1-bd0573d8c6be-1793195580524	479	\N	\N	\N	\N	\N	\N	1	f
10	Потрачено комбо	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9dcc366e-ca9d-4253-aa4a-d1aaa3c9f6f8-1794567627821	520	\N	\N	\N	\N	\N	\N	1	f
11	Комбо миссия выполнена	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b582d223-5b3b-4489-80b9-b21de5ac41a9-1794567690598	768	\N	\N	\N	\N	\N	\N	1	f
12	Гигантское комбо №9	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/13c13ad5-37f4-4f30-a276-524f86ace695-1794567873019	2040	\N	\N	\N	\N	\N	\N	1	f
13	2 Брелока Honkai: Star Rail	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/571a5646-ed6f-4f1d-a764-57fc847356d8-1792132017118	169	\N	\N	\N	\N	\N	\N	1	f
14	Шефбургер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8552d134-defd-4cfb-88b2-9530fef42b3d-1793697101099	149	\N	\N	\N	\N	\N	\N	2	f
15	Шефбургер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6a1210a9-a52f-4fcb-8193-4e00e5194a46-1793697135797	149	\N	\N	\N	\N	\N	\N	2	f
16	Шефбургер суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/cd0ae0f4-c3f0-421f-a387-afbe5c76a462-1793697249434	149	\N	\N	\N	\N	\N	\N	2	f
17	Шефролл оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/048261b1-82ab-4c09-a05a-cf3f188f4e89-1793782607472	149	\N	\N	\N	\N	\N	\N	2	f
18	Шефролл острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0380419d-0ad7-4efc-8098-c9b746343a1d-1793701342446	149	\N	\N	\N	\N	\N	\N	2	f
19	Шефролл суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f6e4afbe-345b-4d39-858f-59940e197701-1793701395683	149	\N	\N	\N	\N	\N	\N	2	f
20	Ростмастер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/29a17b36-81fb-4a1f-9584-561539d0dcf6-1793701453552	219	\N	\N	\N	\N	\N	\N	2	f
21	Ростмастер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/3e5faf7f-e6ef-4e64-9681-1b684efc5c3f-1793701610125	219	\N	\N	\N	\N	\N	\N	2	f
22	Ростмастер суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/06536682-3f02-49d6-a3cf-308c19fc8bff-1793701682258	219	\N	\N	\N	\N	\N	\N	2	f
23	Шеф Сэндвич оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/13b74084-0faf-44e8-8cee-f2171aa0f535-1793703051100	403	\N	\N	\N	\N	\N	\N	2	f
24	Шеф Сэндвич суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/86367db4-4462-4699-8e14-dfbca5bbabc2-1793703147477	426	\N	\N	\N	\N	\N	\N	2	f
25	Шеф Сэндвич Лайт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c39b63b7-360a-4735-8f7b-e9b229059d82-1793703178359	314	\N	\N	\N	\N	\N	\N	2	f
26	Дабл чикен оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/71dc0aae-99cc-4eb2-b4c4-af268c9b2919-1793703235536	258	\N	\N	\N	\N	\N	\N	2	f
27	Шеф Сэндвич острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/33c7fbdf-2afc-41ff-9842-e0807754e608-1793703123006	403	\N	\N	\N	\N	\N	\N	2	f
28	Дабл чикен острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/42bd08a7-d5e2-42a0-80d9-1626be7e4f32-1793703364579	258	\N	\N	\N	\N	\N	\N	2	f
29	Дабл Чикен Чиз оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/01ba0e04-1c8e-4762-a040-a570c5bfbeeb-1793703449939	447	\N	\N	\N	\N	\N	\N	2	f
30	Дабл Чикен Чиз острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e15d67a5-38ae-46ca-98e3-4edce2f0ab95-1793703474902	447	\N	\N	\N	\N	\N	\N	2	f
31	Маэстро Бургер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f0bdc246-33b2-40f3-82f7-187baa0b3e55-1793703897772	230	\N	\N	\N	\N	\N	\N	2	f
32	Маэстро Бургер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b78bfc1a-7931-42b6-8a59-fbc7dbb996cd-1793704017318	230	\N	\N	\N	\N	\N	\N	2	f
33	Маэстро Чиз Бургер классический	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/84152b50-fc74-4546-98c1-4ef8b12a59c0-1793704115836	398	\N	\N	\N	\N	\N	\N	2	f
34	Терияки ролл с креветками	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1c803cec-65de-4c80-acd8-e570543c8785-1793704280031	233	\N	\N	\N	\N	\N	\N	2	f
35	Шефролл Де Люкс оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/d2d8b2b7-b583-4c1b-978a-7d3980401eee-1793707897295	207	\N	\N	\N	\N	\N	\N	2	f
36	Шефролл Де Люкс острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/17987cee-d879-446d-9f27-e823b1d55fab-1793707969724	207	\N	\N	\N	\N	\N	\N	2	f
183	Ай-Ролл	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0def5bbf-9519-4476-878d-7840ce8c00c3-1777273929873	69	\N	\N	\N	\N	\N	\N	9	f
37	Мега Ролл оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ae360c5e-1564-40ce-8538-c8e16e7e5030-1793708100488	297	\N	\N	\N	\N	\N	\N	2	f
38	Мега Ролл острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c48bf0af-ebce-47a3-b8c1-d72e473d804e-1776882076484	297	\N	\N	\N	\N	\N	\N	2	f
39	Ростмастер Чиз классический	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e017b433-ed21-4faf-bce5-50bca536e43e-1793710015371	416	\N	\N	\N	\N	\N	\N	2	f
40	Веджи Чиз Ролл классический	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/5737d6f1-1a2b-42c9-b127-dc2bc1953ca7-1793781613477	178	\N	\N	\N	\N	\N	\N	2	f
41	Баскет Картофель фри	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/67829bab-33fa-4a8a-b9a4-5bd5e1dbf6b8-1793781676174	193	\N	\N	\N	\N	\N	\N	2	f
42	Баскет Фри Дуэт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/76ba7d46-662b-4add-9adb-bc2a510f2a15-1793781698611	193	\N	\N	\N	\N	\N	\N	2	f
43	Сырные палочки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/931c211d-a312-4342-bc91-75e2dfdf4f4e-1793781741451	122	\N	\N	\N	\N	\N	\N	2	f
44	Байтсы средние	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2a5c6d5e-cb5f-47f6-af2b-4b0d4b0a2a71-1793781826646	182	\N	\N	\N	\N	\N	\N	2	f
45	Наггетсы 6 шт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/3af9b8ac-0f09-4dc2-bc5e-ff7ecb7cf49f-1793781867721	91	\N	\N	\N	\N	\N	\N	2	f
46	Пирожок с вишней	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/7e83811a-7ca4-462f-a246-37a6d2b69364-1793781919731	69	\N	\N	\N	\N	\N	\N	2	f
47	Кофе Американо средний	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f04f950e-8c28-4659-9336-04cd3f3edc1b-1793781979907	89	\N	\N	\N	\N	\N	\N	2	f
48	Кофе Латте	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/49bf0084-ee58-40a2-8e98-a78a8b59dd23-1793782098409	99	\N	\N	\N	\N	\N	\N	2	f
49	Кофе Капучино	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/680a0c9e-3eb3-4852-819e-db656920b4fa-1793782050286	99	\N	\N	\N	\N	\N	\N	2	f
50	Пара со скидкой: 2 Шефролла Джуниор	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8be0c541-0cd7-471a-b3ed-7886b7a99e6f-1793782159285	256	\N	\N	\N	\N	\N	\N	2	f
51	Пара со скидкой: 2 Шефролла Де Люкс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/7a069168-ffa7-4c10-9570-89371987fbc8-1793782186701	373	\N	\N	\N	\N	\N	\N	2	f
52	Пара со скидкой: 2 Дабл Чикен	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b89adbdd-9b6a-4e0d-a54f-1d6d43b36f06-1793782216400	465	\N	\N	\N	\N	\N	\N	2	f
53	Пунш Облепиха-Морошка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/d66a8bb0-51b0-4379-a7ec-8795dd6649ab-1790022938783	137	\N	\N	\N	\N	\N	\N	3	f
54	Пунш Малина-Ежевика	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/a9659f12-88eb-4908-9970-ee225902d00a-1790595476361	137	\N	\N	\N	\N	\N	\N	3	f
55	Капучино Кленовый Пекан	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/d3c34109-afee-4351-b740-aa0313dd0ba1-1790595380742	182	\N	\N	\N	\N	\N	\N	3	f
56	Латте Кленовый Пекан	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/92abfbf0-42a3-4ea7-ab5f-724fce9de3e0-1790595436565	182	\N	\N	\N	\N	\N	\N	3	f
57	Раф Кленовый Пекан	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0a5c5465-57d2-43d1-8ecb-6e2e2fc63748-1795157722354	217	\N	\N	\N	\N	\N	\N	3	f
58	Донат солёная карамель	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2f94cd5b-b161-4b33-b75e-a4f752e436f9-1790595521335	132	\N	\N	\N	\N	\N	\N	3	f
59	Пирожок Малина-Крем-чиз	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2ebd9cf9-a4e3-493b-bf37-3ec9d447271d-1788105950304	103	\N	\N	\N	\N	\N	\N	3	f
60	Шеф Сэндвич оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2108963f-b6e8-4896-b420-d8ba2015a0a4-1777273718299	504	\N	\N	\N	\N	\N	\N	4	f
61	Шеф Сэндвич острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1fcde8d5-65bd-4e21-97ea-b126054b4bc7-1777273730195	504	\N	\N	\N	\N	\N	\N	4	f
62	Шеф Сэндвич суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/65093b2a-3c35-488d-8202-89bb8a41b405-1780329450522	532	\N	\N	\N	\N	\N	\N	4	f
63	Шеф Сэндвич Лайт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f210a4ea-5c16-4efd-beac-49ddf70682b0-1777273740521	392	\N	\N	\N	\N	\N	\N	4	f
64	Комбо с Шеф Сэндвичем	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/697d3fc9-bc53-411b-999b-59c72fbeb31e-1779796161033	676	\N	\N	\N	\N	\N	\N	4	f
65	Комбо с Шеф Сэндвичем Лайт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/92a7e5e2-c1ff-4152-b152-69dd9247cf1b-1779796189956	605	\N	\N	\N	\N	\N	\N	4	f
66	Комбо с двумя чикен мини-бургерами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/dd6f4bb8-da63-4e40-b8f5-5374ce6b54ce-1793641339003	340	\N	\N	\N	\N	\N	\N	5	f
67	Мини чикен комбо	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e7f0d5fa-e516-405b-8faf-a5446ddad13a-1793262161610	139	\N	\N	\N	\N	\N	\N	5	f
68	Комбо с Дабл Чикен	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ef8e05f0-16ce-4003-af70-30381288fe76-1779796230180	538	\N	\N	\N	\N	\N	\N	5	f
69	Чикен комбо	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0cd58559-7ba5-4096-8300-05afe1bfb34a-1788182743339	179	\N	\N	\N	\N	\N	\N	5	f
70	Потрачено комбо	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9dcc366e-ca9d-4253-aa4a-d1aaa3c9f6f8-1794567627821	520	\N	\N	\N	\N	\N	\N	5	f
71	Комбо миссия выполнена	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b582d223-5b3b-4489-80b9-b21de5ac41a9-1794567690598	768	\N	\N	\N	\N	\N	\N	5	f
72	Гигантское комбо №9	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/13c13ad5-37f4-4f30-a276-524f86ace695-1794567873019	2040	\N	\N	\N	\N	\N	\N	5	f
73	2 Ростмастера Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/567d73f0-da49-4953-89ee-5afe84824437-1793644729477	954	\N	\N	\N	\N	\N	\N	5	f
74	2 Ростмастера Чиз классических	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/faa80783-ba9c-41ba-a4ef-ce5810d5d69d-1780920713165	913	\N	\N	\N	\N	\N	\N	5	f
75	Пара со скидкой: 2 Мега Ролла	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/58c415e4-359b-46fb-ae18-73fdf06c75d1-1781099037495	663	\N	\N	\N	\N	\N	\N	5	f
76	Пара со скидкой: 2 Ростмастера	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0527dbf4-8329-4d3f-bba8-8e2b53fefdd7-1780920252804	563	\N	\N	\N	\N	\N	\N	5	f
77	Пара со скидкой: 2 Маэстро Бургера	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/97d14c6f-9f3b-4f6f-8fb3-500af47d0783-1780912098612	498	\N	\N	\N	\N	\N	\N	5	f
78	Комбо с Шеф Сэндвичем	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/697d3fc9-bc53-411b-999b-59c72fbeb31e-1779796161033	676	\N	\N	\N	\N	\N	\N	5	f
79	Комбо с Шеф Сэндвичем Лайт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/92a7e5e2-c1ff-4152-b152-69dd9247cf1b-1779796189956	605	\N	\N	\N	\N	\N	\N	5	f
80	Комбо с Мега Роллом	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0f4ee7c9-787e-46e6-8235-b5c0e6ec4aea-1780920109682	546	\N	\N	\N	\N	\N	\N	5	f
81	Комбо с Биг Маэстро	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e062b8aa-8df8-4bc3-b320-6892e9a01f40-1780912192979	525	\N	\N	\N	\N	\N	\N	5	f
82	Комбо с Ростмастером	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/3176747f-005e-4f65-8904-432f40ae1721-1780912033320	482	\N	\N	\N	\N	\N	\N	5	f
83	Комбо с Шефроллом	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/21be7374-a9c5-465b-9694-35967b4200d7-1780912169959	442	\N	\N	\N	\N	\N	\N	5	f
84	Комбо Кофе с Шефроллом	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ca4b9160-bb60-4f41-8c91-30886b114893-1759771898333	421	\N	\N	\N	\N	\N	\N	5	f
85	Комбо с Шефбургером	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/86f82168-85b0-4ec1-9892-4902a037843e-1780912135251	392	\N	\N	\N	\N	\N	\N	5	f
86	Комбо с Чизбургером Де Люкс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2da5b5a6-28d5-47d7-b560-9c48c31ed02c-1780912059204	344	\N	\N	\N	\N	\N	\N	5	f
87	Комбо 8 Крыльев	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0716b07e-fe0b-4585-ab9a-0dd796dde1d3-1780920452459	615	\N	\N	\N	\N	\N	\N	5	f
88	Комбо с Креветками	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/faac7bc4-0ae7-4cd1-b8a9-18fdb03f5cd3-1780920284420	562	\N	\N	\N	\N	\N	\N	5	f
89	Комбо 5 Крыльев	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e0add224-0a3f-422e-8092-a253630fb9b9-1780920432191	493	\N	\N	\N	\N	\N	\N	5	f
90	Комбо 5 Стрипсов	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/3752de91-913b-464e-9a74-1f4f5850512b-1780920407582	482	\N	\N	\N	\N	\N	\N	5	f
91	Комбо с Сырными палочками	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c80d450a-a40c-4cc4-a463-2436622000c8-1780920332747	482	\N	\N	\N	\N	\N	\N	5	f
92	Комбо с Байтсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8eb0fc5c-9a4a-4d35-b01c-b09312f8720d-1780920473339	424	\N	\N	\N	\N	\N	\N	5	f
93	Комбо 9 Наггетсов	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/162d5a92-74d6-4a31-bb23-2b6057a47f12-1780920391221	371	\N	\N	\N	\N	\N	\N	5	f
94	Комбо 6 Наггетсов	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/82e2ba9f-2d96-4a63-87c3-39c15a699890-1780920361975	323	\N	\N	\N	\N	\N	\N	5	f
95	Шеф комбо с Наггетсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6509e7d3-a5cb-4f9c-8930-ac0d87702da6-1780920503042	590	\N	\N	\N	\N	\N	\N	5	f
96	Шеф комбо со Стрипсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e94c321f-0fb7-45c3-8017-38a0a516d590-1793645084786	590	\N	\N	\N	\N	\N	\N	5	f
97	Чикен Микс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/16ad8671-620b-4f7a-bdb4-97656424a5ec-1780920665929	1168	\N	\N	\N	\N	\N	\N	5	f
98	Большой Чикен Микс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/86983863-29cd-4103-be11-016d39ecd3a2-1780920686032	1359	\N	\N	\N	\N	\N	\N	5	f
99	Комбо с десертом	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/91a9b6e0-ae45-467b-896d-b71112882a7a-1780920206917	367	\N	\N	\N	\N	\N	\N	5	f
100	Комбо Кофе с Чикенбургером	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/5e5e48c3-b4ca-44c3-8628-db4aaadc7902-1780912011565	179	\N	\N	\N	\N	\N	\N	5	f
101	ЛанчБаскет 5 за 450	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/61f49be0-112b-4686-8e9e-9860184c1ee7-1780911749921	450	\N	\N	\N	\N	\N	\N	5	f
102	ЛанчБаскет 5 за 400	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ae001446-769c-4a49-a1d4-431cd4852447-1780911737723	400	\N	\N	\N	\N	\N	\N	5	f
103	ЛанчБаскет 5 за 350	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/141c4dd7-467d-457a-bdd0-9bf42d06d2e8-1780911701447	350	\N	\N	\N	\N	\N	\N	5	f
104	ЛанчБаскет 5 за 300	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2e9eb4ca-def3-45a0-a1b9-db117adeb3d2-1780911640938	300	\N	\N	\N	\N	\N	\N	5	f
105	ЛанчБаскет 5 за 250	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/66ec8314-2a3a-4631-959e-4ed0febcd397-1780911625767	250	\N	\N	\N	\N	\N	\N	5	f
106	3 соуса по цене 2-х	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/50b0975c-910c-4c1c-9d06-88b3013dd887-1775051827788	112	\N	\N	\N	\N	\N	\N	5	f
107	Пара со скидкой: 2 Молочных Шейка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1517b48b-e2e4-4623-a04d-fe44621a2e5c-1775061961198	286	\N	\N	\N	\N	\N	\N	5	f
108	Мороженое Дуэт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9235edab-b00d-46f8-acca-c5168b669c1d-1781537690847	275	\N	\N	\N	\N	\N	\N	5	f
109	Айс Микс Дуэт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c5eb7c8a-5e91-41dc-894f-1ee48123e1b6-1781537581754	262	\N	\N	\N	\N	\N	\N	5	f
110	Кофе Дуэт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/eeffbb76-34cb-408e-904d-6a8ad72b3584-1780911914390	223	\N	\N	\N	\N	\N	\N	5	f
111	Кофе с пирожком	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/36d7ae0d-0fb0-404f-b4fa-db5db3a5ed6a-1780920233530	131	\N	\N	\N	\N	\N	\N	5	f
112	2 Пирожка Малина-Крем-Чиз	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e16c1796-38d2-47ad-9de7-d894a1e6c82d-1793195551928	185	\N	\N	\N	\N	\N	\N	5	f
113	Баскет Года 11 Крылышек + 11 Наггетсов	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ae16417d-7b1a-402f-9b31-fbbb26acfac9-1793195518495	1184	\N	\N	\N	\N	\N	\N	7	f
114	Баскет Года Домашний	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b54a58c0-b246-49d1-b395-d26fb4d07472-1793195504152	1490	\N	\N	\N	\N	\N	\N	7	f
115	Баскет Года L 24 Острых крылышка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c577e20f-8246-4096-9fde-a4ea97ed8659-1794469234164	1411	\N	\N	\N	\N	\N	\N	7	f
116	Баскет Года M 18 Острых крылышек	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/96d81b8d-af0f-4326-ba61-b02283d58c25-1794469073081	1257	\N	\N	\N	\N	\N	\N	7	f
117	Баскет Года S 12 Острых крылышек	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2a27fe87-d6df-42e4-9e9e-eb18d787b7e0-1794468636321	1060	\N	\N	\N	\N	\N	\N	7	f
118	Баскет Года Дуэт Оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/aa03673c-977c-46f8-8052-eb5e551938a2-1793195418888	1118	\N	\N	\N	\N	\N	\N	7	f
119	Шеф Баскет с Doritos®️	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/155e60d1-59fb-4d8c-82de-6b1c0194d422-1793196197334	502	\N	\N	\N	\N	\N	\N	7	f
120	Баскет 11 Крылышек + 11 Наггетсов	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ae8100be-3919-4cf8-a3f5-25b4c5701be2-1777276593452	734	\N	\N	\N	\N	\N	\N	7	f
121	Домашний Баскет	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8315ec10-b3bc-48e8-94ff-20c7d3886d03-1780326505411	1040	\N	\N	\N	\N	\N	\N	7	f
122	Баскет L 24 Острых крылышка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/85763b0e-5294-4e3f-a0e0-81a1b3540ba1-1777276425583	961	\N	\N	\N	\N	\N	\N	7	f
123	Баскет М 18 Острых крылышек	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/663ddc00-9177-45a7-ab40-453eaa5bcdb3-1777276409035	807	\N	\N	\N	\N	\N	\N	7	f
124	Баскет S 12 Острых крылышек	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9982f459-3e52-467a-bf0a-9b27e372ce40-1780326457669	610	\N	\N	\N	\N	\N	\N	7	f
125	Баскет Дуэт Оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/4c9537d0-3932-4cad-b22a-481e0f5d49b7-1777276465240	668	\N	\N	\N	\N	\N	\N	7	f
126	Шеф Баскет оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/7de58ac0-184d-447e-8abc-a98ea1b2acca-1788380093338	356	\N	\N	\N	\N	\N	\N	7	f
127	Шеф Баскет с наггетсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/501b8686-7248-4f85-88d0-d8120a47a27d-1777276363735	356	\N	\N	\N	\N	\N	\N	7	f
128	Шеф комбо с Наггетсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6509e7d3-a5cb-4f9c-8930-ac0d87702da6-1780920503042	590	\N	\N	\N	\N	\N	\N	7	f
129	Шеф комбо со Стрипсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e94c321f-0fb7-45c3-8017-38a0a516d590-1793645084786	590	\N	\N	\N	\N	\N	\N	7	f
130	Чикен Микс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/16ad8671-620b-4f7a-bdb4-97656424a5ec-1780920665929	1168	\N	\N	\N	\N	\N	\N	7	f
131	Большой Чикен Микс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/86983863-29cd-4103-be11-016d39ecd3a2-1780920686032	1359	\N	\N	\N	\N	\N	\N	7	f
132	Мой Баскет с оригинальными ножками	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/86dbd5f7-e6bb-4b9b-8fe5-1fcc1879c304-1777276603674	222	\N	\N	\N	\N	\N	\N	7	f
133	Мой Баскет со стрипсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ebd01ea5-cbd9-4fbd-9445-a4b409db7f94-1777276632848	222	\N	\N	\N	\N	\N	\N	7	f
134	Мой Баскет со стрипсами острыми	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/55a34994-919a-4fc1-b4eb-a65b88cd91d1-1777276620757	222	\N	\N	\N	\N	\N	\N	7	f
135	Мой Баскет с байтсами	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/eda66036-44d2-48e5-a651-4565bda1eece-1777276656326	222	\N	\N	\N	\N	\N	\N	7	f
136	Мой Баскет с крылышками	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/64254922-db8d-4d1f-99c4-e02c35072e20-1777276644727	222	\N	\N	\N	\N	\N	\N	7	f
137	Маэстро Бургер Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b7776150-3fd1-45bf-9a3d-1ba4442d10a0-1793258008288	514	\N	\N	\N	\N	\N	\N	8	f
138	Маэстро Веджи Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/dde5ef34-6a6d-45ff-9a1c-ce0a6744707e-1793258098336	355	\N	\N	\N	\N	\N	\N	8	f
139	Чикен мини-бургер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9fb3b255-7744-4408-aef8-4c44230e2a72-1793641859563	66	\N	\N	\N	\N	\N	\N	8	f
140	Чикенбургер с грибной булочкой	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1207b49a-54c8-426e-9d97-a0271fa8f5ba-1794316240324	67	\N	\N	\N	\N	\N	\N	8	f
141	Бургер с грибной булочкой	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/935d0fca-67d9-4a82-b0cf-6abc7fc1eddd-1789734523249	279	\N	\N	\N	\N	\N	\N	8	f
142	Дабл Чикен Чиз оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ace231cf-5a00-47aa-93c2-0dfdf85d841d-1786607333063	559	\N	\N	\N	\N	\N	\N	8	f
143	Дабл Чикен Чиз острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b4fd1635-f2ed-4bcb-8c92-909cc637355a-1786607326184	559	\N	\N	\N	\N	\N	\N	8	f
144	Маэстро Чиз Бургер классический	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1b1ac029-52f9-4716-ab0e-22eb21d8230c-1777273652273	498	\N	\N	\N	\N	\N	\N	8	f
145	Биг Маэстро Бургер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f4479154-7487-45ec-b348-6ba9ef638799-1777273559064	371	\N	\N	\N	\N	\N	\N	8	f
146	Биг Маэстро Бургер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ca875c03-3a24-4574-8354-5c5e974f1c09-1777273571970	371	\N	\N	\N	\N	\N	\N	8	f
147	Биг Маэстро Бургер суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/063b279f-01b5-4020-8481-0b673d694cb8-1780340946243	396	\N	\N	\N	\N	\N	\N	8	f
148	Дабл Чикен оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b79d505e-6b2b-4109-a03e-a1aec9d76778-1777273585241	323	\N	\N	\N	\N	\N	\N	8	f
149	Дабл Чикен острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b6710f00-4a20-45e3-98dd-78d86b7a692b-1777273597820	323	\N	\N	\N	\N	\N	\N	8	f
150	Маэстро Веджи Бургер классический	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b25375d6-a52b-40bd-94ab-9f99351e6951-1777273689747	343	\N	\N	\N	\N	\N	\N	8	f
151	Маэстро Бургер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ca9bed1a-982b-4af1-b31b-c0c05f138c99-1777273479909	270	\N	\N	\N	\N	\N	\N	8	f
152	Маэстро Бургер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9aae79fd-7246-40a5-8567-c8f6e7b60c76-1777273494460	270	\N	\N	\N	\N	\N	\N	8	f
153	Шеф Чизбургер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/afb31a9a-f5b4-495e-829b-2dba6eb229cd-1793649049892	272	\N	\N	\N	\N	\N	\N	8	f
154	Шеф Чизбургер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/377aac2c-9664-4a45-9d5e-90139964a382-1777273769832	272	\N	\N	\N	\N	\N	\N	8	f
155	Шефбургер Де Люкс оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/acaa852e-2548-4734-9137-0cd45a7df818-1777273303868	222	\N	\N	\N	\N	\N	\N	8	f
156	Шефбургер Де Люкс острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b9fc1a5e-a4fa-4182-ab7a-4b18ed1fec58-1777273318013	222	\N	\N	\N	\N	\N	\N	8	f
157	Шефбургер Де Люкс суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ce536956-53b2-455e-a1ed-8d5bce35465d-1780341048812	249	\N	\N	\N	\N	\N	\N	8	f
158	Шефбургер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ac8786b5-a45f-443f-974e-8d4c0a9dd09e-1780301544445	202	\N	\N	\N	\N	\N	\N	8	f
159	Шефбургер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/18761350-7d20-4440-a809-48d350cce1fa-1777273290296	202	\N	\N	\N	\N	\N	\N	8	f
160	Шефбургер суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8791f12c-bb75-4e55-9a83-fe49c2d48867-1780341011750	227	\N	\N	\N	\N	\N	\N	8	f
161	Шефбургер Джуниор оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/24adad9a-9bb9-4dfa-bac6-dd000a847be2-1777273245559	146	\N	\N	\N	\N	\N	\N	8	f
162	Шефбургер Джуниор острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f90dbe98-75a3-4211-b554-c9c04f149997-1777273264847	146	\N	\N	\N	\N	\N	\N	8	f
163	Чизбургер де люкс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/7aabc7b1-12c6-48ff-8dd6-d114193ecb12-1777273226131	141	\N	\N	\N	\N	\N	\N	8	f
164	Чизбургер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/95a93757-9037-4300-b114-d7fb87cdc3fe-1777273210472	90	\N	\N	\N	\N	\N	\N	8	f
165	Чикенбургер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0488efe6-b491-4671-a512-fde560e64c3d-1777273200158	75	\N	\N	\N	\N	\N	\N	8	f
166	Кесадилья с Doritos®️	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/34202b2a-570d-4cd7-a7db-811e19c9e0d1-1793196092805	256	\N	\N	\N	\N	\N	\N	9	f
167	Ростмастер Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b0742b6a-2305-4423-bd84-1c8555be74c9-1793258133595	530	\N	\N	\N	\N	\N	\N	9	f
168	Веджи Ролл Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/51ff72c9-ad51-4275-af9d-bf0f757143ee-1793258206341	227	\N	\N	\N	\N	\N	\N	9	f
169	Ростмастер Чиз классический	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/257c5c7a-f6c5-4fc9-aeeb-ac6e99f1f32b-1777274296036	520	\N	\N	\N	\N	\N	\N	9	f
170	Мега Ролл Оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/73dfe648-13c4-4bdb-b34d-a7669c6d696f-1777274224647	371	\N	\N	\N	\N	\N	\N	9	f
171	Мега Ролл острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f571e7ec-1b4d-4cde-b263-9d76c8cd25b1-1777274236414	371	\N	\N	\N	\N	\N	\N	9	f
172	Ростмастер оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/991dd7b2-99c8-43e5-91db-1b4f5701dafe-1779266116243	302	\N	\N	\N	\N	\N	\N	9	f
173	Ростмастер острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/847b90bf-bcf0-41ff-b34e-3ac5f1724e0d-1779266176119	302	\N	\N	\N	\N	\N	\N	9	f
174	Ростмастер суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/136b8304-6dfd-4ab9-aa5d-23ad2aaac525-1780340907625	324	\N	\N	\N	\N	\N	\N	9	f
175	Терияки Ролл с креветками	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/4ff46c34-dfa7-46ca-abb7-fd6008cab32c-1777274282743	291	\N	\N	\N	\N	\N	\N	9	f
176	Веджи Чиз Ролл классический	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2ce81f44-af49-4f62-8707-6374a45d3db1-1777274346580	222	\N	\N	\N	\N	\N	\N	9	f
177	Шефролл Де Люкс оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2510e87c-01ce-4b21-a749-c7cec4bbdb8b-1777274015874	259	\N	\N	\N	\N	\N	\N	9	f
178	Шефролл Де Люкс острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c35acb3a-14ec-4bea-8150-25026c595592-1777274073099	259	\N	\N	\N	\N	\N	\N	9	f
179	Шефролл оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0da4cec8-8f3d-4f5e-b913-55581ab845bd-1777273980065	227	\N	\N	\N	\N	\N	\N	9	f
180	Шефролл острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/787f1cd4-ff78-4a7d-9f9e-96bbd5cfa7e7-1777273994302	227	\N	\N	\N	\N	\N	\N	9	f
181	Шефролл суперострый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/77a3d60e-2b06-40d2-83e1-875d57115d4c-1780341079543	249	\N	\N	\N	\N	\N	\N	9	f
182	Шефролл Джуниор	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/cc4b030e-30a4-4727-b75f-ccb54936e05a-1777273951038	142	\N	\N	\N	\N	\N	\N	9	f
184	Дабл Чикен Чиз оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ace231cf-5a00-47aa-93c2-0dfdf85d841d-1786607333063	559	\N	\N	\N	\N	\N	\N	10	f
185	Дабл Чикен Чиз острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b4fd1635-f2ed-4bcb-8c92-909cc637355a-1786607326184	559	\N	\N	\N	\N	\N	\N	10	f
186	Дабл Чикен оригинальный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b79d505e-6b2b-4109-a03e-a1aec9d76778-1777273585241	323	\N	\N	\N	\N	\N	\N	10	f
187	Дабл Чикен острый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b6710f00-4a20-45e3-98dd-78d86b7a692b-1777273597820	323	\N	\N	\N	\N	\N	\N	10	f
188	Терияки Байтсы	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ab053851-c357-4455-bd7c-892173033ae6-1777276183067	227	\N	\N	\N	\N	\N	\N	10	f
189	Острые Крылышки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b596e960-ea77-4541-81e4-e68602973993-1777275912955	204	\N	\N	\N	\N	\N	\N	10	f
190	Стрипсы Оригинальные	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/fe3d8c44-f327-468e-b97b-53a37fa9ed41-1777276085827	181	\N	\N	\N	\N	\N	\N	10	f
191	Стрипсы Острые	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b2e922f1-a278-40e0-aa0f-14313ad71ad3-1777276098489	181	\N	\N	\N	\N	\N	\N	10	f
192	Байтсы	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e369fd98-70c5-4ae9-a265-e2fb4164458f-1777276010481	169	\N	\N	\N	\N	\N	\N	10	f
193	Наггетс Бокс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c713fa1f-8229-499d-b888-de386ad834ea-1777276915852	140	\N	\N	\N	\N	\N	\N	10	f
194	Ножки Оригинальные	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/47812b79-ab7c-44ed-a74e-971f3c6fe57a-1777275885000	116	\N	\N	\N	\N	\N	\N	10	f
195	Наггетсы	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e350161d-4fb3-4efe-a027-8a5341283fdc-1777275975439	60	\N	\N	\N	\N	\N	\N	10	f
196	Картофель фри Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/60c84821-800f-4a45-a0d5-2b44eadc20b9-1793258295511	238	\N	\N	\N	\N	\N	\N	11	f
197	Картофельные дольки Чиз Чеддер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6a737c31-0ddc-45a4-8bcd-ee085e1f108e-1793258316301	235	\N	\N	\N	\N	\N	\N	11	f
198	Сырные палочки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/5c332ae3-ece5-451c-be34-d0f5cb44e3c3-1777281994399	153	\N	\N	\N	\N	\N	\N	11	f
199	Креветки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/de9f9746-4ffb-40c2-8334-0b7c64b73c74-1777281873400	205	\N	\N	\N	\N	\N	\N	11	f
200	Баскет Фри Дуэт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/af6ed625-6c26-4903-a115-b59751e2fbaa-1777281962909	227	\N	\N	\N	\N	\N	\N	11	f
201	Пати Бокс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/dee189b6-51a7-4fde-8f92-0ed7cf464f28-1777276937953	185	\N	\N	\N	\N	\N	\N	11	f
202	Картофель фри	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0322a20e-47f9-4988-ba9d-69d2e71cfc6c-1777281913085	87	\N	\N	\N	\N	\N	\N	11	f
203	Картофель по-деревенски	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6c970e37-35f0-4b3e-a37d-74755cb3b2e0-1777281948399	94	\N	\N	\N	\N	\N	\N	11	f
204	Пунш Малина-Ежевика	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/a9659f12-88eb-4908-9970-ee225902d00a-1790595476361	137	\N	\N	\N	\N	\N	\N	12	f
205	Пунш Облепиха-Морошка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/d66a8bb0-51b0-4379-a7ec-8795dd6649ab-1790022938783	137	\N	\N	\N	\N	\N	\N	12	f
206	Раф Кленовый Пекан	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0a5c5465-57d2-43d1-8ecb-6e2e2fc63748-1795157722354	217	\N	\N	\N	\N	\N	\N	12	f
207	Капучино Кленовый Пекан	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/d3c34109-afee-4351-b740-aa0313dd0ba1-1790595380742	182	\N	\N	\N	\N	\N	\N	12	f
208	Латте Кленовый Пекан	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/92abfbf0-42a3-4ea7-ab5f-724fce9de3e0-1790595436565	182	\N	\N	\N	\N	\N	\N	12	f
209	Айс кофе халва	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/253b4469-54d5-4747-8a17-760df87cb193-1776156360648	182	\N	\N	\N	\N	\N	\N	12	f
210	Кофе Глясе	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/030a6198-6498-4674-92f3-0ffe788f56e3-1775062486640	153	\N	\N	\N	\N	\N	\N	12	f
211	Кофе Капучино Халва	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/190f6a64-e80d-4f7e-9a65-48955d836c8b-1775062872685	182	\N	\N	\N	\N	\N	\N	12	f
212	Кофе Латте Халва	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e45c4d1d-1f00-4c29-a54b-ec61639a8881-1775062850302	182	\N	\N	\N	\N	\N	\N	12	f
213	Раф Халва	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/f58c7a0d-ff32-434e-9b6a-69cc8ef08018-1775062908050	217	\N	\N	\N	\N	\N	\N	12	f
214	Кофе Капучино	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1e473e73-f638-4f22-99a6-f5c2f00c8d71-1775062745553	89	\N	\N	\N	\N	\N	\N	12	f
215	Кофе Латте	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8d29cb85-f536-4f2f-8ac5-b10ff3aee7d3-1775062799407	89	\N	\N	\N	\N	\N	\N	12	f
216	Кофе Двойной Эспрессо	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6ea63fd5-dbea-401f-8b46-c4afc136c4e4-1775062641033	97	\N	\N	\N	\N	\N	\N	12	f
217	Кофе Американо	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2e699e5a-0915-48db-beff-a889a44180f5-1775062684491	81	\N	\N	\N	\N	\N	\N	12	f
218	Чай Черный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c6ea55c7-3ada-46c4-8a5c-eddb881c9a3c-1775062977106	102	\N	\N	\N	\N	\N	\N	12	f
219	Чай Зеленый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/ae02287a-b92e-4d2d-afa8-1066423a78e3-1775062949961	102	\N	\N	\N	\N	\N	\N	12	f
220	Бабл Лимонад Малина-Ежевика	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/35b6fd9d-ebaf-4c6f-ade1-806c96b7af9d-1790595493158	253	\N	\N	\N	\N	\N	\N	13	f
221	Бабл Лимонад Облепиха-Морошка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8e3c7bfa-d282-42cb-8714-505da7db32eb-1788184524340	253	\N	\N	\N	\N	\N	\N	13	f
222	Бабл Лимонад Цитрус-Маракуйя	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/17751922-d580-46a0-ab60-c3bae4e6ae31-1776156096443	254	\N	\N	\N	\N	\N	\N	13	f
223	Лимонад Цитрус-Маракуйя c Фрустайл	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c8445a64-5f72-43a9-a834-9d620c9a61f0-1780592011583	143	\N	\N	\N	\N	\N	\N	13	f
224	Бабл Ти Lipton Зеленый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/d27d4232-d6e0-4ab0-b324-f4445bc29634-1775117660904	248	\N	\N	\N	\N	\N	\N	13	f
225	Бабл Ти Лимон	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c4a7483a-6df6-4e39-b9d9-62456d295e93-1775117675670	248	\N	\N	\N	\N	\N	\N	13	f
226	Чай Lipton Зеленый 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/71a14d83-7548-4425-b367-a82627f79459-1775063160353	165	\N	\N	\N	\N	\N	\N	13	f
227	Чай Lipton Лимон 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6ded4208-adaf-43a4-b27d-d15d1d1909c6-1775063173778	165	\N	\N	\N	\N	\N	\N	13	f
228	Эвервесс Кола 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/784c2ab6-152b-4e56-a06a-e0d47555035f-1775063269392	153	\N	\N	\N	\N	\N	\N	13	f
229	Чай Lipton Зеленый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9310892a-e5b7-43ee-8942-6167f9e53c2f-1775063024629	113	\N	\N	\N	\N	\N	\N	13	f
230	Чай Lipton Лимон	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/3b2d251f-2d43-4a35-831c-2528162c6178-1775063073801	113	\N	\N	\N	\N	\N	\N	13	f
231	Эвервесс Кола Без Сахара	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/cdb52022-ba29-4084-99ce-715ea045530f-1779797727742	113	\N	\N	\N	\N	\N	\N	13	f
232	Эвервесс Кола Вишня	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/89eff62b-afce-4390-9198-613051a34d02-1779796476120	113	\N	\N	\N	\N	\N	\N	13	f
233	Эвервесс Кола	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/7c6c4a82-74c3-4356-920a-a3bd90e8fbfd-1779797807087	113	\N	\N	\N	\N	\N	\N	13	f
234	Фрустайл Лимон-Лайм	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b0374abc-8e6c-4488-ab9a-a3de8a662e40-1775063495884	113	\N	\N	\N	\N	\N	\N	13	f
235	Фрустайл Апельсин	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/be1be902-11e3-46d8-b56f-6a6dadf02a1c-1775063446664	113	\N	\N	\N	\N	\N	\N	13	f
236	Аква Минерале Актив Цитрус 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/23a03fcd-7a87-4691-8ce3-5fa4a35d45dd-1775063606597	142	\N	\N	\N	\N	\N	\N	13	f
237	Аква Минерале без газа 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/fd903773-4d0f-4258-82d8-e5a71e59e602-1775063567329	142	\N	\N	\N	\N	\N	\N	13	f
238	Аква Минерале с газом 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/37287c6c-2fb0-4268-b880-cfb1ae216613-1775063554645	142	\N	\N	\N	\N	\N	\N	13	f
239	Сок J7 яблочный 0,2 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/04896616-2c53-45d9-88cd-bc4b34e90247-1775063634956	102	\N	\N	\N	\N	\N	\N	13	f
240	Пара со скидкой: 2 Молочных Шейка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/1517b48b-e2e4-4623-a04d-fe44621a2e5c-1775061961198	286	\N	\N	\N	\N	\N	\N	13	f
241	Милкшейк Ваниль	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6816fbee-4716-4814-938c-f4e2e420112d-1779875704151	115	\N	\N	\N	\N	\N	\N	13	f
242	Милкшейк Клубника	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/53d2fa3c-632f-43f2-a612-c642cae00f6c-1779875847942	115	\N	\N	\N	\N	\N	\N	13	f
243	2 Пирожка Малина-Крем-Чиз	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e16c1796-38d2-47ad-9de7-d894a1e6c82d-1793195551928	185	\N	\N	\N	\N	\N	\N	14	f
244	Чизкейк с солёной карамелью	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c2132a89-368d-45dd-8c28-53de70fc3351-1777274573531	284	\N	\N	\N	\N	\N	\N	14	f
245	Маффин со сгущёнкой	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/291cb9f5-1edc-4807-85fd-86fbf5b24414-1777274593279	139	\N	\N	\N	\N	\N	\N	14	f
246	Донат солёная карамель	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2f94cd5b-b161-4b33-b75e-a4f752e436f9-1790595521335	132	\N	\N	\N	\N	\N	\N	14	f
247	Донат ваниль в шоколаде	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/87c68b0c-16f7-4e4b-8cf0-2510c42390ec-1777274582847	132	\N	\N	\N	\N	\N	\N	14	f
248	Донат Клубничный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/717ae14e-a3ca-4081-8314-dc64ec64d5d9-1777274540307	132	\N	\N	\N	\N	\N	\N	14	f
249	Мини-тарт карамельно-арахисовый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/cd2494de-31c0-4501-87a0-c7a568e66e40-1777274550616	145	\N	\N	\N	\N	\N	\N	14	f
250	Пирожок Малина-Крем-чиз	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/2ebd9cf9-a4e3-493b-bf37-3ec9d447271d-1788105950304	103	\N	\N	\N	\N	\N	\N	14	f
251	Пирожок с вишней	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/62ce08ac-9fb8-48d5-a812-f677a51386c0-1777274529948	86	\N	\N	\N	\N	\N	\N	14	f
252	Мороженое Ягоды Вишни	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/271f36db-dad4-41c7-8050-8e8db91c08d6-1781537537828	168	\N	\N	\N	\N	\N	\N	14	f
253	Мороженое Дуэт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9235edab-b00d-46f8-acca-c5168b669c1d-1781537690847	275	\N	\N	\N	\N	\N	\N	14	f
254	Айс Микс Дуэт	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c5eb7c8a-5e91-41dc-894f-1ee48123e1b6-1781537581754	262	\N	\N	\N	\N	\N	\N	14	f
255	Айс Микс Карамель	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/7da14b8d-f647-440c-869d-3f8111c5466b-1781537091233	154	\N	\N	\N	\N	\N	\N	14	f
256	Айс Микс Клубника	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b3e1f85e-8607-410f-bd70-14d391e7cccb-1781537074999	154	\N	\N	\N	\N	\N	\N	14	f
257	Айс Микс Шоколад	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6540ed36-2284-4123-8141-0bd18db5003c-1781537083756	154	\N	\N	\N	\N	\N	\N	14	f
258	Мороженое Карамельное	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c32892f6-457a-46ec-b93c-e3f8092b9a0c-1780047279643	115	\N	\N	\N	\N	\N	\N	14	f
259	Мороженое Шоколадное	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/51e38721-7679-4dd4-8e37-b2137d52d508-1780047274666	115	\N	\N	\N	\N	\N	\N	14	f
260	Мороженое Клубничное	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/79848077-a85f-4533-821a-fefadc72a38f-1780047261950	115	\N	\N	\N	\N	\N	\N	14	f
261	Мороженое Рожок	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b0b07a85-3abb-4e31-89f1-546fd8ce112d-1777274641292	57	\N	\N	\N	\N	\N	\N	14	f
262	Комбо Агент Времени	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8ca588e6-4e53-44dd-96d1-bd0573d8c6be-1793195580524	479	\N	\N	\N	\N	\N	\N	15	f
263	Комбо Мимимишки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/8c66bd74-92ed-493a-a623-56ba8dd36d0b-1790157188766	362	\N	\N	\N	\N	\N	\N	15	f
264	Игрушка Мимимишка	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/71678f98-f36a-4136-ade4-21c7fc3a1c94-1794555041052	145	\N	\N	\N	\N	\N	\N	15	f
265	Чизбургер	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/95a93757-9037-4300-b114-d7fb87cdc3fe-1777273210472	90	\N	\N	\N	\N	\N	\N	15	f
266	Чизбургер де люкс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/7aabc7b1-12c6-48ff-8dd6-d114193ecb12-1777273226131	141	\N	\N	\N	\N	\N	\N	15	f
267	Шефролл Джуниор	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/cc4b030e-30a4-4727-b75f-ccb54936e05a-1777273951038	142	\N	\N	\N	\N	\N	\N	15	f
268	Наггетсы	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e350161d-4fb3-4efe-a027-8a5341283fdc-1777275975439	60	\N	\N	\N	\N	\N	\N	15	f
269	Наггетс Бокс	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c713fa1f-8229-499d-b888-de386ad834ea-1777276915852	140	\N	\N	\N	\N	\N	\N	15	f
270	Картофель фри	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0322a20e-47f9-4988-ba9d-69d2e71cfc6c-1777281913085	87	\N	\N	\N	\N	\N	\N	15	f
271	Картофель по-деревенски	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6c970e37-35f0-4b3e-a37d-74755cb3b2e0-1777281948399	94	\N	\N	\N	\N	\N	\N	15	f
272	Сырные палочки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/5c332ae3-ece5-451c-be34-d0f5cb44e3c3-1777281994399	153	\N	\N	\N	\N	\N	\N	15	f
273	Донат Клубничный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/717ae14e-a3ca-4081-8314-dc64ec64d5d9-1777274540307	132	\N	\N	\N	\N	\N	\N	15	f
274	Мороженое Рожок	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/b0b07a85-3abb-4e31-89f1-546fd8ce112d-1777274641292	57	\N	\N	\N	\N	\N	\N	15	f
275	Милкшейк Ваниль	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/6816fbee-4716-4814-938c-f4e2e420112d-1779875704151	115	\N	\N	\N	\N	\N	\N	15	f
276	Милкшейк Клубника	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/53d2fa3c-632f-43f2-a612-c642cae00f6c-1779875847942	115	\N	\N	\N	\N	\N	\N	15	f
277	Чай Lipton Лимон	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/3b2d251f-2d43-4a35-831c-2528162c6178-1775063073801	113	\N	\N	\N	\N	\N	\N	15	f
278	Чай Lipton Зеленый	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/9310892a-e5b7-43ee-8942-6167f9e53c2f-1775063024629	113	\N	\N	\N	\N	\N	\N	15	f
279	Сок J7 яблочный 0,2 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/04896616-2c53-45d9-88cd-bc4b34e90247-1775063634956	102	\N	\N	\N	\N	\N	\N	15	f
280	Аква Минерале без газа 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/fd903773-4d0f-4258-82d8-e5a71e59e602-1775063567329	142	\N	\N	\N	\N	\N	\N	15	f
281	Аква Минерале с газом 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/37287c6c-2fb0-4268-b880-cfb1ae216613-1775063554645	142	\N	\N	\N	\N	\N	\N	15	f
282	Аква Минерале Актив Цитрус 0,5 л	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/23a03fcd-7a87-4691-8ce3-5fa4a35d45dd-1775063606597	142	\N	\N	\N	\N	\N	\N	15	f
283	3 соуса по цене 2-х	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/50b0975c-910c-4c1c-9d06-88b3013dd887-1775051827788	112	\N	\N	\N	\N	\N	\N	16	f
284	Соус Сырный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/be33fa70-6f39-4c90-be75-746921a4be69-1775052046191	56	\N	\N	\N	\N	\N	\N	16	f
285	Соус Кисло-Сладкий Чили	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e1c6b0c9-d992-40b4-83db-ce05a543d2d5-1775052071457	56	\N	\N	\N	\N	\N	\N	16	f
286	Соус Барбекю	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/e0981456-14ba-42b9-ad13-e2f96ed4ec65-1775052115393	56	\N	\N	\N	\N	\N	\N	16	f
287	Соус Чесночный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/c78d7f30-9f36-46c3-a374-357e9e3d74f1-1775052012341	56	\N	\N	\N	\N	\N	\N	16	f
288	Соус Терияки	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/0c122a1c-507f-4c27-bc25-c24fe5d07d6b-1775051999432	56	\N	\N	\N	\N	\N	\N	16	f
289	Кетчуп Томатный	https://s82079.cdn.ngenix.net/imo/transform/profile=web0desktop0product/4274f922-468b-4682-8346-8c810f43cb11-1775052143694	56	\N	\N	\N	\N	\N	\N	16	f
\.


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categories_id_seq', 16, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.products_id_seq', 289, true);


--
-- Name: categories categories_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pk PRIMARY KEY (id);


--
-- Name: products products_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pk PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict Eyexm5VeLEac29uvh1w6SmCJ7D3JSYSdNoQgs3uKYqUpcMJl2SLB0ddkiMZkXeT

