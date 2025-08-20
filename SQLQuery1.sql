CREATE TABLE Atores (
    Id INT PRIMARY KEY IDENTITY(1,1),
    PrimeiroNome VARCHAR(50) NOT NULL,
    UltimoNome VARCHAR(50) NOT NULL,
    Genero VARCHAR(20) NOT NULL
);

CREATE TABLE Filmes (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(100) NOT NULL,
    Ano INT NOT NULL,
    Duracao INT NULL
);

CREATE TABLE Generos (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Genero VARCHAR(50) NOT NULL
);

CREATE TABLE FilmesGenero (
    Id INT PRIMARY KEY IDENTITY(1,1),
    IdGenero INT NOT NULL,
    IdFilme INT NOT NULL,
    FOREIGN KEY (IdGenero) REFERENCES Generos(Id),
    FOREIGN KEY (IdFilme) REFERENCES Filmes(Id)
);

CREATE TABLE ElencoFilme (
    Id INT PRIMARY KEY IDENTITY(1,1),
    IdAtor INT NOT NULL,
    IdFilme INT NOT NULL,
    Papel VARCHAR(50),
    FOREIGN KEY (IdAtor) REFERENCES Atores(Id),
    FOREIGN KEY (IdFilme) REFERENCES Filmes(Id)
);


--1 - Buscar o nome e ano dos filmes
SELECT Filmes.Nome, Filmes.Ano 
FROM Filmes

--2 - Buscar o nome e ano dos filmes, ordenados por ordem crescente pelo ano
SELECT Filmes.Nome, Filmes.Ano
FROM Filmes
ORDER BY Ano ASC;

--3 - Buscar pelo filme de volta para o futuro, trazendo o nome, ano e a duração
SELECT Filmes.Nome, Filmes.Ano, Filmes.Duracao
FROM Filmes
WHERE Filmes.Nome = 'De Volta para o Futuro'

--4 - Buscar os filmes lançados em 1997
SELECT Filmes.Nome, Filmes.Ano
FROM Filmes
WHERE Filmes.Ano = 1997

--5 - Buscar os filmes lançados APÓS o ano 2000
SELECT Filmes.Nome, Filmes.Ano
FROM Filmes
WHERE Filmes.Ano > 2000

--6 - Buscar os filmes com a duracao maior que 100 e menor que 150, ordenando pela duracao em ordem crescente
SELECT Filmes.Nome, Filmes.Duracao
FROM Filmes
WHERE 100 < Filmes.Duracao AND 150 > Filmes.Duracao

--7 - Buscar a quantidade de filmes lançadas no ano, agrupando por ano, ordenando pela duracao em ordem decrescente
SELECT Ano, COUNT(*) AS QtdFilmes
FROM Filmes
GROUP BY Ano
ORDER BY QtdFilmes DESC;


--8 - Buscar os Atores do gênero masculino, retornando o PrimeiroNome, UltimoNome
SELECT Atores.PrimeiroNome, Atores.UltimoNome
FROM Atores
WHERE Genero = 'Masculino';


--9 - Buscar os Atores do gênero feminino, retornando o PrimeiroNome, UltimoNome, e ordenando pelo PrimeiroNome
SELECT Atores.PrimeiroNome, Atores.UltimoNome
FROM Atores
WHERE Genero = 'Feminino'
ORDER BY Atores.PrimeiroNome ASC;

--10 - Buscar o nome do filme e o gênero
SELECT Filmes.Nome AS Filme, Generos.Genero
FROM Filmes
INNER JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
INNER JOIN Generos ON Generos.Id = FilmesGenero.IdGenero;


--11 - Buscar o nome do filme e o gênero do tipo "Mistério"
SELECT Filmes.Nome AS Filme, Generos.Genero
FROM Filmes
INNER JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
INNER JOIN Generos ON Generos.Id = FilmesGenero.IdGenero
WHERE Generos.Genero = 'Mistério';


--12 - Buscar o nome do filme e os atores, trazendo o PrimeiroNome, UltimoNome e seu Papel
SELECT Filmes.Nome AS Filme, Atores.PrimeiroNome, Atores.UltimoNome, ElencoFilme.Papel
FROM ElencoFilme
INNER JOIN Filmes ON ElencoFilme.IdFilme = Filmes.Id
INNER JOIN Atores ON ElencoFilme.IdAtor = Atores.Id;


-- atores
INSERT INTO Atores (PrimeiroNome, UltimoNome, Genero) VALUES
('Michael', 'Fox', 'Masculino'),
('Christopher', 'Lloyd', 'Masculino'),
('Kate', 'Winslet', 'Feminino'),
('Leonardo', 'DiCaprio', 'Masculino'),
('Tom', 'Hanks', 'Masculino'),
('Natalie', 'Portman', 'Feminino');

-- filmes
INSERT INTO Filmes (Nome, Ano, Duracao) VALUES
('De Volta para o Futuro', 1985, 116),
('Titanic', 1997, 195),
('O Senhor dos Anéis', 2001, 178),
('A Origem', 2010, 148),
('Interestelar', 2014, 169),
('Forrest Gump', 1994, 142);



-- Generos
INSERT INTO Generos (Genero) VALUES
('Aventura'),
('Romance'),
('Mistério'),
('Drama'),
('Ficção Científica');

-- Filmes Genero
INSERT INTO FilmesGenero (IdGenero, IdFilme) VALUES
(1, 1),
(2, 2),
(1, 3),
(3, 4), 
(5, 5), 
(4, 6);


-- Elenco filme
INSERT INTO ElencoFilme (IdAtor, IdFilme, Papel) VALUES
(1, 1, 'Marty McFly'),
(2, 1, 'Dr. Emmett Brown'),
(3, 2, 'Rose'),
(4, 2, 'Jack'),
(5, 6, 'Forrest Gump'),
(6, 5, 'Murph');
