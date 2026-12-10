-- Ensure execution inside the target database (change name if different)
USE VehicleRentalDB;
GO

-- 1) Create User table
CREATE TABLE [User] (
    User_ID        VARCHAR(10)   NOT NULL,
    First_Name     NVARCHAR(50)  NOT NULL,
    Last_Name      NVARCHAR(50)  NOT NULL,
    Email          VARCHAR(100)  NOT NULL,
    Created_At     DATETIME2     NOT NULL,
    Gender         VARCHAR(10)   NOT NULL,
    Date_Of_Birth  DATE          NOT NULL,
    Password_Hash  VARCHAR(100)  NOT NULL,
    National_ID    CHAR(14)      NOT NULL,
    CONSTRAINT PK_User PRIMARY KEY (User_ID),
    CONSTRAINT UQ_User_Email UNIQUE (Email),
    CONSTRAINT UQ_User_National_ID UNIQUE (National_ID)
);
GO

-- 2) Insert data into User table
INSERT INTO [User] (
    User_ID, First_Name, Last_Name, Email, Created_At,
    Gender, Date_Of_Birth, Password_Hash, National_ID
)
VALUES
('U001', N'Ahmed', N'Fahmy', 'ahmed.fahmy01@gmail.com', '2024-01-05 09:00:00', 'Male', '1985-01-01', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28501010100014'),
('U002', N'Salma', N'Nassar', 'salma.nassar02@gmail.com', '2024-01-21 10:07:00', 'Female', '1986-04-06', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28604060200025'),
('U003', N'Mohamed', N'Ragab', 'mohamed.ragab03@gmail.com', '2024-02-06 11:14:00', 'Male', '1987-07-11', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28707110300036'),
('U004', N'Menna', N'Ghoneim', 'menna.ghoneim04@gmail.com', '2024-02-22 12:21:00', 'Female', '1988-10-16', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28810160400048'),
('U005', N'Mahmoud', N'Sabry', 'mahmoud.sabry05@gmail.com', '2024-03-09 13:28:00', 'Male', '1989-01-21', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28901210500054'),
('U006', N'Yara', N'El-Gohary', 'yara.elgohary06@gmail.com', '2024-03-25 14:35:00', 'Female', '1990-04-26', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29004260600069'),
('U007', N'Mostafa', N'Hosny', 'mostafa.hosny07@gmail.com', '2024-04-10 15:42:00', 'Male', '1991-07-04', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29107040700075'),
('U008', N'Roqia', N'Yaser', 'roqia.yaser08@gmail.com', '2024-04-26 16:49:00', 'Female', '1992-10-09', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29210090800080'),
('U009', N'Youssef', N'Ibrahim', 'youssef.ibrahim09@gmail.com', '2024-05-12 17:56:00', 'Male', '1993-01-14', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29301140900093'),
('U010', N'Lina', N'Mansour', 'lina.mansour10@gmail.com', '2024-05-28 09:03:00', 'Female', '1994-04-19', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29404191000103'),
('U011', N'Omar', N'Tawfik', 'omar.tawfik11@gmail.com', '2024-06-13 10:10:00', 'Male', '1995-07-24', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29507241100113'),
('U012', N'Aya', N'Zaki', 'aya.zaki12@gmail.com', '2024-06-29 11:17:00', 'Female', '1996-10-02', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29610021200123'),
('U013', N'Ali', N'Kamal', 'ali.kamal13@gmail.com', '2024-07-15 12:24:00', 'Male', '1997-01-07', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29701071300133'),
('U014', N'Mariam', N'El-Sayed', 'mariam.elsayed14@gmail.com', '2024-07-31 13:31:00', 'Female', '1998-04-12', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29804121400142'),
('U015', N'Hassan', N'Fouad', 'hassan.fouad15@gmail.com', '2024-08-16 14:38:00', 'Male', '1999-07-17', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29907171500154'),
('U016', N'Nada', N'Abdel-Aziz', 'nada.abdelaziz16@gmail.com', '2024-09-01 15:45:00', 'Female', '2000-10-22', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30010221600162'),
('U017', N'Tarek', N'El-Masry', 'tarek.elmasry17@gmail.com', '2024-09-17 16:52:00', 'Male', '2001-01-27', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30101271700176'),
('U018', N'Hana', N'Farouk', 'hana.farouk18@gmail.com', '2024-10-03 17:59:00', 'Female', '2002-04-05', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30204051800180'),
('U019', N'Khaled', N'Ramadan', 'khaled.ramadan19@gmail.com', '2024-10-19 09:06:00', 'Male', '2003-07-10', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30307101900194'),
('U020', N'Farida', N'Abdel-Rahman', 'farida.abdelrahman20@gmail.com', '2024-11-04 10:13:00', 'Female', '1985-10-15', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28510152000209'),
('U021', N'Karim', N'Hegazy', 'karim.hegazy21@gmail.com', '2024-11-20 11:20:00', 'Male', '1986-01-20', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28601202100216'),
('U022', N'Dina', N'Salem', 'dina.salem22@gmail.com', '2024-12-06 12:27:00', 'Female', '1987-04-25', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28704252200226'),
('U023', N'Amr', N'Badran', 'amr.badran23@gmail.com', '2024-12-22 13:34:00', 'Male', '1988-07-03', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28807032300234'),
('U024', N'Rania', N'Nabil', 'rania.nabil24@gmail.com', '2025-01-07 14:41:00', 'Female', '1989-10-08', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28910082400246'),
('U025', N'Sherif', N'Shalaby', 'sherif.shalaby25@gmail.com', '2025-01-23 15:48:00', 'Male', '1990-01-13', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29001132500254'),
('U026', N'Shaimaa', N'Fahmy', 'shaimaa.fahmy26@gmail.com', '2025-02-08 16:55:00', 'Female', '1991-04-18', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29104182600263'),
('U027', N'Islam', N'Nassar', 'islam.nassar27@gmail.com', '2025-02-24 17:02:00', 'Male', '1992-07-23', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29207232700276'),
('U028', N'Yasmin', N'Ragab', 'yasmin.ragab28@gmail.com', '2025-03-12 09:09:00', 'Female', '1993-10-01', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29310010100282'),
('U029', N'Sameh', N'Ghoneim', 'sameh.ghoneim29@gmail.com', '2025-03-28 10:16:00', 'Male', '1994-01-06', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29401060200297'),
('U030', N'Heba', N'Sabry', 'heba.sabry30@gmail.com', '2025-04-13 11:23:00', 'Female', '1995-04-11', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29504110300309'),
('U031', N'Adel', N'El-Gohary', 'adel.elgohary31@gmail.com', '2025-04-29 12:30:00', 'Male', '1996-07-16', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29607160400319'),
('U032', N'Amira', N'Hosny', 'amira.hosny32@gmail.com', '2025-05-15 13:37:00', 'Female', '1997-10-21', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29710210500329'),
('U033', N'Fady', N'Yaser', 'fady.yaser33@gmail.com', '2025-05-31 14:44:00', 'Male', '1998-01-26', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29801260600331'),
('U034', N'Eman', N'Ibrahim', 'eman.ibrahim34@gmail.com', '2025-06-16 15:51:00', 'Female', '1999-04-04', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29904040700341'),
('U035', N'Nader', N'Mansour', 'nader.mansour35@gmail.com', '2025-07-02 16:58:00', 'Male', '2000-07-09', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30007090800353'),
('U036', N'Reem', N'Tawfik', 'reem.tawfik36@gmail.com', '2025-07-18 17:05:00', 'Female', '2001-10-14', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30110140900366'),
('U037', N'Ziad', N'Zaki', 'ziad.zaki37@gmail.com', '2025-08-03 09:12:00', 'Male', '2002-01-19', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30201191000374'),
('U038', N'Sara', N'Kamal', 'sara.kamal38@gmail.com', '2025-08-19 10:19:00', 'Female', '2003-04-24', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '30304241100380'),
('U039', N'Tamer', N'El-Sayed', 'tamer.elsayed39@gmail.com', '2025-09-04 11:26:00', 'Male', '1985-07-02', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28507021200390'),
('U040', N'Dalia', N'Fouad', 'dalia.fouad40@gmail.com', '2025-09-20 12:33:00', 'Female', '1986-10-07', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28610071300409'),
('U041', N'Hesham', N'Abdel-Aziz', 'hesham.abdelaziz41@gmail.com', '2025-10-06 13:40:00', 'Male', '1987-01-12', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28701121400412'),
('U042', N'Passant', N'El-Masry', 'passant.elmasry42@gmail.com', '2025-10-22 14:47:00', 'Female', '1988-04-17', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28804171500420'),
('U043', N'Ayman', N'Farouk', 'ayman.farouk43@gmail.com', '2025-11-07 15:54:00', 'Male', '1989-07-22', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '28907221600438'),
('U044', N'Nesma', N'Ramadan', 'nesma.ramadan44@gmail.com', '2025-11-23 16:01:00', 'Female', '1990-10-27', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29010271700441'),
('U045', N'Bassem', N'Abdel-Rahman', 'bassem.abdelrahman45@gmail.com', '2025-12-09 17:08:00', 'Male', '1991-01-05', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29101051800459'),
('U046', N'Ghada', N'Hegazy', 'ghada.hegazy46@gmail.com', '2025-12-25 09:15:00', 'Female', '1992-04-10', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29204101900463'),
('U047', N'Wael', N'Salem', 'wael.salem47@gmail.com', '2026-01-10 10:22:00', 'Male', '1993-07-15', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29307152000478'),
('U048', N'Rana', N'Badran', 'rana.badran48@gmail.com', '2026-01-26 11:29:00', 'Female', '1994-10-20', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29410202100485'),
('U049', N'Hany', N'Nabil', 'hany.nabil49@gmail.com', '2026-02-11 12:36:00', 'Male', '1995-01-25', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29501252200498'),
('U050', N'Nour', N'Shalaby', 'nour.shalaby50@gmail.com', '2026-02-27 13:43:00', 'Female', '1996-04-03', 'sha256:b6bc7b58510319a151d168ba3d5aecb3ac0a9708d06dd930f37fbc89b6cdc697', '29604032300503');
GO

-- 3) Create User_Phone table
CREATE TABLE User_Phone (
    User_ID       VARCHAR(10) NOT NULL,
    Phone_Number  VARCHAR(20) NOT NULL,
    CONSTRAINT PK_User_Phone PRIMARY KEY (User_ID, Phone_Number),
    CONSTRAINT FK_User_Phone_User FOREIGN KEY (User_ID) REFERENCES [User](User_ID)
);
GO

-- 4) Insert data into User_Phone table
INSERT INTO User_Phone (User_ID, Phone_Number)
VALUES
('U001', '01291486229'),
('U002', '01148785504'),
('U002', '01107439616'),
('U003', '01041233371'),
('U004', '01109961517'),
('U004', '01171868543'),
('U005', '01111228845'),
('U006', '01198308691'),
('U006', '01021890079'),
('U007', '01294385509'),
('U008', '01018298056'),
('U009', '01016477741'),
('U009', '01240217617'),
('U010', '01011359975'),
('U010', '01566759858'),
('U011', '01274054858'),
('U011', '01090549862'),
('U012', '01084538418'),
('U012', '01276047587'),
('U012', '01125144462'),
('U013', '01107516626'),
('U013', '01592171516'),
('U014', '01010486918'),
('U014', '01192194796'),
('U015', '01175384403'),
('U016', '01031700258'),
('U016', '01500352267'),
('U017', '01040982510'),
('U017', '01240674150'),
('U018', '01074891560'),
('U019', '01246446519'),
('U020', '01009022958'),
('U020', '01280291192'),
('U021', '01019627221'),
('U022', '01052570723'),
('U023', '01049458943'),
('U023', '01543470853'),
('U024', '01158886751'),
('U025', '01117579073'),
('U026', '01068433572'),
('U026', '01539630464'),
('U027', '01023172097'),
('U028', '01067929449'),
('U029', '01016709921'),
('U030', '01014886422'),
('U030', '01564632003'),
('U031', '01067970346'),
('U031', '01176861775'),
('U032', '01078756620'),
('U032', '01043867786'),
('U033', '01183394134'),
('U033', '01508924465'),
('U034', '01019439501'),
('U034', '01252215955'),
('U035', '01152982437'),
('U036', '01144043562'),
('U037', '01243442462'),
('U038', '01106926392'),
('U038', '01126759417'),
('U039', '01274299430'),
('U040', '01012367936'),
('U041', '01051518958'),
('U041', '01098725775'),
('U042', '01032297020'),
('U042', '01238702723'),
('U043', '01157683012'),
('U043', '01119478598'),
('U043', '01041431690'),
('U044', '01024980048'),
('U045', '01083347199'),
('U045', '01077660472'),
('U046', '01033870541'),
('U046', '01024762406'),
('U047', '01238364926'),
('U048', '01024667847'),
('U049', '01101317157'),
('U050', '01069945687'),
('U050', '01529222090');
GO

-- 5) Verification and preview queries
SELECT COUNT(*) AS Total_Users FROM [User];
SELECT COUNT(*) AS Total_User_Phones FROM User_Phone;
SELECT TOP 10 * FROM [User];
SELECT TOP 10 * FROM User_Phone;