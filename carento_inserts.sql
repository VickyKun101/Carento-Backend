--
-- PostgreSQL database dump
--

\restrict k9ClTEdAiwOJZOdGvKeOLnJq2zeXq9S6u2rDjXUsXcIkc1YGgiQghtwcygircRW

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-12-18 14:12:58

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
-- TOC entry 5308 (class 0 OID 16391)
-- Dependencies: 221
-- Data for Name: __drizzle_migrations; Type: TABLE DATA; Schema: drizzle; Owner: postgres
--

INSERT INTO drizzle.__drizzle_migrations (id, hash, created_at, name, applied_at) VALUES (1, '5d1624ac865f60c4f0780fb0cd5df7717ae1766280c40d8b0c5c1bfe11d06a86', 1789652453000, '20260917134053_worried_spencer_smythe', '2026-09-17 14:54:22.801234+01');


--
-- TOC entry 5309 (class 0 OID 16402)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users (id, name, email, role, created_at, phone, password_hash, first_name, last_name, status, email_verified_at, phone_verified_at, last_login_at, updated_at) VALUES ('d5492cf0-d6ca-4ac4-a47d-e04f1fa7fcad', 'Saliu Bello Oshioke', 'bellosally2@gmail.com', 'user', '2026-10-04 17:00:17.39811+01', NULL, NULL, NULL, NULL, 'active', '2026-10-04 17:00:17.39811+01', NULL, NULL, '2026-10-17 12:01:55.14035+01');
INSERT INTO public.users (id, name, email, role, created_at, phone, password_hash, first_name, last_name, status, email_verified_at, phone_verified_at, last_login_at, updated_at) VALUES ('ed19a7bc-f326-46dd-940b-cdea3f487619', 'Alessandra Boehm', 'mario.torphy88@yahoo.com', 'admin', '2026-10-17 12:03:46.022034+01', NULL, '$2b$12$wX6I0iY3eVb8Vz8a21bLne3gsWuvrt5ApWTLsKZFl5NtfwjvYqOIC', NULL, NULL, 'active', '2026-10-17 12:03:46.022034+01', NULL, NULL, '2026-10-17 12:03:46.022034+01');
INSERT INTO public.users (id, name, email, role, created_at, phone, password_hash, first_name, last_name, status, email_verified_at, phone_verified_at, last_login_at, updated_at) VALUES ('4fcadb7f-ff0a-48dc-8092-35fe89eb0371', 'Oshioke Victory Oshiozokhai', 'oshvic100@gmail.com', 'admin', '2026-09-23 09:08:22.174622+01', NULL, NULL, NULL, NULL, 'active', '2026-09-23 09:08:22.174622+01', NULL, NULL, '2026-10-17 12:01:55.14035+01');
INSERT INTO public.users (id, name, email, role, created_at, phone, password_hash, first_name, last_name, status, email_verified_at, phone_verified_at, last_login_at, updated_at) VALUES ('e4249ac2-dfd8-4335-9001-d2ce640b3b84', 'Matilda Effertz', 'lessie6@gmail.com', 'admin', '2026-10-19 13:49:59.051837+01', NULL, '$2b$12$o6QLLxlapXHAU0z.SDMlEOK7BL7HW/dHzy4tc0Kcs0DKJkMr4JrvC', NULL, NULL, 'active', '2026-10-19 13:49:59.051837+01', NULL, NULL, '2026-10-19 13:49:59.051837+01');
INSERT INTO public.users (id, name, email, role, created_at, phone, password_hash, first_name, last_name, status, email_verified_at, phone_verified_at, last_login_at, updated_at) VALUES ('81c2b638-9674-42e2-a100-243d66578f78', 'Victory Kun', 'oshiokevictory555@gmail.com', 'user', '2026-11-21 18:22:19.103571+01', NULL, '$2b$12$xUTxrL6AV191IRBNvpUqoebvw5DaGzoACTaPiUICY1dOaJZiEVDni', NULL, NULL, 'active', '2026-11-21 18:22:19.103571+01', NULL, '2026-11-28 10:33:38.007+01', '2026-11-28 10:33:38.007+01');
INSERT INTO public.users (id, name, email, role, created_at, phone, password_hash, first_name, last_name, status, email_verified_at, phone_verified_at, last_login_at, updated_at) VALUES ('fc82ecfa-1217-4265-8fbd-455525130bbf', 'Nash Prosacco', 'merle57@gmail.com', 'admin', '2026-11-10 21:46:18.43679+01', NULL, '$2b$12$uK1fHEYXTF/tAx7vWtCVoeZKOzgghq.q.UwajwvJPiMPWmLpcbfQq', NULL, NULL, 'active', '2026-11-10 21:46:18.43679+01', NULL, '2026-12-12 00:56:15.748+01', '2026-12-12 00:56:15.749+01');
INSERT INTO public.users (id, name, email, role, created_at, phone, password_hash, first_name, last_name, status, email_verified_at, phone_verified_at, last_login_at, updated_at) VALUES ('c0b5455e-a017-4261-86c7-aa0141986b2e', 'Oshioke Victory', 'ssjdev101@gmail.com', 'user', '2026-12-12 09:19:33.993864+01', NULL, '$2b$12$M3U4cYsKq7UhyKUSp7ITmuZcHj4SnU.vmpFO19.4p6ZvrlYSZyThq', NULL, NULL, 'active', '2026-12-12 09:19:34.007+01', NULL, '2026-12-12 09:20:06.737+01', '2026-12-12 09:20:06.737+01');


