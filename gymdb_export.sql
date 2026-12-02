-- Edzoterem - teljes adatbazis export (gymdb)
-- Tartalmazza a CREATE DATABASE utasitast, a members, lessons es memberlesson tablat.

CREATE DATABASE IF NOT EXISTS `gymdb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `gymdb`;

DROP TABLE IF EXISTS `memberlesson`;
DROP TABLE IF EXISTS `lessons`;
DROP TABLE IF EXISTS `members`;

CREATE TABLE `members` (
  `Id` char(36) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Email` varchar(60) NOT NULL,
  `City` varchar(40) NOT NULL,
  `BirthYear` int NOT NULL,
  `RegTime` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `members` (`Id`, `Name`, `Email`, `City`, `BirthYear`, `RegTime`) VALUES
('f1e5de03-0002-5501-95d0-a7e00188fc38', 'Kiss Péter', 'kiss.peter@edzo.hu', 'Miskolc', 1994, '2026-05-24 12:50:44'),
('42342b60-476d-5ec3-8853-230fe538914e', 'Nagy Réka', 'nagy.reka@edzo.hu', 'Debrecen', 1995, '2026-01-06 08:23:30'),
('13e0f829-3f8d-5937-b142-d17b1ea036a7', 'Szabó Gergő', 'szabo.gergo@edzo.hu', 'Eger', 1978, '2026-10-08 07:46:13'),
('9938d729-8a2c-5fe8-8d01-66d0d5189351', 'Tóth Anita', 'toth.anita@edzo.hu', 'Szeged', 1980, '2026-02-05 16:39:28'),
('72635986-3dd2-5f26-8b1c-566020cda838', 'Horváth Zsolt', 'horvath.zsolt@edzo.hu', 'Győr', 2002, '2026-01-07 19:13:10'),
('49aece7e-4543-5b62-b8ef-5f0467456b24', 'Varga Dóra', 'varga.dora@edzo.hu', 'Miskolc', 1981, '2026-09-22 17:13:11'),
('8f846b14-f51b-5a21-bbf4-656c4800cd83', 'Kovács Máté', 'kovacs.mate@edzo.hu', 'Miskolc', 1986, '2026-07-06 09:16:04'),
('074cf39a-fbe6-57d2-b25c-0c42b5eab773', 'Molnár Lilla', 'molnar.lilla@edzo.hu', 'Debrecen', 1994, '2026-10-01 16:43:45');

CREATE TABLE `lessons` (
  `Id` char(36) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Trainer` varchar(50) NOT NULL,
  `DurationMinutes` int NOT NULL,
  `Level` int NOT NULL,
  `RegTime` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `lessons` (`Id`, `Name`, `Trainer`, `DurationMinutes`, `Level`, `RegTime`) VALUES
('794028ae-3e87-4b95-adb1-190267f97824', 'Jóga', 'Szabó Anna', 60, 1, '2026-02-01 10:00:00'),
('8cbf1861-5e87-42ae-8acd-5e37ae771708', 'Spinning', 'Kovács Bence', 45, 2, '2026-02-03 11:30:00'),
('cdea76f0-f32f-4c2a-b367-e1fba44519de', 'CrossFit', 'Tóth Dávid', 50, 3, '2026-03-10 09:15:00'),
('80e3c9f8-a5dd-4e4d-87d3-321bc6c037f9', 'Pilates', 'Nagy Eszter', 55, 1, '2026-04-02 14:00:00'),
('8724708b-0731-4d76-9043-8161ef402fe0', 'Box', 'Varga Márk', 60, 3, '2026-05-12 16:45:00'),
('1c357e6d-8224-40de-9009-b3aa6a790a8d', 'Zumba', 'Horváth Lili', 45, 2, '2026-06-20 08:30:00');

CREATE TABLE `memberlesson` (
  `MemberId` char(36) NOT NULL,
  `LessonId` char(36) NOT NULL,
  PRIMARY KEY (`MemberId`, `LessonId`),
  KEY `LessonId` (`LessonId`),
  CONSTRAINT `memberlesson_ibfk_1` FOREIGN KEY (`MemberId`) REFERENCES `members` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `memberlesson_ibfk_2` FOREIGN KEY (`LessonId`) REFERENCES `lessons` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `memberlesson` (`MemberId`, `LessonId`) VALUES
('f1e5de03-0002-5501-95d0-a7e00188fc38', '794028ae-3e87-4b95-adb1-190267f97824'),
('f1e5de03-0002-5501-95d0-a7e00188fc38', '8cbf1861-5e87-42ae-8acd-5e37ae771708'),
('42342b60-476d-5ec3-8853-230fe538914e', '8cbf1861-5e87-42ae-8acd-5e37ae771708'),
('42342b60-476d-5ec3-8853-230fe538914e', '80e3c9f8-a5dd-4e4d-87d3-321bc6c037f9'),
('13e0f829-3f8d-5937-b142-d17b1ea036a7', 'cdea76f0-f32f-4c2a-b367-e1fba44519de'),
('9938d729-8a2c-5fe8-8d01-66d0d5189351', '794028ae-3e87-4b95-adb1-190267f97824'),
('9938d729-8a2c-5fe8-8d01-66d0d5189351', '1c357e6d-8224-40de-9009-b3aa6a790a8d'),
('72635986-3dd2-5f26-8b1c-566020cda838', '8724708b-0731-4d76-9043-8161ef402fe0');
