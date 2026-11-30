--
-- PostgreSQL database dump
--

\restrict K5vTV8ld88UA5KCDdwwZKioJ6k3Zr4t5MGDzM6bBU2ZKj5fqvYLUmBo9qbuPqFW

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
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (idcategoria);


--
-- PostgreSQL database dump complete
--

\unrestrict K5vTV8ld88UA5KCDdwwZKioJ6k3Zr4t5MGDzM6bBU2ZKj5fqvYLUmBo9qbuPqFW

