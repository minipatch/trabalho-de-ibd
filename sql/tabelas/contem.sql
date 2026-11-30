--
-- PostgreSQL database dump
--

\restrict LCsmygfGUvqe15YIkjhGPvIVWAa9rxzC8v8VmrDQeh97TiaUZXPGSbjwm6UEm26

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
-- Name: contem; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contem (
    idprodutocon integer NOT NULL,
    idpedidocon integer NOT NULL,
    quantidade integer NOT NULL
);


--
-- Name: contem contem_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contem
    ADD CONSTRAINT contem_pkey PRIMARY KEY (idprodutocon, idpedidocon);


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
-- PostgreSQL database dump complete
--

\unrestrict LCsmygfGUvqe15YIkjhGPvIVWAa9rxzC8v8VmrDQeh97TiaUZXPGSbjwm6UEm26

