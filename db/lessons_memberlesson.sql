-- Edzoterem - lessons es memberlesson tabla (gymdb)
-- Futtatas: phpMyAdmin-ban SQL ful (az adatbazis.sql importalasa utan).

USE `gymdb`;

DROP TABLE IF EXISTS `memberlesson`;
DROP TABLE IF EXISTS `lessons`;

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
