--
-- PostgreSQL database dump
--

\restrict 2UZcKbwNtE0WN85ekrmgoyRBOiegW2co6yVK0CSJU1RAKnVC1lUWNGCO75hsgOw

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
-- Name: telefone; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telefone (
    idclientetel integer NOT NULL,
    telefone character varying(11) NOT NULL,
    CONSTRAINT telefone_terceiro_digito_9 CHECK ((SUBSTRING(telefone FROM 3 FOR 1) = '9'::text)),
    CONSTRAINT telefone_valido CHECK ((((telefone)::text ~ '^[0-9]{11}$'::text) AND ("left"((telefone)::text, 2) = ANY (ARRAY['11'::text, '12'::text, '13'::text, '14'::text, '15'::text, '16'::text, '17'::text, '18'::text, '19'::text, '21'::text, '22'::text, '24'::text, '27'::text, '28'::text, '31'::text, '32'::text, '33'::text, '34'::text, '35'::text, '37'::text, '38'::text, '41'::text, '42'::text, '43'::text, '44'::text, '45'::text, '46'::text, '47'::text, '48'::text, '49'::text, '51'::text, '53'::text, '54'::text, '55'::text, '61'::text, '62'::text, '63'::text, '64'::text, '65'::text, '66'::text, '67'::text, '68'::text, '69'::text, '71'::text, '73'::text, '74'::text, '75'::text, '77'::text, '79'::text, '81'::text, '82'::text, '83'::text, '84'::text, '85'::text, '86'::text, '87'::text, '88'::text, '89'::text, '91'::text, '92'::text, '93'::text, '94'::text, '95'::text, '96'::text, '97'::text, '98'::text, '99'::text]))))
);


--
-- Name: telefone telefone_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone
    ADD CONSTRAINT telefone_pkey PRIMARY KEY (idclientetel, telefone);


--
-- Name: telefone telefone_idclientetel_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone
    ADD CONSTRAINT telefone_idclientetel_fkey FOREIGN KEY (idclientetel) REFERENCES public.cliente(idcliente) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict 2UZcKbwNtE0WN85ekrmgoyRBOiegW2co6yVK0CSJU1RAKnVC1lUWNGCO75hsgOw

