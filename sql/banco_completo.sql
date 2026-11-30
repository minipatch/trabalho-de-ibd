--
-- PostgreSQL database dump
--

\restrict 1BQXLR57tDlRKIJ36LHUykfREycJ2Ucfbc9rzzESdkLQ6KwJ7A2jcTgKQWfC4Cd

-- Dumped from database version 18.6 (Ubuntu 18.6-0ubuntu0.26.04.1)
-- Dumped by pg_dump version 18.6 (Ubuntu 18.6-0ubuntu0.26.04.1)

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
-- Name: categoria; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categoria (
    idcategoria integer NOT NULL,
    nomeca character varying(100) NOT NULL,
    "descrição" character varying(100) NOT NULL
);


--
-- Name: cliente; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cliente (
    idcliente integer NOT NULL,
    nome character varying(100) NOT NULL,
    email character varying(100) NOT NULL
);


--
-- Name: contem; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contem (
    idprodutocon integer NOT NULL,
    idpedidocon integer NOT NULL,
    quantidade integer NOT NULL
);


--
-- Name: pedido; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pedido (
    idpedido integer NOT NULL,
    datapedido date NOT NULL,
    status character varying(11) NOT NULL,
    idclienteped integer,
    CONSTRAINT pedido_datapedido_check CHECK (((datapedido >= '2005-01-01'::date) AND (datapedido <= '2099-12-31'::date))),
    CONSTRAINT pedido_status_check CHECK (((status)::text = ANY ((ARRAY['enviado'::character varying, 'não enviado'::character varying])::text[])))
);


--
-- Name: produto; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.produto (
    idproduto integer NOT NULL,
    "preço" numeric(6,2) NOT NULL,
    nomep character varying(100) NOT NULL,
    idcategoriapro integer
);


--
-- Name: telefone; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telefone (
    idclientetel integer NOT NULL,
    telefone character varying(11) NOT NULL,
    CONSTRAINT telefone_terceiro_digito_9 CHECK ((SUBSTRING(telefone FROM 3 FOR 1) = '9'::text)),
    CONSTRAINT telefone_valido CHECK ((((telefone)::text ~ '^[0-9]{11}$'::text) AND ("left"((telefone)::text, 2) = ANY (ARRAY['11'::text, '12'::text, '13'::text, '14'::text, '15'::text, '16'::text, '17'::text, '18'::text, '19'::text, '21'::text, '22'::text, '24'::text, '27'::text, '28'::text, '31'::text, '32'::text, '33'::text, '34'::text, '35'::text, '37'::text, '38'::text, '41'::text, '42'::text, '43'::text, '44'::text, '45'::text, '46'::text, '47'::text, '48'::text, '49'::text, '51'::text, '53'::text, '54'::text, '55'::text, '61'::text, '62'::text, '63'::text, '64'::text, '65'::text, '66'::text, '67'::text, '68'::text, '69'::text, '71'::text, '73'::text, '74'::text, '75'::text, '77'::text, '79'::text, '81'::text, '82'::text, '83'::text, '84'::text, '85'::text, '86'::text, '87'::text, '88'::text, '89'::text, '91'::text, '92'::text, '93'::text, '94'::text, '95'::text, '96'::text, '97'::text, '98'::text, '99'::text]))))
);


--
-- Data for Name: categoria; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.categoria (idcategoria, nomeca, "descrição") FROM stdin;
\.


--
-- Data for Name: cliente; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.cliente (idcliente, nome, email) FROM stdin;
\.


--
-- Data for Name: contem; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.contem (idprodutocon, idpedidocon, quantidade) FROM stdin;
\.


--
-- Data for Name: pedido; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pedido (idpedido, datapedido, status, idclienteped) FROM stdin;
\.


--
-- Data for Name: produto; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.produto (idproduto, "preço", nomep, idcategoriapro) FROM stdin;
\.


--
-- Data for Name: telefone; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.telefone (idclientetel, telefone) FROM stdin;
\.


--
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (idcategoria);


--
-- Name: cliente cliente_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT cliente_email_key UNIQUE (email);


--
-- Name: cliente cliente_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT cliente_pkey PRIMARY KEY (idcliente);


--
-- Name: contem contem_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contem
    ADD CONSTRAINT contem_pkey PRIMARY KEY (idprodutocon, idpedidocon);


--
-- Name: pedido pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_pkey PRIMARY KEY (idpedido);


--
-- Name: produto produto_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.produto
    ADD CONSTRAINT produto_pkey PRIMARY KEY (idproduto);


--
-- Name: telefone telefone_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone
    ADD CONSTRAINT telefone_pkey PRIMARY KEY (idclientetel, telefone);


--
-- Name: contem contem_idpedidocon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contem
    ADD CONSTRAINT contem_idpedidocon_fkey FOREIGN KEY (idpedidocon) REFERENCES public.pedido(idpedido) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: contem contem_idprodutocon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contem
    ADD CONSTRAINT contem_idprodutocon_fkey FOREIGN KEY (idprodutocon) REFERENCES public.produto(idproduto);


--
-- Name: pedido pedido_idclienteped_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_idclienteped_fkey FOREIGN KEY (idclienteped) REFERENCES public.cliente(idcliente);


--
-- Name: produto produto_idcategoriapro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.produto
    ADD CONSTRAINT produto_idcategoriapro_fkey FOREIGN KEY (idcategoriapro) REFERENCES public.categoria(idcategoria);


--
-- Name: telefone telefone_idclientetel_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone
    ADD CONSTRAINT telefone_idclientetel_fkey FOREIGN KEY (idclientetel) REFERENCES public.cliente(idcliente) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict 1BQXLR57tDlRKIJ36LHUykfREycJ2Ucfbc9rzzESdkLQ6KwJ7A2jcTgKQWfC4Cd

