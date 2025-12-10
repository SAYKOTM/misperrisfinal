-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-12-2025 a las 21:30:35
-- Versión del servidor: 10.6.24-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `mascota`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `admin_interface_theme`
--

CREATE TABLE `admin_interface_theme` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `title` varchar(50) NOT NULL,
  `title_visible` tinyint(1) NOT NULL,
  `logo` varchar(100) NOT NULL,
  `logo_visible` tinyint(1) NOT NULL,
  `css_header_background_color` varchar(10) NOT NULL,
  `title_color` varchar(10) NOT NULL,
  `css_header_text_color` varchar(10) NOT NULL,
  `css_header_link_color` varchar(10) NOT NULL,
  `css_header_link_hover_color` varchar(10) NOT NULL,
  `css_module_background_color` varchar(10) NOT NULL,
  `css_module_text_color` varchar(10) NOT NULL,
  `css_module_link_color` varchar(10) NOT NULL,
  `css_module_link_hover_color` varchar(10) NOT NULL,
  `css_module_rounded_corners` tinyint(1) NOT NULL,
  `css_generic_link_color` varchar(10) NOT NULL,
  `css_generic_link_hover_color` varchar(10) NOT NULL,
  `css_save_button_background_color` varchar(10) NOT NULL,
  `css_save_button_background_hover_color` varchar(10) NOT NULL,
  `css_save_button_text_color` varchar(10) NOT NULL,
  `css_delete_button_background_color` varchar(10) NOT NULL,
  `css_delete_button_background_hover_color` varchar(10) NOT NULL,
  `css_delete_button_text_color` varchar(10) NOT NULL,
  `list_filter_dropdown` tinyint(1) NOT NULL,
  `related_modal_active` tinyint(1) NOT NULL,
  `related_modal_background_color` varchar(10) NOT NULL,
  `related_modal_rounded_corners` tinyint(1) NOT NULL,
  `logo_color` varchar(10) NOT NULL,
  `recent_actions_visible` tinyint(1) NOT NULL,
  `favicon` varchar(100) NOT NULL,
  `related_modal_background_opacity` varchar(5) NOT NULL,
  `env_name` varchar(50) NOT NULL,
  `env_visible_in_header` tinyint(1) NOT NULL,
  `env_color` varchar(10) NOT NULL,
  `env_visible_in_favicon` tinyint(1) NOT NULL,
  `related_modal_close_button_visible` tinyint(1) NOT NULL,
  `language_chooser_active` tinyint(1) NOT NULL,
  `language_chooser_display` varchar(10) NOT NULL,
  `list_filter_sticky` tinyint(1) NOT NULL,
  `form_pagination_sticky` tinyint(1) NOT NULL,
  `form_submit_sticky` tinyint(1) NOT NULL,
  `css_module_background_selected_color` varchar(10) NOT NULL,
  `css_module_link_selected_color` varchar(10) NOT NULL,
  `logo_max_height` smallint(5) UNSIGNED NOT NULL CHECK (`logo_max_height` >= 0),
  `logo_max_width` smallint(5) UNSIGNED NOT NULL CHECK (`logo_max_width` >= 0),
  `foldable_apps` tinyint(1) NOT NULL,
  `language_chooser_control` varchar(20) NOT NULL,
  `list_filter_highlight` tinyint(1) NOT NULL,
  `list_filter_removal_links` tinyint(1) NOT NULL,
  `show_fieldsets_as_tabs` tinyint(1) NOT NULL,
  `show_inlines_as_tabs` tinyint(1) NOT NULL,
  `css_generic_link_active_color` varchar(10) NOT NULL,
  `collapsible_stacked_inlines` tinyint(1) NOT NULL,
  `collapsible_stacked_inlines_collapsed` tinyint(1) NOT NULL,
  `collapsible_tabular_inlines` tinyint(1) NOT NULL,
  `collapsible_tabular_inlines_collapsed` tinyint(1) NOT NULL,
  `form_actions_sticky` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `admin_interface_theme`
--

