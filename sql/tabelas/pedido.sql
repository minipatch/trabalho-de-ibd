--
-- PostgreSQL database dump
--

\restrict OChpZgokT5zTVFBlw5EPMCxhJjYgrVyEp27aIGaPPea9KP4NAhYNAGju0e8Qhif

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
-- Name: pedido pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_pkey PRIMARY KEY (idpedido);


--
-- Name: pedido pedido_idclienteped_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_idclienteped_fkey FOREIGN KEY (idclienteped) REFERENCES public.cliente(idcliente);


--
-- PostgreSQL database dump complete
--

\unrestrict OChpZgokT5zTVFBlw5EPMCxhJjYgrVyEp27aIGaPPea9KP4NAhYNAGju0e8Qhif

