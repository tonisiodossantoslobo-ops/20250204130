-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               11.8.10-MariaDB - MariaDB Server
-- Server OS:                    Win64
-- HeidiSQL Version:             12.21.0.7344
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_portfolio
CREATE DATABASE IF NOT EXISTS `db_portfolio` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `db_portfolio`;

-- Dumping structure for table db_portfolio.auth_group
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.auth_group: ~0 rows (approximately)

-- Dumping structure for table db_portfolio.auth_group_permissions
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.auth_group_permissions: ~0 rows (approximately)

-- Dumping structure for table db_portfolio.auth_permission
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.auth_permission: ~48 rows (approximately)
INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
	(1, 'Can add log entry', 1, 'add_logentry'),
	(2, 'Can change log entry', 1, 'change_logentry'),
	(3, 'Can delete log entry', 1, 'delete_logentry'),
	(4, 'Can view log entry', 1, 'view_logentry'),
	(5, 'Can add permission', 3, 'add_permission'),
	(6, 'Can change permission', 3, 'change_permission'),
	(7, 'Can delete permission', 3, 'delete_permission'),
	(8, 'Can view permission', 3, 'view_permission'),
	(9, 'Can add group', 2, 'add_group'),
	(10, 'Can change group', 2, 'change_group'),
	(11, 'Can delete group', 2, 'delete_group'),
	(12, 'Can view group', 2, 'view_group'),
	(13, 'Can add user', 4, 'add_user'),
	(14, 'Can change user', 4, 'change_user'),
	(15, 'Can delete user', 4, 'delete_user'),
	(16, 'Can view user', 4, 'view_user'),
	(17, 'Can add content type', 5, 'add_contenttype'),
	(18, 'Can change content type', 5, 'change_contenttype'),
	(19, 'Can delete content type', 5, 'delete_contenttype'),
	(20, 'Can view content type', 5, 'view_contenttype'),
	(21, 'Can add session', 6, 'add_session'),
	(22, 'Can change session', 6, 'change_session'),
	(23, 'Can delete session', 6, 'delete_session'),
	(24, 'Can view session', 6, 'view_session'),
	(25, 'Can add contact message', 7, 'add_contactmessage'),
	(26, 'Can change contact message', 7, 'change_contactmessage'),
	(27, 'Can delete contact message', 7, 'delete_contactmessage'),
	(28, 'Can view contact message', 7, 'view_contactmessage'),
	(29, 'Can add education', 8, 'add_education'),
	(30, 'Can change education', 8, 'change_education'),
	(31, 'Can delete education', 8, 'delete_education'),
	(32, 'Can view education', 8, 'view_education'),
	(33, 'Can add experience', 9, 'add_experience'),
	(34, 'Can change experience', 9, 'change_experience'),
	(35, 'Can delete experience', 9, 'delete_experience'),
	(36, 'Can view experience', 9, 'view_experience'),
	(37, 'Can add profile', 10, 'add_profile'),
	(38, 'Can change profile', 10, 'change_profile'),
	(39, 'Can delete profile', 10, 'delete_profile'),
	(40, 'Can view profile', 10, 'view_profile'),
	(41, 'Can add project', 11, 'add_project'),
	(42, 'Can change project', 11, 'change_project'),
	(43, 'Can delete project', 11, 'delete_project'),
	(44, 'Can view project', 11, 'view_project'),
	(45, 'Can add skill', 12, 'add_skill'),
	(46, 'Can change skill', 12, 'change_skill'),
	(47, 'Can delete skill', 12, 'delete_skill'),
	(48, 'Can view skill', 12, 'view_skill');

-- Dumping structure for table db_portfolio.auth_user
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.auth_user: ~0 rows (approximately)
INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
	(1, 'pbkdf2_sha256$1500000$0SFLfgWkqyhNsqwhQnqGTC$jTY0k12nwWhQ4S23KVgzTo2pOv7g9yZyUXcrECsTmCI=', '2026-11-29 03:24:18.208075', 1, 'tonisio25130', '', '', 'tonisiodossantoslobo@gmail.com', 1, 1, '2026-11-26 16:51:52.291054');