--
-- TOC entry 5334 (class 0 OID 25236)
-- Dependencies: 247
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('4e9e114b-84e3-4646-b0c8-e8884d348ecb', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '36a1defc-14e9-4508-a52f-f08d75e067d6', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 409}', '2026-12-12 00:52:43.496355+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('5bac6a9b-e1f2-40ea-b15b-417832a2b099', 'fc82ecfa-1217-4265-8fbd-455525130bbf', 'USER_LOGIN', 'user', NULL, '3d51c983-5dae-46e8-b9da-7cb45de9355f', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/login", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 00:54:43.941402+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('3ce2ae09-f35e-4a3c-b643-57387709a054', 'fc82ecfa-1217-4265-8fbd-455525130bbf', 'USER_LOGIN', 'user', NULL, '8fd0f471-b511-4fc5-bed8-68bdab268c7b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/login", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 00:55:00.912965+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('d97c54bb-c112-4277-8e6d-20a2610db01a', 'fc82ecfa-1217-4265-8fbd-455525130bbf', 'USER_LOGIN', 'user', NULL, 'd2eb9ddd-007d-4d14-8877-a53eb993afcd', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/login", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 00:56:16.128808+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('8d4e0284-b1d1-441a-bd18-a9e8358ada60', 'fc82ecfa-1217-4265-8fbd-455525130bbf', 'USER_LOGOUT', 'user', NULL, '0f8b8180-2602-4c89-ab8d-4e18e3e32b05', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/logout", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 00:57:34.168124+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('5a3844f7-5d5d-4531-b752-f7a4d27890b9', NULL, 'USER_LOGIN', 'user', NULL, 'f62aa398-ed03-4e39-bb57-7ad386b12d46', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/login", "method": "POST", "outcome": "failed", "statusCode": 401}', '2026-12-12 00:58:05.278895+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('6714e0e8-11d7-49d3-b919-b76b67f72493', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'fdce21d3-a463-4894-972c-fef8e080d52d', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 00:58:37.205935+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('861ab1d0-60ce-41d1-ab17-d7463fa0cf95', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'bf02e224-8639-4d1e-a7b9-2728c5c457f9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:22:13.556464+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('23ff571e-8f0f-4b4e-81de-e99b7d4aa8e7', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'f3505079-a66a-412a-9c7f-ab37c4947072', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:22:31.655609+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('b811c193-9f1e-435a-859e-7a2b189e3130', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'e9df54a3-8eb1-4495-bab9-5c4c8549b96b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:22:37.111224+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('3edec10e-5bf3-4d04-9e98-f7449178308f', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'e8d7270c-5f08-40ce-8683-1ef01e86fa1d', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:25:36.591853+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('61049546-8cc8-4c68-b8ab-4a9c48ec030f', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'd29ac087-d8f8-4512-81ea-04cf5dab6255', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:30:04.45487+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('db1515cb-9a03-4add-b483-1e0d25be475a', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'f9b52fc7-b5a4-4a66-82f8-8d71d2a8e58b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:30:12.206231+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('936a2502-1c57-4925-bcb5-39fb3b74e954', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'abec8de3-9be3-4ff1-a332-0061ae6e09e6', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:31:17.289746+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('7e91bec4-1811-429e-828f-d26ed204df54', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'e15b14fa-de29-4bd8-9ba9-75d0ed723111', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:59:35.945919+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('52d8e876-59bd-4bea-8e8d-73517b7080d2', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '4c43d509-18e4-4e95-a077-5045af3e462b', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 01:59:44.359035+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('a12b80b6-a3ce-49ee-b368-e1231f0b3b2c', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '593e15aa-8022-4e90-9871-c96cb61a8913', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 02:03:15.059543+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('b9575fa9-2797-4211-851d-6e80c20682b0', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '015e667d-d730-45c4-9319-cfe35a8718f0', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:27:00.040725+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('6f995d7d-5b6c-4ddb-9f00-234a8733694b', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'cd4b295e-000b-4078-8d5b-37f0f445d83e', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:30:22.529745+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('e8dab724-c8cf-4157-8925-ee0a5a3b0582', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'a72a4c8a-544d-43ee-9b04-cdd6a93a3670', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:33:53.010403+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('93b0702e-6ca0-4ea4-84d0-4d338c92eabb', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'cde9349c-c8d7-4b8b-8652-95c4564adc09', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:34:08.679217+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('cd8522c1-9b86-4ecc-80db-a595e74e3c74', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '62af6214-6637-4085-a029-3b2a01b3565a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:34:18.580925+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('cd330dca-67d2-4949-bdfa-82084639bab2', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'b0752947-0662-4385-83c9-93c6d5398248', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:51:47.492536+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('17901128-1cfd-4f27-a017-d9ce4cdcb1da', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '38f22c86-6153-4c41-9e1a-fe0b2efc76d1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:55:08.493554+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('acacc974-2170-41d8-bd6c-50ebd4d96017', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'f33e6cab-0794-4be3-bd09-35b216c2e8aa', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:58:46.811675+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('63bf2abc-6512-4763-bff6-2538a24c923d', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '68d7c998-1e22-4415-a28e-405f2690b078', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 03:58:59.894739+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('28af9f8e-0532-4999-80a5-12345cfc1688', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '7374bcf8-78dc-4d85-a3a1-df728f0d3161', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 04:03:53.271857+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('2d4da51e-3b47-4065-8c4b-62d466547649', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'f8a70e37-9670-40a8-b2a7-2998336a3dd3', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 04:13:45.396692+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('4a06c47f-bf50-40b4-9509-1a5bd5eea8f0', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'a05680cd-19fb-4c2e-807a-9bcbe7893e32', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 04:24:20.537305+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('9d2b8c50-557c-45d6-867f-0f2f9e84431d', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'ae7b0f30-3497-419d-9449-71778906e072', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 04:25:20.641103+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('de57f81f-5372-4178-85e6-6958f9d67d97', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '07010338-a362-4afc-a6e5-3072724be603', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 04:25:28.098893+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('b83bb7e3-39eb-4099-be34-7e2d2e255ac3', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'a6a46802-03d0-4d2d-927c-ea14ce4244e5', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 04:26:26.72529+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('ab8cd680-db49-49ad-b118-a37afddf4fb1', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'ffb439c3-5ae8-4a65-b10e-de31a74bf413', '::1', 'Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 04:33:34.864565+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('07b047f5-a0c6-4dad-ba12-5e40c94d39ba', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'e3b8b59d-3bcd-420f-a1ec-7764609f0b19', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 04:36:58.459382+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('8048e440-8c9d-499e-901a-2ae88516b596', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'd0932620-0565-4ac5-a264-0697d88ad158', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 04:53:35.317186+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('d76b9a7c-968f-44c4-81e5-5cb1ad9ab0be', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '52a8c354-5954-46d2-862a-8c898e312d6c', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 04:54:33.407795+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('44837a69-faed-4597-915c-68629bae1eb3', NULL, 'USER_LOGIN', 'user', NULL, '034cd774-7772-4328-9e9e-8719734070f8', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/login", "method": "POST", "outcome": "failed", "statusCode": 401}', '2026-12-12 04:55:11.043962+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('5e69156f-2849-4b2d-8b35-a3aa5d535124', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '54c96a49-72db-4169-9cb7-b4b3d14b4022', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 05:09:02.14466+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('03d19415-7030-4964-bf87-262d18e2ae13', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '1b7ae1a1-08cd-4e6f-bf79-d3ae3e2786e9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "failed", "statusCode": 503}', '2026-12-12 09:07:00.094498+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('7f75fc5c-986c-4af6-b525-ffb5d228f499', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, 'b3a73c67-060d-4756-9826-76479151f373', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 09:07:09.93577+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('1da1db16-173a-4d32-b441-14e4621bd855', NULL, 'EMAIL_VERIFIED', 'user', NULL, '066ceb4a-dcab-49af-9bf3-937d714971d5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/verify-registration", "method": "POST", "outcome": "failed", "statusCode": 400}', '2026-12-12 09:07:37.299461+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('8057e58b-d4df-4cc5-ae80-6f6b2c0c65ad', NULL, 'EMAIL_VERIFIED', 'user', NULL, 'a2f9d917-22e8-406e-8320-52f2c68af089', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/verify-registration", "method": "POST", "outcome": "failed", "statusCode": 400}', '2026-12-12 09:07:39.913369+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('8c663955-81ff-4948-9211-d34c18ca65ef', NULL, 'EMAIL_VERIFIED', 'user', NULL, '9ff0d0c2-f103-4089-b282-7fa9fca697fb', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/verify-registration", "method": "POST", "outcome": "failed", "statusCode": 400}', '2026-12-12 09:08:17.304334+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('48d7a0ff-a8a0-4f9d-a8bb-bf94ba23bd17', NULL, 'EMAIL_VERIFIED', 'user', NULL, '9f9d7b11-eb5e-4b96-97c5-e3791b599c16', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/verify-registration", "method": "POST", "outcome": "failed", "statusCode": 400}', '2026-12-12 09:09:23.965031+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('52400fc3-b4b9-41ce-ab6b-eb97a0953da6', NULL, 'EMAIL_VERIFIED', 'user', NULL, 'feacbae4-3c45-4dae-85d9-2c1846986381', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/verify-registration", "method": "POST", "outcome": "failed", "statusCode": 400}', '2026-12-12 09:09:41.537781+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('8c97e4ca-e0cd-4559-a514-5e4221c05897', NULL, 'REGISTRATION_OTP_REQUESTED', 'pending_registration', NULL, '58156fd0-a429-4318-95f4-545de5544be9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/register", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 09:19:03.932728+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('9b6b1848-2777-4367-9e84-1b59effca232', 'c0b5455e-a017-4261-86c7-aa0141986b2e', 'EMAIL_VERIFIED', 'user', NULL, '120464bd-e1ab-44f4-8764-e7a277514547', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/verify-registration", "method": "POST", "outcome": "success", "statusCode": 201}', '2026-12-12 09:19:34.469542+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('83ca273a-5470-44b9-8d59-bdaed7a82a88', 'c0b5455e-a017-4261-86c7-aa0141986b2e', 'USER_LOGIN', 'user', NULL, 'fee0149f-3485-4759-865c-9dec60c577fb', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/login", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 09:20:06.776683+01');
INSERT INTO public.audit_logs (id, actor_user_id, action, entity_type, entity_id, request_id, ip_address, user_agent, changes, created_at) VALUES ('a40bda3c-9721-4cf7-b4a0-5a92e4b8aadb', 'c0b5455e-a017-4261-86c7-aa0141986b2e', 'USER_LOGOUT', 'user', NULL, '02bb7507-3a55-4864-827e-93c790b58311', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '{"path": "/api/v1/auth/logout", "method": "POST", "outcome": "success", "statusCode": 200}', '2026-12-12 09:20:36.333821+01');


--
-- TOC entry 5312 (class 0 OID 24829)
-- Dependencies: 225
-- Data for Name: customer_profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.customer_profiles (id, user_id, date_of_birth, company_name, tax_id, created_at, updated_at) VALUES ('3096cdd7-3f6b-4b81-8cb2-3ddc1ce2f6c1', 'fc82ecfa-1217-4265-8fbd-455525130bbf', NULL, NULL, NULL, '2026-11-24 10:03:25.556158+01', '2026-11-24 10:03:25.556158+01');
INSERT INTO public.customer_profiles (id, user_id, date_of_birth, company_name, tax_id, created_at, updated_at) VALUES ('495b45e3-873d-4ade-8768-894a19cf4b47', '81c2b638-9674-42e2-a100-243d66578f78', NULL, NULL, NULL, '2026-11-25 16:09:26.458069+01', '2026-11-25 16:09:26.458069+01');
INSERT INTO public.customer_profiles (id, user_id, date_of_birth, company_name, tax_id, created_at, updated_at) VALUES ('b4830f65-186a-4bb4-9904-30529980cc83', 'c0b5455e-a017-4261-86c7-aa0141986b2e', NULL, NULL, NULL, '2026-12-12 09:19:33.993864+01', '2026-12-12 09:19:33.993864+01');


--
-- TOC entry 5310 (class 0 OID 24793)
-- Dependencies: 223
-- Data for Name: customer_addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5311 (class 0 OID 24813)
-- Dependencies: 224
-- Data for Name: customer_documents; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5314 (class 0 OID 24857)
-- Dependencies: 227
-- Data for Name: vehicle_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('6dd339e2-7c4e-4ff3-89ef-88f6162c313d', 'Mercedez 360', 'mercedez-360', 'High quality vehicle with optimum parameters suitable for any kind of journey required instantly');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('1651675e-dc51-45a8-b923-be4c1ae4032e', 'SUV', 'suv', 'Fast and affordable');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('94e052fb-2341-40da-a290-5e2ba8748ca7', 'Lexus', 'lexus', 'New and improved');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('28a13f68-dc0c-4810-8479-1ad3ed6ec933', 'Economy', 'economy', 'Budget-friendly, fuel-efficient cars that are ideal for daily city trips.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('5ccacc4a-3bd4-47a8-b13b-a29aacc5ea7c', 'Compact', 'compact', 'Small, easy-to-park cars that are great for solo travelers and couples.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('9d103201-ef59-461d-9bd1-ecfb5527d0a3', 'Hatchback', 'hatchback', 'Practical, nimble cars with flexible cargo space for city and short trips.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('b5e8bd66-6639-45c3-a08f-7f9768612384', 'Mid-Size Sedan', 'mid-size-sedan', 'Comfortable and reliable sedans that suit both business and leisure.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('f7473879-b5ec-4455-aabf-219cf993b040', 'Full-Size Sedan', 'full-size-sedan', 'Spacious sedans with generous legroom for longer journeys.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('03eb7533-6a71-4cf6-a46f-ef8970e4ef1d', 'Executive', 'executive', 'Refined sedans for professionals who want comfort and a polished image.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('e24415e9-8234-4e17-9a55-5cf1134f6251', 'Luxury Sedan', 'luxury-sedan', 'Top-tier comfort, premium interiors and advanced features for special trips.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('b69747ff-ddf8-4a44-8adf-8fdb2dc899b6', 'Premium', 'premium', 'High-end vehicles with upscale features at a step above standard rates.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('6dde624e-8cbd-4795-af7e-1d1b25b28a94', 'Coupe', 'coupe', 'Stylish two-door cars that balance sporty looks with everyday comfort.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('bda2c7c9-f4e4-4461-82b0-0cbc7944d67a', 'Convertible', 'convertible', 'Open-top cars for scenic drives and unforgettable getaways.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('025fc826-3e91-4ba5-9b4f-1a542124fefb', 'Sports Car', 'sports-car', 'Fast, responsive cars built for an exciting driving experience.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('72983f0c-d368-4727-a305-d2214a5201c7', 'Supercar', 'supercar', 'Exotic high-performance cars for those who want to make a statement.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('73bf2424-bdba-4071-b742-f8761ca4c90b', 'Compact SUV', 'compact-suv', 'Small SUVs with a higher seating position and good fuel economy.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('0dd42bd2-6fbc-4e08-a7bf-b46add378c2a', 'Mid-Size SUV', 'mid-size-suv', 'Versatile SUVs with room for family, friends and luggage.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('9762d89f-b4fb-47a5-af0f-aff5b0abc81f', 'Full-Size SUV', 'full-size-suv', 'Large SUVs with seating for big groups and plenty of cargo room.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('6942b6fd-85b0-4cd5-80b8-959023c84db6', 'Luxury SUV', 'luxury-suv', 'Premium SUVs that combine space, power and first-class comfort.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('e48bf223-be20-4c0e-8140-339e273323a1', 'Crossover', 'crossover', 'Car-like handling with SUV practicality for all-round use.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('54b38422-86b0-4d78-8c4e-8be1631c812a', 'Off-Road 4x4', 'off-road-4x4', 'Rugged four-wheel-drive vehicles for rough terrain and remote routes.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('8fd20252-05ea-4000-9aea-f61ca9cc8656', 'Adventure & Safari', 'adventure-and-safari', 'Tough, high-clearance vehicles equipped for long-distance exploration.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('1d8ae3e3-afbf-4714-88a6-cc38a624a245', 'Pickup Truck', 'pickup-truck', 'Powerful trucks for hauling, work projects and outdoor trips.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('911b1499-758d-4625-92b3-f39de966ac3b', 'Minivan', 'minivan', 'Family-friendly vans with sliding doors, comfort and flexible seating.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('632de44d-994e-4526-9e21-b3a412424f6e', 'Passenger Van', 'passenger-van', 'Spacious vans for group travel, tours and team transport.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('54bc7acb-9e4d-4aaf-a4ab-aa2ec48ce6c0', 'Cargo Van', 'cargo-van', 'Reliable vans for deliveries, moving and business logistics.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('e19cb52f-8ebd-4707-8f77-b3ba7a499791', 'Family Cars', 'family-cars', 'Safe, roomy vehicles designed for parents, kids and weekend trips.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('70dd7cfb-3220-4ab2-95b1-656b08350651', 'Business Class', 'business-class', 'Professional vehicles for meetings, client pickups and corporate travel.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('fbb05aa1-61b8-4a79-85d9-8ad01b20952d', 'Electric Vehicles', 'electric-vehicles', 'Zero-emission cars with quiet, smooth driving and low running costs.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('6927d62c-1870-4127-a2bc-4eaab902e4ad', 'Hybrid', 'hybrid', 'Fuel-saving cars that combine petrol and electric power for efficiency.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('3e7a8295-22de-447c-9b31-5c08244fb7aa', 'Chauffeur-Driven', 'chauffeur-driven', 'Vehicles with a professional driver for stress-free, comfortable travel.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('d1826bc2-1c0b-4772-aa42-7ea7a73df8d7', 'Airport Transfer', 'airport-transfer', 'Dependable vehicles for punctual, hassle-free airport pickups and drop-offs.');
INSERT INTO public.vehicle_categories (id, name, slug, description) VALUES ('f7c27601-f6d1-4f9e-a267-b8fdd19fca34', 'Wedding & Events', 'wedding-and-events', 'Elegant vehicles for weddings, galas and special occasions.');


--
-- TOC entry 5319 (class 0 OID 24913)
-- Dependencies: 232
-- Data for Name: vehicle_makes; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('3ba19754-23fd-4611-b998-33a6e2d983ef', 'Toyota', 'toyota');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('b78984c4-ec75-4a74-9784-a4db8b4736b8', 'Honda', 'honda');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('8db1ed59-5eb3-4bf9-8cc3-eb912f6716d0', 'Mercedes-Benz', 'mercedes-benz');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('29c8518f-7551-44a3-9302-3582eafe4a35', 'Lexus', 'lexus');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('b48fb06d-c86f-4449-86ea-f5ca6f19a5cd', 'Ford', 'ford');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('dc2c9137-ef35-497c-8228-27ffb69729e1', 'Bugatti', 'bugatti');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('d2608a35-48fe-4a54-ad8a-75bab98c8241', 'Hyundai', 'hyundai');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('b6d7338b-0d68-4d98-aa1a-4c28c4e02b61', 'Tesla', 'tesla');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('c79febf0-dc66-4321-923a-3fb6d603d873', 'Mini', 'mini');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('e3b2321e-48ca-4e84-89c1-ec144aff0a49', 'Volkswagen', 'volkswagen');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('7e17fa8c-c688-4e4a-abce-f1336d64fd31', 'BMW', 'bmw');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('a6f45f12-56f4-4a3e-bae6-aaa282226f7c', 'Kia', 'kia');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('d66f82fd-e3aa-4588-abd6-bdac93a9eb5d', 'Lamborghini', 'lamborghini');
INSERT INTO public.vehicle_makes (id, name, slug) VALUES ('6a459f68-928f-48aa-8785-1b752cc8fe0a', 'Land Rover', 'land-rover');


--
-- TOC entry 5320 (class 0 OID 24922)
-- Dependencies: 233
-- Data for Name: vehicle_models; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('1f4be6c9-3261-4ab1-9105-de4f5b0ed8b8', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Corolla', 'corolla');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('decd3d22-9fc1-4af5-829f-a7d69a090e9c', 'b78984c4-ec75-4a74-9784-a4db8b4736b8', 'CR-V', 'cr-v');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('67cb5bfb-4115-45ac-9d59-0ba80fa108ed', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Hilux', 'hilux');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('6ca0543c-ad7c-4374-a85d-432e2258080b', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Sienna', 'sienna');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('2923ef3e-e074-4a46-93aa-d4e7cfcc313b', '8db1ed59-5eb3-4bf9-8cc3-eb912f6716d0', 'E-Class', 'e-class');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('4f7d8d9f-1dd0-46cc-8e30-03aa470c1622', '29c8518f-7551-44a3-9302-3582eafe4a35', 'RX 350', 'rx-350');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('ea31ed7c-f6fd-470e-9cd3-552dfec2dfd3', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Camry', 'camry');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('74091dbd-e090-46e8-a4c3-6091d0258dac', '29c8518f-7551-44a3-9302-3582eafe4a35', 'ES 350', 'es-350');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('ad7d5c89-c8e1-4e46-ba82-b93df12106dc', '8db1ed59-5eb3-4bf9-8cc3-eb912f6716d0', 'GLE 450', 'gle-450');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('d79ac30c-a775-4559-9f52-3428b9d4dfd7', 'b48fb06d-c86f-4449-86ea-f5ca6f19a5cd', 'Mustang GT', 'mustang-gt');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('a5be05ee-c526-4ce8-a145-13c339f8ec35', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Hiace', 'hiace');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('b2d806fd-07a5-408f-9848-041a4f7da40c', 'd2608a35-48fe-4a54-ad8a-75bab98c8241', 'Elantra', 'elantra');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('091dbb1f-997b-44dc-bbe0-9ca89ccca0eb', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Land Cruiser Prado', 'land-cruiser-prado');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('799a87d4-3fc4-4361-bd2c-1400c028a5bf', 'b6d7338b-0d68-4d98-aa1a-4c28c4e02b61', 'Model 3', 'model-3');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('e05c1cda-37f8-40b4-913e-94c6c23e6760', '8db1ed59-5eb3-4bf9-8cc3-eb912f6716d0', 'S-Class', 's-class');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('722f39ba-299c-41bf-aa36-81413b278aff', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Land Cruiser V8', 'land-cruiser-v8');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('f74bba06-4ed4-4ec4-9342-3c194ad9e099', 'c79febf0-dc66-4321-923a-3fb6d603d873', 'Cooper Convertible', 'cooper-convertible');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('6a4046fc-21db-4bce-8043-4cfbe0e44a43', 'e3b2321e-48ca-4e84-89c1-ec144aff0a49', 'Golf GTI', 'golf-gti');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('a1705dd9-c6da-4a63-994e-48ef5e578b7e', 'b48fb06d-c86f-4449-86ea-f5ca6f19a5cd', 'Ranger', 'ranger');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('380c0ad4-8ac0-4fa4-93cf-53fbd98e26ad', '7e17fa8c-c688-4e4a-abce-f1336d64fd31', '3 Series', '3-series');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('0c965efa-a4e7-4fa5-8e3b-15686abe23de', 'a6f45f12-56f4-4a3e-bae6-aaa282226f7c', 'Sportage', 'sportage');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('53790f5e-5f71-4f82-a28b-52d363a37494', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'Prius', 'prius');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('a529af6e-f4e5-4c28-809b-052f18ffdaf8', 'd66f82fd-e3aa-4588-abd6-bdac93a9eb5d', 'Huracan', 'huracan');
INSERT INTO public.vehicle_models (id, make_id, name, slug) VALUES ('c21ef1ed-2cd1-4c0f-90ca-19e21dccb362', '6a459f68-928f-48aa-8785-1b752cc8fe0a', 'Defender 110', 'defender-110');


--
-- TOC entry 5321 (class 0 OID 24932)
-- Dependencies: 234
-- Data for Name: vehicles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('91a872db-ce9f-4f9c-9b36-dd6c63c3f3ac', 'CAR-0001', '3ba19754-23fd-4611-b998-33a6e2d983ef', '1f4be6c9-3261-4ab1-9105-de4f5b0ed8b8', 'b5e8bd66-6639-45c3-a08f-7f9768612384', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'automatic', 'petrol', 28000, 'Silver', 5, 'Reliable and fuel-efficient sedan, ideal for city trips and business travel.', true, NULL, '2026-11-20 23:42:14.026997+01', '2026-11-20 23:42:14.026997+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('bb19a7c1-1e90-4a28-ba35-dc13c7d6904f', 'CAR-0002', 'b78984c4-ec75-4a74-9784-a4db8b4736b8', 'decd3d22-9fc1-4af5-829f-a7d69a090e9c', '73bf2424-bdba-4071-b742-f8761ca4c90b', 'company_owned', NULL, 'used', 'available', 2021, NULL, NULL, 'automatic', 'petrol', 41000, 'White', 5, 'Comfortable compact SUV with generous cargo space.', true, NULL, '2026-11-20 23:42:14.404381+01', '2026-11-20 23:42:14.404381+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('3161c499-55d7-4455-a136-6ad13125c765', 'CAR-0003', '3ba19754-23fd-4611-b998-33a6e2d983ef', '67cb5bfb-4115-45ac-9d59-0ba80fa108ed', '1d8ae3e3-afbf-4714-88a6-cc38a624a245', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'manual', 'diesel', 36000, 'Black', 5, 'Tough pickup for hauling, work projects and long-distance trips.', true, NULL, '2026-11-20 23:42:14.457137+01', '2026-11-20 23:42:14.457137+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('e2881c21-3154-43fd-8a89-5442906e2d38', 'CAR-0004', '3ba19754-23fd-4611-b998-33a6e2d983ef', '6ca0543c-ad7c-4374-a85d-432e2258080b', '911b1499-758d-4625-92b3-f39de966ac3b', 'company_owned', NULL, 'used', 'available', 2021, NULL, NULL, 'automatic', 'petrol', 33000, 'Grey', 7, 'Spacious family van with comfortable seating for up to seven.', true, NULL, '2026-11-20 23:42:14.484691+01', '2026-11-20 23:42:14.484691+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('b85ec068-d94d-40b7-b713-10cc2ff47064', 'CAR-0005', '8db1ed59-5eb3-4bf9-8cc3-eb912f6716d0', '2923ef3e-e074-4a46-93aa-d4e7cfcc313b', 'e24415e9-8234-4e17-9a55-5cf1134f6251', 'company_owned', NULL, 'certified_pre_owned', 'available', 2021, NULL, NULL, 'automatic', 'petrol', 22000, 'Black', 5, 'Executive sedan with a professional chauffeur for events and corporate travel.', true, NULL, '2026-11-20 23:42:14.509517+01', '2026-11-20 23:42:14.509517+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('40adac0a-9538-4b7a-9214-af248f7b79dd', 'CAR-0006', '29c8518f-7551-44a3-9302-3582eafe4a35', '4f7d8d9f-1dd0-46cc-8e30-03aa470c1622', '6942b6fd-85b0-4cd5-80b8-959023c84db6', 'company_owned', NULL, 'certified_pre_owned', 'available', 2022, NULL, NULL, 'automatic', 'petrol', 18000, 'Pearl White', 5, 'Premium SUV that combines space, power and first-class comfort.', true, NULL, '2026-11-20 23:42:14.586846+01', '2026-11-20 23:42:14.586846+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('2283ef99-e149-4c7d-9637-8986eb6a1255', 'CAR-0007', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'ea31ed7c-f6fd-470e-9cd3-552dfec2dfd3', 'b5e8bd66-6639-45c3-a08f-7f9768612384', 'company_owned', NULL, 'used', 'available', 2020, NULL, NULL, 'automatic', 'petrol', 52000, 'Blue', 5, 'Well-maintained Camry with full service history.', true, NULL, '2026-11-20 23:42:14.632983+01', '2026-11-20 23:42:14.632983+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('d1e3c7c5-5993-416b-b724-36dd201b3286', 'CAR-0008', '29c8518f-7551-44a3-9302-3582eafe4a35', '74091dbd-e090-46e8-a4c3-6091d0258dac', 'e24415e9-8234-4e17-9a55-5cf1134f6251', 'company_owned', NULL, 'certified_pre_owned', 'available', 2021, NULL, NULL, 'automatic', 'petrol', 30000, 'Grey', 5, 'Smooth, quiet luxury sedan, certified and inspected.', true, NULL, '2026-11-20 23:42:14.678362+01', '2026-11-20 23:42:14.678362+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('bd2fbee4-2872-4232-96bf-9dafc49955a2', 'CAR-0009', '8db1ed59-5eb3-4bf9-8cc3-eb912f6716d0', 'ad7d5c89-c8e1-4e46-ba82-b93df12106dc', '6942b6fd-85b0-4cd5-80b8-959023c84db6', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'automatic', 'petrol', 15000, 'Black', 5, 'Powerful and refined luxury SUV with a full feature pack.', true, NULL, '2026-11-20 23:42:14.719041+01', '2026-11-20 23:42:14.719041+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('61e3e76f-f9c1-4b64-8fe5-26a31bdfb934', 'CAR-0010', 'b48fb06d-c86f-4449-86ea-f5ca6f19a5cd', 'd79ac30c-a775-4559-9f52-3428b9d4dfd7', '025fc826-3e91-4ba5-9b4f-1a542124fefb', 'company_owned', NULL, 'new', 'sold', 2023, NULL, NULL, 'automatic', 'petrol', 0, 'Red', 4, 'Brand new V8 coupe built for an exciting driving experience.', true, NULL, '2026-11-20 23:42:14.746013+01', '2026-11-24 10:03:27.134+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('cb135a90-b2ea-4d2c-b268-9c5283fdb98c', 'CAR-0011', '3ba19754-23fd-4611-b998-33a6e2d983ef', 'a5be05ee-c526-4ce8-a145-13c339f8ec35', '632de44d-994e-4526-9e21-b3a412424f6e', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'manual', 'petrol', 34000, 'White', 14, 'Roomy 14-seater bus for group trips, tours and team transport.', true, NULL, '2026-11-24 10:43:45.089088+01', '2026-11-24 10:43:45.089088+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('a4da4d87-1f1e-43dd-aa69-30f3884048ad', 'CAR-0012', 'd2608a35-48fe-4a54-ad8a-75bab98c8241', 'b2d806fd-07a5-408f-9848-041a4f7da40c', '5ccacc4a-3bd4-47a8-b13b-a29aacc5ea7c', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'automatic', 'petrol', 26000, 'Silver', 5, 'Economical, easy-to-drive compact sedan for daily city use.', true, NULL, '2026-11-24 10:43:45.228906+01', '2026-11-24 10:43:45.228906+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('286a4b72-70e1-4e98-9484-b6da1af5d381', 'CAR-0013', '3ba19754-23fd-4611-b998-33a6e2d983ef', '091dbb1f-997b-44dc-bbe0-9ca89ccca0eb', '0dd42bd2-6fbc-4e08-a7bf-b46add378c2a', 'company_owned', NULL, 'used', 'available', 2021, NULL, NULL, 'automatic', 'diesel', 52000, 'Black', 7, 'Capable seven-seat SUV that handles city streets and long roads with ease.', true, NULL, '2026-11-24 10:43:45.262256+01', '2026-11-24 10:43:45.262256+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('71dae500-21a1-4dc3-829b-d9ced6f0df88', 'CAR-0014', 'b6d7338b-0d68-4d98-aa1a-4c28c4e02b61', '799a87d4-3fc4-4361-bd2c-1400c028a5bf', 'fbb05aa1-61b8-4a79-85d9-8ad01b20952d', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'automatic', 'electric', 20000, 'Pearl White', 5, 'Quiet, fast and zero-emission electric sedan with low running costs.', true, NULL, '2026-11-24 10:43:45.281288+01', '2026-11-24 10:43:45.281288+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('df969f55-d3e8-4351-aabb-c93b9978e158', 'CAR-0015', '8db1ed59-5eb3-4bf9-8cc3-eb912f6716d0', 'e05c1cda-37f8-40b4-913e-94c6c23e6760', '3e7a8295-22de-447c-9b31-5c08244fb7aa', 'company_owned', NULL, 'certified_pre_owned', 'available', 2022, NULL, NULL, 'automatic', 'petrol', 15000, 'Black', 5, 'Flagship luxury sedan with a professional chauffeur for VIP and corporate travel.', true, NULL, '2026-11-24 10:43:45.293178+01', '2026-11-24 10:43:45.293178+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('f219dfac-dac7-4365-91a6-69ec8bb52ebb', 'CAR-0016', '3ba19754-23fd-4611-b998-33a6e2d983ef', '722f39ba-299c-41bf-aa36-81413b278aff', '9762d89f-b4fb-47a5-af0f-aff5b0abc81f', 'company_owned', NULL, 'used', 'available', 2020, NULL, NULL, 'automatic', 'petrol', 61000, 'White', 8, 'Full-size SUV with seating for eight and plenty of cargo space.', true, NULL, '2026-11-24 10:43:45.306939+01', '2026-11-24 10:43:45.306939+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('b0e6f66e-ec24-4dea-a8e1-14c497403b06', 'CAR-0017', 'c79febf0-dc66-4321-923a-3fb6d603d873', 'f74bba06-4ed4-4ec4-9342-3c194ad9e099', 'bda2c7c9-f4e4-4461-82b0-0cbc7944d67a', 'company_owned', NULL, 'used', 'available', 2021, NULL, NULL, 'automatic', 'petrol', 24000, 'Red', 4, 'Fun open-top car for scenic drives and weekend getaways.', true, NULL, '2026-11-24 10:43:45.321+01', '2026-11-24 10:43:45.321+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('2e8431e4-8f02-4d16-8442-1d5f4cef2189', 'CAR-0018', 'e3b2321e-48ca-4e84-89c1-ec144aff0a49', '6a4046fc-21db-4bce-8043-4cfbe0e44a43', '9d103201-ef59-461d-9bd1-ecfb5527d0a3', 'company_owned', NULL, 'used', 'available', 2021, NULL, NULL, 'automatic', 'petrol', 24000, 'Grey', 5, 'Sporty hot hatch that is practical enough for every day.', true, NULL, '2026-11-24 10:43:45.33268+01', '2026-11-24 10:43:45.33268+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('60dc733e-e628-4814-aac9-9bae3a929df1', 'CAR-0019', 'b48fb06d-c86f-4449-86ea-f5ca6f19a5cd', 'a1705dd9-c6da-4a63-994e-48ef5e578b7e', '1d8ae3e3-afbf-4714-88a6-cc38a624a245', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'automatic', 'diesel', 29000, 'Blue', 5, 'Strong double-cab pickup built for work and weekend adventures.', true, NULL, '2026-11-24 10:43:45.345795+01', '2026-11-24 10:43:45.345795+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('4c687631-a749-410c-908f-89b4db63b717', 'CAR-0020', '7e17fa8c-c688-4e4a-abce-f1336d64fd31', '380c0ad4-8ac0-4fa4-93cf-53fbd98e26ad', '03eb7533-6a71-4cf6-a46f-ef8970e4ef1d', 'company_owned', NULL, 'certified_pre_owned', 'available', 2021, NULL, NULL, 'automatic', 'petrol', 27000, 'White', 5, 'Refined executive sedan that is certified, inspected and ready to drive.', true, NULL, '2026-11-24 10:43:45.362983+01', '2026-11-24 10:43:45.362983+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('2d28d4c9-0b76-4ef9-85ec-0109b8770aa9', 'CAR-0021', 'a6f45f12-56f4-4a3e-bae6-aaa282226f7c', '0c965efa-a4e7-4fa5-8e3b-15686abe23de', 'e48bf223-be20-4c0e-8140-339e273323a1', 'company_owned', NULL, 'used', 'available', 2022, NULL, NULL, 'automatic', 'petrol', 21000, 'Red', 5, 'Stylish crossover with car-like handling and SUV practicality.', true, NULL, '2026-11-24 10:43:45.382295+01', '2026-11-24 10:43:45.382295+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('2a81b5c6-9794-4fc6-958a-533ee18ed2a6', 'CAR-0022', '3ba19754-23fd-4611-b998-33a6e2d983ef', '53790f5e-5f71-4f82-a28b-52d363a37494', '6927d62c-1870-4127-a2bc-4eaab902e4ad', 'company_owned', NULL, 'used', 'available', 2020, NULL, NULL, 'automatic', 'hybrid', 47000, 'Silver', 5, 'Very fuel-efficient hybrid with low running costs.', true, NULL, '2026-11-24 10:43:45.394588+01', '2026-11-24 10:43:45.394588+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('18689fe0-2906-4e0e-9a6b-01a1a657a135', 'CAR-0024', '6a459f68-928f-48aa-8785-1b752cc8fe0a', 'c21ef1ed-2cd1-4c0f-90ca-19e21dccb362', '54b38422-86b0-4d78-8c4e-8be1631c812a', 'company_owned', NULL, 'used', 'sold', 2022, NULL, NULL, 'automatic', 'diesel', 18000, 'Green', 5, 'Legendary off-roader that is equally at home on tough terrain and city streets.', true, NULL, '2026-11-24 10:43:45.42063+01', '2026-11-25 16:09:55.001+01');
INSERT INTO public.vehicles (id, stock_number, make_id, model_id, category_id, ownership_type, owner_user_id, condition, operational_status, year, vin, registration_number, transmission, fuel_type, mileage_km, color, seats, description, is_active, created_by, created_at, updated_at) VALUES ('77a47f6e-a589-4eb2-b187-cf67ad6537a4', 'CAR-0023', 'd66f82fd-e3aa-4588-abd6-bdac93a9eb5d', 'a529af6e-f4e5-4c28-809b-052f18ffdaf8', '72983f0c-d368-4727-a305-d2214a5201c7', 'company_owned', NULL, 'used', 'sold', 2022, NULL, NULL, 'automatic', 'petrol', 6000, 'Orange', 2, 'Exotic V10 supercar for those who want to make a statement.', true, NULL, '2026-11-24 10:43:45.407581+01', '2026-11-26 11:19:07.041+01');


--
-- TOC entry 5335 (class 0 OID 25249)
-- Dependencies: 248
-- Data for Name: maintenance_records; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5336 (class 0 OID 25273)
-- Dependencies: 249
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5322 (class 0 OID 24964)
-- Dependencies: 235
-- Data for Name: rental_listings; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('4e938903-d9a2-400a-9f39-bf9b494e7a88', '91a872db-ce9f-4f9c-9b36-dd6c63c3f3ac', 'toyota-corolla-2022-car-0001-for-rent', 'Toyota Corolla 2022', 'Reliable and fuel-efficient sedan, ideal for city trips and business travel.', 'self_drive', 45000.00, NULL, NULL, 50000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-20 23:42:14.21+01', NULL, '2026-11-20 23:42:14.213183+01', '2026-11-20 23:42:14.213183+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('a1433e15-6853-47d1-8d35-9f9da0a32795', 'bb19a7c1-1e90-4a28-ba35-dc13c7d6904f', 'honda-cr-v-2021-car-0002-for-rent', 'Honda CR-V 2021', 'Comfortable compact SUV with generous cargo space.', 'self_drive', 65000.00, NULL, NULL, 80000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-20 23:42:14.411+01', NULL, '2026-11-20 23:42:14.413753+01', '2026-11-20 23:42:14.413753+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('0aa9201f-0ba2-41e4-b8b2-2c93333b7365', '3161c499-55d7-4455-a136-6ad13125c765', 'toyota-hilux-2022-car-0003-for-rent', 'Toyota Hilux 2022', 'Tough pickup for hauling, work projects and long-distance trips.', 'self_drive', 85000.00, NULL, NULL, 100000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-20 23:42:14.461+01', NULL, '2026-11-20 23:42:14.462831+01', '2026-11-20 23:42:14.462831+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('7df90157-d39d-4511-8528-128cda889261', 'e2881c21-3154-43fd-8a89-5442906e2d38', 'toyota-sienna-2021-car-0004-for-rent', 'Toyota Sienna 2021', 'Spacious family van with comfortable seating for up to seven.', 'self_drive', 95000.00, NULL, NULL, 100000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-20 23:42:14.487+01', NULL, '2026-11-20 23:42:14.488774+01', '2026-11-20 23:42:14.488774+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('45426440-ba1e-44fb-ae18-f40489695bad', 'b85ec068-d94d-40b7-b713-10cc2ff47064', 'mercedes-benz-e-class-2021-car-0005-for-rent', 'Mercedes-Benz E-Class 2021', 'Executive sedan with a professional chauffeur for events and corporate travel.', 'chauffeur', 150000.00, NULL, NULL, 0.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-20 23:42:14.512+01', NULL, '2026-11-20 23:42:14.513792+01', '2026-11-20 23:42:14.513792+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('d75a9044-c376-48db-bbb0-34a15f34037e', '40adac0a-9538-4b7a-9214-af248f7b79dd', 'lexus-rx-350-2022-car-0006-for-rent', 'Lexus RX 350 2022', 'Premium SUV that combines space, power and first-class comfort.', 'self_drive', 180000.00, NULL, NULL, 200000.00, 'NGN', NULL, 2, NULL, 'published', '2026-11-20 23:42:14.59+01', NULL, '2026-11-20 23:42:14.59193+01', '2026-11-20 23:42:14.59193+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('2255cc0f-4ce4-4fd6-ab5b-3e45077dfccb', 'cb135a90-b2ea-4d2c-b268-9c5283fdb98c', 'toyota-hiace-2022-car-0011-for-rent', 'Toyota Hiace 2022', 'Roomy 14-seater bus for group trips, tours and team transport.', 'self_drive', 120000.00, NULL, NULL, 150000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-24 10:43:45.088+01', NULL, '2026-11-24 10:43:45.092553+01', '2026-11-24 10:43:45.092553+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('20681afc-9934-4c6f-ab58-1fe7f2f216c4', 'a4da4d87-1f1e-43dd-aa69-30f3884048ad', 'hyundai-elantra-2022-car-0012-for-rent', 'Hyundai Elantra 2022', 'Economical, easy-to-drive compact sedan for daily city use.', 'self_drive', 40000.00, NULL, NULL, 40000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-24 10:43:45.232+01', NULL, '2026-11-24 10:43:45.236825+01', '2026-11-24 10:43:45.236825+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('c3d8d8fb-56c0-4609-9bb6-4fc9abc83998', '286a4b72-70e1-4e98-9484-b6da1af5d381', 'toyota-land-cruiser-prado-2021-car-0013-for-rent', 'Toyota Land Cruiser Prado 2021', 'Capable seven-seat SUV that handles city streets and long roads with ease.', 'self_drive', 130000.00, NULL, NULL, 150000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-24 10:43:45.262+01', NULL, '2026-11-24 10:43:45.267195+01', '2026-11-24 10:43:45.267195+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('c062156c-c2af-43a1-9775-83f991e577cd', '71dae500-21a1-4dc3-829b-d9ced6f0df88', 'tesla-model-3-2022-car-0014-for-rent', 'Tesla Model 3 2022', 'Quiet, fast and zero-emission electric sedan with low running costs.', 'self_drive', 140000.00, NULL, NULL, 150000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-24 10:43:45.279+01', NULL, '2026-11-24 10:43:45.283415+01', '2026-11-24 10:43:45.283415+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('37996233-0ce1-4383-b0cf-3bb1b12d7231', 'df969f55-d3e8-4351-aabb-c93b9978e158', 'mercedes-benz-s-class-2022-car-0015-for-rent', 'Mercedes-Benz S-Class 2022', 'Flagship luxury sedan with a professional chauffeur for VIP and corporate travel.', 'chauffeur', 250000.00, NULL, NULL, 0.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-24 10:43:45.291+01', NULL, '2026-11-24 10:43:45.295354+01', '2026-11-24 10:43:45.295354+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('1e439f88-b82e-4121-a37e-1075b1ee9d16', 'f219dfac-dac7-4365-91a6-69ec8bb52ebb', 'toyota-land-cruiser-v8-2020-car-0016-for-rent', 'Toyota Land Cruiser V8 2020', 'Full-size SUV with seating for eight and plenty of cargo space.', 'self_drive', 220000.00, NULL, NULL, 250000.00, 'NGN', NULL, 2, NULL, 'published', '2026-11-24 10:43:45.305+01', NULL, '2026-11-24 10:43:45.309456+01', '2026-11-24 10:43:45.309456+01');
INSERT INTO public.rental_listings (id, vehicle_id, slug, title, description, rental_type, daily_rate, weekly_rate, monthly_rate, security_deposit, currency, pickup_instructions, minimum_rental_days, maximum_rental_days, status, published_at, created_by, created_at, updated_at) VALUES ('9e31a5dc-843a-4d12-a60c-78a611e2520a', 'b0e6f66e-ec24-4dea-a8e1-14c497403b06', 'mini-cooper-convertible-2021-car-0017-for-rent', 'Mini Cooper Convertible 2021', 'Fun open-top car for scenic drives and weekend getaways.', 'self_drive', 110000.00, NULL, NULL, 120000.00, 'NGN', NULL, 1, NULL, 'published', '2026-11-24 10:43:45.319+01', NULL, '2026-11-24 10:43:45.323235+01', '2026-11-24 10:43:45.323235+01');


--
-- TOC entry 5328 (class 0 OID 25107)
-- Dependencies: 241
-- Data for Name: rental_bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.rental_bookings (id, booking_number, customer_id, listing_id, vehicle_id, rental_type, status, currency, pickup_at, return_at, actual_pickup_at, actual_return_at, pickup_location, return_location, daily_rate, rental_days, rental_amount, security_deposit, discount_amount, extra_charges, total_amount, driver_name, driver_phone, driver_license_document_id, customer_note, confirmed_at, cancelled_at, completed_at, created_by, created_at, updated_at) VALUES ('4f815fef-7e3f-4a19-bc69-8d535595e5c2', 'BKG-20261124-15E0A4', '3096cdd7-3f6b-4b81-8cb2-3ddc1ce2f6c1', 'd75a9044-c376-48db-bbb0-34a15f34037e', '40adac0a-9538-4b7a-9214-af248f7b79dd', 'self_drive', 'paid', 'NGN', '2026-11-24 10:30:00+01', '2026-11-30 10:30:00+01', NULL, NULL, 'Lekki', 'Lekki', 180000.00, 6, 1080000.00, 200000.00, 0.00, 0.00, 1280000.00, NULL, NULL, NULL, NULL, '2026-11-24 10:09:22.382+01', NULL, NULL, 'fc82ecfa-1217-4265-8fbd-455525130bbf', '2026-11-24 10:09:22.051791+01', '2026-11-24 10:09:22.382+01');


--
-- TOC entry 5326 (class 0 OID 25060)
-- Dependencies: 239
-- Data for Name: sales_orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sales_orders (id, order_number, customer_id, status, currency, subtotal, discount_amount, tax_amount, delivery_fee, total_amount, customer_note, created_by, confirmed_at, completed_at, cancelled_at, created_at, updated_at) VALUES ('fefc57f7-02ce-4e75-863f-a0aeff7c02e0', 'ORD-20261124-594753', '3096cdd7-3f6b-4b81-8cb2-3ddc1ce2f6c1', 'paid', 'NGN', 75000000.00, 0.00, 0.00, 0.00, 75000000.00, NULL, 'fc82ecfa-1217-4265-8fbd-455525130bbf', '2026-11-24 10:03:27.114+01', NULL, NULL, '2026-11-24 10:03:26.015999+01', '2026-11-24 10:03:27.114+01');
INSERT INTO public.sales_orders (id, order_number, customer_id, status, currency, subtotal, discount_amount, tax_amount, delivery_fee, total_amount, customer_note, created_by, confirmed_at, completed_at, cancelled_at, created_at, updated_at) VALUES ('c11bd234-6b61-4ef2-9612-9c55119a11db', 'ORD-20261125-ABE64C', '495b45e3-873d-4ade-8768-894a19cf4b47', 'paid', 'NGN', 95000000.00, 0.00, 0.00, 0.00, 95000000.00, NULL, '81c2b638-9674-42e2-a100-243d66578f78', '2026-11-25 16:09:54.969+01', NULL, NULL, '2026-11-25 16:09:54.203952+01', '2026-11-25 16:09:54.969+01');
INSERT INTO public.sales_orders (id, order_number, customer_id, status, currency, subtotal, discount_amount, tax_amount, delivery_fee, total_amount, customer_note, created_by, confirmed_at, completed_at, cancelled_at, created_at, updated_at) VALUES ('ae6c5f8d-a552-49a8-b614-9150c9958a0c', 'ORD-20261126-1873C0', '495b45e3-873d-4ade-8768-894a19cf4b47', 'paid', 'NGN', 380000000.00, 0.00, 0.00, 0.00, 380000000.00, NULL, '81c2b638-9674-42e2-a100-243d66578f78', '2026-11-26 11:19:07.008+01', NULL, NULL, '2026-11-26 11:19:04.929598+01', '2026-11-26 11:19:07.008+01');


--
-- TOC entry 5332 (class 0 OID 25194)
-- Dependencies: 245
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.payments (id, reference, idempotency_key, sales_order_id, rental_booking_id, method, provider, provider_reference, status, amount, currency, paid_at, received_by, offline_receipt_reference, metadata, created_at, updated_at) VALUES ('40abd288-ae52-4dc9-91bf-72488f494280', 'PAY-20261124-B2D1E7', NULL, 'fefc57f7-02ce-4e75-863f-a0aeff7c02e0', NULL, 'card', 'other', NULL, 'successful', 75000000.00, 'NGN', '2026-11-24 10:03:26.748+01', NULL, NULL, '{"test": true}', '2026-11-24 10:03:26.739535+01', '2026-11-24 10:03:26.739535+01');
INSERT INTO public.payments (id, reference, idempotency_key, sales_order_id, rental_booking_id, method, provider, provider_reference, status, amount, currency, paid_at, received_by, offline_receipt_reference, metadata, created_at, updated_at) VALUES ('68530eb4-e728-434e-96fa-eb9ade850b06', 'PAY-20261124-D1BD3D', NULL, NULL, '4f815fef-7e3f-4a19-bc69-8d535595e5c2', 'card', 'other', NULL, 'successful', 1280000.00, 'NGN', '2026-11-24 10:09:22.373+01', NULL, NULL, '{"test": true}', '2026-11-24 10:09:22.36782+01', '2026-11-24 10:09:22.36782+01');
INSERT INTO public.payments (id, reference, idempotency_key, sales_order_id, rental_booking_id, method, provider, provider_reference, status, amount, currency, paid_at, received_by, offline_receipt_reference, metadata, created_at, updated_at) VALUES ('5dd9d77a-85b1-48ad-8e5f-264c7855d320', 'PAY-20261125-F01E59', NULL, 'c11bd234-6b61-4ef2-9612-9c55119a11db', NULL, 'card', 'other', NULL, 'successful', 95000000.00, 'NGN', '2026-11-25 16:09:54.806+01', NULL, NULL, '{"test": true}', '2026-11-25 16:09:54.801053+01', '2026-11-25 16:09:54.801053+01');
INSERT INTO public.payments (id, reference, idempotency_key, sales_order_id, rental_booking_id, method, provider, provider_reference, status, amount, currency, paid_at, received_by, offline_receipt_reference, metadata, created_at, updated_at) VALUES ('51716003-03dd-4148-964d-3002e91979a4', 'PAY-20261126-0C10E7', NULL, 'ae6c5f8d-a552-49a8-b614-9150c9958a0c', NULL, 'card', 'other', NULL, 'successful', 380000000.00, 'NGN', '2026-11-26 11:19:06.637+01', NULL, NULL, '{"test": true}', '2026-11-26 11:19:06.634689+01', '2026-11-26 11:19:06.634689+01');


--
-- TOC entry 5331 (class 0 OID 25179)
-- Dependencies: 244
-- Data for Name: payment_events; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5338 (class 0 OID 40963)
-- Dependencies: 251
-- Data for Name: pending_registrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.pending_registrations (id, email, name, phone, password_hash, otp_hash, expires_at, last_sent_at, attempts, created_at) VALUES ('62cf7fa8-d180-4665-aadd-935bd7881574', 'josephbraimah68@gmail.com', 'Joseph', NULL, '$2b$12$xFaYeyenM.SN7bQ5NQDvQesoMAy9AcGfJiSjGx9Zzs9w6PK7IR.L2', 'c200a973745ada4a717e42d73075e9a37cf7d534ba7433f306380611f0d1ee1c', '2026-12-12 04:43:32.449+01', '2026-12-12 04:33:32.449+01', 0, '2026-12-12 04:33:32.454745+01');


--
-- TOC entry 5333 (class 0 OID 25219)
-- Dependencies: 246
-- Data for Name: refunds; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5327 (class 0 OID 25093)
-- Dependencies: 240
-- Data for Name: rental_agreements; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5330 (class 0 OID 25161)
-- Dependencies: 243
-- Data for Name: rental_inspections; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5329 (class 0 OID 25148)
-- Dependencies: 242
-- Data for Name: rental_inspection_images; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5323 (class 0 OID 24996)
-- Dependencies: 236
-- Data for Name: sale_listings; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('fe57fc7e-ea0d-4708-9cee-d7d90272bda9', '2283ef99-e149-4c7d-9637-8986eb6a1255', 'toyota-camry-2020-car-0007-for-sale', 'Toyota Camry 2020', 'Well-maintained Camry with full service history.', 14500000.00, 'NGN', 'published', '2026-11-20 23:42:14.636+01', NULL, '2026-11-20 23:42:14.637435+01', '2026-11-20 23:42:14.637435+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('93e3b8fb-3d85-4060-b571-baffb805c8d6', 'd1e3c7c5-5993-416b-b724-36dd201b3286', 'lexus-es-350-2021-car-0008-for-sale', 'Lexus ES 350 2021', 'Smooth, quiet luxury sedan, certified and inspected.', 28000000.00, 'NGN', 'published', '2026-11-20 23:42:14.703+01', NULL, '2026-11-20 23:42:14.704522+01', '2026-11-20 23:42:14.704522+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('8d79eb17-6771-497f-abd1-bd4eb7f473c4', 'bd2fbee4-2872-4232-96bf-9dafc49955a2', 'mercedes-benz-gle-450-2022-car-0009-for-sale', 'Mercedes-Benz GLE 450 2022', 'Powerful and refined luxury SUV with a full feature pack.', 62000000.00, 'NGN', 'published', '2026-11-20 23:42:14.721+01', NULL, '2026-11-20 23:42:14.722347+01', '2026-11-20 23:42:14.722347+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('4187f99f-f83c-4b53-bad3-27b6f8a0b17c', '61e3e76f-f9c1-4b64-8fe5-26a31bdfb934', 'ford-mustang-gt-2023-car-0010-for-sale', 'Ford Mustang GT 2023', 'Brand new V8 coupe built for an exciting driving experience.', 75000000.00, 'NGN', 'completed', '2026-11-20 23:42:14.748+01', NULL, '2026-11-20 23:42:14.749563+01', '2026-11-24 10:03:27.139+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('2cbfe531-fa03-424e-9d3a-97334563acdd', '2e8431e4-8f02-4d16-8442-1d5f4cef2189', 'volkswagen-golf-gti-2021-car-0018-for-sale', 'Volkswagen Golf GTI 2021', 'Sporty hot hatch that is practical enough for every day.', 22000000.00, 'NGN', 'published', '2026-11-24 10:43:45.332+01', NULL, '2026-11-24 10:43:45.336464+01', '2026-11-24 10:43:45.336464+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('2d691ae5-e042-4656-acb1-caac536becca', '60dc733e-e628-4814-aac9-9bae3a929df1', 'ford-ranger-2022-car-0019-for-sale', 'Ford Ranger 2022', 'Strong double-cab pickup built for work and weekend adventures.', 38000000.00, 'NGN', 'published', '2026-11-24 10:43:45.343+01', NULL, '2026-11-24 10:43:45.348041+01', '2026-11-24 10:43:45.348041+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('41606046-493f-45e5-9f8a-02564e79829e', '4c687631-a749-410c-908f-89b4db63b717', 'bmw-3-series-2021-car-0020-for-sale', 'BMW 3 Series 2021', 'Refined executive sedan that is certified, inspected and ready to drive.', 26000000.00, 'NGN', 'published', '2026-11-24 10:43:45.36+01', NULL, '2026-11-24 10:43:45.364881+01', '2026-11-24 10:43:45.364881+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('de44e024-106c-4946-af2b-8ac71524a5c2', '2d28d4c9-0b76-4ef9-85ec-0109b8770aa9', 'kia-sportage-2022-car-0021-for-sale', 'Kia Sportage 2022', 'Stylish crossover with car-like handling and SUV practicality.', 21000000.00, 'NGN', 'published', '2026-11-24 10:43:45.38+01', NULL, '2026-11-24 10:43:45.38441+01', '2026-11-24 10:43:45.38441+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('9f1b8379-0b98-456f-a1b6-af3282a687c8', '2a81b5c6-9794-4fc6-958a-533ee18ed2a6', 'toyota-prius-2020-car-0022-for-sale', 'Toyota Prius 2020', 'Very fuel-efficient hybrid with low running costs.', 12800000.00, 'NGN', 'published', '2026-11-24 10:43:45.392+01', NULL, '2026-11-24 10:43:45.396354+01', '2026-11-24 10:43:45.396354+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('6995bc42-7b7f-4d29-80f5-29dd3f74c31e', '18689fe0-2906-4e0e-9a6b-01a1a657a135', 'land-rover-defender-110-2022-car-0024-for-sale', 'Land Rover Defender 110 2022', 'Legendary off-roader that is equally at home on tough terrain and city streets.', 95000000.00, 'NGN', 'completed', '2026-11-24 10:43:45.418+01', NULL, '2026-11-24 10:43:45.422611+01', '2026-11-25 16:09:55.004+01');
INSERT INTO public.sale_listings (id, vehicle_id, slug, title, description, asking_price, currency, status, published_at, created_by, created_at, updated_at) VALUES ('f2ec81b0-8c5a-4641-8e7d-2a3dfa8bc460', '77a47f6e-a589-4eb2-b187-cf67ad6537a4', 'lamborghini-huracan-2022-car-0023-for-sale', 'Lamborghini Huracan 2022', 'Exotic V10 supercar for those who want to make a statement.', 380000000.00, 'NGN', 'completed', '2026-11-24 10:43:45.405+01', NULL, '2026-11-24 10:43:45.409733+01', '2026-11-26 11:19:07.043+01');


--
-- TOC entry 5324 (class 0 OID 25019)
-- Dependencies: 237
-- Data for Name: sales_deliveries; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5325 (class 0 OID 25037)
-- Dependencies: 238
-- Data for Name: sales_order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sales_order_items (id, order_id, listing_id, vehicle_id, vehicle_title, stock_number, quantity, unit_price, discount_amount, line_total, created_at) VALUES ('59489ad7-0c53-4d39-a860-b013e77744ec', 'fefc57f7-02ce-4e75-863f-a0aeff7c02e0', '4187f99f-f83c-4b53-bad3-27b6f8a0b17c', '61e3e76f-f9c1-4b64-8fe5-26a31bdfb934', 'Ford Mustang GT 2023', 'CAR-0010', 1, 75000000.00, 0.00, 75000000.00, '2026-11-24 10:03:26.015999+01');
INSERT INTO public.sales_order_items (id, order_id, listing_id, vehicle_id, vehicle_title, stock_number, quantity, unit_price, discount_amount, line_total, created_at) VALUES ('5997cb04-321c-478c-af70-b6812250aae2', 'c11bd234-6b61-4ef2-9612-9c55119a11db', '6995bc42-7b7f-4d29-80f5-29dd3f74c31e', '18689fe0-2906-4e0e-9a6b-01a1a657a135', 'Land Rover Defender 110 2022', 'CAR-0024', 1, 95000000.00, 0.00, 95000000.00, '2026-11-25 16:09:54.203952+01');
INSERT INTO public.sales_order_items (id, order_id, listing_id, vehicle_id, vehicle_title, stock_number, quantity, unit_price, discount_amount, line_total, created_at) VALUES ('d9711ec9-724f-44be-b48f-f06182a3f53a', 'ae6c5f8d-a552-49a8-b614-9150c9958a0c', 'f2ec81b0-8c5a-4641-8e7d-2a3dfa8bc460', '77a47f6e-a589-4eb2-b187-cf67ad6537a4', 'Lamborghini Huracan 2022', 'CAR-0023', 1, 380000000.00, 0.00, 380000000.00, '2026-11-26 11:19:04.929598+01');


--
-- TOC entry 5313 (class 0 OID 24843)
-- Dependencies: 226
-- Data for Name: user_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.user_sessions (id, user_id, token_hash, expires_at, revoked_at, created_at) VALUES ('d9b9fc28-4867-4d87-9a49-243b5cc100da', '81c2b638-9674-42e2-a100-243d66578f78', '9243e0609a6222308dc0d6368f24859363adfc29d9da8c8fb2538128b66bb347', '2026-11-29 10:33:37+01', NULL, '2026-11-28 10:33:37.831738+01');
INSERT INTO public.user_sessions (id, user_id, token_hash, expires_at, revoked_at, created_at) VALUES ('253b0b0a-871c-48e3-a80f-43c62b043f5a', 'fc82ecfa-1217-4265-8fbd-455525130bbf', '16d8e0b253efafb43dc7b82582dcb937b921aaba180e7fef41a694753b01fe21', '2026-11-29 10:36:08+01', NULL, '2026-11-28 10:36:08.267239+01');
INSERT INTO public.user_sessions (id, user_id, token_hash, expires_at, revoked_at, created_at) VALUES ('1f010367-5a64-4c4c-aa69-929d9e075b42', 'fc82ecfa-1217-4265-8fbd-455525130bbf', '23f0365da0b03cf9b860c8c4b769c2ba193128160e5b8b64acf68cd49b4d03c5', '2026-12-13 00:54:43+01', NULL, '2026-12-12 00:54:43.565885+01');
INSERT INTO public.user_sessions (id, user_id, token_hash, expires_at, revoked_at, created_at) VALUES ('67b57dfe-64f4-492e-a02c-c78f301786c1', 'fc82ecfa-1217-4265-8fbd-455525130bbf', '73ad0940c2a7edfb234c0608f74a0300efa2cee854089a85e2ceafba373a19e9', '2026-12-13 00:55:00+01', NULL, '2026-12-12 00:55:00.90083+01');
INSERT INTO public.user_sessions (id, user_id, token_hash, expires_at, revoked_at, created_at) VALUES ('8c53c601-0ab7-4b14-bd85-dd3e555661c5', 'fc82ecfa-1217-4265-8fbd-455525130bbf', '2f5c4b94dd0f2a3e93bde1d9570b834981fd5260e9ebcbecb62012b825c612c8', '2026-12-13 00:56:15+01', '2026-12-12 00:57:32.465+01', '2026-12-12 00:56:15.40507+01');
INSERT INTO public.user_sessions (id, user_id, token_hash, expires_at, revoked_at, created_at) VALUES ('64d4f05b-e17e-4e2a-8749-212b6f59b146', 'c0b5455e-a017-4261-86c7-aa0141986b2e', 'e0dffa80c23290616d47e85550a108673bdd9c9646d6dfefde23bcf83f80c934', '2026-12-13 09:20:06+01', '2026-12-12 09:20:35.959+01', '2026-12-12 09:20:06.702877+01');


--
-- TOC entry 5315 (class 0 OID 24868)
-- Dependencies: 228
-- Data for Name: vehicle_documents; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5317 (class 0 OID 24887)
-- Dependencies: 230
-- Data for Name: vehicle_features; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5316 (class 0 OID 24882)
-- Dependencies: 229
-- Data for Name: vehicle_feature_assignments; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5318 (class 0 OID 24896)
-- Dependencies: 231
-- Data for Name: vehicle_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('fe44a274-f040-4b3f-8960-5977cab15ab0', 'bd2fbee4-2872-4232-96bf-9dafc49955a2', './ford.jpg', 'Mercedes-Benz GLE 450 2022', 0, true, '2026-11-21 15:57:16.083366+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('5ece0dd6-6565-4bd3-8a91-65218d83f8c6', '61e3e76f-f9c1-4b64-8fe5-26a31bdfb934', 'https://images.unsplash.com/photo-1547744152-14d985cb937f?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', 'Ford', 0, true, '2026-11-21 02:03:55.595655+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('1ac3427b-d85f-4ee8-b861-0f8b35c42f59', '91a872db-ce9f-4f9c-9b36-dd6c63c3f3ac', 'https://images.unsplash.com/photo-1626072557464-90403d788e8d?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3Dv', 'Toyota Corolla 2022', 0, true, '2026-11-21 16:53:53.014501+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('f2760861-460c-4030-acb1-d1edca5d8414', 'bb19a7c1-1e90-4a28-ba35-dc13c7d6904f', 'https://images.unsplash.com/photo-1758393544230-1d3672e27d13?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', 'Honda CR-V 2021', 0, true, '2026-11-21 16:53:53.067881+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('f4fe7db8-b44d-4ccd-9592-56d724489104', '3161c499-55d7-4455-a136-6ad13125c765', 'https://images.unsplash.com/photo-1758393544230-1d3672e27d13?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', 'Toyota Hilux 2022', 0, true, '2026-11-21 16:53:53.084323+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('dbf863cd-f2f1-4391-b5c4-71161215e595', 'e2881c21-3154-43fd-8a89-5442906e2d38', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIsGyANNMkmWRo-NDCyzbkPkqMC65v-Pb_1Q&s', 'Toyota Sienna 2021', 0, true, '2026-11-21 16:53:53.10416+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('ce53465e-9228-424e-8ac7-a93d8749f9b7', 'b85ec068-d94d-40b7-b713-10cc2ff47064', 'https://images.unsplash.com/photo-1652453822986-04f70788b118?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', 'Mercedes-Benz E-Class 2021', 0, true, '2026-11-21 16:53:53.119619+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('a0cb8a0a-479b-460b-b0cb-69e64d423316', '40adac0a-9538-4b7a-9214-af248f7b79dd', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzO7PWUd_w25lc47MlReyUioH3YAeH9pmbd9V5uq3vDIK2fslo68js91hW&s=10', 'Lexus RX 350 2022', 0, true, '2026-11-21 16:53:53.14286+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('b17daa55-b730-4c14-b5ca-8a9efe85626f', '2283ef99-e149-4c7d-9637-8986eb6a1255', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_fI_8dAC1Vy2yitq5SOvwwg1hg2c-0Y_ys-7rxSIGOwHb89anjtQpbL7z&s=10', 'Toyota Camry 2020', 0, true, '2026-11-21 16:53:53.160352+01');
INSERT INTO public.vehicle_images (id, vehicle_id, storage_key, alt_text, sort_order, is_primary, created_at) VALUES ('e0e93372-b182-4165-8da0-34237b03628b', 'd1e3c7c5-5993-416b-b724-36dd201b3286', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf-rAexf2komct-tgwUijZ8dLwOCznV8UUbtFZ37iAqmIBuZghHo1SjbQ8&s=10', 'Lexus ES 350 2021', 0, true, '2026-11-21 16:53:53.176701+01');


--
-- TOC entry 5337 (class 0 OID 25287)
-- Dependencies: 250
-- Data for Name: vehicle_status_history; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5344 (class 0 OID 0)
-- Dependencies: 220
-- Name: __drizzle_migrations_id_seq; Type: SEQUENCE SET; Schema: drizzle; Owner: postgres
--

SELECT pg_catalog.setval('drizzle.__drizzle_migrations_id_seq', 1, true);


-- Completed on 2026-12-18 14:13:00

--
-- PostgreSQL database dump complete
--

\unrestrict k9ClTEdAiwOJZOdGvKeOLnJq2zeXq9S6u2rDjXUsXcIkc1YGgiQghtwcygircRW

