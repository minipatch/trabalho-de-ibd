--
-- PostgreSQL database dump
--

\restrict 9WDsMhJgjrglYppx6FiCbLus3nyKhIph6AP0IsLWimuPP72zTVG6SEMeVoxRxZi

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
-- Name: produto; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.produto (
    idproduto integer NOT NULL,
    "preço" numeric(6,2) NOT NULL,
    nomep character varying(100) NOT NULL,
    idcategoriapro integer
);


--
-- Name: produto produto_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.produto
    ADD CONSTRAINT produto_pkey PRIMARY KEY (idproduto);


--
-- Name: produto produto_idcategoriapro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.produto
    ADD CONSTRAINT produto_idcategoriapro_fkey FOREIGN KEY (idcategoriapro) REFERENCES public.categoria(idcategoria);


--
-- PostgreSQL database dump complete
--

\unrestrict 9WDsMhJgjrglYppx6FiCbLus3nyKhIph6AP0IsLWimuPP72zTVG6SEMeVoxRxZi