-- Dumping structure for table db_portfolio.auth_user_groups
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.auth_user_groups: ~0 rows (approximately)

-- Dumping structure for table db_portfolio.auth_user_user_permissions
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.auth_user_user_permissions: ~0 rows (approximately)

-- Dumping structure for table db_portfolio.django_admin_log
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.django_admin_log: ~25 rows (approximately)
INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
	(1, '2026-11-26 17:29:41.378530', '1', 'Dezenvovimento aplikasaun android (Elon musk)', 2, '[]', 7, 1),
	(2, '2026-11-26 17:29:52.576546', '2', ' ()', 1, '[{"added": {}}]', 7, 1),
	(3, '2026-11-26 17:41:24.143864', '1', 'Tonisio Dos Santo Lobo', 1, '[{"added": {}}]', 10, 1),
	(4, '2026-11-26 17:45:46.683558', '1', 'Lisensiatura - Universidade Nasional Timor - Lorosa\'e (UNTL)', 1, '[{"added": {}}]', 8, 1),
	(5, '2026-11-26 17:45:52.217338', '1', 'Lisensiatura - Universidade Nasional Timor - Lorosa\'e (UNTL)', 2, '[]', 8, 1),
	(6, '2026-11-26 17:48:34.445396', '2', 'Secundario - Colegio do Verbo Divino (CVD)', 1, '[{"added": {}}]', 8, 1),
	(7, '2026-11-26 17:51:33.625052', '3', 'Basico - EBC Terceiro Ciclo de Maubara', 1, '[{"added": {}}]', 8, 1),
	(8, '2026-11-26 17:53:48.102398', '4', 'Primario - Ensino Primario de Maubara', 1, '[{"added": {}}]', 8, 1),
	(9, '2026-11-26 17:54:43.585848', '3', 'Basico Geral - EBC Terceiro Ciclo de Maubara', 2, '[{"changed": {"fields": ["Level"]}}]', 8, 1),
	(10, '2026-11-26 17:54:57.648787', '4', 'Primario Geral - Ensino Primario de Maubara', 2, '[{"changed": {"fields": ["Level"]}}]', 8, 1),
	(11, '2026-11-26 17:55:14.034526', '2', 'Secundario Geral Catolica - Colegio do Verbo Divino (CVD)', 2, '[{"changed": {"fields": ["Level"]}}]', 8, 1),
	(12, '2026-11-26 17:56:08.000698', '1', 'Lisensiatura Engenharia Informatica - Universidade Nasional Timor - Lorosa\'e (UNTL)', 2, '[{"changed": {"fields": ["Level"]}}]', 8, 1),
	(13, '2026-11-26 17:57:37.813914', '1', 'Java', 1, '[{"added": {}}]', 12, 1),
	(14, '2026-11-26 17:57:42.030426', '1', 'Java', 2, '[]', 12, 1),
	(15, '2026-11-26 17:57:54.179822', '1', 'Java', 2, '[{"changed": {"fields": ["Proficiency"]}}]', 12, 1),
	(16, '2026-11-26 17:58:36.646914', '1', 'Java (JavaFX / Swing)', 2, '[{"changed": {"fields": ["Name"]}}]', 12, 1),
	(17, '2026-11-26 17:58:59.778004', '2', 'Python', 1, '[{"added": {}}]', 12, 1),
	(18, '2026-11-26 17:59:22.641968', '3', 'PHP', 1, '[{"added": {}}]', 12, 1),
	(19, '2026-11-26 17:59:42.825456', '4', 'Django', 1, '[{"added": {}}]', 12, 1),
	(20, '2026-11-26 18:00:10.341125', '5', 'HTML5 & CSS3 / Bootstrap 5', 1, '[{"added": {}}]', 12, 1),
	(21, '2026-11-26 18:00:43.406346', '6', 'JavaScript', 1, '[{"added": {}}]', 12, 1),
	(22, '2026-11-26 18:01:05.038526', '7', 'MySQL / MariaDB', 1, '[{"added": {}}]', 12, 1),
	(23, '2026-11-26 18:16:43.352071', '1', 'Website Portofóliu Pessoál ho lingujen PHP, HTML, CSS, no Bostrap 5', 1, '[{"added": {}}]', 11, 1),
	(24, '2026-11-26 18:21:11.128555', '2', 'Aplikasaun Fahan Uma (Jestaun Venda Uma & Prestasaun)', 1, '[{"added": {}}]', 11, 1),
	(25, '2026-11-26 18:22:01.985737', '3', 'Sistema Jestaun Rejistu Estudante', 1, '[{"added": {}}]', 11, 1),
	(26, '2026-11-26 18:27:20.660149', '1', 'Estajiáriu Dezenvolvimentu Web (Django & MySQL) - Komunidade Dezenvolvedór Web Díli', 1, '[{"added": {}}]', 9, 1),
	(27, '2026-11-26 18:28:01.929270', '2', 'Koordenadór Frontend & Integrasaun Database - Grupu Projetu Teknolojia Kampus', 1, '[{"added": {}}]', 9, 1),
	(28, '2026-11-29 03:25:10.160709', '1', 'Tonisio Dos Santo Lobo', 2, '[{"changed": {"fields": ["Photo"]}}]', 10, 1),
	(29, '2026-11-30 02:01:11.616986', '1', 'Tonisio Dos Santo Lobo', 2, '[{"changed": {"fields": ["Photo", "Birth place"]}}]', 10, 1),
	(30, '2026-11-30 02:02:48.387272', '1', 'Tonisio Dos Santo Lobo', 2, '[{"changed": {"fields": ["Photo"]}}]', 10, 1);

