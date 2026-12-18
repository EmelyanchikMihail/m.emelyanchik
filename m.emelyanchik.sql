SET client_encoding = 'UTF8';

DROP DATABASE IF EXISTS "m.emelyanchik";

CREATE DATABASE "m.emelyanchik" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C';

\connect "m.emelyanchik"
SET client_encoding = 'UTF8';

CREATE TABLE artist (
    artist_id bigint GENERATED ALWAYS AS IDENTITY,
    name text NOT NULL,
    country text NOT NULL
);

CREATE TABLE album (
    album_id bigint GENERATED ALWAYS AS IDENTITY,
    artist_id bigint NOT NULL,
    title text NOT NULL,
    release_year smallint NOT NULL
);

CREATE TABLE app_user (
    app_user_id bigint GENERATED ALWAYS AS IDENTITY,
    username text NOT NULL,
    email text NOT NULL,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE track (
    track_id bigint GENERATED ALWAYS AS IDENTITY,
    album_id bigint NOT NULL,
    title text NOT NULL,
    duration_seconds integer NOT NULL,
    genre text NOT NULL,
    play_count bigint NOT NULL DEFAULT 0
);

CREATE TABLE playlist (
    playlist_id bigint GENERATED ALWAYS AS IDENTITY,
    app_user_id bigint NOT NULL,
    title text NOT NULL,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_public boolean NOT NULL DEFAULT false
);

CREATE TABLE playlist_track (
    playlist_id bigint NOT NULL,
    track_id bigint NOT NULL,
    added_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COPY public.artist (artist_id, name, country) FROM stdin;
1	Каста	Россия
2	Гуф	Россия
3	Баста	Россия
4	Noize MC	Россия
5	Макс Корж	Беларусь
6	Oxxxymiron	Россия
7	Скриптонит	Казахстан
8	ATL	Россия
9	Хаски	Россия
\.

COPY public.album (album_id, artist_id, title, release_year) FROM stdin;
1	1	Громче воды, выше травы	2002
2	2	Город дорог	2007
3	3	Баста 3	2010
4	4	Новый альбом	2012
5	5	Жить в кайф	2013
6	6	Горгород	2015
7	7	Дом с нормальными явлениями	2015
8	8	Марабу	2015
9	9	Любимые песни (воображаемых) людей	2017
\.

COPY public.app_user (app_user_id, username, email, registered_at) FROM stdin;
1	max	max@example.org	2026-01-03 17:20:00+05
2	sonya	sonya@example.org	2026-01-07 19:00:00+05
3	nik	nik@example.org	2026-01-11 15:15:00+05
4	alina	alina@example.org	2026-01-20 13:10:00+05
5	den	den@example.org	2026-02-01 11:00:00+05
6	rita	rita@example.org	2026-02-07 14:15:00+05
7	gleb	gleb@example.org	2026-02-19 22:10:00+05
8	vera	vera@example.org	2026-03-05 12:45:00+05
9	ilya	ilya@example.org	2026-03-11 23:40:00+05
\.

COPY public.track (track_id, album_id, title, duration_seconds, genre, play_count) FROM stdin;
1	1	На порядок выше	215	Рэп	12000
2	1	Про Макса	244	Рэп	8000
3	2	Вождь	198	Рэп	3400
4	3	Урбан	235	Рэп	18500
5	3	Босанова	204	Рэп	11500
6	4	Вьетнам	242	Рэп-рок	7500
7	4	Бассейн	216	Рэп-рок	11500
8	4	Сам	229	Рэп	1000
9	5	Жить в кайф	191	Поп-рэп	35000
10	5	Мотылёк	207	Поп-рэп	15000
11	6	Где нас нет	266	Рэп	28000
12	6	Переплетено	231	Рэп	22000
13	7	Танцуй сама	198	Рэп	35000
14	8	Марабу	187	Рэп	0
15	9	Панелька	218	Рэп	6200
\.

COPY public.playlist (playlist_id, app_user_id, title, description, created_at, is_public) FROM stdin;
1	1	В дорогу	Музыка для поездок за город	2026-04-01 12:00:00+05	t
2	2	На повторе	\N	2026-04-02 14:00:00+05	t
3	1	Старый рэп	Треки нулевых	2026-04-03 17:00:00+05	t
4	2	Черновик	\N	2026-04-04 16:30:00+05	f
5	1	В дорогу	\N	2026-04-05 11:00:00+05	f
6	3	В дорогу	По пути в университет	2026-04-06 10:00:00+05	t
7	2	Утро	Для ранних подъёмов	2026-04-07 09:10:00+05	t
8	4	Вечер	\N	2026-04-09 21:25:00+05	t
9	4	Пробежка	Ритмичные треки	2026-04-10 12:00:00+05	t
10	5	В наушниках	\N	2026-04-11 18:00:00+05	f
11	5	Новые находки	\N	2026-04-12 19:00:00+05	t
12	6	Для друзей	Подборка на выходные	2026-04-13 20:20:00+05	t
13	6	Концерт	\N	2026-04-15 21:10:00+05	f
14	7	Лето	\N	2026-04-17 22:00:00+05	t
15	8	Ночной город	Спокойный рэп	2026-04-20 00:00:00+05	f
\.

COPY public.playlist_track (playlist_id, track_id, added_at) FROM stdin;
1	9	2026-04-01 12:00:00+05
1	13	2026-04-01 12:15:00+05
1	11	2026-04-02 12:00:00+05
2	4	2026-04-02 15:00:00+05
2	9	2026-04-04 16:10:00+05
3	1	2026-04-03 17:30:00+05
3	3	2026-04-03 18:00:00+05
4	12	2026-04-04 16:35:00+05
6	13	2026-04-06 10:05:00+05
\.

SELECT pg_catalog.setval('public.album_album_id_seq', 9, true);
SELECT pg_catalog.setval('public.app_user_app_user_id_seq', 9, true);
SELECT pg_catalog.setval('public.artist_artist_id_seq', 9, true);
SELECT pg_catalog.setval('public.playlist_playlist_id_seq', 15, true);
SELECT pg_catalog.setval('public.track_track_id_seq', 15, true);

ALTER TABLE artist
    ADD CONSTRAINT pk_artist PRIMARY KEY (artist_id),
    ADD CONSTRAINT uq_artist_name UNIQUE (name),
    ADD CONSTRAINT ck_artist_name CHECK (name <> ''),
    ADD CONSTRAINT ck_artist_country CHECK (country <> '');

ALTER TABLE album
    ADD CONSTRAINT pk_album PRIMARY KEY (album_id),
    ADD CONSTRAINT uq_album_release UNIQUE (artist_id, title, release_year),
    ADD CONSTRAINT ck_album_title CHECK (title <> ''),
    ADD CONSTRAINT ck_album_year CHECK (release_year >= 1900 AND release_year <= 2100),
    ADD CONSTRAINT fk_album_artist FOREIGN KEY (artist_id) REFERENCES artist (artist_id)
        ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE app_user
    ADD CONSTRAINT pk_app_user PRIMARY KEY (app_user_id),
    ADD CONSTRAINT uq_app_user_username UNIQUE (username),
    ADD CONSTRAINT uq_app_user_email UNIQUE (email),
    ADD CONSTRAINT ck_app_user_username CHECK (username <> ''),
    ADD CONSTRAINT ck_app_user_email CHECK (
        email LIKE '_%@_%._%' AND email NOT LIKE '% %' AND email NOT LIKE '%@%@%'
    );

ALTER TABLE track
    ADD CONSTRAINT pk_track PRIMARY KEY (track_id),
    ADD CONSTRAINT uq_track_title UNIQUE (album_id, title),
    ADD CONSTRAINT ck_track_title CHECK (title <> ''),
    ADD CONSTRAINT ck_track_duration CHECK (duration_seconds > 0),
    ADD CONSTRAINT ck_track_genre CHECK (genre <> ''),
    ADD CONSTRAINT ck_track_plays CHECK (play_count >= 0),
    ADD CONSTRAINT fk_track_album FOREIGN KEY (album_id) REFERENCES album (album_id)
        ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE playlist
    ADD CONSTRAINT pk_playlist PRIMARY KEY (playlist_id),
    ADD CONSTRAINT ck_playlist_title CHECK (title <> ''),
    ADD CONSTRAINT ck_playlist_description CHECK (description <> ''),
    ADD CONSTRAINT fk_playlist_user FOREIGN KEY (app_user_id) REFERENCES app_user (app_user_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    ADD CONSTRAINT ex_playlist_public_title EXCLUDE USING btree (
        app_user_id WITH =,
        title WITH =
    ) WHERE (is_public);

ALTER TABLE playlist_track
    ADD CONSTRAINT pk_playlist_track PRIMARY KEY (playlist_id, track_id),
    ADD CONSTRAINT fk_playlist_track_playlist FOREIGN KEY (playlist_id) REFERENCES playlist (playlist_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    ADD CONSTRAINT fk_playlist_track_track FOREIGN KEY (track_id) REFERENCES track (track_id)
        ON DELETE CASCADE ON UPDATE CASCADE;

CREATE INDEX ix_playlist_user ON playlist (app_user_id);
CREATE INDEX ix_playlist_track_track ON playlist_track (track_id);
CREATE INDEX ix_track_duration ON track (duration_seconds, track_id);
CREATE INDEX ix_track_plays ON track (play_count DESC, track_id);
CREATE INDEX ix_album_year ON album (release_year, album_id);
