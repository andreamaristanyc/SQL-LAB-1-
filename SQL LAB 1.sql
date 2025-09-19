DROP DATABASE TikTokDB;
CREATE DATABASE IF NOT EXISTS TikTokDB;
USE TikTokDB;

CREATE TABLE Usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    fecha_registro DATE NOT NULL,
    pais VARCHAR(50) NOT NULL
);
CREATE TABLE Videos (
    id_video INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    titulo VARCHAR(100),
    descripcion TEXT,
    fecha_publicacion DATE NOT NULL,
    duracion INT CHECK (duracion > 0),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);
CREATE TABLE Comentarios (
    id_comentario INT AUTO_INCREMENT PRIMARY KEY,
    id_video INT NOT NULL,
    id_usuario INT NOT NULL,
    texto TEXT NOT NULL,
    fecha_comentario DATE NOT NULL,
    FOREIGN KEY (id_video) REFERENCES Videos(id_video),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);
CREATE TABLE Likes (
    id_like INT AUTO_INCREMENT PRIMARY KEY,
    id_video INT NOT NULL,
    id_usuario INT NOT NULL,
    fecha_like DATE NOT NULL,
    FOREIGN KEY (id_video) REFERENCES Videos(id_video),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);
CREATE TABLE Seguidores (
    id_seguidor INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario_seguidor INT NOT NULL,
    id_usuario_seguido INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    FOREIGN KEY (id_usuario_seguidor) REFERENCES Usuarios(id_usuario),
    FOREIGN KEY (id_usuario_seguido) REFERENCES Usuarios(id_usuario)
);
INSERT INTO Usuarios (nombre_usuario, email, fecha_registro, pais) VALUES
('Merce', 'merce@mail.com', '2023-01-15', 'España'),
('Jacobo', 'jacobo@mail.com', '2023-02-10', 'España'),
('Hugo', 'hugo@mail.com', '2023-03-05', 'España'),
('Pati', 'pati@mail.com', '2023-04-12', 'España'),
('Andrea', 'andrea@mail.com', '2023-05-20', 'España');

INSERT INTO Videos (id_usuario, titulo, descripcion, fecha_publicacion, duracion) VALUES
(1, 'Get Ready With Me', 'Preparándome para salir, GRWM trend', '2023-06-01', 90),
(2, 'Day in My Life', 'Un día completo conmigo, estilo vlog', '2023-06-02', 180),
(3, 'Outfit Inspo', 'Inspiración de outfits para verano', '2023-06-03', 75),
(4, 'Workout Challenge', 'Probando el reto de ejercicio viral', '2023-06-04', 120),
(5, 'Recipe Hack', 'Receta rápida en 10 minutos', '2023-06-05', 150);

INSERT INTO Comentarios (id_video, id_usuario, texto, fecha_comentario) VALUES
(1, 2, 'Me encantó tu estilo, inspiras mucho!', '2023-06-06'),
(2, 1, 'Qué divertido, quiero probar hacerlo igual', '2023-06-07'),
(3, 4, 'Ese outfit está increíble', '2023-06-08'),
(4, 5, 'Necesito intentar ese workout ya!', '2023-06-09'),
(5, 3, 'Wow, la receta quedó deliciosa', '2023-06-10');

INSERT INTO Likes (id_video, id_usuario, fecha_like) VALUES
(1, 3, '2023-06-06'),
(2, 4, '2023-06-07'),
(3, 5, '2023-06-08'),
(4, 1, '2023-06-09'),
(5, 2, '2023-06-10');
 
INSERT INTO Seguidores (id_usuario_seguidor, id_usuario_seguido, fecha_inicio) VALUES
(1, 2, '2023-06-01'),
(2, 3, '2023-06-02'),
(3, 4, '2023-06-03'),
(4, 5, '2023-06-04'),
(5, 1, '2023-06-05');

SELECT * FROM Usuarios;
 
SELECT * FROM Videos;
 
SELECT * FROM Comentarios;
 
SELECT * FROM Likes;
 
SELECT * FROM Seguidores;

SELECT V.titulo, COUNT(L.id_like) AS total_likes
FROM Videos V
LEFT JOIN Likes L ON V.id_video = L.id_video
GROUP BY V.id_video
ORDER BY total_likes DESC;

SELECT U.nombre_usuario AS seguidor
FROM Seguidores S
JOIN Usuarios U ON S.id_usuario_seguidor = U.id_usuario
WHERE S.id_usuario_seguido = (
    SELECT id_usuario FROM Usuarios WHERE nombre_usuario = 'Jacobo'
);

SELECT U.nombre_usuario, COUNT(C.id_comentario) AS total_comentarios
FROM Usuarios U
JOIN Comentarios C ON U.id_usuario = C.id_usuario
GROUP BY U.id_usuario
ORDER BY total_comentarios DESC;
 