-- Dumping structure for table db_portfolio.django_content_type
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.django_content_type: ~12 rows (approximately)
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(2, 'auth', 'group'),
	(3, 'auth', 'permission'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(6, 'sessions', 'session'),
	(7, 'portfolio', 'contactmessage'),
	(8, 'portfolio', 'education'),
	(9, 'portfolio', 'experience'),
	(10, 'portfolio', 'profile'),
	(11, 'portfolio', 'project'),
	(12, 'portfolio', 'skill');

-- Dumping structure for table db_portfolio.django_migrations
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.django_migrations: ~19 rows (approximately)
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2026-11-26 16:33:12.418972'),
	(2, 'auth', '0001_initial', '2026-11-26 16:33:12.550538'),
	(3, 'admin', '0001_initial', '2026-11-26 16:33:12.581126'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-26 16:33:12.585345'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-26 16:33:12.589577'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-26 16:33:12.613648'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-26 16:33:12.629124'),
	(8, 'auth', '0003_alter_user_email_max_length', '2026-11-26 16:33:12.639274'),
	(9, 'auth', '0004_alter_user_username_opts', '2026-11-26 16:33:12.644011'),
	(10, 'auth', '0005_alter_user_last_login_null', '2026-11-26 16:33:12.657583'),
	(11, 'auth', '0006_require_contenttypes_0002', '2026-11-26 16:33:12.658588'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-26 16:33:12.662917'),
	(13, 'auth', '0008_alter_user_username_max_length', '2026-11-26 16:33:12.672658'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-26 16:33:12.683551'),
	(15, 'auth', '0010_alter_group_name_max_length', '2026-11-26 16:33:12.694140'),
	(16, 'auth', '0011_update_proxy_permissions', '2026-11-26 16:33:12.699323'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-26 16:33:12.709474'),
	(18, 'portfolio', '0001_initial', '2026-11-26 16:33:12.734539'),
	(19, 'sessions', '0001_initial', '2026-11-26 16:33:12.746731');

-- Dumping structure for table db_portfolio.django_session
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.django_session: ~2 rows (approximately)
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('4eev3lw6hfl8htazk1yk3he2ekrrevrr', '.eJxVjEEOwiAQRe_C2hAoAxWX7nsGMjCDVA0kpV0Z765NutDtf-_9lwi4rSVsnZcwk7gILU6_W8T04LoDumO9NZlaXZc5yl2RB-1yasTP6-H-HRTs5Vszg_ZKgUveAURIyMYph2gyk8-jJTxbzmSUcTyA0U4nGEaTtM1gSYn3B-GUN5g:1xWd2U:5BeFYaM0nqcxOIssxUzc6kz_B42_dY7sncXk5ULMIbk', '2026-12-10 17:13:42.692501'),
	('b9l176l6k2rigvbewmp9zd1pk8sufj9e', '.eJxVjEEOwiAQRe_C2hAoAxWX7nsGMjCDVA0kpV0Z765NutDtf-_9lwi4rSVsnZcwk7gILU6_W8T04LoDumO9NZlaXZc5yl2RB-1yasTP6-H-HRTs5Vszg_ZKgUveAURIyMYph2gyk8-jJTxbzmSUcTyA0U4nGEaTtM1gSYn3B-GUN5g:1xXVWU:2GvFI1mjHGZ_6lLkwOML8Qk4ldw5_lTVllSFBigFN3U', '2026-12-13 03:24:18.211003');

-- Dumping structure for table db_portfolio.portfolio_contactmessage
CREATE TABLE IF NOT EXISTS `portfolio_contactmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.portfolio_contactmessage: ~2 rows (approximately)
INSERT INTO `portfolio_contactmessage` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
	(1, 'Elon musk', 'musk@gmail.com', 'Dezenvovimento aplikasaun android', 'Hau hare ona ita nia projetu sira no hau senti katak ita-boot iha abilidade relevante ho ami nia projetu ida nebe daudaun ami dezenvolve hela, kona-ba utilizasaun android smartphone hodi monitoriza servisu sira liuhusi satelite. Hau esperesa hau bele simu fila-fali email husi ita, ba kolaborasaun obrigado.', '2026-11-26 17:28:25.028084'),
	(2, '', '', '', '', '2026-11-26 17:29:52.576008');

-- Dumping structure for table db_portfolio.portfolio_education
CREATE TABLE IF NOT EXISTS `portfolio_education` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `institution` varchar(200) NOT NULL,
  `level` varchar(100) NOT NULL,
  `start_year` int(11) NOT NULL,
  `end_year` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.portfolio_education: ~4 rows (approximately)
INSERT INTO `portfolio_education` (`id`, `institution`, `level`, `start_year`, `end_year`) VALUES
	(1, 'Universidade Nasional Timor - Lorosa\'e (UNTL)', 'Lisensiatura Engenharia Informatica', 2025, 'Atual, aktivu'),
	(2, 'Colegio do Verbo Divino (CVD)', 'Secundario Geral Catolica', 2022, '2024'),
	(3, 'EBC Terceiro Ciclo de Maubara', 'Basico Geral', 2018, '2020'),
	(4, 'Ensino Primario de Maubara', 'Primario Geral', 2011, '2016');

-- Dumping structure for table db_portfolio.portfolio_experience
CREATE TABLE IF NOT EXISTS `portfolio_experience` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `company` varchar(200) NOT NULL,
  `position` varchar(150) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.portfolio_experience: ~2 rows (approximately)
INSERT INTO `portfolio_experience` (`id`, `company`, `position`, `start_date`, `end_date`, `description`) VALUES
	(1, 'Komunidade Dezenvolvedór Web Díli', 'Estajiáriu Dezenvolvimentu Web (Django & MySQL)', '2026-10-01', '2026-11-03', 'Partisipa iha kria aplikasaun web simples ho Python Django, kria skema database relasionál, testu formuláriu, no integra interface responsivu ho Bootstrap 5.'),
	(2, 'Grupu Projetu Teknolojia Kampus', 'Koordenadór Frontend & Integrasaun Database', '2025-08-15', '2025-11-20', 'Kolabora ho kolega sira atu kria pájina web interativa, organiza dokumentasaun sistema, no testa ligasaun entre interface utilizadór no database.');

-- Dumping structure for table db_portfolio.portfolio_profile
CREATE TABLE IF NOT EXISTS `portfolio_profile` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `title` varchar(150) NOT NULL,
  `short_intro` longtext NOT NULL,
  `biography` longtext NOT NULL,
  `birth_date` date DEFAULT NULL,
  `birth_place` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `about_description` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.portfolio_profile: ~0 rows (approximately)
INSERT INTO `portfolio_profile` (`id`, `full_name`, `photo`, `title`, `short_intro`, `biography`, `birth_date`, `birth_place`, `email`, `phone`, `about_description`) VALUES
	(1, 'Tonisio Dos Santo Lobo', 'profile/Gemini_Generated_Image_eynx9oeynx9oeynx_xGEdUa3.jfif', 'Estudante Enjeñaria Informátika & Dezenvolvedór Web', 'Estudante universitáriu iha área Enjeñaria Informátika ne\'ebé gosta kria aplikasaun web ho Python Django, PHP, no sistema desktop ho Java no database MySQL/MariaDB. Hau sempre motivado hodi kria produtu software ne\'ebe bele tulun hodi hau nia kliente nia nesesidade.', 'Ha\'u mak estudante Enjeñaria Informátika ne\'ebé dedika an atu aprende dezenvolvimentu software, administrasaun database, no solusaun dijitál ba komunidade. Aleinde estuda, ha\'u mós ativu voluntáriu iha área jestaun dezastre hamutuk ho Cruz Vermelha iha Dili, no grupu organijasaun sira seluk hanesan Rylah Timor-leste.', '2006-03-20', 'Liquica, Maubara', 'tonisiodossantoslobo@gmail.com', '76881874', 'Ha\'u iha interese kle\'an iha programasaun backend ho Python no Django, kria interface web ne\'ebé responsivu, modelajen dadus ho MySQL/MariaDB, no kolaborasaun iha projetu ekipa. Ha\'u sempre buka oportunidade atu hasa\'e abilidade tékniku no kontribui ba projetu ne\'ebé fó impaktu di\'ak.');

-- Dumping structure for table db_portfolio.portfolio_project
CREATE TABLE IF NOT EXISTS `portfolio_project` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `technology` varchar(200) NOT NULL,
  `project_link` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.portfolio_project: ~2 rows (approximately)
INSERT INTO `portfolio_project` (`id`, `title`, `description`, `image`, `technology`, `project_link`) VALUES
	(1, 'Website Portofóliu Pessoál ho lingujen PHP, HTML, CSS, no Bostrap 5', 'Website portofóliu pessoál ida ne\'ebé responsivu ho Bootstrap 5, animasaun modernu.', 'projects/Screenshot_2026-11-27_030956.jpg', 'PHP, HTML5, CSS3, Bootstrap 5, JavaScript', 'https://25130tonisiolobo.blogspot.com/'),
	(2, 'Aplikasaun Fahan Uma (Jestaun Venda Uma & Prestasaun)', 'Aplikasaun desktop atu jere venda uma, pagamentu inisiál, no kalendáriu prestasaun tinan barak ho integrasaun database.', 'projects/Screenshot_2026-11-27_031930.jpg', 'Java, JavaFX, Maven, MySQL', NULL),
	(3, 'Sistema Jestaun Rejistu Estudante', 'Aplikasaun web simples atu kria, haree, no atualiza dadus rejistu estudante ho koneksaun database relasionál.', '', 'PHP, mysqli, HTML, CSS, MariaDB', NULL);

-- Dumping structure for table db_portfolio.portfolio_skill
CREATE TABLE IF NOT EXISTS `portfolio_skill` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `proficiency` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table db_portfolio.portfolio_skill: ~6 rows (approximately)
INSERT INTO `portfolio_skill` (`id`, `name`, `proficiency`) VALUES
	(1, 'Java (JavaFX / Swing)', 85),
	(2, 'Python', 85),
	(3, 'PHP', 76),
	(4, 'Django', 80),
	(5, 'HTML5 & CSS3 / Bootstrap 5', 86),
	(6, 'JavaScript', 70),
	(7, 'MySQL / MariaDB', 89);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
