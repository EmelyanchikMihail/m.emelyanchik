BEGIN;

CREATE TABLE artist (
    artist_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_artist PRIMARY KEY,
    name text NOT NULL,
    country text NOT NULL,
    CONSTRAINT uq_artist_name UNIQUE (name),
    CONSTRAINT ck_artist_name CHECK (name <> ''),
    CONSTRAINT ck_artist_country CHECK (country <> '')
);

CREATE TABLE album (
    album_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_album PRIMARY KEY,
    artist_id bigint NOT NULL,
    title text NOT NULL,
    release_year smallint NOT NULL,
    CONSTRAINT uq_album_release UNIQUE (artist_id, title, release_year),
    CONSTRAINT ck_album_title CHECK (title <> ''),
    CONSTRAINT ck_album_year CHECK (release_year >= 1900 AND release_year <= 2100),
    CONSTRAINT fk_album_artist FOREIGN KEY (artist_id) REFERENCES artist (artist_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE app_user (
    app_user_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_app_user PRIMARY KEY,
    username text NOT NULL,
    email text NOT NULL,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_app_user_username UNIQUE (username),
    CONSTRAINT uq_app_user_email UNIQUE (email),
    CONSTRAINT ck_app_user_username CHECK (username <> ''),
    CONSTRAINT ck_app_user_email CHECK (
        email LIKE '_%@_%._%' AND email NOT LIKE '% %' AND email NOT LIKE '%@%@%'
    )
);

CREATE TABLE track (
    track_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_track PRIMARY KEY,
    album_id bigint NOT NULL,
    title text NOT NULL,
    duration_seconds integer NOT NULL,
    genre text NOT NULL,
    play_count bigint NOT NULL DEFAULT 0,
    CONSTRAINT uq_track_title UNIQUE (album_id, title),
    CONSTRAINT ck_track_title CHECK (title <> ''),
    CONSTRAINT ck_track_duration CHECK (duration_seconds > 0),
    CONSTRAINT ck_track_genre CHECK (genre <> ''),
    CONSTRAINT ck_track_plays CHECK (play_count >= 0),
    CONSTRAINT fk_track_album FOREIGN KEY (album_id) REFERENCES album (album_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE playlist (
    playlist_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_playlist PRIMARY KEY,
    app_user_id bigint NOT NULL,
    title text NOT NULL,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_public boolean NOT NULL DEFAULT false,
    CONSTRAINT ck_playlist_title CHECK (title <> ''),
    CONSTRAINT ck_playlist_description CHECK (description <> ''),
    CONSTRAINT fk_playlist_user FOREIGN KEY (app_user_id) REFERENCES app_user (app_user_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ex_playlist_public_title EXCLUDE USING btree (
        app_user_id WITH =,
        title WITH =
    ) WHERE (is_public)
);

CREATE TABLE playlist_track (
    playlist_id bigint NOT NULL,
    track_id bigint NOT NULL,
    added_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_playlist_track PRIMARY KEY (playlist_id, track_id),
    CONSTRAINT fk_playlist_track_playlist FOREIGN KEY (playlist_id) REFERENCES playlist (playlist_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_playlist_track_track FOREIGN KEY (track_id) REFERENCES track (track_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE INDEX ix_playlist_user ON playlist (app_user_id);
CREATE INDEX ix_playlist_track_track ON playlist_track (track_id);
CREATE INDEX ix_track_duration ON track (duration_seconds, track_id);
CREATE INDEX ix_track_plays ON track (play_count DESC, track_id);
CREATE INDEX ix_album_year ON album (release_year, album_id);

COMMIT;