INSERT INTO `admin_interface_theme` (`id`, `name`, `active`, `title`, `title_visible`, `logo`, `logo_visible`, `css_header_background_color`, `title_color`, `css_header_text_color`, `css_header_link_color`, `css_header_link_hover_color`, `css_module_background_color`, `css_module_text_color`, `css_module_link_color`, `css_module_link_hover_color`, `css_module_rounded_corners`, `css_generic_link_color`, `css_generic_link_hover_color`, `css_save_button_background_color`, `css_save_button_background_hover_color`, `css_save_button_text_color`, `css_delete_button_background_color`, `css_delete_button_background_hover_color`, `css_delete_button_text_color`, `list_filter_dropdown`, `related_modal_active`, `related_modal_background_color`, `related_modal_rounded_corners`, `logo_color`, `recent_actions_visible`, `favicon`, `related_modal_background_opacity`, `env_name`, `env_visible_in_header`, `env_color`, `env_visible_in_favicon`, `related_modal_close_button_visible`, `language_chooser_active`, `language_chooser_display`, `list_filter_sticky`, `form_pagination_sticky`, `form_submit_sticky`, `css_module_background_selected_color`, `css_module_link_selected_color`, `logo_max_height`, `logo_max_width`, `foldable_apps`, `language_chooser_control`, `list_filter_highlight`, `list_filter_removal_links`, `show_fieldsets_as_tabs`, `show_inlines_as_tabs`, `css_generic_link_active_color`, `collapsible_stacked_inlines`, `collapsible_stacked_inlines_collapsed`, `collapsible_tabular_inlines`, `collapsible_tabular_inlines_collapsed`, `form_actions_sticky`) VALUES
(1, 'Django', 1, 'Administración de Django', 1, '', 1, '#0C4B33', '#F5DD5D', '#44B78B', '#FFFFFF', '#C9F0DD', '#44B78B', '#FFFFFF', '#FFFFFF', '#C9F0DD', 1, '#0C3C26', '#156641', '#0C4B33', '#0C3C26', '#FFFFFF', '#BA2121', '#A41515', '#FFFFFF', 1, 1, '#000000', 1, '#FFFFFF', 1, '', '0.3', '', 1, '#E74C3C', 1, 1, 1, 'code', 1, 1, 1, '#FFFFCC', '#FFFFFF', 100, 400, 1, 'default-select', 1, 1, 0, 0, '#29B864', 0, 1, 0, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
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
(25, 'Can add mascota', 7, 'add_mascota'),
(26, 'Can change mascota', 7, 'change_mascota'),
(27, 'Can delete mascota', 7, 'delete_mascota'),
(28, 'Can view mascota', 7, 'view_mascota'),
(29, 'Can add cliente', 8, 'add_cliente'),
(30, 'Can change cliente', 8, 'change_cliente'),
(31, 'Can delete cliente', 8, 'delete_cliente'),
(32, 'Can view cliente', 8, 'view_cliente'),
(33, 'Can add solicitud', 9, 'add_solicitud'),
(34, 'Can change solicitud', 9, 'change_solicitud'),
(35, 'Can delete solicitud', 9, 'delete_solicitud'),
(36, 'Can view solicitud', 9, 'view_solicitud'),
(37, 'Can add Solicitud de Adopción', 10, 'add_solicitudadopcion'),
(38, 'Can change Solicitud de Adopción', 10, 'change_solicitudadopcion'),
(39, 'Can delete Solicitud de Adopción', 10, 'delete_solicitudadopcion'),
(40, 'Can view Solicitud de Adopción', 10, 'view_solicitudadopcion'),
(41, 'Can add Theme', 11, 'add_theme'),
(42, 'Can change Theme', 11, 'change_theme'),
(43, 'Can delete Theme', 11, 'delete_theme'),
(44, 'Can view Theme', 11, 'view_theme');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$870000$LzwJBmnP1qkmLNoC0E9nbg$R+5XWrJqDNBj3zW7pansdDt7Vf7tWCR+vL2qVxuUeWE=', '2025-12-03 18:59:43.026524', 1, 'miguel', '', '', 'miguel@gmail.com', 1, 1, '2025-11-12 19:30:54.434290');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id` bigint(20) NOT NULL,
  `Run_Cliente` varchar(10) NOT NULL,
  `Nombre_Cliente` varchar(50) NOT NULL,
  `Apellido` varchar(100) NOT NULL,
  `Correo` varchar(254) NOT NULL,
  `Telefono` varchar(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id`, `Run_Cliente`, `Nombre_Cliente`, `Apellido`, `Correo`, `Telefono`) VALUES
(2, '20145122-4', 'lili', 'Mcharty', 'MC@gmail.com', '+56997454512');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-11-12 19:32:28.865821', '1', 'andres tejo', 1, '[{\"added\": {}}]', 8, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(11, 'admin_interface', 'theme'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(8, 'mascotas', 'cliente'),
(7, 'mascotas', 'mascota'),
(9, 'mascotas', 'solicitud'),
(10, 'mascotas', 'solicitudadopcion'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-09-11 01:32:46.889242'),
(2, 'auth', '0001_initial', '2025-09-11 01:32:47.001238'),
(3, 'admin', '0001_initial', '2025-09-11 01:32:47.026403'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-09-11 01:32:47.030297'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-09-11 01:32:47.034256'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-09-11 01:32:47.057470'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-09-11 01:32:47.071827'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-09-11 01:32:47.080530'),
(9, 'auth', '0004_alter_user_username_opts', '2025-09-11 01:32:47.084639'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-09-11 01:32:47.097046'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-09-11 01:32:47.097930'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-09-11 01:32:47.101836'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-09-11 01:32:47.110419'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-09-11 01:32:47.119524'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-09-11 01:32:47.128488'),
(16, 'auth', '0011_update_proxy_permissions', '2025-09-11 01:32:47.132761'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-09-11 01:32:47.141229'),
(18, 'mascotas', '0001_initial', '2025-09-11 01:32:47.145995'),
(19, 'sessions', '0001_initial', '2025-09-11 01:32:47.156086'),
(20, 'mascotas', '0002_alter_mascota_foto', '2025-11-12 18:47:30.898617'),
(21, 'mascotas', '0003_cliente_solicitud', '2025-11-12 18:47:30.964129'),
(22, 'mascotas', '0004_solicitudadopcion', '2025-11-12 18:47:30.998648'),
(23, 'mascotas', '0005_alter_mascota_options_and_more', '2025-11-12 18:47:31.029174'),
(24, 'mascotas', '0006_alter_solicitud_id', '2025-11-12 18:47:31.063166'),
(25, 'mascotas', '0007_alter_mascota_foto', '2025-11-12 18:47:31.111236'),
(26, 'mascotas', '0008_alter_mascota_options', '2025-11-12 18:47:31.120230'),
(27, 'mascotas', '0009_alter_mascota_options', '2025-11-12 18:47:31.128771'),
(28, 'admin_interface', '0001_initial', '2025-12-03 18:55:34.673239'),
(29, 'admin_interface', '0002_add_related_modal', '2025-12-03 18:55:34.766798'),
(30, 'admin_interface', '0003_add_logo_color', '2025-12-03 18:55:34.793831'),
(31, 'admin_interface', '0004_rename_title_color', '2025-12-03 18:55:34.807920'),
(32, 'admin_interface', '0005_add_recent_actions_visible', '2025-12-03 18:55:34.834353'),
(33, 'admin_interface', '0006_bytes_to_str', '2025-12-03 18:55:34.874364'),
(34, 'admin_interface', '0007_add_favicon', '2025-12-03 18:55:34.900841'),
(35, 'admin_interface', '0008_change_related_modal_background_opacity_type', '2025-12-03 18:55:34.937202'),
(36, 'admin_interface', '0009_add_enviroment', '2025-12-03 18:55:34.987192'),
(37, 'admin_interface', '0010_add_localization', '2025-12-03 18:55:34.999234'),
(38, 'admin_interface', '0011_add_environment_options', '2025-12-03 18:55:35.076942'),
(39, 'admin_interface', '0012_update_verbose_names', '2025-12-03 18:55:35.081944'),
(40, 'admin_interface', '0013_add_related_modal_close_button', '2025-12-03 18:55:35.107706'),
(41, 'admin_interface', '0014_name_unique', '2025-12-03 18:55:35.126003'),
(42, 'admin_interface', '0015_add_language_chooser_active', '2025-12-03 18:55:35.151568'),
(43, 'admin_interface', '0016_add_language_chooser_display', '2025-12-03 18:55:35.176284'),
(44, 'admin_interface', '0017_change_list_filter_dropdown', '2025-12-03 18:55:35.179805'),
(45, 'admin_interface', '0018_theme_list_filter_sticky', '2025-12-03 18:55:35.206590'),
(46, 'admin_interface', '0019_add_form_sticky', '2025-12-03 18:55:35.257404'),
(47, 'admin_interface', '0020_module_selected_colors', '2025-12-03 18:55:35.315255'),
(48, 'admin_interface', '0021_file_extension_validator', '2025-12-03 18:55:35.321791'),
(49, 'admin_interface', '0022_add_logo_max_width_and_height', '2025-12-03 18:55:35.377316'),
(50, 'admin_interface', '0023_theme_foldable_apps', '2025-12-03 18:55:35.404866'),
(51, 'admin_interface', '0024_remove_theme_css', '2025-12-03 18:55:35.421053'),
(52, 'admin_interface', '0025_theme_language_chooser_control', '2025-12-03 18:55:35.445431'),
(53, 'admin_interface', '0026_theme_list_filter_highlight', '2025-12-03 18:55:35.470785'),
(54, 'admin_interface', '0027_theme_list_filter_removal_links', '2025-12-03 18:55:35.498912'),
(55, 'admin_interface', '0028_theme_show_fieldsets_as_tabs_and_more', '2025-12-03 18:55:35.550299'),
(56, 'admin_interface', '0029_theme_css_generic_link_active_color', '2025-12-03 18:55:35.576763'),
(57, 'admin_interface', '0030_theme_collapsible_stacked_inlines_and_more', '2025-12-03 18:55:35.684577'),
(58, 'admin_interface', '0031_theme_form_actions_sticky', '2025-12-03 18:55:35.713959'),
(59, 'admin_interface', '0032_alter_theme_defaults', '2025-12-03 18:55:35.723483'),
(60, 'mascotas', '0010_solicitudadopcion_estado', '2025-12-03 18:55:35.749083'),
(61, 'mascotas', '0011_alter_solicitudadopcion_options_and_more', '2025-12-03 18:55:35.911951'),
(62, 'mascotas', '0012_alter_cliente_correo_alter_cliente_nombre_cliente', '2025-12-03 18:55:35.954410'),
(63, 'mascotas', '0013_mascota_adoptado', '2025-12-03 18:55:35.977559'),
(64, 'mascotas', '0014_alter_solicitudadopcion_options_mascota_estado_and_more', '2025-12-03 18:55:36.080291');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('mi2ii3dc52yeqz4bmf4f6bhamggonic8', '.eJxVjEEOwiAQRe_C2pAChWlduvcMZJiZStVAUtqV8e7apAvd_vfef6mI25rj1mSJM6uzMur0uyWkh5Qd8B3LrWqqZV3mpHdFH7Tpa2V5Xg737yBjy9_aA1pjvXEG2CTAqRvF9egTAlnvnQ3UWRu4d2kQZkcTIAi5QOMQgiT1_gDJQjfG:1vQs4l:C3DxY3jSVRFV34nq3dAaCYNr_fsHcxTF-C9-zdqfAyo', '2025-12-17 18:59:43.028531'),
('qrpew4vxsc2et5mcukmrqfkyppt76a07', '.eJxVjDsOwjAQBe_iGln-h6Wk5wyWd9fBAWRLcVIh7k4ipYB2Zt57i5jWpcS15zlOLC5Ci9Mvw0TPXHfBj1TvTVKryzyh3BN52C5vjfPrerR_ByX1sq0tBZ-ZHKjgWAcio41yHhgQBpvNhoJSXnnW3nmNI9rRoBrOLjEjgPh8AcUaNzc:1vJGZE:0e5dycX24vcUMgSshEJwxbiLQE_F1GpRp34UJdTr02c', '2025-11-26 19:31:44.146091');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascota`
--

CREATE TABLE `mascota` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `raza` varchar(100) NOT NULL,
  `descripcion` longtext NOT NULL,
  `foto` varchar(150) DEFAULT NULL,
  `adoptado` tinyint(1) NOT NULL,
  `estado` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `mascota`
--

INSERT INTO `mascota` (`id`, `nombre`, `raza`, `descripcion`, `foto`, `adoptado`, `estado`) VALUES
(1, 'Firulais', 'Labrador', 'Muy amigable', 'images/perro1.jpg', 0, 'disponible'),
(2, 'Michi', 'Siames', 'es demasiado regalon pero  es un perro demasiado bueno  para jugar', 'images/perro2.jpg', 0, 'disponible'),
(3, 'arthyom', 'Poodle Toy', 'un perro muy jugueton es muy amigable, y es tranquilo !NO ROMPE COSAS¡', 'images/perro5.jpg', 0, 'disponible'),
(4, 'ocelot', 'Pomerania', 'es un perro demasiado acompañador sigue incondicionalmente a su dueño !RECORDANDO A UN FAMOSO PERRO JAPONES¡', 'images/perro6.jpg', 0, 'disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitud`
--

CREATE TABLE `solicitud` (
  `id` bigint(20) NOT NULL,
  `Detalle` longtext NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `Run_cliente_id` bigint(20) NOT NULL,
  `id_Mascota_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitud_adopcion`
--

CREATE TABLE `solicitud_adopcion` (
  `id` bigint(20) NOT NULL,
  `nombre_solicitante` varchar(100) NOT NULL,
  `email_solicitante` varchar(254) NOT NULL,
  `fecha_solicitud` datetime(6) NOT NULL,
  `mascota_id` bigint(20) NOT NULL,
  `cliente_id` bigint(20) NOT NULL,
  `motivo` longtext NOT NULL,
  `telefono_solicitante` varchar(20) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `fecha_respuesta` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `solicitud_adopcion`
--

INSERT INTO `solicitud_adopcion` (`id`, `nombre_solicitante`, `email_solicitante`, `fecha_solicitud`, `mascota_id`, `cliente_id`, `motivo`, `telefono_solicitante`, `estado`, `fecha_respuesta`) VALUES
(4, 'leo', 'leo@gmail.com', '2025-12-03 19:56:43.435582', 3, 2, 'mi hijo quiere mucho a este perrito', '+56954515112', 'rechazada', '2025-12-03 19:57:04.680323');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `admin_interface_theme`
--
ALTER TABLE `admin_interface_theme`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_interface_theme_name_30bda70f_uniq` (`name`);

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `mascota`
--
ALTER TABLE `mascota`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `solicitud`
--
ALTER TABLE `solicitud`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mascotas_solicitud_Run_cliente_id_ddef8645_fk_mascotas_` (`Run_cliente_id`),
  ADD KEY `mascotas_solicitud_id_Mascota_id_a999f65c_fk_mascotas_mascota_id` (`id_Mascota_id`);

--
-- Indices de la tabla `solicitud_adopcion`
--
ALTER TABLE `solicitud_adopcion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mascotas_solicitudad_mascota_id_384c10a3_fk_mascotas_` (`mascota_id`),
  ADD KEY `solicitud_adopcion_cliente_id_a21812da_fk_mascotas_cliente_id` (`cliente_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `admin_interface_theme`
--
ALTER TABLE `admin_interface_theme`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de la tabla `mascota`
--
ALTER TABLE `mascota`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `solicitud`
--
ALTER TABLE `solicitud`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `solicitud_adopcion`
--
ALTER TABLE `solicitud_adopcion`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `solicitud`
--
ALTER TABLE `solicitud`
  ADD CONSTRAINT `mascotas_solicitud_Run_cliente_id_ddef8645_fk_mascotas_` FOREIGN KEY (`Run_cliente_id`) REFERENCES `cliente` (`id`),
  ADD CONSTRAINT `mascotas_solicitud_id_Mascota_id_a999f65c_fk_mascotas_mascota_id` FOREIGN KEY (`id_Mascota_id`) REFERENCES `mascota` (`id`);

--
-- Filtros para la tabla `solicitud_adopcion`
--
ALTER TABLE `solicitud_adopcion`
  ADD CONSTRAINT `mascotas_solicitudad_mascota_id_384c10a3_fk_mascotas_` FOREIGN KEY (`mascota_id`) REFERENCES `mascota` (`id`),
  ADD CONSTRAINT `solicitud_adopcion_cliente_id_a21812da_fk_mascotas_cliente_id` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
