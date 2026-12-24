-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 24, 2026 at 06:12 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `legal_case_18dec`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `actor_user_id` int(11) DEFAULT NULL,
  `entity_type` varchar(191) NOT NULL,
  `entity_id` int(11) NOT NULL,
  `action` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `matter_id`, `actor_user_id`, `entity_type`, `entity_id`, `action`, `description`, `created_at`) VALUES
(41, 8, 1, 'TimeEntry', 88, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Flat rate\nRate: 2000.0 USD\nTotal: 2000.0 USD\nBilled State: 4', '2026-07-11 09:40:57.590'),
(42, 8, 1, 'TimeEntry', 89, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Medical Records and Logged\nRate: 0.0 USD\nTotal: 0.0 USD\nBilled State: 9', '2026-07-11 09:40:57.597'),
(44, 11, 1, 'TimeEntry', 91, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Flat rate\nRate: 5000.0 USD\nTotal: 5000.0 USD\nBilled State: 0', '2026-07-11 09:40:57.607'),
(45, 11, 1, 'TimeEntry', 92, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Settlement Attempt\nRate: 0.0 USD\nTotal: 0.0 USD\nBilled State: 0', '2026-07-11 09:40:57.612'),
(46, 17, 1, 'TimeEntry', 93, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Case Intake & Initial Strategy Conference\n1.2 hours\n\nInitial consultation and factual intake\n\nReview of employment history and probationary status\n\nDiscussion of medical conditions and accommodation requests\n\nStrategic assessment of claims under Rehab Act and Title VII\nRate: 350.0 USD\nTotal: 420.0 USD\nBilled State: 4', '2026-07-11 09:40:57.617'),
(47, 17, 1, 'TimeEntry', 94, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Document Review & Chronology Analysis\n2.3 hours\n\nReview of Reasonable Accommodation requests and determinations\n\nReview of EEO Counselor Notices\n\nReview of termination documentation\n\nReview of scholarship (EISP) obligations and related directives\n\nReview of employee-drafted case summary\n\nDevelopment of detailed chronological timeline\nRate: 350.0 USD\nTotal: 805.0 USD\nBilled State: 4', '2026-07-11 09:40:57.622'),
(48, 17, 1, 'TimeEntry', 95, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Legal Research & Statutory Analysis\n1.8 hours\n\nResearch regarding federal-sector “make whole” remedies\n\nAnalysis of Rehabilitation Act standards\n\nReview of VA Handbook and VHA Directive requirements\n\nResearch on front pay, compensatory caps, and fee-shifting\n\nReview of 180-day appointment rule implications.\nRate: 350.0 USD\nTotal: 630.0 USD\nBilled State: 4', '2026-07-11 09:40:57.627'),
(49, 17, 1, 'TimeEntry', 96, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Mediation Preparation & Agreement Execution\n0.7 hours\n\nReview and execution of Agreement to Mediate\n\nAnalysis of confidentiality provisions under ADRA\n\nPreliminary mediation positioning\nRate: 350.0 USD\nTotal: 245.0 USD\nBilled State: 4', '2026-07-11 09:40:57.632'),
(50, 17, 1, 'TimeEntry', 97, 'Historical Time Entry', 'Time Entry Historical Data:\nActivity: Time Entry\nNote: Client Counseling & Strategy Sessions\n2.0 hours\n\nCounseling regarding reinstatement vs. separation remedies\n\nDiscussion of damages model (back pay, front pay, vesting impact)\n\nDiscussion of scholarship waiver exposure\n\nMediation preparation and settlement posture\nRate: 350.0 USD\nTotal: 700.0 USD\nBilled State: 4', '2026-07-11 09:40:57.637'),
(51, NULL, 1, 'communication', 64, 'created', 'Email log logged by Victoria Admin (admin)', '2026-07-14 11:45:06.964'),
(52, NULL, 1, 'communication', 65, 'created', 'Email log logged by Victoria Admin (admin)', '2026-07-14 11:57:24.320'),
(69, NULL, 1, 'communication', 67, 'created', 'Email log logged by Victoria Admin (admin)', '2026-07-15 09:40:44.661'),
(70, NULL, 1, 'communication', 68, 'created', 'Email log logged by Victoria Admin (admin)', '2026-07-15 09:51:01.788'),
(71, NULL, 1, 'communication', 69, 'created', 'Email log logged by Victoria Admin (admin)', '2026-07-15 09:53:48.708'),
(72, NULL, NULL, 'lead', 2, 'updated', 'Lead updated: status changed to referred', '2026-07-17 09:15:47.945'),
(73, NULL, NULL, 'lead', 2, 'updated', 'Lead updated: status changed to referred', '2026-07-17 09:15:56.735'),
(74, NULL, 1, 'client', 21, 'converted_from_lead', 'Client created from Lead #2', '2026-07-17 09:15:59.340'),
(75, NULL, NULL, 'lead', 2, 'updated', 'Lead updated: status changed to referred', '2026-07-17 09:16:27.812'),
(76, NULL, 1, 'client', 22, 'converted_from_lead', 'Client created from Lead #2', '2026-07-17 09:16:29.965'),
(77, NULL, NULL, 'lead', 3, 'created', 'Lead created for rygdc', '2026-07-17 09:28:04.175'),
(78, 20, 1, 'document', 20, 'uploaded', 'Document uploaded: 1784320163252-Invoice-INV-2026-0004.pdf', '2026-07-17 20:29:24.158'),
(197, 20, 1, 'document', 140, 'generated', 'Court form generated: CM-010_matter-20_1784561241052.pdf', '2026-07-20 15:27:22.712'),
(201, 13, 1, 'document', 144, 'generated', 'Court form generated: ADR-100_matter-13_1784614802201.pdf', '2026-07-21 06:20:06.310'),
(215, 20, 1, 'document', 158, 'uploaded', 'Document uploaded: 1784870169095-legalCase__1_.pdf', '2026-07-24 05:16:09.473'),
(216, 8, 1, 'document', 159, 'generated', 'Court form generated: CM-010_matter-8_1784870352774.pdf', '2026-07-24 05:19:12.809'),
(217, 22, 1, 'matter', 22, 'created', 'Matter MT-00009 created: VkTori', '2026-07-24 06:01:05.578'),
(218, NULL, NULL, 'lead', 4, 'created', 'Lead created for Client First', '2026-07-24 06:09:41.179'),
(219, 14, 1, 'document', 160, 'uploaded', 'Document uploaded: 1784876364082-ledger_statement_2026-07-22__1_.csv', '2026-07-24 06:59:24.181'),
(220, 17, 1, 'document', 161, 'generated', 'Court form generated: AO-085_matter-17_1784877348153.pdf', '2026-07-24 07:15:48.195'),
(221, 22, 1, 'document', 162, 'uploaded', 'Document uploaded: 1784878566610-report-1.pdf', '2026-07-24 07:36:07.417'),
(222, NULL, 1, 'matter', 23, 'created', 'Matter MT-00010 created: wert', '2026-07-24 07:54:06.993'),
(223, NULL, 9, 'matter', 24, 'created', 'Matter MT-00011 created: test', '2026-07-24 07:57:35.776'),
(224, 22, 3, 'communication', 222, 'created', 'Portal message logged by Sarah mitchell (client)', '2026-07-24 09:01:16.061'),
(225, 22, 3, 'communication', 223, 'created', 'Portal message logged by Sarah mitchell (client)', '2026-07-24 09:01:16.579'),
(227, 22, 9, 'communication', 225, 'created', 'Portal message logged by lawyer john (lawyer)', '2026-07-25 05:36:22.974'),
(228, 22, 1, 'document', 163, 'uploaded', 'Document uploaded: 1785220553801-Untitled_document__4_.pdf', '2026-07-28 06:35:57.340'),
(229, 22, 1, 'document', 164, 'uploaded', 'Document uploaded: 1785220591073-Untitled_document__4_.pdf', '2026-07-28 06:36:34.701'),
(230, NULL, 1, 'matter', 25, 'created', 'Matter MT-00012 created: Phase 1 Retaining Client Test Matter', '2026-07-29 07:49:44.334'),
(231, NULL, 1, 'matter', 26, 'created', 'Matter MT-00012 created: Phase 1 Retaining Client Test Matter', '2026-07-29 08:40:14.545'),
(232, NULL, 1, 'matter', 28, 'created', 'Matter MT-00013 created: Complete Matter Parties Management Test', '2026-07-29 08:43:55.360'),
(233, NULL, 1, 'matter', 29, 'created', 'Matter MT-00012 created: Adaptive Form Intake Test Matter', '2026-07-29 08:50:31.497'),
(234, NULL, 1, 'matter', 30, 'created', 'Matter MT-00012 created: Adaptive Form Intake Test Matter', '2026-07-29 08:52:19.543'),
(235, NULL, 1, 'matter', 31, 'created', 'Matter MT-00012 created: Adaptive Form Intake Test Matter', '2026-07-29 09:11:53.995'),
(236, NULL, 1, 'matter', 32, 'created', 'Matter MT-00012 created: Practice Area Controller Test Matter', '2026-07-29 09:17:12.741'),
(237, NULL, 1, 'matter', 33, 'created', 'Matter MT-00012 created: Immigration Green Card Application Matter', '2026-07-29 09:20:18.902'),
(238, NULL, 1, 'matter', 34, 'created', 'Matter MT-00012 created: Immigration Green Card Application Matter', '2026-07-29 09:31:00.187'),
(239, NULL, 1, 'matter', 35, 'created', 'Matter MT-00012 created: Immigration Green Card Application Matter', '2026-07-29 09:37:31.463'),
(240, NULL, 1, 'matter', 36, 'created', 'Matter MT-00012 created: Immigration Green Card Application Matter', '2026-07-29 09:39:44.948'),
(241, NULL, 1, 'matter', 37, 'created', 'Matter MT-00012 created: MVA Workflow Test Matter', '2026-07-29 09:48:13.119'),
(242, NULL, 1, 'matter', 38, 'created', 'Matter MT-00012 created: Custom Field Dynamic Test Matter', '2026-07-29 09:54:46.589'),
(243, NULL, 1, 'matter', 39, 'created', 'Matter MT-00012 created: Party Management Test Matter', '2026-07-29 10:10:20.078'),
(244, NULL, 1, 'matter', 40, 'created', 'Matter MT-00012 created: Dynamic Party Role Test Matter', '2026-07-29 10:16:26.177'),
(245, NULL, 1, 'matter', 41, 'created', 'Matter MT-00012 created: Multi-Role Advanced Test Matter', '2026-07-29 10:18:26.115'),
(246, NULL, 1, 'matter', 42, 'created', 'Matter MT-00013 created: Legacy Single Role Test Matter', '2026-07-29 10:18:26.227'),
(247, NULL, 1, 'matter', 43, 'created', 'Matter MT-00012 created: Enterprise Multi-Role Test Matter', '2026-07-29 10:22:59.106'),
(248, NULL, 1, 'matter', 44, 'created', 'Matter MT-00012 created: Enterprise Multi-Role Test Matter', '2026-07-29 10:28:03.554'),
(249, NULL, 1, 'matter', 45, 'created', 'Matter MT-00012 created: Feature 4 Unlimited Parties Test [1785322505932]', '2026-07-29 10:55:06.059'),
(250, NULL, 1, 'matter', 46, 'created', 'Matter MT-00012 created: Feature 4 Unlimited Parties Test [1785322546294]', '2026-07-29 10:55:46.438'),
(251, NULL, 1, 'matter', 47, 'created', 'Matter MT-00012 created: Vehicle Module Test [1785323249719]', '2026-07-29 11:07:29.846'),
(252, NULL, 1, 'matter', 48, 'created', 'Matter MT-00013 created: Vehicle Module Test [1785323297425]', '2026-07-29 11:08:17.565'),
(253, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2021 Toyota Camry (VIN: 1HGCR2F8XHAL12345)', '2026-07-29 11:08:17.600'),
(254, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2019 Honda Pilot (VIN: 5FNYF6H67KB007781)', '2026-07-29 11:08:17.622'),
(255, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2022 Harley-Davidson Iron 883 (VIN: 1HD1YKK1XGB650003)', '2026-07-29 11:08:17.643'),
(256, NULL, 1, 'vehicle', 48, 'vehicle_updated', 'Vehicle updated: 2021 Toyota Camry', '2026-07-29 11:08:17.735'),
(257, NULL, 1, 'vehicle', 48, 'vehicle_deleted', 'Vehicle deleted: 2022 Harley-Davidson Iron 883', '2026-07-29 11:08:17.756'),
(258, NULL, 1, 'vehicle', 48, 'vehicles_bulk_deleted', 'Bulk deleted 1 vehicles', '2026-07-29 11:08:17.784'),
(259, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2020 Ford F-150', '2026-07-29 11:08:17.809'),
(260, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2000 Make0 Model0 (VIN: VIN178532329742500000)', '2026-07-29 11:08:17.891'),
(261, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2001 Make1 Model1 (VIN: VIN178532329742500001)', '2026-07-29 11:08:17.912'),
(262, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2002 Make2 Model2 (VIN: VIN178532329742500002)', '2026-07-29 11:08:17.932'),
(263, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2003 Make3 Model3 (VIN: VIN178532329742500003)', '2026-07-29 11:08:17.951'),
(264, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2004 Make4 Model4 (VIN: VIN178532329742500004)', '2026-07-29 11:08:17.969'),
(265, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2005 Make5 Model5 (VIN: VIN178532329742500005)', '2026-07-29 11:08:17.988'),
(266, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2006 Make6 Model6 (VIN: VIN178532329742500006)', '2026-07-29 11:08:18.007'),
(267, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2007 Make7 Model7 (VIN: VIN178532329742500007)', '2026-07-29 11:08:18.026'),
(268, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2008 Make8 Model8 (VIN: VIN178532329742500008)', '2026-07-29 11:08:18.045'),
(269, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2009 Make9 Model9 (VIN: VIN178532329742500009)', '2026-07-29 11:08:18.067'),
(270, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2010 Make10 Model10 (VIN: VIN178532329742500010)', '2026-07-29 11:08:18.086'),
(271, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2011 Make11 Model11 (VIN: VIN178532329742500011)', '2026-07-29 11:08:18.109'),
(272, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2012 Make12 Model12 (VIN: VIN178532329742500012)', '2026-07-29 11:08:18.128'),
(273, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2013 Make13 Model13 (VIN: VIN178532329742500013)', '2026-07-29 11:08:18.148'),
(274, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2014 Make14 Model14 (VIN: VIN178532329742500014)', '2026-07-29 11:08:18.167'),
(275, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2015 Make15 Model15 (VIN: VIN178532329742500015)', '2026-07-29 11:08:18.186'),
(276, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2016 Make16 Model16 (VIN: VIN178532329742500016)', '2026-07-29 11:08:18.205'),
(277, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2017 Make17 Model17 (VIN: VIN178532329742500017)', '2026-07-29 11:08:18.226'),
(278, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2018 Make18 Model18 (VIN: VIN178532329742500018)', '2026-07-29 11:08:18.246'),
(279, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2019 Make19 Model19 (VIN: VIN178532329742500019)', '2026-07-29 11:08:18.266'),
(280, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2020 Make20 Model20 (VIN: VIN178532329742500020)', '2026-07-29 11:08:18.286'),
(281, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2021 Make21 Model21 (VIN: VIN178532329742500021)', '2026-07-29 11:08:18.306'),
(282, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2022 Make22 Model22 (VIN: VIN178532329742500022)', '2026-07-29 11:08:18.328'),
(283, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2023 Make23 Model23 (VIN: VIN178532329742500023)', '2026-07-29 11:08:18.350'),
(284, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2024 Make24 Model24 (VIN: VIN178532329742500024)', '2026-07-29 11:08:18.370'),
(285, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2000 Make25 Model25 (VIN: VIN178532329742500025)', '2026-07-29 11:08:18.391'),
(286, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2001 Make26 Model26 (VIN: VIN178532329742500026)', '2026-07-29 11:08:18.414'),
(287, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2002 Make27 Model27 (VIN: VIN178532329742500027)', '2026-07-29 11:08:18.436'),
(288, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2003 Make28 Model28 (VIN: VIN178532329742500028)', '2026-07-29 11:08:18.461'),
(289, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2004 Make29 Model29 (VIN: VIN178532329742500029)', '2026-07-29 11:08:18.488'),
(290, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2005 Make30 Model30 (VIN: VIN178532329742500030)', '2026-07-29 11:08:18.509'),
(291, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2006 Make31 Model31 (VIN: VIN178532329742500031)', '2026-07-29 11:08:18.531'),
(292, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2007 Make32 Model32 (VIN: VIN178532329742500032)', '2026-07-29 11:08:18.553'),
(293, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2008 Make33 Model33 (VIN: VIN178532329742500033)', '2026-07-29 11:08:18.575'),
(294, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2009 Make34 Model34 (VIN: VIN178532329742500034)', '2026-07-29 11:08:18.596'),
(295, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2010 Make35 Model35 (VIN: VIN178532329742500035)', '2026-07-29 11:08:18.621'),
(296, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2011 Make36 Model36 (VIN: VIN178532329742500036)', '2026-07-29 11:08:18.644'),
(297, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2012 Make37 Model37 (VIN: VIN178532329742500037)', '2026-07-29 11:08:18.666'),
(298, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2013 Make38 Model38 (VIN: VIN178532329742500038)', '2026-07-29 11:08:18.689'),
(299, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2014 Make39 Model39 (VIN: VIN178532329742500039)', '2026-07-29 11:08:18.711'),
(300, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2015 Make40 Model40 (VIN: VIN178532329742500040)', '2026-07-29 11:08:18.735'),
(301, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2016 Make41 Model41 (VIN: VIN178532329742500041)', '2026-07-29 11:08:18.757'),
(302, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2017 Make42 Model42 (VIN: VIN178532329742500042)', '2026-07-29 11:08:18.779'),
(303, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2018 Make43 Model43 (VIN: VIN178532329742500043)', '2026-07-29 11:08:18.803'),
(304, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2019 Make44 Model44 (VIN: VIN178532329742500044)', '2026-07-29 11:08:18.825'),
(305, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2020 Make45 Model45 (VIN: VIN178532329742500045)', '2026-07-29 11:08:18.859'),
(306, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2021 Make46 Model46 (VIN: VIN178532329742500046)', '2026-07-29 11:08:18.906'),
(307, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2022 Make47 Model47 (VIN: VIN178532329742500047)', '2026-07-29 11:08:18.930'),
(308, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2023 Make48 Model48 (VIN: VIN178532329742500048)', '2026-07-29 11:08:18.953'),
(309, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2024 Make49 Model49 (VIN: VIN178532329742500049)', '2026-07-29 11:08:18.980'),
(310, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2000 Make50 Model50 (VIN: VIN178532329742500050)', '2026-07-29 11:08:19.003'),
(311, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2001 Make51 Model51 (VIN: VIN178532329742500051)', '2026-07-29 11:08:19.026'),
(312, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2002 Make52 Model52 (VIN: VIN178532329742500052)', '2026-07-29 11:08:19.050'),
(313, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2003 Make53 Model53 (VIN: VIN178532329742500053)', '2026-07-29 11:08:19.073'),
(314, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2004 Make54 Model54 (VIN: VIN178532329742500054)', '2026-07-29 11:08:19.095'),
(315, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2005 Make55 Model55 (VIN: VIN178532329742500055)', '2026-07-29 11:08:19.121'),
(316, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2006 Make56 Model56 (VIN: VIN178532329742500056)', '2026-07-29 11:08:19.145'),
(317, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2007 Make57 Model57 (VIN: VIN178532329742500057)', '2026-07-29 11:08:19.168'),
(318, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2008 Make58 Model58 (VIN: VIN178532329742500058)', '2026-07-29 11:08:19.191'),
(319, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2009 Make59 Model59 (VIN: VIN178532329742500059)', '2026-07-29 11:08:19.215'),
(320, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2010 Make60 Model60 (VIN: VIN178532329742500060)', '2026-07-29 11:08:19.241'),
(321, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2011 Make61 Model61 (VIN: VIN178532329742500061)', '2026-07-29 11:08:19.265'),
(322, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2012 Make62 Model62 (VIN: VIN178532329742500062)', '2026-07-29 11:08:19.290'),
(323, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2013 Make63 Model63 (VIN: VIN178532329742500063)', '2026-07-29 11:08:19.315'),
(324, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2014 Make64 Model64 (VIN: VIN178532329742500064)', '2026-07-29 11:08:19.341'),
(325, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2015 Make65 Model65 (VIN: VIN178532329742500065)', '2026-07-29 11:08:19.368'),
(326, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2016 Make66 Model66 (VIN: VIN178532329742500066)', '2026-07-29 11:08:19.394'),
(327, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2017 Make67 Model67 (VIN: VIN178532329742500067)', '2026-07-29 11:08:19.420'),
(328, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2018 Make68 Model68 (VIN: VIN178532329742500068)', '2026-07-29 11:08:19.446'),
(329, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2019 Make69 Model69 (VIN: VIN178532329742500069)', '2026-07-29 11:08:19.471'),
(330, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2020 Make70 Model70 (VIN: VIN178532329742500070)', '2026-07-29 11:08:19.497'),
(331, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2021 Make71 Model71 (VIN: VIN178532329742500071)', '2026-07-29 11:08:19.524'),
(332, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2022 Make72 Model72 (VIN: VIN178532329742500072)', '2026-07-29 11:08:19.551'),
(333, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2023 Make73 Model73 (VIN: VIN178532329742500073)', '2026-07-29 11:08:19.577'),
(334, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2024 Make74 Model74 (VIN: VIN178532329742500074)', '2026-07-29 11:08:19.604'),
(335, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2000 Make75 Model75 (VIN: VIN178532329742500075)', '2026-07-29 11:08:19.631'),
(336, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2001 Make76 Model76 (VIN: VIN178532329742500076)', '2026-07-29 11:08:19.658'),
(337, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2002 Make77 Model77 (VIN: VIN178532329742500077)', '2026-07-29 11:08:19.684'),
(338, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2003 Make78 Model78 (VIN: VIN178532329742500078)', '2026-07-29 11:08:19.710'),
(339, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2004 Make79 Model79 (VIN: VIN178532329742500079)', '2026-07-29 11:08:19.738'),
(340, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2005 Make80 Model80 (VIN: VIN178532329742500080)', '2026-07-29 11:08:19.765'),
(341, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2006 Make81 Model81 (VIN: VIN178532329742500081)', '2026-07-29 11:08:19.800'),
(342, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2007 Make82 Model82 (VIN: VIN178532329742500082)', '2026-07-29 11:08:19.834'),
(343, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2008 Make83 Model83 (VIN: VIN178532329742500083)', '2026-07-29 11:08:19.868'),
(344, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2009 Make84 Model84 (VIN: VIN178532329742500084)', '2026-07-29 11:08:20.027'),
(345, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2010 Make85 Model85 (VIN: VIN178532329742500085)', '2026-07-29 11:08:20.057'),
(346, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2011 Make86 Model86 (VIN: VIN178532329742500086)', '2026-07-29 11:08:20.087'),
(347, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2012 Make87 Model87 (VIN: VIN178532329742500087)', '2026-07-29 11:08:20.116'),
(348, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2013 Make88 Model88 (VIN: VIN178532329742500088)', '2026-07-29 11:08:20.145'),
(349, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2014 Make89 Model89 (VIN: VIN178532329742500089)', '2026-07-29 11:08:20.175'),
(350, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2015 Make90 Model90 (VIN: VIN178532329742500090)', '2026-07-29 11:08:20.203'),
(351, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2016 Make91 Model91 (VIN: VIN178532329742500091)', '2026-07-29 11:08:20.232'),
(352, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2017 Make92 Model92 (VIN: VIN178532329742500092)', '2026-07-29 11:08:20.263'),
(353, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2018 Make93 Model93 (VIN: VIN178532329742500093)', '2026-07-29 11:08:20.291'),
(354, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2019 Make94 Model94 (VIN: VIN178532329742500094)', '2026-07-29 11:08:20.321'),
(355, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2020 Make95 Model95 (VIN: VIN178532329742500095)', '2026-07-29 11:08:20.350'),
(356, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2021 Make96 Model96 (VIN: VIN178532329742500096)', '2026-07-29 11:08:20.381'),
(357, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2022 Make97 Model97 (VIN: VIN178532329742500097)', '2026-07-29 11:08:20.412'),
(358, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2023 Make98 Model98 (VIN: VIN178532329742500098)', '2026-07-29 11:08:20.442'),
(359, NULL, 1, 'vehicle', 48, 'vehicle_added', 'Vehicle added: 2024 Make99 Model99 (VIN: VIN178532329742500099)', '2026-07-29 11:08:20.473'),
(360, NULL, 1, 'matter', 49, 'created', 'Matter MT-00013 created: Feature 4 Unlimited Parties Test [1785324124039]', '2026-07-29 11:22:04.167'),
(361, NULL, 1, 'matter', 50, 'created', 'Matter MT-00013 created: Vehicle Module Test [1785324136399]', '2026-07-29 11:22:16.532'),
(362, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2021 Toyota Camry (VIN: 1HGCR2F8XHAL12345)', '2026-07-29 11:22:16.566'),
(363, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2019 Honda Pilot (VIN: 5FNYF6H67KB007781)', '2026-07-29 11:22:16.587'),
(364, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2022 Harley-Davidson Iron 883 (VIN: 1HD1YKK1XGB650003)', '2026-07-29 11:22:16.606'),
(365, NULL, 1, 'vehicle', 50, 'vehicle_updated', 'Vehicle updated: 2021 Toyota Camry', '2026-07-29 11:22:16.694'),
(366, NULL, 1, 'vehicle', 50, 'vehicle_deleted', 'Vehicle deleted: 2022 Harley-Davidson Iron 883', '2026-07-29 11:22:16.715'),
(367, NULL, 1, 'vehicle', 50, 'vehicles_bulk_deleted', 'Bulk deleted 1 vehicles', '2026-07-29 11:22:16.741'),
(368, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2020 Ford F-150', '2026-07-29 11:22:16.768'),
(369, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2000 Make0 Model0 (VIN: VIN178532413639900000)', '2026-07-29 11:22:16.836'),
(370, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2001 Make1 Model1 (VIN: VIN178532413639900001)', '2026-07-29 11:22:16.857'),
(371, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2002 Make2 Model2 (VIN: VIN178532413639900002)', '2026-07-29 11:22:16.878'),
(372, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2003 Make3 Model3 (VIN: VIN178532413639900003)', '2026-07-29 11:22:16.899'),
(373, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2004 Make4 Model4 (VIN: VIN178532413639900004)', '2026-07-29 11:22:16.920'),
(374, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2005 Make5 Model5 (VIN: VIN178532413639900005)', '2026-07-29 11:22:16.941'),
(375, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2006 Make6 Model6 (VIN: VIN178532413639900006)', '2026-07-29 11:22:16.962'),
(376, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2007 Make7 Model7 (VIN: VIN178532413639900007)', '2026-07-29 11:22:16.982'),
(377, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2008 Make8 Model8 (VIN: VIN178532413639900008)', '2026-07-29 11:22:17.004'),
(378, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2009 Make9 Model9 (VIN: VIN178532413639900009)', '2026-07-29 11:22:17.028'),
(379, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2010 Make10 Model10 (VIN: VIN178532413639900010)', '2026-07-29 11:22:17.051'),
(380, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2011 Make11 Model11 (VIN: VIN178532413639900011)', '2026-07-29 11:22:17.072'),
(381, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2012 Make12 Model12 (VIN: VIN178532413639900012)', '2026-07-29 11:22:17.091'),
(382, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2013 Make13 Model13 (VIN: VIN178532413639900013)', '2026-07-29 11:22:17.113'),
(383, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2014 Make14 Model14 (VIN: VIN178532413639900014)', '2026-07-29 11:22:17.133'),
(384, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2015 Make15 Model15 (VIN: VIN178532413639900015)', '2026-07-29 11:22:17.153'),
(385, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2016 Make16 Model16 (VIN: VIN178532413639900016)', '2026-07-29 11:22:17.173'),
(386, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2017 Make17 Model17 (VIN: VIN178532413639900017)', '2026-07-29 11:22:17.195'),
(387, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2018 Make18 Model18 (VIN: VIN178532413639900018)', '2026-07-29 11:22:17.215'),
(388, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2019 Make19 Model19 (VIN: VIN178532413639900019)', '2026-07-29 11:22:17.236'),
(389, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2020 Make20 Model20 (VIN: VIN178532413639900020)', '2026-07-29 11:22:17.257'),
(390, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2021 Make21 Model21 (VIN: VIN178532413639900021)', '2026-07-29 11:22:17.278'),
(391, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2022 Make22 Model22 (VIN: VIN178532413639900022)', '2026-07-29 11:22:17.299'),
(392, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2023 Make23 Model23 (VIN: VIN178532413639900023)', '2026-07-29 11:22:17.320'),
(393, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2024 Make24 Model24 (VIN: VIN178532413639900024)', '2026-07-29 11:22:17.343'),
(394, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2000 Make25 Model25 (VIN: VIN178532413639900025)', '2026-07-29 11:22:17.365'),
(395, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2001 Make26 Model26 (VIN: VIN178532413639900026)', '2026-07-29 11:22:17.391'),
(396, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2002 Make27 Model27 (VIN: VIN178532413639900027)', '2026-07-29 11:22:17.422'),
(397, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2003 Make28 Model28 (VIN: VIN178532413639900028)', '2026-07-29 11:22:17.458'),
(398, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2004 Make29 Model29 (VIN: VIN178532413639900029)', '2026-07-29 11:22:17.487'),
(399, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2005 Make30 Model30 (VIN: VIN178532413639900030)', '2026-07-29 11:22:17.521'),
(400, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2006 Make31 Model31 (VIN: VIN178532413639900031)', '2026-07-29 11:22:17.548'),
(401, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2007 Make32 Model32 (VIN: VIN178532413639900032)', '2026-07-29 11:22:17.573'),
(402, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2008 Make33 Model33 (VIN: VIN178532413639900033)', '2026-07-29 11:22:17.598'),
(403, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2009 Make34 Model34 (VIN: VIN178532413639900034)', '2026-07-29 11:22:17.628'),
(404, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2010 Make35 Model35 (VIN: VIN178532413639900035)', '2026-07-29 11:22:17.803'),
(405, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2011 Make36 Model36 (VIN: VIN178532413639900036)', '2026-07-29 11:22:17.849'),
(406, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2012 Make37 Model37 (VIN: VIN178532413639900037)', '2026-07-29 11:22:17.872'),
(407, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2013 Make38 Model38 (VIN: VIN178532413639900038)', '2026-07-29 11:22:17.895'),
(408, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2014 Make39 Model39 (VIN: VIN178532413639900039)', '2026-07-29 11:22:17.918'),
(409, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2015 Make40 Model40 (VIN: VIN178532413639900040)', '2026-07-29 11:22:17.941'),
(410, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2016 Make41 Model41 (VIN: VIN178532413639900041)', '2026-07-29 11:22:18.002'),
(411, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2017 Make42 Model42 (VIN: VIN178532413639900042)', '2026-07-29 11:22:18.024'),
(412, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2018 Make43 Model43 (VIN: VIN178532413639900043)', '2026-07-29 11:22:18.047'),
(413, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2019 Make44 Model44 (VIN: VIN178532413639900044)', '2026-07-29 11:22:18.070'),
(414, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2020 Make45 Model45 (VIN: VIN178532413639900045)', '2026-07-29 11:22:18.098'),
(415, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2021 Make46 Model46 (VIN: VIN178532413639900046)', '2026-07-29 11:22:18.121'),
(416, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2022 Make47 Model47 (VIN: VIN178532413639900047)', '2026-07-29 11:22:18.144'),
(417, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2023 Make48 Model48 (VIN: VIN178532413639900048)', '2026-07-29 11:22:18.167'),
(418, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2024 Make49 Model49 (VIN: VIN178532413639900049)', '2026-07-29 11:22:18.191'),
(419, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2000 Make50 Model50 (VIN: VIN178532413639900050)', '2026-07-29 11:22:18.215'),
(420, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2001 Make51 Model51 (VIN: VIN178532413639900051)', '2026-07-29 11:22:18.238'),
(421, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2002 Make52 Model52 (VIN: VIN178532413639900052)', '2026-07-29 11:22:18.262'),
(422, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2003 Make53 Model53 (VIN: VIN178532413639900053)', '2026-07-29 11:22:18.288'),
(423, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2004 Make54 Model54 (VIN: VIN178532413639900054)', '2026-07-29 11:22:18.315'),
(424, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2005 Make55 Model55 (VIN: VIN178532413639900055)', '2026-07-29 11:22:18.339'),
(425, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2006 Make56 Model56 (VIN: VIN178532413639900056)', '2026-07-29 11:22:18.365'),
(426, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2007 Make57 Model57 (VIN: VIN178532413639900057)', '2026-07-29 11:22:18.389'),
(427, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2008 Make58 Model58 (VIN: VIN178532413639900058)', '2026-07-29 11:22:18.412'),
(428, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2009 Make59 Model59 (VIN: VIN178532413639900059)', '2026-07-29 11:22:18.437'),
(429, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2010 Make60 Model60 (VIN: VIN178532413639900060)', '2026-07-29 11:22:18.462'),
(430, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2011 Make61 Model61 (VIN: VIN178532413639900061)', '2026-07-29 11:22:18.487'),
(431, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2012 Make62 Model62 (VIN: VIN178532413639900062)', '2026-07-29 11:22:18.511'),
(432, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2013 Make63 Model63 (VIN: VIN178532413639900063)', '2026-07-29 11:22:18.538'),
(433, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2014 Make64 Model64 (VIN: VIN178532413639900064)', '2026-07-29 11:22:18.563'),
(434, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2015 Make65 Model65 (VIN: VIN178532413639900065)', '2026-07-29 11:22:18.589'),
(435, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2016 Make66 Model66 (VIN: VIN178532413639900066)', '2026-07-29 11:22:18.614'),
(436, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2017 Make67 Model67 (VIN: VIN178532413639900067)', '2026-07-29 11:22:18.640'),
(437, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2018 Make68 Model68 (VIN: VIN178532413639900068)', '2026-07-29 11:22:18.666'),
(438, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2019 Make69 Model69 (VIN: VIN178532413639900069)', '2026-07-29 11:22:18.691'),
(439, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2020 Make70 Model70 (VIN: VIN178532413639900070)', '2026-07-29 11:22:18.717'),
(440, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2021 Make71 Model71 (VIN: VIN178532413639900071)', '2026-07-29 11:22:18.743'),
(441, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2022 Make72 Model72 (VIN: VIN178532413639900072)', '2026-07-29 11:22:18.771'),
(442, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2023 Make73 Model73 (VIN: VIN178532413639900073)', '2026-07-29 11:22:18.797'),
(443, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2024 Make74 Model74 (VIN: VIN178532413639900074)', '2026-07-29 11:22:18.823'),
(444, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2000 Make75 Model75 (VIN: VIN178532413639900075)', '2026-07-29 11:22:18.850'),
(445, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2001 Make76 Model76 (VIN: VIN178532413639900076)', '2026-07-29 11:22:18.876'),
(446, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2002 Make77 Model77 (VIN: VIN178532413639900077)', '2026-07-29 11:22:18.903'),
(447, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2003 Make78 Model78 (VIN: VIN178532413639900078)', '2026-07-29 11:22:18.929'),
(448, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2004 Make79 Model79 (VIN: VIN178532413639900079)', '2026-07-29 11:22:18.956'),
(449, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2005 Make80 Model80 (VIN: VIN178532413639900080)', '2026-07-29 11:22:18.982'),
(450, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2006 Make81 Model81 (VIN: VIN178532413639900081)', '2026-07-29 11:22:19.009'),
(451, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2007 Make82 Model82 (VIN: VIN178532413639900082)', '2026-07-29 11:22:19.062'),
(452, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2008 Make83 Model83 (VIN: VIN178532413639900083)', '2026-07-29 11:22:19.091'),
(453, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2009 Make84 Model84 (VIN: VIN178532413639900084)', '2026-07-29 11:22:19.120'),
(454, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2010 Make85 Model85 (VIN: VIN178532413639900085)', '2026-07-29 11:22:19.148'),
(455, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2011 Make86 Model86 (VIN: VIN178532413639900086)', '2026-07-29 11:22:19.175'),
(456, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2012 Make87 Model87 (VIN: VIN178532413639900087)', '2026-07-29 11:22:19.203'),
(457, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2013 Make88 Model88 (VIN: VIN178532413639900088)', '2026-07-29 11:22:19.231'),
(458, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2014 Make89 Model89 (VIN: VIN178532413639900089)', '2026-07-29 11:22:19.259'),
(459, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2015 Make90 Model90 (VIN: VIN178532413639900090)', '2026-07-29 11:22:19.287'),
(460, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2016 Make91 Model91 (VIN: VIN178532413639900091)', '2026-07-29 11:22:19.315'),
(461, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2017 Make92 Model92 (VIN: VIN178532413639900092)', '2026-07-29 11:22:19.346'),
(462, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2018 Make93 Model93 (VIN: VIN178532413639900093)', '2026-07-29 11:22:19.377'),
(463, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2019 Make94 Model94 (VIN: VIN178532413639900094)', '2026-07-29 11:22:19.408'),
(464, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2020 Make95 Model95 (VIN: VIN178532413639900095)', '2026-07-29 11:22:19.437'),
(465, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2021 Make96 Model96 (VIN: VIN178532413639900096)', '2026-07-29 11:22:19.468'),
(466, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2022 Make97 Model97 (VIN: VIN178532413639900097)', '2026-07-29 11:22:19.498'),
(467, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2023 Make98 Model98 (VIN: VIN178532413639900098)', '2026-07-29 11:22:19.527'),
(468, NULL, 1, 'vehicle', 50, 'vehicle_added', 'Vehicle added: 2024 Make99 Model99 (VIN: VIN178532413639900099)', '2026-07-29 11:22:19.558'),
(469, NULL, 1, 'matter', 51, 'created', 'Matter MT-00013 created: Driver Module Test Matter [1785324395504]', '2026-07-29 11:26:35.632'),
(470, NULL, 1, 'vehicle', 51, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99001)', '2026-07-29 11:26:35.665'),
(471, NULL, 1, 'vehicle', 51, 'vehicle_added', 'Vehicle added: 2020 Ford F-150 (VIN: 1FTFW1E84MK119002)', '2026-07-29 11:26:35.684'),
(472, NULL, 1, 'party', 51, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:26:35.723'),
(473, NULL, 1, 'party', 51, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:26:35.749'),
(474, NULL, 1, 'matter', 52, 'created', 'Matter MT-00014 created: Driver Module Test Matter [1785324409092]', '2026-07-29 11:26:49.227'),
(475, NULL, 1, 'vehicle', 52, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99001)', '2026-07-29 11:26:49.265'),
(476, NULL, 1, 'vehicle', 52, 'vehicle_added', 'Vehicle added: 2020 Ford F-150 (VIN: 1FTFW1E84MK119002)', '2026-07-29 11:26:49.285'),
(477, NULL, 1, 'party', 52, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:26:49.325'),
(478, NULL, 1, 'party', 52, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:26:49.354'),
(479, NULL, 1, 'matter', 53, 'created', 'Matter MT-00014 created: Feature 4 Unlimited Parties Test [1785324415990]', '2026-07-29 11:26:56.114'),
(480, NULL, 1, 'matter', 54, 'created', 'Matter MT-00014 created: Vehicle Module Test [1785324416964]', '2026-07-29 11:26:57.089'),
(481, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2021 Toyota Camry (VIN: 1HGCR2F8XHAL12345)', '2026-07-29 11:26:57.122'),
(482, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2019 Honda Pilot (VIN: 5FNYF6H67KB007781)', '2026-07-29 11:26:57.142'),
(483, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2022 Harley-Davidson Iron 883 (VIN: 1HD1YKK1XGB650003)', '2026-07-29 11:26:57.161'),
(484, NULL, 1, 'vehicle', 54, 'vehicle_updated', 'Vehicle updated: 2021 Toyota Camry', '2026-07-29 11:26:57.254'),
(485, NULL, 1, 'vehicle', 54, 'vehicle_deleted', 'Vehicle deleted: 2022 Harley-Davidson Iron 883', '2026-07-29 11:26:57.274'),
(486, NULL, 1, 'vehicle', 54, 'vehicles_bulk_deleted', 'Bulk deleted 1 vehicles', '2026-07-29 11:26:57.301'),
(487, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2020 Ford F-150', '2026-07-29 11:26:57.328'),
(488, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2000 Make0 Model0 (VIN: VIN178532441696400000)', '2026-07-29 11:26:57.404'),
(489, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2001 Make1 Model1 (VIN: VIN178532441696400001)', '2026-07-29 11:26:57.424'),
(490, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2002 Make2 Model2 (VIN: VIN178532441696400002)', '2026-07-29 11:26:57.442'),
(491, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2003 Make3 Model3 (VIN: VIN178532441696400003)', '2026-07-29 11:26:57.462'),
(492, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2004 Make4 Model4 (VIN: VIN178532441696400004)', '2026-07-29 11:26:57.482'),
(493, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2005 Make5 Model5 (VIN: VIN178532441696400005)', '2026-07-29 11:26:57.503'),
(494, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2006 Make6 Model6 (VIN: VIN178532441696400006)', '2026-07-29 11:26:57.524'),
(495, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2007 Make7 Model7 (VIN: VIN178532441696400007)', '2026-07-29 11:26:57.545'),
(496, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2008 Make8 Model8 (VIN: VIN178532441696400008)', '2026-07-29 11:26:57.568'),
(497, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2009 Make9 Model9 (VIN: VIN178532441696400009)', '2026-07-29 11:26:57.588'),
(498, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2010 Make10 Model10 (VIN: VIN178532441696400010)', '2026-07-29 11:26:57.610'),
(499, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2011 Make11 Model11 (VIN: VIN178532441696400011)', '2026-07-29 11:26:57.632'),
(500, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2012 Make12 Model12 (VIN: VIN178532441696400012)', '2026-07-29 11:26:57.654'),
(501, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2013 Make13 Model13 (VIN: VIN178532441696400013)', '2026-07-29 11:26:57.676'),
(502, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2014 Make14 Model14 (VIN: VIN178532441696400014)', '2026-07-29 11:26:57.697'),
(503, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2015 Make15 Model15 (VIN: VIN178532441696400015)', '2026-07-29 11:26:57.720'),
(504, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2016 Make16 Model16 (VIN: VIN178532441696400016)', '2026-07-29 11:26:57.747'),
(505, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2017 Make17 Model17 (VIN: VIN178532441696400017)', '2026-07-29 11:26:57.774'),
(506, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2018 Make18 Model18 (VIN: VIN178532441696400018)', '2026-07-29 11:26:57.806'),
(507, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2019 Make19 Model19 (VIN: VIN178532441696400019)', '2026-07-29 11:26:57.835'),
(508, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2020 Make20 Model20 (VIN: VIN178532441696400020)', '2026-07-29 11:26:57.856'),
(509, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2021 Make21 Model21 (VIN: VIN178532441696400021)', '2026-07-29 11:26:57.877'),
(510, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2022 Make22 Model22 (VIN: VIN178532441696400022)', '2026-07-29 11:26:57.900'),
(511, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2023 Make23 Model23 (VIN: VIN178532441696400023)', '2026-07-29 11:26:57.922'),
(512, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2024 Make24 Model24 (VIN: VIN178532441696400024)', '2026-07-29 11:26:57.944'),
(513, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2000 Make25 Model25 (VIN: VIN178532441696400025)', '2026-07-29 11:26:57.967'),
(514, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2001 Make26 Model26 (VIN: VIN178532441696400026)', '2026-07-29 11:26:57.990'),
(515, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2002 Make27 Model27 (VIN: VIN178532441696400027)', '2026-07-29 11:26:58.012'),
(516, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2003 Make28 Model28 (VIN: VIN178532441696400028)', '2026-07-29 11:26:58.035'),
(517, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2004 Make29 Model29 (VIN: VIN178532441696400029)', '2026-07-29 11:26:58.060'),
(518, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2005 Make30 Model30 (VIN: VIN178532441696400030)', '2026-07-29 11:26:58.083'),
(519, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2006 Make31 Model31 (VIN: VIN178532441696400031)', '2026-07-29 11:26:58.106'),
(520, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2007 Make32 Model32 (VIN: VIN178532441696400032)', '2026-07-29 11:26:58.128'),
(521, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2008 Make33 Model33 (VIN: VIN178532441696400033)', '2026-07-29 11:26:58.152'),
(522, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2009 Make34 Model34 (VIN: VIN178532441696400034)', '2026-07-29 11:26:58.174'),
(523, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2010 Make35 Model35 (VIN: VIN178532441696400035)', '2026-07-29 11:26:58.198'),
(524, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2011 Make36 Model36 (VIN: VIN178532441696400036)', '2026-07-29 11:26:58.221'),
(525, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2012 Make37 Model37 (VIN: VIN178532441696400037)', '2026-07-29 11:26:58.247'),
(526, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2013 Make38 Model38 (VIN: VIN178532441696400038)', '2026-07-29 11:26:58.270'),
(527, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2014 Make39 Model39 (VIN: VIN178532441696400039)', '2026-07-29 11:26:58.293'),
(528, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2015 Make40 Model40 (VIN: VIN178532441696400040)', '2026-07-29 11:26:58.320'),
(529, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2016 Make41 Model41 (VIN: VIN178532441696400041)', '2026-07-29 11:26:58.343'),
(530, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2017 Make42 Model42 (VIN: VIN178532441696400042)', '2026-07-29 11:26:58.379'),
(531, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2018 Make43 Model43 (VIN: VIN178532441696400043)', '2026-07-29 11:26:58.403'),
(532, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2019 Make44 Model44 (VIN: VIN178532441696400044)', '2026-07-29 11:26:58.427'),
(533, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2020 Make45 Model45 (VIN: VIN178532441696400045)', '2026-07-29 11:26:58.453'),
(534, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2021 Make46 Model46 (VIN: VIN178532441696400046)', '2026-07-29 11:26:58.479'),
(535, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2022 Make47 Model47 (VIN: VIN178532441696400047)', '2026-07-29 11:26:58.503'),
(536, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2023 Make48 Model48 (VIN: VIN178532441696400048)', '2026-07-29 11:26:58.527'),
(537, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2024 Make49 Model49 (VIN: VIN178532441696400049)', '2026-07-29 11:26:58.551'),
(538, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2000 Make50 Model50 (VIN: VIN178532441696400050)', '2026-07-29 11:26:58.576'),
(539, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2001 Make51 Model51 (VIN: VIN178532441696400051)', '2026-07-29 11:26:58.602'),
(540, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2002 Make52 Model52 (VIN: VIN178532441696400052)', '2026-07-29 11:26:58.626'),
(541, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2003 Make53 Model53 (VIN: VIN178532441696400053)', '2026-07-29 11:26:58.650'),
(542, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2004 Make54 Model54 (VIN: VIN178532441696400054)', '2026-07-29 11:26:58.676'),
(543, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2005 Make55 Model55 (VIN: VIN178532441696400055)', '2026-07-29 11:26:58.705');
INSERT INTO `activities` (`id`, `matter_id`, `actor_user_id`, `entity_type`, `entity_id`, `action`, `description`, `created_at`) VALUES
(544, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2006 Make56 Model56 (VIN: VIN178532441696400056)', '2026-07-29 11:26:58.731'),
(545, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2007 Make57 Model57 (VIN: VIN178532441696400057)', '2026-07-29 11:26:58.758'),
(546, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2008 Make58 Model58 (VIN: VIN178532441696400058)', '2026-07-29 11:26:58.784'),
(547, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2009 Make59 Model59 (VIN: VIN178532441696400059)', '2026-07-29 11:26:58.812'),
(548, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2010 Make60 Model60 (VIN: VIN178532441696400060)', '2026-07-29 11:26:58.843'),
(549, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2011 Make61 Model61 (VIN: VIN178532441696400061)', '2026-07-29 11:26:58.869'),
(550, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2012 Make62 Model62 (VIN: VIN178532441696400062)', '2026-07-29 11:26:58.896'),
(551, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2013 Make63 Model63 (VIN: VIN178532441696400063)', '2026-07-29 11:26:58.925'),
(552, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2014 Make64 Model64 (VIN: VIN178532441696400064)', '2026-07-29 11:26:58.953'),
(553, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2015 Make65 Model65 (VIN: VIN178532441696400065)', '2026-07-29 11:26:58.978'),
(554, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2016 Make66 Model66 (VIN: VIN178532441696400066)', '2026-07-29 11:26:59.006'),
(555, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2017 Make67 Model67 (VIN: VIN178532441696400067)', '2026-07-29 11:26:59.033'),
(556, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2018 Make68 Model68 (VIN: VIN178532441696400068)', '2026-07-29 11:26:59.058'),
(557, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2019 Make69 Model69 (VIN: VIN178532441696400069)', '2026-07-29 11:26:59.085'),
(558, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2020 Make70 Model70 (VIN: VIN178532441696400070)', '2026-07-29 11:26:59.113'),
(559, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2021 Make71 Model71 (VIN: VIN178532441696400071)', '2026-07-29 11:26:59.139'),
(560, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2022 Make72 Model72 (VIN: VIN178532441696400072)', '2026-07-29 11:26:59.167'),
(561, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2023 Make73 Model73 (VIN: VIN178532441696400073)', '2026-07-29 11:26:59.195'),
(562, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2024 Make74 Model74 (VIN: VIN178532441696400074)', '2026-07-29 11:26:59.223'),
(563, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2000 Make75 Model75 (VIN: VIN178532441696400075)', '2026-07-29 11:26:59.254'),
(564, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2001 Make76 Model76 (VIN: VIN178532441696400076)', '2026-07-29 11:26:59.284'),
(565, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2002 Make77 Model77 (VIN: VIN178532441696400077)', '2026-07-29 11:26:59.312'),
(566, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2003 Make78 Model78 (VIN: VIN178532441696400078)', '2026-07-29 11:26:59.340'),
(567, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2004 Make79 Model79 (VIN: VIN178532441696400079)', '2026-07-29 11:26:59.367'),
(568, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2005 Make80 Model80 (VIN: VIN178532441696400080)', '2026-07-29 11:26:59.607'),
(569, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2006 Make81 Model81 (VIN: VIN178532441696400081)', '2026-07-29 11:26:59.636'),
(570, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2007 Make82 Model82 (VIN: VIN178532441696400082)', '2026-07-29 11:26:59.662'),
(571, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2008 Make83 Model83 (VIN: VIN178532441696400083)', '2026-07-29 11:26:59.691'),
(572, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2009 Make84 Model84 (VIN: VIN178532441696400084)', '2026-07-29 11:26:59.719'),
(573, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2010 Make85 Model85 (VIN: VIN178532441696400085)', '2026-07-29 11:26:59.748'),
(574, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2011 Make86 Model86 (VIN: VIN178532441696400086)', '2026-07-29 11:26:59.776'),
(575, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2012 Make87 Model87 (VIN: VIN178532441696400087)', '2026-07-29 11:26:59.805'),
(576, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2013 Make88 Model88 (VIN: VIN178532441696400088)', '2026-07-29 11:26:59.833'),
(577, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2014 Make89 Model89 (VIN: VIN178532441696400089)', '2026-07-29 11:26:59.861'),
(578, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2015 Make90 Model90 (VIN: VIN178532441696400090)', '2026-07-29 11:26:59.889'),
(579, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2016 Make91 Model91 (VIN: VIN178532441696400091)', '2026-07-29 11:26:59.917'),
(580, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2017 Make92 Model92 (VIN: VIN178532441696400092)', '2026-07-29 11:26:59.945'),
(581, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2018 Make93 Model93 (VIN: VIN178532441696400093)', '2026-07-29 11:26:59.974'),
(582, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2019 Make94 Model94 (VIN: VIN178532441696400094)', '2026-07-29 11:27:00.003'),
(583, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2020 Make95 Model95 (VIN: VIN178532441696400095)', '2026-07-29 11:27:00.035'),
(584, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2021 Make96 Model96 (VIN: VIN178532441696400096)', '2026-07-29 11:27:00.063'),
(585, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2022 Make97 Model97 (VIN: VIN178532441696400097)', '2026-07-29 11:27:00.092'),
(586, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2023 Make98 Model98 (VIN: VIN178532441696400098)', '2026-07-29 11:27:00.123'),
(587, NULL, 1, 'vehicle', 54, 'vehicle_added', 'Vehicle added: 2024 Make99 Model99 (VIN: VIN178532441696400099)', '2026-07-29 11:27:00.154'),
(588, NULL, 1, 'matter', 55, 'created', 'Matter MT-00014 created: Driver Module Test Matter [1785324420396]', '2026-07-29 11:27:00.522'),
(589, NULL, 1, 'vehicle', 55, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99001)', '2026-07-29 11:27:00.555'),
(590, NULL, 1, 'vehicle', 55, 'vehicle_added', 'Vehicle added: 2020 Ford F-150 (VIN: 1FTFW1E84MK119002)', '2026-07-29 11:27:00.572'),
(591, NULL, 1, 'party', 55, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:27:00.626'),
(592, NULL, 1, 'party', 55, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:27:00.655'),
(593, NULL, 1, 'matter', 56, 'created', 'Matter MT-00014 created: Driver Enhancement Test Matter [1785325428475]', '2026-07-29 11:43:48.611'),
(594, NULL, 1, 'vehicle', 56, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 11:43:48.644'),
(595, NULL, 1, 'vehicle', 56, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 11:43:48.663'),
(596, NULL, 1, 'matter', 57, 'created', 'Matter MT-00015 created: Driver Enhancement Test Matter [1785325438867]', '2026-07-29 11:43:58.999'),
(597, NULL, 1, 'vehicle', 57, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 11:43:59.036'),
(598, NULL, 1, 'vehicle', 57, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 11:43:59.061'),
(599, NULL, 1, 'party', 57, 'driver_profile_updated', 'Driver profile updated for David Driver (License: DL-DAVID-100)', '2026-07-29 11:43:59.120'),
(600, NULL, 1, 'party', 57, 'drivers_bulk_updated', 'Bulk operation \"bulk_update_employer\" completed for 1 drivers', '2026-07-29 11:43:59.147'),
(601, NULL, 1, 'party', 57, 'driver_imported', 'Imported drivers: 2 added, 0 updated, 1 skipped', '2026-07-29 11:43:59.176'),
(602, NULL, 1, 'matter', 58, 'created', 'Matter MT-00015 created: Driver Enhancement Test Matter [1785325449557]', '2026-07-29 11:44:09.689'),
(603, NULL, 1, 'vehicle', 58, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 11:44:09.731'),
(604, NULL, 1, 'vehicle', 58, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 11:44:09.750'),
(605, NULL, 1, 'party', 58, 'driver_profile_updated', 'Driver profile updated for David Driver (License: DL-DAVID-100)', '2026-07-29 11:44:09.820'),
(606, NULL, 1, 'party', 58, 'drivers_bulk_updated', 'Bulk operation \"bulk_update_employer\" completed for 1 drivers', '2026-07-29 11:44:09.848'),
(607, NULL, 1, 'party', 58, 'driver_imported', 'Imported drivers: 2 added, 0 updated, 1 skipped', '2026-07-29 11:44:09.888'),
(608, NULL, 1, 'matter', 59, 'created', 'Matter MT-00015 created: Driver Enhancement Test Matter [1785325462070]', '2026-07-29 11:44:22.210'),
(609, NULL, 1, 'vehicle', 59, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 11:44:22.244'),
(610, NULL, 1, 'vehicle', 59, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 11:44:22.264'),
(611, NULL, 1, 'party', 59, 'driver_profile_updated', 'Driver profile updated for David Driver (License: DL-DAVID-100)', '2026-07-29 11:44:22.341'),
(612, NULL, 1, 'party', 59, 'drivers_bulk_updated', 'Bulk operation \"bulk_update_employer\" completed for 1 drivers', '2026-07-29 11:44:22.371'),
(613, NULL, 1, 'party', 59, 'driver_imported', 'Imported drivers: 2 added, 0 updated, 1 skipped', '2026-07-29 11:44:22.410'),
(614, NULL, 1, 'matter', 60, 'created', 'Matter MT-00015 created: Feature 4 Unlimited Parties Test [1785325494540]', '2026-07-29 11:44:54.677'),
(615, NULL, 1, 'matter', 61, 'created', 'Matter MT-00015 created: Vehicle Module Test [1785325495558]', '2026-07-29 11:44:55.693'),
(616, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2021 Toyota Camry (VIN: 1HGCR2F8XHAL12345)', '2026-07-29 11:44:55.727'),
(617, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2019 Honda Pilot (VIN: 5FNYF6H67KB007781)', '2026-07-29 11:44:55.747'),
(618, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2022 Harley-Davidson Iron 883 (VIN: 1HD1YKK1XGB650003)', '2026-07-29 11:44:55.768'),
(619, NULL, 1, 'vehicle', 61, 'vehicle_updated', 'Vehicle updated: 2021 Toyota Camry', '2026-07-29 11:44:55.856'),
(620, NULL, 1, 'vehicle', 61, 'vehicle_deleted', 'Vehicle deleted: 2022 Harley-Davidson Iron 883', '2026-07-29 11:44:55.875'),
(621, NULL, 1, 'vehicle', 61, 'vehicles_bulk_deleted', 'Bulk deleted 1 vehicles', '2026-07-29 11:44:55.900'),
(622, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2020 Ford F-150', '2026-07-29 11:44:55.924'),
(623, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2000 Make0 Model0 (VIN: VIN178532549555800000)', '2026-07-29 11:44:55.984'),
(624, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2001 Make1 Model1 (VIN: VIN178532549555800001)', '2026-07-29 11:44:56.003'),
(625, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2002 Make2 Model2 (VIN: VIN178532549555800002)', '2026-07-29 11:44:56.021'),
(626, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2003 Make3 Model3 (VIN: VIN178532549555800003)', '2026-07-29 11:44:56.039'),
(627, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2004 Make4 Model4 (VIN: VIN178532549555800004)', '2026-07-29 11:44:56.060'),
(628, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2005 Make5 Model5 (VIN: VIN178532549555800005)', '2026-07-29 11:44:56.081'),
(629, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2006 Make6 Model6 (VIN: VIN178532549555800006)', '2026-07-29 11:44:56.101'),
(630, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2007 Make7 Model7 (VIN: VIN178532549555800007)', '2026-07-29 11:44:56.121'),
(631, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2008 Make8 Model8 (VIN: VIN178532549555800008)', '2026-07-29 11:44:56.141'),
(632, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2009 Make9 Model9 (VIN: VIN178532549555800009)', '2026-07-29 11:44:56.162'),
(633, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2010 Make10 Model10 (VIN: VIN178532549555800010)', '2026-07-29 11:44:56.183'),
(634, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2011 Make11 Model11 (VIN: VIN178532549555800011)', '2026-07-29 11:44:56.203'),
(635, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2012 Make12 Model12 (VIN: VIN178532549555800012)', '2026-07-29 11:44:56.223'),
(636, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2013 Make13 Model13 (VIN: VIN178532549555800013)', '2026-07-29 11:44:56.243'),
(637, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2014 Make14 Model14 (VIN: VIN178532549555800014)', '2026-07-29 11:44:56.283'),
(638, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2015 Make15 Model15 (VIN: VIN178532549555800015)', '2026-07-29 11:44:56.305'),
(639, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2016 Make16 Model16 (VIN: VIN178532549555800016)', '2026-07-29 11:44:56.329'),
(640, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2017 Make17 Model17 (VIN: VIN178532549555800017)', '2026-07-29 11:44:56.353'),
(641, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2018 Make18 Model18 (VIN: VIN178532549555800018)', '2026-07-29 11:44:56.376'),
(642, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2019 Make19 Model19 (VIN: VIN178532549555800019)', '2026-07-29 11:44:56.399'),
(643, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2020 Make20 Model20 (VIN: VIN178532549555800020)', '2026-07-29 11:44:56.424'),
(644, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2021 Make21 Model21 (VIN: VIN178532549555800021)', '2026-07-29 11:44:56.447'),
(645, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2022 Make22 Model22 (VIN: VIN178532549555800022)', '2026-07-29 11:44:56.471'),
(646, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2023 Make23 Model23 (VIN: VIN178532549555800023)', '2026-07-29 11:44:56.494'),
(647, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2024 Make24 Model24 (VIN: VIN178532549555800024)', '2026-07-29 11:44:56.517'),
(648, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2000 Make25 Model25 (VIN: VIN178532549555800025)', '2026-07-29 11:44:56.541'),
(649, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2001 Make26 Model26 (VIN: VIN178532549555800026)', '2026-07-29 11:44:56.565'),
(650, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2002 Make27 Model27 (VIN: VIN178532549555800027)', '2026-07-29 11:44:56.590'),
(651, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2003 Make28 Model28 (VIN: VIN178532549555800028)', '2026-07-29 11:44:56.617'),
(652, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2004 Make29 Model29 (VIN: VIN178532549555800029)', '2026-07-29 11:44:56.646'),
(653, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2005 Make30 Model30 (VIN: VIN178532549555800030)', '2026-07-29 11:44:56.671'),
(654, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2006 Make31 Model31 (VIN: VIN178532549555800031)', '2026-07-29 11:44:56.700'),
(655, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2007 Make32 Model32 (VIN: VIN178532549555800032)', '2026-07-29 11:44:56.729'),
(656, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2008 Make33 Model33 (VIN: VIN178532549555800033)', '2026-07-29 11:44:56.753'),
(657, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2009 Make34 Model34 (VIN: VIN178532549555800034)', '2026-07-29 11:44:56.778'),
(658, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2010 Make35 Model35 (VIN: VIN178532549555800035)', '2026-07-29 11:44:56.802'),
(659, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2011 Make36 Model36 (VIN: VIN178532549555800036)', '2026-07-29 11:44:56.826'),
(660, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2012 Make37 Model37 (VIN: VIN178532549555800037)', '2026-07-29 11:44:56.849'),
(661, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2013 Make38 Model38 (VIN: VIN178532549555800038)', '2026-07-29 11:44:56.873'),
(662, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2014 Make39 Model39 (VIN: VIN178532549555800039)', '2026-07-29 11:44:56.895'),
(663, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2015 Make40 Model40 (VIN: VIN178532549555800040)', '2026-07-29 11:44:56.921'),
(664, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2016 Make41 Model41 (VIN: VIN178532549555800041)', '2026-07-29 11:44:56.943'),
(665, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2017 Make42 Model42 (VIN: VIN178532549555800042)', '2026-07-29 11:44:56.973'),
(666, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2018 Make43 Model43 (VIN: VIN178532549555800043)', '2026-07-29 11:44:57.059'),
(667, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2019 Make44 Model44 (VIN: VIN178532549555800044)', '2026-07-29 11:44:57.107'),
(668, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2020 Make45 Model45 (VIN: VIN178532549555800045)', '2026-07-29 11:44:57.139'),
(669, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2021 Make46 Model46 (VIN: VIN178532549555800046)', '2026-07-29 11:44:57.174'),
(670, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2022 Make47 Model47 (VIN: VIN178532549555800047)', '2026-07-29 11:44:57.206'),
(671, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2023 Make48 Model48 (VIN: VIN178532549555800048)', '2026-07-29 11:44:57.238'),
(672, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2024 Make49 Model49 (VIN: VIN178532549555800049)', '2026-07-29 11:44:57.264'),
(673, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2000 Make50 Model50 (VIN: VIN178532549555800050)', '2026-07-29 11:44:57.425'),
(674, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2001 Make51 Model51 (VIN: VIN178532549555800051)', '2026-07-29 11:44:57.448'),
(675, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2002 Make52 Model52 (VIN: VIN178532549555800052)', '2026-07-29 11:44:57.472'),
(676, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2003 Make53 Model53 (VIN: VIN178532549555800053)', '2026-07-29 11:44:57.495'),
(677, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2004 Make54 Model54 (VIN: VIN178532549555800054)', '2026-07-29 11:44:57.522'),
(678, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2005 Make55 Model55 (VIN: VIN178532549555800055)', '2026-07-29 11:44:57.546'),
(679, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2006 Make56 Model56 (VIN: VIN178532549555800056)', '2026-07-29 11:44:57.569'),
(680, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2007 Make57 Model57 (VIN: VIN178532549555800057)', '2026-07-29 11:44:57.594'),
(681, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2008 Make58 Model58 (VIN: VIN178532549555800058)', '2026-07-29 11:44:57.618'),
(682, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2009 Make59 Model59 (VIN: VIN178532549555800059)', '2026-07-29 11:44:57.643'),
(683, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2010 Make60 Model60 (VIN: VIN178532549555800060)', '2026-07-29 11:44:57.670'),
(684, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2011 Make61 Model61 (VIN: VIN178532549555800061)', '2026-07-29 11:44:57.695'),
(685, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2012 Make62 Model62 (VIN: VIN178532549555800062)', '2026-07-29 11:44:57.724'),
(686, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2013 Make63 Model63 (VIN: VIN178532549555800063)', '2026-07-29 11:44:57.752'),
(687, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2014 Make64 Model64 (VIN: VIN178532549555800064)', '2026-07-29 11:44:57.777'),
(688, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2015 Make65 Model65 (VIN: VIN178532549555800065)', '2026-07-29 11:44:57.802'),
(689, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2016 Make66 Model66 (VIN: VIN178532549555800066)', '2026-07-29 11:44:57.830'),
(690, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2017 Make67 Model67 (VIN: VIN178532549555800067)', '2026-07-29 11:44:57.857'),
(691, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2018 Make68 Model68 (VIN: VIN178532549555800068)', '2026-07-29 11:44:57.882'),
(692, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2019 Make69 Model69 (VIN: VIN178532549555800069)', '2026-07-29 11:44:57.910'),
(693, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2020 Make70 Model70 (VIN: VIN178532549555800070)', '2026-07-29 11:44:57.937'),
(694, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2021 Make71 Model71 (VIN: VIN178532549555800071)', '2026-07-29 11:44:57.963'),
(695, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2022 Make72 Model72 (VIN: VIN178532549555800072)', '2026-07-29 11:44:57.989'),
(696, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2023 Make73 Model73 (VIN: VIN178532549555800073)', '2026-07-29 11:44:58.017'),
(697, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2024 Make74 Model74 (VIN: VIN178532549555800074)', '2026-07-29 11:44:58.047'),
(698, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2000 Make75 Model75 (VIN: VIN178532549555800075)', '2026-07-29 11:44:58.075'),
(699, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2001 Make76 Model76 (VIN: VIN178532549555800076)', '2026-07-29 11:44:58.101'),
(700, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2002 Make77 Model77 (VIN: VIN178532549555800077)', '2026-07-29 11:44:58.129'),
(701, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2003 Make78 Model78 (VIN: VIN178532549555800078)', '2026-07-29 11:44:58.156'),
(702, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2004 Make79 Model79 (VIN: VIN178532549555800079)', '2026-07-29 11:44:58.182'),
(703, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2005 Make80 Model80 (VIN: VIN178532549555800080)', '2026-07-29 11:44:58.213'),
(704, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2006 Make81 Model81 (VIN: VIN178532549555800081)', '2026-07-29 11:44:58.240'),
(705, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2007 Make82 Model82 (VIN: VIN178532549555800082)', '2026-07-29 11:44:58.266'),
(706, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2008 Make83 Model83 (VIN: VIN178532549555800083)', '2026-07-29 11:44:58.294'),
(707, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2009 Make84 Model84 (VIN: VIN178532549555800084)', '2026-07-29 11:44:58.323'),
(708, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2010 Make85 Model85 (VIN: VIN178532549555800085)', '2026-07-29 11:44:58.350'),
(709, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2011 Make86 Model86 (VIN: VIN178532549555800086)', '2026-07-29 11:44:58.378'),
(710, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2012 Make87 Model87 (VIN: VIN178532549555800087)', '2026-07-29 11:44:58.406'),
(711, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2013 Make88 Model88 (VIN: VIN178532549555800088)', '2026-07-29 11:44:58.444'),
(712, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2014 Make89 Model89 (VIN: VIN178532549555800089)', '2026-07-29 11:44:58.473'),
(713, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2015 Make90 Model90 (VIN: VIN178532549555800090)', '2026-07-29 11:44:58.500'),
(714, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2016 Make91 Model91 (VIN: VIN178532549555800091)', '2026-07-29 11:44:58.528'),
(715, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2017 Make92 Model92 (VIN: VIN178532549555800092)', '2026-07-29 11:44:58.556'),
(716, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2018 Make93 Model93 (VIN: VIN178532549555800093)', '2026-07-29 11:44:58.584'),
(717, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2019 Make94 Model94 (VIN: VIN178532549555800094)', '2026-07-29 11:44:58.612'),
(718, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2020 Make95 Model95 (VIN: VIN178532549555800095)', '2026-07-29 11:44:58.641'),
(719, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2021 Make96 Model96 (VIN: VIN178532549555800096)', '2026-07-29 11:44:58.670'),
(720, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2022 Make97 Model97 (VIN: VIN178532549555800097)', '2026-07-29 11:44:58.699'),
(721, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2023 Make98 Model98 (VIN: VIN178532549555800098)', '2026-07-29 11:44:58.731'),
(722, NULL, 1, 'vehicle', 61, 'vehicle_added', 'Vehicle added: 2024 Make99 Model99 (VIN: VIN178532549555800099)', '2026-07-29 11:44:58.760'),
(723, NULL, 1, 'matter', 62, 'created', 'Matter MT-00015 created: Driver Module Test Matter [1785325498997]', '2026-07-29 11:44:59.120'),
(724, NULL, 1, 'vehicle', 62, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99001)', '2026-07-29 11:44:59.151'),
(725, NULL, 1, 'vehicle', 62, 'vehicle_added', 'Vehicle added: 2020 Ford F-150 (VIN: 1FTFW1E84MK119002)', '2026-07-29 11:44:59.168'),
(726, NULL, 1, 'party', 62, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:44:59.207'),
(727, NULL, 1, 'party', 62, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:44:59.234'),
(728, NULL, 1, 'party', 62, 'driver_exported', 'Exported 2 drivers in CSV format', '2026-07-29 11:44:59.317'),
(729, NULL, 1, 'matter', 63, 'created', 'Matter MT-00015 created: Driver Enhancement Test Matter [1785325499639]', '2026-07-29 11:44:59.764'),
(730, NULL, 1, 'vehicle', 63, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 11:44:59.800'),
(731, NULL, 1, 'vehicle', 63, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 11:44:59.819'),
(732, NULL, 1, 'party', 63, 'driver_profile_updated', 'Driver profile updated for David Driver (License: DL-DAVID-100)', '2026-07-29 11:44:59.892'),
(733, NULL, 1, 'party', 63, 'drivers_bulk_updated', 'Bulk operation \"bulk_update_employer\" completed for 1 drivers', '2026-07-29 11:44:59.918'),
(734, NULL, 1, 'party', 63, 'driver_imported', 'Imported drivers: 2 added, 0 updated, 1 skipped', '2026-07-29 11:44:59.961'),
(735, NULL, 1, 'matter', 64, 'created', 'Matter MT-00015 created: Feature 4 Unlimited Parties Test [1785325935024]', '2026-07-29 11:52:15.157'),
(736, NULL, 1, 'matter', 65, 'created', 'Matter MT-00015 created: Vehicle Module Test [1785325935998]', '2026-07-29 11:52:16.126'),
(737, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2021 Toyota Camry (VIN: 1HGCR2F8XHAL12345)', '2026-07-29 11:52:16.162'),
(738, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2019 Honda Pilot (VIN: 5FNYF6H67KB007781)', '2026-07-29 11:52:16.184'),
(739, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2022 Harley-Davidson Iron 883 (VIN: 1HD1YKK1XGB650003)', '2026-07-29 11:52:16.207'),
(740, NULL, 1, 'vehicle', 65, 'vehicle_updated', 'Vehicle updated: 2021 Toyota Camry', '2026-07-29 11:52:16.302'),
(741, NULL, 1, 'vehicle', 65, 'vehicle_deleted', 'Vehicle deleted: 2022 Harley-Davidson Iron 883', '2026-07-29 11:52:16.328'),
(742, NULL, 1, 'vehicle', 65, 'vehicles_bulk_deleted', 'Bulk deleted 1 vehicles', '2026-07-29 11:52:16.355'),
(743, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2020 Ford F-150', '2026-07-29 11:52:16.395'),
(744, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2000 Make0 Model0 (VIN: VIN178532593599800000)', '2026-07-29 11:52:16.466'),
(745, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2001 Make1 Model1 (VIN: VIN178532593599800001)', '2026-07-29 11:52:16.492'),
(746, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2002 Make2 Model2 (VIN: VIN178532593599800002)', '2026-07-29 11:52:16.523'),
(747, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2003 Make3 Model3 (VIN: VIN178532593599800003)', '2026-07-29 11:52:16.544'),
(748, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2004 Make4 Model4 (VIN: VIN178532593599800004)', '2026-07-29 11:52:16.564'),
(749, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2005 Make5 Model5 (VIN: VIN178532593599800005)', '2026-07-29 11:52:16.583'),
(750, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2006 Make6 Model6 (VIN: VIN178532593599800006)', '2026-07-29 11:52:16.606'),
(751, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2007 Make7 Model7 (VIN: VIN178532593599800007)', '2026-07-29 11:52:16.626'),
(752, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2008 Make8 Model8 (VIN: VIN178532593599800008)', '2026-07-29 11:52:16.646'),
(753, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2009 Make9 Model9 (VIN: VIN178532593599800009)', '2026-07-29 11:52:16.665'),
(754, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2010 Make10 Model10 (VIN: VIN178532593599800010)', '2026-07-29 11:52:16.687'),
(755, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2011 Make11 Model11 (VIN: VIN178532593599800011)', '2026-07-29 11:52:16.706'),
(756, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2012 Make12 Model12 (VIN: VIN178532593599800012)', '2026-07-29 11:52:16.727'),
(757, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2013 Make13 Model13 (VIN: VIN178532593599800013)', '2026-07-29 11:52:16.747'),
(758, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2014 Make14 Model14 (VIN: VIN178532593599800014)', '2026-07-29 11:52:16.766'),
(759, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2015 Make15 Model15 (VIN: VIN178532593599800015)', '2026-07-29 11:52:16.785'),
(760, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2016 Make16 Model16 (VIN: VIN178532593599800016)', '2026-07-29 11:52:16.805'),
(761, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2017 Make17 Model17 (VIN: VIN178532593599800017)', '2026-07-29 11:52:16.829'),
(762, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2018 Make18 Model18 (VIN: VIN178532593599800018)', '2026-07-29 11:52:16.848'),
(763, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2019 Make19 Model19 (VIN: VIN178532593599800019)', '2026-07-29 11:52:16.869'),
(764, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2020 Make20 Model20 (VIN: VIN178532593599800020)', '2026-07-29 11:52:16.890'),
(765, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2021 Make21 Model21 (VIN: VIN178532593599800021)', '2026-07-29 11:52:16.910'),
(766, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2022 Make22 Model22 (VIN: VIN178532593599800022)', '2026-07-29 11:52:16.930'),
(767, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2023 Make23 Model23 (VIN: VIN178532593599800023)', '2026-07-29 11:52:16.951'),
(768, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2024 Make24 Model24 (VIN: VIN178532593599800024)', '2026-07-29 11:52:16.995'),
(769, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2000 Make25 Model25 (VIN: VIN178532593599800025)', '2026-07-29 11:52:17.018'),
(770, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2001 Make26 Model26 (VIN: VIN178532593599800026)', '2026-07-29 11:52:17.040'),
(771, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2002 Make27 Model27 (VIN: VIN178532593599800027)', '2026-07-29 11:52:17.061'),
(772, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2003 Make28 Model28 (VIN: VIN178532593599800028)', '2026-07-29 11:52:17.082'),
(773, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2004 Make29 Model29 (VIN: VIN178532593599800029)', '2026-07-29 11:52:17.103'),
(774, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2005 Make30 Model30 (VIN: VIN178532593599800030)', '2026-07-29 11:52:17.125'),
(775, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2006 Make31 Model31 (VIN: VIN178532593599800031)', '2026-07-29 11:52:17.146'),
(776, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2007 Make32 Model32 (VIN: VIN178532593599800032)', '2026-07-29 11:52:17.169'),
(777, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2008 Make33 Model33 (VIN: VIN178532593599800033)', '2026-07-29 11:52:17.190'),
(778, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2009 Make34 Model34 (VIN: VIN178532593599800034)', '2026-07-29 11:52:17.212'),
(779, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2010 Make35 Model35 (VIN: VIN178532593599800035)', '2026-07-29 11:52:17.235'),
(780, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2011 Make36 Model36 (VIN: VIN178532593599800036)', '2026-07-29 11:52:17.257'),
(781, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2012 Make37 Model37 (VIN: VIN178532593599800037)', '2026-07-29 11:52:17.279'),
(782, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2013 Make38 Model38 (VIN: VIN178532593599800038)', '2026-07-29 11:52:17.302'),
(783, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2014 Make39 Model39 (VIN: VIN178532593599800039)', '2026-07-29 11:52:17.325'),
(784, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2015 Make40 Model40 (VIN: VIN178532593599800040)', '2026-07-29 11:52:17.348'),
(785, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2016 Make41 Model41 (VIN: VIN178532593599800041)', '2026-07-29 11:52:17.371'),
(786, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2017 Make42 Model42 (VIN: VIN178532593599800042)', '2026-07-29 11:52:17.393'),
(787, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2018 Make43 Model43 (VIN: VIN178532593599800043)', '2026-07-29 11:52:17.415'),
(788, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2019 Make44 Model44 (VIN: VIN178532593599800044)', '2026-07-29 11:52:17.438'),
(789, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2020 Make45 Model45 (VIN: VIN178532593599800045)', '2026-07-29 11:52:17.461'),
(790, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2021 Make46 Model46 (VIN: VIN178532593599800046)', '2026-07-29 11:52:17.483'),
(791, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2022 Make47 Model47 (VIN: VIN178532593599800047)', '2026-07-29 11:52:17.506'),
(792, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2023 Make48 Model48 (VIN: VIN178532593599800048)', '2026-07-29 11:52:17.530'),
(793, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2024 Make49 Model49 (VIN: VIN178532593599800049)', '2026-07-29 11:52:17.553'),
(794, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2000 Make50 Model50 (VIN: VIN178532593599800050)', '2026-07-29 11:52:17.576'),
(795, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2001 Make51 Model51 (VIN: VIN178532593599800051)', '2026-07-29 11:52:17.599'),
(796, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2002 Make52 Model52 (VIN: VIN178532593599800052)', '2026-07-29 11:52:17.622'),
(797, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2003 Make53 Model53 (VIN: VIN178532593599800053)', '2026-07-29 11:52:17.645'),
(798, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2004 Make54 Model54 (VIN: VIN178532593599800054)', '2026-07-29 11:52:17.669'),
(799, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2005 Make55 Model55 (VIN: VIN178532593599800055)', '2026-07-29 11:52:17.693'),
(800, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2006 Make56 Model56 (VIN: VIN178532593599800056)', '2026-07-29 11:52:17.718'),
(801, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2007 Make57 Model57 (VIN: VIN178532593599800057)', '2026-07-29 11:52:17.741'),
(802, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2008 Make58 Model58 (VIN: VIN178532593599800058)', '2026-07-29 11:52:17.765'),
(803, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2009 Make59 Model59 (VIN: VIN178532593599800059)', '2026-07-29 11:52:17.790'),
(804, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2010 Make60 Model60 (VIN: VIN178532593599800060)', '2026-07-29 11:52:17.816'),
(805, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2011 Make61 Model61 (VIN: VIN178532593599800061)', '2026-07-29 11:52:18.041'),
(806, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2012 Make62 Model62 (VIN: VIN178532593599800062)', '2026-07-29 11:52:18.068'),
(807, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2013 Make63 Model63 (VIN: VIN178532593599800063)', '2026-07-29 11:52:18.095'),
(808, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2014 Make64 Model64 (VIN: VIN178532593599800064)', '2026-07-29 11:52:18.120'),
(809, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2015 Make65 Model65 (VIN: VIN178532593599800065)', '2026-07-29 11:52:18.147'),
(810, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2016 Make66 Model66 (VIN: VIN178532593599800066)', '2026-07-29 11:52:18.173'),
(811, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2017 Make67 Model67 (VIN: VIN178532593599800067)', '2026-07-29 11:52:18.199'),
(812, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2018 Make68 Model68 (VIN: VIN178532593599800068)', '2026-07-29 11:52:18.224'),
(813, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2019 Make69 Model69 (VIN: VIN178532593599800069)', '2026-07-29 11:52:18.249'),
(814, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2020 Make70 Model70 (VIN: VIN178532593599800070)', '2026-07-29 11:52:18.275'),
(815, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2021 Make71 Model71 (VIN: VIN178532593599800071)', '2026-07-29 11:52:18.301'),
(816, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2022 Make72 Model72 (VIN: VIN178532593599800072)', '2026-07-29 11:52:18.330'),
(817, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2023 Make73 Model73 (VIN: VIN178532593599800073)', '2026-07-29 11:52:18.358'),
(818, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2024 Make74 Model74 (VIN: VIN178532593599800074)', '2026-07-29 11:52:18.385'),
(819, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2000 Make75 Model75 (VIN: VIN178532593599800075)', '2026-07-29 11:52:18.413'),
(820, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2001 Make76 Model76 (VIN: VIN178532593599800076)', '2026-07-29 11:52:18.442'),
(821, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2002 Make77 Model77 (VIN: VIN178532593599800077)', '2026-07-29 11:52:18.469'),
(822, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2003 Make78 Model78 (VIN: VIN178532593599800078)', '2026-07-29 11:52:18.496'),
(823, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2004 Make79 Model79 (VIN: VIN178532593599800079)', '2026-07-29 11:52:18.523'),
(824, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2005 Make80 Model80 (VIN: VIN178532593599800080)', '2026-07-29 11:52:18.550'),
(825, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2006 Make81 Model81 (VIN: VIN178532593599800081)', '2026-07-29 11:52:18.576'),
(826, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2007 Make82 Model82 (VIN: VIN178532593599800082)', '2026-07-29 11:52:18.603'),
(827, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2008 Make83 Model83 (VIN: VIN178532593599800083)', '2026-07-29 11:52:18.632'),
(828, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2009 Make84 Model84 (VIN: VIN178532593599800084)', '2026-07-29 11:52:18.659'),
(829, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2010 Make85 Model85 (VIN: VIN178532593599800085)', '2026-07-29 11:52:18.687'),
(830, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2011 Make86 Model86 (VIN: VIN178532593599800086)', '2026-07-29 11:52:18.715'),
(831, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2012 Make87 Model87 (VIN: VIN178532593599800087)', '2026-07-29 11:52:18.741'),
(832, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2013 Make88 Model88 (VIN: VIN178532593599800088)', '2026-07-29 11:52:18.769'),
(833, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2014 Make89 Model89 (VIN: VIN178532593599800089)', '2026-07-29 11:52:18.797'),
(834, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2015 Make90 Model90 (VIN: VIN178532593599800090)', '2026-07-29 11:52:18.824'),
(835, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2016 Make91 Model91 (VIN: VIN178532593599800091)', '2026-07-29 11:52:18.852'),
(836, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2017 Make92 Model92 (VIN: VIN178532593599800092)', '2026-07-29 11:52:18.912'),
(837, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2018 Make93 Model93 (VIN: VIN178532593599800093)', '2026-07-29 11:52:18.940'),
(838, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2019 Make94 Model94 (VIN: VIN178532593599800094)', '2026-07-29 11:52:18.969'),
(839, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2020 Make95 Model95 (VIN: VIN178532593599800095)', '2026-07-29 11:52:18.998'),
(840, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2021 Make96 Model96 (VIN: VIN178532593599800096)', '2026-07-29 11:52:19.027'),
(841, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2022 Make97 Model97 (VIN: VIN178532593599800097)', '2026-07-29 11:52:19.059'),
(842, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2023 Make98 Model98 (VIN: VIN178532593599800098)', '2026-07-29 11:52:19.090'),
(843, NULL, 1, 'vehicle', 65, 'vehicle_added', 'Vehicle added: 2024 Make99 Model99 (VIN: VIN178532593599800099)', '2026-07-29 11:52:19.120'),
(844, NULL, 1, 'matter', 66, 'created', 'Matter MT-00015 created: Driver Module Test Matter [1785325939350]', '2026-07-29 11:52:19.477'),
(845, NULL, 1, 'vehicle', 66, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99001)', '2026-07-29 11:52:19.508'),
(846, NULL, 1, 'vehicle', 66, 'vehicle_added', 'Vehicle added: 2020 Ford F-150 (VIN: 1FTFW1E84MK119002)', '2026-07-29 11:52:19.526'),
(847, NULL, 1, 'party', 66, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:52:19.570'),
(848, NULL, 1, 'party', 66, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 11:52:19.596'),
(849, NULL, 1, 'party', 66, 'driver_exported', 'Exported 2 drivers in CSV format', '2026-07-29 11:52:19.681'),
(850, NULL, 1, 'matter', 67, 'created', 'Matter MT-00015 created: Driver Enhancement Test Matter [1785325940005]', '2026-07-29 11:52:20.129'),
(851, NULL, 1, 'vehicle', 67, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 11:52:20.165'),
(852, NULL, 1, 'vehicle', 67, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 11:52:20.182'),
(853, NULL, 1, 'party', 67, 'driver_profile_updated', 'Driver profile updated for David Driver (License: DL-DAVID-100)', '2026-07-29 11:52:20.254'),
(854, NULL, 1, 'party', 67, 'drivers_bulk_updated', 'Bulk operation \"bulk_update_employer\" completed for 1 drivers', '2026-07-29 11:52:20.283'),
(855, NULL, 1, 'party', 67, 'driver_imported', 'Imported drivers: 2 added, 0 updated, 1 skipped', '2026-07-29 11:52:20.322'),
(856, NULL, 1, 'matter', 68, 'created', 'Matter MT-00015 created: Feature 7 Passenger Module Test Case [1785326512540]', '2026-07-29 12:01:52.666'),
(857, NULL, 1, 'vehicle', 68, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99002540)', '2026-07-29 12:01:52.701'),
(858, NULL, 1, 'vehicle', 68, 'vehicle_added', 'Vehicle added: 2021 Ford Explorer (VIN: 1FTFW1E84MK119002540)', '2026-07-29 12:01:52.721'),
(859, NULL, 1, 'party', 68, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:01:52.782'),
(860, NULL, 1, 'matter', 69, 'created', 'Matter MT-00016 created: Feature 7 Passenger Module Test Case [1785326532365]', '2026-07-29 12:02:12.491'),
(861, NULL, 1, 'matter', 70, 'created', 'Matter MT-00017 created: Feature 7 Passenger Module Test Case [1785326555005]', '2026-07-29 12:02:35.129'),
(862, NULL, 1, 'vehicle', 70, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99005005)', '2026-07-29 12:02:35.162'),
(863, NULL, 1, 'vehicle', 70, 'vehicle_added', 'Vehicle added: 2021 Ford Explorer (VIN: 1FTFW1E84MK119005005)', '2026-07-29 12:02:35.181'),
(864, NULL, 1, 'party', 70, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:02:35.244'),
(865, NULL, 1, 'matter', 71, 'created', 'Matter MT-00018 created: Feature 7 Passenger Module Test Case [1785326570759]', '2026-07-29 12:02:50.887'),
(866, NULL, 1, 'vehicle', 71, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99000759)', '2026-07-29 12:02:50.921'),
(867, NULL, 1, 'vehicle', 71, 'vehicle_added', 'Vehicle added: 2021 Ford Explorer (VIN: 1FTFW1E84MK119000759)', '2026-07-29 12:02:50.942'),
(868, NULL, 1, 'party', 71, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:02:51.006'),
(869, NULL, 1, 'party', 71, 'passengers_bulk_updated', 'Bulk operation \"bulk_assign_vehicle\" completed for 2 passengers', '2026-07-29 12:02:51.057'),
(870, NULL, 1, 'party', 71, 'passenger_imported', 'Imported passengers: 2 added, 0 updated, 1 skipped', '2026-07-29 12:02:51.099'),
(871, NULL, 1, 'party', 71, 'passenger_exported', 'Exported 4 passengers in CSV format', '2026-07-29 12:02:51.136'),
(872, NULL, 1, 'matter', 72, 'created', 'Matter MT-00019 created: Feature 7 Passenger Module Test Case [1785326583497]', '2026-07-29 12:03:03.634'),
(873, NULL, 1, 'vehicle', 72, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99003497)', '2026-07-29 12:03:03.668'),
(874, NULL, 1, 'vehicle', 72, 'vehicle_added', 'Vehicle added: 2021 Ford Explorer (VIN: 1FTFW1E84MK119003497)', '2026-07-29 12:03:03.687'),
(875, NULL, 1, 'party', 72, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:03:03.749'),
(876, NULL, 1, 'party', 72, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:03:03.768'),
(877, NULL, 1, 'party', 72, 'passengers_bulk_updated', 'Bulk operation \"bulk_assign_vehicle\" completed for 2 passengers', '2026-07-29 12:03:03.819'),
(878, NULL, 1, 'party', 72, 'passenger_imported', 'Imported passengers: 2 added, 0 updated, 1 skipped', '2026-07-29 12:03:03.858'),
(879, NULL, 1, 'party', 72, 'passenger_exported', 'Exported 4 passengers in CSV format', '2026-07-29 12:03:03.895'),
(880, NULL, 1, 'matter', 73, 'created', 'Matter MT-00020 created: Feature 7 Passenger Module Test Case [1785326595838]', '2026-07-29 12:03:15.967'),
(881, NULL, 1, 'vehicle', 73, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99005838)', '2026-07-29 12:03:16.002'),
(882, NULL, 1, 'vehicle', 73, 'vehicle_added', 'Vehicle added: 2021 Ford Explorer (VIN: 1FTFW1E84MK119005838)', '2026-07-29 12:03:16.024'),
(883, NULL, 1, 'party', 73, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:03:16.091'),
(884, NULL, 1, 'party', 73, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:03:16.111'),
(885, NULL, 1, 'party', 73, 'passengers_bulk_updated', 'Bulk operation \"bulk_assign_vehicle\" completed for 2 passengers', '2026-07-29 12:03:16.169'),
(886, NULL, 1, 'party', 73, 'passenger_imported', 'Imported passengers: 2 added, 0 updated, 1 skipped', '2026-07-29 12:03:16.208'),
(887, NULL, 1, 'party', 73, 'passenger_exported', 'Exported 4 passengers in CSV format', '2026-07-29 12:03:16.249'),
(888, NULL, 1, 'matter', 74, 'created', 'Matter MT-00021 created: Feature 4 Unlimited Parties Test [1785326602794]', '2026-07-29 12:03:22.933'),
(889, NULL, 1, 'matter', 75, 'created', 'Matter MT-00021 created: Vehicle Module Test [1785326603819]', '2026-07-29 12:03:23.950'),
(890, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2021 Toyota Camry (VIN: 1HGCR2F8XHAL12345)', '2026-07-29 12:03:23.985'),
(891, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2019 Honda Pilot (VIN: 5FNYF6H67KB007781)', '2026-07-29 12:03:24.007'),
(892, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2022 Harley-Davidson Iron 883 (VIN: 1HD1YKK1XGB650003)', '2026-07-29 12:03:24.029'),
(893, NULL, 1, 'vehicle', 75, 'vehicle_updated', 'Vehicle updated: 2021 Toyota Camry', '2026-07-29 12:03:24.115'),
(894, NULL, 1, 'vehicle', 75, 'vehicle_deleted', 'Vehicle deleted: 2022 Harley-Davidson Iron 883', '2026-07-29 12:03:24.134'),
(895, NULL, 1, 'vehicle', 75, 'vehicles_bulk_deleted', 'Bulk deleted 1 vehicles', '2026-07-29 12:03:24.159'),
(896, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2020 Ford F-150', '2026-07-29 12:03:24.185'),
(897, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2000 Make0 Model0 (VIN: VIN178532660381900000)', '2026-07-29 12:03:24.286'),
(898, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2001 Make1 Model1 (VIN: VIN178532660381900001)', '2026-07-29 12:03:24.306'),
(899, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2002 Make2 Model2 (VIN: VIN178532660381900002)', '2026-07-29 12:03:24.325'),
(900, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2003 Make3 Model3 (VIN: VIN178532660381900003)', '2026-07-29 12:03:24.348'),
(901, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2004 Make4 Model4 (VIN: VIN178532660381900004)', '2026-07-29 12:03:24.369'),
(902, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2005 Make5 Model5 (VIN: VIN178532660381900005)', '2026-07-29 12:03:24.388'),
(903, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2006 Make6 Model6 (VIN: VIN178532660381900006)', '2026-07-29 12:03:24.408');
INSERT INTO `activities` (`id`, `matter_id`, `actor_user_id`, `entity_type`, `entity_id`, `action`, `description`, `created_at`) VALUES
(904, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2007 Make7 Model7 (VIN: VIN178532660381900007)', '2026-07-29 12:03:24.427'),
(905, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2008 Make8 Model8 (VIN: VIN178532660381900008)', '2026-07-29 12:03:24.446'),
(906, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2009 Make9 Model9 (VIN: VIN178532660381900009)', '2026-07-29 12:03:24.468'),
(907, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2010 Make10 Model10 (VIN: VIN178532660381900010)', '2026-07-29 12:03:24.489'),
(908, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2011 Make11 Model11 (VIN: VIN178532660381900011)', '2026-07-29 12:03:24.510'),
(909, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2012 Make12 Model12 (VIN: VIN178532660381900012)', '2026-07-29 12:03:24.533'),
(910, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2013 Make13 Model13 (VIN: VIN178532660381900013)', '2026-07-29 12:03:24.555'),
(911, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2014 Make14 Model14 (VIN: VIN178532660381900014)', '2026-07-29 12:03:24.578'),
(912, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2015 Make15 Model15 (VIN: VIN178532660381900015)', '2026-07-29 12:03:24.600'),
(913, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2016 Make16 Model16 (VIN: VIN178532660381900016)', '2026-07-29 12:03:24.624'),
(914, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2017 Make17 Model17 (VIN: VIN178532660381900017)', '2026-07-29 12:03:24.646'),
(915, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2018 Make18 Model18 (VIN: VIN178532660381900018)', '2026-07-29 12:03:24.674'),
(916, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2019 Make19 Model19 (VIN: VIN178532660381900019)', '2026-07-29 12:03:24.708'),
(917, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2020 Make20 Model20 (VIN: VIN178532660381900020)', '2026-07-29 12:03:24.734'),
(918, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2021 Make21 Model21 (VIN: VIN178532660381900021)', '2026-07-29 12:03:24.759'),
(919, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2022 Make22 Model22 (VIN: VIN178532660381900022)', '2026-07-29 12:03:24.782'),
(920, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2023 Make23 Model23 (VIN: VIN178532660381900023)', '2026-07-29 12:03:24.807'),
(921, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2024 Make24 Model24 (VIN: VIN178532660381900024)', '2026-07-29 12:03:24.832'),
(922, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2000 Make25 Model25 (VIN: VIN178532660381900025)', '2026-07-29 12:03:24.856'),
(923, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2001 Make26 Model26 (VIN: VIN178532660381900026)', '2026-07-29 12:03:24.881'),
(924, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2002 Make27 Model27 (VIN: VIN178532660381900027)', '2026-07-29 12:03:24.907'),
(925, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2003 Make28 Model28 (VIN: VIN178532660381900028)', '2026-07-29 12:03:24.932'),
(926, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2004 Make29 Model29 (VIN: VIN178532660381900029)', '2026-07-29 12:03:24.956'),
(927, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2005 Make30 Model30 (VIN: VIN178532660381900030)', '2026-07-29 12:03:24.982'),
(928, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2006 Make31 Model31 (VIN: VIN178532660381900031)', '2026-07-29 12:03:25.007'),
(929, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2007 Make32 Model32 (VIN: VIN178532660381900032)', '2026-07-29 12:03:25.081'),
(930, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2008 Make33 Model33 (VIN: VIN178532660381900033)', '2026-07-29 12:03:25.252'),
(931, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2009 Make34 Model34 (VIN: VIN178532660381900034)', '2026-07-29 12:03:25.321'),
(932, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2010 Make35 Model35 (VIN: VIN178532660381900035)', '2026-07-29 12:03:25.347'),
(933, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2011 Make36 Model36 (VIN: VIN178532660381900036)', '2026-07-29 12:03:25.370'),
(934, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2012 Make37 Model37 (VIN: VIN178532660381900037)', '2026-07-29 12:03:25.393'),
(935, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2013 Make38 Model38 (VIN: VIN178532660381900038)', '2026-07-29 12:03:25.416'),
(936, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2014 Make39 Model39 (VIN: VIN178532660381900039)', '2026-07-29 12:03:25.439'),
(937, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2015 Make40 Model40 (VIN: VIN178532660381900040)', '2026-07-29 12:03:25.461'),
(938, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2016 Make41 Model41 (VIN: VIN178532660381900041)', '2026-07-29 12:03:25.483'),
(939, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2017 Make42 Model42 (VIN: VIN178532660381900042)', '2026-07-29 12:03:25.507'),
(940, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2018 Make43 Model43 (VIN: VIN178532660381900043)', '2026-07-29 12:03:25.529'),
(941, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2019 Make44 Model44 (VIN: VIN178532660381900044)', '2026-07-29 12:03:25.553'),
(942, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2020 Make45 Model45 (VIN: VIN178532660381900045)', '2026-07-29 12:03:25.576'),
(943, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2021 Make46 Model46 (VIN: VIN178532660381900046)', '2026-07-29 12:03:25.599'),
(944, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2022 Make47 Model47 (VIN: VIN178532660381900047)', '2026-07-29 12:03:25.624'),
(945, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2023 Make48 Model48 (VIN: VIN178532660381900048)', '2026-07-29 12:03:25.649'),
(946, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2024 Make49 Model49 (VIN: VIN178532660381900049)', '2026-07-29 12:03:25.673'),
(947, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2000 Make50 Model50 (VIN: VIN178532660381900050)', '2026-07-29 12:03:25.697'),
(948, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2001 Make51 Model51 (VIN: VIN178532660381900051)', '2026-07-29 12:03:25.721'),
(949, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2002 Make52 Model52 (VIN: VIN178532660381900052)', '2026-07-29 12:03:25.745'),
(950, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2003 Make53 Model53 (VIN: VIN178532660381900053)', '2026-07-29 12:03:25.769'),
(951, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2004 Make54 Model54 (VIN: VIN178532660381900054)', '2026-07-29 12:03:25.793'),
(952, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2005 Make55 Model55 (VIN: VIN178532660381900055)', '2026-07-29 12:03:25.816'),
(953, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2006 Make56 Model56 (VIN: VIN178532660381900056)', '2026-07-29 12:03:25.841'),
(954, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2007 Make57 Model57 (VIN: VIN178532660381900057)', '2026-07-29 12:03:25.867'),
(955, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2008 Make58 Model58 (VIN: VIN178532660381900058)', '2026-07-29 12:03:25.892'),
(956, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2009 Make59 Model59 (VIN: VIN178532660381900059)', '2026-07-29 12:03:25.917'),
(957, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2010 Make60 Model60 (VIN: VIN178532660381900060)', '2026-07-29 12:03:25.943'),
(958, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2011 Make61 Model61 (VIN: VIN178532660381900061)', '2026-07-29 12:03:25.968'),
(959, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2012 Make62 Model62 (VIN: VIN178532660381900062)', '2026-07-29 12:03:25.993'),
(960, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2013 Make63 Model63 (VIN: VIN178532660381900063)', '2026-07-29 12:03:26.019'),
(961, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2014 Make64 Model64 (VIN: VIN178532660381900064)', '2026-07-29 12:03:26.045'),
(962, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2015 Make65 Model65 (VIN: VIN178532660381900065)', '2026-07-29 12:03:26.070'),
(963, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2016 Make66 Model66 (VIN: VIN178532660381900066)', '2026-07-29 12:03:26.094'),
(964, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2017 Make67 Model67 (VIN: VIN178532660381900067)', '2026-07-29 12:03:26.120'),
(965, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2018 Make68 Model68 (VIN: VIN178532660381900068)', '2026-07-29 12:03:26.146'),
(966, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2019 Make69 Model69 (VIN: VIN178532660381900069)', '2026-07-29 12:03:26.174'),
(967, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2020 Make70 Model70 (VIN: VIN178532660381900070)', '2026-07-29 12:03:26.200'),
(968, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2021 Make71 Model71 (VIN: VIN178532660381900071)', '2026-07-29 12:03:26.226'),
(969, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2022 Make72 Model72 (VIN: VIN178532660381900072)', '2026-07-29 12:03:26.254'),
(970, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2023 Make73 Model73 (VIN: VIN178532660381900073)', '2026-07-29 12:03:26.439'),
(971, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2024 Make74 Model74 (VIN: VIN178532660381900074)', '2026-07-29 12:03:26.527'),
(972, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2000 Make75 Model75 (VIN: VIN178532660381900075)', '2026-07-29 12:03:26.557'),
(973, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2001 Make76 Model76 (VIN: VIN178532660381900076)', '2026-07-29 12:03:26.587'),
(974, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2002 Make77 Model77 (VIN: VIN178532660381900077)', '2026-07-29 12:03:26.616'),
(975, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2003 Make78 Model78 (VIN: VIN178532660381900078)', '2026-07-29 12:03:26.645'),
(976, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2004 Make79 Model79 (VIN: VIN178532660381900079)', '2026-07-29 12:03:26.674'),
(977, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2005 Make80 Model80 (VIN: VIN178532660381900080)', '2026-07-29 12:03:26.700'),
(978, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2006 Make81 Model81 (VIN: VIN178532660381900081)', '2026-07-29 12:03:26.727'),
(979, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2007 Make82 Model82 (VIN: VIN178532660381900082)', '2026-07-29 12:03:26.755'),
(980, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2008 Make83 Model83 (VIN: VIN178532660381900083)', '2026-07-29 12:03:26.784'),
(981, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2009 Make84 Model84 (VIN: VIN178532660381900084)', '2026-07-29 12:03:26.811'),
(982, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2010 Make85 Model85 (VIN: VIN178532660381900085)', '2026-07-29 12:03:26.839'),
(983, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2011 Make86 Model86 (VIN: VIN178532660381900086)', '2026-07-29 12:03:26.867'),
(984, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2012 Make87 Model87 (VIN: VIN178532660381900087)', '2026-07-29 12:03:26.897'),
(985, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2013 Make88 Model88 (VIN: VIN178532660381900088)', '2026-07-29 12:03:26.925'),
(986, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2014 Make89 Model89 (VIN: VIN178532660381900089)', '2026-07-29 12:03:26.951'),
(987, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2015 Make90 Model90 (VIN: VIN178532660381900090)', '2026-07-29 12:03:26.978'),
(988, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2016 Make91 Model91 (VIN: VIN178532660381900091)', '2026-07-29 12:03:27.007'),
(989, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2017 Make92 Model92 (VIN: VIN178532660381900092)', '2026-07-29 12:03:27.035'),
(990, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2018 Make93 Model93 (VIN: VIN178532660381900093)', '2026-07-29 12:03:27.063'),
(991, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2019 Make94 Model94 (VIN: VIN178532660381900094)', '2026-07-29 12:03:27.092'),
(992, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2020 Make95 Model95 (VIN: VIN178532660381900095)', '2026-07-29 12:03:27.120'),
(993, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2021 Make96 Model96 (VIN: VIN178532660381900096)', '2026-07-29 12:03:27.153'),
(994, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2022 Make97 Model97 (VIN: VIN178532660381900097)', '2026-07-29 12:03:27.185'),
(995, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2023 Make98 Model98 (VIN: VIN178532660381900098)', '2026-07-29 12:03:27.217'),
(996, NULL, 1, 'vehicle', 75, 'vehicle_added', 'Vehicle added: 2024 Make99 Model99 (VIN: VIN178532660381900099)', '2026-07-29 12:03:27.247'),
(997, NULL, 1, 'matter', 76, 'created', 'Matter MT-00021 created: Driver Module Test Matter [1785326607479]', '2026-07-29 12:03:27.609'),
(998, NULL, 1, 'vehicle', 76, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99001)', '2026-07-29 12:03:27.641'),
(999, NULL, 1, 'vehicle', 76, 'vehicle_added', 'Vehicle added: 2020 Ford F-150 (VIN: 1FTFW1E84MK119002)', '2026-07-29 12:03:27.660'),
(1000, NULL, 1, 'party', 76, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 12:03:27.701'),
(1001, NULL, 1, 'party', 76, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 12:03:27.726'),
(1002, NULL, 1, 'party', 76, 'driver_exported', 'Exported 2 drivers in CSV format', '2026-07-29 12:03:27.808'),
(1003, NULL, 1, 'matter', 77, 'created', 'Matter MT-00021 created: Driver Enhancement Test Matter [1785326608181]', '2026-07-29 12:03:28.306'),
(1004, NULL, 1, 'vehicle', 77, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 12:03:28.340'),
(1005, NULL, 1, 'vehicle', 77, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 12:03:28.359'),
(1006, NULL, 1, 'party', 77, 'driver_profile_updated', 'Driver profile updated for David Driver (License: DL-DAVID-100)', '2026-07-29 12:03:28.435'),
(1007, NULL, 1, 'party', 77, 'drivers_bulk_updated', 'Bulk operation \"bulk_update_employer\" completed for 1 drivers', '2026-07-29 12:03:28.463'),
(1008, NULL, 1, 'party', 77, 'driver_imported', 'Imported drivers: 2 added, 0 updated, 1 skipped', '2026-07-29 12:03:28.502'),
(1009, NULL, 1, 'matter', 78, 'created', 'Matter MT-00021 created: Feature 7 Passenger Module Test Case [1785326608848]', '2026-07-29 12:03:28.972'),
(1010, NULL, 1, 'vehicle', 78, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99008848)', '2026-07-29 12:03:29.005'),
(1011, NULL, 1, 'vehicle', 78, 'vehicle_added', 'Vehicle added: 2021 Ford Explorer (VIN: 1FTFW1E84MK119008848)', '2026-07-29 12:03:29.024'),
(1012, NULL, 1, 'party', 78, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:03:29.086'),
(1013, NULL, 1, 'party', 78, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:03:29.105'),
(1014, NULL, 1, 'party', 78, 'passengers_bulk_updated', 'Bulk operation \"bulk_assign_vehicle\" completed for 2 passengers', '2026-07-29 12:03:29.161'),
(1015, NULL, 1, 'party', 78, 'passenger_imported', 'Imported passengers: 2 added, 0 updated, 1 skipped', '2026-07-29 12:03:29.208'),
(1016, NULL, 1, 'party', 78, 'passenger_exported', 'Exported 4 passengers in CSV format', '2026-07-29 12:03:29.246'),
(1017, NULL, 1, 'matter', 79, 'created', 'Matter MT-00022 created: Feature 4 Unlimited Parties Test [1785327674994]', '2026-07-29 12:21:15.124'),
(1018, NULL, 1, 'matter', 80, 'created', 'Matter MT-00022 created: Vehicle Module Test [1785327676061]', '2026-07-29 12:21:16.195'),
(1019, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2021 Toyota Camry (VIN: 1HGCR2F8XHAL12345)', '2026-07-29 12:21:16.231'),
(1020, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2019 Honda Pilot (VIN: 5FNYF6H67KB007781)', '2026-07-29 12:21:16.250'),
(1021, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2022 Harley-Davidson Iron 883 (VIN: 1HD1YKK1XGB650003)', '2026-07-29 12:21:16.278'),
(1022, NULL, 1, 'vehicle', 80, 'vehicle_updated', 'Vehicle updated: 2021 Toyota Camry', '2026-07-29 12:21:16.379'),
(1023, NULL, 1, 'vehicle', 80, 'vehicle_deleted', 'Vehicle deleted: 2022 Harley-Davidson Iron 883', '2026-07-29 12:21:16.415'),
(1024, NULL, 1, 'vehicle', 80, 'vehicles_bulk_deleted', 'Bulk deleted 1 vehicles', '2026-07-29 12:21:16.444'),
(1025, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2020 Ford F-150', '2026-07-29 12:21:16.470'),
(1026, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2000 Make0 Model0 (VIN: VIN178532767606100000)', '2026-07-29 12:21:16.556'),
(1027, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2001 Make1 Model1 (VIN: VIN178532767606100001)', '2026-07-29 12:21:16.574'),
(1028, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2002 Make2 Model2 (VIN: VIN178532767606100002)', '2026-07-29 12:21:16.591'),
(1029, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2003 Make3 Model3 (VIN: VIN178532767606100003)', '2026-07-29 12:21:16.610'),
(1030, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2004 Make4 Model4 (VIN: VIN178532767606100004)', '2026-07-29 12:21:16.628'),
(1031, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2005 Make5 Model5 (VIN: VIN178532767606100005)', '2026-07-29 12:21:16.647'),
(1032, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2006 Make6 Model6 (VIN: VIN178532767606100006)', '2026-07-29 12:21:16.666'),
(1033, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2007 Make7 Model7 (VIN: VIN178532767606100007)', '2026-07-29 12:21:16.684'),
(1034, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2008 Make8 Model8 (VIN: VIN178532767606100008)', '2026-07-29 12:21:16.702'),
(1035, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2009 Make9 Model9 (VIN: VIN178532767606100009)', '2026-07-29 12:21:16.723'),
(1036, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2010 Make10 Model10 (VIN: VIN178532767606100010)', '2026-07-29 12:21:16.745'),
(1037, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2011 Make11 Model11 (VIN: VIN178532767606100011)', '2026-07-29 12:21:16.767'),
(1038, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2012 Make12 Model12 (VIN: VIN178532767606100012)', '2026-07-29 12:21:16.790'),
(1039, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2013 Make13 Model13 (VIN: VIN178532767606100013)', '2026-07-29 12:21:16.810'),
(1040, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2014 Make14 Model14 (VIN: VIN178532767606100014)', '2026-07-29 12:21:16.830'),
(1041, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2015 Make15 Model15 (VIN: VIN178532767606100015)', '2026-07-29 12:21:16.851'),
(1042, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2016 Make16 Model16 (VIN: VIN178532767606100016)', '2026-07-29 12:21:16.870'),
(1043, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2017 Make17 Model17 (VIN: VIN178532767606100017)', '2026-07-29 12:21:16.891'),
(1044, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2018 Make18 Model18 (VIN: VIN178532767606100018)', '2026-07-29 12:21:16.911'),
(1045, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2019 Make19 Model19 (VIN: VIN178532767606100019)', '2026-07-29 12:21:16.931'),
(1046, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2020 Make20 Model20 (VIN: VIN178532767606100020)', '2026-07-29 12:21:16.952'),
(1047, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2021 Make21 Model21 (VIN: VIN178532767606100021)', '2026-07-29 12:21:16.972'),
(1048, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2022 Make22 Model22 (VIN: VIN178532767606100022)', '2026-07-29 12:21:16.992'),
(1049, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2023 Make23 Model23 (VIN: VIN178532767606100023)', '2026-07-29 12:21:17.013'),
(1050, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2024 Make24 Model24 (VIN: VIN178532767606100024)', '2026-07-29 12:21:17.034'),
(1051, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2000 Make25 Model25 (VIN: VIN178532767606100025)', '2026-07-29 12:21:17.056'),
(1052, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2001 Make26 Model26 (VIN: VIN178532767606100026)', '2026-07-29 12:21:17.077'),
(1053, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2002 Make27 Model27 (VIN: VIN178532767606100027)', '2026-07-29 12:21:17.099'),
(1054, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2003 Make28 Model28 (VIN: VIN178532767606100028)', '2026-07-29 12:21:17.120'),
(1055, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2004 Make29 Model29 (VIN: VIN178532767606100029)', '2026-07-29 12:21:17.141'),
(1056, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2005 Make30 Model30 (VIN: VIN178532767606100030)', '2026-07-29 12:21:17.162'),
(1057, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2006 Make31 Model31 (VIN: VIN178532767606100031)', '2026-07-29 12:21:17.184'),
(1058, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2007 Make32 Model32 (VIN: VIN178532767606100032)', '2026-07-29 12:21:17.205'),
(1059, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2008 Make33 Model33 (VIN: VIN178532767606100033)', '2026-07-29 12:21:17.226'),
(1060, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2009 Make34 Model34 (VIN: VIN178532767606100034)', '2026-07-29 12:21:17.248'),
(1061, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2010 Make35 Model35 (VIN: VIN178532767606100035)', '2026-07-29 12:21:17.271'),
(1062, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2011 Make36 Model36 (VIN: VIN178532767606100036)', '2026-07-29 12:21:17.295'),
(1063, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2012 Make37 Model37 (VIN: VIN178532767606100037)', '2026-07-29 12:21:17.317'),
(1064, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2013 Make38 Model38 (VIN: VIN178532767606100038)', '2026-07-29 12:21:17.342'),
(1065, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2014 Make39 Model39 (VIN: VIN178532767606100039)', '2026-07-29 12:21:17.364'),
(1066, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2015 Make40 Model40 (VIN: VIN178532767606100040)', '2026-07-29 12:21:17.386'),
(1067, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2016 Make41 Model41 (VIN: VIN178532767606100041)', '2026-07-29 12:21:17.417'),
(1068, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2017 Make42 Model42 (VIN: VIN178532767606100042)', '2026-07-29 12:21:17.479'),
(1069, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2018 Make43 Model43 (VIN: VIN178532767606100043)', '2026-07-29 12:21:17.502'),
(1070, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2019 Make44 Model44 (VIN: VIN178532767606100044)', '2026-07-29 12:21:17.525'),
(1071, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2020 Make45 Model45 (VIN: VIN178532767606100045)', '2026-07-29 12:21:17.549'),
(1072, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2021 Make46 Model46 (VIN: VIN178532767606100046)', '2026-07-29 12:21:17.573'),
(1073, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2022 Make47 Model47 (VIN: VIN178532767606100047)', '2026-07-29 12:21:17.596'),
(1074, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2023 Make48 Model48 (VIN: VIN178532767606100048)', '2026-07-29 12:21:17.621'),
(1075, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2024 Make49 Model49 (VIN: VIN178532767606100049)', '2026-07-29 12:21:17.687'),
(1076, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2000 Make50 Model50 (VIN: VIN178532767606100050)', '2026-07-29 12:21:17.724'),
(1077, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2001 Make51 Model51 (VIN: VIN178532767606100051)', '2026-07-29 12:21:17.761'),
(1078, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2002 Make52 Model52 (VIN: VIN178532767606100052)', '2026-07-29 12:21:17.793'),
(1079, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2003 Make53 Model53 (VIN: VIN178532767606100053)', '2026-07-29 12:21:17.824'),
(1080, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2004 Make54 Model54 (VIN: VIN178532767606100054)', '2026-07-29 12:21:17.853'),
(1081, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2005 Make55 Model55 (VIN: VIN178532767606100055)', '2026-07-29 12:21:17.897'),
(1082, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2006 Make56 Model56 (VIN: VIN178532767606100056)', '2026-07-29 12:21:17.926'),
(1083, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2007 Make57 Model57 (VIN: VIN178532767606100057)', '2026-07-29 12:21:17.953'),
(1084, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2008 Make58 Model58 (VIN: VIN178532767606100058)', '2026-07-29 12:21:17.979'),
(1085, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2009 Make59 Model59 (VIN: VIN178532767606100059)', '2026-07-29 12:21:18.006'),
(1086, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2010 Make60 Model60 (VIN: VIN178532767606100060)', '2026-07-29 12:21:18.035'),
(1087, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2011 Make61 Model61 (VIN: VIN178532767606100061)', '2026-07-29 12:21:18.061'),
(1088, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2012 Make62 Model62 (VIN: VIN178532767606100062)', '2026-07-29 12:21:18.087'),
(1089, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2013 Make63 Model63 (VIN: VIN178532767606100063)', '2026-07-29 12:21:18.112'),
(1090, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2014 Make64 Model64 (VIN: VIN178532767606100064)', '2026-07-29 12:21:18.137'),
(1091, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2015 Make65 Model65 (VIN: VIN178532767606100065)', '2026-07-29 12:21:18.162'),
(1092, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2016 Make66 Model66 (VIN: VIN178532767606100066)', '2026-07-29 12:21:18.187'),
(1093, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2017 Make67 Model67 (VIN: VIN178532767606100067)', '2026-07-29 12:21:18.213'),
(1094, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2018 Make68 Model68 (VIN: VIN178532767606100068)', '2026-07-29 12:21:18.240'),
(1095, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2019 Make69 Model69 (VIN: VIN178532767606100069)', '2026-07-29 12:21:18.267'),
(1096, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2020 Make70 Model70 (VIN: VIN178532767606100070)', '2026-07-29 12:21:18.294'),
(1097, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2021 Make71 Model71 (VIN: VIN178532767606100071)', '2026-07-29 12:21:18.321'),
(1098, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2022 Make72 Model72 (VIN: VIN178532767606100072)', '2026-07-29 12:21:18.348'),
(1099, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2023 Make73 Model73 (VIN: VIN178532767606100073)', '2026-07-29 12:21:18.373'),
(1100, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2024 Make74 Model74 (VIN: VIN178532767606100074)', '2026-07-29 12:21:18.400'),
(1101, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2000 Make75 Model75 (VIN: VIN178532767606100075)', '2026-07-29 12:21:18.427'),
(1102, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2001 Make76 Model76 (VIN: VIN178532767606100076)', '2026-07-29 12:21:18.452'),
(1103, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2002 Make77 Model77 (VIN: VIN178532767606100077)', '2026-07-29 12:21:18.573'),
(1104, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2003 Make78 Model78 (VIN: VIN178532767606100078)', '2026-07-29 12:21:18.601'),
(1105, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2004 Make79 Model79 (VIN: VIN178532767606100079)', '2026-07-29 12:21:18.629'),
(1106, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2005 Make80 Model80 (VIN: VIN178532767606100080)', '2026-07-29 12:21:18.655'),
(1107, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2006 Make81 Model81 (VIN: VIN178532767606100081)', '2026-07-29 12:21:18.683'),
(1108, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2007 Make82 Model82 (VIN: VIN178532767606100082)', '2026-07-29 12:21:18.710'),
(1109, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2008 Make83 Model83 (VIN: VIN178532767606100083)', '2026-07-29 12:21:18.739'),
(1110, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2009 Make84 Model84 (VIN: VIN178532767606100084)', '2026-07-29 12:21:18.767'),
(1111, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2010 Make85 Model85 (VIN: VIN178532767606100085)', '2026-07-29 12:21:18.796'),
(1112, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2011 Make86 Model86 (VIN: VIN178532767606100086)', '2026-07-29 12:21:18.824'),
(1113, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2012 Make87 Model87 (VIN: VIN178532767606100087)', '2026-07-29 12:21:18.853'),
(1114, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2013 Make88 Model88 (VIN: VIN178532767606100088)', '2026-07-29 12:21:18.881'),
(1115, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2014 Make89 Model89 (VIN: VIN178532767606100089)', '2026-07-29 12:21:18.909'),
(1116, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2015 Make90 Model90 (VIN: VIN178532767606100090)', '2026-07-29 12:21:18.937'),
(1117, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2016 Make91 Model91 (VIN: VIN178532767606100091)', '2026-07-29 12:21:18.964'),
(1118, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2017 Make92 Model92 (VIN: VIN178532767606100092)', '2026-07-29 12:21:19.002'),
(1119, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2018 Make93 Model93 (VIN: VIN178532767606100093)', '2026-07-29 12:21:19.030'),
(1120, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2019 Make94 Model94 (VIN: VIN178532767606100094)', '2026-07-29 12:21:19.059'),
(1121, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2020 Make95 Model95 (VIN: VIN178532767606100095)', '2026-07-29 12:21:19.089'),
(1122, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2021 Make96 Model96 (VIN: VIN178532767606100096)', '2026-07-29 12:21:19.118'),
(1123, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2022 Make97 Model97 (VIN: VIN178532767606100097)', '2026-07-29 12:21:19.147'),
(1124, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2023 Make98 Model98 (VIN: VIN178532767606100098)', '2026-07-29 12:21:19.176'),
(1125, NULL, 1, 'vehicle', 80, 'vehicle_added', 'Vehicle added: 2024 Make99 Model99 (VIN: VIN178532767606100099)', '2026-07-29 12:21:19.207'),
(1126, NULL, 1, 'matter', 81, 'created', 'Matter MT-00022 created: Driver Module Test Matter [1785327679449]', '2026-07-29 12:21:19.581'),
(1127, NULL, 1, 'vehicle', 81, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99001)', '2026-07-29 12:21:19.612'),
(1128, NULL, 1, 'vehicle', 81, 'vehicle_added', 'Vehicle added: 2020 Ford F-150 (VIN: 1FTFW1E84MK119002)', '2026-07-29 12:21:19.630'),
(1129, NULL, 1, 'party', 81, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 12:21:19.671'),
(1130, NULL, 1, 'party', 81, 'driver_profile_updated', 'Driver profile updated for John Driver (License: DL-JOHN123)', '2026-07-29 12:21:19.698'),
(1131, NULL, 1, 'party', 81, 'driver_exported', 'Exported 2 drivers in CSV format', '2026-07-29 12:21:19.782'),
(1132, NULL, 1, 'matter', 82, 'created', 'Matter MT-00022 created: Driver Enhancement Test Matter [1785327680133]', '2026-07-29 12:21:20.260'),
(1133, NULL, 1, 'vehicle', 82, 'vehicle_added', 'Vehicle added: 2023 Honda Accord (VIN: 1HGCR2F8XHAL88001)', '2026-07-29 12:21:20.292'),
(1134, NULL, 1, 'vehicle', 82, 'vehicle_added', 'Vehicle added: 2021 Volvo VNL 860 (VIN: 4V4NC9EH8MN88002)', '2026-07-29 12:21:20.311'),
(1135, NULL, 1, 'party', 82, 'driver_profile_updated', 'Driver profile updated for David Driver (License: DL-DAVID-100)', '2026-07-29 12:21:20.385'),
(1136, NULL, 1, 'party', 82, 'drivers_bulk_updated', 'Bulk operation \"bulk_update_employer\" completed for 1 drivers', '2026-07-29 12:21:20.410'),
(1137, NULL, 1, 'party', 82, 'driver_imported', 'Imported drivers: 2 added, 0 updated, 1 skipped', '2026-07-29 12:21:20.450'),
(1138, NULL, 1, 'matter', 83, 'created', 'Matter MT-00022 created: Feature 7 Passenger Module Test Case [1785327680775]', '2026-07-29 12:21:20.904'),
(1139, NULL, 1, 'vehicle', 83, 'vehicle_added', 'Vehicle added: 2022 Toyota Camry (VIN: 1HGCR2F8XHAL99000775)', '2026-07-29 12:21:20.942'),
(1140, NULL, 1, 'vehicle', 83, 'vehicle_added', 'Vehicle added: 2021 Ford Explorer (VIN: 1FTFW1E84MK119000775)', '2026-07-29 12:21:20.962'),
(1141, NULL, 1, 'party', 83, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:21:21.030'),
(1142, NULL, 1, 'party', 83, 'passenger_profile_updated', 'Passenger profile updated for Mia Toretto (Seat: Front Right)', '2026-07-29 12:21:21.052'),
(1143, NULL, 1, 'party', 83, 'passengers_bulk_updated', 'Bulk operation \"bulk_assign_vehicle\" completed for 2 passengers', '2026-07-29 12:21:21.106'),
(1144, NULL, 1, 'party', 83, 'passenger_imported', 'Imported passengers: 2 added, 0 updated, 1 skipped', '2026-07-29 12:21:21.150'),
(1145, NULL, 1, 'party', 83, 'passenger_exported', 'Exported 4 passengers in CSV format', '2026-07-29 12:21:21.190'),
(1146, NULL, 1, 'contact', 84, 'contact_created', 'New contact master entry created: ese', '2026-07-30 08:41:52.119'),
(1147, NULL, 1, 'contact', 85, 'contact_created', 'New contact master entry created: jf', '2026-07-30 08:42:16.781'),
(1148, NULL, 1, 'contact', 84, 'contact_updated', 'Contact master entry updated: ese', '2026-07-30 08:42:32.074'),
(1149, NULL, 1, 'contact', 86, 'contact_created', 'New contact master entry created: hgg', '2026-07-30 08:43:06.879'),
(1150, NULL, 1, 'matter', 83, 'relationship_created', 'Created Parent relationship between Primary Client and Vehicle Test Client', '2026-07-30 08:55:25.724'),
(1151, NULL, 1, 'matter', 83, 'settlement_created', 'Settlement record created for Matter #83 (Demand: $10,000, Status: Open)', '2026-07-30 09:54:01.990'),
(1152, NULL, 1, 'matter', 83, 'task_created', 'Task \"rty\" created (Priority: Medium, Assigned: Primary Client)', '2026-07-30 10:01:34.926'),
(1153, NULL, 1, 'matter', 83, 'task_updated', 'Updated task \"rty\" (Status: In Progress, Priority: Medium)', '2026-07-30 10:08:13.337'),
(1154, NULL, 1, 'matter', 83, 'communication_created', 'Logged Call communication \"45545545\" (Contact: Unlinked)', '2026-07-30 10:14:16.397'),
(1155, NULL, 1, 'matter', 83, 'communication_deleted', 'Deleted Call communication \"45545545\"', '2026-07-30 10:14:21.228'),
(1156, NULL, 1, 'matter', 83, 'communication_created', 'Logged Call communication \"hnjkl\" (Contact: Unlinked)', '2026-07-30 10:15:47.590'),
(1157, NULL, 1, 'matter', 24, 'communication_created', 'Logged Email communication \"gdfgdfg\" (Contact: Unlinked)', '2026-07-30 10:44:28.301'),
(1158, NULL, 1, 'matter', 24, 'communication_deleted', 'Deleted Email communication \"gdfgdfg\"', '2026-07-30 10:47:59.763'),
(1159, NULL, 1, 'matter', 83, 'communication_deleted', 'Deleted Call communication \"hnjkl\"', '2026-07-30 10:48:09.345'),
(1163, NULL, 1, 'matter', 84, 'created', 'Matter MT-00023 created: tyty', '2026-07-31 07:04:19.514'),
(1164, NULL, 1, 'matter', 84, 'relationship_created', 'Created Spouse relationship between 7657755756 and 6777567567656', '2026-07-31 07:26:04.471'),
(1165, NULL, 1, 'matter', 84, 'relationship_created', 'Created Witness relationship between 5656r656 and 6576556565', '2026-07-31 07:26:24.913'),
(1166, NULL, 1, 'matter', 84, 'relationship_deleted', 'Deleted Spouse relationship between 7657755756 and 6777567567656', '2026-07-31 07:28:52.106'),
(1167, 85, 1, 'matter', 85, 'created', 'Matter MT-00010 created: seth', '2026-07-31 10:08:32.381'),
(1168, 86, 1, 'matter', 86, 'created', 'Matter MT-00011 created: er', '2026-07-31 10:16:34.157'),
(1169, 22, 3, 'document', 165, 'uploaded', 'Document uploaded: Kiaan Technology.docx - Directive: klkl (Document Date: 2026-07-31)', '2026-07-31 11:06:28.623'),
(1170, 86, 1, 'document', 166, 'uploaded', 'Document uploaded: legal-case-management (14).sql', '2026-07-31 11:47:50.112'),
(1171, 8, 1, 'document', 167, 'generated', 'Court form generated: CIV-110_matter-8_1785498515032.pdf', '2026-07-31 11:48:35.045'),
(1172, 86, 9, 'matter', 86, 'settlement_created', 'Settlement record created for Matter #86 (Demand: $10,000, Status: Open)', '2026-07-31 12:08:25.710'),
(1173, 86, 9, 'matter', 86, 'communication_created', 'Logged Call communication \"calll\" (Contact: Unlinked)', '2026-07-31 12:13:31.033'),
(1174, 86, 9, 'matter', 86, 'communication_created', 'Logged Email communication \"jhj\" (Contact: Unlinked)', '2026-07-31 12:13:44.502'),
(1175, 86, 9, 'matter', 86, 'communication_created', 'Logged Meeting communication \"hjk\" (Contact: Unlinked)', '2026-07-31 12:13:57.061'),
(1176, 86, 9, 'matter', 86, 'task_created', 'Task \"trest\" created (Priority: Medium, Assigned: Unassigned)', '2026-07-31 12:14:26.391'),
(1177, 86, 9, 'matter', 86, 'task_updated', 'Updated task \"trest\" (Status: In Progress, Priority: Medium)', '2026-07-31 12:14:38.878'),
(1178, 86, 9, 'matter', 86, 'communication_created', 'Logged Email communication \"Email Communication\" (Contact: Unlinked)', '2026-07-31 12:15:03.306'),
(1179, NULL, 1, 'matter', 87, 'created', 'Matter MT-00012 created: jhj', '2026-07-31 12:43:56.237'),
(1180, NULL, 1, 'matter', 87, 'relationship_created', 'Created Parent relationship between bv and vb', '2026-07-31 12:49:18.196'),
(1181, NULL, 1, 'matter', 87, 'settlement_created', 'Settlement record created for Matter #87 (Demand: $67,576, Status: Open)', '2026-07-31 12:49:42.149'),
(1182, NULL, 1, 'signature_request', 2, 'sent', 'Sent draft \"rt\" for signature to s@gmail.com', '2026-07-31 12:50:08.123'),
(1183, NULL, 1, 'document', 168, 'generated', 'Court form generated: CM-010_matter-87_1785502221879.pdf', '2026-07-31 12:50:21.891'),
(1184, NULL, 1, 'matter', 87, 'communication_created', 'Logged Call communication \"ghf\" (Contact: Unlinked)', '2026-07-31 12:50:42.665'),
(1185, NULL, 1, 'matter', 87, 'communication_created', 'Logged Email communication \"hgf\" (Contact: Unlinked)', '2026-07-31 12:50:55.623'),
(1186, NULL, 1, 'matter', 87, 'task_created', 'Task \"fdf\" created (Priority: Medium, Assigned: Sourabh)', '2026-07-31 12:51:12.879'),
(1187, NULL, 1, 'matter', 87, 'communication_created', 'Logged Email communication \"Email Communication\" (Contact: Unlinked)', '2026-07-31 12:51:58.758'),
(1191, NULL, 1, 'document', 170, 'uploaded', 'Document uploaded: legal-case-management (14).sql', '2026-07-31 13:10:35.594'),
(1192, NULL, 1, 'document', 171, 'uploaded', 'Document uploaded: Kiaan Technology.docx', '2026-07-31 13:10:43.503'),
(1193, NULL, 1, 'matter', 87, 'communication_created', 'Logged Email communication \"dfsdf\" (Contact: Unlinked)', '2026-07-31 13:13:39.963'),
(1194, 88, 1, 'matter', 88, 'created', 'Matter MT-00013 created: gfh', '2026-07-31 14:19:10.644'),
(1195, NULL, 1, 'matter', 89, 'created', 'Matter MT-00014 created: testtt', '2026-07-31 14:27:02.017'),
(1196, NULL, 1, 'document', 172, 'generated', 'Court form generated: AO-085_matter-89_1785519805893.pdf', '2026-07-31 17:43:27.551'),
(1197, 90, 1, 'matter', 90, 'created', 'Matter MT-00015 created: Lavern Levy  Upton vs. Dolphin Hotel Management', '2026-08-01 05:16:30.080'),
(1198, 90, 1, 'matter', 90, 'communication_created', 'Logged Email communication \"Email Communication\" (Contact: Unlinked)', '2026-08-01 05:23:30.118'),
(1199, 90, 1, 'document', 173, 'uploaded', 'Document uploaded: Levy-Engagement Agreement, HIPAA Authorization, and Medical Lien & Reimbursement Acknowledgment.pdf', '2026-08-01 06:18:08.436'),
(1200, 90, 1, 'document', 174, 'uploaded', 'Document uploaded: Levy-Engagement Agreement, HIPAA Authorization, and Medical Lien & Reimbursement Acknowledgment (1).pdf', '2026-08-01 06:22:23.921'),
(1201, 20, 1, 'document', 175, 'uploaded', 'Document uploaded: Letter of Representation PD BI Claim Idrisa Kallay.pdf', '2026-08-01 06:29:02.007'),
(1202, 20, 1, 'document', 176, 'uploaded', 'Document uploaded: Letter of Representation Crenshaw Multispecialty Physical Therapist Idrisa Kallay.pdf', '2026-08-01 06:29:02.058'),
(1203, 20, 1, 'document', 177, 'uploaded', 'Document uploaded: Letter of Representation Property Damage Insurance Claim Idrisa Kallay.pdf', '2026-08-01 06:29:03.728'),
(1204, 20, 1, 'document', 178, 'uploaded', 'Document uploaded: Hold Harmless.pdf', '2026-08-01 06:29:31.282'),
(1205, 20, 1, 'document', 179, 'uploaded', 'Document uploaded: Coverage  Denial Letter NGC.pdf', '2026-08-01 06:30:19.667'),
(1206, 20, 1, 'document', 180, 'uploaded', 'Document uploaded: Pre-Suit Notice .pdf', '2026-08-01 06:31:53.302'),
(1207, 20, 1, 'document', 181, 'uploaded', 'Document uploaded: 5.jpeg', '2026-08-01 06:32:45.917'),
(1208, 20, 1, 'document', 182, 'uploaded', 'Document uploaded: 6.jpeg', '2026-08-01 06:32:46.164'),
(1209, 20, 1, 'document', 183, 'uploaded', 'Document uploaded: 4.jpeg', '2026-08-01 06:32:46.174'),
(1210, 20, 1, 'document', 184, 'uploaded', 'Document uploaded: 1 of 1 - Health Summary as of 7 27 26.PDF', '2026-08-01 06:33:25.912'),
(1211, 20, 1, 'document', 185, 'uploaded', 'Document uploaded: AVIS - RENTAL AGREEMENT.pdf', '2026-08-01 06:34:16.556'),
(1212, 20, 1, 'document', 186, 'uploaded', 'Document uploaded: CAR RENTAL INVOICE 2026.pdf', '2026-08-01 06:34:16.595'),
(1213, 20, 1, 'document', 187, 'uploaded', 'Document uploaded: Aspire General Insurance total loss settlement letter.pdf', '2026-08-01 06:38:03.979'),
(1214, 20, 1, 'document', 188, 'uploaded', 'Document uploaded: iv tl lttr- kallay.pdf', '2026-08-01 06:38:42.285'),
(1215, 20, 1, 'document', 189, 'uploaded', 'Document uploaded: WhatsApp Image 2026-06-19 at 12.57.21 AM.jpeg', '2026-08-01 06:39:51.248'),
(1216, 20, 1, 'document', 190, 'uploaded', 'Document uploaded: Executed Engagement Agreement.pdf', '2026-08-01 06:42:40.602'),
(1217, 20, 1, 'document', 191, 'uploaded', 'Document uploaded: Streetview of Collision Location.pdf', '2026-08-01 06:43:31.496'),
(1218, 17, 1, 'document', 192, 'uploaded', 'Document uploaded: Agreement to Mediate.pdf', '2026-08-01 06:52:01.387'),
(1219, 17, 1, 'document', 193, 'uploaded', 'Document uploaded: Completed VA 4939 Form.pdf', '2026-08-01 06:55:00.498'),
(1220, 17, 1, 'document', 194, 'uploaded', 'Document uploaded: Counselor Report 04 21 26.pdf', '2026-08-01 06:55:00.504'),
(1221, 17, 1, 'document', 195, 'uploaded', 'Document uploaded: Final  Attachment to VA 4939 Form.pdf', '2026-08-01 06:55:00.699'),
(1222, 17, 1, 'document', 196, 'uploaded', 'Document uploaded: Notice of Receipt of Discrimination Complaint 04 20 26.pdf', '2026-08-01 06:55:03.440'),
(1223, 17, 1, 'document', 197, 'uploaded', 'Document uploaded: PD NRTF L. Abdullah 170093 PW signed (1).pdf', '2026-08-01 06:55:03.786'),
(1224, 17, 1, 'document', 198, 'uploaded', 'Document uploaded: PD NRTF L. Abdullah 170093 PW signed.pdf', '2026-08-01 06:55:03.933'),
(1225, 17, 1, 'document', 199, 'uploaded', 'Document uploaded: VA 4939 Complaint Portfolio with Exhibits and Timeline.pdf', '2026-08-01 06:55:10.939'),
(1226, 17, 1, 'document', 200, 'uploaded', 'Document uploaded: Grant of 60 Day Extension.pdf', '2026-08-01 06:56:58.734'),
(1227, 17, 1, 'document', 201, 'uploaded', 'Document uploaded: 06 25 Accomodation Request.pdf', '2026-08-01 06:58:01.164'),
(1228, 17, 1, 'document', 202, 'uploaded', 'Document uploaded: 40 Day Job Search Acceptance Email.pdf', '2026-08-01 06:58:01.193'),
(1229, 17, 1, 'document', 203, 'uploaded', 'Document uploaded: 10 25 Accomodation Request.pdf', '2026-08-01 06:58:01.296'),
(1230, 17, 1, 'document', 204, 'uploaded', 'Document uploaded: 5 28 25 Accomodation Request.pdf', '2026-08-01 06:58:04.232'),
(1231, 17, 1, 'document', 205, 'uploaded', 'Document uploaded: Email Clarification employment Status (1).pdf', '2026-08-01 06:58:04.354'),
(1232, 17, 1, 'document', 206, 'uploaded', 'Document uploaded: Email Follow Up on RA Request.pdf', '2026-08-01 06:58:04.367'),
(1233, 17, 1, 'document', 207, 'uploaded', 'Document uploaded: Executed 4939.pdf', '2026-08-01 06:58:07.275'),
(1234, 17, 1, 'document', 208, 'uploaded', 'Document uploaded: Exhibit A.pdf', '2026-08-01 06:58:07.413'),
(1235, 17, 1, 'document', 209, 'uploaded', 'Document uploaded: Exhibit B.pdf', '2026-08-01 06:58:07.422'),
(1236, 17, 1, 'document', 210, 'uploaded', 'Document uploaded: Exhibit C.pdf', '2026-08-01 06:58:09.849'),
(1237, 17, 1, 'document', 211, 'uploaded', 'Document uploaded: Exhibit D.pdf', '2026-08-01 06:58:10.087'),
(1238, 17, 1, 'document', 212, 'uploaded', 'Document uploaded: Exhibit E.pdf', '2026-08-01 06:58:10.148'),
(1239, 17, 1, 'document', 213, 'uploaded', 'Document uploaded: Exhibit F.pdf', '2026-08-01 06:58:12.455'),
(1240, 17, 1, 'document', 214, 'uploaded', 'Document uploaded: Exhibit G.pdf', '2026-08-01 06:58:12.638'),
(1241, 17, 1, 'document', 215, 'uploaded', 'Document uploaded: Exhibit H.pdf', '2026-08-01 06:58:12.815'),
(1242, 17, 1, 'document', 216, 'uploaded', 'Document uploaded: Exhibit I.pdf', '2026-08-01 06:58:15.157'),
(1243, 17, 1, 'document', 217, 'uploaded', 'Document uploaded: Exhibit J.pdf', '2026-08-01 06:58:15.316'),
(1244, 17, 1, 'document', 218, 'uploaded', 'Document uploaded: Exhibit K.pdf', '2026-08-01 06:58:15.499'),
(1245, 17, 1, 'document', 219, 'uploaded', 'Document uploaded: Final  Attachment to VA 4939 Form.pdf', '2026-08-01 06:58:17.890'),
(1246, 17, 1, 'document', 220, 'uploaded', 'Document uploaded: FMLA Approval (L. B. Abdullah)HR.pdf', '2026-08-01 06:58:17.948'),
(1247, 17, 1, 'document', 221, 'uploaded', 'Document uploaded: FMLA Certificate of Healthcare Provider.pdf', '2026-08-01 06:58:18.125'),
(1248, 17, 1, 'document', 222, 'uploaded', 'Document uploaded: Fw- VANEEP Scholarship Waiver.pdf', '2026-08-01 06:58:20.440'),
(1249, 17, 1, 'document', 223, 'uploaded', 'Document uploaded: MyScripps - Letter Details.pdf', '2026-08-01 06:58:20.827'),
(1250, 17, 1, 'document', 224, 'uploaded', 'Document uploaded: Medical Benefit Termination.pdf', '2026-08-01 06:58:21.552'),
(1251, 17, 1, 'document', 225, 'uploaded', 'Document uploaded: RA reconsider letter  Lovelace Abdullah.pdf', '2026-08-01 06:58:23.443'),
(1252, 17, 1, 'document', 226, 'uploaded', 'Document uploaded: Pre Board Letter.pdf', '2026-08-01 06:58:23.748'),
(1253, 17, 1, 'document', 227, 'uploaded', 'Document uploaded: Recission of 40 Day Job Search Option.pdf', '2026-08-01 06:58:24.506'),
(1254, 17, 1, 'document', 228, 'uploaded', 'Document uploaded: Timeline of Events.pdf', '2026-08-01 06:58:26.072'),
(1255, 17, 1, 'document', 229, 'uploaded', 'Document uploaded: Yahoo Mail - RE_ Clarification employment Status.pdf', '2026-08-01 06:58:27.193'),
(1256, 17, 1, 'document', 230, 'uploaded', 'Document uploaded: Yahoo Mail Clarification and Participation in Summary Review Board.pdf', '2026-08-01 06:58:28.727'),
(1257, 17, 1, 'document', 231, 'uploaded', 'Document uploaded: VANEEP BILL (1).pdf', '2026-08-01 06:58:28.817'),
(1258, 15, 1, 'document', 232, 'uploaded', 'Document uploaded: POS DISCOVERY SET 03 27 2026.pdf', '2026-08-01 07:07:39.546'),
(1259, 15, 1, 'document', 233, 'uploaded', 'Document uploaded: (CA) RONNESHA PENNYWELL Require Authorization to Release Records.pdf', '2026-08-01 07:09:59.500'),
(1260, 15, 1, 'document', 234, 'uploaded', 'Document uploaded: Certified Copy of Death Certificate.pdf', '2026-08-01 07:10:59.909'),
(1261, 15, 1, 'document', 235, 'uploaded', 'Document uploaded: Case Management Statement.pdf', '2026-08-01 07:14:21.470'),
(1262, 15, 1, 'document', 236, 'uploaded', 'Document uploaded: 493-1545 ortho rex.pdf', '2026-08-01 07:16:19.064'),
(1263, 15, 1, 'document', 237, 'uploaded', 'Document uploaded: 816-29822 perio treatment 12-29-22 - Copy.pdf', '2026-08-01 07:16:25.124'),
(1264, 15, 1, 'document', 238, 'uploaded', 'Document uploaded: (CA) RONNESHA PENNYWELL.pdf', '2026-08-01 07:16:27.178'),
(1265, 15, 1, 'document', 239, 'uploaded', 'Document uploaded: 493-1545 ortho rex - Copy (2).pdf', '2026-08-01 07:16:29.304'),
(1266, 15, 1, 'document', 240, 'uploaded', 'Document uploaded: 816-29822 perio treatment 12-29-22.pdf', '2026-08-01 07:16:30.343'),
(1267, 15, 1, 'document', 241, 'uploaded', 'Document uploaded: Blood Products Ordered at Loma Linda.png', '2026-08-01 07:16:30.393'),
(1268, 15, 1, 'document', 242, 'uploaded', 'Document uploaded: Dr Melath K Alhassan Dental License.pdf', '2026-08-01 07:16:33.918'),
(1269, 15, 1, 'document', 243, 'uploaded', 'Document uploaded: Dr Melath K Alhassan Western Dental II.pdf', '2026-08-01 07:16:38.669'),
(1270, 15, 1, 'document', 244, 'uploaded', 'Document uploaded: Dr Melath K Alhassan Western Dental.pdf', '2026-08-01 07:16:42.840'),
(1271, 15, 1, 'document', 245, 'uploaded', 'Document uploaded: Chart 816-14258 (2018-19).pdf', '2026-08-01 07:17:00.542'),
(1272, 15, 1, 'document', 246, 'uploaded', 'Document uploaded: DECLARATION OF SUCCESSOR IN INTEREST.pdf', '2026-08-01 07:18:54.311'),
(1273, 15, 1, 'document', 247, 'uploaded', 'Document uploaded: Proposed Order on Demurrer to TAC.pdf', '2026-08-01 07:21:52.073'),
(1274, 15, 1, 'document', 248, 'uploaded', 'Document uploaded: Demurrer to Third Amended Complaint.pdf', '2026-08-01 07:21:52.894'),
(1275, 15, 1, 'document', 249, 'uploaded', 'Document uploaded: Motion to Strike Portions of Third Amended Complaint.pdf', '2026-08-01 07:21:54.719'),
(1276, 15, 1, 'document', 250, 'uploaded', 'Document uploaded: Proposed Order on Motion to Strike Portions of TAC.pdf', '2026-08-01 07:21:55.530');
INSERT INTO `activities` (`id`, `matter_id`, `actor_user_id`, `entity_type`, `entity_id`, `action`, `description`, `created_at`) VALUES
(1277, 15, 1, 'document', 251, 'uploaded', 'Document uploaded: Eservice Receipt of Opposition to Demurrer.pdf', '2026-08-01 07:22:51.013'),
(1278, 15, 1, 'document', 252, 'uploaded', 'Document uploaded: Notice to Sonrava Health.pdf', '2026-08-01 07:22:51.015'),
(1279, 15, 1, 'document', 253, 'uploaded', 'Document uploaded: Receipt of Efiling of the Opposition Demurrer.pdf', '2026-08-01 07:22:51.016'),
(1280, 15, 1, 'document', 254, 'uploaded', 'Document uploaded: Receipt of Executed CM-010 and LASC CIV 109.pdf', '2026-08-01 07:22:53.612'),
(1281, 15, 1, 'document', 255, 'uploaded', 'Document uploaded: Executed Engagement Agreement Sheila Jones.pdf', '2026-08-01 07:25:13.502'),
(1282, 15, 1, 'document', 256, 'uploaded', 'Document uploaded: Dental Board Disposition.pdf', '2026-08-01 07:26:32.975'),
(1283, 15, 1, 'document', 257, 'uploaded', 'Document uploaded: Dr Melath K Alhassan Dental License.pdf', '2026-08-01 07:27:30.245'),
(1284, 15, 1, 'document', 258, 'uploaded', 'Document uploaded: Dr Melath K Alhassan Western Dental.pdf', '2026-08-01 07:27:31.064'),
(1285, 15, 1, 'document', 259, 'uploaded', 'Document uploaded: Dr Melath K Alhassan Western Dental II.pdf', '2026-08-01 07:27:31.225'),
(1286, 14, 1, 'document', 260, 'uploaded', 'Document uploaded: Amended Complaint 4 15 26.pdf', '2026-08-01 07:31:35.685'),
(1287, 14, 1, 'document', 261, 'uploaded', 'Document uploaded: Citation and Notification of Penalty (1).pdf', '2026-08-01 07:32:39.528'),
(1288, 14, 1, 'document', 262, 'uploaded', 'Document uploaded: Disovery Request Aliyah Wilson.pdf', '2026-08-01 07:33:39.857'),
(1289, 14, 1, 'document', 263, 'uploaded', 'Document uploaded: (Disclosure 2A )Teams messages.pdf', '2026-08-01 07:34:29.226'),
(1290, 14, 1, 'document', 264, 'uploaded', 'Document uploaded: Fw_ MEETING now.pdf', '2026-08-01 07:34:29.916'),
(1291, 14, 1, 'document', 265, 'uploaded', 'Document uploaded: Fw_ Memo (Disclosure 1a).pdf', '2026-08-01 07:34:30.408'),
(1292, 14, 1, 'document', 268, 'uploaded', 'Document uploaded: Fw_ report to Olisa and Hooper 1_14_26 in housing D-4_.pdf', '2026-08-01 07:34:30.960'),
(1293, 14, 1, 'document', 266, 'uploaded', 'Document uploaded: 2_9_2026 memo.pdf', '2026-08-01 07:34:30.805'),
(1294, 14, 1, 'document', 267, 'uploaded', 'Document uploaded: Fw_ (Disclosure 1c).pdf', '2026-08-01 07:34:30.934'),
(1295, 14, 1, 'document', 269, 'uploaded', 'Document uploaded: New.pdf', '2026-08-01 07:34:31.421'),
(1296, 14, 1, 'document', 270, 'uploaded', 'Document uploaded: OSHA Report.pdf', '2026-08-01 07:34:31.877'),
(1297, 14, 1, 'document', 271, 'uploaded', 'Document uploaded: part 2.pdf', '2026-08-01 07:34:32.048'),
(1298, 14, 1, 'document', 272, 'uploaded', 'Document uploaded: Report to Olisa (disclosure 1B).pdf', '2026-08-01 07:34:32.425'),
(1299, 14, 1, 'document', 273, 'uploaded', 'Document uploaded: Threat_ Report to SRN Hardwick and Lieutenant Copeland.pdf', '2026-08-01 07:34:32.511'),
(1300, 14, 1, 'document', 274, 'uploaded', 'Document uploaded: Executeed SPB101 Form.pdf', '2026-08-01 07:38:51.674'),
(1301, 14, 1, 'document', 275, 'uploaded', 'Document uploaded: Executed Engagement Agreement.pdf', '2026-08-01 07:39:24.273'),
(1302, 14, 1, 'document', 276, 'uploaded', 'Document uploaded: Office of Attorney General.pdf', '2026-08-01 07:41:49.856'),
(1303, 14, 1, 'document', 277, 'uploaded', 'Document uploaded: Position Change Notice.pdf', '2026-08-01 07:41:50.310'),
(1304, 14, 1, 'document', 278, 'uploaded', 'Document uploaded: Ceast and Desist Order.pdf', '2026-08-01 07:41:50.329'),
(1305, 14, 1, 'document', 279, 'uploaded', 'Document uploaded: State Personnel Board Request 2.pdf', '2026-08-01 07:41:52.419'),
(1306, 14, 1, 'document', 280, 'uploaded', 'Document uploaded: State Personnel Board Request.pdf', '2026-08-01 07:41:53.371'),
(1309, NULL, NULL, 'lead', 5, 'created', 'Lead created for Jame Lead', '2026-08-01 14:06:26.192'),
(1310, NULL, 1, 'client', 90, 'client_hard_deleted', 'Admin Victoria Admin hard-deleted client \"James Carter\" (#90)', '2026-08-01 19:55:20.747'),
(1311, NULL, NULL, 'lead', 6, 'created', 'Lead created for Lena', '2026-08-02 11:36:42.173'),
(1312, NULL, NULL, 'lead', 7, 'created', 'Lead created for Alex Miller', '2026-08-02 11:48:14.766'),
(1315, NULL, NULL, 'lead', 6, 'updated', 'Lead updated: status changed to declined', '2026-08-02 12:12:24.699'),
(1316, NULL, 1, 'client', 94, 'portal_invite_sent', 'Portal invitation link dispatched to client email: alex.miller@example.com', '2026-08-02 12:37:51.333'),
(1318, NULL, 1, 'client', 91, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"test john\" (#91)', '2026-08-03 07:08:30.489'),
(1319, NULL, 1, 'client', 91, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"test john\" (#91)', '2026-08-03 07:08:36.463'),
(1320, NULL, 1, 'client', 91, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"test john\" (#91)', '2026-08-03 08:38:42.396'),
(1321, NULL, 1, 'client', 94, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"Alex Miller\" (#94)', '2026-08-03 08:39:19.469'),
(1322, NULL, 1, 'client', 89, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"john smith\" (#89)', '2026-08-03 08:39:44.116'),
(1323, NULL, 9, 'client', 86, 'portal_invite_sent', 'Portal invitation link dispatched to client email: g2gmail.com', '2026-08-03 08:49:56.146'),
(1324, 88, 1, 'signature_request', 3, 'sent', 'Sent draft \"rt\" for signature to lead@example.com', '2026-08-03 08:54:49.972'),
(1325, 88, NULL, 'draft', 17, 'signed', 'Draft \"rt\" was signed via E-Sign by lead@example.com', '2026-08-03 08:55:12.092'),
(1326, NULL, 1, 'contact', 95, 'contact_created', 'New contact master entry created: sssssssssssss', '2026-08-03 09:00:40.024'),
(1327, NULL, 1, 'contact', 95, 'viewed_sensitive_field', 'Sensitive field [government_id] click-to-revealed for contact \"sssssssssssss\" (ID #95) by user admin@vktori.com', '2026-08-03 09:00:55.978'),
(1328, NULL, 1, 'contact', 95, 'viewed_sensitive_field', 'Sensitive field [government_id] click-to-revealed for contact \"sssssssssssss\" (ID #95) by user admin@vktori.com', '2026-08-03 09:00:57.303'),
(1329, NULL, 1, 'contact', 86, 'contact_updated', 'Contact master entry updated: hgg', '2026-08-03 09:05:05.124'),
(1330, NULL, 1, 'contact', 96, 'contact_created', 'New contact master entry created: hgjghjhg', '2026-08-03 09:06:23.085'),
(1331, NULL, 1, 'contact', 96, 'viewed_sensitive_field', 'Sensitive field [government_id] click-to-revealed for contact \"hgjghjhg\" (ID #96) by user admin@vktori.com', '2026-08-03 09:06:26.640'),
(1332, NULL, 1, 'contact', 96, 'viewed_sensitive_field', 'Sensitive field [government_id] click-to-revealed for contact \"hgjghjhg\" (ID #96) by user admin@vktori.com', '2026-08-03 09:06:28.183'),
(1333, NULL, 1, 'contact', 96, 'viewed_sensitive_field', 'Sensitive field [government_id] click-to-revealed for contact \"hgjghjhg\" (ID #96) by user admin@vktori.com', '2026-08-03 09:06:29.400'),
(1334, NULL, 1, 'contact', 95, 'contact_updated', 'Contact master entry updated: sssssssssssss', '2026-08-03 09:09:37.876'),
(1335, 90, 1, 'document', 282, 'generated', 'Court form generated: G_matter-90_1785751543041.pdf', '2026-08-03 10:05:43.056'),
(1336, 90, 1, 'document', 283, 'generated', 'Court form generated: G_matter-90_1785751807704.pdf', '2026-08-03 10:10:07.713'),
(1337, 88, 1, 'document', 284, 'generated', 'Court form generated: G-28_matter-88_1785751986449.pdf', '2026-08-03 10:13:06.463'),
(1338, 88, 1, 'document', 285, 'generated', 'Court form generated: G-28_matter-88_1785752321578.pdf', '2026-08-03 10:18:41.594'),
(1339, 90, 1, 'document', 286, 'generated', 'Court form generated: G-28_matter-90_1785752390555.pdf', '2026-08-03 10:19:50.576'),
(1340, 90, 1, 'document', 287, 'generated', 'Court form generated: G-28_matter-90_1785752590912.pdf', '2026-08-03 10:23:10.922'),
(1341, 90, 1, 'document', 288, 'generated', 'Court form generated: I-130_matter-90_1785752598978.pdf', '2026-08-03 10:23:18.986'),
(1342, 90, 1, 'document', 289, 'generated', 'Court form generated: G-28_matter-90_1785752642111.pdf', '2026-08-03 10:24:02.124'),
(1343, 90, 1, 'document', 290, 'generated', 'Court form generated: I-130_matter-90_1785752649961.pdf', '2026-08-03 10:24:09.971'),
(1344, 8, 1, 'document', 291, 'generated', 'Court form generated: G-28_matter-8_1785752752126.pdf', '2026-08-03 10:25:52.135'),
(1345, 8, 1, 'document', 292, 'generated', 'Court form generated: I-130_matter-8_1785752758620.pdf', '2026-08-03 10:25:58.632'),
(1346, 90, 1, 'document', 293, 'generated', 'Court form generated: G-28_matter-90_1785752927993.pdf', '2026-08-03 10:28:48.014'),
(1347, 90, 1, 'document', 294, 'generated', 'Court form generated: I-130_matter-90_1785752934428.pdf', '2026-08-03 10:28:54.456'),
(1348, 90, 1, 'document', 295, 'generated', 'Court form generated: CM-010_matter-90_1785752976120.pdf', '2026-08-03 10:29:36.145'),
(1349, 90, 1, 'document', 296, 'generated', 'Court form generated: CM-010_matter-90_1785753354771.pdf', '2026-08-03 10:35:54.793'),
(1350, 90, 1, 'document', 297, 'generated', 'Court form generated: G-28_matter-90_1785753625525.pdf', '2026-08-03 10:40:25.538'),
(1351, 90, 1, 'document', 298, 'generated', 'Court form generated: FW-001_matter-90_1785753641538.pdf', '2026-08-03 10:40:41.545'),
(1352, 88, 1, 'document', 299, 'generated', 'Court form generated: G-28_matter-88_1785754392972.pdf', '2026-08-03 10:53:12.993'),
(1353, 90, 1, 'document', 300, 'generated', 'Court form generated: G-28_matter-90_1785754570298.pdf', '2026-08-03 10:56:10.308'),
(1354, 90, 1, 'document', 301, 'generated', 'Court form generated: CIV-110_matter-90_1785754617292.pdf', '2026-08-03 10:56:57.389'),
(1355, NULL, 1, 'client', 95, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"sssssssssssss\" (#95)', '2026-08-03 11:07:47.600'),
(1356, NULL, 1, 'client', 88, 'portal_invite_sent', 'Portal invitation link dispatched to client email: henrylaverne11@yahoo.com', '2026-08-03 11:07:51.802'),
(1357, NULL, 1, 'client', 88, 'portal_invite_sent', 'Portal invitation link dispatched to client email: henrylaverne11@yahoo.com', '2026-08-03 11:07:54.167'),
(1358, NULL, 1, 'client', 88, 'portal_invite_sent', 'Portal invitation link dispatched to client email: henrylaverne11@yahoo.com', '2026-08-03 11:07:54.407'),
(1359, NULL, 1, 'client', 88, 'portal_invite_sent', 'Portal invitation link dispatched to client email: henrylaverne11@yahoo.com', '2026-08-03 11:07:54.560'),
(1360, NULL, 1, 'client', 88, 'portal_invite_sent', 'Portal invitation link dispatched to client email: henrylaverne11@yahoo.com', '2026-08-03 11:07:54.767'),
(1361, NULL, 1, 'client', 1, 'portal_invite_sent', 'Portal invitation link dispatched to client email: client@vktori.com', '2026-08-03 11:08:03.617'),
(1362, NULL, 1, 'client', 88, 'portal_invite_sent', 'Portal invitation link dispatched to client email: henrylaverne11@yahoo.com', '2026-08-03 11:09:28.651'),
(1363, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to investigation', '2026-08-05 05:17:12.650'),
(1364, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to treatment', '2026-08-05 05:17:16.105'),
(1365, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to demand', '2026-08-05 05:17:18.973'),
(1366, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 05:17:21.201'),
(1367, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to intake', '2026-08-05 05:17:24.352'),
(1368, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to investigation', '2026-08-05 05:17:28.660'),
(1369, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to treatment', '2026-08-05 05:17:33.855'),
(1370, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to demand', '2026-08-05 05:17:41.005'),
(1371, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 05:17:47.729'),
(1372, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to resolution', '2026-08-05 05:17:52.519'),
(1373, 90, 1, 'matter', 90, 'status_updated', 'Matter status changed to intake', '2026-08-05 05:17:56.269'),
(1374, 94, 1, 'matter', 94, 'created', 'Matter PI-2026-0014 created: tessttttttt', '2026-08-05 05:34:48.025'),
(1375, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 05:34:58.980'),
(1376, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 05:34:59.907'),
(1377, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 05:35:02.413'),
(1378, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 05:35:07.065'),
(1379, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 05:35:24.260'),
(1380, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 05:35:25.370'),
(1381, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 05:35:26.786'),
(1382, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 05:35:28.210'),
(1383, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 05:37:17.056'),
(1384, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 05:41:44.203'),
(1385, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 05:41:45.085'),
(1386, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 05:41:45.834'),
(1387, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 05:44:52.970'),
(1388, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 05:44:53.832'),
(1389, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 05:44:54.964'),
(1390, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 05:44:56.018'),
(1391, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 05:44:56.593'),
(1392, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 05:44:57.305'),
(1393, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 05:44:57.833'),
(1394, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 05:44:58.357'),
(1395, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 05:45:00.075'),
(1396, 94, 1, 'Witness', 94, 'timeline_manual_entry', '{\"title\":\"yutgh\",\"description\":\"hgh\",\"related_party\":\"ghg\",\"icon\":\"👁️\",\"module\":\"Witness\"}', '2026-08-05 05:54:06.302'),
(1397, 94, 1, 'matter', 94, 'relationship_created', 'Created Spouse relationship between hgfh and hgf', '2026-08-05 06:19:42.185'),
(1398, 94, 1, 'document', 302, 'uploaded', 'Document uploaded: Untitled document (1) (1).docx', '2026-08-05 06:20:11.687'),
(1399, 94, 1, 'document', 303, 'uploaded', 'Document uploaded: mohamed-rishfaan-dRWGGrlVOmk-unsplash.jpg', '2026-08-05 06:29:11.839'),
(1400, NULL, 1, 'contact', 97, 'contact_created', 'New contact master entry created: ghg', '2026-08-05 06:33:35.100'),
(1401, NULL, 1, 'contact', 16, 'contact_updated', 'Contact master entry updated: Aliyah Wilson', '2026-08-05 06:33:48.587'),
(1402, 88, 1, 'matter', 88, 'status_updated', 'Matter status changed to investigation', '2026-08-05 07:31:51.552'),
(1403, 88, 1, 'matter', 88, 'status_updated', 'Matter status changed to treatment', '2026-08-05 07:31:53.132'),
(1404, 88, 1, 'matter', 88, 'status_updated', 'Matter status changed to demand', '2026-08-05 07:31:54.791'),
(1405, 88, 1, 'matter', 88, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 07:31:55.747'),
(1406, 88, 1, 'matter', 88, 'status_updated', 'Matter status changed to litigation', '2026-08-05 07:31:56.659'),
(1407, 88, 1, 'matter', 88, 'status_updated', 'Matter status changed to resolution', '2026-08-05 07:32:03.236'),
(1408, 88, 1, 'matter', 88, 'status_updated', 'Matter status changed to demand', '2026-08-05 07:32:05.485'),
(1409, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 07:34:04.970'),
(1410, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 07:34:05.805'),
(1411, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 07:34:06.722'),
(1412, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 07:34:07.519'),
(1413, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 08:42:06.979'),
(1414, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 08:42:07.654'),
(1415, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 08:42:08.275'),
(1416, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 08:42:08.974'),
(1417, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 08:42:09.942'),
(1418, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 08:42:12.915'),
(1419, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 08:42:13.601'),
(1420, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 08:44:46.977'),
(1421, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 08:44:48.229'),
(1422, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 08:44:48.887'),
(1423, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 08:44:50.435'),
(1424, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 08:44:51.619'),
(1425, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 08:44:52.296'),
(1426, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 08:44:54.214'),
(1427, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 08:44:54.837'),
(1428, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 08:44:55.755'),
(1429, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 08:44:56.293'),
(1430, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 08:44:56.691'),
(1431, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 08:44:57.163'),
(1432, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:01:05.710'),
(1433, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 09:01:07.280'),
(1434, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 09:01:08.752'),
(1435, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 09:01:10.420'),
(1436, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 09:01:11.684'),
(1437, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 09:01:13.195'),
(1438, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 09:01:16.212'),
(1439, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:01:17.161'),
(1440, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 09:01:17.890'),
(1441, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 09:01:18.507'),
(1442, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 09:01:19.114'),
(1443, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 09:01:19.707'),
(1444, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 09:01:20.368'),
(1445, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 09:01:22.693'),
(1446, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:01:35.020'),
(1447, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 09:01:38.491'),
(1448, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:01:40.479'),
(1449, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 09:01:42.515'),
(1450, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 09:01:44.018'),
(1451, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 09:01:45.345'),
(1452, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 09:01:47.099'),
(1453, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 09:01:49.163'),
(1454, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:01:50.281'),
(1455, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 09:01:50.898'),
(1456, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 09:01:51.297'),
(1457, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 09:01:52.018'),
(1458, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 09:01:52.517'),
(1459, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 09:01:53.338'),
(1460, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:04:49.300'),
(1461, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 09:04:50.195'),
(1462, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 09:04:51.117'),
(1463, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 09:04:51.867'),
(1464, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 09:04:52.547'),
(1465, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 09:04:53.378'),
(1466, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 09:04:55.018'),
(1467, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:04:55.794'),
(1468, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 09:04:56.308'),
(1469, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 09:04:57.249'),
(1470, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 09:04:57.790'),
(1471, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 09:04:58.275'),
(1472, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 09:04:58.792'),
(1473, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 09:05:00.074'),
(1474, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-05 09:05:07.155'),
(1475, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to treatment', '2026-08-05 09:05:08.704'),
(1476, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to demand', '2026-08-05 09:05:09.851'),
(1477, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to negotiation', '2026-08-05 09:05:10.986'),
(1478, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to litigation', '2026-08-05 09:05:13.443'),
(1479, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to resolution', '2026-08-05 09:05:14.721'),
(1480, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to intake', '2026-08-05 09:05:16.121'),
(1481, 22, 1, 'matter', 22, 'status_updated', 'Matter status changed to filed', '2026-08-05 11:11:36.978'),
(1482, 22, 1, 'signature_request', 4, 'sent', 'Sent draft \"rt\" for signature to client@vktori.com', '2026-08-05 11:11:56.754'),
(1483, 94, 1, 'matter', 94, 'status_updated', 'Matter status changed to investigation', '2026-08-06 05:22:31.094'),
(1484, 94, 1, 'Passenger', 94, 'timeline_manual_entry', '{\"title\":\"uyut\",\"description\":\"rty\",\"related_party\":\"tyry\",\"icon\":\"👥\",\"module\":\"Passenger\"}', '2026-08-06 05:22:47.142'),
(1485, 8, 1, 'document', 304, 'generated', 'Court form generated: CIV-110_matter-8_1787382216120.pdf', '2026-08-22 07:03:36.185'),
(1486, 8, 1, 'document', 305, 'generated', 'Court form generated: CIV-110_matter-8_1787382234129.pdf', '2026-08-22 07:03:54.186'),
(1487, 20, 1, 'matter', 20, 'status_updated', 'Matter status changed to treatment', '2026-08-22 20:19:51.559'),
(1488, 20, 1, 'matter', 20, 'status_updated', 'Matter status changed to demand', '2026-08-22 20:20:02.960'),
(1489, 20, 1, 'matter', 20, 'status_updated', 'Matter status changed to negotiation', '2026-08-22 20:20:06.334'),
(1490, NULL, 1, 'client', 97, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"ghg ghf\" (#97)', '2026-08-22 20:22:07.785'),
(1491, NULL, 1, 'client', 96, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"hgjghjhg\" (#96)', '2026-08-22 20:22:21.365'),
(1492, NULL, 1, 'client', 21, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"Sample Lead\" (#21)', '2026-08-22 20:22:56.180'),
(1493, NULL, 1, 'client', 86, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"hgg hgj\" (#86)', '2026-08-22 20:23:10.450'),
(1494, NULL, 1, 'client', 22, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"Sample Leads\" (#22)', '2026-08-22 20:23:28.166'),
(1495, 94, 1, 'document', 306, 'generated', 'Court form generated: FW-001_matter-94_1787433548687.pdf', '2026-08-22 21:19:08.749'),
(1496, 94, 1, 'document', 307, 'generated', 'Court form generated: FW-001_matter-94_1787433595713.pdf', '2026-08-22 21:19:55.771'),
(1497, 94, 1, 'document', 308, 'generated', 'Court form generated: CM-010_matter-94_1787433618660.pdf', '2026-08-22 21:20:18.725'),
(1498, 94, 1, 'document', 309, 'generated', 'Court form generated: FW-001_matter-94_1787433654688.pdf', '2026-08-22 21:20:54.731'),
(1499, NULL, 1, 'client', 86, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"hgg hgj\" (#86)', '2026-08-24 15:43:49.039'),
(1500, NULL, 1, 'client', 86, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"hgg hgj\" (#86)', '2026-08-24 15:44:08.934'),
(1501, 90, 1, 'document', 310, 'uploaded', 'Document uploaded: inglewood_1708.pdf', '2026-08-25 21:50:57.874'),
(1502, 90, 1, 'document', 311, 'uploaded', 'Document uploaded: Upton Lavern.pdf', '2026-08-25 21:50:58.090'),
(1503, 13, 1, 'document', 312, 'uploaded', 'Document uploaded: Billing & Claim 7.92826.pdf', '2026-08-25 22:02:54.133'),
(1504, 13, 1, 'document', 313, 'uploaded', 'Document uploaded: Ibrahim Daramy,  PR-2  08.11.2026.pdf', '2026-08-25 22:02:54.137'),
(1505, 13, 1, 'document', 314, 'uploaded', 'Document uploaded: Billing & Claim 8.11.26.pdf', '2026-08-25 22:02:54.236'),
(1506, 13, 1, 'document', 315, 'uploaded', 'Document uploaded: Ibrahim Darmay PR-2  07.28.2026).pdf', '2026-08-25 22:02:54.448'),
(1507, 13, 1, 'document', 316, 'uploaded', 'Document uploaded: Billing & Claim 7.14.26.pdf', '2026-08-25 22:02:54.518'),
(1508, 13, 1, 'document', 317, 'uploaded', 'Document uploaded: Ibrahim Daramy, PR-2 07.14.2026.pdf', '2026-08-25 22:02:54.566'),
(1509, 13, 1, 'document', 318, 'uploaded', 'Document uploaded: Billing & Claim 7.9.26.pdf', '2026-08-25 22:02:54.757'),
(1510, 14, 1, 'Matter', 14, 'timeline_manual_entry', '{\"title\":\"Supplemental Packet, Declaration of Good Cause, Declaration of Aliyah Wilson\",\"description\":\"Packet Sent \",\"related_party\":\"SBP Appeals, Javinar\",\"icon\":\"📌\",\"module\":\"Matter\"}', '2026-08-25 23:42:22.916'),
(1511, 90, 1, 'Matter', 90, 'timeline_manual_entry', '{\"title\":\"Billing Uploaded\",\"description\":\"Billing uploaded\",\"related_party\":\"\",\"icon\":\"📌\",\"module\":\"Matter\"}', '2026-08-25 23:50:27.588'),
(1512, 13, 1, 'Matter', 13, 'timeline_manual_entry', '{\"title\":\"Billing Uploaded\",\"description\":\"Billing uploaded\",\"related_party\":\"\",\"icon\":\"📌\",\"module\":\"Matter\"}', '2026-08-25 23:51:33.574'),
(1513, 90, 1, 'document', 319, 'uploaded', 'Document uploaded: Earning Statement.pdf', '2026-08-25 23:52:28.873'),
(1514, 90, 1, 'document', 320, 'uploaded', 'Document uploaded: Lavern - Kaiser.jpeg', '2026-08-25 23:52:30.363'),
(1515, 90, 1, 'document', 321, 'uploaded', 'Document uploaded: Laverne - ID.jpeg', '2026-08-25 23:52:30.972'),
(1516, NULL, 1, 'client', 98, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"Azi  Jegbefume\" (#98)', '2026-08-26 00:03:27.851'),
(1517, NULL, 1, 'client', 99, 'client_hard_deleted', 'User Victoria Admin (#1) hard-deleted client \"Azi Jegbefume\" (#99)', '2026-08-26 00:05:48.956'),
(1518, NULL, 1, 'contact', 100, 'contact_updated', 'Contact master entry updated: Azi Jegbefume', '2026-08-27 21:27:41.994'),
(1519, 95, 1, 'matter', 95, 'created', 'Matter PI-2026-0015 created: Personal Injury', '2026-08-27 23:10:11.470'),
(1520, 95, 1, 'Matter', 95, 'timeline_manual_entry', '{\"title\":\"Asked for Mri Corrected\",\"description\":\"Asked for MRI corrected\",\"related_party\":\"\",\"icon\":\"📌\",\"module\":\"Matter\"}', '2026-08-27 23:11:39.441'),
(1521, 20, 1, 'Matter', 20, 'timeline_manual_entry', '{\"title\":\"Email for Billing\",\"description\":\"Emailed again to Fatima about the billing\",\"related_party\":\"\",\"icon\":\"📌\",\"module\":\"Matter\"}', '2026-08-28 21:32:20.348'),
(1522, NULL, NULL, 'lead', 8, 'created', 'Lead created for PIVPMvENtlUHikiyz', '2026-08-30 13:14:53.031'),
(1523, NULL, NULL, 'lead', 9, 'created', 'Lead created for xALNgIWLUfkaJJmAFwSihXV', '2026-08-30 13:15:05.259'),
(1524, NULL, NULL, 'lead', 10, 'created', 'Lead created for vJopsowDJktmvYVdhLgLAVHn', '2026-08-30 13:15:20.516'),
(1525, NULL, NULL, 'lead', 11, 'created', 'Lead created for TsBSwbnnLcWxsHXUM', '2026-09-03 23:42:07.492'),
(1526, NULL, NULL, 'lead', 12, 'created', 'Lead created for QLngiDnibleEazSkWWo', '2026-09-03 23:42:21.870'),
(1527, NULL, NULL, 'lead', 13, 'created', 'Lead created for dvyVvdDFHEboBOZiGVBB', '2026-09-03 23:42:36.600'),
(1528, NULL, NULL, 'lead', 14, 'created', 'Lead created for Hannah Melotto', '2026-09-06 02:59:21.907'),
(1529, NULL, NULL, 'lead', 15, 'created', 'Lead created for Hannah Melotto', '2026-09-06 02:59:27.321'),
(1530, NULL, 1, 'task', 0, 'task_created', 'Global Task \"QA Global Task\" created (Priority: medium, Assigned: Unassigned)', '2026-10-06 07:19:46.061'),
(1531, 8, 1, 'matter', 8, 'task_created', 'Task \"QA Matter Task\" created (Priority: high, Assigned: Unassigned)', '2026-10-06 07:19:46.172'),
(1532, 8, 1, 'matter', 8, 'task_created', 'Task \"QA Route Specific Task\" created (Priority: low, Assigned: Unassigned)', '2026-10-06 07:19:46.221'),
(1533, 8, 1, 'matter', 8, 'settlement_created', 'Settlement record created for Matter #8 (Demand: $50,000, Status: Open)', '2026-10-06 07:40:48.702'),
(1534, 8, 1, 'matter', 8, 'settlement_status_changed', 'Settlement record #1 updated (Status: Negotiating, Demand: $50,000)', '2026-10-06 07:40:48.747'),
(1535, 8, 1, 'matter', 8, 'settlement_deleted', 'Deleted settlement record #1', '2026-10-06 07:40:48.767'),
(1536, 22, 1, 'matter', 22, 'communication_created', 'Logged Email communication \"Test Case Communication\" (Contact: Unlinked)', '2026-10-06 07:51:07.090'),
(1537, 22, 1, 'matter', 22, 'communication_created', 'Logged Email communication \"Test Case Communication\" (Contact: Unlinked)', '2026-10-06 07:52:26.617'),
(1538, 22, 1, 'matter', 22, 'communication_created', 'Logged Email communication \"Test Case Communication\" (Contact: Unlinked)', '2026-10-06 07:53:34.761'),
(1539, NULL, 1, 'task', 0, 'task_created', 'Global Task \"QA Global Task\" created (Priority: medium, Assigned: Unassigned)', '2026-10-06 08:34:10.616'),
(1540, 8, 1, 'matter', 8, 'task_created', 'Task \"QA Matter Task\" created (Priority: high, Assigned: Unassigned)', '2026-10-06 08:34:10.640'),
(1541, 8, 1, 'matter', 8, 'task_created', 'Task \"QA Route Specific Task\" created (Priority: low, Assigned: Unassigned)', '2026-10-06 08:34:10.657'),
(1542, 8, 1, 'matter', 8, 'settlement_created', 'Settlement record created for Matter #8 (Demand: $1,50,000, Status: Open)', '2026-10-06 08:52:57.255'),
(1543, 8, 1, 'matter', 8, 'settlement_status_changed', 'Settlement record #2 updated (Status: Negotiating, Demand: $1,50,000)', '2026-10-06 08:52:57.305'),
(1544, 8, 1, 'matter', 8, 'settlement_deleted', 'Deleted settlement record #2', '2026-10-06 08:52:57.321'),
(1545, 22, 1, 'matter', 22, 'relationship_created', 'Created Witness relationship between Alice \'Witness\' Smith and Bob \'Client\' Jones', '2026-10-06 08:55:05.849'),
(1546, 22, 1, 'matter', 22, 'relationship_updated', 'Updated relationship #1 (Key Witness) between Alice \'Witness\' Smith and Bob \'Client\' Jones', '2026-10-06 08:55:05.877'),
(1547, 22, 1, 'matter', 22, 'relationship_deleted', 'Deleted Key Witness relationship between Alice \'Witness\' Smith and Bob \'Client\' Jones', '2026-10-06 08:55:05.890'),
(1548, NULL, 1, 'task', 0, 'task_created', 'Global Task \"Regression Global Task\" created (Priority: medium, Assigned: Unassigned)', '2026-10-06 09:00:42.371'),
(1549, 8, 1, 'matter', 8, 'task_created', 'Task \"Regression Matter Task\" created (Priority: high, Assigned: Unassigned)', '2026-10-06 09:00:42.392'),
(1550, 8, 1, 'matter', 8, 'communication_created', 'Logged Email communication \"Regression Communication Subject\" (Contact: Unlinked)', '2026-10-06 09:00:42.483'),
(1551, 8, 1, 'matter', 8, 'settlement_created', 'Settlement record created for Matter #8 (Demand: $75,000, Status: Open)', '2026-10-06 09:00:42.563'),
(1552, 8, 1, 'matter', 8, 'settlement_status_changed', 'Settlement record #3 updated (Status: Approved, Demand: $75,000)', '2026-10-06 09:00:42.579'),
(1553, 8, 1, 'matter', 8, 'settlement_deleted', 'Deleted settlement record #3', '2026-10-06 09:00:42.597'),
(1554, 8, 1, 'matter', 8, 'relationship_created', 'Created Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-06 09:00:42.640'),
(1555, 8, 1, 'matter', 8, 'relationship_deleted', 'Deleted Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-06 09:00:42.648'),
(1556, 8, 1, 'matter', 8, 'communication_deleted', 'Deleted Note communication \"Re: Regression Communication Subject\"', '2026-10-06 13:18:57.586'),
(1557, 15, 1, 'matter', 15, 'status_updated', 'Matter status changed to demand', '2026-10-06 13:30:07.307'),
(1558, 15, 1, 'matter', 15, 'status_updated', 'Matter status changed to negotiation', '2026-10-06 13:30:10.396'),
(1559, 15, 1, 'matter', 15, 'status_updated', 'Matter status changed to treatment', '2026-10-06 13:30:13.026'),
(1560, NULL, 1, 'task', 0, 'task_created', 'Global Task \"Regression Global Task\" created (Priority: medium, Assigned: Unassigned)', '2026-10-07 11:28:31.894'),
(1561, 8, 1, 'matter', 8, 'task_created', 'Task \"Regression Matter Task\" created (Priority: high, Assigned: Unassigned)', '2026-10-07 11:28:31.911'),
(1562, 8, 1, 'matter', 8, 'communication_created', 'Logged Email communication \"Regression Communication Subject\" (Contact: Unlinked)', '2026-10-07 11:28:31.982'),
(1563, 8, 1, 'matter', 8, 'settlement_created', 'Settlement record created for Matter #8 (Demand: $75,000, Status: Open)', '2026-10-07 11:28:32.058'),
(1564, 8, 1, 'matter', 8, 'settlement_status_changed', 'Settlement record #4 updated (Status: Approved, Demand: $75,000)', '2026-10-07 11:28:32.070'),
(1565, 8, 1, 'matter', 8, 'settlement_deleted', 'Deleted settlement record #4', '2026-10-07 11:28:32.085'),
(1566, 8, 1, 'matter', 8, 'relationship_created', 'Created Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 11:28:32.145'),
(1567, 8, 1, 'matter', 8, 'relationship_deleted', 'Deleted Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 11:28:32.153'),
(1568, NULL, 1, 'task', 0, 'task_created', 'Global Task \"Regression Global Task\" created (Priority: medium, Assigned: Unassigned)', '2026-10-07 11:39:22.875'),
(1569, 8, 1, 'matter', 8, 'task_created', 'Task \"Regression Matter Task\" created (Priority: high, Assigned: Unassigned)', '2026-10-07 11:39:22.890'),
(1570, 8, 1, 'matter', 8, 'communication_created', 'Logged Email communication \"Regression Communication Subject\" (Contact: Unlinked)', '2026-10-07 11:39:22.965'),
(1571, 8, 1, 'matter', 8, 'settlement_created', 'Settlement record created for Matter #8 (Demand: $75,000, Status: Open)', '2026-10-07 11:39:23.032'),
(1572, 8, 1, 'matter', 8, 'settlement_status_changed', 'Settlement record #5 updated (Status: Approved, Demand: $75,000)', '2026-10-07 11:39:23.045'),
(1573, 8, 1, 'matter', 8, 'settlement_deleted', 'Deleted settlement record #5', '2026-10-07 11:39:23.062'),
(1574, 8, 1, 'matter', 8, 'relationship_created', 'Created Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 11:39:23.100'),
(1575, 8, 1, 'matter', 8, 'relationship_deleted', 'Deleted Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 11:39:23.108'),
(1576, NULL, 1, 'task', 0, 'task_created', 'Global Task \"Regression Global Task\" created (Priority: medium, Assigned: Unassigned)', '2026-10-07 11:42:45.068'),
(1577, 8, 1, 'matter', 8, 'task_created', 'Task \"Regression Matter Task\" created (Priority: high, Assigned: Unassigned)', '2026-10-07 11:42:45.082'),
(1578, 8, 1, 'matter', 8, 'communication_created', 'Logged Email communication \"Regression Communication Subject\" (Contact: Unlinked)', '2026-10-07 11:42:45.154'),
(1579, 8, 1, 'matter', 8, 'settlement_created', 'Settlement record created for Matter #8 (Demand: $75,000, Status: Open)', '2026-10-07 11:42:45.219'),
(1580, 8, 1, 'matter', 8, 'settlement_status_changed', 'Settlement record #6 updated (Status: Approved, Demand: $75,000)', '2026-10-07 11:42:45.232'),
(1581, 8, 1, 'matter', 8, 'settlement_deleted', 'Deleted settlement record #6', '2026-10-07 11:42:45.249'),
(1582, 8, 1, 'matter', 8, 'relationship_created', 'Created Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 11:42:45.288'),
(1583, 8, 1, 'matter', 8, 'relationship_deleted', 'Deleted Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 11:42:45.295'),
(1584, NULL, 1, 'task', 0, 'task_created', 'Global Task \"Regression Global Task\" created (Priority: medium, Assigned: Unassigned)', '2026-10-07 12:28:37.386'),
(1585, 8, 1, 'matter', 8, 'task_created', 'Task \"Regression Matter Task\" created (Priority: high, Assigned: Unassigned)', '2026-10-07 12:28:37.403'),
(1586, 8, 1, 'matter', 8, 'communication_created', 'Logged Email communication \"Regression Communication Subject\" (Contact: Unlinked)', '2026-10-07 12:28:37.477'),
(1587, 8, 1, 'matter', 8, 'settlement_created', 'Settlement record created for Matter #8 (Demand: $75,000, Status: Open)', '2026-10-07 12:28:37.552'),
(1588, 8, 1, 'matter', 8, 'settlement_status_changed', 'Settlement record #7 updated (Status: Approved, Demand: $75,000)', '2026-10-07 12:28:37.566'),
(1589, 8, 1, 'matter', 8, 'settlement_deleted', 'Deleted settlement record #7', '2026-10-07 12:28:37.582'),
(1590, 8, 1, 'matter', 8, 'relationship_created', 'Created Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 12:28:37.622'),
(1591, 8, 1, 'matter', 8, 'relationship_deleted', 'Deleted Opposing Party relationship between Test Plaintiff and Test Defendant', '2026-10-07 12:28:37.629'),
(1592, 90, 1, 'document', 322, 'generated', 'Court form generated: I-765_matter-90_1791460694113.pdf', '2026-10-08 11:58:14.129'),
(1593, 90, 1, 'document', 323, 'generated', 'Court form generated: I-765_matter-90_1791461239457.pdf', '2026-10-08 12:07:19.469'),
(1594, 90, 1, 'document', 324, 'generated', 'Court form generated: I-765_matter-90_1791461270547.pdf', '2026-10-08 12:07:50.558'),
(1595, 90, 1, 'document', 325, 'generated', 'Court form generated: I-765_matter-90_1791461679646.pdf', '2026-10-08 12:14:39.672'),
(1596, 90, 1, 'document', 326, 'generated', 'Court form generated: I-765_matter-90_1791461829821.pdf', '2026-10-08 12:17:09.843'),
(1597, 22, 3, 'matter', 22, 'communication_created', 'Logged Email communication \"Email Communication\" (Contact: Unlinked)', '2026-10-08 12:29:39.063'),
(1598, 13, 1, 'document', 327, 'uploaded', 'Document uploaded: Updates accounts.pdf', '2026-10-08 12:55:53.712'),
(1599, 96, 1, 'client', 101, 'converted_from_lead', 'Client profile created from Lead #11', '2026-10-08 13:01:01.507'),
(1600, 96, 1, 'matter', 96, 'created', 'Matter created from Lead #11 with prefix CA', '2026-10-08 13:01:01.511'),
(1601, 86, 1, 'matter', 86, 'status_updated', 'Matter status changed to investigation', '2026-10-08 13:01:57.577'),
(1602, 86, 1, 'matter', 86, 'status_updated', 'Matter status changed to demand', '2026-10-08 13:02:03.901'),
(1603, 86, 1, 'document', 328, 'uploaded', 'Document uploaded: download.pdf', '2026-10-08 13:02:21.710'),
(1604, 90, 1, 'document', 329, 'generated', 'Court form generated: CIV-110_matter-90_1791464780111.pdf', '2026-10-08 13:06:20.131'),
(1605, 95, 1, 'document', 330, 'generated', 'Court form generated: G-28_matter-95_1791464864521.pdf', '2026-10-08 13:07:44.536'),
(1606, 90, 1, 'document', 331, 'generated', 'Court form generated: G-28_matter-90_1791464962824.pdf', '2026-10-08 13:09:22.849'),
(1607, 96, 1, 'document', 332, 'generated', 'Court form generated: CIV-110_matter-96_1791539268436.pdf', '2026-10-09 09:47:48.449'),
(1608, 90, 1, 'document', 333, 'generated', 'Court form generated: CM-010_matter-90_1791539955939.pdf', '2026-10-09 09:59:15.960'),
(1609, 96, 1, 'document', 334, 'generated', 'Court form generated: G-28_matter-96_1791541970727.pdf', '2026-10-09 10:32:50.748'),
(1610, 90, 1, 'document', 335, 'generated', 'Court form generated: I-130_matter-90_1791541989511.pdf', '2026-10-09 10:33:09.524'),
(1611, 17, 1, 'document', 336, 'generated', 'Court form generated: FW-001_matter-17_1791542057069.pdf', '2026-10-09 10:34:17.083'),
(1612, 96, 1, 'document', 337, 'generated', 'Court form generated: CIV-110_matter-96_1791542784700.pdf', '2026-10-09 10:46:24.732'),
(1613, 96, 1, 'matter', 96, 'status_updated', 'Matter status changed to demand', '2026-10-09 11:44:22.150'),
(1614, 96, 1, 'matter', 96, 'status_updated', 'Matter status changed to negotiation', '2026-10-09 11:44:33.289'),
(1617, 96, 1, 'matter', 96, 'status_updated', 'Matter status changed to litigation', '2026-10-09 12:25:32.143'),
(1618, 96, 1, 'matter', 96, 'settlement_created', 'Settlement record created for Matter #96 (Demand: $100, Status: Open)', '2026-10-09 12:27:49.196'),
(1619, 96, 1, 'signature_request', 5, 'sent', 'Sent draft \"Formal Correspondence - TsBSwbnnLcWxsHXUM - Car accident / injury\" for signature to la.y.ob.u.xog88@gmail.com', '2026-10-09 12:28:50.837'),
(1620, 96, NULL, 'draft', 25, 'signed', 'Draft \"Formal Correspondence - TsBSwbnnLcWxsHXUM - Car accident / injury\" was signed via E-Sign by la.y.ob.u.xog88@gmail.com', '2026-10-09 12:29:03.717'),
(1621, 96, 1, 'matter', 96, 'status_updated', 'Matter status changed to resolution', '2026-10-09 12:30:49.103'),
(1622, 96, 1, 'invoice', 47, 'created', 'Invoice INV-1791549178602 created for $100', '2026-10-09 12:32:58.647'),
(1623, 96, 82, 'invoice', 47, 'paid', 'Invoice INV-1791549178602 marked paid via manual workflow', '2026-10-09 13:13:33.701'),
(1624, 90, 1, 'invoice', 48, 'created', 'Invoice TEST-INV-9999 created for $15450', '2026-10-10 07:11:06.422'),
(1625, 90, 1, 'invoice', 49, 'created', 'Invoice INV-2026-2724 created for $15450', '2026-10-10 07:15:10.773'),
(1626, 90, 70, 'invoice', 49, 'paid', 'Invoice INV-2026-2724 marked paid via manual workflow', '2026-10-10 07:31:13.004'),
(1627, 17, 1, 'document', 339, 'generated', 'Court form generated: FW-001_matter-17_1791623736098.pdf', '2026-10-10 09:15:36.136'),
(1628, NULL, NULL, 'lead', 16, 'created', 'Lead created for clMBbqePibqoiHeYgJxY', '2026-11-25 06:03:47.271'),
(1629, NULL, NULL, 'lead', 17, 'created', 'Lead created for VYlScfRFLrcFbZzGTvSMM', '2026-11-25 06:04:02.238'),
(1630, NULL, NULL, 'lead', 18, 'created', 'Lead created for vjPOYuhmegpLflTxjQ', '2026-11-25 06:04:18.079'),
(1631, NULL, NULL, 'lead', 19, 'created', 'Lead created for UrFdtlMJXBLlFlSbriBTb', '2026-11-28 14:27:43.057'),
(1632, NULL, NULL, 'lead', 20, 'created', 'Lead created for bnHpRgsCXJVtVSKXifDR', '2026-11-28 14:27:58.156'),
(1633, NULL, NULL, 'lead', 21, 'created', 'Lead created for UdooBbWIYfXAetCQBwdkEYn', '2026-11-28 14:28:14.137'),
(1634, 20, 1, 'matter', 20, 'communication_created', 'Logged Email communication \"Email Communication\" (Contact: Unlinked)', '2026-12-03 19:01:14.569'),
(1635, 98, 1, 'matter', 98, 'created', 'Matter PI-2026-0018 created: Shelton vs. Bear Valley ', '2026-12-12 01:05:52.689');

-- --------------------------------------------------------

--
-- Table structure for table `calendar_categories`
--

CREATE TABLE `calendar_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `color` varchar(191) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `calendar_categories`
--

INSERT INTO `calendar_categories` (`id`, `name`, `color`, `created_at`, `updated_at`, `is_active`, `sort_order`) VALUES
(1, 'Hearing', '#ef4444', '2026-07-16 08:59:41.694', '2026-07-17 09:08:57.111', 1, 3),
(2, 'Meeting', '#10b981', '2026-07-16 08:59:41.694', '2026-07-16 12:59:03.852', 1, 3),
(3, 'Deadline', '#f59e0b', '2026-07-16 08:59:41.694', '2026-07-17 09:29:36.456', 1, 0),
(4, 'Consultation', '#38bdf8', '2026-07-16 08:59:41.694', '2026-07-17 09:29:36.256', 1, 1),
(5, 'Case Review', '#8b5cf6', '2026-07-16 08:59:41.694', '2026-07-17 09:29:35.514', 1, 2),
(6, 'Personal', '#ec4899', '2026-07-16 08:59:41.694', '2026-07-16 12:59:09.878', 1, 4);

-- --------------------------------------------------------

--
-- Table structure for table `calendar_events`
--

CREATE TABLE `calendar_events` (
  `id` int(11) NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_date` datetime(3) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `court_related` tinyint(1) NOT NULL DEFAULT 0,
  `end_date` datetime(3) DEFAULT NULL,
  `event_status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'scheduled',
  `reminder_date` datetime(3) DEFAULT NULL,
  `reminder_sent` tinyint(1) NOT NULL DEFAULT 0,
  `titan_event_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `appearance_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `court_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `court_room` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_court_event` tinyint(1) NOT NULL DEFAULT 0,
  `judge_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reminder_sent_1d` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_sent_3d` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_sent_7d` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_sent_same_day` tinyint(1) NOT NULL DEFAULT 0,
  `create_task` tinyint(1) NOT NULL DEFAULT 0,
  `activity_id` int(11) DEFAULT NULL,
  `attachments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `busy_status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `categories` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `is_all_day` tinyint(1) NOT NULL DEFAULT 0,
  `location` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `outlook_event_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `outlook_series_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recurrence_rule` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `timezone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `importance` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'normal',
  `is_online_meeting` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `calendar_events`
--

INSERT INTO `calendar_events` (`id`, `title`, `event_date`, `matter_id`, `type`, `description`, `created_by`, `created_at`, `court_related`, `end_date`, `event_status`, `reminder_date`, `reminder_sent`, `titan_event_id`, `appearance_type`, `court_name`, `court_room`, `is_court_event`, `judge_name`, `reminder_sent_1d`, `reminder_sent_3d`, `reminder_sent_7d`, `reminder_sent_same_day`, `create_task`, `activity_id`, `attachments`, `busy_status`, `categories`, `is_all_day`, `location`, `outlook_event_id`, `outlook_series_id`, `recurrence_rule`, `timezone`, `importance`, `is_online_meeting`) VALUES
(16, 'hearing', '2026-07-14 03:30:00.000', NULL, 'meeting', 'test', 1, '2026-07-14 07:50:34.457', 0, '2026-07-14 04:30:00.000', 'scheduled', '2026-07-13 21:55:00.000', 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, '[{\"id\": \"att_1784015429491_0\", \"url\": \"#\", \"name\": \"legal-case-management (8).sql\", \"size\": 117959, \"type\": \"\"}]', 'busy', '[\"Consultation\"]', 0, 'court', NULL, NULL, NULL, 'UTC', 'normal', 0),
(21, 'dgdg', '2026-07-17 08:00:00.000', NULL, 'meeting', NULL, 1, '2026-07-17 16:38:10.975', 0, '2026-07-17 00:30:00.000', 'scheduled', '2026-07-16 23:45:00.000', 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, '[]', 'busy', '[]', 0, 'Inglewood ', NULL, NULL, NULL, 'UTC', 'normal', 0),
(22, 'dgdg', '2026-07-17 08:00:00.000', NULL, 'meeting', NULL, 1, '2026-07-17 16:38:12.481', 0, '2026-07-17 00:30:00.000', 'scheduled', '2026-07-16 23:45:00.000', 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, '[]', 'busy', '[]', 0, 'Inglewood ', NULL, NULL, NULL, 'UTC', 'normal', 0),
(23, 'dgdg', '2026-07-17 08:00:00.000', NULL, 'meeting', NULL, 1, '2026-07-17 16:38:14.132', 0, '2026-07-17 00:30:00.000', 'scheduled', '2026-07-16 23:45:00.000', 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, '[]', 'busy', '[]', 0, 'Inglewood ', NULL, NULL, NULL, 'UTC', 'normal', 0),
(24, 'Filing Deadline: VkTori', '2026-07-25 00:00:00.000', 22, 'filing_deadline', 'Auto-synced from matter MT-00009', 1, '2026-07-24 06:01:05.503', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 1, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(25, 'Trial: VkTori', '2026-07-24 00:00:00.000', 22, 'trial', 'Auto-synced from matter MT-00009', 1, '2026-07-24 06:01:05.560', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(28, 'Filing Deadline: seth', '2026-07-31 00:00:00.000', 85, 'filing_deadline', 'Auto-synced from matter MT-00010', 1, '2026-07-31 10:08:32.366', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(29, 'Trial: seth', '2026-08-03 00:00:00.000', 85, 'trial', 'Auto-synced from matter MT-00010', 1, '2026-07-31 10:08:32.373', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 1, 1, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(30, 'Filing Deadline: er', '2026-07-30 16:00:00.000', 86, 'filing_deadline', 'Auto-synced from matter MT-00011', 1, '2026-07-31 10:16:34.142', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(31, 'Trial: er', '2026-07-30 16:00:00.000', 86, 'trial', 'Auto-synced from matter MT-00011', 1, '2026-07-31 10:16:34.152', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(32, 'nbv', '2026-07-31 02:30:00.000', NULL, 'meeting', 'nbvnb', 1, '2026-07-31 11:47:28.183', 0, '2026-07-31 03:00:00.000', 'scheduled', '2026-07-31 02:15:00.000', 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, '[]', 'busy', '[]', 0, 'bvnb', NULL, NULL, NULL, 'UTC', 'normal', 0),
(33, 'Hearing: er', '2026-07-31 16:00:00.000', 86, 'hearing', 'Auto-synced from matter MT-00011', 9, '2026-07-31 11:50:30.864', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 1, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(34, 'dfdf', '2026-08-02 12:51:00.000', NULL, 'meeting', 'gdfdf', 1, '2026-07-31 12:51:42.766', 0, '2026-07-31 03:00:00.000', 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, '[]', 'busy', '[]', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(37, 'Filing Deadline: Federal Wrongful Termination EEOC Case', '2026-03-26 00:00:00.000', 17, 'filing_deadline', 'Auto-synced from matter 00012-Buck', 1, '2026-08-01 06:04:57.123', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(38, 'Filing Deadline: Breach of Commerical Lease Agreement', '2026-01-20 00:00:00.000', 11, 'filing_deadline', 'Auto-synced from matter 00006-DMG Wellness', 1, '2026-08-01 06:13:09.832', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(39, 'Filing Deadline: Sheila Jones vs. Western Dental', '2024-12-26 00:00:00.000', 15, 'filing_deadline', 'Auto-synced from matter 00010-Jones', 1, '2026-08-01 07:02:19.836', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(40, 'Hearing: Sheila Jones vs. Western Dental', '2026-08-04 00:00:00.000', 15, 'hearing', 'Auto-synced from matter 00010-Jones', 1, '2026-08-01 07:02:19.922', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 1, 1, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(41, 'Filing Deadline: john1', '2026-08-01 00:00:00.000', NULL, 'filing_deadline', 'Auto-synced from matter PI-2026-0016', 1, '2026-08-01 10:18:58.059', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(42, 'Trial: john1', '2026-08-01 00:00:00.000', NULL, 'trial', 'Auto-synced from matter PI-2026-0016', 1, '2026-08-01 10:18:59.104', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(43, 'Filing Deadline: John', '2026-08-28 00:00:00.000', NULL, 'filing_deadline', 'Auto-synced from matter PR-2026-0017', 1, '2026-08-01 10:58:54.380', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 1, 1, 1, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(44, 'Trial: John', '2026-08-12 00:00:00.000', NULL, 'trial', 'Auto-synced from matter PR-2026-0017', 1, '2026-08-01 10:58:56.771', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 1, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(45, 'Filing Deadline: tessttttttt', '2026-08-05 00:00:00.000', 94, 'filing_deadline', 'Auto-synced from matter PI-2026-0014', 1, '2026-08-05 05:34:48.008', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(46, 'Trial: tessttttttt', '2026-08-05 00:00:00.000', 94, 'trial', 'Auto-synced from matter PI-2026-0014', 1, '2026-08-05 05:34:48.021', 1, NULL, 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 1, NULL, 0, 0, 0, 0, 0, NULL, 'null', 'busy', 'null', 0, NULL, NULL, NULL, NULL, 'UTC', 'normal', 0),
(47, 'sd', '2026-08-06 05:25:00.000', NULL, 'meeting', 'fdsfd', 1, '2026-08-06 05:25:24.924', 0, '2026-08-06 03:00:00.000', 'scheduled', NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, '[]', 'busy', '[]', 0, 'fds', NULL, NULL, NULL, 'UTC', 'normal', 0),
(51, 'Review Jones v. Western Dental', '2026-06-05 07:00:00.000', NULL, 'general', 'Review Shiela Jones Case before talking to the defendants. on June 8th (June 8th is tentative)\n\nIssues: The issues Defendants would like to discuss include the statute of limitations, delayed discovery/tolling, fraudulent concealment, battery/lack of consent, relation back, and certain damages allegations and prayer language in the TAC.', 1, '2026-10-07 12:28:04.530', 0, '2026-06-06 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1780437803-WAafeFXdGp.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(52, 'Kathleen requires inputs from Victoria to complete her tasks', '2026-06-04 07:00:00.000', NULL, 'general', '1.) Aliyah Wilson\'s respondent email address \n2.) TESS: Forward the  email - details of the agencies we got a kickback in their service\n3.)  I need the details of \na. ANDRES RINCON-SASTRE -  A# 220847954\nb. Perla Solorzano - A#245-677-369', 1, '2026-10-07 12:28:04.828', 0, '2026-06-05 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1780442521-NGdwW2Qg9M.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(53, 'Kathleen requires inputs from Victoria to Complete her tasks', '2026-06-03 07:00:00.000', NULL, 'general', '1.) Aliyah Wilson\'s respondent email address \n2.) TESS: Forward the  email - details of the agencies we got a kickback in their service\n3.)  I need the details of \na. ANDRES RINCON-SASTRE -  A# 220847954\nb. Perla Solorzano - A#245-677-369', 1, '2026-10-07 12:28:05.159', 0, '2026-06-04 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1780442673-TjQfxNDYZX.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(54, 'Call Liberty Referral', '2026-06-03 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-07 12:28:05.456', 0, '2026-06-04 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1780442704-Dn5y9hnTaF.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(55, 'Tentative Date for Sheila Jones confer with Defendant', '2026-06-08 20:30:00.000', NULL, 'general', NULL, 1, '2026-10-07 12:28:05.739', 0, '2026-06-09 01:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1780444344-BqNIO1z346.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(56, 'Ms. Tulsidas\' daughter\'s birthday', '2026-08-08 16:00:00.000', NULL, 'general', '1. Cecconi\'s West Hollywood\n📍 8764 Melrose Ave, West Hollywood, CA 90069\n🗺️ Map: https://maps.google.com/?cid=2832827539881722547\n📞 +1 310-432-2000\n🕐 Saturday, August 8: 11:00 AM – 11:30 PM\n⭐ 4.4 | $$$\n\n2. Oleander\n📍 8430 Sunset Blvd, West Hollywood, CA 90069\n🗺️ Map: https://maps.google.com/?cid=10814294925310266097\n📞 +1 323-918-3410\n🕐 Saturday, August 8: 11:30 AM–3:00 PM, 5:30–10:00 PM\n⭐ 4.6 | $$$$\n\n3.Bottega Louie WEHO\n📍 8936 Santa Monica Blvd, West Hollywood, CA 90069\n🗺️ Map: https://maps.google.com/?cid=8416759434154126950\n📞 +1 213-802-1470\n🕐 Saturday, August 8: 7:00 AM – 11:00 PM\n⭐ 4.4 | $$\n\n4. La Boheme\n📍 8400 Santa Monica Blvd, West Hollywood, CA 90069\n🗺️ Map: https://maps.google.com/?cid=14487312000882503620\n📞 +1 323-848-2360\n🕐 Saturday, August 8: 11:00 AM – 12:00 AM\n⭐ 4.5 | $$\n\n\n5.Sunday Gravy\n📍 1122 Centinela Ave, Inglewood, CA 90302\n🗺️ Map: https://maps.google.com/?cid=5151161726493701935\n📞 +1 424-227-6500\n🕐 Saturday, August 8: 11:00 AM – 10:00 PM\n⭐ 4.4 | $$ | Italian', 1, '2026-10-07 12:28:06.047', 0, '2026-08-08 23:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1785969004-6CNSFKKoq7.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(57, 'Adan Merlos Bolanos/ Haearing', '2026-08-11 15:30:00.000', NULL, 'general', 'Client Name:  Adan Merlos Bolanos\n\nA#: 244623008\n\nMode: In Person\nType of Hearing:  Master\nJudge: Ruane, Rachel Ann.\n\n\nAddress: 300 N. LOS ANGELES ST. RM 4330\nLOS ANGELES, CA 90012\n\nE28 FILED\n\nBrief/Summary:\nClient terminated services on June 19, accounting issues, he has only paid $1900 we have an open balance of $6,600. He mentions in his email that he already hired a new attorney. We need to file motion to withdraw and serve it to the client.\n\nLast hearing recording: 3 min 1. Passport, travel history, and PSG statement, Fee $100, ID documents, witness list, country conditions, declaration. 2. Deadline 15 days before master hearing.\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCPSX34cl2ISb270z6qCHFfAbN7OzQIl0-_2ndHESh50oQ?e=IcS9F3', 1, '2026-10-07 12:28:06.369', 0, '2026-08-11 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1785887384-fxyoxD2xVt.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300 N. LOS ANGELES ST. RM 4330 LOS ANGELES, CA 90012', NULL, NULL, NULL, NULL, 'normal', 0),
(58, 'Mercy Emeasoba/ Hearing', '2026-08-12 20:00:00.000', NULL, 'general', 'Client Name:  Mercy Emeasoba\n\nA# 213461847\n\nMode: In person\n\nType of Hearing: Master Hearing\n\nJudge: Juelle, Carlos R.\n\n\nBrief:\nThis is the first hearing after admin closed removal proceedings. Client has not retained us for this. Appt scheduled for July 39, otherwise we need to file MTW.\n\n\n\n\nE28 Filed: https://1drv.ms/b/c/b5f2565908cc6a7f/IQAkCLIVDx0AR4lw_42vrwjEAVYVXY9gQ959eZlELzTjeMw?e=cW49t1', 1, '2026-10-07 12:28:06.674', 0, '2026-08-12 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1785964164-zPQbWH3Twx.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, NULL, 'normal', 0),
(59, 'HARJIT SINGH/ HEARING', '2026-08-07 15:30:00.000', NULL, 'general', 'Client Name:  HARJIT SINGH\n\nA#208-778-940\n\nMode: In Person\n\nType of Hearing: MAster\n\nJudge: Fishkin, Andrew\n\nBrief: Instructions for hearing 8/7/2026\nFile Motion to pretermit w/ motion for late filing. \nOur office was waiting for the official motion to pretermit in the mail, but we didn\'t receive it. \n\n\n\nE28 Filed \n\n\nDOCS: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAqaQDVlNaXT5cmosPyzvxKAWIf6XqLg6HbkQfmuL9VYRg?e=76p7Jw', 1, '2026-10-07 12:28:06.980', 0, '2026-08-07 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786059977-XbMJAY8xEN.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(60, 'JAIMESH PATEL/ HEARING', '2026-08-07 15:30:00.000', NULL, 'general', 'Client Name:  JAIMESH PATEL\n\nA#212-961-612\n\nMode: In Person\n\nType of Hearing: Master Hearing\n\nJudge: Francis, Leon J\n\nBrief: \nFirst Master hearing, Referred from Affirmative \nsubmit pleadings and request master hearing for attorney prep time and supplemental document filings. \n\n\nE28 filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCovH5tujqPQYfKD6BwNCrFAXVaAKsvwS29CdPrXEDyQTY?e=hZGi0v', 1, '2026-10-07 12:28:07.282', 0, '2026-08-08 00:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786057738-yQjs3ErhcZ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(61, 'Ali Raza Charania/ Hearing', '2026-08-10 15:30:00.000', NULL, 'general', 'Client Name:  \n\nA# 216-200-236\n\nMode: In person\n\nType of Hearing: Master\n\nJudge: Wells, Nicole I.\n\nBrief: Last hearing recording: 5 min \n\n1. File E28 for all riders. \n\nPer SP instructions: \n1. File E28\n2. File Written pleadings\n3, File motion to appear webex  \n\n\nDocuments: https://1drv.ms/f/c/b5f2565908cc6a7f/IgBKV50P9-_bSaPT8iorJpt7ARxvZEGGdUSdi_YeaLBc8ZI?e=xyztVy', 1, '2026-10-07 12:28:07.595', 0, '2026-08-10 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786136554-Cu06iNVoSC.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(62, 'Timor Hotak/ Hearing', '2026-08-12 20:00:00.000', NULL, 'general', 'Client Name:  Timor Hotak\n\nA# 249125114\n\nMode: In Person\n\nType of Hearing: Individual Hearing\n\nJudge: Noche, Joyce\n\nBrief Case ready for merits, prepare Trial Notebook for attorney\n\n\nE28 FILED\n\n\nDOCS: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAi8YFgXOurQYUla2AF_AhPAeu57BnTnrca8GclHurrsMI?e=nGs40G', 1, '2026-10-07 12:28:07.896', 0, '2026-08-12 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786055152-uNquHZgA0O.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(63, 'Yanli Gao /Hearing', '2026-08-10 20:00:00.000', NULL, 'general', 'Client Name:  Yanli Gao\n\n#A209-458-900 – Yanli Gao (Principal Applicant)\nA209-458-901 – Hui Sun\nA209-458-902 – Yutong Sun\nA209-458-903 – Yuze Sun\n\nMode: In person\n\nType of Hearing: Individual\n\nJudge: Wells, Nicole I.\n\n\nE28 FIled\n\nBrief:\n\nAll filings and supporting documents can be found here:\nhttps://drive.google.com/drive/folders/1b75ce66QY45C89oMeMiSHXOltKbWgyfS?usp=sharing\n\nBrief Case Summary\nThe respondents entered the United States on August 11, 2016, and subsequently filed an affirmative Form I-589 Application for Asylum, Withholding of Removal, and CAT protection with USCIS.\nFollowing their asylum interview, USCIS did not grant the application and referred the case to the Immigration Court for removal proceedings.\nThe principal applicant\'s claims are based on the following:\nPersecution under China\'s family planning policy, including:\nA forced abortion;\nForced IUD insertions;\nGovernment-imposed reproductive restrictions; and\nA 60,000 RMB fine.\nReligious persecution and fear of future persecution based on Christianity, supported by evidence of:\nChurch attendance in the United States;\nBaptism;\nOngoing participation in religious activities; and\nFear of adverse treatment if returned to China because of her faith.\nImportant Note for Hearing Coverage\nThe clients do not wish to proceed with an individual merits hearing on Monday if at all possible. We would greatly appreciate it if your associate could do everything reasonably within her discretion to avoid this case being called first. If the Court\'s calendar allows, it would be helpful to request that other matters be addressed before this case, in the hope that the Court may either:\nCall a priority case or another matter first;\nRun short on time and continue the case; or\nOtherwise reschedule the individual hearing.\nOf course, we understand that the Immigration Judge has complete control over the docket and that no outcome can be guaranteed. We simply ask that counsel make a good-faith effort to preserve the possibility of a continuance or rescheduling before proceeding to the merits.\nPlease let us know if you have any questions after reviewing the file.\nThank you again for your assistance.\n\n\n\nDocs E28 & NTA: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAHDLHHwra_QJy8TGzPD9e3AQJfKt-wDYQgRmviH2Uemes?e=BHpqNM', 1, '2026-10-07 12:28:08.201', 0, '2026-08-10 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786146164-aKhrFWZ1g2.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(64, 'JAQUELINE MARGARITA FLORES TORRES/ Hearing', '2026-08-13 15:30:00.000', NULL, 'general', 'Client Name:  JAQUELINE MARGARITA FLORES TORRES\n\nA#: 099-529-528\n\nMode: Webex\n\nType of Hearing: Master .\n\nJudge: Simons, Anita L.\n\nBrief: FILE MTW\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQDNF5ze8B_uRYmyjjVk0tBBAcVs4oi_6ev7CyqGuQ8oFNE?e=t8JYll', 1, '2026-10-07 12:28:08.518', 0, '2026-08-13 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786399860-jrscoKqseO.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, NULL, 'normal', 0),
(65, 'Yosselin Vanessa Soto Barrios/ Hearing', '2026-08-11 15:30:00.000', NULL, 'general', 'Client Name:  Yosselin Vanessa Soto Barrios\n\nA# 241-851-456\n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: Ruane, Rachel Ann\n\nBrief:  A)Please request the following: \n              a) Request setting for an Individual Hearing, as far away as possible\n              b) Respondent does not have any other relief', 1, '2026-10-07 12:28:08.828', 0, '2026-08-11 17:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786406511-qaORsVPEjl.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(66, 'Hoa Nguyen/ Hearing- OT', '2026-08-14 20:00:00.000', NULL, 'general', 'Client Name:  Hoa Nguyen\n\nA# 027-994-882\n\nMode: Webex\n\nType of Hearing: Individual\n\nJudge: Skomra, Taiyyeba S.\n\nBrief: \n\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCbMJKUJ0K2TZi9lGmlrB0DAQnxqJNv4DyHVVaETJciKQE?e=xcxXLd', 1, '2026-10-07 12:28:09.143', 0, '2026-08-14 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786569924-npRK0ggz29.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(67, 'Cesar Ademan Castillo Calderon/ Hearing - SP', '2026-08-17 22:00:00.000', NULL, 'general', 'Client Name:  Cesar Ademan Castillo Calderon\n\nA# 220-116-157\n\nMode: Master Hearing\n\nType of Hearing: Webwx\n\nJudge: Miller, Nancy E.\n\nBrief\n\n\nE28 Filed\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgBRkPgFG8klQrDOND6qVxJmAaDnbX9xAt8gArVBlxv_8uY?e=DbJrGT', 1, '2026-10-07 12:28:09.437', 0, '2026-08-17 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786568612-hl4E3kjczm.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(68, 'Juanita Lopez de Duncan/ Hearing', '2026-08-19 15:30:00.000', NULL, 'general', 'Client Name:  Juanita Lopez de Duncan\n\nA#095-678-452\n\nMode: in person\n\nType of Hearing: Individual\n\nJudge: Siebert, Andrea\n\nBrief:\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQDScC8qd9-_Q7BpSAVvyWn6ARxLYq9apQhB4Jpv6GQGoVI?e=pC9L5z', 1, '2026-10-07 12:28:09.742', 0, '2026-08-19 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786057055-If1WbkpByW.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300 N. LOS ANGELES ST. RM 4330 LOS ANGELES, CA 90012', NULL, NULL, NULL, NULL, 'normal', 0),
(69, 'Jose Elias Espinoza/ Hearing- SP', '2026-08-20 20:00:00.000', NULL, 'general', 'Client Name:  Jose Elias Espinoza\n\nA#: 085-453-608\n\nMode: Webx for attorney\n\nType of Hearing: Master\n\nJudge: Sameit, Mark\n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQBHiT36D8KMQr10S72y95VEATgv-0UIRHAmZgdYrnvySpM?e=FaijWw', 1, '2026-10-07 12:28:10.038', 0, '2026-08-20 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1786655837-upYZ7pgis9.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '7488 CALZADA DE LA FUENTE SAN DIEGO, CA 92154', NULL, NULL, NULL, NULL, 'normal', 0),
(70, 'Itay Adam/ Hearing- SP', '2026-08-21 15:30:00.000', NULL, 'general', 'Client Name:  Itay Adam\n\nA#: 254-059-766\n\nMode: In person\n\nType of Hearing:  Master\n\nJudge: McFadden, Anita\n\nBrief: \n\n\n\n\nE28 Filed\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgALA0hXnCBcSpr3YhKIOOKIAVoB-ybTjvZliRglYcV2YlM?e=MNVeWa', 1, '2026-10-07 12:28:10.386', 0, '2026-08-21 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787259190-HNJ5YXuZyP.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(71, 'Mohammed Alhawsawi/ Hearing SP', '2026-09-04 13:45:00.000', NULL, 'general', 'Client Name:  Mohammed Alhawsawi\n\nA# 246478000\n\nMode: \n\nType of Hearing: Asylum Interview - Tustin California\n\nJudge: \n\nBrief', 1, '2026-10-07 12:28:10.668', 0, '2026-09-04 14:45:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787694782-vS3HKZZWHT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(72, 'Timor Hotak/Hearing - SP', '2026-08-27 15:30:00.000', NULL, 'general', 'Client Name:  Timor Hotak\n\nA# 249125114\n\nMode: in Person\n\nType of Hearing: Individual - continuance in person\n\nJudge: Noche, Joyce\n\nBrief\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAi8YFgXOurQYUla2AF_AhPAeu57BnTnrca8GclHurrsMI?e=dPZfLO', 1, '2026-10-07 12:28:10.980', 0, '2026-08-27 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787177771-fa1FrGEyCQ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(73, 'BAWANY, FAHAD HAROON/ Hearing- OT', '2026-08-27 20:00:00.000', NULL, 'general', 'Client Name:  BAWANY, FAHAD HAROON\n\nA# 241-939-059\n\nMode: IN PERSON\n\nType of Hearing: Individual\n\nJudge: Walker, Nathaniel B.\n\nBrief\n\n\nE28 Filed : https://1drv.ms/b/c/b5f2565908cc6a7f/IQDJasX7UUuVR7iSQbD4_GN0AVRYrHe-PQYRIKTqRNXV8X8?e=IqvPit\n\n\nGoogle Drive for ECAS files: \nhttps://drive.google.com/drive/folders/1nKEOnjqVnIgLerKL1sp7uNweIWofaRv3?usp=drive_link\n\nBest Regards,\nKay Williams\nParalegal', 1, '2026-10-07 12:28:11.261', 0, '2026-08-27 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787778006-j5cBrLQcoC.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(74, 'DEDLINE BLAKE: DEMAND CARE REIT', '2026-09-04 07:00:00.000', NULL, 'general', 'Date Served: 22/07/2026', 1, '2026-10-07 12:28:11.539', 0, '2026-09-05 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787778950-lRUCxxokoV.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(75, 'DEADLINE BLAKE: Demand Forbright Bank & Demand Canon Financial Services', '2026-09-07 07:00:00.000', NULL, 'general', 'Date Served: 23/07/2026.', 1, '2026-10-07 12:28:11.953', 0, '2026-09-08 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787779196-agyA199ycj.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(76, 'DEADLINE BLAKE: Follow-up Calif. Dept. of Public Health', '2026-09-02 07:00:00.000', NULL, 'general', 'Date Served: 23/07/2026', 1, '2026-10-07 12:28:12.249', 0, '2026-09-03 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787779410-1KBibF4wCE.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(77, 'DEADLINE BLAKE: Demand Premier B.H. Inc.', '2026-09-23 07:00:00.000', NULL, 'general', 'Date Served: 07/08/2026', 1, '2026-10-07 12:28:12.544', 0, '2026-09-24 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1787779537-RvNlJlcET3.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(78, 'Ankush Ankush/ Hearing- OT', '2026-09-02 13:00:00.000', NULL, 'general', 'Client Name:  Ankush Ankush\n\nA# 245-528-818\n\nMode: Webex https://eoir.webex.com/meet/IJ.Gillman\n\nType of Hearing: Individual\n\nJudge: Gillman, Marla\n\nBrief: \n\n\nE28 Filed\n\n\nDocs:  https://1drv.ms/f/c/b5f2565908cc6a7f/IgCI7vg24wCzQKMBKLTbDDpbAb4gnB4EqOIqrmHl5tt2bcc?e=hIkv7r', 1, '2026-10-07 12:28:12.833', 0, '2026-09-02 14:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788214662-4Nxtrovxsa.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(79, 'Hearing Sesay: Order to Show Cause Re: Failure to File Proof of Service', '2026-09-21 15:30:00.000', NULL, 'general', NULL, 1, '2026-10-07 12:28:13.108', 0, '2026-09-21 16:15:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788297689-bWE0q88L4Z.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(80, 'HARD DEADLINE: MCMILLAN DISCOVERY REQUEST TO PARAMOUNT MEADOWS', '2026-09-26 07:00:00.000', NULL, 'general', 'FILE: https://1drv.ms/f/c/ff92913fc2c772e0/IgAMf9HDpi8FS5x2nP65A_poAYnfWUJJ_wXE_mq-nxYS1kc?e=Ycp8xb', 1, '2026-10-07 12:28:13.396', 0, '2026-09-27 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788373665-i2OBwhrt6t.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(81, 'MCMILLAN DRAFT WAIMEA DISCOVERY REQUEST', '2026-09-04 07:00:00.000', NULL, 'general', 'CMS 855 and other documents \nContact CMS regarding FOIA request of the application', 1, '2026-10-07 12:28:13.674', 0, '2026-09-05 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788373814-ipUCH0LHRy.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(82, 'Tanios El Howayek- discuss upcoming MASTER  hearing', '2026-09-07 22:00:00.000', NULL, 'general', 'Phonecall to discuss upcoming MASTER  hearing', 1, '2026-10-07 12:28:13.959', 0, '2026-09-07 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788383888-kBHLyuWYKi.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(83, 'Mohammed Alhawsawi/ CALL', '2026-09-03 21:00:00.000', NULL, 'general', 'about tomorrow\'s interview', 1, '2026-10-07 12:28:14.246', 0, '2026-09-03 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788469165-jX3gshwQE0.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(84, 'Katherine Mishel Coronel Suarez / Hearing- MD', '2026-09-11 20:00:00.000', NULL, 'general', 'Client\'s name: \nKatherine Mishel Coronel Suarez A# 245456192 Ecuador\nEithan Gael Sanchez Coronel A# 245456239\nAylin Julieth Sanchez Coronel A# 245456221\nDamaris Paulette Ponce Coronel A# 245456241\nCarolayn Ponce Coronel A# 245456247\nClient\'s Address: 331 W 73rd st Los Angeles, CA 90003\nClient Phone: (323) 805-7875\nAOR: Luiza Miller\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\nMode: In Person\n\nType of Hearing: Individual\n\nJudge: Villegas, Veronica S.\n\nBrief\n\n\nE28 Filed\n\n\n\n\nCase Summary:\nGeneral Info.\n\nName: CORONEL SUAREZ, KATHERINE MISHEL\n(F – DOB 10/27/1993) 245-456-192\n\nDerivatives:  245-456-221 PONCE CORONEL, DAMARIS PAULETTE\n245-456-239 PONCE-CORNEL, CAROLAYN\n245-456-241 SANCHEZ-CORONEL, AYLIN JULIETH\n245-456-247 SANCHEZ-CORONEL, EITHAN GAEL\n\nCountry: Ecuador\n\nIJ: Villegas, Veronica S. (West LA)\n\nNTA (11/26/2023) - EWI 11/12/2023\n\nRelief (If not I589):\nClaim – Client´s husband was a police officer and when he made a big arrest, they all began facing death threats and persecution.\n\nHearings:\nM: 10/09/2024:\nM: 06/09/2025:\nIH: 09/11/2026\n\n\nFilings:\n11/01/2024: I-589\n06/06/2025: Written Pleadings, 5 Birth Certificates, Declaration, Country Conditions.  \nWe filed a MTW on 08/06/2026 - Denied  by IJ Villegas because it was too close to the merits hearing\n\nPlease do an oral motion to withdraw all Moaddel from this case\nLack of cooperation\nAttached is the EROP\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAJMgYQ8bnXSo7xGGt7-xvwAfhXVvhj7eS5j00Ce-gV-Og?e=f6A856', 1, '2026-10-07 12:28:14.548', 0, '2026-09-11 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788903403-VmhH1zs2DH.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, NULL, 'normal', 0),
(85, 'Azeez Sobanke/ Hearing', '2026-09-10 13:30:00.000', NULL, 'general', 'Client Name:  Azeez Sobanke\n\nA#214-728-239\nMode: WEBEX\n\nType of Hearing: Initial Master \n\nJudge: \n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCXjMlC5jvUT5l3dh_0PyX4AWt-YDvX4_0m5RJsrox9RGo?e=5cEFpo', 1, '2026-10-07 12:28:14.871', 0, '2026-09-10 14:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788562081-jY79atGFxR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(86, 'Katherine Mishel Coronel Suarez Preparation Call', '2026-09-09 22:00:00.000', NULL, 'general', 'Katherine Mishel Coronel Suarez A# 245456192 Ecuador\nEithan Gael Sanchez Coronel A# 245456239\nAylin Julieth Sanchez Coronel A# 245456221\nDamaris Paulette Ponce Coronel A# 245456241\nCarolayn Ponce Coronel A# 245456247\n\n\nPrep Call. Hearing Sept 11', 1, '2026-10-07 12:28:15.174', 0, '2026-09-09 23:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788904447-g4C9lDOzMm.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(87, 'Zoom Meetin with Nalini', '2026-09-09 20:00:00.000', NULL, 'general', 'Zoom Meeting with Nalini\n\n\nhttps://us06web.zoom.us/j/89355180473?pwd=6gybg32H2XxpmuF3cHPu3Bpvzj7pGa.1', 1, '2026-10-07 12:28:15.469', 0, '2026-09-09 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788904506-Xyrr5SQvcE.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(88, 'Roberto Menjivar/ Call', '2026-09-14 22:00:00.000', NULL, 'general', 'Roberto Menjivar to prep for his upcoming Master hearing on 09/25/26.', 1, '2026-10-07 12:28:15.850', 0, '2026-09-14 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788986675-gL655quzBU.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(89, 'Juana Debora Andres/ Interview- SP', '2026-09-15 17:00:00.000', NULL, 'general', 'Client Name:  Juana Debora Andres\n\nA# 201-921-969\n\nMode: \n\nType of Hearing: USCIS I-589 interview in Tustin CA\n\nJudge: \n\nBrief', 1, '2026-10-07 12:28:16.427', 0, '2026-09-15 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788987659-WKQI8UsEgu.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(90, 'INTERNAL DEADLINE: MCMILLAN DISCOVERY REQUEST TO PARAMOUNT MEADOWS', '2026-09-16 07:00:00.000', NULL, 'general', 'FILE: https://1drv.ms/f/c/ff92913fc2c772e0/IgAMf9HDpi8FS5x2nP65A_poAYnfWUJJ_wXE_mq-nxYS1kc?e=SanntA', 1, '2026-10-07 12:28:16.828', 0, '2026-09-17 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1788373733-uWall5pT9m.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(91, 'Tanios El Howayek PREP', '2026-09-15 23:00:00.000', NULL, 'general', 'April took place and what happened as well as he wants to talk concerning the one year issue. Per your last notes, we should file a one year brief before next hearing but he says he filed the I-589 before the 1 year deadline', 1, '2026-10-07 12:28:17.248', 0, '2026-09-16 00:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1789071926-pl1AqrbofO.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(92, 'Tanios El Howayek/Call', '2026-09-15 11:00:00.000', NULL, 'general', 'wants to know if the hearing in April took place and what happened as well as he wants to talk concerning the one year issue. Per your last notes, we should file a one year brief before next hearing but he says he filed the I-589 before the 1 year deadline', 1, '2026-10-07 12:28:17.686', 0, '2026-09-15 11:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1789073117-BvNoTyIXh9.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(93, 'YONG, Jianwen/ Hearing- OT', '2026-09-16 15:30:00.000', NULL, 'general', 'Client Name:   YONG, Jianwen A# 245-882-120\nA# 245-881-748 – WANG, MEIYUN, Derivative Respondent / Spouse\n\n\n\nMode:  In Person\nType of Hearing:  Individual Hearing\nJudge:  Everett, Timothy R.\n\n\nBrief\n\n\n\nRespondent Information: 1. Entry: Respondents entered the United States without inspection on or about March 7, 2024, at or near San Ysidro, California. \n\n\n2. Asylum Claim: Respondents’ claim is primarily based on WANG, Meiyun’s past religious persecution in China due to Christianity and participation in unsanctioned house church activities, as well as her fear of future persecution if returned to China. \n3. Important Note: Although YONG, Jianwen is listed first in the Court’s records, the Court confirmed that this is based on A-number order. \n\n\nThis case is primarily based on WANG, Meiyun’s claim, and WANG, Meiyun will be the main testifying respondent at the Individual Hearing. \nWitness Information: 1. John Szuping Lee, a minister of Glendora Mandarin Baptist Church, is expected to testify regarding Respondents’ religious activities in the United States. Estimated testimony time is approximately 10 minutes. \n\n\nLanguage: Mandarin Chinese. \n\n\nCase Filing Status: \n1. Tab B - Amended Form I-589 \n2. Tab C - Supporting Evidence \n3. Tab D - Personal Statement \n4. Tab E - Witness List \n5. Memorandum of Law \n6. CLP Brief \n7. Supplemental CLP Brief \n8. I-589 Annual Asylum Fee Receipt \n\n\nHearing Notes: 1. This matter is fully ready to proceed with the Individual Hearing on the merits. All supporting evidence has been filed, The respondents have also participated in multiple hearing preparation sessions. Respondent Information: Entry: Respondents entered the United States without\n\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgDltEnk2stdQo5XUTnNcwGZAapv4vMpVZvoDXYZII59nho?e=sJEYtw', 1, '2026-10-07 12:28:18.230', 0, '2026-09-16 19:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1789495104-50mCLkTNL1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300 N. LOS ANGELES ST. RM 4330 LOS ANGELES, CA 90012', NULL, NULL, NULL, NULL, 'normal', 0),
(94, 'Manuel de Jesus Alfaro del Cid/ HEARING- FP', '2026-09-16 15:00:00.000', NULL, 'general', 'Client Name:   Manuel de Jesus Alfaro del Cid\n\n\nA# 070-916-906\n\n\nMode:  Webex\n\n\nType of Hearing:  Master\n\n\nJudge:  Diana Callaghan\n\n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQCpKr49ZXeOT78yfiCvjmZeAdmeeLKbt6J9bsCY4PD7334?e=qyidGw', 1, '2026-10-07 12:28:18.636', 0, '2026-09-16 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1789496132-Na1pr0OygG.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(95, 'Admin DAY', '2026-09-17 07:00:00.000', NULL, 'general', 'Audit all deadlines', 1, '2026-10-07 12:28:18.974', 0, '2026-09-18 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1789496546-xOSHk4hIA1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(96, 'Mourad Mandouri/ Hearing- SP', '2026-09-22 12:30:00.000', NULL, 'general', 'Client Name:  Mourad Mandouri\n\nA# 226000732\n\nMode: Webex\n\nType of Hearing: Master Hearing\n\nJudge: Maiellano, Gioia\n\nBrief:\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAbZ7WRrkevRY8SqG7yj1kdAVTC4I5n8BtkHDJgesGJ42A?e=Am2FAi', 1, '2026-10-07 12:28:19.261', 0, '2026-09-22 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1789584976-0u7utfL3sl.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(97, 'Israel Granados/ Hearing- SP', '2026-09-23 15:30:00.000', NULL, 'general', 'Client Name:  Israel Granados\n\nA# 236-007-766 \n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: Depowell\n\nBrief:\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAjdA4dsavKQqSHa79oCSqKAXvEKbCcE4y620Ox-EbiQY4?e=j5eq0l', 1, '2026-10-07 12:28:19.548', 0, '2026-09-23 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1789748225-ltKZP6e5FT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(98, 'Mirza Nicole Reyes- Hearing/ SP', '2026-09-23 16:00:00.000', NULL, 'general', 'Client Name:  Mirza Nicole Maltez Reyes\n\nA#: 246339016 \n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: Desai, Jankhana\n\nBrief\n\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCc1LEF3_L5TIy1GpLTbDfeAZG3aoveMqzpChnGklGbc0M?e=tpTEdb', 1, '2026-10-07 12:28:19.844', 0, '2026-09-23 17:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790095556-VBEMJwKNAI.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(99, 'KUMAR, AMIT - Hearing/ OT', '2026-09-23 16:00:00.000', NULL, 'general', 'Client Name:  KUMAR, AMIT\n\nA#246558204\n\nMode: In Person\n\nType of Hearing: Individual \n\nJudge: Malvin, Daniel H.\n\nBrief: Check ECAS for filings.\n\nE28 FILED\n\n\nDOCS: https://1drv.ms/f/c/b5f2565908cc6a7f/IgBo8gG-mZVGRZ9WjelS8-XkAXR_kba-_JFLSn6Bw-Tn-xE?e=GIIyWi', 1, '2026-10-07 12:28:20.160', 0, '2026-09-23 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790095589-bvZJ3UWfMv.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, NULL, 'normal', 0),
(100, 'Ruben Merino Barajas- Hearing/ Sp', '2026-09-24 15:30:00.000', NULL, 'general', 'Client Name:  Ruben Merino Barajas\n\nA# 077411783\n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: \n\nBrief', 1, '2026-10-07 12:28:20.458', 0, '2026-09-24 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790096781-owOU7XcWBZ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(101, 'Roberto Jeovany Menjivar Orellana/ Hearing SP', '2026-09-25 20:00:00.000', NULL, 'general', 'Client Name:  Roberto Jeovany Menjivar Orellana\n\nA#079375818\n\nMode: \n\nType of Hearing: \n\nJudge: \n\nBrief', 1, '2026-10-07 12:28:20.758', 0, '2026-09-25 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790098012-OhLEl89UcQ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(102, 'Griselda Roxana Quino Equite/ Hearing- MD', '2026-09-28 19:00:00.000', NULL, 'general', 'Client\'s name:\nGriselda Roxana Quino Equite\nClient\'s Address: 2745 S Fremont Ave Apt 4 Alhambra, CA 91803\nClient Phone: 213-706-6538\nAOR:\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\nUSCIS Asylum Interview Information:\n\nAddress:\n14101 Myford Rd, Tustin, CA 92780\n\nDate: Monday, Sept 28, 2026\nTime: 12:00 PM\n\n\nCase Notes:\nThe client is a Guatemalan national who entered the U.S. on March 3, 2021. During her journey, she was held against her will by smugglers for approximately 15 days, during which they attempted to coerce her into participating in criminal activities, such as drug transportation.\nCurrent Status: She previously filed Form I-589, and her immigration court case was dismissed on June 9, 2022.\nAn asylum interview is scheduled for September 28 at 12:00 p.m. in Tustin, California.', 1, '2026-10-07 12:28:21.049', 0, '2026-09-28 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790099912-ka8INbiQla.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(103, 'Brandon Eliseo Artiga Rivas/ Interview Prep', '2026-09-24 16:30:00.000', NULL, 'general', '+1 (424) 319 4627\nInterview Prep\nInterview Date: 09/25 - 12:15pm', 1, '2026-10-07 12:28:21.346', 0, '2026-09-24 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790098149-FHld9VvPJB.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(104, 'Itay Adam/ Hearing- SP', '2026-09-25 15:30:00.000', NULL, 'general', 'Client Name:  Itay Adam\n\nA# 254-059-766\n\nMode: In Person\n\nType of Hearing: Master\n\nJudge: McFadden, Anita\n\nBrief:\n\n\nDocs https://1drv.ms/f/c/b5f2565908cc6a7f/IgALA0hXnCBcSpr3YhKIOOKIAVoB-ybTjvZliRglYcV2YlM?e=vLNdxQ', 1, '2026-10-07 12:28:21.670', 0, '2026-09-25 19:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790099619-ieZBymdWdD.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, NULL, 'normal', 0),
(105, 'Brandon Eliseo/ Hearing Interview- SP', '2026-09-25 19:00:00.000', NULL, 'general', 'Client Name:  Brandon Eliseo\n\nA# 212908476\n\nMode: in Person\n\nType of Hearing: Asylum Interview\n\nJudge: \n\nBrief', 1, '2026-10-07 12:28:21.969', 0, '2026-09-25 20:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790099555-I0tx34V6ze.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '14101 Myford Rd, Tustin CA 92780', NULL, NULL, NULL, NULL, 'normal', 0),
(106, 'Griselda Roxana Quino Equite / Interview Prep', '2026-09-25 23:00:00.000', NULL, 'general', 'Griselda Roxana Quino Equite\n\n\n213-706-6538', 1, '2026-10-07 12:28:22.304', 0, '2026-09-26 23:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790266885-wZxcdtnCEz.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(107, 'RUTH BEATRIZ CORTES MONROY/ Hearing- SP', '2026-10-01 20:00:00.000', NULL, 'general', 'Client Name:  RUTH BEATRIZ CORTES MONROY\n\nA# 205059248\n\nMode: In Person\n\nType of Hearing: MASTER HEARING\n\n\nJudge: \n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQCM1XioJ7eUTKvglQ6rGnZkAYEVWE52lPuIG1nvc73toI0?e=NodlVz', 1, '2026-10-07 12:28:22.582', 0, '2026-10-01 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790799095-CzfQLPl0jR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, NULL, 'normal', 0),
(108, 'Jennifer Carranza/ ICE Checkin- SP', '2026-10-01 15:00:00.000', NULL, 'general', 'ICE Checkin in 300N Los Angeles', 1, '2026-10-07 12:28:22.872', 0, '2026-10-01 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790799427-faStY5xVgT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300N Los Angeles', NULL, NULL, NULL, NULL, 'normal', 0),
(109, 'Timor Hotak/ Hearing- SP', '2026-10-02 16:00:00.000', NULL, 'general', 'Client Name:  Timor Hotak\n\nA# 249-125-114\n\nMode: in Person \n\nType of Hearing: - Individual On 2026-09-29 at 8:30am\n\nJudge: \n\nBrief\n\n\n\nE28 Filed\n\n\nDocs:https://1drv.ms/b/c/b5f2565908cc6a7f/IQDwB-jPR_KsSIY_5CLclOnBAS7B76Y2gdn__yWEkld8vMQ?e=AZz8ew', 1, '2026-10-07 12:28:23.171', 0, '2026-10-02 20:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790800709-7HTQKQxvCW.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'SANTA ANA', NULL, NULL, NULL, NULL, 'normal', 0);
INSERT INTO `calendar_events` (`id`, `title`, `event_date`, `matter_id`, `type`, `description`, `created_by`, `created_at`, `court_related`, `end_date`, `event_status`, `reminder_date`, `reminder_sent`, `titan_event_id`, `appearance_type`, `court_name`, `court_room`, `is_court_event`, `judge_name`, `reminder_sent_1d`, `reminder_sent_3d`, `reminder_sent_7d`, `reminder_sent_same_day`, `create_task`, `activity_id`, `attachments`, `busy_status`, `categories`, `is_all_day`, `location`, `outlook_event_id`, `outlook_series_id`, `recurrence_rule`, `timezone`, `importance`, `is_online_meeting`) VALUES
(110, 'Juan Manuel Avila/ Hearing- SP', '2026-10-02 20:00:00.000', NULL, 'general', 'Client Name:  Juan Manuel Avila\n\nA# 205319482\n\nMode: In person\n\nType of Hearing:Individual On 2026-06-08 at 8:30 AM in Santa Ana\n\nJudge: Simmons, Gregory L.\n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQAZUgY8L4BVTLM7p-sGmXzTAQQ_1cQAv1p9fePcc1UMWqw?e=nefEFr', 1, '2026-10-07 12:28:23.454', 0, '2026-10-02 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790800050-qouQ1vUhDq.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Santa Ana', NULL, NULL, NULL, NULL, 'normal', 0),
(111, 'Itay Adam/ Hearing- SP', '2026-10-09 20:00:00.000', NULL, 'general', 'Client Name:  Itay Adam\n\nA# 254059766\n\nMode: In Person\n\nType of Hearing: Individual\n\nJudge: \n\nBrief\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQC8Axy7_sn6TYh3CI00MatKAZiHDXV1Kb4S99VPO-51hzk?e=Br9Lc4', 1, '2026-10-07 12:28:23.763', 0, '2026-10-09 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790801975-UCqn2by1NB.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(112, 'BRIGHT CARMELO AMAIBI/Hearing- SP', '2026-10-15 15:30:00.000', NULL, 'general', 'Client Name:  BRIGHT CARMELO AMAIBI\n\nA# 215857816\n\nMode: Webex\n\nType of Hearing: West LA Court - Master On 2026-10-15 at 8:30 AM In Person for Respondent/Web-Ex for Counsel in West LA Court\n\nJudge: \n\nBrief', 1, '2026-10-07 12:28:24.093', 0, '2026-10-15 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790802294-YG8jzWHK3r.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(114, 'Florinda Toc Ajtun/ Hearing- SP', '2026-10-20 15:30:00.000', NULL, 'general', 'Client Name:  Florinda Toc Ajtun\n\nA#\n\nMode: Webx\n\nType of Hearing: Master\n\nJudge: \n\nBrief', 1, '2026-10-07 12:28:24.827', 0, '2026-10-20 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790802828-4BYGJfcgoQ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(115, 'GURPREET SINGH/Hearing- OT', '2026-10-07 16:30:00.000', NULL, 'general', 'Client Name:  GURPREET SINGH\n\nA# 220-725-025\n\nMode: In person\n\nType of Hearing: Individual\n\nJudge:  Diana Callaghan\n\nBrief\n\n\nE28 FILED\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgC100VjYw8ARpPrQqe6_XKMAbp2OPgjqJn2nklGrDPG-Zg?e=0lmuew', 1, '2026-10-07 12:28:25.115', 0, '2026-10-07 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791232745-hvgwgKDMfC.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, NULL, 'normal', 0),
(116, 'Ricardo Esteban Pacora Alcantara/ Hearing- MD', '2026-10-09 15:00:00.000', NULL, 'general', 'Client Name:  Ricardo Esteban Pacora Alcantara\n\nA#  241885876\n\nMode:  In Person\n\nType of Hearing: Individual\n\nJudge: Riley, Kevin W.\n\nBrief\n\n\nClient Phone: (661) 655-4231\n\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\n\nCOURT INFORMATION:\nYour upcoming Individual hearing is in person on October 9, 2026 at 8:00 AM.\nJudge\nRiley, Kevin W.\nCourt Address\n6230 VAN NUYS BLVD, STE 300\nVAN NUYS, CA 91401\n\n\nCase Summary:\nWhere are we in this case?\nThis is an individual hearing set for October 09, 2026 at 8:00 AM before IJ Riley at the Van Nuys Immigration Court. Client and attorney must appear in person.\n\nWhat have we done on this case?\nI-589 (09/21/2023)\nEvidence (PP - bio page; Asylum Declaration; biometrics request)\nEvidence (CC x 1)\nEvidence 03 (Complete PP)\nEvidence 04 (Police Report)\nEvidence 05 (updated CC)\nFee Receipt\nPSG Brief\n\n\nWhat is the strategy in case?\nClient is a native of Peru. Client entered on 09/08/2022. I-589 was timely filed.\n\nAt the Hearing:\nConduct the full mertis\n\nForms of Relief:\nI-589\n\n\n\nE28 FILED: https://1drv.ms/b/c/b5f2565908cc6a7f/IQA1XGI7eoErT6dqwZ2Fd4mIAYc6Oo26Nq9iIrJb2qbfLm4?e=vhjZfV\n\n\nDocs: https://drive.google.com/file/d/1roRq81eZ-cp3frd9IgMn4o2EZsyGWoZ1/view', 1, '2026-10-07 12:28:25.483', 0, '2026-10-09 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791234625-2o4mh0tuJl.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 'normal', 0),
(117, 'Jose Elias Espinoza/ Hearing- SP', '2026-10-07 20:00:00.000', NULL, 'general', 'Client Name:  Jose Elias Espinoza\n\nA# 085453608\n\nMode: Webex\n\nType of Hearing: Master Hearing\n\nJudge: Sameit, Mark\n\nBrief\n\n\nE28 Filed\n\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQDixMATcWFtS4uc6OqoKssmAZZbeCsYgeADhMmJ9SE606I?e=Vo300O', 1, '2026-10-07 12:28:25.832', 0, '2026-10-07 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1790801042-G3Q6T5XAP4.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '7488 CALZADA DE LA FUENTE SAN DIEGO, CA 92154', NULL, NULL, NULL, NULL, 'normal', 0),
(118, 'Alvaro Amador-Diaz / Hearing- MD', '2026-10-13 16:00:00.000', NULL, 'general', 'Client\'s name:\nAlvaro Amador-Diaz A#-241701202 Nicaragua\nClient\'s Address: 400 W. 102nd St Los Angeles, CA 90003\nClient Phone: 323-910-8499\nAOR: Luiza Miller\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\n\nCOURT INFORMATION:\nYour upcoming Individual hearing is in person on October 13, 2026 at 9:00 AM.\nJudge\nVillegas, Veronica S.\nCourt Address\n5245 PACIFIC CONCOURSE DR #100\nLOS ANGELES, CA 90045\n\n\nCase Summary:\nINITIAL ICH\n10/13/2026 09:00 AM - 10:00 AM\nINDIVIDUAL HEARING\nVillegas, Veronica S.\n\nCASE PLAN: Nicaragua, doe 07/2022, i589 timely filed, fee, photos of injury , full passport, 2022 cc, declaration, witness letters, gmc , cal doj filed\n\nwhat\'s needed- reached out to team 09/29/26 for latest cc. nexus brief to be filed by 09/29\n\nAttached is the EROP', 1, '2026-10-07 12:28:26.170', 0, '2026-10-13 17:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791320113-htj1WwT1pT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '400 W. 102nd St Los Angeles, CA 90003', NULL, NULL, NULL, NULL, 'normal', 0),
(123, 'INTERNAL DEADLINE: MCMILLAN DEFENDANT\'S DISC. REQUEST', '2026-10-30 07:00:00.000', NULL, 'general', 'Serve: October 5, 2026\nAsking Party: Links\n\n\nLink: https://1drv.ms/f/c/ff92913fc2c772e0/IgB0RpPVs53iRLqwgMvUKvJ4Adm5Zydm4enWBh-X-V92Fvc?e=xK4jId', 1, '2026-10-08 09:25:14.014', 0, '2026-10-31 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791388904-q674vn7guj.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(124, 'DEADLINE: MCMILLAN DEFEDANT\'S DISC REQUEST {LINK}', '2026-11-05 08:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:14.041', 0, '2026-11-06 08:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791388988-iBqYbtHsmE.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(125, 'Send invoice for Del Law by 6:00PM', '2026-11-23 16:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM  - Payment Due 11/27/26', 1, '2026-10-08 09:25:32.281', 0, '2026-11-23 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-nkp6CeK8GG.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(126, 'Send invoice for Del Law by 6:00PM', '2026-09-28 15:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM - Payment Date 10/02/26', 1, '2026-10-08 09:25:32.287', 0, '2026-09-28 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-p6hIqlWacP.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(131, 'PLAINTIFF DEADLINE: SESAY\'S RETALIATORY LETTER', '2026-07-25 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.304', 0, '2026-07-26 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784661882-RkMHjhMKbr.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(133, 'Send invoice for Del Law by 6:00PM', '2027-01-04 16:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM  - Payment due 1/08/26', 1, '2026-10-08 09:25:32.311', 0, '2027-01-04 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783150439-kyQe8blt3V.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(134, 'REMINDER: COMPLAINT AGAINST TOTO (Presuit Notice Expired 7/5)', '2026-08-05 07:00:00.000', NULL, 'general', '*\nRevisit Kallay notes\n  *\nLook at the injuries\n\nCause of Action\n\n  1.\nNegligence (Colllision)\n  2.\nNegligent Entrustment Against the Owner of the Vehicle', 1, '2026-10-08 09:25:32.314', 0, '2026-08-06 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783709243-fKrixv4GdD.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(136, 'Send Invoice for Del Law by 6:00PM', '2026-08-17 15:00:00.000', NULL, 'general', 'Send Invoice for Del\'s Law by 6:00PM - 08/21/26', 1, '2026-10-08 09:25:32.322', 0, '2026-08-18 01:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-Lw3Dc8OEW6.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(138, 'DEADLINE: MCMILLAN - FILE MOTION TO STRIKE', '2026-07-31 15:00:00.000', NULL, 'general', 'Note:\n\n  *   Lewis Beaubois, Ryan Reid, and Peter\n     *\nWe will file an Answer to the Complaint.\n     *\nMotion to Strike portions of their Answer because certain allegations, defenses, or requests for relief were improper.\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9367932529531?p=JHiIKzSb4POv7yFwYi>\nMeeting ID: 936 793 252 953 1\nPasscode: Nb9M2u\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9367932529531/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.329', 0, '2026-07-31 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783439972-jOCYbu0sPC.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(141, 'Send Invoice for Del Law by 6:00PM', '2026-08-03 15:00:00.000', NULL, 'general', 'Send Invoice for Del\'s Law by 6:00PM - Payment due 08/07/26\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9396751755844?p=pk00rNEss1BurhJNsX>\nMeeting ID: 939 675 175 584 4\nPasscode: SN2yE7\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9396751755844/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.339', 0, '2026-08-04 01:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-vmGZ1ivNOt.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(142, 'HARD DEADLINE: PLAINTIFF\'S RESPONSE TO DISCOVERY', '2026-07-29 16:30:00.000', NULL, 'general', 'MCMILLAN', 1, '2026-10-08 09:25:32.342', 0, '2026-07-29 17:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783560114-qpfM2ECZjK.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(144, 'LESTER - TRAFIFIC HEARING', '2026-09-15 20:30:00.000', NULL, 'general', '[X]\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9379649386994?p=M7grt70WMa7JirJEcx>\nMeeting ID: 937 964 938 699 4\nPasscode: yq6sJ9\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9379649386994/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.349', 0, '2026-09-15 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1782144949-1jFulZze1n.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting; Santa Ana', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(145, 'DEADLINE: PLAINTIFF\'S RESPONSE TO DISCOVERY', '2026-08-01 07:00:00.000', NULL, 'general', 'This is our hard deadline.\n\n[X]', 1, '2026-10-08 09:25:32.352', 0, '2026-08-02 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783363024-TSPnO8yPmP.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(151, 'DEADLLINE: DARAMY JURY FEE', '2026-09-01 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.373', 0, '2026-09-02 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783469752-TKRDbRUlPd.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(157, 'Send Invoice for Del Law', '2026-08-31 15:00:00.000', NULL, 'general', 'Send Invoice for Del Law - Payment date 09/04/26', 1, '2026-10-08 09:25:32.395', 0, '2026-08-31 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-mEUflNtVP9.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(159, 'Send invoice for Del Law by 6:00PM', '2026-10-26 15:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM - Payment Due 10/30/26', 1, '2026-10-08 09:25:32.402', 0, '2026-10-26 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-qW8HZuH418.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(160, 'MCMILLAN HEARING: Motion to Set Aside/ Vacate the Default (Waimea and Meadow Creek)', '2026-08-19 15:30:00.000', NULL, 'general', '[X]', 1, '2026-10-08 09:25:32.405', 0, '2026-08-19 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783439972-1jf1G91Tmh.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Compton Blvd', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(161, 'APPEARANCE: SMALL CLAIMS', '2026-07-24 15:30:00.000', NULL, 'general', 'Self-Represented Appearance for small claims at Bank of America\nInglewood Court Department A', 1, '2026-10-08 09:25:32.409', 0, '2026-07-24 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783529596-Kld0DRWRFT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Inglewood Court Department A', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(165, 'Send invoice for Del Law by 6:00PM', '2026-11-09 16:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM  - Payment due 11/13/2026', 1, '2026-10-08 09:25:32.423', 0, '2026-11-09 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-k3uxKB0AZz.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(166, 'OLIVIA INTERVIEW IN IMMIGRATION COURT (NO DETAILS YET)', '2026-07-30 15:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.426', 0, '2026-07-30 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783394215-oAddLu7jda.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(167, 'Send invoice for Del Law by 6:00PM', '2026-12-21 16:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM - Payment due 12/25/26', 1, '2026-10-08 09:25:32.429', 0, '2026-12-21 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1782039396-K2CxaVnn87.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(168, 'Send invoice for Del Law by 6:00PM', '2026-10-12 15:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM - Payment due 9/18/26', 1, '2026-10-08 09:25:32.433', 0, '2026-10-12 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-eRJW0Cmi0t.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(169, 'FILE: FORBRIGHT MOTION TO STRIKE', '2026-07-24 07:00:00.000', NULL, 'general', '*\nWe did not intend to remove the default without the records from CMS\n  *\nWe need to know what their relationship with Waimea', 1, '2026-10-08 09:25:32.436', 0, '2026-07-25 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784570427-O9XRO8Pq42.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(170, 'Send invoice for Del Law by 6:00PM', '2026-12-07 16:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM - Payment Due 12/11/26', 1, '2026-10-08 09:25:32.440', 0, '2026-12-07 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780828953-u9K2mqpBvo.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(174, 'Lester I Traffic Hearing', '2026-09-16 20:30:00.000', NULL, 'general', 'Ticket Number:\nRR94961\n\nName: NEKISHIA LATAUNYA LESTER\n\nFiling Court: Metropolitan Courthouse\n1945 South Hill Street, Los Angeles, CA\n90007\n(213)742-1884\n\nViolation Date:5/26/2025\n\nHearing Information:\n\nMetropolitan Courthouse\n1945 South Hill Street, Los Angeles, CA\n90007\n(213)742-1884\n\n\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9344735594206?p=Xq8vQgRRugmael8hTs>\nMeeting ID: 934 473 559 420 6\nPasscode: 47Ra3w\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9344735594206/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.454', 0, '2026-09-16 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-8F2OF7AGUX.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting; S. Hill St., Los Angeles, CA 90000', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(175, 'JUST 4 U', '2026-08-01 05:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.457', 0, '2026-08-01 09:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785525766-0v3UDqe4Bs.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '117 Winston St, Los Angeles, CA 90013', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(176, 'REMINDERS: DE LA CRUZ PREP BEFORE JURY TRIAL', '2026-08-03 07:00:00.000', NULL, 'general', '*\nAll parties must comply with the Sixth Amended Standing Order (issued March 3, 2026)\n  *\nParties must meet and confer to exchange all trial evidence, trial documents, and witness identities no later than 5:00 p.m.\n  *\nElectronic Filing of Trial Documents no later than August 6', 1, '2026-10-08 09:25:32.461', 0, '2026-08-04 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784677717-ew6oq3q3Xv.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(177, 'ADMIN DAY', '2026-07-28 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.465', 0, '2026-07-29 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785188116-MsI2e3QlVI.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(178, 'HERNANDEZ MONTES HEARING - IN PERSON', '2026-07-24 20:00:00.000', NULL, 'general', 'Client\'s name:\nCARLOS ALAN HERNANDEZ MONTES A#244-649-440\nClient\'s Address: 1108 west 109 st los angeles, CA 90044\nClient Phone: (310) 340-8534\nAOR: Luiza Miller\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\nE28: FILED\n\n\nCOURT INFORMATION:\nYour upcoming Master hearing is in person on July 24, 2026 at 1:00 PM.\nJudge\nMalvin, Daniel H.\nCourt Address\n5245 PACIFIC CONCOURSE DR #100\nLOS ANGELES, CA 90045\n\nInstructions:\n\n\nWhere are we in this case?\nJul 24, 2026\n1:00 P.M. PT\n5245 PACIFIC CONCOURSE DR #100\n2ND FLOOR, COURTROOM 6, LOS ANGELES, CA 90045\nIn Person\n244-649-440 HERNANDEZ MONTES, CARLOS\n\nWhat have we done in this case?\nFilings:\n02//21/2025 COV granted\n02/21/25 e 33\n12/5/2025 MTW\n01/29/2026 MTW denied, missing respondent\'s physical address\n04/17/2026 MTW Denie, may be renewed at the hearing.\n\nAt the hearing:\nStrategy: Withdrawal\nLack of cooperation and communication.\n\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9388509796716?p=gXlY4jEny973HQ1UsE>\nMeeting ID: 938 850 979 671 6\nPasscode: LZ7Dj6\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9388509796716/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.468', 0, '2026-07-24 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784767654-uxGgYatXoK.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(179, 'SINGH - INDIVIDUAL HEARING (IN PERSON)', '2026-07-23 15:30:00.000', NULL, 'general', 'Method of Appearance: In-Person\nCourt: Santa Ana, IJ Judge McFadden, Anita\nTime: 8:30 AM\n\nRelief: I-589\nName: SINGH, KAMAL\nA-Number: 226-103-816\nRespondent Address: 450 N. Armando St<https://www.google.com/maps/search/450+N.+Armando+St?entry=gmail&source=g>, C53, Anaheim, CA 92806\nE28: FILED\n\nGoogle Drive folder for case file:\nhttps://drive.google.com/drive/folders/1FSQIhS9LbaCOsUT-odNU2vRC8KO7zsIa?usp=sharing\n\n\n\nAttachment: Questions and Closing Statement Example frm. Olympia\n\nAppearing for:\n\nSethi Law Group\nIn association with US Legal Group, APC.\n                                                                    BRANCH OFFICE:\n625 N Main Street                                       16204 Pioneer Blvd<https://www.google.com/maps/search/16204+Pioneer+Blvd?entry=gmail&source=g>.\nOrange, CA 92868                                       Norwalk, CA 90650\nTel: 714-921-5226                                        Tel: 562-864-1909', 1, '2026-10-08 09:25:32.472', 0, '2026-07-23 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784753183-qNOKgG795R.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(180, 'DE LA CRUZ: PAYMENT OF MONETARY SANCTIONS', '2026-08-14 07:00:00.000', NULL, 'general', 'Payment of $1,860.00 in sanctions to the Plaintiff within 30 days of the Plaintiff giving notice of the ruling.\n\n\n  *\nProof of Service shows the Notice of Ruling was served on July 15, 2026, this payment is due by August 14, 2026', 1, '2026-10-08 09:25:32.476', 0, '2026-08-15 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784677717-5eBwz6R0IQ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(181, 'XU HEARING - IN PERSON', '2026-07-27 17:00:00.000', NULL, 'general', 'Appearance for Olympia\n\nName: HUIJUN XU\nA#: A245-763-691\nAddress: Ghasri, Iman\nJudge: Ghasri, Iman\nE28: FIled', 1, '2026-10-08 09:25:32.480', 0, '2026-07-27 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785188116-dvqMAMBwam.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(182, 'LUX - WEBX HEARING', '2026-08-05 18:00:00.000', NULL, 'general', 'Appearance for SP - Dallas Court 1:00PM ​​[https://res.public.onecdn.static.microsoft/assets/fluentui-resources/1.1.0/app-min/assets/item-types/24/pdf.png]Jose Manuel Gomez Lux - TRIAL NOTEBOOK.pdf<https://1drv.ms/b/c/9769FE3AAB807E05/IQCMAAKy5Rs0QLbyEpenhxNkAQcZmOMHyH_NcN-TNep1XAE>​​\n\nClient Name: Jose Manuel Gomez Lux\nA#246-899-089\nAddress: 434 6th St Apt Burbank CA, 91501, USA\nMode: Webx  - https://eoir.webex.com/meet/IJ.Celis\nType of Hearing: INDIVIDUAL HEARING\nJudge: Celis, Martin\nE28: FILED\n\n\n\nBrief/Summary:\nHearing recording: 11 min 1. IJ granted time to determine if CL is pursuing SIJS. We did not pursue SIJS because client went back to live with his mother. 2. IJ instructed to file a relief but did not gave a deadline. Set up for another master that did not take place. Hearing was on 02/14/2025 and we filed I589 in 05/07/2025 3. Client currently lives in California, we filed a Motion to Change Venue, but if it does not get granted we need to prepare for merits. 4. Appointment scheduled with client for July 29, 2026. The purpose is to take declaration and file it to the court with a motion to change venue.', 1, '2026-10-08 09:25:32.483', 0, '2026-08-05 18:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785887233-f1rreO6Mxy.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1100 COMMERCE ST., SUITE 1060 DALLAS, TX 75242', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(183, 'Send invoice for Del Law by 6:00PM', '2026-09-14 15:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM - Payment date 09/18/26\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9365654550629?p=dbAHQwXoIydul7iOoj>\nMeeting ID: 936 565 455 062 9\nPasscode: ST7Ap2\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9365654550629/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.487', 0, '2026-09-14 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780425689-1M7bfSOUXy.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(185, 'COURT DAY DEADLINE: SESAY ANSWER', '2026-08-14 15:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.493', 0, '2026-08-14 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785872235-PtXZo17vri.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(186, 'HARD DEADLINE: WILSON EMPLOYEE APPEAL', '2026-08-13 07:00:00.000', NULL, 'general', 'Employee Appeal (file now, deadline August 13):\nEmployee Appeal Forms are available from the Appeals Board or from a district office of the Division.\n\nFile with:\nOccupational Safety and Health Appeals Board\n2520 Venture Oaks Way, Suite 300\nSacramento, CA 95833\nPhone: (916) 274-5751\nOnline: https://www.dir.ca.gov/oshab/', 1, '2026-10-08 09:25:32.497', 0, '2026-08-14 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784917351-pFlDfZ9kXt.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(187, 'FILE RE MCMILLAN: OPPOSITION TO DEMURER LINKS AND TOBY', '2026-08-25 07:00:00.000', NULL, 'general', '________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9310826544173?p=IEwMyqIsOqmdh5fglu>\nMeeting ID: 931 082 654 417 3\nPasscode: Un2zU2\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9310826544173/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.500', 0, '2026-08-26 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785173643-Ioto7Zzn9v.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(188, 'HEARING: ALIYAH WILSON', '2026-09-03 16:30:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.503', 0, '2026-09-04 01:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785540262-GXEgAbItPt.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(190, 'INTERNAL DEADLINE: WILSON\'S EMPLOYEE APPEAL', '2026-08-07 07:00:00.000', NULL, 'general', 'Employee Appeal (file now, deadline August 13):\nEmployee Appeal Forms are available from the Appeals Board or from a district office of the Division.\nFile with:\nOccupational Safety and Health Appeals Board\n2520 Venture Oaks Way, Suite 300\nSacramento, CA 95833\nPhone: (916) 274-5751\nOnline: https://www.dir.ca.gov/oshab/', 1, '2026-10-08 09:25:32.510', 0, '2026-08-08 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784917351-tm9iT4V7sa.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(191, 'DE LA CRUZ: TRIAL', '2026-08-10 15:30:00.000', NULL, 'general', '*   Trial Date: The Jury Trial is scheduled for August 10, 2026, at 8:30 a.m. in Department 632 at the Stanley Mosk Courthouse.\n  *   Joint Trial Binder and Exhibits: A physical copy of the Joint Trial Binder and separately tabbed/marked exhibits must be provided to the Court on the trial date, August 10, 2026', 1, '2026-10-08 09:25:32.514', 0, '2026-08-10 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784677717-Vu81XW0tnj.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Stanley Mosk Courthouse', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(192, 'HARD/COURT DEADLINE: DE LA CRUZ ELECTRONIC FILING OF TRIAL DOCUMENTS', '2026-08-06 15:00:00.000', NULL, 'general', 'Electronic Filing of Trial Documents: All trial documents must be filed electronically no later than 5:00 p.m. on August 6, 2026', 1, '2026-10-08 09:25:32.517', 0, '2026-08-06 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784677717-bKxpnk8Px5.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(193, 'SINGH - IN PERSON HEARING', '2026-08-03 15:30:00.000', NULL, 'general', 'NAME: SINGH, SUKHWINDER  243-092-083\nADDRESS: 16700 MARYGOLD AVE APT 67 FONTANA, CA, 92335\nJUDGE: INDIVIDUAL HEARING\nHuang, Jonathan\n\n\nFiles: https://drive.google.com/file/d/12rT_Ow66TF4q1lo-oRZ8Bt0-6GyyzUEm/view', 1, '2026-10-08 09:25:32.521', 0, '2026-08-03 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785766216-YwgkapFFQU.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(194, 'EXPIRATION: SESAY\'S MEDIATION DEMAND PACKAGE', '2026-08-15 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.524', 0, '2026-08-16 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784917351-oZEerXT697.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(195, 'REMINDER: Call Westminster Traffic Court - Nara', '2026-10-01 15:00:00.000', NULL, 'general', 'Contact court regarding Nara and request an additional two-month extension', 1, '2026-10-08 09:25:32.527', 0, '2026-10-01 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1787613517-OsYLURmWWv.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(196, 'DEFENDANT\'S DEADLINE: Shiela Jones Disccovery', '2026-07-23 15:00:00.000', NULL, 'general', '[cid:7418ab61-8da6-40d6-ab6e-6976ae3d13e2]', 1, '2026-10-08 09:25:32.531', 0, '2026-07-23 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783013732-C09HxUDXdB.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(197, 'PLAINTIFF DEADLINE 7.25.26: SESAY\'S RETALIATORY LETTER', '2026-07-27 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.534', 0, '2026-07-28 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785127929-1KI8vRIqsW.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(198, 'DOMINGUEZ - ICE CHECK IN', '2026-08-03 20:00:00.000', NULL, 'general', 'Client\'s name:\nMaricela  Rodriguez Dominguez 209162005\nKimberly M Moran Rodriguez  209162006\nClient\'s Address: 11941 Hayford St Norwalk, 90650\nClient Phone: 5627384930\nAOR: Luiza Miller\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\nICE Check IN:\nAddress: 300 N Los Angeles St, Los Angeles, CA 90012 - Room 7621 - 7th floor\nMonday. 08/03/2026 @ 1:00 PM\n\n\n\nCase Summary:\nMaricela Elizabeth Rodriguez Dominguez originally came to the United States in 2016 with her then-9-year-old daughter to seek asylum, fleeing threats and extortion in her home country of El Salvador\nDuring their journey, they were intercepted by armed \"coyotes\" who attempted to take Maricela\'s daughter and forced them to carry bags with unknown contents\nMaricela successfully escaped with her daughter and reached the border to ask for help, but her asylum case was eventually denied\nBecause of this denial, she now has an ICE check-in scheduled for August 3rd\nTo address her situation, the firm has been retained to handle her ICE check-in and to file a T-Visa application, which will include her now 19-year-old daughter as a derivative\n\n-----\n\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/93676742430720?p=fKiKFDVBSydPM7mmV3>\nMeeting ID: 936 767 424 307 20\nPasscode: Bu2bH9\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/93676742430720/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.537', 0, '2026-08-03 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785293966-5E8B90KpTy.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300 N Los Angeles St, Los Angeles, CA 90012 - Room 7621 - 7th floor', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(199, 'MEET WITH MCMILLAN', '2026-08-01 14:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.541', 0, '2026-08-01 14:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785495143-IA37pLIjRH.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(200, 'MCMILLAN: HEARING RE: MOTION TO SET ASIDE DEFAULT (FORBRIGHT)', '2026-10-14 15:30:00.000', NULL, 'general', 'NOTICE OF MOTION AND MOTION TO SET ASIDE DEFAULT OF DEFENDANT FORBRIGHT BANK, LLC; AND [PROPOSED] ORDER', 1, '2026-10-08 09:25:32.544', 0, '2026-10-14 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1786038756-fZtAC2eEfr.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(201, 'SINGH HEARING - IN PERSON', '2026-07-27 20:30:00.000', NULL, 'general', 'Appearance for Olympia - Merits\n\nClient Name:\nAddress:  10033 JUNIPER AVE 8 FONTANA CA 92335\nJudge:  IJ Tadros-Ibarra, Terese\nCourt: 1241 E. DYER ROAD, SUITE 200\nSANTA ANA, CA 92705\n\nE28: FILED\n\n\nBrief: https://drive.google.com/file/d/12ldabI5RLyRfFXfs9Za7h5y3HNPZZVKa/view\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9366752398969?p=0DUexX5C1sDfsfD5MH>\nMeeting ID: 936 675 239 896 9\nPasscode: TX6ge3\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9366752398969/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.548', 0, '2026-07-27 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785127929-kE6IKYGVoV.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(202, 'DEADLINE RE MCMILLAN: OPPOSITION TO DEMURER LINKS AND TOBY', '2026-08-31 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.551', 0, '2026-09-01 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785173643-4ueh6F8c30.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(203, 'EX PARTE HEARING: SHIELA JONES DEMURER HEARING', '2026-08-04 15:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.554', 0, '2026-08-04 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785463485-B01WfpT3W1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Inglewood', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(204, 'HARD DEADLINE: SESAY UD ANSWER/DEMURER', '2026-08-11 15:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.558', 0, '2026-08-11 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785540262-SVm2z24f2r.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(205, 'FILE: MOTION TO SET ASIDE DEFAULT RE NOTICE OF MOTION AND MOTION OF DEFENDANT CURTIS RODRIGUEZ TO VACATE AND/OR SET ASIDE DEFAULT; MEMORANDUM OF POINTS AND AUTHORITIES; DECLARATION OF MOLLY M', '2026-08-25 15:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.563', 0, '2026-08-25 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1787187025-ENY813FpT7.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(206, 'CONSERVATORSHIP - HEARING', '2026-07-27 17:30:00.000', NULL, 'general', 'Conservatorship of Charlena Price\n\nPlease pass along the following information to Charles Price regarding making a remote/video court appearance for the court hearing on July 27 at 10:30 a.m.:\n1.  Go to the court\'s website:  https://www.lacourt.ca.gov/home\n2.  Click \"Remote Hearings\"\n3.  Click \"All Other Case Types\"\n4.  Follow the remaining instructions, including entering the case number, which is 26STPB08026.\nIf he has any problems connecting to the court hearing, please have him call me at (213) 482-8422.', 1, '2026-10-08 09:25:32.568', 0, '2026-07-27 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784827911-qeMlE91Akg.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(207, 'DR. APPOINTMENT', '2026-08-18 15:30:00.000', NULL, 'general', 'Check in on the 4th been seen at Pediatric Neprology on 3rd floor\n\nAugust 18 9:30 am Sunset Kaiser\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9335667240127?p=4NA4R713shOmBMTHUi>\nMeeting ID: 933 566 724 012 7\nPasscode: yj66D3\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9335667240127/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.571', 0, '2026-08-18 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1786716790-jV7eI7TrgM.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(208, 'EXPIRATION: FORBRIGHT MEET AND CONFER LETTER TO FORBRIGHT COUNSELS', '2026-07-25 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.575', 0, '2026-07-26 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784677717-VAtwJavTYD.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(209, 'sdsd', '2026-08-05 00:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.579', 0, '2026-08-05 00:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785887233-4I6fwLP4fA.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(210, 'MCMILLAN - DEMURER HEARING LINKS HEALTHCARE', '2026-09-09 15:30:00.000', NULL, 'general', 'NOTICE OF DEMURRER AND DEMURRER OF DEFENDANTS, LINKS HEALTHCARE GROUP, LLC AND TOBY TILFORD TO PLAINTIFFS’ SECOND AMENDED COMPLAINT; MEMORANDUM OF POINTS AND AUTHORITIES; DECLARATION OF COUNSEL\n\n\n[X]\n\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/93319139807509?p=soRtKoLXcodlEI8bGI>\nMeeting ID: 933 191 398 075 09\nPasscode: 8hH34g\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/93319139807509/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.582', 0, '2026-09-09 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784570427-qq4XiqRMyA.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(212, 'FOLLOW UP: RESPONSE FROM Sedgwick Claims Management Services, Inc.', '2026-08-10 07:00:00.000', NULL, 'general', 'Letter of Representation sent July 24, 2026', 1, '2026-10-08 09:25:32.590', 0, '2026-08-11 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785780843-Ys6qlZyV00.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0);
INSERT INTO `calendar_events` (`id`, `title`, `event_date`, `matter_id`, `type`, `description`, `created_by`, `created_at`, `court_related`, `end_date`, `event_status`, `reminder_date`, `reminder_sent`, `titan_event_id`, `appearance_type`, `court_name`, `court_room`, `is_court_event`, `judge_name`, `reminder_sent_1d`, `reminder_sent_3d`, `reminder_sent_7d`, `reminder_sent_same_day`, `create_task`, `activity_id`, `attachments`, `busy_status`, `categories`, `is_all_day`, `location`, `outlook_event_id`, `outlook_series_id`, `recurrence_rule`, `timezone`, `importance`, `is_online_meeting`) VALUES
(213, 'CALL IRS FOR NWAOLA FINANCIAL AID', '2026-08-03 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.595', 0, '2026-08-04 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785432735-Dye0ePqtFr.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(214, 'PRE HEARING - WILSON', '2026-07-31 20:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.600', 0, '2026-07-31 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785463485-TL253mEg6h.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(215, 'Sheila Jones I Hearing', '2026-07-30 20:30:00.000', NULL, 'general', 'Case No. 24TRCV04373\nInglewood\nHon. Tamara Hall\nJudge for all Purposes\nDept. 5\n\nNOTICE OF DEMURRER AND\nDEMURRER TO PLAINTIFF\'S THIRD\nAMENDED COMPLAINT;\nMEMORANDUM OF POINTS AND\nAUTHORITIES; DECLARATION OF\nVICTOR G. AVILA\n\n[Filed concurrently with Demurrer to\nPlaintiff\'s Third Amended Complaint;\nRequest for Judicial Notice; and Proposed\nOrder]\n\nDATE: JULY 30, 2026\nTIME: 8:30 A.M.\nDEPT: 5\nRESERVATION ID: 898864007720\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9318831263932?p=wrrxnLRPts1lmQtflf>\nMeeting ID: 931 883 126 393 2\nPasscode: YW9MX2\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9318831263932/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.605', 0, '2026-07-30 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1780713735-7z1WcY6NqF.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(216, 'CORONA - HEARING WEBX', '2026-08-05 20:00:00.000', NULL, 'general', 'Appearance for SP\n\nClient Name: Sandra Villegas Corona\nA# 205-783-109\nMode: Webx  https://eoir.webex.com/meet/IJ.Juelle\nType of Hearing: Removal Proceeding / MASTER HEARING\nAddress: 1714 CHESTER AVENUE COMPTON CA 90221\nJudge:Juelle, Carlos R.\nCourt: 5245 PACIFIC CONCOURSE DR #100\nLOS ANGELES, CA 90045\n\nE28: FILED\n\n\n\nBrief/Summary: 1. Admin closed in 2016 This is the first master hearing after admin closed. 2. We need to contact client to determine relief. 3. Appointment scheduled for July 29, 2026', 1, '2026-10-08 09:25:32.610', 0, '2026-08-05 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785887233-wYg2ZA7lIH.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(217, 'PLAINTIFF DEADLINE EXP 7.25.2026: SESAY\'S RETALIATORY LETTER', '2026-07-27 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.615', 0, '2026-07-28 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785173643-dn6BhEaK0O.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(218, 'DEADLINE: Sesay UD Case', '2026-08-06 07:00:00.000', NULL, 'general', 'Prepare the Answer for Sesay Eviction Case\n\n\n\n\nEvidence & Documents:\n\n  *   The lease or rental agreement.\n  *   The 3-day or 30/60/90-day notice you received from your landlord.\n  *   Receipts, canceled checks, or bank statements proving you paid rent.\n  *   Copies of written repair requests, text messages, or letters about bad conditions in the home.', 1, '2026-10-08 09:25:32.621', 0, '2026-08-07 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785540262-avyvgclFmE.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(219, 'APPEAL HEARING - PARKING TICKET', '2026-07-28 17:00:00.000', NULL, 'general', 'Citation #96193868 Appeal\nHearing Date\n\nViolation: CVC 5204 (A) No Current\nregistration Tags.\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9320443936887?p=Wnbi0nKR5DLI0MOpe4>\nMeeting ID: 932 044 393 688 7\nPasscode: QZ6zr3\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9320443936887/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.626', 0, '2026-07-28 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785247283-mIUotWwRYU.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(220, 'DEFENDANT\'S DEADLINE: Daramy Discovery Request', '2026-08-24 07:00:00.000', NULL, 'general', '*\nSpecial Interrogatories\n  *\nRequests for Admission\n  *\nRequests for Production (Demand for Inspection of Documents)', 1, '2026-10-08 09:25:32.631', 0, '2026-08-25 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1782253017-rouQRxEisc.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(221, 'Take Nwaola to the DMV', '2026-08-04 16:00:00.000', NULL, 'general', '________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9360751264576?p=920NeEaZqpAstAELeL>\nMeeting ID: 936 075 126 457 6\nPasscode: hZ3bj9\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9360751264576/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-08 09:25:32.636', 0, '2026-08-04 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1783439972-eKpsBBEQ5q.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(222, 'MCMILLAN HEARING: RE NOTICE OF MOTION AND MOTION OF DEFENDANT CURTIS RODRIGUEZ TO VACATE AND/OR SET ASIDE DEFAULT', '2026-09-10 15:30:00.000', NULL, 'general', 'NOTICE OF MOTION AND MOTION OF DEFENDANT CURTIS RODRIGUEZ TO VACATE AND/OR SET ASIDE DEFAULT; MEMORANDUM OF POINTS AND AUTHORITIES; DECLARATION OF MOLLY M. LOY', 1, '2026-10-08 09:25:32.639', 0, '2026-09-10 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1784692799-xURxYLZEc3.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Compton Courthouse (200 W Compton Blvd, Compton, CA 90220, United States)', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(223, 'EXPIRATION 7.25.26: FORBRIGHT MEET AND CONFER LETTER TO FORBRIGHT COUNSELS', '2026-07-27 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-08 09:25:32.643', 0, '2026-07-28 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/435131220499000320/TITAN1-0-1785127929-i5y4FlOpkq.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(230, 'BHC: VANESSA SALAZAR EXAMINATION UNDER OATH', '2026-10-22 16:30:00.000', NULL, 'general', NULL, 9, '2026-10-09 08:43:30.431', 0, '2026-10-22 19:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791480446-S1kCxEQtwU.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Benevolence Health Centers 1010 Crenshaw Blvd., Suite 100 Torrance, CA 90501', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(231, 'Reserved for OT', '2026-10-15 17:30:00.000', NULL, 'general', NULL, 9, '2026-10-09 08:43:30.456', 0, '2026-10-15 18:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791494918-5Gprxe0PJb.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(232, 'JIAO, Yu - IN PERSON HEARING OT', '2026-10-08 16:00:00.000', NULL, 'general', NULL, 9, '2026-10-09 08:43:30.463', 0, '2026-10-08 17:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791471524-0ZYsdcMHuH.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(233, 'Reserver for OT', '2026-10-15 12:30:00.000', NULL, 'general', NULL, 9, '2026-10-09 08:43:30.475', 0, '2026-10-15 14:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791494835-kr5DwxpqaJ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(234, 'COURT DEADLINE: SESAY TRIAL BINDER', '2026-10-23 17:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:02.402', 0, '2026-10-23 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791991796-2zYfBolwPZ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(235, 'INTERNAL DEADLINE: SESAY TRIAL BINDER', '2026-10-22 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:02.427', 0, '2026-10-23 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791991832-UY56ec3ulh.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(236, 'MEET AND CONFER RE SHELTON SETTLEMENT', '2026-10-16 18:00:00.000', NULL, 'general', '- Call Sandra Block - (310) 461-0520', 1, '2026-10-23 11:45:02.434', 0, '2026-10-16 19:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792153637-9OxPGX7vnW.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(237, 'TRIAL: ABDUL SESAY', '2026-10-28 07:00:00.000', NULL, 'general', 'no min order yet', 1, '2026-10-23 11:45:02.442', 0, '2026-10-29 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792009050-lHMAwgqZl1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(238, 'BHC: Recorded Interview - Preparation', '2026-10-21 17:30:00.000', NULL, 'general', 'info@victoriatulsidaslaw.com is inviting you to a scheduled Zoom meeting.\n\nTopic: BHC Recorded Interview - Preparation\nTime: Oct 21, 2026 10:30 AM Pacific Time (US and Canada)\n\nJoin Zoom Meeting\nhttps://us06web.zoom.us/j/81851149122?pwd=foszuKdLkQasbHYXGatHabTn5pPlYn.1\n\nJoin and take notes\nhttps://us06web.zoom.us/j/81851149122?pwd=foszuKdLkQasbHYXGatHabTn5pPlYn.1&mynotes=on\n\nMeeting chat link\nhttps://us06web.zoom.us/launch/jc/81851149122\n\nMeeting ID: 818 5114 9122\nPasscode: 643556\n\n---\n\nOne tap mobile\n+13092053325,,81851149122#,,,,*643556# US\n+13126266799,,81851149122#,,,,*643556# US (Chicago)\n\nJoin instructions\nhttps://us06web.zoom.us/meetings/81851149122/invitations?signature=6zQqC09xiePh7-ofF4RlUOL8xBGUoUHqBKSKcDGWul0', 1, '2026-10-23 11:45:02.447', 0, '2026-10-22 18:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792595936-v1ADeQm1l5.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(239, 'SESAY: SESAY: FILE EX PARTE MOTION TO CONSOLIDATE', '2026-10-14 16:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:02.454', 0, '2026-10-14 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791848858-28xKf8rxWo.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(240, 'INTERNAL DEADLINE: FILE/ALIYAH WILSON COMPLAINT', '2026-11-02 08:00:00.000', NULL, 'general', 'Case: Aliya Wilson’s State Personnel Board (SPB) case.\nHard Deadline: November 5, 2026.\nRequired action: File a skeletal complaint (a basic/initial complaint that sets out the essential allegations and claims).\nPurpose: The filing is intended to preserve Aliya Wilson’s rights/claims while allowing the case to proceed or be developed further.', 1, '2026-10-23 11:45:02.461', 0, '2026-11-03 08:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792108062-sTu4joCYdG.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(241, 'Hoa Nguyen/ Hearing- SP', '2026-10-20 20:30:00.000', NULL, 'general', 'Client Name:  Hoa Nguyen\n\nA# 027994882\n\nMode: In Person\n\nType of Hearing: Master Hearing\n\nJudge: Skomra, Taiyyeba S.\n\nBrief: Prepare a motion to continue for Hoa Nguyen good cause is the NOH we recently received for Brenda Phiri\'s individual hearing\n\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCbMJKUJ0K2TZi9lGmlrB0DAQnxqJNv4DyHVVaETJciKQE?e=VdBBmk', 1, '2026-10-23 11:45:02.470', 0, '2026-10-20 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792454369-s1mzxoxnPa.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300 N. LOS ANGELES ST. RM 4330 LOS ANGELES, CA 90012', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(242, 'Carmelo Bright Prep', '2026-10-14 23:00:00.000', NULL, 'general', 'Hering date Oct 15\n\n\nhis call back number is\n(626) 406 6049', 1, '2026-10-23 11:45:02.477', 0, '2026-10-15 00:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791933520-oqaT2rDaxy.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(243, 'COURT APPEARANCE', '2026-11-02 16:30:00.000', NULL, 'general', 'Appearance; Re Settlement (Victoria\'s friend) at Van Nuys', 1, '2026-10-23 11:45:02.484', 0, '2026-11-02 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792690892-cnStbYYp98.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Van Nuys', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(244, 'Axel Anthony Lajo Cedno/ Haring-SP', '2026-10-14 15:30:00.000', NULL, 'general', 'Client Name:  Axel Anthony Lajo Cedno\n\nA#240531295\n\nMode: Webx https://eoir.webex.com/meet/IJ.Malvin\n\nType of Hearing: Master\n\nJudge:  Malvin, Daniel H.\n\nBrief\n\n\nE28 filed\n\n\ndocs:https://1drv.ms/f/c/b5f2565908cc6a7f/IgA9KhmMPecMT60zpqJcWDpPAeEAcPgqEWsFgv8xFerI_IA?e=iwSGzI', 1, '2026-10-23 11:45:02.492', 0, '2026-10-14 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791925979-5hIq0lUnUt.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(245, 'HEARING: KORTH CASE', '2026-11-10 20:00:00.000', NULL, 'general', '- Motion to Dismiss\n- At North District of California', 1, '2026-10-23 11:45:02.500', 0, '2026-11-10 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792175494-mf1mGaSJHR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(246, 'JONES: HEARING Hearing on Demurrer - without Motion to Strike', '2026-10-27 15:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:02.505', 0, '2026-10-27 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791911401-wVK57Pzfxu.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(247, 'SESAY: NATIONAL CORE DISCOVERY SET', '2026-10-13 07:00:00.000', NULL, 'general', '- Prepare National Core Discovery Set', 1, '2026-10-23 11:45:02.512', 0, '2026-10-14 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791818813-ITp0mMeFLd.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(248, 'Jose Elias Espinoza/ Hearing SP', '2026-10-20 21:00:00.000', NULL, 'general', 'Client Name:  Jose Elias Espinoza\n\nA# 085453608\n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: \n\nBrief:  Is webex to verify filing of the I-589, we are ready to set up for merits\n\n\n\nE28 filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQBrWKyEb7KyT6wOWzhPPCYKAREZuuQYoGmqb_kfPweoBF8?e=ufUAUb', 1, '2026-10-23 11:45:02.519', 0, '2026-10-20 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792453425-F1e53EuEkF.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(249, 'INTERNAL DEADLINE: ABDULLAH LOVELACE AFFIDAVIT', '2026-10-27 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:02.528', 0, '2026-10-28 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792094786-F11n67N2zK.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(250, 'Alvaro Amador Diaz/ Hearing MD', '2026-10-13 16:00:00.000', NULL, 'general', 'Client\'s name:\nAlvaro Amador-Diaz A#-241701202 Nicaragua\nClient\'s Address: 400 W. 102nd St Los Angeles, CA 90003\nClient Phone: 323-910-8499\nAOR: Luiza Miller\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\n\nCOURT INFORMATION:\nYour upcoming Individual hearing is in person on October 13, 2026 at 9:00 AM.\nJudge\nVillegas, Veronica S.\nCourt Address\n5245 PACIFIC CONCOURSE DR #100\nLOS ANGELES, CA 90045\n\n\nCase Summary:\nINITIAL ICH\n10/13/2026 09:00 AM - 10:00 AM\nINDIVIDUAL HEARING\nVillegas, Veronica S.\n\nCASE PLAN: Nicaragua, doe 07/2022, i589 timely filed, fee, photos of injury , full passport, 2022 cc, declaration, witness letters, gmc , cal doj filed\n\nwhat\'s needed- reached out to team 09/29/26 for latest cc. nexus brief to be filed by 09/29\n\nAttached is the EROP\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgBhyKpEn5-JSrGxbCzA52BbAUewX2CaQXtOQ6anFwnP4ww?e=5W8Uba', 1, '2026-10-23 11:45:02.535', 0, '2026-10-13 18:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791842647-STDtSMPbWR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(251, 'DEADLINE: ABDULLAH COMPLETE AFFIDAVIT', '2026-10-30 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:02.542', 0, '2026-10-31 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791991912-HdH8a0D5Kf.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(252, 'HARD DEADLINE: FILE/ ALIYAH WILSON COMPLAINT', '2026-11-05 08:00:00.000', NULL, 'general', 'Case: Aliya Wilson’s State Personnel Board (SPB) case.\nDeadline: November 5, 2026.\nRequired action: File a skeletal complaint (a basic/initial complaint that sets out the essential allegations and claims).\nPurpose: The filing is intended to preserve Aliya Wilson’s rights/claims while allowing the case to proceed or be developed further.', 1, '2026-10-23 11:45:02.548', 0, '2026-11-06 08:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792107996-CqW6XRPJgx.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(253, 'DEFENDANT DEADLINE: DARAMY SUPPLEMENTAL DISCOVERY RESPONSES', '2026-10-21 07:00:00.000', NULL, 'general', '- supplemental discovery responses from Quarters-Styles,', 1, '2026-10-23 11:45:02.554', 0, '2026-10-22 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1792109834-tkFUPOcWy2.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(254, 'JCPENNY: FILE CASE IN SANTA MONICA', '2026-10-14 20:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:02.560', 0, '2026-10-14 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/8748091/TITAN1-0-1791848932-6jkstQtn0f.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(255, 'Action Items / Reminders', '2026-06-09 07:00:00.000', NULL, 'general', 'Action Items / Reminders\n\n  *   ☐ Prepare and complete the closeout note for Tereasa Arena.\n  *   ☐ Prepare and complete the closeout note for Sean Potts.\n  *   ☐ Serve the required documents for Tess.\n  *   ☐ Coordinate with and speak to Bobby Escobar.\n  *\n☐ Complete and submit the Pro Bono Hours Filing.\n  *\n☐ Complete the Insurance Application.', 1, '2026-10-23 11:45:04.657', 0, '2026-06-10 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1781019733-SaCGsxjhz5.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(256, 'Jose Elias Espinoza/ Hearing- SP', '2026-08-20 20:00:00.000', NULL, 'general', 'Client Name:  Jose Elias Espinoza\n\nA#: 085-453-608\n\nMode: Webx for attorney\n\nType of Hearing: Master\n\nJudge: Sameit, Mark\n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQBHiT36D8KMQr10S72y95VEATgv-0UIRHAmZgdYrnvySpM?e=FaijWw', 1, '2026-10-23 11:45:04.663', 0, '2026-08-20 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786655837-upYZ7pgis9.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '7488 CALZADA DE LA FUENTE SAN DIEGO, CA 92154', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(257, 'REMINDER: MOTION TO COMPEL AND PRODUCTION OF RECORDS [LEWISBRIBOIS]', '2026-08-24 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.668', 0, '2026-08-25 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787356636-7Rbro5eEhy.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(258, 'Meet and Confer Luv Car Wash', '2026-09-04 21:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.673', 0, '2026-09-04 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787603798-aLYciZNvtx.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(259, 'DON\'T BLOCK/ENTER ANYTHING UNLESS PRIO', '2026-09-02 22:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.679', 0, '2026-09-02 23:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787003879-vOplkwDvG9.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(260, 'Jegbefume / Best Buy - Discuss Claim', '2026-06-24 21:00:00.000', NULL, 'general', '________________________________________________________________________________\nMicrosoft Teams meeting\nJoin: https://teams.microsoft.com/meet/49105821747520?p=oRu70M7XSEnVrHGWUc\nMeeting ID: 491 058 217 475 20\nPasscode: Uo3S2sA9\n________________________________\nNeed help?<https://aka.ms/JoinTeamsMeeting?omkt=en-US> | System reference<https://teams.microsoft.com/l/meetup-join/19%3ameeting_OTU4MTg2NTgtYTA1MS00OGRmLWIyNDUtMzNhYWMwMzY2MDI0%40thread.v2/0?context=%7b%22Tid%22%3a%22e9412803-9a6e-4a34-ba59-b73d1141481e%22%2c%22Oid%22%3a%221910629b-092e-425b-83ff-d9a6adab0618%22%7d>\nFor organizers: Meeting options<https://teams.microsoft.com/meetingOptions/?organizerId=1910629b-092e-425b-83ff-d9a6adab0618&tenantId=e9412803-9a6e-4a34-ba59-b73d1141481e&threadId=19_meeting_OTU4MTg2NTgtYTA1MS00OGRmLWIyNDUtMzNhYWMwMzY2MDI0@thread.v2&messageId=0&language=en-US>\n________________________________________________________________________________', 1, '2026-10-23 11:45:04.683', 0, '2026-06-24 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1781881403-UyZZ3hbpaV.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting; US-MAC-QueenLatifah', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(261, 'PREPARE ALIYAH WILSON FOR THE HEARING', '2026-08-31 07:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.689', 0, '2026-08-31 08:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787602483-Xf28OVlCT6.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(262, 'OLIVIA HOPE - MOCK INTERVIEW', '2026-07-22 16:30:00.000', NULL, 'general', 'Topic: Mock Interview - Olivia\nTime: Jul 22, 2026 09:30 AM Pacific Time (US and Canada)\nJoin Zoom Meeting\nhttps://us06web.zoom.us/j/85187534077?pwd=OkARGdpZESiQJFrrdOeqDFFT1WBWvh.1\n\nMeeting chat link\nhttps://us06web.zoom.us/launch/jc/85187534077\n\nView meeting insights\nhttps://us06web.zoom.us/launch/edl?muid=6b9344c3-6f47-47ce-88c2-ca91c6ea42ab\n\nMeeting ID: 851 8753 4077\nPasscode: 030983', 1, '2026-10-23 11:45:04.695', 0, '2026-07-22 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1784225962-h9Zc93YUD1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '750 San Vincente Blvd, Suite 800 West Hollywood, CA 90069', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(263, 'DEADLINE BLAKE: Demand Premier B.H. Inc.', '2026-09-23 07:00:00.000', NULL, 'general', 'Date Served: 07/08/2026', 1, '2026-10-23 11:45:04.701', 0, '2026-09-24 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787779537-RvNlJlcET3.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(264, 'Aliyah Wilson - Case Prep (Video)', '2026-08-25 00:00:00.000', NULL, 'general', 'https://us06web.zoom.us/j/87686705820?pwd=5CX0zmdMA4ZB5rE3T913YwxxNCnFwr.1', 1, '2026-10-23 11:45:04.707', 0, '2026-08-26 01:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787611394-3ScrsRXMyp.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(265, 'INTERNAL DEADLINE  - DISCOVERY SET FOR WAIMEA', '2026-09-08 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.713', 0, '2026-09-09 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788388158-t8fDNMALIT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(266, 'SESAY: UD CASE HEARING', '2026-08-31 20:30:00.000', NULL, 'general', 'Department 8 \nHon. Victoria Shapiro', 1, '2026-10-23 11:45:04.719', 0, '2026-08-31 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787868110-HoYYf4MFVO.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'is 1 Regent Street, Inglewood, CA 90301', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(267, 'Timor Hotak/Hearing - SP', '2026-08-27 15:30:00.000', NULL, 'general', 'Client Name:  Timor Hotak\n\nA# 249125114\n\nMode: in Person\n\nType of Hearing: Individual - continuance in person\n\nJudge: Noche, Joyce\n\nBrief\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAi8YFgXOurQYUla2AF_AhPAeu57BnTnrca8GclHurrsMI?e=dPZfLO', 1, '2026-10-23 11:45:04.724', 0, '2026-08-27 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787177771-fa1FrGEyCQ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(268, 'HEARING: SESAY EX PARTE', '2026-09-01 17:00:00.000', NULL, 'general', 'Department 8 of the Inglewood Courthouse on 9/1/2026 at 10:00 AM in Dept. 8 of the Inglewood Courthouse', 1, '2026-10-23 11:45:04.729', 0, '2026-09-01 18:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788218622-atw7bBzlSi.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(269, 'SINGH - INDIVIDUAL HEARING', '2026-08-12 15:00:00.000', NULL, 'general', 'Client: Ravi Singh 246-628-107\nAddress: 8614 PECAN AVE RANCHO CUCAMONG  CA 91739\nINDIVIDUAL HEARING\nFishkin, Andrew\n\n1683863_20260811110718312.pdf - please tell olympia to grant you access to this file', 1, '2026-10-23 11:45:04.735', 0, '2026-08-12 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786544836-ql9lEjhGwo.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(270, 'Call McMillan Former Counsel', '2026-09-01 22:00:00.000', NULL, 'general', 'Re: docs/evidence in their position - coordinate with her\nLaurel from Goodwin and Gaettje D:  209-551-5263', 1, '2026-10-23 11:45:04.740', 0, '2026-09-01 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788200589-qx88HRSOod.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(271, 'Aliya Wilson v. CDCR; SPB Case No. 26-0171W', '2026-07-30 17:00:00.000', NULL, 'general', 'JOIN WEBEX MEETING\nhttps://spb-meetings.webex.com/spb-meetings/j.php?MTID=m680254c44028b81c31f3726f85e93134\nMeeting number (access code): 2552 720 2632\n\nMeeting password: scGFP9xge43\n\n\n\nTAP TO JOIN FROM A MOBILE DEVICE (ATTENDEES ONLY)\n+1-408-418-9388,,25527202632## tel:%2B1-408-418-9388,,*01*25527202632%23%23*01* United States Toll\n\n\nJOIN BY PHONE\n+1-408-418-9388 United States Toll\n\nGlobal call-in numbers\nhttps://spb-meetings.webex.com/spb-meetings/globalcallin.php?MTID=m14fbc1ed142fd9b6d350d42d29a5aea8\n\n\nJOIN FROM A VIDEO SYSTEM OR APPLICATION\nDial sip:25527202632@spb-meetings.webex.com\nYou can also dial 173.243.2.68 and enter your meeting number.\n\n\n\n\n\nCan\'t join the meeting?\nhttps://collaborationhelp.cisco.com/article/WBX000029055\n\n\nIMPORTANT NOTICE: Please note that this Webex service allows audio and other information sent during the session to be recorded, which may be discoverable in a legal matter. By joining this session, you automatically consent to such recordings. If you do not consent to being recorded, discuss your concerns with the host or do not join the session.', 1, '2026-10-23 11:45:04.745', 0, '2026-07-30 19:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1784752483-6vjtIJkKGD.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'https://spb-meetings.webex.com/spb-meetings/j.php?MTID=m680254c44028b81c31f3726f85e93134', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(272, 'DON\'T BLOCK/ENTER ANYTHING UNLESS PRIO', '2026-09-17 07:00:00.000', NULL, 'general', 'Ms. Tulsidas\' daughter college send off', 1, '2026-10-23 11:45:04.752', 0, '2026-09-18 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786742994-XLDd9MLnTI.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(273, 'DEDLINE BLAKE: DEMAND CARE REIT', '2026-09-04 07:00:00.000', NULL, 'general', 'Date Served: 22/07/2026', 1, '2026-10-23 11:45:04.758', 0, '2026-09-05 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787778950-lRUCxxokoV.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(274, 'SALAZAR MONTENEGRO - HEARING WEBX', '2026-08-11 15:00:00.000', NULL, 'general', 'Appearance for Olympia \n\nClient: SALAZAR MONTENEGRO, ANTHONY -  236-619-894\nAddress: 8750 DORIAN ST DOWNEY CA 90242\nHearing Type & Judge: MASTER HEARING Callaghan, Diana\n\nSummary: 2) A # 236-619-894, Judge Callaghan, Diana \n                  August 11,2026 at 8:00 AM\nPlease request the following:\n       a) Oral Request to consolidate, respondent with respondent wife - We have filed Motion to consolidate , but have not been granted \n       b) This is an Affirmative Asylum \n       c) Respondent wife hearing is scheduled for ......\n       d) If is not available, please request an individual hearings as far as possible\n\nBrief: https://onedrive.live.com/my?id=%2Fpersonal%2F9769FE3AAB807E05%2FDocuments%2FOlympia%20Hearings%2FSalazar%20%2D%20August%2011&viewid=6c542456%2D6c39%2D420a%2D8c6c%2Df285058c034f\n\n-::~:~::~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:\n~:~:~:~:~:~:~:~:~:~:~:~:~::~:~::-\nJoin with Meeting Link: https://eoir.webex.com/meet/IJ.Callaghan\n\nPlease do not edit this section.\n-::~:~::~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:~:\n~:~:~:~:~:~:~:~:~:~:~:~:~::~:~::-', 1, '2026-10-23 11:45:04.764', 0, '2026-08-11 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786439639-18PeAuk1LA.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(275, 'REMINDER MCMILLAN: FILE MOTION TO STRIKE ANSWER (FORBRIGHT)', '2026-08-12 07:00:00.000', NULL, 'general', '- If Forbright did not withdraw their answer, we\'ll file motion to strike the answer.', 1, '2026-10-23 11:45:04.769', 0, '2026-08-13 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786125713-HD7rXDj9Ht.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(276, 'REMINDER: SUBPOENA ALIYAH WILSON', '2026-08-21 07:00:00.000', NULL, 'general', '- Talk to Aliyah about the fees and consent to subpoena the witness', 1, '2026-10-23 11:45:04.775', 0, '2026-08-22 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787263424-EajjikJAC0.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(277, 'Meet and Confer: Daramy Deposition', '2026-09-01 21:30:00.000', NULL, 'general', 'Meet and Confer with Jennifer Quarter Styles re deposition and outstanding discovery due on Sept 7. \nDirect Phone: D: 916.830.6594', 1, '2026-10-23 11:45:04.779', 0, '2026-09-01 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788200413-zNSY2hXybB.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(278, 'Murillo Mogollon I Hearing', '2026-06-26 15:30:00.000', NULL, 'general', 'Sara Valentina Murillo Mogollon\nMode: (In-person) 1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705\nA#: 226-157-096\nE28: Filed\nJudge: Fishkin, Andrew\n\n[cid:8fe390ef-b917-4631-9cc4-c90234fc7656]\n\nFrom Closeout Notes:\n\n\n\" Due to Court\'s computer issues and having to move to another courtroom, after the Court called all cases with present attorneys, he only got to a few of the webex cases and rest the rest. Our case was reset to June 26, 2026 at 8:30am. This hearing is on DHS\'s motion to terminate. I had filed respondent\'s opposition and was ready to argue orally those points. I was able to hear DHS\'s arguments on many motions to terminate. Here are notes from such as we will need to file supplemental brief to respondent\'s opposition: DHS moved to terminate pursuant to ACA and HAAV. To get past the ACA, respondent must show past harm or fear of harm in ACA countries. (In this case DHS elected Ecuador and Honduras. Respondent is from Columbia). per Court. cases DHS cited: Matter of CIGM and Matter of ACGM.\"', 1, '2026-10-23 11:45:04.784', 0, '2026-06-26 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1780354646-i5ze9CUIiO.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(279, 'REMINDER: OPPOSITION', '2026-08-13 07:00:00.000', NULL, 'general', 'MCMILLAN HEARING SET AUG 19: Motion to Set Aside/ Vacate the Default (Waimea and Meadow Creek)', 1, '2026-10-23 11:45:04.790', 0, '2026-08-14 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786575093-g0ThvhXVOW.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(280, 'TELEPHONIC APPT: TIMOR HOTAK', '2026-08-26 17:00:00.000', NULL, 'general', 'CL Timor Hotak confirmed the telephonic appt for 08/26/26 at 10:30am. His call back number is \n(760) 238 3482', 1, '2026-10-23 11:45:04.796', 0, '2026-08-26 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787675509-wgZGYPxmZf.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(281, 'Meet and Confer with Javinar', '2026-08-21 16:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.801', 0, '2026-08-22 01:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787356474-EyArvkQBry.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(282, 'BAWANY, FAHAD HAROON/ Hearing- OT', '2026-08-27 20:00:00.000', NULL, 'general', 'Client Name:  BAWANY, FAHAD HAROON\n\nA# 241-939-059\n\nMode: IN PERSON\n\nType of Hearing: Individual\n\nJudge: Walker, Nathaniel B.\n\nBrief\n\n\nE28 Filed : https://1drv.ms/b/c/b5f2565908cc6a7f/IQDJasX7UUuVR7iSQbD4_GN0AVRYrHe-PQYRIKTqRNXV8X8?e=IqvPit\n\n\nGoogle Drive for ECAS files: \nhttps://drive.google.com/drive/folders/1nKEOnjqVnIgLerKL1sp7uNweIWofaRv3?usp=drive_link\n\nBest Regards,\nKay Williams\nParalegal', 1, '2026-10-23 11:45:04.805', 0, '2026-08-27 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787778006-j5cBrLQcoC.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(283, 'June 9th two master hearings at 8:30', '2026-06-09 15:00:00.000', NULL, 'general', 'ANDRES RINCON-SASTRE -  A# 220847954\nPerla Solorzano - A#245-677-369\nFor 06/09 it will be 2 master heairng at 830 am - with IJ Desai\nE 28:\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9326540043177?p=CMt7yS9sLqVuGfiwDX>\nMeeting ID: 932 654 004 317 7\nPasscode: Vp3oH2\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9326540043177/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-23 11:45:04.811', 0, '2026-06-09 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1780425455-rV8rFjXdyf.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(284, 'Itay Adam/ Hearing- SP', '2026-08-21 15:30:00.000', NULL, 'general', 'Client Name:  Itay Adam\n\nA#: 254-059-766\n\nMode: In person\n\nType of Hearing:  Master\n\nJudge: McFadden, Anita\n\nBrief: \n\n\n\n\nE28 Filed\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgALA0hXnCBcSpr3YhKIOOKIAVoB-ybTjvZliRglYcV2YlM?e=MNVeWa', 1, '2026-10-23 11:45:04.816', 0, '2026-08-21 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787259190-HNJ5YXuZyP.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(285, 'REMINDER: MEDIATION BRIEF ABDUL SESAY', '2026-08-25 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.822', 0, '2026-08-26 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787602670-6qOjbW0pmc.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(286, 'REMINDER: PREP MS. MCMILLAN FOR DEPOSITION', '2026-08-20 22:00:00.000', NULL, 'general', '- tentative time.', 1, '2026-10-23 11:45:04.826', 0, '2026-08-20 23:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786643399-xfrPZ9cwTk.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(287, 'DEADLINE BLAKE: Follow-up Calif. Dept. of Public Health', '2026-09-02 07:00:00.000', NULL, 'general', 'Date Served: 23/07/2026', 1, '2026-10-23 11:45:04.832', 0, '2026-09-03 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787779410-1KBibF4wCE.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(288, 'Rios - Webx', '2026-08-24 15:30:00.000', NULL, 'general', 'Saturnino Rodriguez Rios A#095-810-707 \nMonday Masters 8/24/2026 @ 8:30am, \n\n\nAppearance for Olympia - No details yet', 1, '2026-10-23 11:45:04.837', 0, '2026-08-24 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787566540-M3yHdmjdBT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(289, 'HEARING: SESAY MOTION TO SET ASIDE DEFAULT', '2026-09-29 20:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.843', 0, '2026-09-29 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788197717-WT5zaYV5aF.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Inglewood Courthouse', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(290, 'MEET AND CONFER - DARAMY DEPOSITION', '2026-09-02 09:30:00.000', NULL, 'general', 'Meet and Confer with Jennifer Quarter-Styles re deposition and outstanding discovery\ndirect phone number: D: 916.830.6594', 1, '2026-10-23 11:45:04.849', 0, '2026-09-02 10:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788209316-3RHrZVshD8.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(291, 'Ankush Ankush/ Hearing- OT', '2026-09-02 13:00:00.000', NULL, 'general', 'Client Name:  Ankush Ankush\n\nA# 245-528-818\n\nMode: Webex https://eoir.webex.com/meet/IJ.Gillman\n\nType of Hearing: Individual\n\nJudge: Gillman, Marla\n\nBrief: \n\n\nE28 Filed\n\n\nDocs:  https://1drv.ms/f/c/b5f2565908cc6a7f/IgCI7vg24wCzQKMBKLTbDDpbAb4gnB4EqOIqrmHl5tt2bcc?e=hIkv7r', 1, '2026-10-23 11:45:04.862', 0, '2026-09-02 14:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788214662-4Nxtrovxsa.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(292, 'REMINDER: CALL DELA CRUZ OPPOSING COUNSEL FOR SETTLEMENT', '2026-08-07 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.870', 0, '2026-08-08 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786058405-CO8Fqe3pOy.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(293, 'Beverly Hills Traffic Court - Ticket No. 09002987', '2026-09-11 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.877', 0, '2026-09-12 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787602825-0eBboGAtE1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(294, 'DEFENDANT: Daramy v. Luv Car Wash Group Discovery Deadline', '2026-09-07 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.883', 0, '2026-09-08 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787673438-h8DD37ubXR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(295, 'Meet and Confer with Javinar', '2026-08-24 18:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.887', 0, '2026-08-24 18:45:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787356524-Y6V15z653q.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(296, 'MS. TULSIDAS\' DAUGHTER BDAY', '2026-08-07 07:00:00.000', NULL, 'general', '- Buy her cake (should be picked up in sat) and balloons', 1, '2026-10-23 11:45:04.893', 0, '2026-08-08 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786063073-7TNdOaQFiN.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(297, 'CLIENT PREP - TIMOR HOTAK', '2026-08-07 21:30:00.000', NULL, 'general', '- This is a client prep for Timor Hotak, Individual Hearing on August 12, 1:30 PM \n- Team links to follow', 1, '2026-10-23 11:45:04.899', 0, '2026-08-07 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786058262-S43TyRN8IQ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(298, 'DEADLINE BLAKE: Demand Forbright Bank & Demand Canon Financial Services', '2026-09-07 07:00:00.000', NULL, 'general', 'Date Served: 23/07/2026.', 1, '2026-10-23 11:45:04.905', 0, '2026-09-08 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787779196-agyA199ycj.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0);
INSERT INTO `calendar_events` (`id`, `title`, `event_date`, `matter_id`, `type`, `description`, `created_by`, `created_at`, `court_related`, `end_date`, `event_status`, `reminder_date`, `reminder_sent`, `titan_event_id`, `appearance_type`, `court_name`, `court_room`, `is_court_event`, `judge_name`, `reminder_sent_1d`, `reminder_sent_3d`, `reminder_sent_7d`, `reminder_sent_same_day`, `create_task`, `activity_id`, `attachments`, `busy_status`, `categories`, `is_all_day`, `location`, `outlook_event_id`, `outlook_series_id`, `recurrence_rule`, `timezone`, `importance`, `is_online_meeting`) VALUES
(299, 'Appearance for Olympia - No details yet', '2026-08-24 20:00:00.000', NULL, 'general', '300 North Los Angeles', 1, '2026-10-23 11:45:04.910', 0, '2026-08-25 02:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787566621-mNH7ZN7sbm.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(300, 'Aliya Wilson v. CDCR; SPB Case No. 26-0171W', '2026-09-03 17:00:00.000', NULL, 'general', 'JOIN WEBEX MEETING\nhttps://spb-meetings.webex.com/spb-meetings/j.php?MTID=m5be5d1c09f3051d3c7bd64f4eb16f174\nMeeting number (access code): 2559 958 2324\n\nMeeting password: syP435Pd2Tb\n\n\n\nTAP TO JOIN FROM A MOBILE DEVICE (ATTENDEES ONLY)\n+1-408-418-9388,,25599582324## tel:%2B1-408-418-9388,,*01*25599582324%23%23*01* United States Toll\n\n\nJOIN BY PHONE\n+1-408-418-9388 United States Toll\n\nGlobal call-in numbers\nhttps://spb-meetings.webex.com/spb-meetings/globalcallin.php?MTID=mae18e967d01f81ed492ed9c849eb4155\n\n\nJOIN FROM A VIDEO SYSTEM OR APPLICATION\nDial sip:25599582324@spb-meetings.webex.com\nYou can also dial 173.243.2.68 and enter your meeting number.\n\n\n\n\n\nCan\'t join the meeting?\nhttps://collaborationhelp.cisco.com/article/WBX000029055\n\n\nIMPORTANT NOTICE: Please note that this Webex service allows audio and other information sent during the session to be recorded, which may be discoverable in a legal matter. By joining this session, you automatically consent to such recordings. If you do not consent to being recorded, discuss your concerns with the host or do not join the session.', 1, '2026-10-23 11:45:04.915', 0, '2026-09-04 01:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787780138-YlnyKHvRPm.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'https://spb-meetings.webex.com/spb-meetings/j.php?MTID=m5be5d1c09f3051d3c7bd64f4eb16f174', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(301, 'DON\'T BLOCK/ENTER ANYTHING UNLESS PRIO', '2026-09-08 22:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.920', 0, '2026-09-08 23:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787003862-8GbeVh2f77.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(302, 'Mohammed Alhawsawi/ Hearing SP', '2026-09-04 13:45:00.000', NULL, 'general', 'Client Name:  Mohammed Alhawsawi\n\nA# 246478000\n\nMode: \n\nType of Hearing: Asylum Interview - Tustin California\n\nJudge: \n\nBrief', 1, '2026-10-23 11:45:04.924', 0, '2026-09-04 14:45:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1787694782-vS3HKZZWHT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(303, 'DON\'T BLOCK/ENTER ANYTHING UNLESS PRIO', '2026-09-18 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.929', 0, '2026-09-19 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786743069-pHonUrTslp.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(304, 'Review Jones v. Western Dental', '2026-06-05 07:00:00.000', NULL, 'general', 'Review Shiela Jones Case before talking to the defendants. on June 8th (June 8th is tentative)\n\nIssues: The issues Defendants would like to discuss include the statute of limitations, delayed discovery/tolling, fraudulent concealment, battery/lack of consent, relation back, and certain damages allegations and prayer language in the TAC.', 1, '2026-10-23 11:45:04.935', 0, '2026-06-06 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1780437803-WAafeFXdGp.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(305, 'Katherine Mishel Coronel Suarez Preparation Call', '2026-09-09 22:00:00.000', NULL, 'general', 'Katherine Mishel Coronel Suarez A# 245456192 Ecuador\nEithan Gael Sanchez Coronel A# 245456239\nAylin Julieth Sanchez Coronel A# 245456221\nDamaris Paulette Ponce Coronel A# 245456241\nCarolayn Ponce Coronel A# 245456247\n\n\nPrep Call. Hearing Sept 11', 1, '2026-10-23 11:45:04.940', 0, '2026-09-09 23:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788904447-g4C9lDOzMm.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(306, 'JCPENNEY: DEMAND EXPIRATION', '2026-10-14 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.946', 0, '2026-10-15 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790816489-a2vyubjHEi.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(307, 'Manuel de Jesus Alfaro del Cid/ HEARING- FP', '2026-09-16 15:00:00.000', NULL, 'general', 'Client Name:   Manuel de Jesus Alfaro del Cid\n\n\nA# 070-916-906\n\n\nMode:  Webex\n\n\nType of Hearing:  Master\n\n\nJudge:  Diana Callaghan\n\n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQCpKr49ZXeOT78yfiCvjmZeAdmeeLKbt6J9bsCY4PD7334?e=qyidGw', 1, '2026-10-23 11:45:04.950', 0, '2026-09-16 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789496132-Na1pr0OygG.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(308, 'JEGBEFUME: EXPIRATION PRESERVATION LETTER TO BCLP', '2026-10-03 15:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.955', 0, '2026-10-04 00:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790816836-bwr50scsug.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(309, 'Juan Manuel Avila/ Hearing- SP', '2026-10-02 20:00:00.000', NULL, 'general', 'Client Name:  Juan Manuel Avila\n\nA# 205319482\n\nMode: In person\n\nType of Hearing:Individual On 2026-06-08 at 8:30 AM in Santa Ana\n\nJudge: Simmons, Gregory L.\n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQAZUgY8L4BVTLM7p-sGmXzTAQQ_1cQAv1p9fePcc1UMWqw?e=nefEFr', 1, '2026-10-23 11:45:04.960', 0, '2026-10-02 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790800050-qouQ1vUhDq.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Santa Ana', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(310, 'Roberto Jeovany Menjivar Orellana/ Hearing SP', '2026-09-25 20:00:00.000', NULL, 'general', 'Client Name:  Roberto Jeovany Menjivar Orellana\n\nA#079375818\n\nMode: \n\nType of Hearing: \n\nJudge: \n\nBrief', 1, '2026-10-23 11:45:04.965', 0, '2026-09-25 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790098012-OhLEl89UcQ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(311, 'Israel Granados/ Hearing- SP', '2026-09-23 15:30:00.000', NULL, 'general', 'Client Name:  Israel Granados\n\nA# 236-007-766 \n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: Depowell\n\nBrief:\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAjdA4dsavKQqSHa79oCSqKAXvEKbCcE4y620Ox-EbiQY4?e=j5eq0l', 1, '2026-10-23 11:45:04.971', 0, '2026-09-23 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789748225-ltKZP6e5FT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(312, 'KUMAR, AMIT - Hearing/ OT', '2026-09-23 16:00:00.000', NULL, 'general', 'Client Name:  KUMAR, AMIT\n\nA#246558204\n\nMode: In Person\n\nType of Hearing: Individual \n\nJudge: Malvin, Daniel H.\n\nBrief: Check ECAS for filings.\n\nE28 FILED\n\n\nDOCS: https://1drv.ms/f/c/b5f2565908cc6a7f/IgBo8gG-mZVGRZ9WjelS8-XkAXR_kba-_JFLSn6Bw-Tn-xE?e=GIIyWi', 1, '2026-10-23 11:45:04.976', 0, '2026-09-23 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790095589-bvZJ3UWfMv.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(313, 'MCMILLAN: FILE OPPOSITION (Forbright)', '2026-10-01 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.981', 0, '2026-10-02 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790815510-TbwKwLocFz.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(314, 'MCMILLAN: FILE NOTICE OF WITHDRAWAL WITHOUT PREJUDICE STERNSHEIN SDT', '2026-10-05 07:00:00.000', NULL, 'general', '- We sent the letter to Beach Law on September 29, 2026 \n- Our strategy dictates filing it within 5 court days after sending the letter\n- 5 court days = October 6', 1, '2026-10-23 11:45:04.985', 0, '2026-10-06 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790785850-NK3DhHF9L2.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(315, 'COURT DEADLINE: MCMILLAN THIRD AMENDED COMPLAINT', '2026-09-23 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:04.990', 0, '2026-09-24 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788995619-cidQsvijii.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(316, 'Jennifer Carranza/ ICE Checkin- SP', '2026-10-01 15:00:00.000', NULL, 'general', 'ICE Checkin in 300N Los Angeles', 1, '2026-10-23 11:45:04.995', 0, '2026-10-01 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790799427-faStY5xVgT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300N Los Angeles', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(317, 'Mirza Nicole Reyes- Hearing/ SP', '2026-09-23 16:00:00.000', NULL, 'general', 'Client Name:  Mirza Nicole Maltez Reyes\n\nA#: 246339016 \n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: Desai, Jankhana\n\nBrief\n\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCc1LEF3_L5TIy1GpLTbDfeAZG3aoveMqzpChnGklGbc0M?e=tpTEdb', 1, '2026-10-23 11:45:05.000', 0, '2026-09-23 17:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790095556-VBEMJwKNAI.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(318, 'REMINDER: DR. PHIROZ PAYMENT', '2026-10-01 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.004', 0, '2026-10-02 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790790298-VNoT0WIpne.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(319, 'COURT DEADLINE JONES: REPLY TO OPPOSITION', '2026-09-21 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.009', 0, '2026-09-22 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789657123-X9lkSjUK6o.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(320, 'Griselda Roxana Quino Equite / Interview Prep', '2026-09-25 23:00:00.000', NULL, 'general', 'Griselda Roxana Quino Equite\n\n\n213-706-6538', 1, '2026-10-23 11:45:05.014', 0, '2026-09-26 23:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790266885-wZxcdtnCEz.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(321, 'JEGBEFUME: WRITE A REPLY TO BCLP LETTER SEPT 28', '2026-09-29 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.019', 0, '2026-09-30 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790618355-alRMWUTOhr.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(322, 'Tanios El Howayek PREP', '2026-09-15 23:00:00.000', NULL, 'general', 'April took place and what happened as well as he wants to talk concerning the one year issue. Per your last notes, we should file a one year brief before next hearing but he says he filed the I-589 before the 1 year deadline', 1, '2026-10-23 11:45:05.024', 0, '2026-09-16 00:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789071926-pl1AqrbofO.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(323, 'Katherine Mishel Coronel Suarez / Hearing- MD', '2026-09-11 20:00:00.000', NULL, 'general', 'Client\'s name: \nKatherine Mishel Coronel Suarez A# 245456192 Ecuador\nEithan Gael Sanchez Coronel A# 245456239\nAylin Julieth Sanchez Coronel A# 245456221\nDamaris Paulette Ponce Coronel A# 245456241\nCarolayn Ponce Coronel A# 245456247\nClient\'s Address: 331 W 73rd st Los Angeles, CA 90003\nClient Phone: (323) 805-7875\nAOR: Luiza Miller\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\nMode: In Person\n\nType of Hearing: Individual\n\nJudge: Villegas, Veronica S.\n\nBrief\n\n\nE28 Filed\n\n\n\n\nCase Summary:\nGeneral Info.\n\nName: CORONEL SUAREZ, KATHERINE MISHEL\n(F – DOB 10/27/1993) 245-456-192\n\nDerivatives:  245-456-221 PONCE CORONEL, DAMARIS PAULETTE\n245-456-239 PONCE-CORNEL, CAROLAYN\n245-456-241 SANCHEZ-CORONEL, AYLIN JULIETH\n245-456-247 SANCHEZ-CORONEL, EITHAN GAEL\n\nCountry: Ecuador\n\nIJ: Villegas, Veronica S. (West LA)\n\nNTA (11/26/2023) - EWI 11/12/2023\n\nRelief (If not I589):\nClaim – Client´s husband was a police officer and when he made a big arrest, they all began facing death threats and persecution.\n\nHearings:\nM: 10/09/2024:\nM: 06/09/2025:\nIH: 09/11/2026\n\n\nFilings:\n11/01/2024: I-589\n06/06/2025: Written Pleadings, 5 Birth Certificates, Declaration, Country Conditions.  \nWe filed a MTW on 08/06/2026 - Denied  by IJ Villegas because it was too close to the merits hearing\n\nPlease do an oral motion to withdraw all Moaddel from this case\nLack of cooperation\nAttached is the EROP\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAJMgYQ8bnXSo7xGGt7-xvwAfhXVvhj7eS5j00Ce-gV-Og?e=f6A856', 1, '2026-10-23 11:45:05.029', 0, '2026-09-11 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788903403-VmhH1zs2DH.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(324, 'Admin DAY', '2026-09-17 07:00:00.000', NULL, 'general', 'Audit all deadlines', 1, '2026-10-23 11:45:05.035', 0, '2026-09-18 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789496546-xOSHk4hIA1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(325, 'Tanios El Howayek/Call', '2026-09-15 11:00:00.000', NULL, 'general', 'wants to know if the hearing in April took place and what happened as well as he wants to talk concerning the one year issue. Per your last notes, we should file a one year brief before next hearing but he says he filed the I-589 before the 1 year deadline', 1, '2026-10-23 11:45:05.040', 0, '2026-09-15 11:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789073117-BvNoTyIXh9.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(326, 'ESERVE NATIONAL COMMUNITY CORE IF DEMIAN DID NOT RESPOND', '2026-09-18 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.044', 0, '2026-09-19 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789508833-VXaDYMiyiu.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(327, 'DARAMY MEET AND CONFER', '2026-09-16 17:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.048', 0, '2026-09-16 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789166338-7nsm4q080C.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(328, 'HEARING: SHEILA JONES', '2026-09-30 15:30:00.000', NULL, 'general', 'Motion to Set Aside\nProposed Order for Fourth Amended Complaint', 1, '2026-10-23 11:45:05.052', 0, '2026-09-30 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789485410-WQygEHzpPK.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(329, 'Send invoice for Del Law by 6:00PM', '2026-09-14 15:00:00.000', NULL, 'general', 'Send invoice for Del Law by 6:00PM - Payment date 09/18/26\n\n________________________________________________________________________________\nMicrosoft Teams meeting\nJoin on your computer, mobile app or room device\nClick here to join the meeting<https://teams.live.com/meet/9365654550629?p=dbAHQwXoIydul7iOoj>\nMeeting ID: 936 565 455 062 9\nPasscode: ST7Ap2\nDownload Teams<https://www.microsoft.com/en-us/microsoft-teams/download-app> | Join on the web<https://www.microsoft.com/microsoft-teams/join-a-meeting>\nLearn More<https://aka.ms/JoinTeamsFreeMeeting> | Meeting options<https://teams.live.com/meetingOptions/meetings/9365654550629/view?localeCode=en-US>\n________________________________________________________________________________', 1, '2026-10-23 11:45:05.057', 0, '2026-09-14 15:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789141161-L9oNHUeknn.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Microsoft Teams Meeting', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(330, 'Roberto Menjivar/ Call', '2026-09-14 22:00:00.000', NULL, 'general', 'Roberto Menjivar to prep for his upcoming Master hearing on 09/25/26.', 1, '2026-10-23 11:45:05.062', 0, '2026-09-14 22:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788986675-gL655quzBU.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(331, 'COURT DEADLINE: DEFENDANT\'S REPLY', '2026-09-22 07:00:00.000', NULL, 'general', '- Abdul Sesay UD', 1, '2026-10-23 11:45:05.066', 0, '2026-09-23 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789748364-sYsYOx1dAd.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(332, 'DRAFT: DISCOVERY FOR WAIMEA - SERVE NOT LATER THAN SEPT. 11 [FRI}', '2026-09-05 07:00:00.000', NULL, 'general', '1. We need to propound discovery on Waimea Bay aka Meadow Creek CMS 855\nother documents. \n2. Contact CMS regarding FOIA request of the application', 1, '2026-10-23 11:45:05.071', 0, '2026-09-06 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788388078-g9tv7LfwBI.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(333, 'JONES: INTERNAL DEADLINE FOURTH AMENDED COMPLAINT', '2026-10-14 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.076', 0, '2026-10-15 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790868751-OH54vjfMBr.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(334, 'INTERNAL DEADLINE: MCMILLAN THIRD AMENDED COMPLAINT', '2026-09-21 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.081', 0, '2026-09-22 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788995535-1F6z587WEw.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(335, 'SESAY: 	HEARING', '2026-10-12 20:30:00.000', NULL, 'general', '- Hearing on Motion to Set Aside/Vacate Default and Default Judgment (CCP 473.5)\n- Evidentiary Hearing 402 EC', 1, '2026-10-23 11:45:05.086', 0, '2026-10-12 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790867267-llwpHbgj4A.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'Department 8	1 Regent Street, Inglewood, CA 90301', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(336, 'YONG, Jianwen/ Hearing- OT', '2026-09-16 15:30:00.000', NULL, 'general', 'Client Name:   YONG, Jianwen A# 245-882-120\nA# 245-881-748 – WANG, MEIYUN, Derivative Respondent / Spouse\n\n\n\nMode:  In Person\nType of Hearing:  Individual Hearing\nJudge:  Everett, Timothy R.\n\n\nBrief\n\n\n\nRespondent Information: 1. Entry: Respondents entered the United States without inspection on or about March 7, 2024, at or near San Ysidro, California. \n\n\n2. Asylum Claim: Respondents’ claim is primarily based on WANG, Meiyun’s past religious persecution in China due to Christianity and participation in unsanctioned house church activities, as well as her fear of future persecution if returned to China. \n3. Important Note: Although YONG, Jianwen is listed first in the Court’s records, the Court confirmed that this is based on A-number order. \n\n\nThis case is primarily based on WANG, Meiyun’s claim, and WANG, Meiyun will be the main testifying respondent at the Individual Hearing. \nWitness Information: 1. John Szuping Lee, a minister of Glendora Mandarin Baptist Church, is expected to testify regarding Respondents’ religious activities in the United States. Estimated testimony time is approximately 10 minutes. \n\n\nLanguage: Mandarin Chinese. \n\n\nCase Filing Status: \n1. Tab B - Amended Form I-589 \n2. Tab C - Supporting Evidence \n3. Tab D - Personal Statement \n4. Tab E - Witness List \n5. Memorandum of Law \n6. CLP Brief \n7. Supplemental CLP Brief \n8. I-589 Annual Asylum Fee Receipt \n\n\nHearing Notes: 1. This matter is fully ready to proceed with the Individual Hearing on the merits. All supporting evidence has been filed, The respondents have also participated in multiple hearing preparation sessions. Respondent Information: Entry: Respondents entered the United States without\n\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgDltEnk2stdQo5XUTnNcwGZAapv4vMpVZvoDXYZII59nho?e=sJEYtw', 1, '2026-10-23 11:45:05.092', 0, '2026-09-16 19:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789495104-50mCLkTNL1.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '300 N. LOS ANGELES ST. RM 4330 LOS ANGELES, CA 90012', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(337, 'INTERNAL DEADLINE:DEFENDANT\'S REPLY TO NATIONAL CORE', '2026-09-19 07:30:00.000', NULL, 'general', '- ABDUL SESAY UD', 1, '2026-10-23 11:45:05.098', 0, '2026-09-19 08:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789748287-fYXPTSsUYT.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(338, 'Ruben Merino Barajas- Hearing/ Sp', '2026-09-24 15:30:00.000', NULL, 'general', 'Client Name:  Ruben Merino Barajas\n\nA# 077411783\n\nMode: Webex\n\nType of Hearing: Master\n\nJudge: \n\nBrief', 1, '2026-10-23 11:45:05.104', 0, '2026-09-24 16:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790096781-owOU7XcWBZ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(339, 'Griselda Roxana Quino Equite/ Hearing- MD', '2026-09-28 19:00:00.000', NULL, 'general', 'Client\'s name:\nGriselda Roxana Quino Equite\nClient\'s Address: 2745 S Fremont Ave Apt 4 Alhambra, CA 91803\nClient Phone: 213-706-6538\nAOR:\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\nUSCIS Asylum Interview Information:\n\nAddress:\n14101 Myford Rd, Tustin, CA 92780\n\nDate: Monday, Sept 28, 2026\nTime: 12:00 PM\n\n\nCase Notes:\nThe client is a Guatemalan national who entered the U.S. on March 3, 2021. During her journey, she was held against her will by smugglers for approximately 15 days, during which they attempted to coerce her into participating in criminal activities, such as drug transportation.\nCurrent Status: She previously filed Form I-589, and her immigration court case was dismissed on June 9, 2022.\nAn asylum interview is scheduled for September 28 at 12:00 p.m. in Tustin, California.', 1, '2026-10-23 11:45:05.110', 0, '2026-09-28 20:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790099912-ka8INbiQla.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(340, 'JCPENNY LETTER EXPIRATION', '2026-09-23 07:00:00.000', NULL, 'general', '- draft demand', 1, '2026-10-23 11:45:05.115', 0, '2026-09-24 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789508697-GzZR8TmWNL.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(341, 'Zoom Meetin with Nalini', '2026-09-09 20:00:00.000', NULL, 'general', 'Zoom Meeting with Nalini\n\n\nhttps://us06web.zoom.us/j/89355180473?pwd=6gybg32H2XxpmuF3cHPu3Bpvzj7pGa.1', 1, '2026-10-23 11:45:05.120', 0, '2026-09-09 21:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788904506-Xyrr5SQvcE.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(342, 'Itay Adam/ Hearing- SP', '2026-09-25 15:30:00.000', NULL, 'general', 'Client Name:  Itay Adam\n\nA# 254-059-766\n\nMode: In Person\n\nType of Hearing: Master\n\nJudge: McFadden, Anita\n\nBrief:\n\n\nDocs https://1drv.ms/f/c/b5f2565908cc6a7f/IgALA0hXnCBcSpr3YhKIOOKIAVoB-ybTjvZliRglYcV2YlM?e=vLNdxQ', 1, '2026-10-23 11:45:05.126', 0, '2026-09-25 19:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790099619-ieZBymdWdD.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(343, 'MCMILLAN DISCOVERY REQUEST EXP: FILE MOTION TO COMPEL BY 11:59PM', '2026-10-12 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.131', 0, '2026-10-13 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790376104-1p0pQuugKp.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(344, 'RUTH BEATRIZ CORTES MONROY/ Hearing- SP', '2026-10-01 20:00:00.000', NULL, 'general', 'Client Name:  RUTH BEATRIZ CORTES MONROY\n\nA# 205059248\n\nMode: In Person\n\nType of Hearing: MASTER HEARING\n\n\nJudge: \n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQCM1XioJ7eUTKvglQ6rGnZkAYEVWE52lPuIG1nvc73toI0?e=NodlVz', 1, '2026-10-23 11:45:05.136', 0, '2026-10-01 21:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790799095-CzfQLPl0jR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(345, 'Brandon Eliseo Artiga Rivas/ Interview Prep', '2026-09-24 16:30:00.000', NULL, 'general', '+1 (424) 319 4627\nInterview Prep\nInterview Date: 09/25 - 12:15pm', 1, '2026-10-23 11:45:05.142', 0, '2026-09-24 17:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790098149-FHld9VvPJB.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(346, 'JONES: DEADLINE FOURTH AMENDED COMPLAINT', '2026-10-20 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.148', 0, '2026-10-21 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790868619-YS3qw3Eqhp.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(347, 'DEFENDANT DEADLINE: Discovery Request to Rodriguez, Tilford, and Waimea', '2026-10-15 07:00:00.000', NULL, 'general', '- file motion to compel if past due', 1, '2026-10-23 11:45:05.153', 0, '2026-10-16 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789513499-y8bQ12ZQJU.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(348, 'Azeez Sobanke/ Hearing', '2026-09-10 13:30:00.000', NULL, 'general', 'Client Name:  Azeez Sobanke\n\nA#214-728-239\nMode: WEBEX\n\nType of Hearing: Initial Master \n\nJudge: \n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCXjMlC5jvUT5l3dh_0PyX4AWt-YDvX4_0m5RJsrox9RGo?e=5cEFpo', 1, '2026-10-23 11:45:05.159', 0, '2026-09-10 14:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788562081-jY79atGFxR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(349, 'Mourad Mandouri/ Hearing- SP', '2026-09-22 12:30:00.000', NULL, 'general', 'Client Name:  Mourad Mandouri\n\nA# 226000732\n\nMode: Webex\n\nType of Hearing: Master Hearing\n\nJudge: Maiellano, Gioia\n\nBrief:\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgAbZ7WRrkevRY8SqG7yj1kdAVTC4I5n8BtkHDJgesGJ42A?e=Am2FAi', 1, '2026-10-23 11:45:05.164', 0, '2026-09-22 16:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1789584976-0u7utfL3sl.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(350, 'Brandon Eliseo/ Hearing Interview- SP', '2026-09-25 19:00:00.000', NULL, 'general', 'Client Name:  Brandon Eliseo\n\nA# 212908476\n\nMode: in Person\n\nType of Hearing: Asylum Interview\n\nJudge: \n\nBrief', 1, '2026-10-23 11:45:05.170', 0, '2026-09-25 20:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790099555-I0tx34V6ze.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '14101 Myford Rd, Tustin CA 92780', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(351, 'Timor Hotak/ Hearing- SP', '2026-10-02 16:00:00.000', NULL, 'general', 'Client Name:  Timor Hotak\n\nA# 249-125-114\n\nMode: in Person \n\nType of Hearing: - Individual On 2026-09-29 at 8:30am\n\nJudge: \n\nBrief\n\n\n\nE28 Filed\n\n\nDocs:https://1drv.ms/b/c/b5f2565908cc6a7f/IQDwB-jPR_KsSIY_5CLclOnBAS7B76Y2gdn__yWEkld8vMQ?e=AZz8ew', 1, '2026-10-23 11:45:05.175', 0, '2026-10-02 20:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790800709-7HTQKQxvCW.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 'SANTA ANA', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(352, 'Juana Debora Andres/ Interview- SP', '2026-09-15 17:00:00.000', NULL, 'general', 'Client Name:  Juana Debora Andres\n\nA# 201-921-969\n\nMode: \n\nType of Hearing: USCIS I-589 interview in Tustin CA\n\nJudge: \n\nBrief', 1, '2026-10-23 11:45:05.180', 0, '2026-09-15 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1788987659-WKQI8UsEgu.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(353, 'HEARING: ABDUL SESAY UD', '2026-09-21 07:00:00.000', NULL, 'general', 'RE: Show Cause Order and No POS', 1, '2026-10-23 11:45:05.185', 0, '2026-09-22 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1786491072-6gCbfkm2vV.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(354, 'SESAY: DEADLINE EVIDENCE FOOTAGE', '2026-10-05 07:00:00.000', NULL, 'general', '- submit the video to opposing counsel', 1, '2026-10-23 11:45:05.191', 0, '2026-10-06 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790816544-AuzFPWNgtZ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(355, 'SERVICE EXP: NATIONAL CORE', '2026-10-14 07:00:00.000', NULL, 'general', '- Abdul Sesay Environmental Tort Case\n- Serve Sept. 24, 2026', 1, '2026-10-23 11:45:05.196', 0, '2026-10-15 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790354821-BDk0WZg47n.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(356, 'Alvaro Amador Diaz/ Hearing MD', '2026-10-13 16:00:00.000', NULL, 'general', 'Client\'s name:\nAlvaro Amador-Diaz A#-241701202 Nicaragua\nClient\'s Address: 400 W. 102nd St Los Angeles, CA 90003\nClient Phone: 323-910-8499\nAOR: Luiza Miller\nAOR address: 3435 Wilshire Blvd. Ste. 2430 Los Angeles CA, 90010\n\n\nCOURT INFORMATION:\nYour upcoming Individual hearing is in person on October 13, 2026 at 9:00 AM.\nJudge\nVillegas, Veronica S.\nCourt Address\n5245 PACIFIC CONCOURSE DR #100\nLOS ANGELES, CA 90045\n\n\nCase Summary:\nINITIAL ICH\n10/13/2026 09:00 AM - 10:00 AM\nINDIVIDUAL HEARING\nVillegas, Veronica S.\n\nCASE PLAN: Nicaragua, doe 07/2022, i589 timely filed, fee, photos of injury , full passport, 2022 cc, declaration, witness letters, gmc , cal doj filed\n\nwhat\'s needed- reached out to team 09/29/26 for latest cc. nexus brief to be filed by 09/29\n\nAttached is the EROP\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgBhyKpEn5-JSrGxbCzA52BbAUewX2CaQXtOQ6anFwnP4ww?e=5W8Uba', 1, '2026-10-23 11:45:05.201', 0, '2026-10-13 18:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1791842647-STDtSMPbWR.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '5245 PACIFIC CONCOURSE DR #100 LOS ANGELES, CA 90045', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(357, 'SINGH, HARJOT/Hearing- OT', '2026-10-15 17:30:00.000', NULL, 'general', 'Client Name:  SINGH, HARJOT\n\nA#240-270-555\n\nMode: Webex https://eoir.webex.com/meet/IJ.Toniann.Territola\n\nType of Hearing: Individual\n\nJudge: Territola, Toniann\n\nBrief\n\n\nE28 Filed\n\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCmOuJmS1U3QJ22wpRV2CjcATRXfeFmusTDve3HjEMeG1U?e=yfEFOl\n\n\nDrive; https://drive.google.com/file/d/1lNomCW5Wyd_xidlY5VppKYpcRQ8dSpKf/view', 1, '2026-10-23 11:45:05.207', 0, '2026-10-15 18:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1791494918-5Gprxe0PJb.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(358, 'JEGBEFUME: SERVE DISCOVERY SET TO  MIDEA', '2026-10-20 07:00:00.000', NULL, 'general', '-  MIDEA AMERICA CORP., a corporation\n- Served September 30, 2026', 1, '2026-10-23 11:45:05.212', 0, '2026-10-21 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1792008357-8IbsdrAogf.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(359, 'DON\'T BLOCK ANYTHING UNLESS PRIORITY', '2026-10-16 07:00:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.216', 0, '2026-10-17 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790874998-AD2u7CFgRL.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(360, 'DARAMY: MEET AND CONFER', '2026-10-07 17:30:00.000', NULL, 'general', NULL, 1, '2026-10-23 11:45:05.220', 0, '2026-10-07 18:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790985877-JJjs0QyreD.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(361, 'Jose Elias Espinoza/ Hearing- SP', '2026-10-07 20:00:00.000', NULL, 'general', 'Client Name:  Jose Elias Espinoza\n\nA# 085453608\n\nMode: Webex\n\nType of Hearing: Master Hearing\n\nJudge: Sameit, Mark\n\nBrief\n\n\nE28 Filed\n\n\n\nDocs: https://1drv.ms/b/c/b5f2565908cc6a7f/IQDixMATcWFtS4uc6OqoKssmAZZbeCsYgeADhMmJ9SE606I?e=Vo300O', 1, '2026-10-23 11:45:05.224', 0, '2026-10-07 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790801042-G3Q6T5XAP4.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '7488 CALZADA DE LA FUENTE SAN DIEGO, CA 92154', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(362, 'JEGBEFUME: SERVE DISCOVERY SET TO BEST BUY', '2026-10-22 07:00:00.000', NULL, 'general', '- Served October 22', 1, '2026-10-23 11:45:05.229', 0, '2026-10-23 07:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1791233538-Eb5R0QeARK.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(363, 'SINGH, CHARAN/ Hearing- OT', '2026-10-15 12:30:00.000', NULL, 'general', 'Client Name:  SINGH, CHARAN\n\nA#240-861-646\n\nMode: Webex https://eoir.webex.com/meet/IJ.Toniann.Territola\n\nType of Hearing: Individual\n\nJudge: Territola, Toniann\n\nBrief\n\nE28 Filed\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgCve738FTI_RIS__V58ybHsAZlXpkkLl8gR4MJgBlLi7PQ?e=1kGdxD\n\nDrive: https://drive.google.com/file/d/1JlCH_u9FNqmdTav3xKiNoUUetwsbeiNp/view', 1, '2026-10-23 11:45:05.235', 0, '2026-10-15 14:30:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1791494835-kr5DwxpqaJ.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0),
(364, 'Itay Adam/ Hearing- SP', '2026-10-09 20:00:00.000', NULL, 'general', 'Client Name:  Itay Adam\n\nA# 254059766\n\nMode: In Person\n\nType of Hearing: Individual\n\nJudge: \n\nBrief\n E28 Filed\n\nDocs: https://1drv.ms/f/c/b5f2565908cc6a7f/IgALA0hXnCBcSpr3YhKIOOKIAVoB-ybTjvZliRglYcV2YlM?e=rsVuJx', 1, '2026-10-23 11:45:05.241', 0, '2026-10-09 22:00:00.000', 'scheduled', NULL, 0, '/principals/info@victoriatulsidaslaw.com/calendar/10341024/TITAN1-0-1790801975-UCqn2by1NB.ics', NULL, NULL, NULL, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, '1241 E. DYER ROAD, SUITE 200 2ND FL, COURTROOM 8, SANTA ANA, CA 92705', NULL, NULL, NULL, 'America/Los_Angeles', 'normal', 0);

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `full_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `address_line_1` varchar(191) DEFAULT NULL,
  `address_line_2` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `state` varchar(191) DEFAULT NULL,
  `postal_code` varchar(191) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `is_portal_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `business_address` varchar(191) DEFAULT NULL,
  `contact_first_name` varchar(191) DEFAULT NULL,
  `contact_last_name` varchar(191) DEFAULT NULL,
  `organization_name` varchar(191) DEFAULT NULL,
  `party_role` varchar(191) NOT NULL DEFAULT 'Client',
  `party_type` varchar(191) NOT NULL DEFAULT 'Individual',
  `home_address` varchar(191) DEFAULT NULL,
  `opposing_counsel_name` varchar(191) DEFAULT NULL,
  `opposing_law_firm` varchar(191) DEFAULT NULL,
  `opposing_party_name` varchar(191) DEFAULT NULL,
  `date_of_birth` datetime(3) DEFAULT NULL,
  `government_id` varchar(191) DEFAULT NULL,
  `insurance_number` varchar(191) DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'active',
  `referral_detail` varchar(191) DEFAULT NULL,
  `referral_source` varchar(191) DEFAULT NULL,
  `preferred_contact` varchar(191) DEFAULT NULL,
  `preferred_language` varchar(191) DEFAULT NULL,
  `contact_middle_name` varchar(191) DEFAULT NULL,
  `middle_name` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `user_id`, `full_name`, `email`, `phone`, `address_line_1`, `address_line_2`, `city`, `state`, `postal_code`, `notes`, `is_portal_enabled`, `created_at`, `updated_at`, `business_address`, `contact_first_name`, `contact_last_name`, `organization_name`, `party_role`, `party_type`, `home_address`, `opposing_counsel_name`, `opposing_law_firm`, `opposing_party_name`, `date_of_birth`, `government_id`, `insurance_number`, `status`, `referral_detail`, `referral_source`, `preferred_contact`, `preferred_language`, `contact_middle_name`, `middle_name`) VALUES
(1, 3, 'Sarah mitchell', 'client@vktori.com', '147852841', NULL, NULL, NULL, NULL, NULL, '', 1, '2026-04-21 12:47:06.360', '2026-04-22 10:08:39.201', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(9, NULL, 'Gill victoria Cabler Sampson', 'gillvictoriacablersampson@placeholder.local', '(310) 555-0192', '742 Evergreen Terrace', NULL, 'Los Angeles', 'CA', '90001', NULL, 0, '2026-07-11 07:20:59.925', '2026-07-17 09:02:55.180', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(10, NULL, 'Kathy McMillan-Blake', 'kathymcmillanblake@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:20:59.938', '2026-12-16 04:51:41.964', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(11, NULL, 'Mohamed Aaron Lamin', 'mohamedaaronlamin@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:20:59.947', '2026-07-11 07:20:59.947', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(12, NULL, 'John Alvin McKinney', 'johnalvinmckinney@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:20:59.957', '2026-07-11 07:20:59.957', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(13, NULL, 'DMG Wellness', 'dmgwellness@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:20:59.965', '2026-07-11 07:20:59.965', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(14, NULL, 'Abdul Sesay', 'abdulsesay@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:20:59.972', '2026-07-11 07:20:59.972', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(15, NULL, 'Ibrahim Daramy', 'ibrahimdaramy@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:20:59.981', '2026-07-11 07:20:59.981', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(16, NULL, 'Aliyah Wilson', 'aliyahwilson@placeholder.local', '', '', NULL, '', '', '', '{\"text\":\"====================================================\\n\\n[CLIO CONTACT NOTE]\\n\\nImported On:\\n2026-07-11\\n\\nOriginal Date:\\n1/31/2026, 12:00:00 AM\\n\\nOriginal Author:\\nVictoria Tulsidas, Esq.\\n\\nSubject:\\nClient Notes 01 29 2026\\n\\n----------------------------------------\\n\\nClient Notes – Title 8 CCR §334.2Client Overview<ul>  <li><strong>Client Role:</strong> Certified Nursing Assistant (CNA)</li>  <li><strong>Worksite:</strong> Prison/Jail Facility – Lancaster, California</li>  <li><strong>Employment Status:</strong> Full-time</li>  <li><strong>Schedule:</strong> Monday–Friday, 7:00 a.m. – 3:00 p.m.</li>  <li><strong>Hourly Rate:</strong> $29/hour</li>  <li><strong>Start Date:</strong> April 2025</li>  <li><strong>Prior Employment:</strong> Home health agency</li>  <li><strong>Employment Contract:</strong> 12-month full employment contract    <ul>      <li><strong>Renewal Date:</strong> July 7, 2025</li>    </ul>  </li></ul>Job Duties<ul>  <li>Works directly with incarcerated patients</li>  <li>Provides support to nursing staff</li>  <li>Frequently on feet during shifts</li>  <li>Periods of prolonged sitting during suicide watch assignments</li></ul>Applicable Regulation<ul>  <li><strong>Title 8 California Code of Regulations (CCR) §334.2</strong>    <ul>      <li>Workplace safety requirements</li>      <li>Heat exposure and environmental conditions</li>      <li>Employer duty to provide a safe and healthful workplace</li>    </ul>  </li></ul>Heat Exposure &amp; Environmental Conditions<ul>  <li>Facility <strong>lacks air conditioning</strong></li>  <li>Client reports <strong>extreme heat exposure</strong> during shifts</li>  <li>Heat exposure brought to attention of senior management    <ul>      <li><strong>Manager Notified:</strong> Victor (senior management / warehouse)</li>      <li><strong>Management Response:</strong> Acknowledged no AC in facility</li>    </ul>  </li>  <li>Potential violations related to:    <ul>      <li>Excessive heat</li>      <li>Failure to mitigate known hazardous conditions</li>    </ul>  </li></ul>Break and Meal Period Violations<ul>  <li>Only scheduled break is a <strong>30-minute lunch</strong></li>  <li><strong>No 10-minute rest breaks provided</strong></li>  <li>At times, <strong>30-minute lunch is also missed or interrupted</strong></li>  <li>Pattern suggests:    <ul>      <li>Systemic denial of legally required rest periods</li>      <li>Wage and hour implications in addition to safety concerns</li>    </ul>  </li></ul>Hazardous Substance Exposure<ul>  <li>Exposure to <strong>illicit drugs</strong>, specifically:    <ul>      <li><strong>“Spice”</strong> being created, smoked, or used by inmates</li>    </ul>  </li>  <li>Exposure occurs within the workplace environment</li>  <li>Raises concerns regarding:    <ul>      <li>Air quality</li>      <li>Secondhand exposure</li>      <li>Employer failure to control known hazards</li>    </ul>  </li></ul>Workplace Violence &amp; Harassment<ul>  <li>Client reports <strong>workplace violence and harassment</strong></li>  <li><strong>Alleged Perpetrator:</strong>    <ul>      <li>Name: Eileen Alvarez</li>      <li>Gender: Female</li>      <li>Approx. Height: 5’5”</li>      <li>Approx. Weight: 180 lbs</li>      <li>Relationship: Co-worker</li>    </ul>  </li>  <li>Nature of conduct: <strong>Details to be provided</strong></li>  <li>Potential issues include:    <ul>      <li>Failure to prevent workplace violence</li>      <li>Failure to investigate or remediate harassment</li>      <li>Retaliation risk</li>    </ul>  </li></ul>Risk &amp; Liability Considerations (Preliminary)<ul>  <li>Known unsafe conditions acknowledged by management</li>  <li>Repeated exposure to extreme heat</li>  <li>Failure to provide required breaks</li>  <li>Exposure to controlled substances in workplace</li>  <li>Allegations of violence/harassment by co-worker</li>  <li>Client is under a renewable contract nearing expiration (retaliation timing risk)</li></ul>Next Steps / To Be Added<ul>  <li>Detailed facts of workplace violence incident(s)</li>  <li>Any written complaints, emails, or reports made</li>  <li>Witnesses to heat exposure, break violations, or harassment</li>  <li>Medical symptoms or treatment related to heat or exposure</li>  <li>Employer policies on safety, breaks, and workplace violence</li>  <li>Cal/OSHA citation details (if available)</li></ul>\\n\\n====================================================\",\"__meta\":{\"is_referral_source\":false,\"referral_category\":\"attorney\",\"default_fee_terms\":\"\",\"driver_license\":\"\",\"alien_registration_number\":\"\",\"category_type\":\"Counsel\",\"department\":\"\",\"vendor_service\":\"\"}}', 0, '2026-07-11 07:20:59.989', '2026-08-05 06:33:48.583', NULL, NULL, NULL, '', 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(17, NULL, 'Sheila Jones', 'sheilajones@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, '====================================================\n\n[CLIO CONTACT NOTE]\n\nImported On:\n2026-07-11\n\nOriginal Date:\n2/10/2026, 12:00:00 AM\n\nOriginal Author:\nVictoria Tulsidas, Esq.\n\nSubject:\nRequests for Records\n\n----------------------------------------\n\nRequests for Medical and/or Dental Records have been sent via first-class mail, certified mail, and online to the following:<br>American Medical Response<br>CVS Pharmacy<br>Loma Linda Medical Center<br>San Bernardino County Coroner<br>Western Dental\n\n====================================================', 0, '2026-07-11 07:20:59.996', '2026-07-11 10:12:20.658', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(18, NULL, 'Lovelace Abdullah', 'lovelaceabdullah@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:21:00.012', '2026-07-11 07:21:00.012', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(19, NULL, 'Erika Lillian Aldridge', 'erikalillianaldridge@placeholder.local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-07-11 07:21:00.019', '2026-07-11 07:21:00.019', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(20, NULL, 'Idrisa Kallay', 'idrisakallay@gmail.com', '(310) 349-9288', '13050 Doty Ave', '60', 'Hawthorne', 'CA', '90250', 'This office has been retained to represent Idrisa Kallay.', 1, '2026-07-11 07:21:00.030', '2026-08-24 16:00:36.699', NULL, NULL, NULL, NULL, 'Plaintiff', 'Individual', '13050 Doty Ave, 60, Hawthorne, CA 90250', 'Phillip Neiman', 'Tyson and Mendes', 'Loleini Toto', '1990-11-19 00:00:00.000', NULL, 'GPCP-00636851-00', 'active', 'Abdul Sesay', 'Family member', NULL, NULL, NULL, NULL),
(22, NULL, 'Sample Leads', 'lead@example.com', '123-456-7890', NULL, NULL, NULL, NULL, NULL, 'Converted from lead. Original message: I need legal advice regarding my divorce.', 0, '2026-07-17 09:16:29.930', '2026-07-24 07:05:03.247', NULL, NULL, NULL, NULL, 'Petitioner', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(86, 78, 'hgg hgj', 'g2gmail.com', '(998) 877-6655', 'hg', NULL, 'hg', NULL, '8767', '{\"text\":\"hjg\",\"__meta\":{\"is_referral_source\":false,\"referral_category\":\"attorney\",\"default_fee_terms\":\"\",\"driver_license\":\"\",\"alien_registration_number\":\"\",\"category_type\":\"Clerk\",\"department\":\"\",\"vendor_service\":\"\"}}', 1, '2026-07-30 08:43:06.876', '2026-08-06 05:55:35.056', NULL, NULL, NULL, NULL, 'Client', 'Individual', 'hg, hg,  8767', NULL, NULL, NULL, '2026-08-05 00:00:00.000', NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(88, 70, 'Lavern Levy Upton', 'henrylaverne11@yahoo.com', '(424) 349-8473', NULL, NULL, NULL, 'CA', NULL, 'Facts: Client was a registered hotel guest ($600, two nights) and paid attendee ($200 ticket) of the 3D Experience Hair Show held at the property. While searching for her room (Building 4, second floor), she slipped on loose landscaping gravel in an area appearing to be a walkway and fell onto the adjacent square paver pathway. No directional signage; even numbered rooms upstairs, odd downstairs, which client did not know. No witnesses. Client flagged down security officer on golf cart, who took an incident report and provided ice packs. Hotel moved client to a lower level room after the fall.\n\nINJURIES / TREATMENT\nInjuries: Twisted ankle; bruised knees and hands; left wrist pain; right shoulder pain; back pain; scar on right hand; headaches and dizziness post-fall; generalized pain\nPreexisting: None; no prior accidents\nTreatment: ER at Eisenhower Health (Sunday following incident) — x-rays taken; PCP is Kaiser Permanente, follow-up scheduled next week; physical therapy being arranged\nEvidence in client\'s possession: Clothing with knee dirt marks (do not wash — photograph and preserve); right hand scar (photograph with scale)', 1, '2026-08-01 05:16:27.813', '2026-08-24 15:56:03.063', NULL, NULL, NULL, NULL, 'Plaintiff', 'Individual', NULL, NULL, NULL, 'Dolphin Hotel Management', '1966-05-06 00:00:00.000', NULL, NULL, 'active', NULL, 'Other', NULL, NULL, NULL, NULL),
(100, 81, 'Azi Jegbefume', 'realnameisazi@gmail.com', '', '', NULL, '', '', '', '{\"text\":\"\",\"__meta\":{\"is_referral_source\":false,\"referral_category\":\"attorney\",\"default_fee_terms\":\"\",\"driver_license\":\"\",\"alien_registration_number\":\"\",\"category_type\":\"General\",\"department\":\"\",\"vendor_service\":\"\"}}', 1, '2026-08-26 00:06:22.690', '2026-10-06 09:36:09.498', NULL, NULL, NULL, '', 'Retaining Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL),
(101, 82, 'client 123', 'client123@vktori.com', '(247) 585-2338', NULL, NULL, NULL, NULL, NULL, 'Converted from lead. Original message: sTTuabXqGztRnuOKFyH', 1, '2026-10-08 13:01:01.480', '2026-10-09 13:04:28.887', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, 'call', 'English', NULL, NULL),
(102, NULL, 'Hannah Melotto', '2158218810@intake.placeholder', '(215) 821-8810', NULL, NULL, NULL, NULL, NULL, 'Converted from lead. Original message: Hey! Do you have any use for a freelance writer? I have nearly a decade of experience and can help with pretty much any type of content, including blog posts, case studies, press releases, thought leadership, articles, and much more. I\'m currently looking for new opportunities and would love to see if you have any writing projects I could help with. You can book a time with me to chat if interested. Hoping to connect! https://calendly.com/melottogroup/30min', 0, '2026-10-09 12:11:58.867', '2026-10-09 12:11:58.867', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, 'call', 'English', NULL, NULL),
(103, 83, 'Joya Shelton', 'joya.shelton@yahoo.com', '(818) 430-0733', NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-12-12 01:05:11.656', '2026-12-12 01:05:11.656', NULL, NULL, NULL, NULL, 'Client', 'Individual', NULL, 'Sandra Block', NULL, 'Bear Valley Shopping Mall', NULL, NULL, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `communications`
--

CREATE TABLE `communications` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `sender_user_id` int(11) NOT NULL,
  `sender_role` enum('admin','lawyer','client') NOT NULL,
  `message_body` text NOT NULL,
  `visibility` enum('internal','client_shared','client_visible') NOT NULL DEFAULT 'internal',
  `communication_type` enum('portal_message','note','email_log','call_log','meeting_log','titan_email') NOT NULL DEFAULT 'portal_message',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `subject` varchar(191) DEFAULT NULL,
  `bcc` text DEFAULT NULL,
  `cc` text DEFAULT NULL,
  `to` text DEFAULT NULL,
  `activity_id` int(11) DEFAULT NULL,
  `request_read_receipt` tinyint(1) NOT NULL DEFAULT 0,
  `track_opens` tinyint(1) NOT NULL DEFAULT 0,
  `opened` tinyint(1) NOT NULL DEFAULT 0,
  `opened_time` datetime(3) DEFAULT NULL,
  `open_count` int(11) NOT NULL DEFAULT 0,
  `email_account_id` int(11) DEFAULT NULL,
  `external_message_id` varchar(191) DEFAULT NULL,
  `external_thread_id` varchar(191) DEFAULT NULL,
  `folder` varchar(191) DEFAULT NULL,
  `in_reply_to` varchar(191) DEFAULT NULL,
  `is_archived` tinyint(1) NOT NULL DEFAULT 0,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `is_draft` tinyint(1) NOT NULL DEFAULT 0,
  `is_flagged` tinyint(1) NOT NULL DEFAULT 0,
  `is_spam` tinyint(1) NOT NULL DEFAULT 0,
  `is_starred` tinyint(1) NOT NULL DEFAULT 0,
  `references` text DEFAULT NULL,
  `sync_status` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `communications`
--

INSERT INTO `communications` (`id`, `matter_id`, `sender_user_id`, `sender_role`, `message_body`, `visibility`, `communication_type`, `is_read`, `read_at`, `created_at`, `updated_at`, `parent_id`, `subject`, `bcc`, `cc`, `to`, `activity_id`, `request_read_receipt`, `track_opens`, `opened`, `opened_time`, `open_count`, `email_account_id`, `external_message_id`, `external_thread_id`, `folder`, `in_reply_to`, `is_archived`, `is_deleted`, `is_draft`, `is_flagged`, `is_spam`, `is_starred`, `references`, `sync_status`) VALUES
(11, 14, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nClient Notes – Title 8 CCR §334.2Client Overview\n  Client Role: Certified Nursing Assistant (CNA)  Worksite: Prison/Jail Facility – Lancaster, California  Employment Status: Full-time  Schedule: Monday–Friday, 7:00 a.m. – 3:00 p.m.  Hourly Rate: $29/hour  Start Date: April 2025  Prior Employment: Home health agency  Employment Contract: 12-month full employment contract          Renewal Date: July 7, 2025      Job Duties  Works directly with incarcerated patients  Provides support to nursing staff  Frequently on feet during shifts  Periods of prolonged sitting during suicide watch assignmentsApplicable Regulation  Title 8 California Code of Regulations (CCR) §334.2          Workplace safety requirements      Heat exposure and environmental conditions      Employer duty to provide a safe and healthful workplace      Heat Exposure & Environmental Conditions  Facility lacks air conditioning  Client reports extreme heat exposure during shifts  Heat exposure brought to attention of senior management          Manager Notified: Victor (senior management / warehouse)      Management Response: Acknowledged no AC in facility        Potential violations related to:          Excessive heat      Failure to mitigate known hazardous conditions      Break and Meal Period Violations  Only scheduled break is a 30-minute lunch  No 10-minute rest breaks provided  At times, 30-minute lunch is also missed or interrupted  Pattern suggests:          Systemic denial of legally required rest periods      Wage and hour implications in addition to safety concerns      Hazardous Substance Exposure  Exposure to illicit drugs, specifically:          “Spice” being created, smoked, or used by inmates        Exposure occurs within the workplace environment  Raises concerns regarding:          Air quality      Secondhand exposure      Employer failure to control known hazards      Workplace Violence & Harassment  Client reports workplace violence and harassment  Alleged Perpetrator:          Name: Eileen Alvarez      Gender: Female      Approx. Height: 5’5”      Approx. Weight: 180 lbs      Relationship: Co-worker        Nature of conduct: Details to be provided  Potential issues include:          Failure to prevent workplace violence      Failure to investigate or remediate harassment      Retaliation risk      Risk & Liability Considerations (Preliminary)  Known unsafe conditions acknowledged by management  Repeated exposure to extreme heat  Failure to provide required breaks  Exposure to controlled substances in the workplace  Allegations of violence/harassment by a co-worker  Client is under a renewable contract nearing expiration (retaliation timing risk)Next Steps / To Be Added  Detailed facts of workplace violence incident(s)  Any written complaints, emails, or reports made  Witnesses to heat exposure, break violations, or harassment  Medical symptoms or treatment related to heat or exposure  Employer policies on safety, breaks, and workplace violence  Cal/OSHA citation details (if available)Fear for her safety \n\n\nClient says violence is repetitive.  The client says co-worker invaded her personal space 3-4 times and made contact with her. She reported all 4 incidents to Supervisor Olisa and Kristen Cooper.\n\n\nIncident 1 July/2025-Warehouse\n-Pushed Trash Cans towards another employee snatched papers out of hands and took pens out of the pockets of her scrubs.\n\n\nIncident 2 December 2nd  2025 On the Yard\n\n\nCo worker came up behind her from her left and hip shoved the client pushing to the right and said \"I got it \" referring to the cart. The client says she was already pushing the cart so there was no reason for her to come up from behind to take the cart. There was a correction office behind them but she is not sure if he saw it. However he was equipped with body cam.\n\n\nIncident 3 January 14th 2026- Yard inside housing unit behind podium\n\n\nInmate was approaching the client with questions, then co-worker approached shoved client with her left shoulder and got in front of her to talk to the inmate. She continued to stand in front of the client. The client told the co-worker not to touch her and the co-worker responded by saying dont talk to me like that. \n\n\nIncident 4 January 28, 2026\n\n\nClient walking to sign out with books. She saw the co-worker standing there in the hall near the sign out book, and before you could approach she said \"excuse me\". Client stopped walking towards the book and the co-worker then walked straight into her making contact.\n\n\nShe always makes contact with her shoulders and hips. Client does not recall her facial expression. The co-worker has not made any verbal threats. The client says she is afraid because it could escalate due to the repettition. She reiterates that she reported the first 3 incidents and the most were caught on surveillance. \n\n\nWhen she reported the issue to Hooper for December through January, she is told that the videos do not establish intent or could be validated. Hooper is the Chief Executive Nurse. They continue to have the client work with the same co-worker since July.', 'internal', 'note', 0, NULL, '2026-01-30 18:30:00.000', '2026-07-11 09:54:36.494', NULL, 'Workplace Violence and Abuse Claim', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(12, 13, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nLetter of Representation and Demand Letter sent by certified mail to Defendant(s), on 01/31/2026', 'internal', 'note', 0, NULL, '2026-02-01 18:30:00.000', '2026-07-11 09:54:36.499', NULL, 'Demand Letter', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(13, 11, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nCopy of invitation to settle sent to plaintiff counsel via first class mail.', 'internal', 'note', 0, NULL, '2026-02-02 18:30:00.000', '2026-07-11 09:54:36.503', NULL, 'Copy of Settlement Invitation Sent Via First Class Mail', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(18, 8, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nTo date the opposing party has not filed an answer to our complaint and we are now in active default.\nNext steps:\nFile statement of Damages\nReach out to Court Regarding the Motion on the Second Amended Complaint', 'internal', 'note', 0, NULL, '2026-02-23 18:30:00.000', '2026-07-11 09:54:36.519', NULL, 'Case Status', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(19, 15, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nOn February 26, 2026, at approximately 5:30 p.m., I spoke telephonically with defense counsel, Mr. Poliquin, regarding the upcoming conference scheduled for Tuesday, March 3, 2026. During that call, we discussed Plaintiff’s anticipated request for a continuance. Mr. Poliquin indicated Defendants’ position that two newly added parties were improperly included and stated that he likely intends to file a demurrer. He inquired whether Plaintiff would dismiss the parent company and the individual doctor; I advised that he may proceed with any responsive pleading he deems appropriate. Mr. Poliquin also asked whether Plaintiff had a settlement demand. I informed him I would confer with my client.\n\nAfter conferring with Plaintiff regarding valuation, including discussion of MICRA caps and applicable statutory limitations, Plaintiff authorized a settlement demand of $7,000,000.', 'internal', 'note', 0, NULL, '2026-02-25 18:30:00.000', '2026-07-11 09:54:36.521', NULL, 'Meet and Confer', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(20, 15, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nOn February 27, 2026, at approximately 1:31 p.m., I telephonically communicated the $7,000,000 settlement demand to Mr. Poliquin. He stated he would present the demand to his clients. The call concluded thereafter.', 'internal', 'note', 0, NULL, '2026-02-26 18:30:00.000', '2026-07-11 09:54:36.525', NULL, 'Settlment Offer Presented to Defense Counsel', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(21, 8, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\n​Public Records Request Filed', 'internal', 'note', 0, NULL, '2026-03-01 18:30:00.000', '2026-07-11 09:54:36.528', NULL, 'CDPH P028891-030226', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(22, 15, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nRequest for Public Records was sent to CDPH P028892-030226', 'internal', 'note', 0, NULL, '2026-03-01 18:30:00.000', '2026-07-11 09:54:36.531', NULL, 'Requests for Records', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(24, 11, 1, 'admin', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nText sent to Client advised them that opposing counsel was open to negotiations. The client asked me to offer them 10K settlement offer.', 'internal', 'note', 0, NULL, '2026-03-18 18:30:00.000', '2026-07-11 09:54:36.536', NULL, 'Counter Offer', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(25, 8, 1, 'admin', 'Called to obtain copies of treatment logs and protocols. Left ma essage on voicemail for medical records.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4529526286', 'internal', 'call_log', 0, NULL, '2026-01-13 08:34:00.000', '2026-01-13 08:34:00.000', NULL, 'Medical Records and Logged', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(26, 8, 1, 'admin', 'Called to obtain fax or email address in order to obtain medical records. Sonia Prieto is the Medical Records DIrector her email address is Sonia.Prieto@linskhealth.com\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4529603041', 'internal', 'call_log', 0, NULL, '2026-01-13 09:03:00.000', '2026-01-13 09:03:00.000', NULL, 'Medical Records and Logs', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(27, 8, 1, 'admin', 'Email sent to Medical Records Director Sonia Prieto requesting the decedent\'s medical records and treatment logs.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4529708521', 'internal', 'email_log', 0, NULL, '2026-01-13 10:01:00.000', '2026-01-13 10:01:00.000', NULL, 'Medical Records and Logs', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(28, 8, 1, 'admin', 'Sonia, the Director of Medical records said she is in receipt of my email and will respond shortly.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531683286', 'internal', 'call_log', 0, NULL, '2026-01-14 09:28:00.000', '2026-01-14 09:28:00.000', NULL, 'Follow Up on Written Request for Logs', NULL, NULL, 'Paramount Meadows Nursing Center LP Agent CTC', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(29, 8, 1, 'admin', 'Sent client a text message requesting a copy of the death certificate.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531684546', 'internal', 'call_log', 0, NULL, '2026-01-14 09:28:00.000', '2026-01-14 09:28:00.000', NULL, 'Death Certificate', NULL, NULL, 'Kathy McMillan-Blake', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(30, 8, 1, 'admin', 'Left a message on voicemail with Stark Solutions LLC to speak with Aarika Pardino, DMSc\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531692391', 'internal', 'call_log', 0, NULL, '2026-01-14 09:32:00.000', '2026-01-14 09:32:00.000', NULL, 'Medical Expert', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(31, 8, 1, 'admin', 'Sent email to Medical expert to place her on notice that case is schedule for pleadings on 1/21/26\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531696171', 'internal', 'email_log', 0, NULL, '2026-01-14 09:34:00.000', '2026-01-14 09:34:00.000', NULL, 'Contact to Medical Expert', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(32, 8, 1, 'admin', 'Dear Kathy McMillan-Blake,\n\nYour bill is ready. You can see your account summary below.\n\nThank you for your business.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4535075311', 'internal', 'email_log', 0, NULL, '2026-01-16 05:26:00.000', '2026-01-16 05:26:00.000', NULL, 'Bill \'1\': A bill from Law Office of Victoria Tulsidas', NULL, NULL, 'Kathy McMillan-Blake', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(33, 11, 1, 'admin', 'Left a message with Secretary Michelle for Mr. Koonce to discuss a possible settlement.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4558230736', 'internal', 'call_log', 0, NULL, '2026-02-02 03:43:00.000', '2026-02-02 03:43:00.000', NULL, 'Settlement Attempt', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(34, 13, 1, 'admin', 'Demand Letter emailed to S. Sweeney, Counsel for the defendant, contact provided by the Plaintiff.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4558254091', 'internal', 'email_log', 0, NULL, '2026-02-02 03:49:00.000', '2026-02-02 03:49:00.000', NULL, 'Demand Letter', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(35, 15, 1, 'admin', 'Dear Sheila Jones,\n\nYour bill is ready. You can see your account summary below.\n\nThank you for your business.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4559610016', 'internal', 'email_log', 0, NULL, '2026-02-02 09:36:00.000', '2026-02-02 09:36:00.000', NULL, 'Bill \'2\': A bill from Law Office of Victoria Tulsidas', NULL, NULL, 'Sheila Jones', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(36, 15, 1, 'admin', 'Called Nadia Vann left message on vm 323.408.0960\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562660761', 'internal', 'call_log', 0, NULL, '2026-02-03 09:07:00.000', '2026-02-03 09:07:00.000', NULL, 'Called Plaintiff Witness Nadia Vann', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(37, 15, 1, 'admin', 'Called Nadia Vann left message on vm 562.579.9567\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562663986', 'internal', 'call_log', 0, NULL, '2026-02-03 09:07:00.000', '2026-02-03 09:07:00.000', NULL, 'Called Plaintiff Witness Nadia Vann', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(38, 15, 1, 'admin', 'Called Client to inquire about facts of the case and to request access to pictures she shared from her Google drive.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562667061', 'internal', 'call_log', 0, NULL, '2026-02-03 09:08:00.000', '2026-02-03 09:08:00.000', NULL, 'Called Client', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(39, 15, 1, 'admin', 'Reached out to Potential Medical Expert for Advise on Guidance on the case\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562670346', 'internal', 'call_log', 0, NULL, '2026-02-03 09:08:00.000', '2026-02-03 09:08:00.000', NULL, 'Medical Expert', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(40, 11, 1, 'admin', 'An invitation to settlement negotiations was sent to the Frank Law group attention to Gregory Koonce and David Frank.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562763856', 'internal', 'email_log', 0, NULL, '2026-02-03 09:26:00.000', '2026-02-03 09:26:00.000', NULL, 'Invitation to Settlement Negotiations', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(42, 13, 1, 'admin', 'Good morning, Ibrahim,\n\nI hope you’re having a good week.\n\nI wanted to provide you with a brief weekly update. To date, we have not heard from opposing counsel. They still have until the 17th of this month to respond to our demands, and at this point, I have not followed up, as we are allowing the full demand period to run.\n\nAccordingly, we are still within the 14-day demand window, which does not expire until the 17th.\n\nSeparately, I did happen to drive by one of their facilities and observed signage stating “We Love LA,” which I found notable given the circumstances. That said, our focus remains on allowing the demand period to conclude and proceeding strategically based on their response—or lack thereof.\n\nPlease feel free to reach out if you have any questions. I’ll continue to keep you informed as things develop.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4575166561', 'internal', 'email_log', 0, NULL, '2026-02-09 04:19:00.000', '2026-02-09 04:19:00.000', NULL, 'Status update', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(43, 14, 1, 'admin', 'Good morning, Aaliyah,\n\nI hope you are doing well.\n\nI wanted to provide you with a brief status update on your matter. At this point, we are likely to proceed either with mediation or a formal demand, depending on how the next step develops.\n\nI am currently waiting to hear back from Mr. Lopez regarding the citation. Once that information is received and reviewed, we will be in a position to move forward accordingly.\n\nIn the meantime, please feel free to reach out to me if anything has changed at work, if any new issues have emerged, or if you have additional information that you believe is relevant. Otherwise, we will allow this process to play out and proceed once the outstanding item is resolved.\n\nAs always, I will keep you updated as things progress.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4575172786', 'internal', 'email_log', 0, NULL, '2026-02-09 04:20:00.000', '2026-02-09 04:20:00.000', NULL, 'Status update', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(44, 12, 1, 'admin', 'Good morning, Mr. Sesay,\n\nI hope you are doing well. I wanted to provide you with a brief status update on your case. As of today, it has been seven (7) days since my last conversation with the insurance adjuster, who indicated that he would need approximately seven days to review the claims.\n\nI will be sending a follow-up email to the adjuster today to check on the status of that review. In the meantime, I wanted to place you on notice of where things currently stand.\n\nUntil we receive a response, there is nothing further required from you at this time. As always, if anything has changed on your end or if you have any questions, please do not hesitate to reach out.\n\nI will keep you updated as soon as I hear back.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4575206386', 'internal', 'email_log', 0, NULL, '2026-02-09 04:29:00.000', '2026-02-09 04:29:00.000', NULL, 'Status update', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(45, 17, 1, 'admin', 'Dear Ms Abdullah,\n\nYour bill is ready. You can see your account summary below. You may make payment via Zelle to (323) 830-3145\n\nThank you for your business.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4582362991', 'internal', 'email_log', 0, NULL, '2026-02-11 12:28:00.000', '2026-02-11 12:28:00.000', NULL, 'Bill \'4\': A bill from Law Office of Victoria Tulsidas', NULL, NULL, 'Lovelace Abdullah', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(46, 17, 1, 'admin', 'Dear Ms. Abdullah,\n\nYour bill is ready. You can see your account summary below.\n\nThank you for your business.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4583971651', 'internal', 'email_log', 0, NULL, '2026-02-12 07:59:00.000', '2026-02-12 07:59:00.000', NULL, 'Bill \'4\': A bill from Law Office of Victoria Tulsidas', NULL, NULL, 'Lovelace Abdullah', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(47, 14, 1, 'admin', 'Received an email from CDR\'s counsel acknowledging us as counsel for Aliyah Wilson.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4601663896', 'internal', 'email_log', 0, NULL, '2026-02-24 06:18:00.000', '2026-02-24 06:18:00.000', NULL, 'Reponse to our Letter of Representation', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(48, 14, 1, 'admin', 'Sent email responding to Counsel\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4601673631', 'internal', 'email_log', 0, NULL, '2026-02-24 06:20:00.000', '2026-02-24 06:20:00.000', NULL, 'Response', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(50, 17, 1, 'admin', 'Lmsg on vm for Re: upcoming mediation:\nBarbara Pepi\nEEO Specialist\nCell: 858-232-1982\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4610452306', 'internal', 'call_log', 0, NULL, '2026-02-27 09:10:00.000', '2026-02-27 09:10:00.000', NULL, 'Mediation Confirmation', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(51, 8, 1, 'admin', 'Lmsg on vm for Bryan Reid\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4614869671', 'internal', 'call_log', 0, NULL, '2026-03-02 04:31:00.000', '2026-03-02 04:31:00.000', NULL, 'Meet and Confer', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(52, 8, 1, 'admin', 'Lmsg on vm for Peter\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4614870436', 'internal', 'call_log', 0, NULL, '2026-03-02 04:32:00.000', '2026-03-02 04:32:00.000', NULL, 'Meet and Confer', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(53, 8, 1, 'admin', 'Counsel,\n\nI recently left messages for both of you regarding this matter and am following up in writing.\n\nI understand that correspondence inviting a meet and confer was sent to Plaintiff shortly before my substitution of attorney was filed. Now that I am counsel of record, please direct all future communications to my office. I would have reached out sooner had that correspondence come through me directly.\n\nIn the meantime, our review of the records has continued to develop. In addition to the tracheostomy and airway management issues, the documentation reflects significant pressure ulcers and circumstances under which Plaintiff was not permitted to visit her husband despite his deteriorating condition. These facts materially affect our evaluation of exposure.\n\nBefore either side incurs further motion and discovery expenses, I would welcome a discussion regarding a potential resolution. Please also confirm the available liability coverage for the relevant period, including any primary and excess layers, pursuant to CCP 2017.210.\n\nI look forward to your response.\n\nBest regards,\nVictoria Tulsidas, Esq.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4614873466', 'internal', 'email_log', 0, NULL, '2026-03-02 04:33:00.000', '2026-03-02 04:33:00.000', NULL, 'Meet and Confer Email to Bryan and Peter', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(54, 15, 1, 'admin', 'Spoke with Peter regarding MTS/Demurrer. We discussed possible policy limts but he did not disclose the deductible or policy limits. Advised we are open to settlement and intend to respond to the Motions he filed.\n\nAlso requested production of any documents he has in their possesion.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4620267631', 'internal', 'email_log', 0, NULL, '2026-03-04 07:07:00.000', '2026-03-04 07:07:00.000', NULL, 'Meet and Confer', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(55, 15, 1, 'admin', 'Texted client to advise her that I spoke to Opposing counsel and advised that the Plaintiff seeks 22 million for her husband\'s wrongful death.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4620277591', 'internal', 'call_log', 0, NULL, '2026-03-04 07:08:00.000', '2026-03-04 07:08:00.000', NULL, 'Meet and Confer', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(56, 15, 1, 'admin', 'Sent request to Getem for Skip Tracing of the Corporate Entity\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4620281086', 'internal', 'email_log', 0, NULL, '2026-03-04 07:09:00.000', '2026-03-04 07:09:00.000', NULL, 'Skip Trace Request', NULL, NULL, 'Victoria Tulsidas, Esq.', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(63, 11, 1, 'admin', 'Dear Mr. Koonce,\n\nI hope you are well.\n\nI write regarding the DMG Wellness matter. After further discussion with our client, I have confirmed they are prepared to extend a $10,000 settlement offer to resolve this matter in its entirety.\n\nWhile our client continues to deny the allegations and maintains that the claims lack merit, this offer is being made in the interest of avoiding the time and expense associated with continued litigation. As you can appreciate, further proceedings will likely result in increased attorneys’ fees and costs on both sides, with no guarantee of a materially different outcome.\n\nAdditionally, without waiving any defenses, I believe it is important to be candid that our client has already sustained significant financial losses in connection with this underlying investment and is not in a position to meaningfully expand this offer. As such, this proposal reflects a practical effort to bring finality to the dispute rather than an assessment of liability.\n\nWe remain open to discussing a reasonable resolution and are hopeful that the parties can reach an agreement without the need for court intervention.\n\nPlease let me know your thoughts.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4651817911', 'internal', 'email_log', 0, NULL, '2026-03-19 05:35:00.000', '2026-03-19 05:35:00.000', NULL, 'Counter Offer 10K', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(70, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:34:19.742', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(71, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:34:45.825', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(72, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:35:10.151', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(73, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:35:35.002', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(74, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:36:00.010', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(75, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:36:25.022', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(76, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:37:23.163', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(77, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:37:44.172', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(78, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:38:43.822', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(79, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:39:44.171', '2026-07-17 09:55:52.992', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(80, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:40:43.954', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(81, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:41:43.812', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(82, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:42:43.829', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(83, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:43:43.834', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(84, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:44:43.849', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(85, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:48:43.906', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(86, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:49:43.898', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(87, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:50:43.913', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(88, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:51:43.923', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(89, NULL, 1, 'admin', '<br><br>jjjkkjbjk&nbsp;', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:52:32.524', '2026-07-17 10:53:18.313', NULL, 'kjh', '', '', 'a@gmial.com', NULL, 0, 0, 0, NULL, 0, NULL, 'msg-1784281952523', NULL, 'trash', NULL, 0, 1, 0, 1, 0, 1, NULL, 'synced'),
(90, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:52:43.937', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(91, NULL, 1, 'admin', '<br><br>jjjkkjbjk&nbsp;', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:52:58.989', '2026-07-17 09:55:30.055', NULL, 'kjh', '', '', 'a@gmial.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(92, NULL, 1, 'admin', '<br><br>jjjkkjbjk&nbsp;', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:53:23.990', '2026-07-17 10:53:18.313', NULL, 'kjh', '', '', 'a@gmial.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(93, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:53:43.964', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(94, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:54:22.140', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(95, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:54:44.948', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(96, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:55:09.976', '2026-07-17 09:58:22.142', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(97, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:55:44.267', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(98, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:56:44.402', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(99, NULL, 1, 'admin', 'dsfdfvdfvb<br><br>--- Original Message ---<br><br><br>jjjkkjbjk&nbsp;', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:56:44.056', '2026-07-17 10:53:18.313', NULL, 'j', '', '', 'f@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, 'msg-1784282204055', NULL, 'trash', NULL, 0, 1, 0, 1, 0, 1, NULL, 'synced'),
(100, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:57:19.907', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(101, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:57:40.260', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(102, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:58:05.388', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(103, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:58:44.384', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(104, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 09:59:44.429', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(105, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:00:09.809', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(106, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:00:34.936', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(107, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:00:59.593', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(108, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:01:24.574', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(109, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:01:49.584', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(110, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:02:14.587', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(111, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:02:39.593', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(112, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:03:04.596', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(113, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:03:29.602', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(114, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:03:54.845', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(115, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:04:19.607', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(116, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:04:45.088', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(117, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:05:10.078', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(118, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:05:35.100', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(119, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:05:59.634', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(120, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:06:24.631', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(121, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:06:49.629', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(122, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:07:14.642', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(123, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:07:39.640', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(124, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:12:14.692', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(125, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:12:40.807', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(126, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:13:05.196', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(127, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:13:30.180', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(128, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:14:33.242', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(129, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:15:34.200', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(130, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:16:00.201', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(131, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:16:25.205', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(132, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:16:50.215', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(133, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:17:15.218', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(134, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:17:44.240', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(135, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:18:44.245', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(136, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:19:44.253', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(137, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:20:44.832', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(138, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:21:44.728', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(139, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:22:44.669', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(140, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:23:44.622', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(141, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:24:44.695', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(142, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:25:45.245', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(143, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:26:45.365', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(144, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:27:44.603', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(145, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:28:44.733', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(146, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:29:44.746', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(147, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:30:44.416', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(148, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:31:44.477', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced');
INSERT INTO `communications` (`id`, `matter_id`, `sender_user_id`, `sender_role`, `message_body`, `visibility`, `communication_type`, `is_read`, `read_at`, `created_at`, `updated_at`, `parent_id`, `subject`, `bcc`, `cc`, `to`, `activity_id`, `request_read_receipt`, `track_opens`, `opened`, `opened_time`, `open_count`, `email_account_id`, `external_message_id`, `external_thread_id`, `folder`, `in_reply_to`, `is_archived`, `is_deleted`, `is_draft`, `is_flagged`, `is_spam`, `is_starred`, `references`, `sync_status`) VALUES
(149, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:32:44.412', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(150, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:33:44.417', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(151, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:34:44.429', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(152, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:35:44.450', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(153, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:36:44.585', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(154, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:37:44.498', '2026-07-17 10:53:40.663', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(155, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:38:44.468', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(156, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:39:44.471', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(157, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:40:44.488', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(158, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:41:44.512', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(159, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:42:44.615', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(160, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:43:44.531', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(161, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:44:44.529', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(162, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:45:44.543', '2026-07-17 10:53:18.313', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(163, NULL, 1, 'admin', '<br><br>lj;kkl', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:46:09.927', '2026-07-17 10:53:18.313', NULL, 'jlklk', '', '', 'ad@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, 'msg-1784285169926', NULL, 'trash', NULL, 0, 1, 0, 1, 0, 1, NULL, 'synced'),
(164, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:46:44.560', '2026-07-17 10:53:13.016', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 1, 0, 1, NULL, 'synced'),
(165, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:47:44.565', '2026-07-17 10:51:21.790', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'inbox', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(166, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:48:44.693', '2026-07-17 10:53:28.893', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(167, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:49:44.596', '2026-07-17 10:53:28.893', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(168, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:50:44.606', '2026-07-17 10:53:28.893', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(169, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:51:44.609', '2026-07-17 10:53:28.893', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(170, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:52:44.626', '2026-07-17 10:53:28.893', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(171, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:53:44.894', '2026-07-17 10:57:50.929', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(172, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:54:45.049', '2026-07-17 10:57:50.929', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(173, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:55:44.940', '2026-07-17 10:57:50.929', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(174, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:56:44.791', '2026-07-17 10:57:50.929', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(175, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:57:44.669', '2026-07-17 10:57:50.929', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'trash', NULL, 0, 1, 1, 0, 0, 0, NULL, 'synced'),
(176, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:58:44.683', '2026-07-17 10:58:44.683', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(177, NULL, 1, 'admin', '<br><br>hgbfhg', 'internal', 'titan_email', 1, '2026-07-17 11:01:10.192', '2026-07-17 10:58:53.956', '2026-07-17 11:01:10.193', NULL, 'fdhgv', '', '', 'a@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, 'msg-1784285933955-d2f5g60mc', NULL, 'sent', NULL, 0, 0, 0, 0, 0, 0, NULL, 'synced'),
(178, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 10:59:44.701', '2026-07-17 10:59:44.701', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(179, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 1, '2026-07-17 11:02:22.997', '2026-07-17 11:00:44.777', '2026-07-17 11:02:22.999', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(181, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 1, '2026-07-17 11:02:08.975', '2026-07-17 11:01:45.169', '2026-07-17 11:38:40.737', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'dgfd', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(182, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:02:45.007', '2026-07-17 11:02:45.007', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(183, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 1, '2026-07-17 11:04:31.953', '2026-07-17 11:03:45.150', '2026-07-17 11:05:38.286', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'hmgm', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(184, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:04:45.571', '2026-07-17 11:04:45.571', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(185, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:05:45.191', '2026-07-17 11:05:45.191', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(186, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:06:44.857', '2026-07-17 11:06:44.857', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(187, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:07:44.803', '2026-07-17 11:07:44.803', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(188, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:08:44.841', '2026-07-17 11:08:44.841', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(189, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:09:44.800', '2026-07-17 11:09:44.800', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(190, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:10:44.816', '2026-07-17 11:10:44.816', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(191, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:11:44.841', '2026-07-17 11:11:44.841', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(192, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:12:44.867', '2026-07-17 11:12:44.867', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(193, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:13:44.859', '2026-07-17 11:13:44.859', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(194, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:14:44.873', '2026-07-17 11:14:44.873', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(195, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:15:44.871', '2026-07-17 11:15:44.871', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(196, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:16:44.895', '2026-07-17 11:16:44.895', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(197, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:17:44.904', '2026-07-17 11:17:44.904', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(198, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:18:44.920', '2026-07-17 11:18:44.920', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(199, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:19:44.941', '2026-07-17 11:19:44.941', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(200, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:20:44.933', '2026-07-17 11:20:44.933', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(201, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:21:44.936', '2026-07-17 11:21:44.936', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(202, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:22:45.032', '2026-07-17 11:22:45.032', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(203, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:23:44.973', '2026-07-17 11:23:44.973', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(204, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:24:45.417', '2026-07-17 11:24:45.417', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(205, NULL, 1, 'admin', '<br><br><br>', 'internal', 'titan_email', 0, NULL, '2026-07-17 11:25:45.535', '2026-07-17 11:25:45.535', NULL, '', '', '', 'ba@gmail.com,kb@gmail.com', NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, 'drafts', NULL, 0, 0, 1, 0, 0, 0, NULL, 'synced'),
(258, 22, 1, 'admin', 'This is a test reply to the thread.', 'internal', 'note', 0, NULL, '2026-10-06 07:52:26.701', '2026-10-06 07:52:26.701', 39, 'Re: Test Case Communication', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(260, 8, 1, 'admin', 'Regression reply to root communication message', 'internal', 'note', 0, NULL, '2026-10-06 09:00:42.517', '2026-10-06 09:00:42.517', 43, 'Re: Regression Communication Subject', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(261, 8, 1, 'admin', 'Regression reply to root communication message', 'internal', 'note', 0, NULL, '2026-10-07 11:28:32.010', '2026-10-07 11:28:32.010', 46, 'Re: Regression Communication Subject', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(263, 8, 1, 'admin', 'Regression reply to root communication message', 'internal', 'note', 0, NULL, '2026-10-07 11:39:22.993', '2026-10-07 11:39:22.993', 48, 'Re: Regression Communication Subject', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(265, 8, 1, 'admin', 'Regression reply to root communication message', 'internal', 'note', 0, NULL, '2026-10-07 11:42:45.182', '2026-10-07 11:42:45.182', 50, 'Re: Regression Communication Subject', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL),
(266, 8, 1, 'admin', 'Regression reply to root communication message', 'internal', 'note', 0, NULL, '2026-10-07 12:28:37.506', '2026-10-07 12:28:37.506', 52, 'Re: Regression Communication Subject', NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `company_profile`
--

CREATE TABLE `company_profile` (
  `id` int(11) NOT NULL,
  `company_name` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `website` varchar(191) DEFAULT NULL,
  `logo_url` varchar(191) DEFAULT NULL,
  `letterhead_url` varchar(191) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `company_profile`
--

INSERT INTO `company_profile` (`id`, `company_name`, `address`, `phone`, `email`, `website`, `logo_url`, `letterhead_url`, `created_at`, `updated_at`) VALUES
(1, 'Victoria Tulsidas ', '750 San Vincente Blvd, Suite 800\nWest Hollywood, CA 90069', '3105042359', 'info@victoriatulsidaslaw.com', 'https://victoriatulsidaslaw.com', '/uploads/company/1783336593466-WhatsApp_Image_2026-04-13_at_11.01.36_AM-Photoroom-CIGkVcG_.png', NULL, '2026-06-23 07:55:16.699', '2026-08-02 00:10:04.568');

-- --------------------------------------------------------

--
-- Table structure for table `conflict_checks`
--

CREATE TABLE `conflict_checks` (
  `id` int(11) NOT NULL,
  `prospective_client_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `opposing_party_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `result` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `matches` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `conflict_checks`
--

INSERT INTO `conflict_checks` (`id`, `prospective_client_name`, `opposing_party_name`, `result`, `matches`, `created_by_user_id`, `created_at`) VALUES
(1, 'ghg', 'jhh', 'no_conflict', '[]', 1, '2026-07-31 11:39:03.192'),
(2, 'lkjl', 'lkjl', 'no_conflict', '[]', 1, '2026-07-31 11:45:10.476'),
(3, 'hhg', 'lkjl', 'no_conflict', '[]', 1, '2026-07-31 11:45:18.902'),
(4, 'hhg', 'lkjl', 'no_conflict', '[]', 1, '2026-07-31 11:45:19.841'),
(5, 'hhg', 'lkjl', 'no_conflict', '[]', 1, '2026-07-31 11:45:20.283'),
(6, 'hhg', 'lkjl', 'no_conflict', '[]', 1, '2026-07-31 11:45:20.523'),
(7, 'hhg', 'lkjl', 'no_conflict', '[]', 1, '2026-07-31 11:45:24.954'),
(8, 'hgg', 'khk', 'conflict', '[{\"id\": 86, \"name\": \"hgg\", \"type\": \"client\", \"details\": \"g2gmail.com\"}, {\"id\": 85, \"name\": \"seth\", \"type\": \"matter\", \"details\": \"Case #MT-00010 | Client: hgg | Opposing: N/A\"}, {\"id\": 86, \"name\": \"er\", \"type\": \"matter\", \"details\": \"Case #MT-00011 | Client: hgg | Opposing: N/A\"}]', 1, '2026-07-31 11:45:35.221'),
(9, 'Alex Miller', '', 'conflict', '[{\"id\": 1, \"name\": \"Sarah mitchell\", \"type\": \"client\", \"details\": \"client@vktori.com\"}, {\"id\": 9, \"name\": \"Gill victoria Cabler Sampson\", \"type\": \"client\", \"details\": \"gillvictoriacablersampson@placeholder.local\"}, {\"id\": 10, \"name\": \"Kathy McMillan-Blake\", \"type\": \"client\", \"details\": \"kathymcmillanblake@placeholder.local\"}, {\"id\": 11, \"name\": \"Mohamed Aaron Lamin\", \"type\": \"client\", \"details\": \"mohamedaaronlamin@placeholder.local\"}, {\"id\": 12, \"name\": \"John Alvin McKinney\", \"type\": \"client\", \"details\": \"johnalvinmckinney@placeholder.local\"}, {\"id\": 13, \"name\": \"DMG Wellness\", \"type\": \"client\", \"details\": \"dmgwellness@placeholder.local\"}, {\"id\": 14, \"name\": \"Abdul Sesay\", \"type\": \"client\", \"details\": \"abdulsesay@placeholder.local\"}, {\"id\": 15, \"name\": \"Ibrahim Daramy\", \"type\": \"client\", \"details\": \"ibrahimdaramy@placeholder.local\"}, {\"id\": 16, \"name\": \"Aliyah Wilson\", \"type\": \"client\", \"details\": \"aliyahwilson@placeholder.local\"}, {\"id\": 17, \"name\": \"Sheila Jones\", \"type\": \"client\", \"details\": \"sheilajones@placeholder.local\"}, {\"id\": 18, \"name\": \"Lovelace Abdullah\", \"type\": \"client\", \"details\": \"lovelaceabdullah@placeholder.local\"}, {\"id\": 19, \"name\": \"Erika Lillian Aldridge\", \"type\": \"client\", \"details\": \"erikalillianaldridge@placeholder.local\"}, {\"id\": 20, \"name\": \"Idrisa Kallay\", \"type\": \"client\", \"details\": \"idrisakallay@gmail.com\"}, {\"id\": 21, \"name\": \"Sample Lead\", \"type\": \"client\", \"details\": \"lead@example.com\"}, {\"id\": 22, \"name\": \"Sample Leads\", \"type\": \"client\", \"details\": \"lead@example.com\"}, {\"id\": 25, \"name\": \"Sourabh\", \"type\": \"client\", \"details\": \"s@gmail.com\"}, {\"id\": 86, \"name\": \"hgg\", \"type\": \"client\", \"details\": \"g2gmail.com\"}, {\"id\": 88, \"name\": \"Lavern Levy Upton\", \"type\": \"client\", \"details\": \"henrylaverne11@yahoo.com\"}, {\"id\": 89, \"name\": \"john smith\", \"type\": \"client\", \"details\": \"johnsmith@gmail.com\"}, {\"id\": 91, \"name\": \"test john\", \"type\": \"client\", \"details\": \"testjohn@gmail.com\"}, {\"id\": 92, \"name\": \"dfgh dfghj\", \"type\": \"client\", \"details\": \"fghj@gmail.com\"}, {\"id\": 93, \"name\": \"Rey Mysterio\", \"type\": \"client\", \"details\": \"Rey@gmail.com\"}, {\"id\": 8, \"name\": \"Limited Scope Representation Wrongful Death in Care Facility\", \"type\": \"matter\", \"details\": \"Case #00003-McMillan-Blake | Client: Kathy McMillan-Blake | Opposing: N/A\"}, {\"id\": 11, \"name\": \"Breach of Commerical Lease Agreement\", \"type\": \"matter\", \"details\": \"Case #00006-DMG Wellness | Client: DMG Wellness | Opposing: N/A\"}, {\"id\": 12, \"name\": \"Property Damage Claim\", \"type\": \"matter\", \"details\": \"Case #00007-Sesay | Client: Abdul Sesay | Opposing: N/A\"}, {\"id\": 13, \"name\": \"Ibrahim Daramy vs. Luv Car Wash Group\", \"type\": \"matter\", \"details\": \"Case #00008-Daramy | Client: Ibrahim Daramy | Opposing: N/A\"}, {\"id\": 14, \"name\": \"Aliyah Wilson vs. CDCR \", \"type\": \"matter\", \"details\": \"Case #00009-Wilson | Client: Aliyah Wilson | Opposing: N/A\"}, {\"id\": 15, \"name\": \"Sheila Jones vs. Western Dental\", \"type\": \"matter\", \"details\": \"Case #00010-Jones | Client: Sheila Jones | Opposing: N/A\"}, {\"id\": 17, \"name\": \"Lovelace Abdullah vs. Veterans Health\", \"type\": \"matter\", \"details\": \"Case #00012-Buck | Client: Lovelace Abdullah | Opposing: N/A\"}, {\"id\": 20, \"name\": \"Idrisa Kallay vs. Evingi Toto (Minor)\", \"type\": \"matter\", \"details\": \"Case #00015-Kallay | Client: Idrisa Kallay | Opposing: N/A\"}, {\"id\": 22, \"name\": \"VkTori\", \"type\": \"matter\", \"details\": \"Case #MT-00009 | Client: Sarah mitchell | Opposing: Witness\"}, {\"id\": 85, \"name\": \"seth\", \"type\": \"matter\", \"details\": \"Case #MT-00010 | Client: hgg | Opposing: N/A\"}, {\"id\": 86, \"name\": \"er\", \"type\": \"matter\", \"details\": \"Case #MT-00011 | Client: hgg | Opposing: N/A\"}, {\"id\": 87, \"name\": \"jhj\", \"type\": \"matter\", \"details\": \"Case #MT-00012 | Client: Sourabh | Opposing: N/A\"}, {\"id\": 88, \"name\": \"gfh\", \"type\": \"matter\", \"details\": \"Case #MT-00013 | Client: Sample Leads | Opposing: N/A\"}, {\"id\": 89, \"name\": \"testtt\", \"type\": \"matter\", \"details\": \"Case #MT-00014 | Client: Sourabh | Opposing: N/A\"}, {\"id\": 90, \"name\": \"Lavern Levy  Upton vs. Dolphin Hotel Management\", \"type\": \"matter\", \"details\": \"Case #MT-00015 | Client: Lavern Levy Upton | Opposing: N/A\"}, {\"id\": 91, \"name\": \"john1\", \"type\": \"matter\", \"details\": \"Case #PI-2026-0016 | Client: john smith | Opposing: N/A\"}, {\"id\": 92, \"name\": \"John\", \"type\": \"matter\", \"details\": \"Case #PR-2026-0017 | Client: john smith | Opposing: N/A\"}, {\"id\": 2, \"name\": \"Sample Lead\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Divorce\"}, {\"id\": 3, \"name\": \"rygdc\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Creative Law\"}, {\"id\": 4, \"name\": \"Client First\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Unlawful Detainer\"}, {\"id\": 5, \"name\": \"Jame Lead\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Civil Litigation\"}, {\"id\": 6, \"name\": \"Lena\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Car accident / injury\"}, {\"id\": 7, \"name\": \"Alex Miller\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Housing conditions / landlord issue\"}, {\"id\": 11, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nClient Notes – T...\"}, {\"id\": 12, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nLetter of Repres...\"}, {\"id\": 13, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nCopy of invitati...\"}, {\"id\": 18, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nTo date the oppo...\"}, {\"id\": 19, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 26, ...\"}, {\"id\": 20, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 27, ...\"}, {\"id\": 21, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\n​Public Records ...\"}, {\"id\": 22, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nRequest for Publ...\"}, {\"id\": 24, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nText sent to Cli...\"}, {\"id\": 25, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Called to obtain copies of treatment logs and protocols. Left ma essage on voicemail for medical rec...\"}, {\"id\": 26, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Called to obtain fax or email address in order to obtain medical records. Sonia Prieto is the Medica...\"}, {\"id\": 27, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Email sent to Medical Records Director Sonia Prieto requesting the decedent\'s medical records and tr...\"}, {\"id\": 28, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sonia, the Director of Medical records said she is in receipt of my email and will respond shortly.\\n...\"}, {\"id\": 29, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sent client a text message requesting a copy of the death certificate.\\n\\n--- IMPORT METADATA ---\\nOrig...\"}, {\"id\": 30, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Left a message on voicemail with Stark Solutions LLC to speak with Aarika Pardino, DMSc\\n\\n--- IMPORT ...\"}, {\"id\": 31, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sent email to Medical expert to place her on notice that case is schedule for pleadings on 1/21/26\\n\\n...\"}, {\"id\": 32, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Dear Kathy McMillan-Blake,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you f...\"}, {\"id\": 33, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"Left a message with Secretary Michelle for Mr. Koonce to discuss a possible settlement.\\n\\n--- IMPORT ...\"}, {\"id\": 34, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"Demand Letter emailed to S. Sweeney, Counsel for the defendant, contact provided by the Plaintiff.\\n\\n...\"}, {\"id\": 35, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Dear Sheila Jones,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"}, {\"id\": 36, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Nadia Vann left message on vm 323.408.0960\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"}, {\"id\": 37, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Nadia Vann left message on vm 562.579.9567\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"}, {\"id\": 38, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Client to inquire about facts of the case and to request access to pictures she shared from h...\"}, {\"id\": 39, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Reached out to Potential Medical Expert for Advise on Guidance on the case\\n\\n--- IMPORT METADATA ---\\n...\"}, {\"id\": 40, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"An invitation to settlement negotiations was sent to the Frank Law group attention to Gregory Koonce...\"}, {\"id\": 42, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"Good morning, Ibrahim,\\n\\nI hope you’re having a good week.\\n\\nI wanted to provide you with a brief week...\"}, {\"id\": 43, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Good morning, Aaliyah,\\n\\nI hope you are doing well.\\n\\nI wanted to provide you with a brief status upda...\"}, {\"id\": 44, \"name\": \"Message in Matter 00007-Sesay\", \"type\": \"communication\", \"details\": \"Good morning, Mr. Sesay,\\n\\nI hope you are doing well. I wanted to provide you with a brief status upd...\"}, {\"id\": 45, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Dear Ms Abdullah,\\n\\nYour bill is ready. You can see your account summary below. You may make payment ...\"}, {\"id\": 46, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Dear Ms. Abdullah,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"}, {\"id\": 47, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Received an email from CDR\'s counsel acknowledging us as counsel for Aliyah Wilson.\\n\\n--- IMPORT META...\"}, {\"id\": 48, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Sent email responding to Counsel\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nC...\"}, {\"id\": 50, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Re: upcoming mediation:\\nBarbara Pepi\\nEEO Specialist\\nCell: 858-232-1982\\n\\n--- IMPORT ME...\"}, {\"id\": 51, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Bryan Reid\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio Uni...\"}, {\"id\": 52, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Peter\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio UniqueId...\"}, {\"id\": 53, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Counsel,\\n\\nI recently left messages for both of you regarding this matter and am following up in writ...\"}, {\"id\": 54, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Spoke with Peter regarding MTS/Demurrer. We discussed possible policy limts but he did not disclose ...\"}, {\"id\": 55, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Texted client to advise her that I spoke to Opposing counsel and advised that the Plaintiff seeks 22...\"}, {\"id\": 56, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Sent request to Getem for Skip Tracing of the Corporate Entity\\n\\n--- IMPORT METADATA ---\\nOriginal Sen...\"}, {\"id\": 63, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"Dear Mr. Koonce,\\n\\nI hope you are well.\\n\\nI write regarding the DMG Wellness matter. After further dis...\"}]', 1, '2026-08-02 12:04:04.853'),
(10, 'Alex Miller', '', 'conflict', '[{\"id\": 1, \"name\": \"Sarah mitchell\", \"type\": \"client\", \"details\": \"client@vktori.com\"}, {\"id\": 9, \"name\": \"Gill victoria Cabler Sampson\", \"type\": \"client\", \"details\": \"gillvictoriacablersampson@placeholder.local\"}, {\"id\": 10, \"name\": \"Kathy McMillan-Blake\", \"type\": \"client\", \"details\": \"kathymcmillanblake@placeholder.local\"}, {\"id\": 11, \"name\": \"Mohamed Aaron Lamin\", \"type\": \"client\", \"details\": \"mohamedaaronlamin@placeholder.local\"}, {\"id\": 12, \"name\": \"John Alvin McKinney\", \"type\": \"client\", \"details\": \"johnalvinmckinney@placeholder.local\"}, {\"id\": 13, \"name\": \"DMG Wellness\", \"type\": \"client\", \"details\": \"dmgwellness@placeholder.local\"}, {\"id\": 14, \"name\": \"Abdul Sesay\", \"type\": \"client\", \"details\": \"abdulsesay@placeholder.local\"}, {\"id\": 15, \"name\": \"Ibrahim Daramy\", \"type\": \"client\", \"details\": \"ibrahimdaramy@placeholder.local\"}, {\"id\": 16, \"name\": \"Aliyah Wilson\", \"type\": \"client\", \"details\": \"aliyahwilson@placeholder.local\"}, {\"id\": 17, \"name\": \"Sheila Jones\", \"type\": \"client\", \"details\": \"sheilajones@placeholder.local\"}, {\"id\": 18, \"name\": \"Lovelace Abdullah\", \"type\": \"client\", \"details\": \"lovelaceabdullah@placeholder.local\"}, {\"id\": 19, \"name\": \"Erika Lillian Aldridge\", \"type\": \"client\", \"details\": \"erikalillianaldridge@placeholder.local\"}, {\"id\": 20, \"name\": \"Idrisa Kallay\", \"type\": \"client\", \"details\": \"idrisakallay@gmail.com\"}, {\"id\": 21, \"name\": \"Sample Lead\", \"type\": \"client\", \"details\": \"lead@example.com\"}, {\"id\": 22, \"name\": \"Sample Leads\", \"type\": \"client\", \"details\": \"lead@example.com\"}, {\"id\": 25, \"name\": \"Sourabh\", \"type\": \"client\", \"details\": \"s@gmail.com\"}, {\"id\": 86, \"name\": \"hgg\", \"type\": \"client\", \"details\": \"g2gmail.com\"}, {\"id\": 88, \"name\": \"Lavern Levy Upton\", \"type\": \"client\", \"details\": \"henrylaverne11@yahoo.com\"}, {\"id\": 89, \"name\": \"john smith\", \"type\": \"client\", \"details\": \"johnsmith@gmail.com\"}, {\"id\": 91, \"name\": \"test john\", \"type\": \"client\", \"details\": \"testjohn@gmail.com\"}, {\"id\": 92, \"name\": \"dfgh dfghj\", \"type\": \"client\", \"details\": \"fghj@gmail.com\"}, {\"id\": 93, \"name\": \"Rey Mysterio\", \"type\": \"client\", \"details\": \"Rey@gmail.com\"}, {\"id\": 94, \"name\": \"Alex Miller\", \"type\": \"client\", \"details\": \"alex.miller@example.com\"}, {\"id\": 8, \"name\": \"Limited Scope Representation Wrongful Death in Care Facility\", \"type\": \"matter\", \"details\": \"Case #00003-McMillan-Blake | Client: Kathy McMillan-Blake | Opposing: N/A\"}, {\"id\": 11, \"name\": \"Breach of Commerical Lease Agreement\", \"type\": \"matter\", \"details\": \"Case #00006-DMG Wellness | Client: DMG Wellness | Opposing: N/A\"}, {\"id\": 12, \"name\": \"Property Damage Claim\", \"type\": \"matter\", \"details\": \"Case #00007-Sesay | Client: Abdul Sesay | Opposing: N/A\"}, {\"id\": 13, \"name\": \"Ibrahim Daramy vs. Luv Car Wash Group\", \"type\": \"matter\", \"details\": \"Case #00008-Daramy | Client: Ibrahim Daramy | Opposing: N/A\"}, {\"id\": 14, \"name\": \"Aliyah Wilson vs. CDCR \", \"type\": \"matter\", \"details\": \"Case #00009-Wilson | Client: Aliyah Wilson | Opposing: N/A\"}, {\"id\": 15, \"name\": \"Sheila Jones vs. Western Dental\", \"type\": \"matter\", \"details\": \"Case #00010-Jones | Client: Sheila Jones | Opposing: N/A\"}, {\"id\": 17, \"name\": \"Lovelace Abdullah vs. Veterans Health\", \"type\": \"matter\", \"details\": \"Case #00012-Buck | Client: Lovelace Abdullah | Opposing: N/A\"}, {\"id\": 20, \"name\": \"Idrisa Kallay vs. Evingi Toto (Minor)\", \"type\": \"matter\", \"details\": \"Case #00015-Kallay | Client: Idrisa Kallay | Opposing: N/A\"}, {\"id\": 22, \"name\": \"VkTori\", \"type\": \"matter\", \"details\": \"Case #MT-00009 | Client: Sarah mitchell | Opposing: Witness\"}, {\"id\": 85, \"name\": \"seth\", \"type\": \"matter\", \"details\": \"Case #MT-00010 | Client: hgg | Opposing: N/A\"}, {\"id\": 86, \"name\": \"er\", \"type\": \"matter\", \"details\": \"Case #MT-00011 | Client: hgg | Opposing: N/A\"}, {\"id\": 87, \"name\": \"jhj\", \"type\": \"matter\", \"details\": \"Case #MT-00012 | Client: Sourabh | Opposing: N/A\"}, {\"id\": 88, \"name\": \"gfh\", \"type\": \"matter\", \"details\": \"Case #MT-00013 | Client: Sample Leads | Opposing: N/A\"}, {\"id\": 89, \"name\": \"testtt\", \"type\": \"matter\", \"details\": \"Case #MT-00014 | Client: Sourabh | Opposing: N/A\"}, {\"id\": 90, \"name\": \"Lavern Levy  Upton vs. Dolphin Hotel Management\", \"type\": \"matter\", \"details\": \"Case #MT-00015 | Client: Lavern Levy Upton | Opposing: N/A\"}, {\"id\": 91, \"name\": \"john1\", \"type\": \"matter\", \"details\": \"Case #PI-2026-0016 | Client: john smith | Opposing: N/A\"}, {\"id\": 92, \"name\": \"John\", \"type\": \"matter\", \"details\": \"Case #PR-2026-0017 | Client: john smith | Opposing: N/A\"}, {\"id\": 93, \"name\": \"Alex Miller - Housing conditions / landlord issue\", \"type\": \"matter\", \"details\": \"Case #HO-2026-0018 | Client: Alex Miller | Opposing: N/A\"}, {\"id\": 2, \"name\": \"Sample Lead\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Divorce\"}, {\"id\": 3, \"name\": \"rygdc\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Creative Law\"}, {\"id\": 4, \"name\": \"Client First\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Unlawful Detainer\"}, {\"id\": 5, \"name\": \"Jame Lead\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Civil Litigation\"}, {\"id\": 6, \"name\": \"Lena\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Car accident / injury\"}, {\"id\": 7, \"name\": \"Alex Miller\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Housing conditions / landlord issue\"}, {\"id\": 11, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nClient Notes – T...\"}, {\"id\": 12, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nLetter of Repres...\"}, {\"id\": 13, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nCopy of invitati...\"}, {\"id\": 18, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nTo date the oppo...\"}, {\"id\": 19, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 26, ...\"}, {\"id\": 20, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 27, ...\"}, {\"id\": 21, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\n​Public Records ...\"}, {\"id\": 22, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nRequest for Publ...\"}, {\"id\": 24, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nText sent to Cli...\"}, {\"id\": 25, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Called to obtain copies of treatment logs and protocols. Left ma essage on voicemail for medical rec...\"}, {\"id\": 26, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Called to obtain fax or email address in order to obtain medical records. Sonia Prieto is the Medica...\"}, {\"id\": 27, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Email sent to Medical Records Director Sonia Prieto requesting the decedent\'s medical records and tr...\"}, {\"id\": 28, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sonia, the Director of Medical records said she is in receipt of my email and will respond shortly.\\n...\"}, {\"id\": 29, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sent client a text message requesting a copy of the death certificate.\\n\\n--- IMPORT METADATA ---\\nOrig...\"}, {\"id\": 30, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Left a message on voicemail with Stark Solutions LLC to speak with Aarika Pardino, DMSc\\n\\n--- IMPORT ...\"}, {\"id\": 31, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sent email to Medical expert to place her on notice that case is schedule for pleadings on 1/21/26\\n\\n...\"}, {\"id\": 32, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Dear Kathy McMillan-Blake,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you f...\"}, {\"id\": 33, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"Left a message with Secretary Michelle for Mr. Koonce to discuss a possible settlement.\\n\\n--- IMPORT ...\"}, {\"id\": 34, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"Demand Letter emailed to S. Sweeney, Counsel for the defendant, contact provided by the Plaintiff.\\n\\n...\"}, {\"id\": 35, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Dear Sheila Jones,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"}, {\"id\": 36, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Nadia Vann left message on vm 323.408.0960\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"}, {\"id\": 37, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Nadia Vann left message on vm 562.579.9567\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"}, {\"id\": 38, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Client to inquire about facts of the case and to request access to pictures she shared from h...\"}, {\"id\": 39, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Reached out to Potential Medical Expert for Advise on Guidance on the case\\n\\n--- IMPORT METADATA ---\\n...\"}, {\"id\": 40, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"An invitation to settlement negotiations was sent to the Frank Law group attention to Gregory Koonce...\"}, {\"id\": 42, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"Good morning, Ibrahim,\\n\\nI hope you’re having a good week.\\n\\nI wanted to provide you with a brief week...\"}, {\"id\": 43, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Good morning, Aaliyah,\\n\\nI hope you are doing well.\\n\\nI wanted to provide you with a brief status upda...\"}, {\"id\": 44, \"name\": \"Message in Matter 00007-Sesay\", \"type\": \"communication\", \"details\": \"Good morning, Mr. Sesay,\\n\\nI hope you are doing well. I wanted to provide you with a brief status upd...\"}, {\"id\": 45, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Dear Ms Abdullah,\\n\\nYour bill is ready. You can see your account summary below. You may make payment ...\"}, {\"id\": 46, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Dear Ms. Abdullah,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"}, {\"id\": 47, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Received an email from CDR\'s counsel acknowledging us as counsel for Aliyah Wilson.\\n\\n--- IMPORT META...\"}, {\"id\": 48, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Sent email responding to Counsel\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nC...\"}, {\"id\": 50, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Re: upcoming mediation:\\nBarbara Pepi\\nEEO Specialist\\nCell: 858-232-1982\\n\\n--- IMPORT ME...\"}, {\"id\": 51, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Bryan Reid\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio Uni...\"}, {\"id\": 52, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Peter\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio UniqueId...\"}, {\"id\": 53, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Counsel,\\n\\nI recently left messages for both of you regarding this matter and am following up in writ...\"}, {\"id\": 54, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Spoke with Peter regarding MTS/Demurrer. We discussed possible policy limts but he did not disclose ...\"}, {\"id\": 55, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Texted client to advise her that I spoke to Opposing counsel and advised that the Plaintiff seeks 22...\"}, {\"id\": 56, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Sent request to Getem for Skip Tracing of the Corporate Entity\\n\\n--- IMPORT METADATA ---\\nOriginal Sen...\"}, {\"id\": 63, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"Dear Mr. Koonce,\\n\\nI hope you are well.\\n\\nI write regarding the DMG Wellness matter. After further dis...\"}]', 1, '2026-08-02 12:26:24.774'),
(11, 'Lena', '', 'conflict', '[{\"id\": 1, \"name\": \"Sarah mitchell\", \"type\": \"client\", \"details\": \"client@vktori.com\"}, {\"id\": 9, \"name\": \"Gill victoria Cabler Sampson\", \"type\": \"client\", \"details\": \"gillvictoriacablersampson@placeholder.local\"}, {\"id\": 10, \"name\": \"Kathy McMillan-Blake\", \"type\": \"client\", \"details\": \"kathymcmillanblake@placeholder.local\"}, {\"id\": 11, \"name\": \"Mohamed Aaron Lamin\", \"type\": \"client\", \"details\": \"mohamedaaronlamin@placeholder.local\"}, {\"id\": 12, \"name\": \"John Alvin McKinney\", \"type\": \"client\", \"details\": \"johnalvinmckinney@placeholder.local\"}, {\"id\": 13, \"name\": \"DMG Wellness\", \"type\": \"client\", \"details\": \"dmgwellness@placeholder.local\"}, {\"id\": 14, \"name\": \"Abdul Sesay\", \"type\": \"client\", \"details\": \"abdulsesay@placeholder.local\"}, {\"id\": 15, \"name\": \"Ibrahim Daramy\", \"type\": \"client\", \"details\": \"ibrahimdaramy@placeholder.local\"}, {\"id\": 16, \"name\": \"Aliyah Wilson\", \"type\": \"client\", \"details\": \"aliyahwilson@placeholder.local\"}, {\"id\": 17, \"name\": \"Sheila Jones\", \"type\": \"client\", \"details\": \"sheilajones@placeholder.local\"}, {\"id\": 18, \"name\": \"Lovelace Abdullah\", \"type\": \"client\", \"details\": \"lovelaceabdullah@placeholder.local\"}, {\"id\": 19, \"name\": \"Erika Lillian Aldridge\", \"type\": \"client\", \"details\": \"erikalillianaldridge@placeholder.local\"}, {\"id\": 20, \"name\": \"Idrisa Kallay\", \"type\": \"client\", \"details\": \"idrisakallay@gmail.com\"}, {\"id\": 21, \"name\": \"Sample Lead\", \"type\": \"client\", \"details\": \"lead@example.com\"}, {\"id\": 22, \"name\": \"Sample Leads\", \"type\": \"client\", \"details\": \"lead@example.com\"}, {\"id\": 25, \"name\": \"Sourabh\", \"type\": \"client\", \"details\": \"s@gmail.com\"}, {\"id\": 86, \"name\": \"hgg\", \"type\": \"client\", \"details\": \"g2gmail.com\"}, {\"id\": 88, \"name\": \"Lavern Levy Upton\", \"type\": \"client\", \"details\": \"henrylaverne11@yahoo.com\"}, {\"id\": 89, \"name\": \"john smith\", \"type\": \"client\", \"details\": \"johnsmith@gmail.com\"}, {\"id\": 91, \"name\": \"test john\", \"type\": \"client\", \"details\": \"testjohn@gmail.com\"}, {\"id\": 92, \"name\": \"dfgh dfghj\", \"type\": \"client\", \"details\": \"fghj@gmail.com\"}, {\"id\": 93, \"name\": \"Rey Mysterio\", \"type\": \"client\", \"details\": \"Rey@gmail.com\"}, {\"id\": 94, \"name\": \"Alex Miller\", \"type\": \"client\", \"details\": \"alex.miller@example.com\"}, {\"id\": 8, \"name\": \"Limited Scope Representation Wrongful Death in Care Facility\", \"type\": \"matter\", \"details\": \"Case #00003-McMillan-Blake | Client: Kathy McMillan-Blake | Opposing: N/A\"}, {\"id\": 11, \"name\": \"Breach of Commerical Lease Agreement\", \"type\": \"matter\", \"details\": \"Case #00006-DMG Wellness | Client: DMG Wellness | Opposing: N/A\"}, {\"id\": 12, \"name\": \"Property Damage Claim\", \"type\": \"matter\", \"details\": \"Case #00007-Sesay | Client: Abdul Sesay | Opposing: N/A\"}, {\"id\": 13, \"name\": \"Ibrahim Daramy vs. Luv Car Wash Group\", \"type\": \"matter\", \"details\": \"Case #00008-Daramy | Client: Ibrahim Daramy | Opposing: N/A\"}, {\"id\": 14, \"name\": \"Aliyah Wilson vs. CDCR \", \"type\": \"matter\", \"details\": \"Case #00009-Wilson | Client: Aliyah Wilson | Opposing: N/A\"}, {\"id\": 15, \"name\": \"Sheila Jones vs. Western Dental\", \"type\": \"matter\", \"details\": \"Case #00010-Jones | Client: Sheila Jones | Opposing: N/A\"}, {\"id\": 17, \"name\": \"Lovelace Abdullah vs. Veterans Health\", \"type\": \"matter\", \"details\": \"Case #00012-Buck | Client: Lovelace Abdullah | Opposing: N/A\"}, {\"id\": 20, \"name\": \"Idrisa Kallay vs. Evingi Toto (Minor)\", \"type\": \"matter\", \"details\": \"Case #00015-Kallay | Client: Idrisa Kallay | Opposing: N/A\"}, {\"id\": 22, \"name\": \"VkTori\", \"type\": \"matter\", \"details\": \"Case #MT-00009 | Client: Sarah mitchell | Opposing: Witness\"}, {\"id\": 85, \"name\": \"seth\", \"type\": \"matter\", \"details\": \"Case #MT-00010 | Client: hgg | Opposing: N/A\"}, {\"id\": 86, \"name\": \"er\", \"type\": \"matter\", \"details\": \"Case #MT-00011 | Client: hgg | Opposing: N/A\"}, {\"id\": 87, \"name\": \"jhj\", \"type\": \"matter\", \"details\": \"Case #MT-00012 | Client: Sourabh | Opposing: N/A\"}, {\"id\": 88, \"name\": \"gfh\", \"type\": \"matter\", \"details\": \"Case #MT-00013 | Client: Sample Leads | Opposing: N/A\"}, {\"id\": 89, \"name\": \"testtt\", \"type\": \"matter\", \"details\": \"Case #MT-00014 | Client: Sourabh | Opposing: N/A\"}, {\"id\": 90, \"name\": \"Lavern Levy  Upton vs. Dolphin Hotel Management\", \"type\": \"matter\", \"details\": \"Case #MT-00015 | Client: Lavern Levy Upton | Opposing: N/A\"}, {\"id\": 91, \"name\": \"john1\", \"type\": \"matter\", \"details\": \"Case #PI-2026-0016 | Client: john smith | Opposing: N/A\"}, {\"id\": 92, \"name\": \"John\", \"type\": \"matter\", \"details\": \"Case #PR-2026-0017 | Client: john smith | Opposing: N/A\"}, {\"id\": 93, \"name\": \"Alex Miller - Housing conditions / landlord issue\", \"type\": \"matter\", \"details\": \"Case #HO-2026-0018 | Client: Alex Miller | Opposing: N/A\"}, {\"id\": 2, \"name\": \"Sample Lead\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Divorce\"}, {\"id\": 3, \"name\": \"rygdc\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Creative Law\"}, {\"id\": 4, \"name\": \"Client First\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Unlawful Detainer\"}, {\"id\": 5, \"name\": \"Jame Lead\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Civil Litigation\"}, {\"id\": 6, \"name\": \"Lena\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Car accident / injury\"}, {\"id\": 7, \"name\": \"Alex Miller\", \"type\": \"lead\", \"details\": \"Source: Lead | Interest: Housing conditions / landlord issue\"}, {\"id\": 11, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nClient Notes – T...\"}, {\"id\": 12, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nLetter of Repres...\"}, {\"id\": 13, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nCopy of invitati...\"}, {\"id\": 18, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nTo date the oppo...\"}, {\"id\": 19, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 26, ...\"}, {\"id\": 20, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 27, ...\"}, {\"id\": 21, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\n​Public Records ...\"}, {\"id\": 22, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nRequest for Publ...\"}, {\"id\": 24, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nText sent to Cli...\"}, {\"id\": 25, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Called to obtain copies of treatment logs and protocols. Left ma essage on voicemail for medical rec...\"}, {\"id\": 26, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Called to obtain fax or email address in order to obtain medical records. Sonia Prieto is the Medica...\"}, {\"id\": 27, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Email sent to Medical Records Director Sonia Prieto requesting the decedent\'s medical records and tr...\"}, {\"id\": 28, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sonia, the Director of Medical records said she is in receipt of my email and will respond shortly.\\n...\"}, {\"id\": 29, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sent client a text message requesting a copy of the death certificate.\\n\\n--- IMPORT METADATA ---\\nOrig...\"}, {\"id\": 30, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Left a message on voicemail with Stark Solutions LLC to speak with Aarika Pardino, DMSc\\n\\n--- IMPORT ...\"}, {\"id\": 31, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Sent email to Medical expert to place her on notice that case is schedule for pleadings on 1/21/26\\n\\n...\"}, {\"id\": 32, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Dear Kathy McMillan-Blake,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you f...\"}, {\"id\": 33, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"Left a message with Secretary Michelle for Mr. Koonce to discuss a possible settlement.\\n\\n--- IMPORT ...\"}, {\"id\": 34, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"Demand Letter emailed to S. Sweeney, Counsel for the defendant, contact provided by the Plaintiff.\\n\\n...\"}, {\"id\": 35, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Dear Sheila Jones,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"}, {\"id\": 36, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Nadia Vann left message on vm 323.408.0960\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"}, {\"id\": 37, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Nadia Vann left message on vm 562.579.9567\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"}, {\"id\": 38, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Called Client to inquire about facts of the case and to request access to pictures she shared from h...\"}, {\"id\": 39, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Reached out to Potential Medical Expert for Advise on Guidance on the case\\n\\n--- IMPORT METADATA ---\\n...\"}, {\"id\": 40, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"An invitation to settlement negotiations was sent to the Frank Law group attention to Gregory Koonce...\"}, {\"id\": 42, \"name\": \"Message in Matter 00008-Daramy\", \"type\": \"communication\", \"details\": \"Good morning, Ibrahim,\\n\\nI hope you’re having a good week.\\n\\nI wanted to provide you with a brief week...\"}, {\"id\": 43, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Good morning, Aaliyah,\\n\\nI hope you are doing well.\\n\\nI wanted to provide you with a brief status upda...\"}, {\"id\": 44, \"name\": \"Message in Matter 00007-Sesay\", \"type\": \"communication\", \"details\": \"Good morning, Mr. Sesay,\\n\\nI hope you are doing well. I wanted to provide you with a brief status upd...\"}, {\"id\": 45, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Dear Ms Abdullah,\\n\\nYour bill is ready. You can see your account summary below. You may make payment ...\"}, {\"id\": 46, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Dear Ms. Abdullah,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"}, {\"id\": 47, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Received an email from CDR\'s counsel acknowledging us as counsel for Aliyah Wilson.\\n\\n--- IMPORT META...\"}, {\"id\": 48, \"name\": \"Message in Matter 00009-Wilson\", \"type\": \"communication\", \"details\": \"Sent email responding to Counsel\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nC...\"}, {\"id\": 50, \"name\": \"Message in Matter 00012-Buck\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Re: upcoming mediation:\\nBarbara Pepi\\nEEO Specialist\\nCell: 858-232-1982\\n\\n--- IMPORT ME...\"}, {\"id\": 51, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Bryan Reid\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio Uni...\"}, {\"id\": 52, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Lmsg on vm for Peter\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio UniqueId...\"}, {\"id\": 53, \"name\": \"Message in Matter 00003-McMillan-Blake\", \"type\": \"communication\", \"details\": \"Counsel,\\n\\nI recently left messages for both of you regarding this matter and am following up in writ...\"}, {\"id\": 54, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Spoke with Peter regarding MTS/Demurrer. We discussed possible policy limts but he did not disclose ...\"}, {\"id\": 55, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Texted client to advise her that I spoke to Opposing counsel and advised that the Plaintiff seeks 22...\"}, {\"id\": 56, \"name\": \"Message in Matter 00010-Jones\", \"type\": \"communication\", \"details\": \"Sent request to Getem for Skip Tracing of the Corporate Entity\\n\\n--- IMPORT METADATA ---\\nOriginal Sen...\"}, {\"id\": 63, \"name\": \"Message in Matter 00006-DMG Wellness\", \"type\": \"communication\", \"details\": \"Dear Mr. Koonce,\\n\\nI hope you are well.\\n\\nI write regarding the DMG Wellness matter. After further dis...\"}]', 1, '2026-08-02 12:26:36.522');
INSERT INTO `conflict_checks` (`id`, `prospective_client_name`, `opposing_party_name`, `result`, `matches`, `created_by_user_id`, `created_at`) VALUES
(12, 'TsBSwbnnLcWxsHXUM', '', 'conflict', '[{\"type\":\"client\",\"id\":1,\"name\":\"Sarah mitchell\",\"details\":\"client@vktori.com\"},{\"type\":\"client\",\"id\":9,\"name\":\"Gill victoria Cabler Sampson\",\"details\":\"gillvictoriacablersampson@placeholder.local\"},{\"type\":\"client\",\"id\":10,\"name\":\"Kathy McMillan-Blake\",\"details\":\"kathymcmillanblake@placeholder.local\"},{\"type\":\"client\",\"id\":11,\"name\":\"Mohamed Aaron Lamin\",\"details\":\"mohamedaaronlamin@placeholder.local\"},{\"type\":\"client\",\"id\":12,\"name\":\"John Alvin McKinney\",\"details\":\"johnalvinmckinney@placeholder.local\"},{\"type\":\"client\",\"id\":13,\"name\":\"DMG Wellness\",\"details\":\"dmgwellness@placeholder.local\"},{\"type\":\"client\",\"id\":14,\"name\":\"Abdul Sesay\",\"details\":\"abdulsesay@placeholder.local\"},{\"type\":\"client\",\"id\":15,\"name\":\"Ibrahim Daramy\",\"details\":\"ibrahimdaramy@placeholder.local\"},{\"type\":\"client\",\"id\":16,\"name\":\"Aliyah Wilson\",\"details\":\"aliyahwilson@placeholder.local\"},{\"type\":\"client\",\"id\":17,\"name\":\"Sheila Jones\",\"details\":\"sheilajones@placeholder.local\"},{\"type\":\"client\",\"id\":18,\"name\":\"Lovelace Abdullah\",\"details\":\"lovelaceabdullah@placeholder.local\"},{\"type\":\"client\",\"id\":19,\"name\":\"Erika Lillian Aldridge\",\"details\":\"erikalillianaldridge@placeholder.local\"},{\"type\":\"client\",\"id\":20,\"name\":\"Idrisa Kallay\",\"details\":\"idrisakallay@gmail.com\"},{\"type\":\"client\",\"id\":22,\"name\":\"Sample Leads\",\"details\":\"lead@example.com\"},{\"type\":\"client\",\"id\":86,\"name\":\"hgg hgj\",\"details\":\"g2gmail.com\"},{\"type\":\"client\",\"id\":88,\"name\":\"Lavern Levy Upton\",\"details\":\"henrylaverne11@yahoo.com\"},{\"type\":\"client\",\"id\":100,\"name\":\"Azi Jegbefume\",\"details\":\"realnameisazi@gmail.com\"},{\"type\":\"matter\",\"id\":8,\"name\":\"Limited Scope Representation Wrongful Death in Care Facility\",\"details\":\"Case #00003-McMillan-Blake | Client: Kathy McMillan-Blake | Opposing: N/A\"},{\"type\":\"matter\",\"id\":11,\"name\":\"Breach of Commerical Lease Agreement\",\"details\":\"Case #00006-DMG Wellness | Client: DMG Wellness | Opposing: N/A\"},{\"type\":\"matter\",\"id\":12,\"name\":\"Property Damage Claim\",\"details\":\"Case #00007-Sesay | Client: Abdul Sesay | Opposing: N/A\"},{\"type\":\"matter\",\"id\":13,\"name\":\"Ibrahim Daramy vs. Luv Car Wash Group\",\"details\":\"Case #00008-Daramy | Client: Ibrahim Daramy | Opposing: N/A\"},{\"type\":\"matter\",\"id\":14,\"name\":\"Aliyah Wilson vs. CDCR \",\"details\":\"Case #00009-Wilson | Client: Aliyah Wilson | Opposing: N/A\"},{\"type\":\"matter\",\"id\":15,\"name\":\"Sheila Jones vs. Western Dental\",\"details\":\"Case #00010-Jones | Client: Sheila Jones | Opposing: N/A\"},{\"type\":\"matter\",\"id\":17,\"name\":\"Lovelace Abdullah vs. Veterans Health\",\"details\":\"Case #00012-Buck | Client: Lovelace Abdullah | Opposing: N/A\"},{\"type\":\"matter\",\"id\":20,\"name\":\"Idrisa Kallay vs. Evingi Toto (Minor)\",\"details\":\"Case #00015-Kallay | Client: Idrisa Kallay | Opposing: N/A\"},{\"type\":\"matter\",\"id\":22,\"name\":\"VkTori\",\"details\":\"Case #MT-00009 | Client: Sarah mitchell | Opposing: Witness\"},{\"type\":\"matter\",\"id\":85,\"name\":\"seth\",\"details\":\"Case #MT-00010 | Client: hgg hgj | Opposing: N/A\"},{\"type\":\"matter\",\"id\":86,\"name\":\"er\",\"details\":\"Case #MT-00011 | Client: hgg hgj | Opposing: N/A\"},{\"type\":\"matter\",\"id\":88,\"name\":\"gfh\",\"details\":\"Case #MT-00013 | Client: Sample Leads | Opposing: N/A\"},{\"type\":\"matter\",\"id\":90,\"name\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"details\":\"Case #MT-00015 | Client: Lavern Levy Upton | Opposing: N/A\"},{\"type\":\"matter\",\"id\":94,\"name\":\"tessttttttt\",\"details\":\"Case #PI-2026-0014 | Client: hgg hgj | Opposing: N/A\"},{\"type\":\"matter\",\"id\":95,\"name\":\"Personal Injury 01\",\"details\":\"Case #PI-2026-0015 | Client: Azi Jegbefume | Opposing: N/A\"},{\"type\":\"lead\",\"id\":2,\"name\":\"Sample Lead\",\"details\":\"Source: Lead | Interest: Divorce\"},{\"type\":\"lead\",\"id\":3,\"name\":\"rygdc\",\"details\":\"Source: Lead | Interest: Creative Law\"},{\"type\":\"lead\",\"id\":4,\"name\":\"Client First\",\"details\":\"Source: Lead | Interest: Unlawful Detainer\"},{\"type\":\"lead\",\"id\":5,\"name\":\"Jame Lead\",\"details\":\"Source: Lead | Interest: Civil Litigation\"},{\"type\":\"lead\",\"id\":6,\"name\":\"Lena\",\"details\":\"Source: Lead | Interest: Car accident / injury\"},{\"type\":\"lead\",\"id\":7,\"name\":\"Alex Miller\",\"details\":\"Source: Lead | Interest: Housing conditions / landlord issue\"},{\"type\":\"lead\",\"id\":8,\"name\":\"PIVPMvENtlUHikiyz\",\"details\":\"Source: Lead | Interest: Car accident / injury\"},{\"type\":\"lead\",\"id\":9,\"name\":\"xALNgIWLUfkaJJmAFwSihXV\",\"details\":\"Source: Lead | Interest: Car accident / injury\"},{\"type\":\"lead\",\"id\":10,\"name\":\"vJopsowDJktmvYVdhLgLAVHn\",\"details\":\"Source: Lead | Interest: Personal Injury Advocacy\"},{\"type\":\"lead\",\"id\":11,\"name\":\"TsBSwbnnLcWxsHXUM\",\"details\":\"Source: Lead | Interest: Car accident / injury\"},{\"type\":\"lead\",\"id\":12,\"name\":\"QLngiDnibleEazSkWWo\",\"details\":\"Source: Lead | Interest: Car accident / injury\"},{\"type\":\"lead\",\"id\":13,\"name\":\"dvyVvdDFHEboBOZiGVBB\",\"details\":\"Source: Lead | Interest: Personal Injury Advocacy\"},{\"type\":\"lead\",\"id\":14,\"name\":\"Hannah Melotto\",\"details\":\"Source: Lead | Interest: Injury from a product or device\"},{\"type\":\"lead\",\"id\":15,\"name\":\"Hannah Melotto\",\"details\":\"Source: Lead | Interest: Injury from a product or device\"},{\"type\":\"communication\",\"id\":11,\"name\":\"Message in Matter 00009-Wilson\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nClient Notes – T...\"},{\"type\":\"communication\",\"id\":12,\"name\":\"Message in Matter 00008-Daramy\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nLetter of Repres...\"},{\"type\":\"communication\",\"id\":13,\"name\":\"Message in Matter 00006-DMG Wellness\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nCopy of invitati...\"},{\"type\":\"communication\",\"id\":18,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nTo date the oppo...\"},{\"type\":\"communication\",\"id\":19,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 26, ...\"},{\"type\":\"communication\",\"id\":20,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nOn February 27, ...\"},{\"type\":\"communication\",\"id\":21,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\n​Public Records ...\"},{\"type\":\"communication\",\"id\":22,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nRequest for Publ...\"},{\"type\":\"communication\",\"id\":24,\"name\":\"Message in Matter 00006-DMG Wellness\",\"details\":\"[Imported from Clio]\\nOriginal Author: Victoria Tulsidas, Esq.\\n--------------------\\n\\nText sent to Cli...\"},{\"type\":\"communication\",\"id\":25,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Called to obtain copies of treatment logs and protocols. Left ma essage on voicemail for medical rec...\"},{\"type\":\"communication\",\"id\":26,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Called to obtain fax or email address in order to obtain medical records. Sonia Prieto is the Medica...\"},{\"type\":\"communication\",\"id\":27,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Email sent to Medical Records Director Sonia Prieto requesting the decedent\'s medical records and tr...\"},{\"type\":\"communication\",\"id\":28,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Sonia, the Director of Medical records said she is in receipt of my email and will respond shortly.\\n...\"},{\"type\":\"communication\",\"id\":29,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Sent client a text message requesting a copy of the death certificate.\\n\\n--- IMPORT METADATA ---\\nOrig...\"},{\"type\":\"communication\",\"id\":30,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Left a message on voicemail with Stark Solutions LLC to speak with Aarika Pardino, DMSc\\n\\n--- IMPORT ...\"},{\"type\":\"communication\",\"id\":31,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Sent email to Medical expert to place her on notice that case is schedule for pleadings on 1/21/26\\n\\n...\"},{\"type\":\"communication\",\"id\":32,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Dear Kathy McMillan-Blake,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you f...\"},{\"type\":\"communication\",\"id\":33,\"name\":\"Message in Matter 00006-DMG Wellness\",\"details\":\"Left a message with Secretary Michelle for Mr. Koonce to discuss a possible settlement.\\n\\n--- IMPORT ...\"},{\"type\":\"communication\",\"id\":34,\"name\":\"Message in Matter 00008-Daramy\",\"details\":\"Demand Letter emailed to S. Sweeney, Counsel for the defendant, contact provided by the Plaintiff.\\n\\n...\"},{\"type\":\"communication\",\"id\":35,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Dear Sheila Jones,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"},{\"type\":\"communication\",\"id\":36,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Called Nadia Vann left message on vm 323.408.0960\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"},{\"type\":\"communication\",\"id\":37,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Called Nadia Vann left message on vm 562.579.9567\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria...\"},{\"type\":\"communication\",\"id\":38,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Called Client to inquire about facts of the case and to request access to pictures she shared from h...\"},{\"type\":\"communication\",\"id\":39,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Reached out to Potential Medical Expert for Advise on Guidance on the case\\n\\n--- IMPORT METADATA ---\\n...\"},{\"type\":\"communication\",\"id\":40,\"name\":\"Message in Matter 00006-DMG Wellness\",\"details\":\"An invitation to settlement negotiations was sent to the Frank Law group attention to Gregory Koonce...\"},{\"type\":\"communication\",\"id\":42,\"name\":\"Message in Matter 00008-Daramy\",\"details\":\"Good morning, Ibrahim,\\n\\nI hope you’re having a good week.\\n\\nI wanted to provide you with a brief week...\"},{\"type\":\"communication\",\"id\":43,\"name\":\"Message in Matter 00009-Wilson\",\"details\":\"Good morning, Aaliyah,\\n\\nI hope you are doing well.\\n\\nI wanted to provide you with a brief status upda...\"},{\"type\":\"communication\",\"id\":44,\"name\":\"Message in Matter 00007-Sesay\",\"details\":\"Good morning, Mr. Sesay,\\n\\nI hope you are doing well. I wanted to provide you with a brief status upd...\"},{\"type\":\"communication\",\"id\":45,\"name\":\"Message in Matter 00012-Buck\",\"details\":\"Dear Ms Abdullah,\\n\\nYour bill is ready. You can see your account summary below. You may make payment ...\"},{\"type\":\"communication\",\"id\":46,\"name\":\"Message in Matter 00012-Buck\",\"details\":\"Dear Ms. Abdullah,\\n\\nYour bill is ready. You can see your account summary below.\\n\\nThank you for your ...\"},{\"type\":\"communication\",\"id\":47,\"name\":\"Message in Matter 00009-Wilson\",\"details\":\"Received an email from CDR\'s counsel acknowledging us as counsel for Aliyah Wilson.\\n\\n--- IMPORT META...\"},{\"type\":\"communication\",\"id\":48,\"name\":\"Message in Matter 00009-Wilson\",\"details\":\"Sent email responding to Counsel\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nC...\"},{\"type\":\"communication\",\"id\":50,\"name\":\"Message in Matter 00012-Buck\",\"details\":\"Lmsg on vm for Re: upcoming mediation:\\nBarbara Pepi\\nEEO Specialist\\nCell: 858-232-1982\\n\\n--- IMPORT ME...\"},{\"type\":\"communication\",\"id\":51,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Lmsg on vm for Bryan Reid\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio Uni...\"},{\"type\":\"communication\",\"id\":52,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Lmsg on vm for Peter\\n\\n--- IMPORT METADATA ---\\nOriginal Sender: Victoria Tulsidas, Esq.\\nClio UniqueId...\"},{\"type\":\"communication\",\"id\":53,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Counsel,\\n\\nI recently left messages for both of you regarding this matter and am following up in writ...\"},{\"type\":\"communication\",\"id\":54,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Spoke with Peter regarding MTS/Demurrer. We discussed possible policy limts but he did not disclose ...\"},{\"type\":\"communication\",\"id\":55,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Texted client to advise her that I spoke to Opposing counsel and advised that the Plaintiff seeks 22...\"},{\"type\":\"communication\",\"id\":56,\"name\":\"Message in Matter 00010-Jones\",\"details\":\"Sent request to Getem for Skip Tracing of the Corporate Entity\\n\\n--- IMPORT METADATA ---\\nOriginal Sen...\"},{\"type\":\"communication\",\"id\":63,\"name\":\"Message in Matter 00006-DMG Wellness\",\"details\":\"Dear Mr. Koonce,\\n\\nI hope you are well.\\n\\nI write regarding the DMG Wellness matter. After further dis...\"},{\"type\":\"communication\",\"id\":258,\"name\":\"Message in Matter MT-00009\",\"details\":\"This is a test reply to the thread....\"},{\"type\":\"communication\",\"id\":260,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Regression reply to root communication message...\"},{\"type\":\"communication\",\"id\":261,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Regression reply to root communication message...\"},{\"type\":\"communication\",\"id\":263,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Regression reply to root communication message...\"},{\"type\":\"communication\",\"id\":265,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Regression reply to root communication message...\"},{\"type\":\"communication\",\"id\":266,\"name\":\"Message in Matter 00003-McMillan-Blake\",\"details\":\"Regression reply to root communication message...\"}]', 1, '2026-10-08 13:01:00.063');

-- --------------------------------------------------------

--
-- Table structure for table `court_efiling_submissions`
--

CREATE TABLE `court_efiling_submissions` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `generated_form_id` int(11) DEFAULT NULL,
  `court_name` varchar(255) NOT NULL,
  `case_number` varchar(100) DEFAULT NULL,
  `efsp_provider` varchar(50) NOT NULL DEFAULT 'journal_tech',
  `status` varchar(50) NOT NULL DEFAULT 'draft',
  `envelope_id` varchar(255) DEFAULT NULL,
  `confirmation_number` varchar(255) DEFAULT NULL,
  `stamped_document_url` text DEFAULT NULL,
  `filing_fee` double DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `court_form_field_mappings`
--

CREATE TABLE `court_form_field_mappings` (
  `id` int(11) NOT NULL,
  `template_id` int(11) NOT NULL,
  `field_name` varchar(191) NOT NULL,
  `page_number` int(11) NOT NULL,
  `x_position` double NOT NULL,
  `y_position` double NOT NULL,
  `font_size` double NOT NULL DEFAULT 10,
  `system_field_path` varchar(191) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `court_form_mappings`
--

CREATE TABLE `court_form_mappings` (
  `id` int(11) NOT NULL,
  `template_id` int(11) NOT NULL,
  `pdf_field_name` varchar(191) NOT NULL,
  `system_field_path` varchar(191) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `court_form_mappings`
--

INSERT INTO `court_form_mappings` (`id`, `template_id`, `pdf_field_name`, `system_field_path`, `created_at`) VALUES
(683, 43, 'CIV-110[0].Page1[0].p1Caption[0].CaptionSub[0].CaseNumber[0].CaseNumber[0]', 'case_number', '2026-07-23 13:54:21.892'),
(684, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].AttyBarNo[0]', 'Atty Bar No', '2026-07-23 13:54:21.892'),
(685, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].Name[0]', 'attorney_name', '2026-07-23 13:54:21.892'),
(686, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].AttyFirm[0]', 'firm_name', '2026-07-23 13:54:21.892'),
(687, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].Street[0]', 'firm_address', '2026-07-23 13:54:21.892'),
(688, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].City[0]', 'firm_city', '2026-07-23 13:54:21.892'),
(689, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].State[0]', 'firm_state', '2026-07-23 13:54:21.892'),
(690, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].Zip[0]', 'firm_zip', '2026-07-23 13:54:21.892'),
(691, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].Phone[0]', 'firm_phone', '2026-07-23 13:54:21.892'),
(692, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].Email[0]', 'attorney_email', '2026-07-23 13:54:21.892'),
(693, 43, 'CIV-110[0].Page1[0].p1Caption[0].AttyPartyInfo[0].AttyFor[0]', 'client_name', '2026-07-23 13:54:21.892'),
(694, 43, 'CIV-110[0].Page1[0].Item7[0].li7b[0].petitioner_cb[0]', 'plaintiff', '2026-07-23 13:54:21.892'),
(695, 43, 'CIV-110[0].Page1[0].Item7[0].li7b[0].petitioner_cb[1]', 'plaintiff', '2026-07-23 13:54:21.892'),
(696, 43, 'CIV-110[0].Page2[0].PxCaption[0].CaseNumber[0].CaseNumber[0]', 'case_number', '2026-07-23 13:54:21.892'),
(704, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].AttyBarNo[0]', 'Atty Bar No', '2026-07-23 13:54:53.446'),
(705, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].Name[0]', 'attorney_name', '2026-07-23 13:54:53.446'),
(706, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].AttyFirm[0]', 'firm_name', '2026-07-23 13:54:53.446'),
(707, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].Street[0]', 'firm_address', '2026-07-23 13:54:53.446'),
(708, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].City[0]', 'firm_city', '2026-07-23 13:54:53.446'),
(709, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].State[0]', 'firm_state', '2026-07-23 13:54:53.446'),
(710, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].Zip[0]', 'firm_zip', '2026-07-23 13:54:53.446'),
(711, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].Phone[0]', 'firm_phone', '2026-07-23 13:54:53.446'),
(712, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].Email[0]', 'attorney_email', '2026-07-23 13:54:53.446'),
(713, 45, 'CM-010[0].Page1[0].P1Caption[0].AttyPartyInfo[0].AttyFor[0]', 'client_name', '2026-07-23 13:54:53.446'),
(714, 45, 'CM-010[0].Page1[0].P1Caption[0].csn[0].CaseNumber[0]', 'case_number', '2026-07-23 13:54:53.446'),
(715, 45, 'CM-010[0].Page1[0].P1Caption[0].HearingInfo[0].HearingDate[0]', 'judge_name', '2026-07-23 13:54:53.446'),
(716, 45, 'CM-010[0].Page1[0].P1Caption[0].HearingInfo[0].HearingDept[0]', 'court_department', '2026-07-23 13:54:53.446'),
(722, 47, 'FW-001[0].Page1[0].RightCaption[0].CaseNumber[0]', 'case_number', '2026-07-23 13:55:27.175'),
(723, 47, 'FW-001[0].Page1[0].RightCaption[0].CaseName[0]', 'case_title', '2026-07-23 13:55:27.175'),
(724, 47, 'FW-001[0].Page1[0].List1[0].item1[0].PetitionerName1[0]', 'plaintiff', '2026-07-23 13:55:27.175'),
(725, 47, 'FW-001[0].Page1[0].List1[0].item1[0].PetitionerStrAddress[0]', 'client_address', '2026-07-23 13:55:27.175'),
(726, 47, 'FW-001[0].Page1[0].List1[0].item1[0].PetitionerCity[0]', 'client_city', '2026-07-23 13:55:27.175'),
(727, 47, 'FW-001[0].Page1[0].List1[0].item1[0].PetitionerState[0]', 'client_state', '2026-07-23 13:55:27.175'),
(728, 47, 'FW-001[0].Page1[0].List1[0].item1[0].PetitionerZip[0]', 'client_zip', '2026-07-23 13:55:27.175'),
(729, 47, 'FW-001[0].Page1[0].List1[0].item1[0].PetitionerTel[0]', 'client_phone', '2026-07-23 13:55:27.175'),
(730, 47, 'FW-001[0].Page1[0].List2[0].item2[0].PetitionerJobTitle[0]', 'plaintiff', '2026-07-23 13:55:27.175'),
(731, 47, 'FW-001[0].Page1[0].List2[0].item2[0].PetitionerEmployerName[0]', 'plaintiff', '2026-07-23 13:55:27.175'),
(732, 47, 'FW-001[0].Page1[0].List2[0].item2[0].PetitionerEmployerAdd[0]', 'plaintiff', '2026-07-23 13:55:27.175'),
(733, 47, 'FW-001[0].Page1[0].List3[0].PetitionerLawyerInfo[0]', 'attorney_name', '2026-07-23 13:55:27.175'),
(734, 47, 'FW-001[0].Page1[0].Sign[0].PetitionerName[0]', 'plaintiff', '2026-07-23 13:55:27.175'),
(735, 47, 'FW-001[0].Page2[0].pXCaption[0].PetitionerName1[0]', 'plaintiff', '2026-07-23 13:55:27.175'),
(736, 47, 'FW-001[0].Page2[0].pXCaption[0].CaseNumber[0]', 'case_number', '2026-07-23 13:55:27.175'),
(744, 63, 'form1[0].#subform[0].Line4_DaytimeTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:08:08.388'),
(745, 63, 'form1[0].#subform[0].Line3e_ZipCode[0]', 'firm_zip', '2026-08-03 10:08:08.388'),
(746, 63, 'form1[0].#subform[0].Line7_MobileTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:08:08.388'),
(747, 63, 'form1[0].#subform[0].Pt2Line1b_BarNumber[0]', 'Atty Bar No', '2026-08-03 10:08:08.388'),
(748, 63, 'form1[0].#subform[1].Line10_MobileTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:08:08.388'),
(749, 63, 'form1[0].#subform[1].Line12e_ZipCode[0]', 'firm_zip', '2026-08-03 10:08:08.388'),
(750, 63, 'form1[0].#subform[1].Line9_DaytimeTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:08:08.388'),
(751, 73, 'form1[0].#subform[0].Line4_DaytimeTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:14:04.150'),
(752, 73, 'form1[0].#subform[0].Line3e_ZipCode[0]', 'firm_zip', '2026-08-03 10:14:04.150'),
(753, 73, 'form1[0].#subform[0].Line7_MobileTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:14:04.150'),
(754, 73, 'form1[0].#subform[0].Pt2Line1b_BarNumber[0]', 'Atty Bar No', '2026-08-03 10:14:04.150'),
(755, 73, 'form1[0].#subform[1].Line10_MobileTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:14:04.150'),
(756, 73, 'form1[0].#subform[1].Line12e_ZipCode[0]', 'firm_zip', '2026-08-03 10:14:04.150'),
(757, 73, 'form1[0].#subform[1].Line9_DaytimeTelephoneNumber[0]', 'firm_phone', '2026-08-03 10:14:04.150'),
(758, 73, 'form1[0].#subform[0].AttorneyStateBarNumber[0]', 'Atty Bar No', '2026-08-03 10:18:31.657'),
(759, 73, 'form1[0].#subform[1].Pt2Line10_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(760, 73, 'form1[0].#subform[1].Pt2Line14_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(761, 73, 'form1[0].#subform[1].Pt2Line12_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(762, 73, 'form1[0].#subform[3].Pt2Line41_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(763, 73, 'form1[0].#subform[3].Pt2Line45_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(764, 73, 'form1[0].#subform[4].Pt4Line12e_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(765, 73, 'form1[0].#subform[4].Pt4Line11_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(766, 73, 'form1[0].#subform[6].Pt4Line26_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(767, 73, 'form1[0].#subform[7].Pt4Line57_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(768, 73, 'form1[0].#subform[9].Pt7Line3_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657'),
(769, 73, 'form1[0].#subform[9].Pt7Line4_InterpreterDaytimeTelephone[0]', 'firm_phone', '2026-08-03 10:18:31.657'),
(770, 73, 'form1[0].#subform[9].Pt8Line3_ZipCode[0]', 'firm_zip', '2026-08-03 10:18:31.657');

-- --------------------------------------------------------

--
-- Table structure for table `court_form_templates`
--

CREATE TABLE `court_form_templates` (
  `id` int(11) NOT NULL,
  `form_number` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `practice_area` varchar(191) DEFAULT NULL,
  `pdf_path` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `court_form_templates`
--

INSERT INTO `court_form_templates` (`id`, `form_number`, `title`, `practice_area`, `pdf_path`, `is_active`, `created_at`) VALUES
(43, 'CIV-110', 'Request for Dismissal', 'Civil Litigation', 'uploads/templates/CIV-110_1784814861712.pdf', 1, '2026-07-23 13:54:21.872'),
(45, 'CM-010', 'Civil Case Cover Sheet', 'Civil Litigation', 'uploads\\templates\\CM-010_1785752958847.pdf', 1, '2026-07-23 13:54:53.432'),
(47, 'FW-001', 'Request to Waive Court Fees', 'Civil Litigation', 'uploads/templates/FW-001_1784814927066.pdf', 1, '2026-07-23 13:55:27.159'),
(63, 'G-28', 'G-28', 'General Practice', 'uploads\\templates\\G-28_1791464854229.pdf', 1, '2026-08-03 09:42:10.559'),
(73, 'I-130', 'Petition for Alien Relative', 'Immigration', 'uploads\\templates\\I-130_1785752308139.pdf', 1, '2026-08-03 09:42:10.580'),
(146, 'I-765', 'Application for Employment Authorization (EAD)', 'Immigration', 'uploads/templates/I-765.pdf', 1, '2026-10-08 11:49:37.316');

-- --------------------------------------------------------

--
-- Table structure for table `custom_field_definitions`
--

CREATE TABLE `custom_field_definitions` (
  `id` int(11) NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custom_field_definitions`
--

INSERT INTO `custom_field_definitions` (`id`, `name`, `type`, `options`, `is_active`, `created_at`, `updated_at`) VALUES
(3, 'Court Jurisdiction', 'text', NULL, 1, '2026-06-20 10:37:30.225', '2026-06-20 10:37:30.225');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `uploaded_by_user_id` int(11) NOT NULL,
  `file_name` varchar(191) NOT NULL,
  `original_name` varchar(191) NOT NULL,
  `mime_type` varchar(191) NOT NULL,
  `file_path` varchar(191) NOT NULL,
  `file_size` int(11) NOT NULL,
  `visibility` enum('internal','client_shared','client_visible') NOT NULL DEFAULT 'internal',
  `category` varchar(191) DEFAULT NULL,
  `is_signature_required` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `folder_id` int(11) DEFAULT NULL,
  `folder_path` varchar(191) DEFAULT NULL,
  `doc_description` text DEFAULT NULL,
  `doc_type` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `documents`
--

INSERT INTO `documents` (`id`, `matter_id`, `uploaded_by_user_id`, `file_name`, `original_name`, `mime_type`, `file_path`, `file_size`, `visibility`, `category`, `is_signature_required`, `created_at`, `updated_at`, `folder_id`, `folder_path`, `doc_description`, `doc_type`) VALUES
(162, 22, 1, '1784878566610-report-1.pdf', 'report-1.pdf', 'application/pdf', '/app/uploads/documents/1784878566610-report-1.pdf', 2760, 'internal', 'Court order', 0, '2026-07-24 07:36:06.654', '2026-07-24 07:36:06.654', NULL, NULL, NULL, NULL),
(163, 22, 1, '1785220553801-Untitled_document__4_.pdf', 'Untitled document (4).pdf', 'application/pdf', 'I:\\legal-case-management-final\\legal-case-management-backend\\uploads\\documents\\1785220553801-Untitled_document__4_.pdf', 495151, 'client_shared', 'Email Attachment', 0, '2026-07-28 06:35:54.697', '2026-07-28 06:35:54.697', NULL, NULL, NULL, NULL),
(164, 22, 1, '1785220591073-Untitled_document__4_.pdf', 'Untitled document (4).pdf', 'application/pdf', 'I:\\legal-case-management-final\\legal-case-management-backend\\uploads\\documents\\1785220591073-Untitled_document__4_.pdf', 495151, 'client_shared', 'Email Attachment', 0, '2026-07-28 06:36:32.003', '2026-07-28 06:36:32.003', NULL, NULL, NULL, NULL),
(165, 22, 3, '1785495988616_doc_1785495988616', 'Kiaan Technology.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 'C:\\Users\\abc\\Desktop\\legal-deepak-update\\backend\\uploads\\documents\\1785495988616_doc_1785495988616', 19573, 'client_visible', 'Medical records', 0, '2026-07-31 11:06:28.618', '2026-07-31 11:06:28.618', NULL, 'Client Uploads/Medical records', NULL, NULL),
(166, 86, 1, '1785498470091-legal-case-management__14_.sql', 'legal-case-management (14).sql', 'application/octet-stream', 'C:\\Users\\abc\\Desktop\\legal-deepak-update\\backend\\uploads\\documents\\1785498470091-legal-case-management__14_.sql', 1117460, 'internal', 'Evidence', 0, '2026-07-31 11:47:50.106', '2026-07-31 11:47:50.106', NULL, NULL, NULL, NULL),
(167, 8, 1, 'CIV-110_matter-8_1785498515032.pdf', 'CIV-110_CIV-110.pdf', 'application/pdf', 'uploads\\generated\\CIV-110_matter-8_1785498515032.pdf', 2558767, 'internal', NULL, 0, '2026-07-31 11:48:35.042', '2026-07-31 11:48:35.042', NULL, 'Court Forms', NULL, NULL),
(173, 90, 1, '1785565087679-Levy-Engagement_Agreement__HIPAA_Authorization__and_Medical_Lien___Reimbursement_Acknowledgment.pdf', 'Levy-Engagement Agreement, HIPAA Authorization, and Medical Lien & Reimbursement Acknowledgment.pdf', 'application/pdf', '/app/uploads/documents/1785565087679-Levy-Engagement_Agreement__HIPAA_Authorization__and_Medical_Lien___Reimbursement_Acknowledgment.pdf', 326690, 'internal', 'Contract', 0, '2026-08-01 06:18:07.686', '2026-08-01 06:18:07.686', NULL, 'Engagement Agreement', NULL, NULL),
(174, 90, 1, '1785565343164-Levy-Engagement_Agreement__HIPAA_Authorization__and_Medical_Lien___Reimbursement_Acknowledgment__1_.pdf', 'Levy-Engagement Agreement, HIPAA Authorization, and Medical Lien & Reimbursement Acknowledgment (1).pdf', 'application/pdf', '/app/uploads/documents/1785565343164-Levy-Engagement_Agreement__HIPAA_Authorization__and_Medical_Lien___Reimbursement_Acknowledgment__1_.pdf', 656679, 'internal', 'Contract', 0, '2026-08-01 06:22:23.171', '2026-08-01 06:22:23.171', NULL, NULL, NULL, NULL),
(175, 20, 1, '1785565741638-Letter_of_Representation_PD_BI_Claim_Idrisa_Kallay.pdf', 'Letter of Representation PD BI Claim Idrisa Kallay.pdf', 'application/pdf', '/app/uploads/documents/1785565741638-Letter_of_Representation_PD_BI_Claim_Idrisa_Kallay.pdf', 384416, 'internal', 'Correspondence', 0, '2026-08-01 06:29:01.972', '2026-08-01 06:29:01.972', NULL, NULL, NULL, NULL),
(176, 20, 1, '1785565741643-Letter_of_Representation_Crenshaw_Multispecialty_Physical_Therapist_Idrisa_Kallay.pdf', 'Letter of Representation Crenshaw Multispecialty Physical Therapist Idrisa Kallay.pdf', 'application/pdf', '/app/uploads/documents/1785565741643-Letter_of_Representation_Crenshaw_Multispecialty_Physical_Therapist_Idrisa_Kallay.pdf', 529630, 'internal', 'Correspondence', 0, '2026-08-01 06:29:02.033', '2026-08-01 06:29:02.033', NULL, NULL, NULL, NULL),
(177, 20, 1, '1785565742969-Letter_of_Representation_Property_Damage_Insurance_Claim_Idrisa_Kallay.pdf', 'Letter of Representation Property Damage Insurance Claim Idrisa Kallay.pdf', 'application/pdf', '/app/uploads/documents/1785565742969-Letter_of_Representation_Property_Damage_Insurance_Claim_Idrisa_Kallay.pdf', 373588, 'internal', 'Correspondence', 0, '2026-08-01 06:29:02.973', '2026-08-01 06:29:02.973', NULL, NULL, NULL, NULL),
(178, 20, 1, '1785565770772-Hold_Harmless.pdf', 'Hold Harmless.pdf', 'application/pdf', '/app/uploads/documents/1785565770772-Hold_Harmless.pdf', 325193, 'internal', 'Correspondence', 0, '2026-08-01 06:29:30.781', '2026-08-01 06:29:30.781', NULL, NULL, NULL, NULL),
(179, 20, 1, '1785565819162-Coverage__Denial_Letter_NGC.pdf', 'Coverage  Denial Letter NGC.pdf', 'application/pdf', '/app/uploads/documents/1785565819162-Coverage__Denial_Letter_NGC.pdf', 20150, 'internal', 'Correspondence', 0, '2026-08-01 06:30:19.163', '2026-08-01 06:30:19.163', NULL, NULL, NULL, NULL),
(180, 20, 1, '1785565912542-Pre-Suit_Notice_.pdf', 'Pre-Suit Notice .pdf', 'application/pdf', '/app/uploads/documents/1785565912542-Pre-Suit_Notice_.pdf', 306442, 'internal', 'Correspondence', 0, '2026-08-01 06:31:52.550', '2026-08-01 06:31:52.550', NULL, NULL, NULL, NULL),
(181, 20, 1, '1785565965413-5.jpeg', '5.jpeg', 'image/jpeg', '/app/uploads/documents/1785565965413-5.jpeg', 53197, 'internal', 'Evidence', 0, '2026-08-01 06:32:45.415', '2026-08-01 06:32:45.415', NULL, NULL, NULL, NULL),
(182, 20, 1, '1785565965414-6.jpeg', '6.jpeg', 'image/jpeg', '/app/uploads/documents/1785565965414-6.jpeg', 64823, 'internal', 'Evidence', 0, '2026-08-01 06:32:45.416', '2026-08-01 06:32:45.416', NULL, NULL, NULL, NULL),
(183, 20, 1, '1785565965424-4.jpeg', '4.jpeg', 'image/jpeg', '/app/uploads/documents/1785565965424-4.jpeg', 63377, 'internal', 'Evidence', 0, '2026-08-01 06:32:45.426', '2026-08-01 06:32:45.426', NULL, NULL, NULL, NULL),
(184, 20, 1, '1785566003508-1_of_1_-_Health_Summary_as_of_7_27_26.PDF', '1 of 1 - Health Summary as of 7 27 26.PDF', 'application/pdf', '/app/uploads/documents/1785566003508-1_of_1_-_Health_Summary_as_of_7_27_26.PDF', 7320823, 'internal', 'Medical Records', 0, '2026-08-01 06:33:25.163', '2026-08-01 06:33:25.163', NULL, NULL, NULL, NULL),
(185, 20, 1, '1785566056051-AVIS_-_RENTAL_AGREEMENT.pdf', 'AVIS - RENTAL AGREEMENT.pdf', 'application/pdf', '/app/uploads/documents/1785566056051-AVIS_-_RENTAL_AGREEMENT.pdf', 7013, 'internal', 'Invoices', 0, '2026-08-01 06:34:16.055', '2026-08-01 06:34:16.055', NULL, NULL, NULL, NULL),
(186, 20, 1, '1785566056092-CAR_RENTAL_INVOICE_2026.pdf', 'CAR RENTAL INVOICE 2026.pdf', 'application/pdf', '/app/uploads/documents/1785566056092-CAR_RENTAL_INVOICE_2026.pdf', 220206, 'internal', 'Invoices', 0, '2026-08-01 06:34:16.095', '2026-08-01 06:34:16.095', NULL, NULL, NULL, NULL),
(187, 20, 1, '1785566283211-Aspire_General_Insurance_total_loss_settlement_letter.pdf', 'Aspire General Insurance total loss settlement letter.pdf', 'application/pdf', '/app/uploads/documents/1785566283211-Aspire_General_Insurance_total_loss_settlement_letter.pdf', 417787, 'internal', 'Total Loss Settlement', 0, '2026-08-01 06:38:03.221', '2026-08-01 06:38:03.221', NULL, NULL, NULL, NULL),
(188, 20, 1, '1785566321530-iv_tl_lttr-_kallay.pdf', 'iv tl lttr- kallay.pdf', 'application/pdf', '/app/uploads/documents/1785566321530-iv_tl_lttr-_kallay.pdf', 417787, 'internal', 'Vehicle Title Letter', 0, '2026-08-01 06:38:41.537', '2026-08-01 06:38:41.537', NULL, NULL, NULL, NULL),
(189, 20, 1, '1785566390491-WhatsApp_Image_2026-06-19_at_12.57.21_AM.jpeg', 'WhatsApp Image 2026-06-19 at 12.57.21 AM.jpeg', 'image/jpeg', '/app/uploads/documents/1785566390491-WhatsApp_Image_2026-06-19_at_12.57.21_AM.jpeg', 152345, 'internal', 'Invoices', 0, '2026-08-01 06:39:50.493', '2026-08-01 06:39:50.493', NULL, NULL, NULL, NULL),
(190, 20, 1, '1785566559841-Executed_Engagement_Agreement.pdf', 'Executed Engagement Agreement.pdf', 'application/pdf', '/app/uploads/documents/1785566559841-Executed_Engagement_Agreement.pdf', 584582, 'internal', 'Contract', 0, '2026-08-01 06:42:39.850', '2026-08-01 06:42:39.850', NULL, NULL, NULL, NULL),
(191, 20, 1, '1785566610731-Streetview_of_Collision_Location.pdf', 'Streetview of Collision Location.pdf', 'application/pdf', '/app/uploads/documents/1785566610731-Streetview_of_Collision_Location.pdf', 1040608, 'internal', 'Evidence', 0, '2026-08-01 06:43:30.741', '2026-08-01 06:43:30.741', NULL, NULL, NULL, NULL),
(192, 17, 1, '1785567121270-Agreement_to_Mediate.pdf', 'Agreement to Mediate.pdf', 'application/pdf', '/app/uploads/documents/1785567121270-Agreement_to_Mediate.pdf', 376312, 'internal', 'Contracts', 0, '2026-08-01 06:52:01.366', '2026-08-01 06:52:01.366', NULL, NULL, NULL, NULL),
(193, 17, 1, '1785567299728-Completed_VA_4939_Form.pdf', 'Completed VA 4939 Form.pdf', 'application/pdf', '/app/uploads/documents/1785567299728-Completed_VA_4939_Form.pdf', 1638822, 'internal', 'Complaint', 0, '2026-08-01 06:54:59.746', '2026-08-01 06:54:59.746', NULL, NULL, NULL, NULL),
(194, 17, 1, '1785567299728-Counselor_Report_04_21_26.pdf', 'Counselor Report 04 21 26.pdf', 'application/pdf', '/app/uploads/documents/1785567299728-Counselor_Report_04_21_26.pdf', 1162513, 'internal', 'Complaint', 0, '2026-08-01 06:54:59.756', '2026-08-01 06:54:59.756', NULL, NULL, NULL, NULL),
(195, 17, 1, '1785567299943-Final__Attachment_to_VA_4939_Form.pdf', 'Final  Attachment to VA 4939 Form.pdf', 'application/pdf', '/app/uploads/documents/1785567299943-Final__Attachment_to_VA_4939_Form.pdf', 277979, 'internal', 'Complaint', 0, '2026-08-01 06:54:59.947', '2026-08-01 06:54:59.947', NULL, NULL, NULL, NULL),
(196, 17, 1, '1785567302930-Notice_of_Receipt_of_Discrimination_Complaint_04_20_26.pdf', 'Notice of Receipt of Discrimination Complaint 04 20 26.pdf', 'application/pdf', '/app/uploads/documents/1785567302930-Notice_of_Receipt_of_Discrimination_Complaint_04_20_26.pdf', 1107455, 'internal', 'Complaint', 0, '2026-08-01 06:55:02.939', '2026-08-01 06:55:02.939', NULL, NULL, NULL, NULL),
(197, 17, 1, '1785567303268-PD_NRTF_L._Abdullah_170093_PW_signed__1_.pdf', 'PD NRTF L. Abdullah 170093 PW signed (1).pdf', 'application/pdf', '/app/uploads/documents/1785567303268-PD_NRTF_L._Abdullah_170093_PW_signed__1_.pdf', 578394, 'internal', 'Complaint', 0, '2026-08-01 06:55:03.284', '2026-08-01 06:55:03.284', NULL, NULL, NULL, NULL),
(198, 17, 1, '1785567303431-PD_NRTF_L._Abdullah_170093_PW_signed.pdf', 'PD NRTF L. Abdullah 170093 PW signed.pdf', 'application/pdf', '/app/uploads/documents/1785567303431-PD_NRTF_L._Abdullah_170093_PW_signed.pdf', 578394, 'internal', 'Complaint', 0, '2026-08-01 06:55:03.433', '2026-08-01 06:55:03.433', NULL, NULL, NULL, NULL),
(199, 17, 1, '1785567305580-VA_4939_Complaint_Portfolio_with_Exhibits_and_Timeline.pdf', 'VA 4939 Complaint Portfolio with Exhibits and Timeline.pdf', 'application/pdf', '/app/uploads/documents/1785567305580-VA_4939_Complaint_Portfolio_with_Exhibits_and_Timeline.pdf', 17627601, 'internal', 'Complaint', 0, '2026-08-01 06:55:10.438', '2026-08-01 06:55:10.438', NULL, NULL, NULL, NULL),
(200, 17, 1, '1785567418224-Grant_of_60_Day_Extension.pdf', 'Grant of 60 Day Extension.pdf', 'application/pdf', '/app/uploads/documents/1785567418224-Grant_of_60_Day_Extension.pdf', 617312, 'internal', 'Grant of 60-Day Extension', 0, '2026-08-01 06:56:58.233', '2026-08-01 06:56:58.233', NULL, NULL, NULL, NULL),
(201, 17, 1, '1785567480412-06_25_Accomodation_Request.pdf', '06 25 Accomodation Request.pdf', 'application/pdf', '/app/uploads/documents/1785567480412-06_25_Accomodation_Request.pdf', 182967, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:00.414', '2026-08-01 06:58:00.414', NULL, 'Portfolio', NULL, NULL),
(202, 17, 1, '1785567480429-40_Day_Job_Search_Acceptance_Email.pdf', '40 Day Job Search Acceptance Email.pdf', 'application/pdf', '/app/uploads/documents/1785567480429-40_Day_Job_Search_Acceptance_Email.pdf', 312596, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:00.436', '2026-08-01 06:58:00.436', NULL, 'Portfolio', NULL, NULL),
(203, 17, 1, '1785567480421-10_25_Accomodation_Request.pdf', '10 25 Accomodation Request.pdf', 'application/pdf', '/app/uploads/documents/1785567480421-10_25_Accomodation_Request.pdf', 1292217, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:00.541', '2026-08-01 06:58:00.541', NULL, 'Portfolio', NULL, NULL),
(204, 17, 1, '1785567483725-5_28_25_Accomodation_Request.pdf', '5 28 25 Accomodation Request.pdf', 'application/pdf', '/app/uploads/documents/1785567483725-5_28_25_Accomodation_Request.pdf', 224466, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:03.727', '2026-08-01 06:58:03.727', NULL, 'Portfolio', NULL, NULL),
(205, 17, 1, '1785567483852-Email_Clarification_employment_Status__1_.pdf', 'Email Clarification employment Status (1).pdf', 'application/pdf', '/app/uploads/documents/1785567483852-Email_Clarification_employment_Status__1_.pdf', 36461, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:03.854', '2026-08-01 06:58:03.854', NULL, 'Portfolio', NULL, NULL),
(206, 17, 1, '1785567483855-Email_Follow_Up_on_RA_Request.pdf', 'Email Follow Up on RA Request.pdf', 'application/pdf', '/app/uploads/documents/1785567483855-Email_Follow_Up_on_RA_Request.pdf', 669136, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:03.866', '2026-08-01 06:58:03.866', NULL, 'Portfolio', NULL, NULL),
(207, 17, 1, '1785567486367-Executed_4939.pdf', 'Executed 4939.pdf', 'application/pdf', '/app/uploads/documents/1785567486367-Executed_4939.pdf', 1931152, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:06.770', '2026-08-01 06:58:06.770', NULL, 'Portfolio', NULL, NULL),
(208, 17, 1, '1785567486911-Exhibit_A.pdf', 'Exhibit A.pdf', 'application/pdf', '/app/uploads/documents/1785567486911-Exhibit_A.pdf', 36880, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:06.912', '2026-08-01 06:58:06.912', NULL, 'Portfolio', NULL, NULL),
(209, 17, 1, '1785567486910-Exhibit_B.pdf', 'Exhibit B.pdf', 'application/pdf', '/app/uploads/documents/1785567486910-Exhibit_B.pdf', 36319, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:06.912', '2026-08-01 06:58:06.912', NULL, 'Portfolio', NULL, NULL),
(210, 17, 1, '1785567489341-Exhibit_C.pdf', 'Exhibit C.pdf', 'application/pdf', '/app/uploads/documents/1785567489341-Exhibit_C.pdf', 35063, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:09.343', '2026-08-01 06:58:09.343', NULL, 'Portfolio', NULL, NULL),
(211, 17, 1, '1785567489584-Exhibit_D.pdf', 'Exhibit D.pdf', 'application/pdf', '/app/uploads/documents/1785567489584-Exhibit_D.pdf', 35227, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:09.587', '2026-08-01 06:58:09.587', NULL, 'Portfolio', NULL, NULL),
(212, 17, 1, '1785567489645-Exhibit_E.pdf', 'Exhibit E.pdf', 'application/pdf', '/app/uploads/documents/1785567489645-Exhibit_E.pdf', 36641, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:09.646', '2026-08-01 06:58:09.646', NULL, 'Portfolio', NULL, NULL),
(213, 17, 1, '1785567491948-Exhibit_F.pdf', 'Exhibit F.pdf', 'application/pdf', '/app/uploads/documents/1785567491948-Exhibit_F.pdf', 36130, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:11.950', '2026-08-01 06:58:11.950', NULL, 'Portfolio', NULL, NULL),
(214, 17, 1, '1785567492138-Exhibit_G.pdf', 'Exhibit G.pdf', 'application/pdf', '/app/uploads/documents/1785567492138-Exhibit_G.pdf', 36411, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:12.139', '2026-08-01 06:58:12.139', NULL, 'Portfolio', NULL, NULL),
(215, 17, 1, '1785567492312-Exhibit_H.pdf', 'Exhibit H.pdf', 'application/pdf', '/app/uploads/documents/1785567492312-Exhibit_H.pdf', 35540, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:12.314', '2026-08-01 06:58:12.314', NULL, 'Portfolio', NULL, NULL),
(216, 17, 1, '1785567494651-Exhibit_I.pdf', 'Exhibit I.pdf', 'application/pdf', '/app/uploads/documents/1785567494651-Exhibit_I.pdf', 34846, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:14.652', '2026-08-01 06:58:14.652', NULL, 'Portfolio', NULL, NULL),
(217, 17, 1, '1785567494815-Exhibit_J.pdf', 'Exhibit J.pdf', 'application/pdf', '/app/uploads/documents/1785567494815-Exhibit_J.pdf', 36833, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:14.816', '2026-08-01 06:58:14.816', NULL, 'Portfolio', NULL, NULL),
(218, 17, 1, '1785567494994-Exhibit_K.pdf', 'Exhibit K.pdf', 'application/pdf', '/app/uploads/documents/1785567494994-Exhibit_K.pdf', 36125, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:14.996', '2026-08-01 06:58:14.996', NULL, 'Portfolio', NULL, NULL),
(219, 17, 1, '1785567497376-Final__Attachment_to_VA_4939_Form.pdf', 'Final  Attachment to VA 4939 Form.pdf', 'application/pdf', '/app/uploads/documents/1785567497376-Final__Attachment_to_VA_4939_Form.pdf', 277979, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:17.386', '2026-08-01 06:58:17.386', NULL, 'Portfolio', NULL, NULL),
(220, 17, 1, '1785567497435-FMLA_Approval__L._B._Abdullah_HR.pdf', 'FMLA Approval (L. B. Abdullah)HR.pdf', 'application/pdf', '/app/uploads/documents/1785567497435-FMLA_Approval__L._B._Abdullah_HR.pdf', 295246, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:17.444', '2026-08-01 06:58:17.444', NULL, 'Portfolio', NULL, NULL),
(221, 17, 1, '1785567497622-FMLA_Certificate_of_Healthcare_Provider.pdf', 'FMLA Certificate of Healthcare Provider.pdf', 'application/pdf', '/app/uploads/documents/1785567497622-FMLA_Certificate_of_Healthcare_Provider.pdf', 344444, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:17.624', '2026-08-01 06:58:17.624', NULL, 'Portfolio', NULL, NULL),
(222, 17, 1, '1785567499937-Fw-_VANEEP_Scholarship_Waiver.pdf', 'Fw- VANEEP Scholarship Waiver.pdf', 'application/pdf', '/app/uploads/documents/1785567499937-Fw-_VANEEP_Scholarship_Waiver.pdf', 60396, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:19.939', '2026-08-01 06:58:19.939', NULL, 'Portfolio', NULL, NULL),
(223, 17, 1, '1785567500316-MyScripps_-_Letter_Details.pdf', 'MyScripps - Letter Details.pdf', 'application/pdf', '/app/uploads/documents/1785567500316-MyScripps_-_Letter_Details.pdf', 72697, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:20.317', '2026-08-01 06:58:20.317', NULL, 'Portfolio', NULL, NULL),
(224, 17, 1, '1785567500136-Medical_Benefit_Termination.pdf', 'Medical Benefit Termination.pdf', 'application/pdf', '/app/uploads/documents/1785567500136-Medical_Benefit_Termination.pdf', 4156846, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:21.048', '2026-08-01 06:58:21.048', NULL, 'Portfolio', NULL, NULL),
(225, 17, 1, '1785567502940-RA_reconsider_letter__Lovelace_Abdullah.pdf', 'RA reconsider letter  Lovelace Abdullah.pdf', 'application/pdf', '/app/uploads/documents/1785567502940-RA_reconsider_letter__Lovelace_Abdullah.pdf', 80065, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:22.942', '2026-08-01 06:58:22.942', NULL, 'Portfolio', NULL, NULL),
(226, 17, 1, '1785567502564-Pre_Board_Letter.pdf', 'Pre Board Letter.pdf', 'application/pdf', '/app/uploads/documents/1785567502564-Pre_Board_Letter.pdf', 3796606, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:23.250', '2026-08-01 06:58:23.250', NULL, 'Portfolio', NULL, NULL),
(227, 17, 1, '1785567503992-Recission_of_40_Day_Job_Search_Option.pdf', 'Recission of 40 Day Job Search Option.pdf', 'application/pdf', '/app/uploads/documents/1785567503992-Recission_of_40_Day_Job_Search_Option.pdf', 512004, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:24.001', '2026-08-01 06:58:24.001', NULL, 'Portfolio', NULL, NULL),
(228, 17, 1, '1785567505568-Timeline_of_Events.pdf', 'Timeline of Events.pdf', 'application/pdf', '/app/uploads/documents/1785567505568-Timeline_of_Events.pdf', 200147, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:25.570', '2026-08-01 06:58:25.570', NULL, 'Portfolio', NULL, NULL),
(229, 17, 1, '1785567506686-Yahoo_Mail_-_RE__Clarification_employment_Status.pdf', 'Yahoo Mail - RE_ Clarification employment Status.pdf', 'application/pdf', '/app/uploads/documents/1785567506686-Yahoo_Mail_-_RE__Clarification_employment_Status.pdf', 68187, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:26.689', '2026-08-01 06:58:26.689', NULL, 'Portfolio', NULL, NULL),
(230, 17, 1, '1785567508223-Yahoo_Mail_Clarification_and_Participation_in_Summary_Review_Board.pdf', 'Yahoo Mail Clarification and Participation in Summary Review Board.pdf', 'application/pdf', '/app/uploads/documents/1785567508223-Yahoo_Mail_Clarification_and_Participation_in_Summary_Review_Board.pdf', 78814, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:28.225', '2026-08-01 06:58:28.225', NULL, 'Portfolio', NULL, NULL),
(231, 17, 1, '1785567507295-VANEEP_BILL__1_.pdf', 'VANEEP BILL (1).pdf', 'application/pdf', '/app/uploads/documents/1785567507295-VANEEP_BILL__1_.pdf', 2885832, 'internal', 'Complaint Portfolio with Exhibits', 0, '2026-08-01 06:58:28.311', '2026-08-01 06:58:28.311', NULL, 'Portfolio', NULL, NULL),
(232, 15, 1, '1785568059518-POS_DISCOVERY_SET_03_27_2026.pdf', 'POS DISCOVERY SET 03 27 2026.pdf', 'application/pdf', '/app/uploads/documents/1785568059518-POS_DISCOVERY_SET_03_27_2026.pdf', 126560, 'internal', 'POS', 0, '2026-08-01 07:07:39.521', '2026-08-01 07:07:39.521', NULL, NULL, NULL, NULL),
(233, 15, 1, '1785568198741-_CA__RONNESHA_PENNYWELL_Require_Authorization_to_Release_Records.pdf', '(CA) RONNESHA PENNYWELL Require Authorization to Release Records.pdf', 'application/pdf', '/app/uploads/documents/1785568198741-_CA__RONNESHA_PENNYWELL_Require_Authorization_to_Release_Records.pdf', 1009929, 'internal', 'Request for Medical Records American Response Ambulance', 0, '2026-08-01 07:09:58.749', '2026-08-01 07:09:58.749', NULL, NULL, NULL, NULL),
(234, 15, 1, '1785568259056-Certified_Copy_of_Death_Certificate.pdf', 'Certified Copy of Death Certificate.pdf', 'application/pdf', '/app/uploads/documents/1785568259056-Certified_Copy_of_Death_Certificate.pdf', 2408823, 'internal', 'Business Record', 0, '2026-08-01 07:10:59.161', '2026-08-01 07:10:59.161', NULL, NULL, NULL, NULL),
(235, 15, 1, '1785568460695-Case_Management_Statement.pdf', 'Case Management Statement.pdf', 'application/pdf', '/app/uploads/documents/1785568460695-Case_Management_Statement.pdf', 1259566, 'internal', 'Defendant 12/18/25 CM-110', 0, '2026-08-01 07:14:20.713', '2026-08-01 07:14:20.713', NULL, NULL, NULL, NULL),
(236, 15, 1, '1785568558952-493-1545_ortho_rex.pdf', '493-1545 ortho rex.pdf', 'application/pdf', '/app/uploads/documents/1785568558952-493-1545_ortho_rex.pdf', 21929673, 'internal', 'Medical Records', 0, '2026-08-01 07:16:18.188', '2026-08-01 07:16:18.188', NULL, 'Dental Records', NULL, NULL),
(237, 15, 1, '1785568582398-816-29822_perio_treatment_12-29-22_-_Copy.pdf', '816-29822 perio treatment 12-29-22 - Copy.pdf', 'application/pdf', '/app/uploads/documents/1785568582398-816-29822_perio_treatment_12-29-22_-_Copy.pdf', 2347293, 'internal', 'Medical Records', 0, '2026-08-01 07:16:24.622', '2026-08-01 07:16:24.622', NULL, 'Dental Records', NULL, NULL),
(238, 15, 1, '1785568559703-_CA__RONNESHA_PENNYWELL.pdf', '(CA) RONNESHA PENNYWELL.pdf', 'application/pdf', '/app/uploads/documents/1785568559703-_CA__RONNESHA_PENNYWELL.pdf', 29790039, 'internal', 'Medical Records', 0, '2026-08-01 07:16:26.678', '2026-08-01 07:16:26.678', NULL, 'Dental Records', NULL, NULL),
(239, 15, 1, '1785568562858-493-1545_ortho_rex_-_Copy__2_.pdf', '493-1545 ortho rex - Copy (2).pdf', 'application/pdf', '/app/uploads/documents/1785568562858-493-1545_ortho_rex_-_Copy__2_.pdf', 30569283, 'internal', 'Medical Records', 0, '2026-08-01 07:16:28.803', '2026-08-01 07:16:28.803', NULL, 'Dental Records', NULL, NULL),
(240, 15, 1, '1785568588078-816-29822_perio_treatment_12-29-22.pdf', '816-29822 perio treatment 12-29-22.pdf', 'application/pdf', '/app/uploads/documents/1785568588078-816-29822_perio_treatment_12-29-22.pdf', 2354767, 'internal', 'Medical Records', 0, '2026-08-01 07:16:29.464', '2026-08-01 07:16:29.464', NULL, 'Dental Records', NULL, NULL),
(241, 15, 1, '1785568589636-Blood_Products_Ordered_at_Loma_Linda.png', 'Blood Products Ordered at Loma Linda.png', 'image/png', '/app/uploads/documents/1785568589636-Blood_Products_Ordered_at_Loma_Linda.png', 398936, 'internal', 'Medical Records', 0, '2026-08-01 07:16:29.643', '2026-08-01 07:16:29.643', NULL, 'Dental Records', NULL, NULL),
(242, 15, 1, '1785568593414-Dr_Melath_K_Alhassan_Dental_License.pdf', 'Dr Melath K Alhassan Dental License.pdf', 'application/pdf', '/app/uploads/documents/1785568593414-Dr_Melath_K_Alhassan_Dental_License.pdf', 32293, 'internal', 'Medical Records', 0, '2026-08-01 07:16:33.415', '2026-08-01 07:16:33.415', NULL, 'Dental Records/Dental License', NULL, NULL),
(243, 15, 1, '1785568596398-Dr_Melath_K_Alhassan_Western_Dental_II.pdf', 'Dr Melath K Alhassan Western Dental II.pdf', 'application/pdf', '/app/uploads/documents/1785568596398-Dr_Melath_K_Alhassan_Western_Dental_II.pdf', 1034718, 'internal', 'Medical Records', 0, '2026-08-01 07:16:38.165', '2026-08-01 07:16:38.165', NULL, 'Dental Records/Dental License', NULL, NULL),
(244, 15, 1, '1785568601501-Dr_Melath_K_Alhassan_Western_Dental.pdf', 'Dr Melath K Alhassan Western Dental.pdf', 'application/pdf', '/app/uploads/documents/1785568601501-Dr_Melath_K_Alhassan_Western_Dental.pdf', 1187186, 'internal', 'Medical Records', 0, '2026-08-01 07:16:42.337', '2026-08-01 07:16:42.337', NULL, 'Dental Records/Dental License', NULL, NULL),
(245, 15, 1, '1785568597960-Chart_816-14258__2018-19_.pdf', 'Chart 816-14258 (2018-19).pdf', 'application/pdf', '/app/uploads/documents/1785568597960-Chart_816-14258__2018-19_.pdf', 30446692, 'internal', 'Medical Records', 0, '2026-08-01 07:16:59.912', '2026-08-01 07:16:59.912', NULL, 'Dental Records', NULL, NULL),
(246, 15, 1, '1785568734283-DECLARATION_OF_SUCCESSOR_IN_INTEREST.pdf', 'DECLARATION OF SUCCESSOR IN INTEREST.pdf', 'application/pdf', '/app/uploads/documents/1785568734283-DECLARATION_OF_SUCCESSOR_IN_INTEREST.pdf', 110944, 'internal', 'Declaration', 0, '2026-08-01 07:18:54.284', '2026-08-01 07:18:54.284', NULL, NULL, NULL, NULL),
(247, 15, 1, '1785568911308-Proposed_Order_on_Demurrer_to_TAC.pdf', 'Proposed Order on Demurrer to TAC.pdf', 'application/pdf', '/app/uploads/documents/1785568911308-Proposed_Order_on_Demurrer_to_TAC.pdf', 808565, 'internal', 'Defendants Motion and Demurrer', 0, '2026-08-01 07:21:51.324', '2026-08-01 07:21:51.324', NULL, 'Motions and Demurrers', NULL, NULL),
(248, 15, 1, '1785568911306-Demurrer_to_Third_Amended_Complaint.pdf', 'Demurrer to Third Amended Complaint.pdf', 'application/pdf', '/app/uploads/documents/1785568911306-Demurrer_to_Third_Amended_Complaint.pdf', 2813339, 'internal', 'Defendants Motion and Demurrer', 0, '2026-08-01 07:21:52.145', '2026-08-01 07:21:52.145', NULL, 'Motions and Demurrers', NULL, NULL),
(249, 15, 1, '1785568912151-Motion_to_Strike_Portions_of_Third_Amended_Complaint.pdf', 'Motion to Strike Portions of Third Amended Complaint.pdf', 'application/pdf', '/app/uploads/documents/1785568912151-Motion_to_Strike_Portions_of_Third_Amended_Complaint.pdf', 5182135, 'internal', 'Defendants Motion and Demurrer', 0, '2026-08-01 07:21:53.969', '2026-08-01 07:21:53.969', NULL, 'Motions and Demurrers', NULL, NULL),
(250, 15, 1, '1785568914985-Proposed_Order_on_Motion_to_Strike_Portions_of_TAC.pdf', 'Proposed Order on Motion to Strike Portions of TAC.pdf', 'application/pdf', '/app/uploads/documents/1785568914985-Proposed_Order_on_Motion_to_Strike_Portions_of_TAC.pdf', 790901, 'internal', 'Defendants Motion and Demurrer', 0, '2026-08-01 07:21:55.030', '2026-08-01 07:21:55.030', NULL, 'Motions and Demurrers', NULL, NULL),
(251, 15, 1, '1785568970508-Eservice_Receipt_of_Opposition_to_Demurrer.pdf', 'Eservice Receipt of Opposition to Demurrer.pdf', 'application/pdf', '/app/uploads/documents/1785568970508-Eservice_Receipt_of_Opposition_to_Demurrer.pdf', 87041, 'internal', 'General', 0, '2026-08-01 07:22:50.510', '2026-08-01 07:22:50.510', NULL, 'From Court', NULL, NULL),
(252, 15, 1, '1785568970508-Notice_to_Sonrava_Health.pdf', 'Notice to Sonrava Health.pdf', 'application/pdf', '/app/uploads/documents/1785568970508-Notice_to_Sonrava_Health.pdf', 437074, 'internal', 'General', 0, '2026-08-01 07:22:50.516', '2026-08-01 07:22:50.516', NULL, 'From Court', NULL, NULL),
(253, 15, 1, '1785568970511-Receipt_of_Efiling_of_the_Opposition_Demurrer.pdf', 'Receipt of Efiling of the Opposition Demurrer.pdf', 'application/pdf', '/app/uploads/documents/1785568970511-Receipt_of_Efiling_of_the_Opposition_Demurrer.pdf', 253168, 'internal', 'General', 0, '2026-08-01 07:22:50.517', '2026-08-01 07:22:50.517', NULL, 'From Court', NULL, NULL),
(254, 15, 1, '1785568973110-Receipt_of_Executed_CM-010_and_LASC_CIV_109.pdf', 'Receipt of Executed CM-010 and LASC CIV 109.pdf', 'application/pdf', '/app/uploads/documents/1785568973110-Receipt_of_Executed_CM-010_and_LASC_CIV_109.pdf', 229938, 'internal', 'General', 0, '2026-08-01 07:22:53.112', '2026-08-01 07:22:53.112', NULL, 'From Court', NULL, NULL),
(255, 15, 1, '1785569113250-Executed_Engagement_Agreement_Sheila_Jones.pdf', 'Executed Engagement Agreement Sheila Jones.pdf', 'application/pdf', '/app/uploads/documents/1785569113250-Executed_Engagement_Agreement_Sheila_Jones.pdf', 732846, 'internal', 'General', 0, '2026-08-01 07:25:13.479', '2026-08-01 07:25:13.479', NULL, 'Agreements', NULL, NULL),
(256, 15, 1, '1785569192215-Dental_Board_Disposition.pdf', 'Dental Board Disposition.pdf', 'application/pdf', '/app/uploads/documents/1785569192215-Dental_Board_Disposition.pdf', 1051599, 'internal', 'Dental Board', 0, '2026-08-01 07:26:32.226', '2026-08-01 07:26:32.226', NULL, NULL, NULL, NULL),
(257, 15, 1, '1785569249494-Dr_Melath_K_Alhassan_Dental_License.pdf', 'Dr Melath K Alhassan Dental License.pdf', 'application/pdf', '/app/uploads/documents/1785569249494-Dr_Melath_K_Alhassan_Dental_License.pdf', 32293, 'internal', 'Dr. Melath Dental License', 0, '2026-08-01 07:27:29.496', '2026-08-01 07:27:29.496', NULL, NULL, NULL, NULL),
(258, 15, 1, '1785569249494-Dr_Melath_K_Alhassan_Western_Dental.pdf', 'Dr Melath K Alhassan Western Dental.pdf', 'application/pdf', '/app/uploads/documents/1785569249494-Dr_Melath_K_Alhassan_Western_Dental.pdf', 1187186, 'internal', 'Dr. Melath Dental License', 0, '2026-08-01 07:27:30.563', '2026-08-01 07:27:30.563', NULL, NULL, NULL, NULL),
(259, 15, 1, '1785569249495-Dr_Melath_K_Alhassan_Western_Dental_II.pdf', 'Dr Melath K Alhassan Western Dental II.pdf', 'application/pdf', '/app/uploads/documents/1785569249495-Dr_Melath_K_Alhassan_Western_Dental_II.pdf', 1034718, 'internal', 'Dr. Melath Dental License', 0, '2026-08-01 07:27:30.474', '2026-08-01 07:27:30.474', NULL, NULL, NULL, NULL),
(260, 14, 1, '1785569494932-Amended_Complaint_4_15_26.pdf', 'Amended Complaint 4 15 26.pdf', 'application/pdf', '/app/uploads/documents/1785569494932-Amended_Complaint_4_15_26.pdf', 230973, 'internal', 'Complaint', 0, '2026-08-01 07:31:34.935', '2026-08-01 07:31:34.935', NULL, NULL, NULL, NULL),
(261, 14, 1, '1785569559011-Citation_and_Notification_of_Penalty__1_.pdf', 'Citation and Notification of Penalty (1).pdf', 'application/pdf', '/app/uploads/documents/1785569559011-Citation_and_Notification_of_Penalty__1_.pdf', 1102793, 'internal', 'Osha Citation', 0, '2026-08-01 07:32:39.026', '2026-08-01 07:32:39.026', NULL, NULL, NULL, NULL),
(262, 14, 1, '1785569619356-Disovery_Request_Aliyah_Wilson.pdf', 'Disovery Request Aliyah Wilson.pdf', 'application/pdf', '/app/uploads/documents/1785569619356-Disovery_Request_Aliyah_Wilson.pdf', 320151, 'internal', 'Correspondence', 0, '2026-08-01 07:33:39.358', '2026-08-01 07:33:39.358', NULL, NULL, NULL, NULL),
(263, 14, 1, '1785569669189-_Disclosure_2A__Teams_messages.pdf', '(Disclosure 2A )Teams messages.pdf', 'application/pdf', '/app/uploads/documents/1785569669189-_Disclosure_2A__Teams_messages.pdf', 109120, 'internal', 'General', 0, '2026-08-01 07:34:29.200', '2026-08-01 07:34:29.200', NULL, 'Incidents', NULL, NULL),
(264, 14, 1, '1785569669850-Fw__MEETING_now.pdf', 'Fw_ MEETING now.pdf', 'application/pdf', '/app/uploads/documents/1785569669850-Fw__MEETING_now.pdf', 209409, 'internal', 'General', 0, '2026-08-01 07:34:29.899', '2026-08-01 07:34:29.899', NULL, 'Incidents', NULL, NULL),
(265, 14, 1, '1785569670372-Fw__Memo__Disclosure_1a_.pdf', 'Fw_ Memo (Disclosure 1a).pdf', 'application/pdf', '/app/uploads/documents/1785569670372-Fw__Memo__Disclosure_1a_.pdf', 109331, 'internal', 'General', 0, '2026-08-01 07:34:30.386', '2026-08-01 07:34:30.386', NULL, 'Incidents', NULL, NULL),
(266, 14, 1, '1785569670179-2_9_2026_memo.pdf', '2_9_2026 memo.pdf', 'application/pdf', '/app/uploads/documents/1785569670179-2_9_2026_memo.pdf', 100224, 'internal', 'General', 0, '2026-08-01 07:34:30.181', '2026-08-01 07:34:30.181', NULL, 'Incidents', NULL, NULL),
(267, 14, 1, '1785569670181-Fw___Disclosure_1c_.pdf', 'Fw_ (Disclosure 1c).pdf', 'application/pdf', '/app/uploads/documents/1785569670181-Fw___Disclosure_1c_.pdf', 159453, 'internal', 'General', 0, '2026-08-01 07:34:30.184', '2026-08-01 07:34:30.184', NULL, 'Incidents', NULL, NULL),
(268, 14, 1, '1785569670914-Fw__report_to_Olisa_and_Hooper_1_14_26_in_housing_D-4_.pdf', 'Fw_ report to Olisa and Hooper 1_14_26 in housing D-4_.pdf', 'application/pdf', '/app/uploads/documents/1785569670914-Fw__report_to_Olisa_and_Hooper_1_14_26_in_housing_D-4_.pdf', 148341, 'internal', 'General', 0, '2026-08-01 07:34:30.939', '2026-08-01 07:34:30.939', NULL, 'Incidents', NULL, NULL),
(269, 14, 1, '1785569671384-New.pdf', 'New.pdf', 'application/pdf', '/app/uploads/documents/1785569671384-New.pdf', 153080, 'internal', 'General', 0, '2026-08-01 07:34:31.403', '2026-08-01 07:34:31.403', NULL, 'Incidents', NULL, NULL),
(270, 14, 1, '1785569671843-OSHA_Report.pdf', 'OSHA Report.pdf', 'application/pdf', '/app/uploads/documents/1785569671843-OSHA_Report.pdf', 105338, 'internal', 'General', 0, '2026-08-01 07:34:31.861', '2026-08-01 07:34:31.861', NULL, 'Incidents', NULL, NULL),
(271, 14, 1, '1785569672015-part_2.pdf', 'part 2.pdf', 'application/pdf', '/app/uploads/documents/1785569672015-part_2.pdf', 99560, 'internal', 'General', 0, '2026-08-01 07:34:32.031', '2026-08-01 07:34:32.031', NULL, 'Incidents', NULL, NULL),
(272, 14, 1, '1785569672387-Report_to_Olisa__disclosure_1B_.pdf', 'Report to Olisa (disclosure 1B).pdf', 'application/pdf', '/app/uploads/documents/1785569672387-Report_to_Olisa__disclosure_1B_.pdf', 109675, 'internal', 'General', 0, '2026-08-01 07:34:32.403', '2026-08-01 07:34:32.403', NULL, 'Incidents', NULL, NULL),
(273, 14, 1, '1785569672476-Threat__Report_to_SRN_Hardwick_and_Lieutenant_Copeland.pdf', 'Threat_ Report to SRN Hardwick and Lieutenant Copeland.pdf', 'application/pdf', '/app/uploads/documents/1785569672476-Threat__Report_to_SRN_Hardwick_and_Lieutenant_Copeland.pdf', 115057, 'internal', 'General', 0, '2026-08-01 07:34:32.492', '2026-08-01 07:34:32.492', NULL, 'Incidents', NULL, NULL),
(274, 14, 1, '1785569930888-Executeed_SPB101_Form.pdf', 'Executeed SPB101 Form.pdf', 'application/pdf', '/app/uploads/documents/1785569930888-Executeed_SPB101_Form.pdf', 1534000, 'internal', 'Complaint', 0, '2026-08-01 07:38:50.921', '2026-08-01 07:38:50.921', NULL, NULL, NULL, NULL),
(275, 14, 1, '1785569963498-Executed_Engagement_Agreement.pdf', 'Executed Engagement Agreement.pdf', 'application/pdf', '/app/uploads/documents/1785569963498-Executed_Engagement_Agreement.pdf', 1536253, 'internal', 'Contract', 0, '2026-08-01 07:39:23.525', '2026-08-01 07:39:23.525', NULL, NULL, NULL, NULL),
(276, 14, 1, '1785570109344-Office_of_Attorney_General.pdf', 'Office of Attorney General.pdf', 'application/pdf', '/app/uploads/documents/1785570109344-Office_of_Attorney_General.pdf', 520518, 'internal', 'Correspondence', 0, '2026-08-01 07:41:49.355', '2026-08-01 07:41:49.355', NULL, NULL, NULL, NULL),
(277, 14, 1, '1785570109344-Position_Change_Notice.pdf', 'Position Change Notice.pdf', 'application/pdf', '/app/uploads/documents/1785570109344-Position_Change_Notice.pdf', 1458270, 'internal', 'Correspondence', 0, '2026-08-01 07:41:49.555', '2026-08-01 07:41:49.555', NULL, NULL, NULL, NULL),
(278, 14, 1, '1785570109344-Ceast_and_Desist_Order.pdf', 'Ceast and Desist Order.pdf', 'application/pdf', '/app/uploads/documents/1785570109344-Ceast_and_Desist_Order.pdf', 1515872, 'internal', 'Correspondence', 0, '2026-08-01 07:41:49.581', '2026-08-01 07:41:49.581', NULL, NULL, NULL, NULL),
(279, 14, 1, '1785570111916-State_Personnel_Board_Request_2.pdf', 'State Personnel Board Request 2.pdf', 'application/pdf', '/app/uploads/documents/1785570111916-State_Personnel_Board_Request_2.pdf', 100135, 'internal', 'Correspondence', 0, '2026-08-01 07:41:51.918', '2026-08-01 07:41:51.918', NULL, NULL, NULL, NULL),
(280, 14, 1, '1785570112869-State_Personnel_Board_Request.pdf', 'State Personnel Board Request.pdf', 'application/pdf', '/app/uploads/documents/1785570112869-State_Personnel_Board_Request.pdf', 367292, 'internal', 'Correspondence', 0, '2026-08-01 07:41:52.871', '2026-08-01 07:41:52.871', NULL, NULL, NULL, NULL),
(281, 88, 1, '1785747312086_signed_17.pdf', 'Signed_rt.pdf', 'application/pdf', 'C:\\Users\\abc\\Desktop\\legal-deepak-update\\legal-case-managemnt\\uploads\\documents\\1785747312086_signed_17.pdf', 8423, 'client_shared', 'Contract', 0, '2026-08-03 08:55:12.088', '2026-08-03 08:55:12.088', NULL, NULL, NULL, NULL),
(282, 90, 1, 'G_matter-90_1785751543041.pdf', 'g_28.pdf', 'application/pdf', 'uploads\\generated\\G_matter-90_1785751543041.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:05:43.049', '2026-08-03 10:05:43.049', NULL, 'Court Forms', NULL, NULL),
(283, 90, 1, 'G_matter-90_1785751807704.pdf', 'g_28.pdf', 'application/pdf', 'uploads\\generated\\G_matter-90_1785751807704.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:10:07.710', '2026-08-03 10:10:07.710', NULL, 'Court Forms', NULL, NULL),
(284, 88, 1, 'G-28_matter-88_1785751986449.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-88_1785751986449.pdf', 435943, 'internal', NULL, 0, '2026-08-03 10:13:06.458', '2026-08-03 10:13:06.458', NULL, 'Court Forms', NULL, NULL),
(285, 88, 1, 'G-28_matter-88_1785752321578.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-88_1785752321578.pdf', 435943, 'internal', NULL, 0, '2026-08-03 10:18:41.590', '2026-08-03 10:18:41.590', NULL, 'Court Forms', NULL, NULL),
(286, 90, 1, 'G-28_matter-90_1785752390555.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-90_1785752390555.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:19:50.573', '2026-08-03 10:19:50.573', NULL, 'Court Forms', NULL, NULL),
(287, 90, 1, 'G-28_matter-90_1785752590912.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-90_1785752590912.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:23:10.917', '2026-08-03 10:23:10.917', NULL, 'Court Forms', NULL, NULL),
(288, 90, 1, 'I-130_matter-90_1785752598978.pdf', 'I-130_I-130.pdf', 'application/pdf', 'uploads\\generated\\I-130_matter-90_1785752598978.pdf', 971723, 'internal', NULL, 0, '2026-08-03 10:23:18.984', '2026-08-03 10:23:18.984', NULL, 'Court Forms', NULL, NULL),
(289, 90, 1, 'G-28_matter-90_1785752642111.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-90_1785752642111.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:24:02.120', '2026-08-03 10:24:02.120', NULL, 'Court Forms', NULL, NULL),
(290, 90, 1, 'I-130_matter-90_1785752649961.pdf', 'I-130_I-130.pdf', 'application/pdf', 'uploads\\generated\\I-130_matter-90_1785752649961.pdf', 971723, 'internal', NULL, 0, '2026-08-03 10:24:09.967', '2026-08-03 10:24:09.967', NULL, 'Court Forms', NULL, NULL),
(291, 8, 1, 'G-28_matter-8_1785752752126.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-8_1785752752126.pdf', 435969, 'internal', NULL, 0, '2026-08-03 10:25:52.132', '2026-08-03 10:25:52.132', NULL, 'Court Forms', NULL, NULL),
(292, 8, 1, 'I-130_matter-8_1785752758620.pdf', 'I-130_I-130.pdf', 'application/pdf', 'uploads\\generated\\I-130_matter-8_1785752758620.pdf', 971725, 'internal', NULL, 0, '2026-08-03 10:25:58.629', '2026-08-03 10:25:58.629', NULL, 'Court Forms', NULL, NULL),
(293, 90, 1, 'G-28_matter-90_1785752927993.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-90_1785752927993.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:28:48.010', '2026-08-03 10:28:48.010', NULL, 'Court Forms', NULL, NULL),
(294, 90, 1, 'I-130_matter-90_1785752934428.pdf', 'I-130_I-130.pdf', 'application/pdf', 'uploads\\generated\\I-130_matter-90_1785752934428.pdf', 971718, 'internal', NULL, 0, '2026-08-03 10:28:54.451', '2026-08-03 10:28:54.451', NULL, 'Court Forms', NULL, NULL),
(295, 90, 1, 'CM-010_matter-90_1785752976120.pdf', 'CM-010_unlocked.pdf', 'application/pdf', 'uploads\\generated\\CM-010_matter-90_1785752976120.pdf', 165983, 'internal', NULL, 0, '2026-08-03 10:29:36.139', '2026-08-03 10:29:36.139', NULL, 'Court Forms', NULL, NULL),
(296, 90, 1, 'CM-010_matter-90_1785753354771.pdf', 'CM-010_Civil Case Cover Sheet.pdf', 'application/pdf', 'uploads\\generated\\CM-010_matter-90_1785753354771.pdf', 165936, 'internal', NULL, 0, '2026-08-03 10:35:54.789', '2026-08-03 10:35:54.789', NULL, 'Court Forms', NULL, NULL),
(297, 90, 1, 'G-28_matter-90_1785753625525.pdf', 'G-28_Notice of Entry of Appearance as Attorney or Accredited Representative (USCIS).pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-90_1785753625525.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:40:25.533', '2026-08-03 10:40:25.533', NULL, 'Court Forms', NULL, NULL),
(298, 90, 1, 'FW-001_matter-90_1785753641538.pdf', 'FW-001_Request to Waive Court Fees.pdf', 'application/pdf', 'uploads\\generated\\FW-001_matter-90_1785753641538.pdf', 203131, 'internal', NULL, 0, '2026-08-03 10:40:41.543', '2026-08-03 10:40:41.543', NULL, 'Court Forms', NULL, NULL),
(299, 88, 1, 'G-28_matter-88_1785754392972.pdf', 'G-28_Notice of Entry of Appearance as Attorney or Accredited Representative (USCIS).pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-88_1785754392972.pdf', 435943, 'internal', NULL, 0, '2026-08-03 10:53:12.986', '2026-08-03 10:53:12.986', NULL, 'Court Forms', NULL, NULL),
(300, 90, 1, 'G-28_matter-90_1785754570298.pdf', 'G-28_Notice of Entry of Appearance as Attorney or Accredited Representative (USCIS).pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-90_1785754570298.pdf', 435964, 'internal', NULL, 0, '2026-08-03 10:56:10.304', '2026-08-03 10:56:10.304', NULL, 'Court Forms', NULL, NULL),
(301, 90, 1, 'CIV-110_matter-90_1785754617292.pdf', 'CIV-110_Request for Dismissal.pdf', 'application/pdf', 'uploads\\generated\\CIV-110_matter-90_1785754617292.pdf', 2558777, 'internal', NULL, 0, '2026-08-03 10:56:57.333', '2026-08-03 10:56:57.333', NULL, 'Court Forms', NULL, NULL),
(302, 94, 1, '1785910811673-Untitled_document__1___1_.docx', 'Untitled document (1) (1).docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 'C:\\Users\\abc\\Desktop\\legal-deepak-update\\legal-case-managemnt\\uploads\\documents\\1785910811673-Untitled_document__1___1_.docx', 159774, 'internal', 'testFolder', 0, '2026-08-05 06:20:11.682', '2026-08-05 06:20:11.682', NULL, NULL, NULL, NULL),
(303, 94, 1, '1785911351829-mohamed-rishfaan-dRWGGrlVOmk-unsplash.jpg', 'mohamed-rishfaan-dRWGGrlVOmk-unsplash.jpg', 'image/jpeg', 'C:\\Users\\abc\\Desktop\\legal-deepak-update\\legal-case-managemnt\\uploads\\documents\\1785911351829-mohamed-rishfaan-dRWGGrlVOmk-unsplash.jpg', 680933, 'internal', 'Mishrif', 0, '2026-08-05 06:29:11.837', '2026-08-05 06:29:11.837', NULL, NULL, NULL, NULL),
(304, 8, 1, 'CIV-110_matter-8_1787382216120.pdf', 'CIV-110_Request for Dismissal.pdf', 'application/pdf', 'uploads/generated/CIV-110_matter-8_1787382216120.pdf', 2558662, 'internal', NULL, 0, '2026-08-22 07:03:36.160', '2026-08-22 07:03:36.160', NULL, 'Court Forms', NULL, NULL),
(305, 8, 1, 'CIV-110_matter-8_1787382234129.pdf', 'CIV-110_Request for Dismissal.pdf', 'application/pdf', 'uploads/generated/CIV-110_matter-8_1787382234129.pdf', 2558662, 'internal', NULL, 0, '2026-08-22 07:03:54.160', '2026-08-22 07:03:54.160', NULL, 'Court Forms', NULL, NULL),
(306, 94, 1, 'FW-001_matter-94_1787433548687.pdf', 'FW-001_Request to Waive Court Fees.pdf', 'application/pdf', 'uploads/generated/FW-001_matter-94_1787433548687.pdf', 148088, 'internal', NULL, 0, '2026-08-22 21:19:08.723', '2026-08-22 21:19:08.723', NULL, 'Court Forms', NULL, NULL),
(307, 94, 1, 'FW-001_matter-94_1787433595713.pdf', 'FW-001_Request to Waive Court Fees.pdf', 'application/pdf', 'uploads/generated/FW-001_matter-94_1787433595713.pdf', 148088, 'internal', NULL, 0, '2026-08-22 21:19:55.745', '2026-08-22 21:19:55.745', NULL, 'Court Forms', NULL, NULL),
(308, 94, 1, 'CM-010_matter-94_1787433618660.pdf', 'CM-010_Civil Case Cover Sheet.pdf', 'application/pdf', 'uploads/generated/CM-010_matter-94_1787433618660.pdf', 166511, 'internal', NULL, 0, '2026-08-22 21:20:18.697', '2026-08-22 21:20:18.697', NULL, 'Court Forms', NULL, NULL),
(309, 94, 1, 'FW-001_matter-94_1787433654688.pdf', 'FW-001_Request to Waive Court Fees.pdf', 'application/pdf', 'uploads/generated/FW-001_matter-94_1787433654688.pdf', 148088, 'internal', NULL, 0, '2026-08-22 21:20:54.713', '2026-08-22 21:20:54.713', NULL, 'Court Forms', NULL, NULL),
(310, 90, 1, '1787694657837-inglewood_1708.pdf', 'inglewood_1708.pdf', 'application/pdf', '/app/uploads/documents/1787694657837-inglewood_1708.pdf', 22767, 'internal', 'General', 0, '2026-08-25 21:50:57.841', '2026-08-25 21:50:57.841', NULL, NULL, NULL, NULL),
(311, 90, 1, '1787694657785-Upton_Lavern.pdf', 'Upton Lavern.pdf', 'application/pdf', '/app/uploads/documents/1787694657785-Upton_Lavern.pdf', 148308, 'internal', 'General', 0, '2026-08-25 21:50:58.070', '2026-08-25 21:50:58.070', NULL, NULL, NULL, NULL),
(312, 13, 1, '1787695373909-Billing___Claim_7.92826.pdf', 'Billing & Claim 7.92826.pdf', 'application/pdf', '/app/uploads/documents/1787695373909-Billing___Claim_7.92826.pdf', 294820, 'internal', 'General', 0, '2026-08-25 22:02:54.105', '2026-08-25 22:02:54.105', NULL, NULL, NULL, NULL),
(313, 13, 1, '1787695373915-Ibrahim_Daramy___PR-2__08.11.2026.pdf', 'Ibrahim Daramy,  PR-2  08.11.2026.pdf', 'application/pdf', '/app/uploads/documents/1787695373915-Ibrahim_Daramy___PR-2__08.11.2026.pdf', 210814, 'internal', 'General', 0, '2026-08-25 22:02:54.105', '2026-08-25 22:02:54.105', NULL, NULL, NULL, NULL),
(314, 13, 1, '1787695373914-Billing___Claim_8.11.26.pdf', 'Billing & Claim 8.11.26.pdf', 'application/pdf', '/app/uploads/documents/1787695373914-Billing___Claim_8.11.26.pdf', 294895, 'internal', 'General', 0, '2026-08-25 22:02:54.217', '2026-08-25 22:02:54.217', NULL, NULL, NULL, NULL),
(315, 13, 1, '1787695374428-Ibrahim_Darmay_PR-2__07.28.2026_.pdf', 'Ibrahim Darmay PR-2  07.28.2026).pdf', 'application/pdf', '/app/uploads/documents/1787695374428-Ibrahim_Darmay_PR-2__07.28.2026_.pdf', 213059, 'internal', 'General', 0, '2026-08-25 22:02:54.431', '2026-08-25 22:02:54.431', NULL, NULL, NULL, NULL),
(316, 13, 1, '1787695374437-Billing___Claim_7.14.26.pdf', 'Billing & Claim 7.14.26.pdf', 'application/pdf', '/app/uploads/documents/1787695374437-Billing___Claim_7.14.26.pdf', 294989, 'internal', 'General', 0, '2026-08-25 22:02:54.497', '2026-08-25 22:02:54.497', NULL, NULL, NULL, NULL),
(317, 13, 1, '1787695374543-Ibrahim_Daramy__PR-2_07.14.2026.pdf', 'Ibrahim Daramy, PR-2 07.14.2026.pdf', 'application/pdf', '/app/uploads/documents/1787695374543-Ibrahim_Daramy__PR-2_07.14.2026.pdf', 249714, 'internal', 'General', 0, '2026-08-25 22:02:54.545', '2026-08-25 22:02:54.545', NULL, NULL, NULL, NULL),
(318, 13, 1, '1787695374730-Billing___Claim_7.9.26.pdf', 'Billing & Claim 7.9.26.pdf', 'application/pdf', '/app/uploads/documents/1787695374730-Billing___Claim_7.9.26.pdf', 294768, 'internal', 'General', 0, '2026-08-25 22:02:54.733', '2026-08-25 22:02:54.733', NULL, NULL, NULL, NULL),
(319, 90, 1, '1787701943718-Earning_Statement.pdf', 'Earning Statement.pdf', 'application/pdf', '/app/uploads/documents/1787701943718-Earning_Statement.pdf', 171527, 'internal', 'General', 0, '2026-08-25 23:52:27.999', '2026-08-25 23:52:27.999', NULL, 'levy', NULL, NULL),
(320, 90, 1, '1787701945387-Lavern_-_Kaiser.jpeg', 'Lavern - Kaiser.jpeg', 'image/jpeg', '/app/uploads/documents/1787701945387-Lavern_-_Kaiser.jpeg', 226916, 'internal', 'General', 0, '2026-08-25 23:52:29.495', '2026-08-25 23:52:29.495', NULL, 'levy', NULL, NULL),
(321, 90, 1, '1787701945560-Laverne_-_ID.jpeg', 'Laverne - ID.jpeg', 'image/jpeg', '/app/uploads/documents/1787701945560-Laverne_-_ID.jpeg', 246072, 'internal', 'General', 0, '2026-08-25 23:52:29.966', '2026-08-25 23:52:29.966', NULL, 'levy', NULL, NULL),
(327, 13, 1, '1791464153625-Updates_accounts.pdf', 'Updates accounts.pdf', 'application/pdf', 'C:\\Users\\HGP\\Desktop\\intern projects\\Leagel Case\\Lage-Case-Backend\\uploads\\documents\\1791464153625-Updates_accounts.pdf', 3514494, 'internal', 'Complaint', 0, '2026-10-08 12:55:53.699', '2026-10-08 12:55:53.699', NULL, NULL, NULL, NULL),
(329, 90, 1, 'CIV-110_matter-90_1791464780111.pdf', 'CIV-110_Request for Dismissal.pdf', 'application/pdf', 'uploads\\generated\\CIV-110_matter-90_1791464780111.pdf', 2558774, 'internal', NULL, 0, '2026-10-08 13:06:20.125', '2026-10-08 13:06:20.125', NULL, 'Court Forms', NULL, NULL);
INSERT INTO `documents` (`id`, `matter_id`, `uploaded_by_user_id`, `file_name`, `original_name`, `mime_type`, `file_path`, `file_size`, `visibility`, `category`, `is_signature_required`, `created_at`, `updated_at`, `folder_id`, `folder_path`, `doc_description`, `doc_type`) VALUES
(330, 95, 1, 'G-28_matter-95_1791464864521.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-95_1791464864521.pdf', 161689, 'internal', NULL, 0, '2026-10-08 13:07:44.531', '2026-10-08 13:07:44.531', NULL, 'Court Forms', NULL, NULL),
(331, 90, 1, 'G-28_matter-90_1791464962824.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-90_1791464962824.pdf', 161690, 'internal', NULL, 0, '2026-10-08 13:09:22.839', '2026-10-08 13:09:22.839', NULL, 'Court Forms', NULL, NULL),
(332, 96, 1, 'CIV-110_matter-96_1791539268436.pdf', 'CIV-110_Request for Dismissal.pdf', 'application/pdf', 'uploads\\generated\\CIV-110_matter-96_1791539268436.pdf', 2558946, 'internal', NULL, 0, '2026-10-09 09:47:48.445', '2026-10-09 09:47:48.445', NULL, 'Court Forms', NULL, NULL),
(333, 90, 1, 'CM-010_matter-90_1791539955939.pdf', 'CM-010_Civil Case Cover Sheet.pdf', 'application/pdf', 'uploads\\generated\\CM-010_matter-90_1791539955939.pdf', 166044, 'internal', NULL, 0, '2026-10-09 09:59:15.953', '2026-10-09 09:59:15.953', NULL, 'Court Forms', NULL, NULL),
(334, 96, 1, 'G-28_matter-96_1791541970727.pdf', 'G-28_G-28.pdf', 'application/pdf', 'uploads\\generated\\G-28_matter-96_1791541970727.pdf', 161689, 'internal', NULL, 0, '2026-10-09 10:32:50.741', '2026-10-09 10:32:50.741', NULL, 'Court Forms', NULL, NULL),
(335, 90, 1, 'I-130_matter-90_1791541989511.pdf', 'I-130_Petition for Alien Relative.pdf', 'application/pdf', 'uploads\\generated\\I-130_matter-90_1791541989511.pdf', 971773, 'internal', NULL, 0, '2026-10-09 10:33:09.521', '2026-10-09 10:33:09.521', NULL, 'Court Forms', NULL, NULL),
(336, 17, 1, 'FW-001_matter-17_1791542057069.pdf', 'FW-001_Request to Waive Court Fees.pdf', 'application/pdf', 'uploads\\generated\\FW-001_matter-17_1791542057069.pdf', 203076, 'internal', NULL, 0, '2026-10-09 10:34:17.079', '2026-10-09 10:34:17.079', NULL, 'Court Forms', NULL, NULL),
(337, 96, 1, 'CIV-110_matter-96_1791542784700.pdf', 'CIV-110_Request for Dismissal.pdf', 'application/pdf', 'uploads\\generated\\CIV-110_matter-96_1791542784700.pdf', 2558917, 'internal', NULL, 0, '2026-10-09 10:46:24.724', '2026-10-09 10:46:24.724', NULL, 'Court Forms', NULL, NULL),
(338, 96, 1, '1791548943683_signed_25.pdf', 'Signed_Formal Correspondence - TsBSwbnnLcWxsHXUM - Car accident / injury.pdf', 'application/pdf', 'C:\\Users\\HGP\\Desktop\\intern projects\\Leagel Case\\Lage-Case-Backend\\uploads\\documents\\1791548943683_signed_25.pdf', 5237, 'client_shared', 'Contract', 0, '2026-10-09 12:29:03.692', '2026-10-09 12:29:03.692', NULL, NULL, NULL, NULL),
(339, 17, 1, 'FW-001_matter-17_1791623736098.pdf', 'FW-001_Request to Waive Court Fees.pdf', 'application/pdf', 'uploads\\generated\\FW-001_matter-17_1791623736098.pdf', 203162, 'internal', NULL, 0, '2026-10-10 09:15:36.127', '2026-10-10 09:15:36.127', NULL, 'Court Forms', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `document_categories`
--

CREATE TABLE `document_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_categories`
--

INSERT INTO `document_categories` (`id`, `name`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Pleadings', 1, '2026-06-22 05:43:05.419', '2026-06-22 05:43:05.419'),
(2, 'Motions', 1, '2026-06-22 05:43:05.447', '2026-06-22 05:43:05.447'),
(3, 'Discovery', 1, '2026-06-22 05:43:05.451', '2026-06-22 05:43:05.451'),
(4, 'Medical Records', 1, '2026-06-22 05:43:05.455', '2026-06-22 05:43:05.455'),
(5, 'Evidence', 1, '2026-06-22 05:43:05.461', '2026-06-22 05:43:05.461'),
(6, 'Contracts', 1, '2026-06-22 05:43:05.464', '2026-06-22 05:43:05.464'),
(7, 'Invoices', 1, '2026-06-22 05:43:05.467', '2026-06-22 05:43:05.467'),
(8, 'Correspondence', 1, '2026-06-22 05:43:05.471', '2026-06-22 05:43:05.471'),
(9, 'Other', 1, '2026-06-22 05:43:05.474', '2026-06-22 05:43:05.474');

-- --------------------------------------------------------

--
-- Table structure for table `drafts`
--

CREATE TABLE `drafts` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `category` varchar(191) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `status` enum('draft','ready','sent_for_signature','signed') NOT NULL DEFAULT 'draft',
  `created_by_user_id` int(11) NOT NULL,
  `last_updated_by_user_id` int(11) DEFAULT NULL,
  `sent_for_signature_at` datetime(3) DEFAULT NULL,
  `signed_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `signed_document_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `drafts`
--

INSERT INTO `drafts` (`id`, `matter_id`, `title`, `category`, `content`, `status`, `created_by_user_id`, `last_updated_by_user_id`, `sent_for_signature_at`, `signed_at`, `created_at`, `updated_at`, `signed_document_id`) VALUES
(15, 86, 'rt', 'contract', 'Ye prompt use karo. Ye **strictly sirf Letter Preview ko polish karega**. Kisi aur module ko touch nahi karega.\n\n\n---\n\n# Deliverable\n\nRefine only the **Letter Preview layout** to a polished, professional legal document standard.\n\nThe implementation must remain isolated, minimal, production-safe, ', 'draft', 9, 9, NULL, NULL, '2026-07-31 12:11:51.648', '2026-07-31 12:11:51.648', NULL),
(17, 88, 'rt', 'contract', 'Ye prompt use karo. Ye **strictly sirf Letter Preview ko polish karega**. Kisi aur module ko touch nahi karega.\n\n\n---\n\n# Deliverable\n\nRefine only the **Letter Preview layout** to a polished, professional legal document standard.\n\nThe implementation must remain isolated, minimal, production-safe, ', 'signed', 1, 1, '2026-08-03 08:54:49.964', '2026-08-03 08:55:12.089', '2026-08-03 08:54:44.630', '2026-08-03 08:55:12.090', 281),
(18, 88, 'qwerty', 'agreement', 'qwerty\nasvdfg', 'draft', 1, 1, NULL, NULL, '2026-08-03 09:29:25.419', '2026-08-03 09:29:25.419', NULL),
(19, 88, 'qwerty', 'agreement', 'qwerty\nasvdfg', 'draft', 1, 1, NULL, NULL, '2026-08-03 09:30:36.570', '2026-08-03 09:30:36.570', NULL),
(20, 22, 'rt', 'contract', 'Ye prompt use karo. Ye **strictly sirf Letter Preview ko polish karega**. Kisi aur module ko touch nahi karega.\n\n\n---\n\n# Deliverable\n\nRefine only the **Letter Preview layout** to a polished, professional legal document standard.\n\nThe implementation must remain isolated, minimal, production-safe, ', 'sent_for_signature', 1, 1, '2026-08-05 11:11:56.750', NULL, '2026-08-05 11:11:48.075', '2026-08-05 11:11:56.751', NULL),
(25, 96, 'Formal Correspondence - TsBSwbnnLcWxsHXUM - Car accident / injury', 'letter', '<!--LETTER_META:{\"delivery_method\":\"email\",\"delivery_email\":\"la.y.ob.u.xog88@gmail.com\",\"recipient_name\":\"TsBSwbnnLcWxsHXUM\",\"recipient_address\":\"\"}-->\nDear TsBSwbnnLcWxsHXUM,\n\nWe are writing to provide you with a formal update regarding TsBSwbnnLcWxsHXUM - Car accident / injury (Matter #CA-2026-0016).\n\n[Please enter the details of your correspondence here...]\n\nShould you have any questions or require additional documentation, please contact our office directly at {{FirmPhone}} or via email at {{FirmEmail}}.\n\nThank you for your cooperation.\n\nSincerely,\nVictoria Tulsidas, Esq.', 'signed', 1, NULL, '2026-10-09 12:28:50.831', '2026-10-09 12:29:03.710', '2026-10-09 12:28:24.416', '2026-10-09 12:29:03.712', 338);

-- --------------------------------------------------------

--
-- Table structure for table `email_accounts`
--

CREATE TABLE `email_accounts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `provider` varchar(191) NOT NULL,
  `email_address` varchar(191) NOT NULL,
  `smtp_host` varchar(191) DEFAULT NULL,
  `smtp_port` int(11) DEFAULT NULL,
  `imap_host` varchar(191) DEFAULT NULL,
  `imap_port` int(11) DEFAULT NULL,
  `username` varchar(191) DEFAULT NULL,
  `password` varchar(191) DEFAULT NULL,
  `access_token` text DEFAULT NULL,
  `refresh_token` text DEFAULT NULL,
  `sync_status` varchar(191) DEFAULT NULL,
  `last_sync_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_accounts`
--

INSERT INTO `email_accounts` (`id`, `user_id`, `provider`, `email_address`, `smtp_host`, `smtp_port`, `imap_host`, `imap_port`, `username`, `password`, `access_token`, `refresh_token`, `sync_status`, `last_sync_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'titan', 'demogmail01@gmail.com', 'smtp.titan.email', 465, 'imap.titan.email', 993, 'demogmail01@gmail.com', '12245', NULL, NULL, 'connected', NULL, '2026-07-17 12:26:19.634', '2026-07-17 12:26:19.634'),
(2, 1, 'titan', 'a@vktori.com', 'smtp.titan.email', 465, 'imap.titan.email', 993, 'a@vktori.com', '1234', NULL, NULL, 'connected', NULL, '2026-07-17 12:30:38.734', '2026-07-17 12:30:38.734'),
(3, 1, 'titan', 'admin@vktori.com', 'smtp.titan.email', 465, 'imap.titan.email', 993, 'admin@vktori.com', '1234', NULL, NULL, 'connected', NULL, '2026-07-24 06:40:59.162', '2026-07-24 06:40:59.162'),
(4, 1, 'titan', 'admin@vktori.com', 'smtp.titan.email', 465, 'imap.titan.email', 993, 'admin@vktori.com', '1234', NULL, NULL, 'connected', NULL, '2026-07-24 06:41:33.853', '2026-07-24 06:41:33.853'),
(5, 1, 'titan', 'abc@gmail.com', 'smtp.titan.email', 465, 'imap.titan.email', 993, 'abc@gmail.com', 'admin123', NULL, NULL, 'connected', NULL, '2026-07-24 06:42:26.717', '2026-07-24 06:42:26.717');

-- --------------------------------------------------------

--
-- Table structure for table `esign_requests`
--

CREATE TABLE `esign_requests` (
  `id` int(11) NOT NULL,
  `document_id` int(11) DEFAULT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL,
  `signer_name` varchar(255) NOT NULL,
  `signer_email` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `provider` varchar(50) NOT NULL DEFAULT 'native',
  `status` varchar(50) NOT NULL DEFAULT 'pending',
  `external_id` varchar(255) DEFAULT NULL,
  `signature_url` text DEFAULT NULL,
  `signed_at` datetime(3) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_attendees`
--

CREATE TABLE `event_attendees` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'pending',
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `is_optional` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_attendees`
--

INSERT INTO `event_attendees` (`id`, `event_id`, `user_id`, `email`, `status`, `created_at`, `is_optional`) VALUES
(18, 16, 3, NULL, 'pending', '2026-07-14 12:36:48.782', 0),
(19, 16, 3, NULL, 'pending', '2026-07-14 12:36:48.782', 1),
(20, 16, NULL, 'test', 'pending', '2026-07-14 12:36:48.782', 0),
(21, 16, NULL, 'purpose', 'pending', '2026-07-14 12:36:48.782', 1),
(4460, 99, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.672', 0),
(4461, 99, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.672', 1),
(4462, 99, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.672', 1),
(4463, 99, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.672', 1),
(4464, 70, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.681', 0),
(4465, 70, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.681', 1),
(4466, 70, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.681', 1),
(4467, 70, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.681', 1),
(4468, 63, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.685', 0),
(4469, 63, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.685', 1),
(4470, 63, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.685', 1),
(4471, 59, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.689', 0),
(4472, 59, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.689', 1),
(4473, 59, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.689', 1),
(4474, 93, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.693', 0),
(4475, 93, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.693', 1),
(4476, 93, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.693', 1),
(4477, 93, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.693', 1),
(4478, 90, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.696', 0),
(4479, 90, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.696', 1),
(4480, 90, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.696', 1),
(4481, 95, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.701', 0),
(4482, 95, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.701', 1),
(4483, 95, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.701', 1),
(4484, 89, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.705', 0),
(4485, 89, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.705', 1),
(4486, 89, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.705', 1),
(4487, 89, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.705', 1),
(4488, 60, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.709', 0),
(4489, 60, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.709', 1),
(4490, 60, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.709', 1),
(4491, 82, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.713', 0),
(4492, 82, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.713', 1),
(4493, 82, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.713', 1),
(4494, 92, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.717', 0),
(4495, 92, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.717', 1),
(4496, 92, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.717', 1),
(4497, 92, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.717', 1),
(4498, 62, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.721', 0),
(4499, 62, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.721', 1),
(4500, 62, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.721', 1),
(4501, 83, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.724', 0),
(4502, 83, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.724', 1),
(4503, 83, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.724', 1),
(4504, 52, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.729', 0),
(4505, 52, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.729', 1),
(4506, 78, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.732', 0),
(4507, 78, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.732', 1),
(4508, 78, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.732', 1),
(4509, 78, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.732', 1),
(4510, 80, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.736', 0),
(4511, 80, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.736', 1),
(4512, 80, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.736', 1),
(4513, 88, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.739', 0),
(4514, 88, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.739', 1),
(4515, 88, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.739', 1),
(4516, 88, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.739', 1),
(4517, 72, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.743', 0),
(4518, 72, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.743', 1),
(4519, 72, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.743', 1),
(4520, 72, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.743', 1),
(4521, 94, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.747', 0),
(4522, 94, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.747', 1),
(4523, 94, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.747', 1),
(4524, 94, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.747', 1),
(4525, 86, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.751', 0),
(4526, 86, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.751', 1),
(4527, 86, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.751', 1),
(4528, 86, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.751', 1),
(4529, 53, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.754', 0),
(4530, 53, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.754', 1),
(4531, 68, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.758', 0),
(4532, 68, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.758', 1),
(4533, 68, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.758', 1),
(4534, 91, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.763', 0),
(4535, 91, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.763', 1),
(4536, 91, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.763', 1),
(4537, 91, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.763', 1),
(4538, 75, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.766', 0),
(4539, 75, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.766', 1),
(4540, 75, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.766', 1),
(4541, 75, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.766', 1),
(4542, 64, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.770', 0),
(4543, 64, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.770', 1),
(4544, 64, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.770', 1),
(4545, 74, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.773', 0),
(4546, 74, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.773', 1),
(4547, 74, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.773', 1),
(4548, 74, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.773', 1),
(4549, 77, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.777', 0),
(4550, 77, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.777', 1),
(4551, 77, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.777', 1),
(4552, 77, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.777', 1),
(4553, 66, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.781', 0),
(4554, 66, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.781', 1),
(4555, 66, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.781', 1),
(4556, 58, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.785', 0),
(4557, 58, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.785', 1),
(4558, 58, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.785', 1),
(4559, 57, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.789', 0),
(4560, 57, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.789', 1),
(4561, 57, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.789', 1),
(4562, 69, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.792', 0),
(4563, 69, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.792', 1),
(4564, 69, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.792', 1),
(4565, 69, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.792', 1),
(4566, 67, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.796', 0),
(4567, 67, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.796', 1),
(4568, 67, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.796', 1),
(4569, 73, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.799', 0),
(4570, 73, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.799', 1),
(4571, 73, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.799', 1),
(4572, 73, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.799', 1),
(4573, 81, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.804', 0),
(4574, 81, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.804', 1),
(4575, 81, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.804', 1),
(4576, 71, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.807', 0),
(4577, 71, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.807', 1),
(4578, 71, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.807', 1),
(4579, 71, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.807', 1),
(4580, 100, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.811', 0),
(4581, 100, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.811', 1),
(4582, 100, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.811', 1),
(4583, 100, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.811', 1),
(4584, 85, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.815', 0),
(4585, 85, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.815', 1),
(4586, 85, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.815', 1),
(4587, 85, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.815', 1),
(4588, 98, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.819', 0),
(4589, 98, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.819', 1),
(4590, 98, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.819', 1),
(4591, 98, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.819', 1),
(4592, 51, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.822', 0),
(4593, 51, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.822', 1),
(4594, 51, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.822', 1),
(4595, 96, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.826', 0),
(4596, 96, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.826', 1),
(4597, 96, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.826', 1),
(4598, 96, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.826', 1),
(4599, 79, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.829', 0),
(4600, 79, NULL, 'luciateran21@gmail.com', 'pending', '2026-10-08 11:25:09.829', 1),
(4601, 79, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.829', 1),
(4602, 97, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.834', 0),
(4603, 97, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.834', 1),
(4604, 97, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.834', 1),
(4605, 97, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.834', 1),
(4606, 65, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.838', 0),
(4607, 65, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.838', 1),
(4608, 65, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.838', 1),
(4609, 84, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.841', 0),
(4610, 84, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.841', 1),
(4611, 84, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.841', 1),
(4612, 84, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.841', 1),
(4613, 87, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.845', 0),
(4614, 87, NULL, 'parasnalini072@gmail.com', 'pending', '2026-10-08 11:25:09.845', 1),
(4615, 87, NULL, 'lightlabcreation@gmail.com', 'pending', '2026-10-08 11:25:09.845', 1),
(4616, 87, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.845', 1),
(4617, 87, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.845', 1),
(4618, 87, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.845', 1),
(4619, 61, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.848', 0),
(4620, 61, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.848', 1),
(4621, 61, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.848', 1),
(4622, 76, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.852', 0),
(4623, 76, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.852', 1),
(4624, 76, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.852', 1),
(4625, 76, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.852', 1),
(4626, 56, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.855', 0),
(4627, 56, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.855', 1),
(4628, 56, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.855', 1),
(4629, 101, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.858', 0),
(4630, 101, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.858', 1),
(4631, 101, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.858', 1),
(4632, 101, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.858', 1),
(4633, 112, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.862', 0),
(4634, 112, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.862', 1),
(4635, 112, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.862', 1),
(4636, 112, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.862', 1),
(4637, 110, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.866', 0),
(4638, 110, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.866', 1),
(4639, 110, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.866', 1),
(4640, 110, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.866', 1),
(4641, 105, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.869', 0),
(4642, 105, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.869', 1),
(4643, 105, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.869', 1),
(4644, 105, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.869', 1),
(4645, 106, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.873', 0),
(4646, 106, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.873', 1),
(4647, 106, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.873', 1),
(4648, 106, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.873', 1),
(4649, 114, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.876', 0),
(4650, 114, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.876', 1),
(4651, 114, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.876', 1),
(4652, 114, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.876', 1),
(4653, 102, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.880', 0),
(4654, 102, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.880', 1),
(4655, 102, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.880', 1),
(4656, 102, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.880', 1),
(4657, 103, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.883', 0),
(4658, 103, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.883', 1),
(4659, 103, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.883', 1),
(4660, 103, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.883', 1),
(4661, 116, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.887', 0),
(4662, 116, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.887', 1),
(4663, 116, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.887', 1),
(4664, 108, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.890', 0),
(4665, 108, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.890', 1),
(4666, 108, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.890', 1),
(4667, 108, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.890', 1),
(4668, 117, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.894', 0),
(4669, 117, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.894', 1),
(4670, 117, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.894', 1),
(4671, 117, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.894', 1),
(4672, 118, NULL, 'mail@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.897', 0),
(4673, 118, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.897', 1),
(4674, 118, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.897', 1),
(4675, 124, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.900', 0),
(4676, 124, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.900', 1),
(4681, 109, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.908', 0),
(4682, 109, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.908', 1),
(4683, 109, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.908', 1),
(4684, 109, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.908', 1),
(4685, 115, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.911', 0),
(4686, 115, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.911', 1),
(4687, 115, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.911', 1),
(4688, 111, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.915', 0),
(4689, 111, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.915', 1),
(4690, 111, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.915', 1),
(4691, 111, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.915', 1),
(4692, 104, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.918', 0),
(4693, 104, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.918', 1),
(4694, 104, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.918', 1),
(4695, 104, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.918', 1),
(4696, 123, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.921', 0),
(4697, 123, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.921', 1),
(4698, 107, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-08 11:25:09.924', 0),
(4699, 107, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.924', 1),
(4700, 107, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.924', 1),
(4701, 107, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-08 11:25:09.924', 1),
(4702, 230, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-09 08:43:30.445', 0),
(4703, 230, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-09 08:43:30.445', 1),
(4704, 232, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-09 08:43:30.468', 0),
(4705, 232, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-09 08:43:30.468', 1),
(4706, 232, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-09 08:43:30.468', 1),
(4707, 234, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.420', 0),
(4708, 234, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.420', 1),
(4709, 236, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.439', 0),
(4710, 236, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.439', 1),
(4711, 238, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.450', 0),
(4712, 238, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.450', 1),
(4713, 239, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.456', 0),
(4714, 239, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.456', 1),
(4715, 240, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.463', 0),
(4716, 240, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.463', 1),
(4717, 241, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.472', 0),
(4718, 241, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.472', 1),
(4719, 242, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.479', 0),
(4720, 242, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.479', 1),
(4721, 243, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.488', 0),
(4722, 243, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.488', 1),
(4723, 244, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.495', 0),
(4724, 244, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.495', 1),
(4725, 246, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.507', 0),
(4726, 246, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.507', 1),
(4727, 247, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.514', 0),
(4728, 247, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.514', 1),
(4729, 248, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.521', 0),
(4730, 248, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.521', 1),
(4731, 249, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.530', 0),
(4732, 249, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.530', 1),
(4733, 250, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.537', 0),
(4734, 250, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.537', 1),
(4735, 250, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.537', 1),
(4736, 251, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.544', 0),
(4737, 251, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.544', 1),
(4738, 252, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.550', 0),
(4739, 252, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.550', 1),
(4740, 253, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:02.556', 0),
(4741, 253, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:02.556', 1),
(4742, 255, NULL, 'outlook_9769fe3aab807e05@outlook.com', 'accepted', '2026-10-23 11:45:04.659', 0),
(4743, 255, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.659', 1),
(4744, 255, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.659', 1),
(4745, 256, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.665', 0),
(4746, 256, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.665', 1),
(4747, 256, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.665', 1),
(4748, 256, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.665', 1),
(4749, 257, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.670', 0),
(4750, 257, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.670', 1),
(4751, 257, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.670', 1),
(4752, 258, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.675', 0),
(4753, 258, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.675', 1),
(4754, 258, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.675', 1),
(4755, 260, NULL, 'jacqueline.weyand@midea.com', 'accepted', '2026-10-23 11:45:04.685', 0),
(4756, 260, NULL, 'montalto.vincent@midea.com', 'pending', '2026-10-23 11:45:04.685', 1),
(4757, 260, NULL, 'us-mac-queenlatifah@midea.com', 'pending', '2026-10-23 11:45:04.685', 1),
(4758, 260, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.685', 1),
(4759, 260, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.685', 1),
(4760, 261, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.691', 0),
(4761, 261, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.691', 1),
(4762, 261, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.691', 1),
(4763, 262, NULL, 'outlook_9769fe3aab807e05@outlook.com', 'accepted', '2026-10-23 11:45:04.698', 0),
(4764, 262, NULL, 'oliviawheldon@gmail.com', 'pending', '2026-10-23 11:45:04.698', 1),
(4765, 262, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.698', 1),
(4766, 262, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.698', 1),
(4767, 263, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.703', 0),
(4768, 263, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.703', 1),
(4769, 263, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.703', 1),
(4770, 263, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.703', 1),
(4771, 264, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.709', 0),
(4772, 264, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.709', 1),
(4773, 264, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.709', 1),
(4774, 265, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.715', 0),
(4775, 265, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.715', 1),
(4776, 265, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.715', 1),
(4777, 266, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.721', 0),
(4778, 266, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.721', 1),
(4779, 266, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.721', 1),
(4780, 267, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.726', 0),
(4781, 267, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.726', 1),
(4782, 267, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.726', 1),
(4783, 267, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.726', 1),
(4784, 268, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.732', 0),
(4785, 268, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.732', 1),
(4786, 268, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.732', 1),
(4787, 269, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.737', 0),
(4788, 269, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.737', 1),
(4789, 269, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.737', 1),
(4790, 270, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.742', 0),
(4791, 270, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.742', 1),
(4792, 270, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.742', 1),
(4793, 271, NULL, 'zachary.schultz@spb.ca.gov', 'accepted', '2026-10-23 11:45:04.748', 0),
(4794, 271, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.748', 1),
(4795, 272, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.754', 0),
(4796, 272, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.754', 1),
(4797, 273, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.760', 0),
(4798, 273, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.760', 1),
(4799, 273, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.760', 1),
(4800, 273, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.760', 1),
(4801, 274, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.766', 0),
(4802, 274, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.766', 1),
(4803, 274, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.766', 1),
(4804, 275, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.771', 0),
(4805, 275, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.771', 1),
(4806, 275, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.771', 1),
(4807, 277, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.781', 0),
(4808, 277, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.781', 1),
(4809, 277, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.781', 1),
(4810, 278, NULL, 'outlook_9769fe3aab807e05@outlook.com', 'accepted', '2026-10-23 11:45:04.786', 0),
(4811, 278, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.786', 1),
(4812, 279, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.792', 0),
(4813, 279, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.792', 1),
(4814, 279, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.792', 1),
(4815, 280, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.798', 0),
(4816, 280, NULL, 'victoriatulsidas@gmail.com', 'pending', '2026-10-23 11:45:04.798', 1),
(4817, 280, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.798', 1),
(4818, 282, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.807', 0),
(4819, 282, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.807', 1),
(4820, 282, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.807', 1),
(4821, 282, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.807', 1),
(4822, 283, NULL, 'outlook_9769fe3aab807e05@outlook.com', 'accepted', '2026-10-23 11:45:04.813', 0),
(4823, 283, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.813', 1),
(4824, 284, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.818', 0),
(4825, 284, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.818', 1),
(4826, 284, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.818', 1),
(4827, 284, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.818', 1),
(4828, 286, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.828', 0),
(4829, 286, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.828', 1),
(4830, 286, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.828', 1),
(4831, 287, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.834', 0),
(4832, 287, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.834', 1),
(4833, 287, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.834', 1),
(4834, 287, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.834', 1),
(4835, 288, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.839', 0),
(4836, 288, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.839', 1),
(4837, 289, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.845', 0),
(4838, 289, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.845', 1),
(4839, 289, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.845', 1),
(4840, 290, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.857', 0),
(4841, 290, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.857', 1),
(4842, 290, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.857', 1),
(4843, 291, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.865', 0),
(4844, 291, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.865', 1),
(4845, 291, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.865', 1),
(4846, 291, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.865', 1),
(4847, 292, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.873', 0),
(4848, 292, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.873', 1),
(4849, 292, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.873', 1),
(4850, 295, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.889', 0),
(4851, 295, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.889', 1),
(4852, 295, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.889', 1),
(4853, 296, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.895', 0),
(4854, 296, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.895', 1),
(4855, 296, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.895', 1),
(4856, 297, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.901', 0),
(4857, 297, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.901', 1),
(4858, 297, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.901', 1),
(4859, 298, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.907', 0),
(4860, 298, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.907', 1),
(4861, 298, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.907', 1),
(4862, 298, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.907', 1),
(4863, 299, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.912', 0),
(4864, 299, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.912', 1),
(4865, 300, NULL, 'danielle.sullivan@spb.ca.gov', 'accepted', '2026-10-23 11:45:04.917', 0),
(4866, 300, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.917', 1),
(4867, 302, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.926', 0),
(4868, 302, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.926', 1),
(4869, 302, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.926', 1),
(4870, 302, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.926', 1),
(4871, 303, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.931', 0),
(4872, 303, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.931', 1),
(4873, 304, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.936', 0),
(4874, 304, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.936', 1),
(4875, 304, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.936', 1),
(4876, 305, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.941', 0),
(4877, 305, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.941', 1),
(4878, 305, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.941', 1),
(4879, 305, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.941', 1),
(4880, 306, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.947', 0),
(4881, 306, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.947', 1),
(4882, 306, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.947', 1),
(4883, 307, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.952', 0),
(4884, 307, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.952', 1),
(4885, 307, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.952', 1),
(4886, 307, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.952', 1),
(4887, 308, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.957', 0),
(4888, 308, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.957', 1),
(4889, 308, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.957', 1),
(4890, 309, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.962', 0),
(4891, 309, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.962', 1),
(4892, 309, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.962', 1),
(4893, 309, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.962', 1),
(4894, 310, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.967', 0),
(4895, 310, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.967', 1),
(4896, 310, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.967', 1),
(4897, 310, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.967', 1),
(4898, 311, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.972', 0),
(4899, 311, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.972', 1),
(4900, 311, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.972', 1),
(4901, 311, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.972', 1),
(4902, 312, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.978', 0),
(4903, 312, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.978', 1),
(4904, 312, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.978', 1),
(4905, 312, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.978', 1),
(4906, 313, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.982', 0),
(4907, 313, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.982', 1),
(4908, 313, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.982', 1),
(4909, 314, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.987', 0),
(4910, 314, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.987', 1),
(4911, 314, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.987', 1),
(4912, 315, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.992', 0),
(4913, 315, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.992', 1),
(4914, 315, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.992', 1),
(4915, 316, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:04.997', 0),
(4916, 316, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.997', 1),
(4917, 316, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.997', 1),
(4918, 316, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:04.997', 1),
(4919, 317, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.001', 0),
(4920, 317, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.001', 1),
(4921, 317, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.001', 1),
(4922, 317, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.001', 1),
(4923, 318, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.006', 0),
(4924, 318, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.006', 1),
(4925, 318, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.006', 1),
(4926, 319, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.011', 0),
(4927, 319, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.011', 1),
(4928, 319, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.011', 1),
(4929, 320, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.016', 0),
(4930, 320, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.016', 1),
(4931, 320, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.016', 1),
(4932, 320, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.016', 1),
(4933, 321, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.021', 0),
(4934, 321, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.021', 1),
(4935, 321, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.021', 1),
(4936, 322, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.026', 0),
(4937, 322, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.026', 1),
(4938, 322, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.026', 1),
(4939, 322, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.026', 1),
(4940, 323, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.031', 0),
(4941, 323, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.031', 1),
(4942, 323, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.031', 1),
(4943, 323, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.031', 1),
(4944, 324, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.036', 0),
(4945, 324, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.036', 1),
(4946, 324, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.036', 1),
(4947, 325, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.041', 0),
(4948, 325, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.041', 1),
(4949, 325, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.041', 1),
(4950, 325, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.041', 1),
(4951, 328, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.053', 0),
(4952, 328, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.053', 1),
(4953, 328, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.053', 1),
(4954, 329, NULL, 'outlook_9769fe3aab807e05@outlook.com', 'accepted', '2026-10-23 11:45:05.059', 0),
(4955, 329, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.059', 1),
(4956, 329, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.059', 1),
(4957, 330, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.063', 0),
(4958, 330, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.063', 1),
(4959, 330, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.063', 1),
(4960, 330, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.063', 1),
(4961, 331, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.068', 0),
(4962, 331, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.068', 1),
(4963, 331, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.068', 1),
(4964, 332, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.073', 0),
(4965, 332, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.073', 1),
(4966, 332, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.073', 1),
(4967, 333, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.078', 0),
(4968, 333, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.078', 1),
(4969, 333, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.078', 1),
(4970, 334, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.083', 0),
(4971, 334, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.083', 1),
(4972, 334, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.083', 1),
(4973, 335, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.088', 0),
(4974, 335, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.088', 1),
(4975, 335, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.088', 1),
(4976, 336, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.095', 0),
(4977, 336, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.095', 1),
(4978, 336, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.095', 1),
(4979, 336, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.095', 1),
(4980, 337, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.100', 0),
(4981, 337, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.100', 1),
(4982, 337, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.100', 1),
(4983, 338, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.106', 0),
(4984, 338, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.106', 1),
(4985, 338, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.106', 1),
(4986, 338, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.106', 1),
(4987, 339, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.111', 0),
(4988, 339, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.111', 1),
(4989, 339, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.111', 1),
(4990, 339, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.111', 1);
INSERT INTO `event_attendees` (`id`, `event_id`, `user_id`, `email`, `status`, `created_at`, `is_optional`) VALUES
(4991, 340, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.117', 0),
(4992, 340, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.117', 1),
(4993, 340, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.117', 1),
(4994, 341, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.122', 0),
(4995, 341, NULL, 'parasnalini072@gmail.com', 'pending', '2026-10-23 11:45:05.122', 1),
(4996, 341, NULL, 'lightlabcreation@gmail.com', 'pending', '2026-10-23 11:45:05.122', 1),
(4997, 341, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.122', 1),
(4998, 341, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.122', 1),
(4999, 341, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.122', 1),
(5000, 342, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.127', 0),
(5001, 342, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.127', 1),
(5002, 342, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.127', 1),
(5003, 342, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.127', 1),
(5004, 343, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.133', 0),
(5005, 343, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.133', 1),
(5006, 343, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.133', 1),
(5007, 344, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.138', 0),
(5008, 344, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.138', 1),
(5009, 344, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.138', 1),
(5010, 344, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.138', 1),
(5011, 345, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.144', 0),
(5012, 345, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.144', 1),
(5013, 345, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.144', 1),
(5014, 345, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.144', 1),
(5015, 346, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.150', 0),
(5016, 346, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.150', 1),
(5017, 346, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.150', 1),
(5018, 347, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.155', 0),
(5019, 347, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.155', 1),
(5020, 347, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.155', 1),
(5021, 348, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.160', 0),
(5022, 348, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.160', 1),
(5023, 348, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.160', 1),
(5024, 348, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.160', 1),
(5025, 349, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.166', 0),
(5026, 349, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.166', 1),
(5027, 349, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.166', 1),
(5028, 349, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.166', 1),
(5029, 350, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.171', 0),
(5030, 350, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.171', 1),
(5031, 350, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.171', 1),
(5032, 350, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.171', 1),
(5033, 351, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.176', 0),
(5034, 351, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.176', 1),
(5035, 351, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.176', 1),
(5036, 351, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.176', 1),
(5037, 352, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.182', 0),
(5038, 352, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.182', 1),
(5039, 352, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.182', 1),
(5040, 352, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.182', 1),
(5041, 353, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.187', 0),
(5042, 353, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.187', 1),
(5043, 353, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.187', 1),
(5044, 354, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.192', 0),
(5045, 354, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.192', 1),
(5046, 354, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.192', 1),
(5047, 355, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.198', 0),
(5048, 355, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.198', 1),
(5049, 355, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.198', 1),
(5050, 356, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.203', 0),
(5051, 356, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.203', 1),
(5052, 356, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.203', 1),
(5053, 357, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.208', 0),
(5054, 357, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.208', 1),
(5055, 357, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.208', 1),
(5056, 361, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.226', 0),
(5057, 361, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.226', 1),
(5058, 361, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.226', 1),
(5059, 361, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.226', 1),
(5060, 362, NULL, 'lawclerk@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.231', 0),
(5061, 362, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.231', 1),
(5062, 362, NULL, 'casemanager@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.231', 1),
(5063, 363, NULL, 'info@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.237', 0),
(5064, 363, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.237', 1),
(5065, 363, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.237', 1),
(5066, 364, NULL, 'casemanager@victoriatulsidaslaw.com', 'accepted', '2026-10-23 11:45:05.243', 0),
(5067, 364, NULL, 'info@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.243', 1),
(5068, 364, NULL, 'lawclerk@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.243', 1),
(5069, 364, NULL, 'vtulsidas@victoriatulsidaslaw.com', 'pending', '2026-10-23 11:45:05.243', 1);

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `vendor` varchar(191) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `category` varchar(191) NOT NULL DEFAULT 'General',
  `amount` double NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `status` varchar(191) NOT NULL DEFAULT 'approved',
  `description` text DEFAULT NULL,
  `created_by_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `vendor`, `matter_id`, `category`, `amount`, `date`, `status`, `description`, `created_by_id`, `created_at`, `updated_at`) VALUES
(1, '12', 20, 'Court Filing Fees', 20, '2026-07-24 00:00:00.000', 'approved', 'err', 1, '2026-07-24 05:47:22.233', '2026-07-24 05:47:22.233');

-- --------------------------------------------------------

--
-- Table structure for table `folders`
--

CREATE TABLE `folders` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `folders`
--

INSERT INTO `folders` (`id`, `name`, `matter_id`, `created_at`) VALUES
(1, 'testFolder', NULL, '2026-07-25 07:36:55.824'),
(2, 'bvn', NULL, '2026-07-31 11:48:05.159'),
(3, 'Mishrif', NULL, '2026-08-05 06:28:57.085');

-- --------------------------------------------------------

--
-- Table structure for table `generated_forms`
--

CREATE TABLE `generated_forms` (
  `id` int(11) NOT NULL,
  `template_id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `form_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `pdf_file_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `created_by` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `generated_forms`
--

INSERT INTO `generated_forms` (`id`, `template_id`, `matter_id`, `form_data`, `pdf_file_name`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 146, 90, '{\"attorney_name\":\"Victoria Tulsidas, Esq.\",\"Atty Bar No\":\"365147\",\"attorney_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"firm_name\":\"Victoria Tulsidas Law, A Professional Legal Corporation\",\"firm_address\":\"750 San Vincente Blvd, Suite 800 West\",\"firm_city\":\"West Hollywood\",\"firm_state\":\"CA\",\"firm_zip\":\"90069\",\"firm_phone\":\"(310) 504-2359\",\"firm_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"client_name\":\"Lavern Levy Upton\",\"client_address\":\"CA\",\"client_phone\":\"(424) 349-8473\",\"client_email\":\"henrylaverne11@yahoo.com\",\"case_title\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"case_number\":\"4A2607PSJ4B-0001\",\"matter_number\":\"MT-00015\",\"plaintiff\":\"Lavern Levy Upton\",\"defendant\":\"\",\"filing_date\":\"\",\"court_name\":\"\",\"court_address\":\"\",\"judge_name\":\"\",\"hearing_date\":\"\",\"hearing_location\":\"\",\"Court Jurisdiction\":\"\"}', 'I-765_matter-90_1791461829821.pdf', 'completed', 1, '2026-10-08 11:49:37.326', '2026-10-08 12:17:09.827'),
(2, 43, 90, '{\"attorney_name\":\"Victoria Tulsidas, Esq.\",\"Atty Bar No\":\"365147\",\"attorney_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"firm_name\":\"Victoria Tulsidas Law, A Professional Legal Corporation\",\"firm_address\":\"750 San Vincente Blvd, Suite 800 West\",\"firm_city\":\"West Hollywood\",\"firm_state\":\"CA\",\"firm_zip\":\"90069\",\"firm_phone\":\"(310) 504-2359\",\"firm_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"client_name\":\"Lavern Levy Upton\",\"client_address\":\"CA\",\"client_phone\":\"(424) 349-8473\",\"client_email\":\"henrylaverne11@yahoo.com\",\"case_title\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"case_number\":\"4A2607PSJ4B-0001\",\"matter_number\":\"MT-00015\",\"plaintiff\":\"Lavern Levy Upton\",\"defendant\":\"\",\"filing_date\":\"\",\"court_name\":\"\",\"court_address\":\"\",\"judge_name\":\"\",\"hearing_date\":\"\",\"hearing_location\":\"\",\"Court Jurisdiction\":\"\"}', 'CIV-110_matter-90_1791464780111.pdf', 'completed', 1, '2026-10-08 13:06:18.356', '2026-10-08 13:06:20.120'),
(3, 63, 95, '{\"attorney_name\":\"Victoria Tulsidas, Esq.\",\"Atty Bar No\":\"365147\",\"attorney_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"firm_name\":\"Victoria Tulsidas Law, A Professional Legal Corporation\",\"firm_address\":\"750 San Vincente Blvd, Suite 800 West\",\"firm_city\":\"West Hollywood\",\"firm_state\":\"CA\",\"firm_zip\":\"90069\",\"firm_phone\":\"(310) 504-2359\",\"firm_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"client_name\":\"Azi Jegbefume\",\"client_address\":\"\",\"client_phone\":\"\",\"client_email\":\"realnameisazi@gmail.com\",\"case_title\":\"Personal Injury 01\",\"case_number\":\"\",\"matter_number\":\"PI-2026-0015\",\"plaintiff\":\"Azi Jegbefume\",\"defendant\":\"\",\"filing_date\":\"\",\"court_name\":\"\",\"court_address\":\"\",\"judge_name\":\"\",\"hearing_date\":\"\",\"hearing_location\":\"\"}', 'G-28_matter-95_1791464864521.pdf', 'completed', 1, '2026-10-08 13:07:44.383', '2026-10-08 13:07:44.527'),
(4, 63, 90, '{\"attorney_name\":\"Victoria Tulsidas, Esq.\",\"Atty Bar No\":\"365147\",\"attorney_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"firm_name\":\"Victoria Tulsidas Law, A Professional Legal Corporation\",\"firm_address\":\"750 San Vincente Blvd, Suite 800 West\",\"firm_city\":\"West Hollywood\",\"firm_state\":\"CA\",\"firm_zip\":\"90069\",\"firm_phone\":\"(310) 504-2359\",\"firm_email\":\"vtulsidas@victoriatulsidaslaw.com\",\"client_name\":\"Lavern Levy Upton\",\"client_address\":\"CA\",\"client_phone\":\"(424) 349-8473\",\"client_email\":\"henrylaverne11@yahoo.com\",\"case_title\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"case_number\":\"4A2607PSJ4B-0001\",\"matter_number\":\"MT-00015\",\"plaintiff\":\"Lavern Levy Upton\",\"defendant\":\"\",\"filing_date\":\"\",\"court_name\":\"\",\"court_address\":\"\",\"judge_name\":\"\",\"hearing_date\":\"\",\"hearing_location\":\"\",\"Court Jurisdiction\":\"\"}', 'G-28_matter-90_1791464962824.pdf', 'completed', 1, '2026-10-08 13:09:22.663', '2026-10-08 13:09:22.830'),
(5, 43, 96, '{\"attorney_name\":\"Victoria Tulsidas, Esq.\",\"AttorneyName\":\"Victoria Tulsidas, Esq.\",\"lawyer_name\":\"Victoria Tulsidas, Esq.\",\"attorney_for\":\"TsBSwbnnLcWxsHXUM\",\"AttorneyFor\":\"TsBSwbnnLcWxsHXUM\",\"Atty Bar No\":\"365147\",\"bar_number\":\"365147\",\"bar_no\":\"365147\",\"attorney_email\":\"info@victoriatulsidaslaw.com\",\"AttorneyEmail\":\"info@victoriatulsidaslaw.com\",\"attorney_phone\":\"3105042359\",\"attorney_fax\":\"\",\"firm_name\":\"Victoria Tulsidas \",\"FirmName\":\"Victoria Tulsidas \",\"firm_address\":\"750 San Vincente Blvd, Suite 800\\nWest Hollywood, CA 90069\",\"FirmAddress\":\"750 San Vincente Blvd, Suite 800\\nWest Hollywood, CA 90069\",\"firm_city\":\"West Hollywood\",\"FirmCity\":\"West Hollywood\",\"firm_state\":\"CA\",\"FirmState\":\"CA\",\"firm_zip\":\"90069\",\"FirmZip\":\"90069\",\"firm_phone\":\"3105042359\",\"FirmPhone\":\"3105042359\",\"firm_email\":\"info@victoriatulsidaslaw.com\",\"FirmEmail\":\"info@victoriatulsidaslaw.com\",\"client_name\":\"TsBSwbnnLcWxsHXUM\",\"ClientName\":\"TsBSwbnnLcWxsHXUM\",\"client_first_name\":\"TsBSwbnnLcWxsHXUM\",\"client_last_name\":\"\",\"client_address\":\"\",\"ClientAddress\":\"\",\"client_street\":\"\",\"client_city\":\"\",\"client_state\":\"\",\"client_zip\":\"\",\"client_city_state_zip\":\"\",\"client_phone\":\"(247) 585-2338\",\"ClientPhone\":\"(247) 585-2338\",\"client_email\":\"la.y.ob.u.xog88@gmail.com\",\"ClientEmail\":\"la.y.ob.u.xog88@gmail.com\",\"client_organization\":\"\",\"party_role\":\"Client\",\"case_title\":\"TsBSwbnnLcWxsHXUM - Car accident / injury\",\"CaseTitle\":\"TsBSwbnnLcWxsHXUM - Car accident / injury\",\"case_number\":\"CA-2026-0016\",\"CaseNumber\":\"CA-2026-0016\",\"matter_number\":\"CA-2026-0016\",\"MatterNumber\":\"CA-2026-0016\",\"plaintiff\":\"TsBSwbnnLcWxsHXUM\",\"Plaintiff\":\"TsBSwbnnLcWxsHXUM\",\"petitioner\":\"TsBSwbnnLcWxsHXUM\",\"defendant\":\"\",\"Defendant\":\"\",\"respondent\":\"\",\"opposing_party\":\"\",\"opposing_counsel\":\"\",\"filing_date\":\"\",\"court_name\":\"Superior Court of California, County of Los Angeles\",\"CourtName\":\"Superior Court of California, County of Los Angeles\",\"court_county\":\"Los Angeles\",\"CourtCounty\":\"Los Angeles\",\"court_branch\":\"Los Angeles\",\"court_address\":\"111 N. Hill St., Los Angeles, CA 90012\",\"CourtAddress\":\"111 N. Hill St., Los Angeles, CA 90012\",\"court_department\":\"\",\"court_dept\":\"\",\"dept\":\"\",\"department\":\"\",\"judge_name\":\"\",\"JudgeName\":\"\",\"hearing_date\":\"\",\"hearing_time\":\"\",\"hearing_location\":\"Superior Court of California, County of Los Angeles\"}', 'CIV-110_matter-96_1791539268436.pdf', 'completed', 1, '2026-10-09 09:47:47.538', '2026-10-09 09:47:48.441'),
(6, 45, 90, '{\"attorney_name\":\"Victoria Admin\",\"AttorneyName\":\"Victoria Admin\",\"lawyer_name\":\"Victoria Admin\",\"attorney_for\":\"Lavern Levy Upton\",\"AttorneyFor\":\"Lavern Levy Upton\",\"Atty Bar No\":\"365147\",\"bar_number\":\"365147\",\"bar_no\":\"365147\",\"attorney_email\":\"admin@vktori.com\",\"AttorneyEmail\":\"admin@vktori.com\",\"attorney_phone\":\"3105042359\",\"attorney_fax\":\"\",\"firm_name\":\"Victoria Tulsidas \",\"FirmName\":\"Victoria Tulsidas \",\"firm_address\":\"750 San Vincente Blvd, Suite 800\\nWest Hollywood, CA 90069\",\"FirmAddress\":\"750 San Vincente Blvd, Suite 800\\nWest Hollywood, CA 90069\",\"firm_city\":\"West Hollywood\",\"FirmCity\":\"West Hollywood\",\"firm_state\":\"CA\",\"FirmState\":\"CA\",\"firm_zip\":\"90069\",\"FirmZip\":\"90069\",\"firm_phone\":\"3105042359\",\"FirmPhone\":\"3105042359\",\"firm_email\":\"info@victoriatulsidaslaw.com\",\"FirmEmail\":\"info@victoriatulsidaslaw.com\",\"client_name\":\"Lavern Levy Upton\",\"ClientName\":\"Lavern Levy Upton\",\"client_first_name\":\"Lavern\",\"client_last_name\":\"Levy Upton\",\"client_address\":\"CA\",\"ClientAddress\":\"CA\",\"client_street\":\"\",\"client_city\":\"\",\"client_state\":\"CA\",\"client_zip\":\"\",\"client_city_state_zip\":\"CA\",\"client_phone\":\"(424) 349-8473\",\"ClientPhone\":\"(424) 349-8473\",\"client_email\":\"henrylaverne11@yahoo.com\",\"ClientEmail\":\"henrylaverne11@yahoo.com\",\"client_organization\":\"\",\"party_role\":\"Plaintiff\",\"case_title\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"CaseTitle\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"case_number\":\"4A2607PSJ4B-0001\",\"CaseNumber\":\"4A2607PSJ4B-0001\",\"matter_number\":\"MT-00015\",\"MatterNumber\":\"MT-00015\",\"plaintiff\":\"Lavern Levy Upton\",\"Plaintiff\":\"Lavern Levy Upton\",\"petitioner\":\"Lavern Levy Upton\",\"defendant\":\"\",\"Defendant\":\"\",\"respondent\":\"\",\"opposing_party\":\"\",\"opposing_counsel\":\"\",\"filing_date\":\"\",\"court_name\":\"Superior Court of California, County of Los Angeles\",\"CourtName\":\"Superior Court of California, County of Los Angeles\",\"court_county\":\"Los Angeles\",\"CourtCounty\":\"Los Angeles\",\"court_branch\":\"Los Angeles\",\"court_address\":\"111 N. Hill St., Los Angeles, CA 90012\",\"CourtAddress\":\"111 N. Hill St., Los Angeles, CA 90012\",\"court_department\":\"\",\"court_dept\":\"\",\"dept\":\"\",\"department\":\"\",\"judge_name\":\"\",\"JudgeName\":\"\",\"hearing_date\":\"\",\"hearing_time\":\"\",\"hearing_location\":\"Superior Court of California, County of Los Angeles\",\"Court Jurisdiction\":\"\"}', 'CM-010_matter-90_1791539955939.pdf', 'completed', 1, '2026-10-09 09:59:15.114', '2026-10-09 09:59:15.945'),
(7, 63, 96, '{\"attorney_name\":\"Victoria Tulsidas, Esq.\",\"AttorneyName\":\"Victoria Tulsidas, Esq.\",\"lawyer_name\":\"Victoria Tulsidas, Esq.\",\"attorney_for\":\"TsBSwbnnLcWxsHXUM\",\"AttorneyFor\":\"TsBSwbnnLcWxsHXUM\",\"Atty Bar No\":\"365147\",\"bar_number\":\"365147\",\"bar_no\":\"365147\",\"attorney_email\":\"info@victoriatulsidaslaw.com\",\"AttorneyEmail\":\"info@victoriatulsidaslaw.com\",\"attorney_phone\":\"3105042359\",\"attorney_fax\":\"\",\"firm_name\":\"Victoria Tulsidas\",\"FirmName\":\"Victoria Tulsidas\",\"firm_address\":\"750 San Vincente Blvd, Suite 800\",\"firm_street\":\"750 San Vincente Blvd, Suite 800\",\"FirmAddress\":\"750 San Vincente Blvd, Suite 800\",\"firm_full_address\":\"750 San Vincente Blvd, Suite 800, West Hollywood, CA 90069\",\"firm_city\":\"West Hollywood\",\"FirmCity\":\"West Hollywood\",\"firm_state\":\"CA\",\"FirmState\":\"CA\",\"firm_zip\":\"90069\",\"FirmZip\":\"90069\",\"firm_city_state_zip\":\"West Hollywood, CA 90069\",\"firm_phone\":\"3105042359\",\"FirmPhone\":\"3105042359\",\"firm_email\":\"info@victoriatulsidaslaw.com\",\"FirmEmail\":\"info@victoriatulsidaslaw.com\",\"client_name\":\"TsBSwbnnLcWxsHXUM\",\"ClientName\":\"TsBSwbnnLcWxsHXUM\",\"client_first_name\":\"TsBSwbnnLcWxsHXUM\",\"client_last_name\":\"\",\"client_address\":\"\",\"ClientAddress\":\"\",\"client_street\":\"\",\"client_city\":\"\",\"client_state\":\"\",\"client_zip\":\"\",\"client_city_state_zip\":\"\",\"client_phone\":\"(247) 585-2338\",\"ClientPhone\":\"(247) 585-2338\",\"client_email\":\"la.y.ob.u.xog88@gmail.com\",\"ClientEmail\":\"la.y.ob.u.xog88@gmail.com\",\"client_organization\":\"\",\"party_role\":\"Client\",\"case_title\":\"TsBSwbnnLcWxsHXUM - Car accident / injury\",\"CaseTitle\":\"TsBSwbnnLcWxsHXUM - Car accident / injury\",\"case_number\":\"CA-2026-0016\",\"CaseNumber\":\"CA-2026-0016\",\"matter_number\":\"CA-2026-0016\",\"MatterNumber\":\"CA-2026-0016\",\"plaintiff\":\"TsBSwbnnLcWxsHXUM\",\"Plaintiff\":\"TsBSwbnnLcWxsHXUM\",\"petitioner\":\"TsBSwbnnLcWxsHXUM\",\"defendant\":\"\",\"Defendant\":\"\",\"respondent\":\"\",\"opposing_party\":\"\",\"opposing_counsel\":\"\",\"filing_date\":\"\",\"court_name\":\"Superior Court of California, County of Los Angeles\",\"CourtName\":\"Superior Court of California, County of Los Angeles\",\"court_county\":\"Los Angeles\",\"CourtCounty\":\"Los Angeles\",\"court_branch\":\"Los Angeles\",\"court_address\":\"111 N. Hill St.\",\"CourtAddress\":\"111 N. Hill St.\",\"court_street\":\"111 N. Hill St.\",\"court_mailing_address\":\"111 N. Hill St.\",\"court_city_zip\":\"Los Angeles, CA 90012\",\"court_full_address\":\"111 N. Hill St., Los Angeles, CA 90012\",\"court_department\":\"\",\"court_dept\":\"\",\"dept\":\"\",\"department\":\"\",\"judge_name\":\"\",\"JudgeName\":\"\",\"hearing_date\":\"\",\"hearing_time\":\"\",\"hearing_location\":\"Superior Court of California, County of Los Angeles\"}', 'G-28_matter-96_1791541970727.pdf', 'completed', 1, '2026-10-09 10:32:50.543', '2026-10-09 10:32:50.733'),
(8, 73, 90, '{\"attorney_name\":\"Victoria Admin\",\"AttorneyName\":\"Victoria Admin\",\"lawyer_name\":\"Victoria Admin\",\"attorney_for\":\"Lavern Levy Upton\",\"AttorneyFor\":\"Lavern Levy Upton\",\"Atty Bar No\":\"365147\",\"bar_number\":\"365147\",\"bar_no\":\"365147\",\"attorney_email\":\"admin@vktori.com\",\"AttorneyEmail\":\"admin@vktori.com\",\"attorney_phone\":\"3105042359\",\"attorney_fax\":\"\",\"firm_name\":\"Victoria Tulsidas\",\"FirmName\":\"Victoria Tulsidas\",\"firm_address\":\"750 San Vincente Blvd, Suite 800\",\"firm_street\":\"750 San Vincente Blvd, Suite 800\",\"FirmAddress\":\"750 San Vincente Blvd, Suite 800\",\"firm_full_address\":\"750 San Vincente Blvd, Suite 800, West Hollywood, CA 90069\",\"firm_city\":\"West Hollywood\",\"FirmCity\":\"West Hollywood\",\"firm_state\":\"CA\",\"FirmState\":\"CA\",\"firm_zip\":\"90069\",\"FirmZip\":\"90069\",\"firm_city_state_zip\":\"West Hollywood, CA 90069\",\"firm_phone\":\"3105042359\",\"FirmPhone\":\"3105042359\",\"firm_email\":\"info@victoriatulsidaslaw.com\",\"FirmEmail\":\"info@victoriatulsidaslaw.com\",\"client_name\":\"Lavern Levy Upton\",\"ClientName\":\"Lavern Levy Upton\",\"client_first_name\":\"Lavern\",\"client_last_name\":\"Levy Upton\",\"client_address\":\"CA\",\"ClientAddress\":\"CA\",\"client_street\":\"\",\"client_city\":\"\",\"client_state\":\"CA\",\"client_zip\":\"\",\"client_city_state_zip\":\"CA\",\"client_phone\":\"(424) 349-8473\",\"ClientPhone\":\"(424) 349-8473\",\"client_email\":\"henrylaverne11@yahoo.com\",\"ClientEmail\":\"henrylaverne11@yahoo.com\",\"client_organization\":\"\",\"party_role\":\"Plaintiff\",\"case_title\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"CaseTitle\":\"Lavern Levy  Upton vs. Dolphin Hotel Management\",\"case_number\":\"4A2607PSJ4B-0001\",\"CaseNumber\":\"4A2607PSJ4B-0001\",\"matter_number\":\"MT-00015\",\"MatterNumber\":\"MT-00015\",\"plaintiff\":\"Lavern Levy Upton\",\"Plaintiff\":\"Lavern Levy Upton\",\"petitioner\":\"Lavern Levy Upton\",\"defendant\":\"\",\"Defendant\":\"\",\"respondent\":\"\",\"opposing_party\":\"\",\"opposing_counsel\":\"\",\"filing_date\":\"\",\"court_name\":\"Superior Court of California, County of Los Angeles\",\"CourtName\":\"Superior Court of California, County of Los Angeles\",\"court_county\":\"Los Angeles\",\"CourtCounty\":\"Los Angeles\",\"court_branch\":\"Los Angeles\",\"court_address\":\"111 N. Hill St.\",\"CourtAddress\":\"111 N. Hill St.\",\"court_street\":\"111 N. Hill St.\",\"court_mailing_address\":\"111 N. Hill St.\",\"court_city_zip\":\"Los Angeles, CA 90012\",\"court_full_address\":\"111 N. Hill St., Los Angeles, CA 90012\",\"court_department\":\"\",\"court_dept\":\"\",\"dept\":\"\",\"department\":\"\",\"judge_name\":\"\",\"JudgeName\":\"\",\"hearing_date\":\"\",\"hearing_time\":\"\",\"hearing_location\":\"Superior Court of California, County of Los Angeles\",\"Court Jurisdiction\":\"\"}', 'I-130_matter-90_1791541989511.pdf', 'completed', 1, '2026-10-09 10:33:02.103', '2026-10-09 10:33:09.516'),
(9, 47, 17, '{\"attorney_name\":\"Victoria Admin\",\"AttorneyName\":\"Victoria Admin\",\"lawyer_name\":\"Victoria Admin\",\"attorney_for\":\"Lovelace Abdullah\",\"AttorneyFor\":\"Lovelace Abdullah\",\"Atty Bar No\":\"365147\",\"bar_number\":\"365147\",\"bar_no\":\"365147\",\"attorney_email\":\"admin@vktori.com\",\"AttorneyEmail\":\"admin@vktori.com\",\"attorney_phone\":\"3105042359\",\"attorney_fax\":\"\",\"firm_name\":\"Victoria Tulsidas\",\"FirmName\":\"Victoria Tulsidas\",\"firm_address\":\"750 San Vincente Blvd, Suite 800\",\"firm_street\":\"750 San Vincente Blvd, Suite 800\",\"FirmAddress\":\"750 San Vincente Blvd, Suite 800\",\"firm_full_address\":\"750 San Vincente Blvd, Suite 800, West Hollywood, CA 90069\",\"firm_city\":\"West Hollywood\",\"FirmCity\":\"West Hollywood\",\"firm_state\":\"CA\",\"FirmState\":\"CA\",\"firm_zip\":\"90069\",\"FirmZip\":\"90069\",\"firm_city_state_zip\":\"West Hollywood, CA 90069\",\"firm_phone\":\"3105042359\",\"FirmPhone\":\"3105042359\",\"firm_email\":\"info@victoriatulsidaslaw.com\",\"FirmEmail\":\"info@victoriatulsidaslaw.com\",\"client_name\":\"Lovelace Abdullah\",\"ClientName\":\"Lovelace Abdullah\",\"client_first_name\":\"Lovelace\",\"client_last_name\":\"Abdullah\",\"client_address\":\"\",\"ClientAddress\":\"\",\"client_street\":\"\",\"client_city\":\"\",\"client_state\":\"\",\"client_zip\":\"\",\"client_city_state_zip\":\"\",\"client_phone\":\"\",\"ClientPhone\":\"\",\"client_email\":\"lovelaceabdullah@placeholder.local\",\"ClientEmail\":\"lovelaceabdullah@placeholder.local\",\"client_organization\":\"\",\"party_role\":\"Client\",\"case_title\":\"Lovelace Abdullah vs. Veterans Health\",\"CaseTitle\":\"Lovelace Abdullah vs. Veterans Health\",\"case_number\":\" 170093\",\"CaseNumber\":\" 170093\",\"matter_number\":\"00012-Buck\",\"MatterNumber\":\"00012-Buck\",\"plaintiff\":\"Lovelace Abdullah\",\"Plaintiff\":\"Lovelace Abdullah\",\"petitioner\":\"Lovelace Abdullah\",\"defendant\":\"\",\"Defendant\":\"\",\"respondent\":\"\",\"opposing_party\":\"\",\"opposing_counsel\":\"\",\"filing_date\":\"2026-03-26\",\"court_name\":\"Superior Court of California, County of Los Angeles\",\"CourtName\":\"Superior Court of California, County of Los Angeles\",\"court_county\":\"Los Angeles\",\"CourtCounty\":\"Los Angeles\",\"court_branch\":\"Los Angeles\",\"court_address\":\"111 N. Hill St.\",\"CourtAddress\":\"111 N. Hill St.\",\"court_street\":\"111 N. Hill St.\",\"court_mailing_address\":\"111 N. Hill St.\",\"court_city_zip\":\"Los Angeles, CA 90012\",\"court_full_address\":\"111 N. Hill St., Los Angeles, CA 90012\",\"court_department\":\"\",\"court_dept\":\"\",\"dept\":\"\",\"department\":\"\",\"judge_name\":\"\",\"JudgeName\":\"\",\"hearing_date\":\"\",\"hearing_time\":\"\",\"hearing_location\":\"Superior Court of California, County of Los Angeles\",\"Court Jurisdiction\":\"\"}', 'FW-001_matter-17_1791542057069.pdf', 'completed', 1, '2026-10-09 10:34:15.636', '2026-10-09 10:34:17.074'),
(10, 43, 96, '{\"attorney_name\":\"Victoria Tulsidas, Esq.\",\"AttorneyName\":\"Victoria Tulsidas, Esq.\",\"lawyer_name\":\"Victoria Tulsidas, Esq.\",\"attorney_for\":\"TsBSwbnnLcWxsHXUM\",\"AttorneyFor\":\"TsBSwbnnLcWxsHXUM\",\"Atty Bar No\":\"365147\",\"bar_number\":\"365147\",\"bar_no\":\"365147\",\"attorney_email\":\"info@victoriatulsidaslaw.com\",\"AttorneyEmail\":\"info@victoriatulsidaslaw.com\",\"attorney_phone\":\"3105042359\",\"attorney_fax\":\"\",\"firm_name\":\"Victoria Tulsidas\",\"FirmName\":\"Victoria Tulsidas\",\"firm_address\":\"750 San Vincente Blvd, Suite 800\",\"firm_street\":\"750 San Vincente Blvd, Suite 800\",\"FirmAddress\":\"750 San Vincente Blvd, Suite 800\",\"firm_full_address\":\"750 San Vincente Blvd, Suite 800, West Hollywood, CA 90069\",\"firm_city\":\"West Hollywood\",\"FirmCity\":\"West Hollywood\",\"firm_state\":\"CA\",\"FirmState\":\"CA\",\"firm_zip\":\"90069\",\"FirmZip\":\"90069\",\"firm_city_state_zip\":\"West Hollywood, CA 90069\",\"firm_phone\":\"3105042359\",\"FirmPhone\":\"3105042359\",\"firm_email\":\"info@victoriatulsidaslaw.com\",\"FirmEmail\":\"info@victoriatulsidaslaw.com\",\"client_name\":\"TsBSwbnnLcWxsHXUM\",\"ClientName\":\"TsBSwbnnLcWxsHXUM\",\"client_first_name\":\"TsBSwbnnLcWxsHXUM\",\"client_last_name\":\"\",\"client_address\":\"\",\"ClientAddress\":\"\",\"client_street\":\"\",\"client_city\":\"\",\"client_state\":\"\",\"client_zip\":\"\",\"client_city_state_zip\":\"\",\"client_phone\":\"(247) 585-2338\",\"ClientPhone\":\"(247) 585-2338\",\"client_email\":\"la.y.ob.u.xog88@gmail.com\",\"ClientEmail\":\"la.y.ob.u.xog88@gmail.com\",\"client_organization\":\"\",\"party_role\":\"Client\",\"case_title\":\"TsBSwbnnLcWxsHXUM - Car accident / injury\",\"CaseTitle\":\"TsBSwbnnLcWxsHXUM - Car accident / injury\",\"case_number\":\"CA-2026-0016\",\"CaseNumber\":\"CA-2026-0016\",\"matter_number\":\"CA-2026-0016\",\"MatterNumber\":\"CA-2026-0016\",\"plaintiff\":\"TsBSwbnnLcWxsHXUM\",\"Plaintiff\":\"TsBSwbnnLcWxsHXUM\",\"petitioner\":\"TsBSwbnnLcWxsHXUM\",\"defendant\":\"\",\"Defendant\":\"\",\"respondent\":\"\",\"opposing_party\":\"\",\"opposing_counsel\":\"\",\"filing_date\":\"\",\"court_name\":\"Superior Court of California, County of Los Angeles\",\"CourtName\":\"Superior Court of California, County of Los Angeles\",\"court_county\":\"Los Angeles\",\"CourtCounty\":\"Los Angeles\",\"court_branch\":\"Los Angeles\",\"court_address\":\"111 N. Hill St.\",\"CourtAddress\":\"111 N. Hill St.\",\"court_street\":\"111 N. Hill St.\",\"court_mailing_address\":\"111 N. Hill St.\",\"court_city_zip\":\"Los Angeles, CA 90012\",\"court_full_address\":\"111 N. Hill St., Los Angeles, CA 90012\",\"court_department\":\"\",\"court_dept\":\"\",\"dept\":\"\",\"department\":\"\",\"judge_name\":\"\",\"JudgeName\":\"\",\"hearing_date\":\"\",\"hearing_time\":\"\",\"hearing_location\":\"Superior Court of California, County of Los Angeles\"}', 'CIV-110_matter-96_1791542784700.pdf', 'completed', 1, '2026-10-09 10:46:23.475', '2026-10-09 10:46:24.712'),
(11, 47, 17, '{\"attorney_name\":\"Victoria Admin\",\"AttorneyName\":\"Victoria Admin\",\"lawyer_name\":\"Victoria Admin\",\"attorney_for\":\"Lovelace Abdullah\",\"AttorneyFor\":\"Lovelace Abdullah\",\"Atty Bar No\":\"365147\",\"bar_number\":\"365147\",\"bar_no\":\"365147\",\"attorney_email\":\"admin@vktori.com\",\"AttorneyEmail\":\"admin@vktori.com\",\"attorney_phone\":\"3105042359\",\"attorney_fax\":\"\",\"firm_name\":\"Victoria Tulsidas\",\"FirmName\":\"Victoria Tulsidas\",\"firm_address\":\"750 San Vincente Blvd, Suite 800\",\"firm_street\":\"750 San Vincente Blvd, Suite 800\",\"FirmAddress\":\"750 San Vincente Blvd, Suite 800\",\"firm_full_address\":\"750 San Vincente Blvd, Suite 800, West Hollywood, CA 90069\",\"firm_city\":\"West Hollywood\",\"FirmCity\":\"West Hollywood\",\"firm_state\":\"CA\",\"FirmState\":\"CA\",\"firm_zip\":\"90069\",\"FirmZip\":\"90069\",\"firm_city_state_zip\":\"West Hollywood, CA 90069\",\"firm_phone\":\"3105042359\",\"FirmPhone\":\"3105042359\",\"firm_email\":\"info@victoriatulsidaslaw.com\",\"FirmEmail\":\"info@victoriatulsidaslaw.com\",\"client_name\":\"Lovelace Abdullah\",\"ClientName\":\"Lovelace Abdullah\",\"client_first_name\":\"Lovelace\",\"client_last_name\":\"Abdullah\",\"client_address\":\"\",\"ClientAddress\":\"\",\"client_street\":\"\",\"client_city\":\"\",\"client_state\":\"\",\"client_zip\":\"\",\"client_city_state_zip\":\"\",\"client_phone\":\"\",\"ClientPhone\":\"\",\"client_email\":\"lovelaceabdullah@placeholder.local\",\"ClientEmail\":\"lovelaceabdullah@placeholder.local\",\"client_organization\":\"\",\"party_role\":\"Client\",\"case_title\":\"Lovelace Abdullah vs. Veterans Health\",\"CaseTitle\":\"Lovelace Abdullah vs. Veterans Health\",\"case_number\":\" 170093\",\"CaseNumber\":\" 170093\",\"matter_number\":\"00012-Buck\",\"MatterNumber\":\"00012-Buck\",\"plaintiff\":\"Lovelace Abdullah\",\"Plaintiff\":\"Lovelace Abdullah\",\"petitioner\":\"Lovelace Abdullah\",\"defendant\":\"\",\"Defendant\":\"\",\"respondent\":\"\",\"opposing_party\":\"\",\"opposing_counsel\":\"\",\"filing_date\":\"2026-03-26\",\"court_name\":\"Superior Court of California, County of Los Angeles\",\"CourtName\":\"Superior Court of California, County of Los Angeles\",\"court_county\":\"Los Angeles\",\"CourtCounty\":\"Los Angeles\",\"court_branch\":\"Los Angeles\",\"court_address\":\"111 N. Hill St.\",\"CourtAddress\":\"111 N. Hill St.\",\"court_street\":\"111 N. Hill St.\",\"court_mailing_address\":\"111 N. Hill St.\",\"court_city_zip\":\"Los Angeles, CA 90012\",\"court_full_address\":\"111 N. Hill St., Los Angeles, CA 90012\",\"court_department\":\"\",\"court_dept\":\"\",\"dept\":\"\",\"department\":\"\",\"judge_name\":\"\",\"JudgeName\":\"\",\"hearing_date\":\"\",\"hearing_time\":\"\",\"hearing_location\":\"Superior Court of California, County of Los Angeles\",\"Court Jurisdiction\":\"\"}', 'FW-001_matter-17_1791623736098.pdf', 'completed', 1, '2026-10-10 09:15:34.054', '2026-10-10 09:15:36.113');

-- --------------------------------------------------------

--
-- Table structure for table `generic_activities`
--

CREATE TABLE `generic_activities` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(191) DEFAULT 'Open',
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `intake_module_definitions`
--

CREATE TABLE `intake_module_definitions` (
  `id` int(11) NOT NULL,
  `key` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(191) NOT NULL DEFAULT '?',
  `category` varchar(191) NOT NULL DEFAULT 'General',
  `is_core` tinyint(1) NOT NULL DEFAULT 0,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `display_order` int(11) NOT NULL DEFAULT 0,
  `practice_area` varchar(191) NOT NULL DEFAULT 'All',
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `intake_module_definitions`
--

INSERT INTO `intake_module_definitions` (`id`, `key`, `title`, `description`, `icon`, `category`, `is_core`, `is_enabled`, `display_order`, `practice_area`, `created_at`, `updated_at`) VALUES
(1, 'vehicle', 'Vehicle Information', 'Track vehicles involved in incident', '🚗', 'Vehicle', 1, 1, 6, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:48.000'),
(2, 'passenger', 'Passenger & Seating Info', 'Track passengers and seating positions', '👥', 'Vehicle', 1, 1, 3, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:39.000'),
(3, 'medical', 'Medical & Treatment', 'Record physician details, hospital & treatment', '🩹', 'Injury', 1, 1, 2, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:48.000'),
(4, 'insurance', 'Insurance Adjuster & Policy', 'Record policy limits, claim numbers & adjusters', '🛡️', 'Insurance', 1, 1, 4, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:39.000'),
(5, 'witness', 'Eyewitness Management', 'Record eyewitness statements & contact info', '👁️', 'Evidence', 1, 1, 7, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:46.000'),
(6, 'employer', 'Employer & Lost Wage', 'Track employment details & wage verification', '🏢', 'Injury', 1, 1, 8, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:45.000'),
(7, 'property_damage', 'Property Damage', 'Record damaged property & repair estimates', '🏠', 'Property', 1, 1, 5, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:48.000'),
(8, 'police', 'Police & Investigation', 'Track police reports & officer badge numbers', '👮', 'Evidence', 1, 1, 1, 'All', '2026-07-31 14:39:58.000', '2026-07-31 15:30:48.000');

-- --------------------------------------------------------

--
-- Table structure for table `intake_module_field_definitions`
--

CREATE TABLE `intake_module_field_definitions` (
  `id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL,
  `field_key` varchar(191) NOT NULL,
  `field_label` varchar(191) NOT NULL,
  `field_type` varchar(191) NOT NULL,
  `placeholder` varchar(191) DEFAULT NULL,
  `default_value` text DEFAULT NULL,
  `help_text` varchar(191) DEFAULT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 0,
  `min_length` int(11) DEFAULT NULL,
  `max_length` int(11) DEFAULT NULL,
  `min_value` double DEFAULT NULL,
  `max_value` double DEFAULT NULL,
  `display_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `invoice_number` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `due_date` datetime(3) DEFAULT NULL,
  `status` enum('draft','unpaid','due','paid','overdue','void') NOT NULL DEFAULT 'draft',
  `issued_at` datetime(3) DEFAULT NULL,
  `paid_at` datetime(3) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `email_error` varchar(191) DEFAULT NULL,
  `email_status` varchar(191) DEFAULT NULL,
  `payment_link` varchar(191) DEFAULT NULL,
  `pdf_document_id` int(11) DEFAULT NULL,
  `sent_at` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `matter_id`, `invoice_number`, `description`, `amount`, `due_date`, `status`, `issued_at`, `paid_at`, `created_by_user_id`, `created_at`, `updated_at`, `email_error`, `email_status`, `payment_link`, `pdf_document_id`, `sent_at`) VALUES
(7, 20, 'INV-2026-0001', 'Consolidated billing for matter 20', 323015.00, '2026-07-16 07:26:33.206', 'paid', NULL, NULL, 1, '2026-07-11 07:26:33.207', '2026-10-08 12:16:12.986', NULL, NULL, NULL, NULL, NULL),
(11, 8, 'INV-2026-0005', 'Consolidated billing for matter 8', 195.00, '2026-07-22 21:23:45.665', 'draft', NULL, NULL, 1, '2026-07-17 21:23:45.667', '2026-12-16 04:53:10.964', NULL, NULL, NULL, NULL, NULL),
(13, 15, 'INV-2026-0004', 'Consolidated billing for matter 15', 45.00, '2026-07-28 22:05:15.291', 'draft', NULL, NULL, 1, '2026-07-23 22:05:15.292', '2026-10-06 13:32:20.700', NULL, NULL, NULL, NULL, NULL),
(32, 85, 'INV-2026-0006', 'Consolidated billing for matter 85', 80.00, '2026-08-05 10:08:49.419', 'draft', NULL, NULL, 1, '2026-07-31 10:08:49.420', '2026-12-16 04:50:07.591', NULL, NULL, NULL, NULL, NULL),
(33, 86, 'INV-2026-0007', 'Consolidated billing for matter 86', 605.00, '2026-08-05 10:17:20.042', 'draft', NULL, NULL, 9, '2026-07-31 10:17:20.043', '2026-12-18 09:27:12.772', NULL, NULL, NULL, NULL, NULL),
(37, 90, 'INV-2026-0011', 'Consolidated billing for matter 90', 15450.00, '2026-08-06 19:53:18.762', 'paid', NULL, NULL, 1, '2026-08-01 19:53:18.763', '2026-10-08 12:16:12.975', NULL, NULL, NULL, NULL, NULL),
(39, 22, 'INV-2026-0013', 'Consolidated billing for matter 22', 146125.00, '2026-08-08 06:48:23.700', 'draft', NULL, NULL, 9, '2026-08-03 06:48:23.701', '2026-10-06 07:48:12.059', NULL, NULL, NULL, NULL, NULL),
(40, 88, 'INV-2026-0014', 'Consolidated billing for matter 88', 15645.00, '2026-08-08 06:48:59.920', 'draft', NULL, NULL, 9, '2026-08-03 06:48:59.921', '2026-12-18 09:23:38.354', NULL, NULL, NULL, NULL, NULL),
(42, 94, 'INV-2026-0009', 'Consolidated billing for matter 94', 9660.00, '2026-08-10 05:40:07.287', 'draft', NULL, NULL, 9, '2026-08-05 05:40:07.288', '2026-10-08 12:23:35.191', NULL, NULL, NULL, NULL, NULL),
(43, 13, 'INV-2026-0010', 'Consolidated billing for matter 13', 12250.00, '2026-08-30 22:12:11.074', 'paid', NULL, NULL, 1, '2026-08-25 22:12:11.075', '2026-10-08 12:16:12.980', NULL, NULL, NULL, NULL, NULL),
(44, 14, 'INV-2026-0012', 'Consolidated billing for matter 14', 8500.00, '2026-08-30 23:48:05.097', 'paid', NULL, NULL, 1, '2026-08-25 23:48:05.098', '2026-10-08 12:16:12.983', NULL, NULL, NULL, NULL, NULL),
(45, 95, 'INV-2026-0015', 'Consolidated billing for matter 95', 9205.00, '2026-09-01 23:14:54.547', 'draft', NULL, NULL, 1, '2026-08-27 23:14:54.547', '2026-10-08 05:47:50.161', NULL, NULL, NULL, NULL, NULL),
(46, 96, 'INV-2026-0016', 'Consolidated billing for matter 96', 385.00, '2026-10-14 09:45:28.096', 'due', NULL, NULL, 1, '2026-10-09 09:45:28.097', '2026-10-09 13:04:56.299', NULL, NULL, NULL, NULL, NULL),
(47, 96, 'INV-1791549178602', 'the advance amount', 100.00, '2026-10-09 00:00:00.000', 'paid', NULL, '2026-10-09 13:13:33.692', 1, '2026-10-09 12:32:58.637', '2026-10-09 13:13:33.699', NULL, NULL, NULL, NULL, NULL),
(49, 90, 'INV-2026-2724', 'Trust retainer replenishment pursuant to the attorney-client legal services agreement.\n\n\n[Payment Terms & Memo]: Payment is due upon agreed terms. Remit online via the secure client portal or by check payable to VkTori Law Firm Trust Account.', 15450.00, '2026-10-24 00:00:00.000', 'paid', NULL, '2026-10-10 07:31:12.989', 1, '2026-10-10 07:15:10.763', '2026-10-10 07:31:12.999', NULL, NULL, NULL, NULL, NULL),
(50, 20, 'INV-2026-0017', 'Consolidated billing for matter 20', 69370.00, '2026-12-08 19:03:11.385', 'draft', NULL, NULL, 1, '2026-12-03 19:03:11.386', '2026-12-12 01:05:57.516', NULL, NULL, NULL, NULL, NULL),
(51, 98, 'INV-2026-0018', 'Consolidated billing for matter 98', 34930.00, '2026-12-21 04:46:27.315', 'draft', NULL, NULL, 1, '2026-12-16 04:46:27.316', '2026-12-18 09:20:56.529', NULL, NULL, NULL, NULL, NULL),
(52, 96, 'INV-2026-0019', 'Consolidated billing for matter 96', 140.00, '2026-12-21 04:48:05.350', 'draft', NULL, NULL, 1, '2026-12-16 04:48:05.352', '2026-12-18 09:23:51.768', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

CREATE TABLE `invoice_items` (
  `id` int(11) NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `description` varchar(191) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice_items`
--

INSERT INTO `invoice_items` (`id`, `invoice_id`, `description`, `amount`, `created_at`) VALUES
(81, 7, 'Legal Services: 0.1 hrs', 10.00, '2026-07-11 07:26:33.212'),
(82, 7, 'Legal Services: 0.1 hrs', 10.00, '2026-07-11 09:31:38.898'),
(86, 7, 'Legal Services: 0.1 hrs', 10.00, '2026-07-11 10:00:42.671'),
(93, 7, 'Legal Services: 0.1 hrs', 10.00, '2026-07-17 20:29:57.400'),
(94, 11, 'Legal Services: 0.2 hrs', 20.00, '2026-07-17 21:23:46.676'),
(98, 13, 'Legal Services: 0.1 hrs', 10.00, '2026-07-23 22:05:15.312'),
(99, 7, 'Legal Services: 0.1 hrs', 10.00, '2026-07-24 05:56:24.141'),
(100, 7, 'Legal Services: 0.1 hrs', 10.00, '2026-07-24 06:05:21.084'),
(101, 7, 'Legal Services: 0.1 hrs', 10.00, '2026-07-24 06:11:04.802'),
(131, 32, 'Legal Services: 0.1 hrs', 10.00, '2026-07-31 10:08:49.423'),
(132, 33, 'Legal Services: 0.1 hrs', 10.00, '2026-07-31 10:17:20.125'),
(133, 33, 'Legal Services: 0.1 hrs', 10.00, '2026-07-31 11:50:32.498'),
(134, 33, 'Legal Services: 0.2 hrs', 20.00, '2026-07-31 11:59:43.454'),
(135, 33, 'Legal Services: 0.2 hrs', 20.00, '2026-07-31 12:10:51.698'),
(136, 33, 'Legal Services: 0.1 hrs', 10.00, '2026-07-31 12:12:53.003'),
(137, 33, 'Legal Services: 0.1 hrs', 10.00, '2026-07-31 12:14:00.412'),
(138, 33, 'Legal Services: 0.1 hrs', 10.00, '2026-07-31 12:15:08.375'),
(139, 33, 'Legal Services: 2.0 hrs', 200.00, '2026-07-31 12:16:47.485'),
(152, 37, 'Legal Services: 0.1 hrs', 10.00, '2026-08-01 19:53:18.792'),
(153, 37, 'Legal Services: 0.1 hrs', 10.00, '2026-08-01 19:53:20.955'),
(154, 37, 'Legal Services: 0.1 hrs', 10.00, '2026-08-01 19:53:20.967'),
(169, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-02 06:32:35.755'),
(173, 39, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 06:48:23.708'),
(174, 39, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 06:48:25.267'),
(175, 39, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 06:48:25.268'),
(176, 11, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 06:48:40.887'),
(177, 11, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 06:48:55.009'),
(178, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 06:48:59.927'),
(179, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 06:49:28.555'),
(183, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 08:55:21.584'),
(184, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 08:58:46.529'),
(185, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 08:59:39.414'),
(186, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-03 09:30:38.481'),
(187, 40, 'Legal Services: 43.7 hrs', 15295.00, '2026-08-05 05:06:15.059'),
(188, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:11:30.028'),
(189, 37, 'Legal Services: 0.2 hrs', 70.00, '2026-08-05 05:26:05.826'),
(190, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:26:16.889'),
(191, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:32:05.177'),
(192, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:40:07.297'),
(193, 42, 'Legal Services: 0.3 hrs', 105.00, '2026-08-05 05:52:57.239'),
(194, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:52:58.428'),
(195, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:52:59.809'),
(196, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:55:57.299'),
(197, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:56:32.273'),
(198, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 05:59:38.022'),
(199, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:03:13.803'),
(200, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:07:55.264'),
(201, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:10:34.943'),
(202, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:11:16.048'),
(203, 42, 'Legal Services: 0.2 hrs', 70.00, '2026-08-05 06:22:09.254'),
(204, 42, 'Legal Services: 0.3 hrs', 105.00, '2026-08-05 06:25:12.266'),
(205, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:28:48.247'),
(206, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:30:31.807'),
(207, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:39:21.268'),
(208, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:40:26.683'),
(209, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 06:43:44.278'),
(210, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 07:33:15.914'),
(211, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 07:34:03.743'),
(212, 42, 'Legal Services: 1.2 hrs', 420.00, '2026-08-05 08:44:42.687'),
(213, 42, 'Legal Services: 1.2 hrs', 420.00, '2026-08-05 08:44:52.719'),
(214, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 08:45:01.505'),
(215, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 09:03:31.679'),
(216, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-05 09:05:03.739'),
(217, 42, 'Legal Services: 2.2 hrs', 770.00, '2026-08-05 11:11:34.473'),
(218, 42, 'Legal Services: 20.4 hrs', 7140.00, '2026-08-06 05:25:32.765'),
(219, 39, 'Legal Services: 417.1 hrs', 145985.00, '2026-08-22 20:17:21.662'),
(220, 7, 'Legal Services: 0.1 hrs', 35.00, '2026-08-22 20:18:40.428'),
(221, 7, 'Legal Services: 0.1 hrs', 35.00, '2026-08-22 20:21:18.589'),
(222, 32, 'Legal Services: 0.1 hrs', 35.00, '2026-08-22 20:26:54.147'),
(223, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-08-24 15:45:04.212'),
(224, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-24 15:50:46.747'),
(225, 11, 'Legal Services: 0.1 hrs', 35.00, '2026-08-24 15:54:15.207'),
(226, 11, 'Legal Services: 0.1 hrs', 35.00, '2026-08-24 15:54:53.023'),
(227, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-25 21:51:47.680'),
(228, 43, 'Legal Services: 0.2 hrs', 70.00, '2026-08-25 22:12:11.105'),
(229, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-25 23:40:03.283'),
(230, 44, 'Legal Services: 0.2 hrs', 70.00, '2026-08-25 23:48:05.144'),
(231, 7, 'Legal Services: 0.1 hrs', 35.00, '2026-08-25 23:49:21.923'),
(232, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-25 23:50:44.691'),
(233, 43, 'Legal Services: 0.1 hrs', 35.00, '2026-08-25 23:51:47.216'),
(234, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-25 23:54:27.827'),
(235, 37, 'Legal Services: 0.1 hrs', 35.00, '2026-08-25 23:59:03.272'),
(236, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-27 21:28:46.795'),
(237, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-08-27 21:29:22.106'),
(238, 45, 'Legal Services: 0.1 hrs', 35.00, '2026-08-27 23:14:54.587'),
(239, 45, 'Legal Services: 0.1 hrs', 35.00, '2026-08-27 23:15:16.732'),
(240, 45, 'Legal Services: 22.1 hrs', 7735.00, '2026-08-28 21:16:26.435'),
(241, 7, 'Legal Services: 922.3 hrs', 322805.00, '2026-10-06 07:47:35.729'),
(242, 39, 'Legal Services: 0.1 hrs', 35.00, '2026-10-06 07:48:12.053'),
(243, 45, 'Legal Services: 3.9 hrs', 1365.00, '2026-10-06 13:30:02.460'),
(244, 13, 'Legal Services: 0.1 hrs', 35.00, '2026-10-06 13:32:20.696'),
(245, 45, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 05:47:50.154'),
(246, 7, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 11:54:52.005'),
(247, 42, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 12:23:35.183'),
(248, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 13:02:57.136'),
(249, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 13:03:11.864'),
(250, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 13:05:14.389'),
(251, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 13:05:25.864'),
(252, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-10-08 13:05:38.554'),
(253, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 09:45:28.102'),
(254, 46, 'Legal Services: 0.2 hrs', 70.00, '2026-10-09 11:44:14.942'),
(255, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 11:44:25.764'),
(256, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 11:44:34.328'),
(257, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 12:29:30.867'),
(258, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 12:29:48.140'),
(259, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 12:31:41.608'),
(260, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 12:37:10.041'),
(261, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 12:53:05.574'),
(262, 46, 'Legal Services: 0.1 hrs', 35.00, '2026-10-09 12:54:31.854'),
(263, 50, 'Legal Services: 0.1 hrs', 35.00, '2026-12-03 19:03:11.443'),
(264, 50, 'Legal Services: 198.1 hrs', 69335.00, '2026-12-12 01:05:57.495'),
(265, 51, 'Legal Services: 99.7 hrs', 34895.00, '2026-12-16 04:46:27.345'),
(266, 52, 'Legal Services: 0.1 hrs', 35.00, '2026-12-16 04:48:05.378'),
(267, 52, 'Legal Services: 0.1 hrs', 35.00, '2026-12-16 04:49:36.157'),
(268, 32, 'Legal Services: 0.1 hrs', 35.00, '2026-12-16 04:50:07.563'),
(269, 52, 'Legal Services: 0.1 hrs', 35.00, '2026-12-16 04:50:32.827'),
(270, 11, 'Legal Services: 0.1 hrs', 35.00, '2026-12-16 04:53:10.943'),
(271, 51, 'Legal Services: 0.1 hrs', 35.00, '2026-12-18 09:20:56.503'),
(272, 40, 'Legal Services: 0.1 hrs', 35.00, '2026-12-18 09:23:38.346'),
(273, 52, 'Legal Services: 0.1 hrs', 35.00, '2026-12-18 09:23:51.759'),
(274, 33, 'Legal Services: 0.1 hrs', 35.00, '2026-12-18 09:27:12.756');

-- --------------------------------------------------------

--
-- Table structure for table `lawyers`
--

CREATE TABLE `lawyers` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `display_name` varchar(191) NOT NULL,
  `practice_focus` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lawyers`
--

INSERT INTO `lawyers` (`id`, `user_id`, `display_name`, `practice_focus`, `phone`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 1, 'Victoria Admin', NULL, NULL, 1, '2026-06-24 09:30:07.974', '2026-07-24 06:39:01.038'),
(4, 9, 'lawyer john', NULL, NULL, 1, '2026-07-24 07:24:01.043', '2026-07-24 07:24:01.043'),
(5, 75, 'Lucia Teran', NULL, NULL, 1, '2026-08-03 08:43:55.699', '2026-08-03 08:44:04.128');

-- --------------------------------------------------------

--
-- Table structure for table `leads`
--

CREATE TABLE `leads` (
  `id` int(11) NOT NULL,
  `full_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `matter_type` varchar(191) DEFAULT NULL,
  `practice_area` varchar(191) DEFAULT NULL,
  `source` varchar(191) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('new','screening','referred','consultation_set','retained','declined','archived') NOT NULL DEFAULT 'new',
  `notes` text DEFAULT NULL,
  `created_by_user_id` int(11) DEFAULT NULL,
  `converted_client_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `decline_reason` text DEFAULT NULL,
  `duplicate_of_lead_id` int(11) DEFAULT NULL,
  `has_court_date` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leads`
--

INSERT INTO `leads` (`id`, `full_name`, `email`, `phone`, `matter_type`, `practice_area`, `source`, `message`, `status`, `notes`, `created_by_user_id`, `converted_client_id`, `created_at`, `updated_at`, `decline_reason`, `duplicate_of_lead_id`, `has_court_date`) VALUES
(2, 'Sample Lead', 'lead@example.com', '123-456-7890', 'Divorce', 'Family Law', 'Google', 'I need legal advice regarding my divorce.', 'retained', '', NULL, 22, '2026-07-16 10:08:25.373', '2026-07-17 09:16:29.947', NULL, NULL, 0),
(3, 'rygdc', 'admin@society.com', '123548526', 'Creative Law', 'Creative Law', 'website', 'khgvsdljdsf;kvfkldbb d.gwer.gjkl9p[ughkjlcvw5u', 'new', 'Channel: website book consultation\nPreferred consultation date: 2026-07-17', NULL, NULL, '2026-07-17 09:28:04.159', '2026-07-17 09:28:04.159', NULL, NULL, 0),
(4, 'Client First', 'client@gmail.com', '0000000000', 'Unlawful Detainer', 'Unlawful Detainer', 'Ya Searchable Dropdown agar bahut saare options hain.', NULL, 'new', 'First of the Markety', 1, NULL, '2026-07-24 06:09:41.162', '2026-07-24 06:09:41.162', NULL, NULL, 0),
(5, 'Jame Lead', 'jamel@gmail.com', '(555) 555-5555', 'Civil Litigation', 'Civil Litigation', 'abc', 'ghjkl', 'new', 'hjkml,;', 1, NULL, '2026-08-01 14:06:26.171', '2026-08-01 14:06:26.171', NULL, NULL, 0),
(6, 'Lena', 'lena@gmail.com', '(512) 000-000', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'ghjk', 'declined', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Los Angeles, 45120\nWhen Happened: 2026-08-01\nWhere Happened: Los Angeles\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES\n\n[DECLINED / NON-ENGAGEMENT LETTER GENERATED]\nDate: August 2, 2026\nReason: Outside Practice Area', NULL, NULL, '2026-08-02 11:36:41.416', '2026-08-02 12:12:24.680', 'Outside Practice Area', NULL, 0),
(7, 'Alex Miller', 'alex.miller@example.com', '(301) 452-256', 'Housing conditions / landlord issue', 'Housing conditions / landlord issue', 'Google Search', 'Landlord refused to fix mold conditions for 3 months', 'retained', '🚨 [URGENT: HEARING / COURT DEADLINE DISCLOSED] 🚨\n--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: email\nCity/ZIP: Los Angeles, 90069\nWhen Happened: 2026-08-01\nWhere Happened: West Hollywood\nParties Involved: None listed\nCourt Date / Hearing Deadline: YES (2026-08-30) - Eviction Hearing\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-08-02 11:48:14.717', '2026-08-03 08:39:19.517', NULL, NULL, 1),
(8, 'PIVPMvENtlUHikiyz', 'a.pr.ilr.o.w.e.8.88.3@gmail.com', '(723) 938-3339', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'CnhlRXPBEYjznKaMWBlgISh', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Tksjm, 17861\nWhen Happened: Ongoing Incident\nWhere Happened: Mtasrnml\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-08-30 13:14:52.017', '2026-08-30 13:14:52.017', NULL, NULL, 0),
(9, 'xALNgIWLUfkaJJmAFwSihXV', 'a.pr.ilr.o.w.e.8.88.3@gmail.com', '(438) 759-5481', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'zMhWNjZScdgjyPiS', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Aagjqox, 98312\nWhen Happened: Ongoing Incident\nWhere Happened: Yxqngzoy\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-08-30 13:15:04.678', '2026-08-30 13:15:04.678', NULL, NULL, 0),
(10, 'vJopsowDJktmvYVdhLgLAVHn', 'a.pr.ilr.o.w.e.8.88.3@gmail.com', '(848) 372-8575', 'Personal Injury Advocacy', 'Personal Injury Advocacy', 'website', 'AsFjRIxVBxtuyYnc', 'new', 'Channel: website book consultation\nPreferred consultation date: 1970-05-31', NULL, NULL, '2026-08-30 13:15:19.790', '2026-08-30 13:15:19.790', NULL, NULL, 0),
(11, 'TsBSwbnnLcWxsHXUM', 'la.y.ob.u.xog88@gmail.com', '(247) 585-2338', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'sTTuabXqGztRnuOKFyH', 'retained', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Dwnatwu, 62889\nWhen Happened: Ongoing Incident\nWhere Happened: Tdgodieqp\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, 101, '2026-09-03 23:42:05.859', '2026-10-08 13:01:01.497', NULL, NULL, 0),
(12, 'QLngiDnibleEazSkWWo', 'la.y.ob.u.xog88@gmail.com', '(838) 254-9741', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'AMFCvDPRpQOneoMKIoGcCme', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Mkfjjnjbx, 94014\nWhen Happened: Ongoing Incident\nWhere Happened: Hcoijne\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-09-03 23:42:21.275', '2026-09-03 23:42:21.275', NULL, NULL, 0),
(13, 'dvyVvdDFHEboBOZiGVBB', 'la.y.ob.u.xog88@gmail.com', '(341) 750-4480', 'Personal Injury Advocacy', 'Personal Injury Advocacy', 'website', 'JVjLgRJSiznskxwHEIvwaP', 'new', 'Channel: website book consultation\nPreferred consultation date: 1970-05-31', NULL, NULL, '2026-09-03 23:42:36.005', '2026-09-03 23:42:36.005', NULL, NULL, 0),
(14, 'Hannah Melotto', '2158218810@intake.placeholder', '(215) 821-8810', 'Injury from a product or device', 'Injury from a product or device', 'Google Search', 'Hey! Do you have any use for a freelance writer? I have nearly a decade of experience and can help with pretty much any type of content, including blog posts, case studies, press releases, thought leadership, articles, and much more. I\'m currently looking for new opportunities and would love to see if you have any writing projects I could help with. You can book a time with me to chat if interested. Hoping to connect! https://calendly.com/melottogroup/30min', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Philadelphia, 19102\nWhen Happened: N/A\nWhere Happened: PA\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-09-06 02:59:20.875', '2026-09-06 02:59:20.875', NULL, NULL, 0),
(15, 'Hannah Melotto', '2158218810@intake.placeholder', '(215) 821-8810', 'Injury from a product or device', 'Injury from a product or device', 'Google Search', 'Hey! Do you have any use for a freelance writer? I have nearly a decade of experience and can help with pretty much any type of content, including blog posts, case studies, press releases, thought leadership, articles, and much more. I\'m currently looking for new opportunities and would love to see if you have any writing projects I could help with. You can book a time with me to chat if interested. Hoping to connect! https://calendly.com/melottogroup/30min', 'retained', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Philadelphia, 19102\nWhen Happened: N/A\nWhere Happened: PA\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, 102, '2026-09-06 02:59:26.731', '2026-10-09 12:11:58.887', NULL, NULL, 0),
(16, 'clMBbqePibqoiHeYgJxY', 'ap.uv.on.ey.2.9@gmail.com', '(891) 620-1398', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'LgSLRmZYeNjDWCHiKKfX', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Ptfmofsuyb, 85149\nWhen Happened: Ongoing Incident\nWhere Happened: Hftkbvrrub\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-11-25 06:03:47.254', '2026-11-25 06:03:47.254', NULL, NULL, 0),
(17, 'VYlScfRFLrcFbZzGTvSMM', 'ap.uv.on.ey.2.9@gmail.com', '(492) 818-8444', 'Personal Injury Advocacy', 'Personal Injury Advocacy', 'website', 'aTTNkRnMGqjHYkiebfXlbY', 'new', 'Channel: website book consultation\nPreferred consultation date: 1970-05-31', NULL, NULL, '2026-11-25 06:04:02.225', '2026-11-25 06:04:02.225', NULL, NULL, 0),
(18, 'vjPOYuhmegpLflTxjQ', 'ap.uv.on.ey.2.9@gmail.com', '(380) 784-3899', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'GhJEoAovcduMJSliEe', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Xgbsxnjmtf, 45648\nWhen Happened: Ongoing Incident\nWhere Happened: Rijrb\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-11-25 06:04:18.067', '2026-11-25 06:04:18.067', NULL, NULL, 0),
(19, 'UrFdtlMJXBLlFlSbriBTb', 'o.b.e.koxaw.eq.uh.07@gmail.com', '(551) 655-3577', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'cEWzdpaiHWTCvVadT', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Sexlxzmnas, 41064\nWhen Happened: Ongoing Incident\nWhere Happened: Emphrqcplq\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-11-28 14:27:43.035', '2026-11-28 14:27:43.035', NULL, NULL, 0),
(20, 'bnHpRgsCXJVtVSKXifDR', 'o.b.e.koxaw.eq.uh.07@gmail.com', '(954) 743-0848', 'Car accident / injury', 'Car accident / injury', 'Google Search', 'xPNGJfNTpbTtLcSkDYJlP', 'new', '--- PUBLIC INTAKE UNIVERSAL VARIABLES ---\nPreferred Language: English\nPreferred Contact Method: call\nCity/ZIP: Lnsmerqmc, 25442\nWhen Happened: Ongoing Incident\nWhere Happened: Fvhhv\nParties Involved: None listed\nCourt Date / Hearing Deadline: No\nCourt / Agency Papers Received: No\nCurrently Represented by Attorney: No\nReferral Channel: Google Search\nDisclaimers Accepted: YES', NULL, NULL, '2026-11-28 14:27:58.141', '2026-11-28 14:27:58.141', NULL, NULL, 0),
(21, 'UdooBbWIYfXAetCQBwdkEYn', 'o.b.e.koxaw.eq.uh.07@gmail.com', '(860) 436-3190', 'Personal Injury Advocacy', 'Personal Injury Advocacy', 'website', 'JxoTdcFTdZBJEpgvxV', 'new', 'Channel: website book consultation\nPreferred consultation date: 1970-05-31', NULL, NULL, '2026-11-28 14:28:14.125', '2026-11-28 14:28:14.125', NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `lead_documents`
--

CREATE TABLE `lead_documents` (
  `id` int(11) NOT NULL,
  `lead_id` int(11) NOT NULL,
  `file_name` varchar(191) NOT NULL,
  `original_name` varchar(191) NOT NULL,
  `mime_type` varchar(191) NOT NULL,
  `file_path` text NOT NULL,
  `file_size` int(11) NOT NULL,
  `doc_type` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `scan_status` varchar(191) NOT NULL DEFAULT 'pending',
  `quarantined` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `matters`
--

CREATE TABLE `matters` (
  `id` int(11) NOT NULL,
  `matter_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` int(11) NOT NULL,
  `assigned_lawyer_id` int(11) DEFAULT NULL,
  `practice_area` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `matter_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `opposing_party_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'pending',
  `opened_at` datetime(3) DEFAULT NULL,
  `closed_at` datetime(3) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `next_hearing` datetime(3) DEFAULT NULL,
  `case_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `court_address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `court_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_loss` datetime(3) DEFAULT NULL,
  `initial_filing_date` datetime(3) DEFAULT NULL,
  `judge_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `trial_date` datetime(3) DEFAULT NULL,
  `parties_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `vehicles_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `intake_answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `sol_date` datetime(3) DEFAULT NULL,
  `sol_term` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tracking_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'court',
  `court_department` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hearing_time` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `court_county` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `case_value` double DEFAULT NULL,
  `client_next_steps` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `court_type` varchar(191) DEFAULT 'state',
  `federal_court` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matters`
--

INSERT INTO `matters` (`id`, `matter_number`, `title`, `client_id`, `assigned_lawyer_id`, `practice_area`, `matter_type`, `opposing_party_name`, `description`, `status`, `opened_at`, `closed_at`, `created_by_user_id`, `created_at`, `updated_at`, `next_hearing`, `case_number`, `court_address`, `court_name`, `date_of_loss`, `initial_filing_date`, `judge_name`, `priority`, `trial_date`, `parties_data`, `vehicles_data`, `intake_answers`, `sol_date`, `sol_term`, `tracking_type`, `court_department`, `hearing_time`, `court_county`, `case_value`, `client_next_steps`, `court_type`, `federal_court`) VALUES
(8, '00003-McMillan-Blake', 'Kathy McMillan-Blake vs. Affinity', 10, NULL, 'Civil Litigation', 'Civil Litigation', NULL, NULL, 'active', '2026-01-12 18:30:00.000', NULL, 1, '2026-01-13 22:01:28.000', '2026-12-16 04:51:41.990', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'medium', NULL, '[]', '[]', '{}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(11, '00006-DMG Wellness', 'Breach of Commerical Lease Agreement', 13, 1, 'Civil Litigation', 'Civil Litigation', NULL, NULL, 'active', '2026-01-22 18:30:00.000', NULL, 1, '2026-01-23 18:17:45.000', '2026-08-01 06:13:09.050', NULL, '26CMCV00107', '200 West Compton Blvd Compton CA, 90220', 'Compton Courthousw', NULL, '2026-01-20 00:00:00.000', 'Michael B Wilson', 'medium', NULL, '[]', '[]', '{\"injured\": false, \"reliefSought\": \"Green Card / Permanent Residency\", \"spouseInvolved\": false, \"immigrationRole\": \"Applicant\", \"childrenInvolved\": false, \"vehiclesInvolved\": true, \"insuranceInvolved\": false, \"passengersInvolved\": false}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(12, '00007-Sesay', 'Property Damage Claim', 14, NULL, 'Civil Litigation', 'General', NULL, NULL, 'active', '2025-12-18 18:30:00.000', NULL, 1, '2026-01-29 22:10:06.000', '2026-01-29 22:41:56.000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'medium', NULL, NULL, NULL, NULL, NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(13, '00008-Daramy', 'Ibrahim Daramy vs. Luv Car Wash Group', 15, 1, 'Civil Rights / Constitutional', 'Civil Rights / Constitutional', NULL, NULL, 'active', '2026-01-29 18:30:00.000', NULL, 1, '2026-01-30 17:24:42.000', '2026-10-08 12:16:12.961', NULL, '26STCV08899', NULL, 'Stanley Mosk Court', NULL, NULL, NULL, 'medium', NULL, '[]', '[]', '{\"injured\":false,\"reliefSought\":\"Green Card / Permanent Residency\",\"spouseInvolved\":false,\"immigrationRole\":\"Applicant\",\"childrenInvolved\":false,\"vehiclesInvolved\":true,\"insuranceInvolved\":false,\"passengersInvolved\":false,\"referral_source\":\"Law Offices of Michael Chang, Esq.\",\"referral_category\":\"Attorney\",\"referral_fee_type\":\"percentage\",\"referral_fee_value\":20,\"referral_agreement_on_file\":true,\"crpc_151_consent_obtained\":true,\"referral_payouts\":[{\"id\":1,\"amount\":2450,\"status\":\"pending\",\"recipient\":\"Law Offices of Michael Chang, Esq.\",\"date\":\"2026-08-15\"}]}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(14, '00009-Wilson', 'Aliyah Wilson vs. CDCR ', 16, 1, 'Employment Law', 'Employment Law', NULL, NULL, 'active', '2026-01-29 18:30:00.000', NULL, 1, '2026-01-31 00:46:55.000', '2026-10-08 12:16:12.966', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'high', NULL, '[]', '[]', '{\"injured\":false,\"reliefSought\":\"Green Card / Permanent Residency\",\"spouseInvolved\":false,\"immigrationRole\":\"Applicant\",\"childrenInvolved\":false,\"vehiclesInvolved\":true,\"insuranceInvolved\":false,\"passengersInvolved\":false,\"referral_source\":\"California Consumer Justice Network\",\"referral_category\":\"Organization\",\"referral_fee_type\":\"flat\",\"referral_fee_value\":500,\"referral_agreement_on_file\":true,\"crpc_151_consent_obtained\":true}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(15, '00010-Jones', 'Sheila Jones vs. Western Dental', 17, 1, 'Medical Malpractice', 'Medical Malpractice', NULL, NULL, 'treatment', '2026-02-01 18:30:00.000', NULL, 1, '2026-02-02 20:11:24.000', '2026-10-06 13:30:13.018', '2026-08-04 00:00:00.000', '24TRCV04373', '1 Regent Street Inglewood, CA 90303', 'Inglewood Courthouse', '2023-01-03 00:00:00.000', '2024-12-26 00:00:00.000', 'Tamara Hall', 'high', NULL, '[]', '[]', '{\"injured\":false,\"reliefSought\":\"Green Card / Permanent Residency\",\"spouseInvolved\":false,\"immigrationRole\":\"Applicant\",\"childrenInvolved\":false,\"vehiclesInvolved\":true,\"insuranceInvolved\":false,\"passengersInvolved\":false,\"current_stage\":\"Treatment\"}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(17, '00012-Buck', 'Lovelace Abdullah vs. Veterans Health', 18, 1, 'Employment Law', 'Employment Law', NULL, NULL, 'active', '2026-02-07 18:30:00.000', NULL, 1, '2026-02-11 22:04:02.000', '2026-08-01 07:50:05.429', NULL, ' 170093', NULL, NULL, NULL, '2026-03-26 00:00:00.000', NULL, 'high', NULL, '[]', '[]', '{\"injured\": false, \"reliefSought\": \"Green Card / Permanent Residency\", \"spouseInvolved\": false, \"immigrationRole\": \"Applicant\", \"childrenInvolved\": false, \"vehiclesInvolved\": true, \"insuranceInvolved\": false, \"passengersInvolved\": false}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(20, '00015-Kallay', 'Idrisa Kallay vs. Evingi Toto (Minor)', 20, 1, 'Personal Injury', 'Personal Injury', NULL, NULL, 'negotiation', '2026-03-05 18:30:00.000', NULL, 1, '2026-03-07 06:09:32.000', '2026-10-08 12:16:12.970', NULL, NULL, NULL, NULL, '2026-03-06 00:00:00.000', NULL, NULL, 'medium', NULL, '[]', '[]', '{\"injured\":false,\"reliefSought\":\"Green Card / Permanent Residency\",\"current_stage\":\"Negotiation\",\"spouseInvolved\":false,\"immigrationRole\":\"Applicant\",\"childrenInvolved\":false,\"vehiclesInvolved\":true,\"insuranceInvolved\":false,\"passengersInvolved\":false,\"referral_source\":\"Abdul Sesay (Family Referral)\",\"referral_category\":\"Client / Family\",\"referral_fee_type\":\"flat\",\"referral_fee_value\":0,\"referral_fee_terms\":\"Comped / Courtesy\",\"referral_agreement_on_file\":true,\"crpc_151_consent_obtained\":true}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(22, 'MT-00009', 'VkTori', 1, 9, 'Immigration', 'Immigration', 'Witness', 'This case involves a property ownership dispute between the plaintiff and the defendant regarding the ownership and possession of residential property located at 123 Main Street.', 'filed', '2026-07-24 00:00:00.000', NULL, 1, '2026-07-24 06:01:05.435', '2026-10-06 07:48:07.676', NULL, '452', 'Indore', 'Delhi High Court', '2026-07-25 00:00:00.000', '2026-07-25 00:00:00.000', 'Neha Ji', 'high', '2026-07-24 00:00:00.000', NULL, NULL, '{\"current_stage\":\"Filed\"}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(85, 'MT-00010', 'seth', 86, NULL, 'Personal Injury', 'Personal Injury', NULL, NULL, 'pending', '2026-07-31 00:00:00.000', NULL, 1, '2026-07-31 10:08:32.356', '2026-07-31 10:08:32.356', NULL, '1212', NULL, NULL, '2026-07-31 00:00:00.000', '2026-07-31 00:00:00.000', 'ewe', 'medium', '2026-08-03 00:00:00.000', '[{\"id\": \"party_1785492493896\", \"city\": \"\", \"email\": \"yadavgourav263@gmail.com\", \"notes\": \"rtert\", \"phone\": \"654564767\", \"state\": \"\", \"address\": \"556456\", \"website\": \"\", \"employer\": \"\", \"hospital\": \"\", \"zip_code\": \"\", \"diagnosis\": \"\", \"drug_test\": \"Not Tested\", \"full_name\": \"dasfsd\", \"role_data\": {}, \"cdl_number\": \"\", \"claim_date\": \"\", \"date_hired\": \"\", \"deductible\": \"\", \"department\": \"\", \"lost_wages\": \"\", \"occupation\": \"\", \"owner_name\": \"\", \"party_role\": \"Witness\", \"party_type\": \"Person\", \"body_camera\": \"No\", \"case_number\": \"\", \"dash_camera\": \"No\", \"paid_amount\": \"\", \"party_roles\": [\"Witness\"], \"reliability\": \"Highly Credible\", \"repair_shop\": \"\", \"report_date\": \"\", \"alcohol_test\": \"Not Tested\", \"availability\": \"trert\", \"badge_number\": \"\", \"claim_amount\": \"\", \"claim_number\": \"\", \"claim_status\": \"Open\", \"company_name\": \"\", \"officer_name\": \"\", \"patient_name\": \"\", \"payment_date\": \"\", \"police_notes\": \"\", \"witness_type\": \"Expert Witness\", \"adjuster_name\": \"\", \"date_of_birth\": \"\", \"employer_name\": \"\", \"employer_type\": \"Corporation\", \"facility_name\": \"\", \"government_id\": \"\", \"injury_status\": \"Uninjured\", \"license_class\": \"\", \"license_state\": \"\", \"medical_notes\": \"\", \"officer_phone\": \"\", \"owner_contact\": \"\", \"policy_holder\": \"\", \"policy_number\": \"\", \"property_type\": \"Vehicle\", \"provider_name\": \"\", \"provider_type\": \"Doctor\", \"relief_sought\": \"\", \"repair_status\": \"Not Started\", \"report_number\": \"\", \"seatbelt_used\": \"Unknown\", \"vantage_point\": \"ert\", \"witness_notes\": \"rte\", \"adjuster_email\": \"\", \"adjuster_phone\": \"\", \"balance_amount\": \"\", \"contact_person\": \"\", \"coverage_limit\": \"\", \"driver_profile\": null, \"employer_email\": \"\", \"employer_notes\": \"\", \"employer_phone\": \"\", \"follow_up_date\": \"\", \"insurance_type\": \"Liability\", \"license_expiry\": \"\", \"license_number\": \"\", \"property_notes\": \"\", \"specialization\": \"\", \"statement_date\": \"4545-04-05\", \"damage_severity\": \"Minor\", \"insurance_notes\": \"\", \"lost_wage_notes\": \"\", \"supervisor_name\": \"\", \"country_of_birth\": \"\", \"employer_address\": \"\", \"insurance_number\": \"\", \"patient_party_id\": \"\", \"payment_received\": \"No\", \"photos_available\": \"No\", \"reporting_agency\": \"\", \"settlement_offer\": \"\", \"treatment_status\": \"Active\", \"witness_location\": \"dfsd\", \"years_experience\": \"\", \"currently_working\": \"Yes\", \"employment_status\": \"Full Time\", \"last_working_date\": \"\", \"passenger_profile\": null, \"statement_summary\": \"dsfd\", \"work_restrictions\": \"No\", \"actual_repair_cost\": \"\", \"damage_description\": \"\", \"date_of_last_visit\": \"\", \"evidence_collected\": \"\", \"follow_up_required\": \"No\", \"primary_party_role\": \"Witness\", \"assigned_vehicle_id\": \"\", \"date_of_first_visit\": \"\", \"return_to_work_date\": \"\", \"investigation_status\": \"Open\", \"is_commercial_driver\": false, \"relationship_to_case\": \"ter\", \"estimated_repair_cost\": \"\", \"secondary_party_roles\": [], \"driver_citation_issued\": false, \"driver_citation_number\": \"\", \"estimated_medical_cost\": \"\", \"insurance_claim_number\": \"\", \"police_citation_issued\": \"No\", \"police_citation_number\": \"\", \"relationship_to_parties\": \"rtert\", \"assigned_driver_party_id\": \"\", \"assigned_witness_party_id\": \"\", \"assigned_insurance_party_id\": \"\", \"assigned_passenger_party_id\": \"\"}]', '[]', '{\"injured\": false, \"reliefSought\": \"Green Card / Permanent Residency\", \"spouseInvolved\": false, \"immigrationRole\": \"Applicant\", \"witnessInvolved\": true, \"childrenInvolved\": false, \"vehiclesInvolved\": false, \"insuranceInvolved\": false, \"passengersInvolved\": false}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(86, 'MT-00011', 'er', 86, 9, 'Personal Injury', 'Personal Injury', NULL, 'jhkj', 'demand', '2026-07-31 00:00:00.000', NULL, 1, '2026-07-31 10:16:34.134', '2026-10-08 13:02:03.892', '2026-08-01 00:00:00.000', '56456', NULL, NULL, '2026-07-31 00:00:00.000', '2026-07-31 00:00:00.000', 'ewe', 'high', '2026-07-31 00:00:00.000', '[{\"id\": \"party_1785492983848\", \"city\": \"\", \"email\": \"yadavgourav263@gmail.com\", \"notes\": \"fjgh\", \"phone\": \"675675566\", \"state\": \"\", \"address\": \"uy\", \"hasRole\": {\"Plaintiff\": true}, \"website\": \"\", \"employer\": \"\", \"hospital\": \"\", \"zip_code\": \"\", \"diagnosis\": \"\", \"drug_test\": \"Not Tested\", \"full_name\": \"Gourav Yadav\", \"role_data\": {}, \"cdl_number\": \"\", \"claim_date\": \"\", \"date_hired\": \"\", \"deductible\": \"\", \"department\": \"\", \"lost_wages\": \"\", \"occupation\": \"\", \"owner_name\": \"\", \"party_role\": \"Plaintiff\", \"party_type\": \"Person\", \"role_count\": 1, \"body_camera\": \"No\", \"case_number\": \"\", \"dash_camera\": \"No\", \"paid_amount\": \"\", \"party_roles\": [\"Plaintiff\"], \"repair_shop\": \"\", \"report_date\": \"\", \"alcohol_test\": \"Not Tested\", \"badge_number\": \"\", \"claim_amount\": \"\", \"claim_number\": \"\", \"claim_status\": \"Open\", \"company_name\": \"\", \"officer_name\": \"\", \"patient_name\": \"\", \"payment_date\": \"\", \"police_notes\": \"\", \"adjuster_name\": \"\", \"date_of_birth\": \"\", \"employer_name\": \"\", \"employer_type\": \"Corporation\", \"facility_name\": \"\", \"government_id\": \"\", \"injury_status\": \"Uninjured\", \"license_class\": \"\", \"license_state\": \"\", \"medical_notes\": \"\", \"officer_phone\": \"\", \"owner_contact\": \"\", \"policy_holder\": \"\", \"policy_number\": \"\", \"property_type\": \"Vehicle\", \"provider_name\": \"\", \"provider_type\": \"Doctor\", \"relief_sought\": \"\", \"repair_status\": \"Not Started\", \"report_number\": \"\", \"seatbelt_used\": \"Unknown\", \"adjuster_email\": \"\", \"adjuster_phone\": \"\", \"balance_amount\": \"\", \"contact_person\": \"\", \"coverage_limit\": \"\", \"driver_profile\": null, \"employer_email\": \"\", \"employer_notes\": \"\", \"employer_phone\": \"\", \"follow_up_date\": \"\", \"insurance_type\": \"Liability\", \"license_expiry\": \"\", \"license_number\": \"\", \"property_notes\": \"\", \"specialization\": \"\", \"damage_severity\": \"Minor\", \"insurance_notes\": \"\", \"lost_wage_notes\": \"\", \"supervisor_name\": \"\", \"country_of_birth\": \"\", \"employer_address\": \"\", \"insurance_number\": \"\", \"patient_party_id\": \"\", \"payment_received\": \"No\", \"photos_available\": \"No\", \"reporting_agency\": \"\", \"settlement_offer\": \"\", \"treatment_status\": \"Active\", \"years_experience\": \"\", \"currently_working\": \"Yes\", \"employment_status\": \"Full Time\", \"last_working_date\": \"\", \"passenger_profile\": null, \"work_restrictions\": \"No\", \"actual_repair_cost\": \"\", \"damage_description\": \"\", \"date_of_last_visit\": \"\", \"evidence_collected\": \"\", \"follow_up_required\": \"No\", \"primary_party_role\": \"Plaintiff\", \"assigned_vehicle_id\": \"\", \"date_of_first_visit\": \"\", \"return_to_work_date\": \"\", \"investigation_status\": \"Open\", \"is_commercial_driver\": false, \"estimated_repair_cost\": \"\", \"secondary_party_roles\": [], \"driver_citation_issued\": false, \"driver_citation_number\": \"\", \"estimated_medical_cost\": \"\", \"insurance_claim_number\": \"\", \"police_citation_issued\": \"No\", \"police_citation_number\": \"\", \"assigned_driver_party_id\": \"\", \"assigned_witness_party_id\": \"\", \"assigned_insurance_party_id\": \"\", \"assigned_passenger_party_id\": \"\"}]', '[{\"vin\": \"FGDGFDF\", \"make\": \"gfdgf\", \"year\": \"2026\", \"color\": \"fgdgf\", \"model\": \"fdg\", \"notes\": \"fgdg\", \"status\": \"active\", \"created_at\": \"2026-07-31T10:15:36.865Z\", \"passengers\": [], \"vehicle_id\": \"veh_1785492936865\", \"repair_shop\": \"fgdgf\", \"claim_number\": \"gdgdgg\", \"vehicle_type\": \"Car\", \"license_plate\": \"FGDGFDF\", \"license_state\": \"\", \"policy_number\": \"gfdf\", \"owner_party_id\": \"\", \"driver_party_id\": \"\", \"tow_information\": \"dfgdg\", \"storage_location\": \"gfdg\", \"insurance_company\": \"gfdgf\", \"damage_description\": \"gfdf\", \"insurance_party_id\": \"\", \"registration_number\": \"fgdfgd\"}]', '{\"injured\":false,\"reliefSought\":\"Green Card / Permanent Residency\",\"spouseInvolved\":false,\"immigrationRole\":\"Applicant\",\"childrenInvolved\":false,\"vehiclesInvolved\":true,\"insuranceInvolved\":false,\"passengersInvolved\":false,\"current_stage\":\"Demand\"}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(88, 'MT-00013', 'gfh', 22, 9, 'Personal Injury', 'Personal Injury', NULL, NULL, 'demand', NULL, NULL, 1, '2026-07-31 14:19:09.364', '2026-08-05 07:32:05.480', NULL, '7678', NULL, NULL, NULL, NULL, NULL, 'medium', NULL, '[{\"id\": \"party_1785507512512\", \"city\": \"\", \"email\": \"s@gmail.com\", \"notes\": \"ytty\", \"phone\": \"7687676767\", \"state\": \"\", \"address\": \"ytuyt\", \"website\": \"\", \"employer\": \"\", \"hospital\": \"\", \"zip_code\": \"\", \"diagnosis\": \"\", \"drug_test\": \"Not Tested\", \"full_name\": \"jhf\", \"role_data\": {}, \"cdl_number\": \"\", \"claim_date\": \"\", \"date_hired\": \"\", \"deductible\": \"\", \"department\": \"\", \"lost_wages\": \"\", \"occupation\": \"\", \"owner_name\": \"\", \"party_role\": \"Plaintiff\", \"party_type\": \"Person\", \"body_camera\": \"No\", \"case_number\": \"\", \"dash_camera\": \"No\", \"paid_amount\": \"\", \"party_roles\": [\"Plaintiff\"], \"repair_shop\": \"\", \"report_date\": \"\", \"alcohol_test\": \"Not Tested\", \"badge_number\": \"\", \"claim_amount\": \"\", \"claim_number\": \"\", \"claim_status\": \"Open\", \"company_name\": \"\", \"officer_name\": \"\", \"patient_name\": \"\", \"payment_date\": \"\", \"police_notes\": \"\", \"adjuster_name\": \"\", \"date_of_birth\": \"\", \"employer_name\": \"\", \"employer_type\": \"Corporation\", \"facility_name\": \"\", \"government_id\": \"\", \"injury_status\": \"Uninjured\", \"license_class\": \"\", \"license_state\": \"\", \"medical_notes\": \"\", \"officer_phone\": \"\", \"owner_contact\": \"\", \"policy_holder\": \"\", \"policy_number\": \"\", \"property_type\": \"Vehicle\", \"provider_name\": \"\", \"provider_type\": \"Doctor\", \"relief_sought\": \"\", \"repair_status\": \"Not Started\", \"report_number\": \"\", \"seatbelt_used\": \"Unknown\", \"adjuster_email\": \"\", \"adjuster_phone\": \"\", \"balance_amount\": \"\", \"contact_person\": \"\", \"coverage_limit\": \"\", \"driver_profile\": null, \"employer_email\": \"\", \"employer_notes\": \"\", \"employer_phone\": \"\", \"follow_up_date\": \"\", \"insurance_type\": \"Liability\", \"license_expiry\": \"\", \"license_number\": \"\", \"property_notes\": \"\", \"specialization\": \"\", \"damage_severity\": \"Minor\", \"insurance_notes\": \"\", \"lost_wage_notes\": \"\", \"supervisor_name\": \"\", \"country_of_birth\": \"\", \"employer_address\": \"\", \"insurance_number\": \"\", \"patient_party_id\": \"\", \"payment_received\": \"No\", \"photos_available\": \"No\", \"reporting_agency\": \"\", \"settlement_offer\": \"\", \"treatment_status\": \"Active\", \"years_experience\": \"\", \"currently_working\": \"Yes\", \"employment_status\": \"Full Time\", \"last_working_date\": \"\", \"passenger_profile\": null, \"work_restrictions\": \"No\", \"actual_repair_cost\": \"\", \"damage_description\": \"\", \"date_of_last_visit\": \"\", \"evidence_collected\": \"\", \"follow_up_required\": \"No\", \"primary_party_role\": \"Plaintiff\", \"assigned_vehicle_id\": \"\", \"date_of_first_visit\": \"\", \"return_to_work_date\": \"\", \"investigation_status\": \"Open\", \"is_commercial_driver\": false, \"estimated_repair_cost\": \"\", \"secondary_party_roles\": [], \"driver_citation_issued\": false, \"driver_citation_number\": \"\", \"estimated_medical_cost\": \"\", \"insurance_claim_number\": \"\", \"police_citation_issued\": \"No\", \"police_citation_number\": \"\", \"assigned_driver_party_id\": \"\", \"assigned_witness_party_id\": \"\", \"assigned_insurance_party_id\": \"\", \"assigned_passenger_party_id\": \"\"}]', '[{\"vin\": \"GHH\", \"make\": \"jh\", \"year\": \"2026\", \"color\": \"g\", \"model\": \"gjg\", \"notes\": \"hgjhgj\", \"status\": \"active\", \"created_at\": \"2026-07-31T14:18:09.977Z\", \"passengers\": [], \"vehicle_id\": \"veh_1785507489977\", \"repair_shop\": \"gjh\", \"claim_number\": \"hghg\", \"vehicle_type\": \"Car\", \"license_plate\": \"HG\", \"license_state\": \"\", \"policy_number\": \"ghh\", \"owner_party_id\": \"\", \"driver_party_id\": \"\", \"tow_information\": \"hjhjj\", \"storage_location\": \"ggj\", \"insurance_company\": \"hjgh\", \"damage_description\": \"ghjhg\", \"insurance_party_id\": \"\", \"registration_number\": \"\"}]', '{\"injured\": false, \"reliefSought\": \"Green Card / Permanent Residency\", \"current_stage\": \"Demand\", \"spouseInvolved\": false, \"immigrationRole\": \"Applicant\", \"childrenInvolved\": false, \"vehiclesInvolved\": true, \"insuranceInvolved\": false, \"passengersInvolved\": false}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(90, 'MT-00015', 'Lavern Levy  Upton vs. Dolphin Hotel Management', 88, 1, 'Personal Injury', 'Personal Injury', NULL, NULL, 'intake', NULL, NULL, 1, '2026-08-01 05:16:28.813', '2026-10-08 12:16:12.951', NULL, '4A2607PSJ4B-0001', NULL, NULL, '2026-07-19 00:00:00.000', NULL, NULL, 'medium', NULL, '[{\"id\": \"party_1785560926884\", \"city\": \"\", \"email\": \"\", \"notes\": \"This is the owner of the Westin Rancho Mirage\", \"phone\": \"(949) 706-0010\", \"state\": \"\", \"address\": \"3501 Jamboree Road, Suite 550 • Newport Beach, CA 92660\", \"hasRole\": {\"Defendant\": true}, \"website\": \"https://www.dolphinhm.com/\", \"employer\": \"\", \"hospital\": \"\", \"zip_code\": \"\", \"diagnosis\": \"\", \"drug_test\": \"Not Tested\", \"full_name\": \"Dolphin Hotel Management\", \"role_data\": {}, \"cdl_number\": \"\", \"claim_date\": \"\", \"date_hired\": \"\", \"deductible\": \"\", \"department\": \"\", \"lost_wages\": \"\", \"occupation\": \"\", \"owner_name\": \"\", \"party_role\": \"Defendant\", \"party_type\": \"Organization\", \"role_count\": 1, \"body_camera\": \"No\", \"case_number\": \"\", \"dash_camera\": \"No\", \"paid_amount\": \"\", \"party_roles\": [\"Defendant\"], \"repair_shop\": \"\", \"report_date\": \"\", \"alcohol_test\": \"Not Tested\", \"badge_number\": \"\", \"claim_amount\": \"\", \"claim_number\": \"\", \"claim_status\": \"Open\", \"company_name\": \"Dolphin Hotel Management\", \"officer_name\": \"\", \"patient_name\": \"\", \"payment_date\": \"\", \"police_notes\": \"\", \"adjuster_name\": \"\", \"date_of_birth\": \"\", \"employer_name\": \"\", \"employer_type\": \"Corporation\", \"facility_name\": \"\", \"government_id\": \"\", \"injury_status\": \"Uninjured\", \"license_class\": \"\", \"license_state\": \"\", \"medical_notes\": \"\", \"officer_phone\": \"\", \"owner_contact\": \"\", \"policy_holder\": \"\", \"policy_number\": \"\", \"property_type\": \"Vehicle\", \"provider_name\": \"\", \"provider_type\": \"Doctor\", \"relief_sought\": \"\", \"repair_status\": \"Not Started\", \"report_number\": \"\", \"seatbelt_used\": \"Unknown\", \"adjuster_email\": \"\", \"adjuster_phone\": \"\", \"balance_amount\": \"\", \"contact_person\": \"\", \"coverage_limit\": \"\", \"driver_profile\": null, \"employer_email\": \"\", \"employer_notes\": \"\", \"employer_phone\": \"\", \"follow_up_date\": \"\", \"insurance_type\": \"Liability\", \"license_expiry\": \"\", \"license_number\": \"\", \"property_notes\": \"\", \"specialization\": \"\", \"damage_severity\": \"Minor\", \"insurance_notes\": \"\", \"lost_wage_notes\": \"\", \"supervisor_name\": \"\", \"country_of_birth\": \"\", \"employer_address\": \"\", \"insurance_number\": \"\", \"patient_party_id\": \"\", \"payment_received\": \"No\", \"photos_available\": \"No\", \"reporting_agency\": \"\", \"settlement_offer\": \"\", \"treatment_status\": \"Active\", \"years_experience\": \"\", \"currently_working\": \"Yes\", \"employment_status\": \"Full Time\", \"last_working_date\": \"\", \"passenger_profile\": null, \"work_restrictions\": \"No\", \"actual_repair_cost\": \"\", \"damage_description\": \"\", \"date_of_last_visit\": \"\", \"evidence_collected\": \"\", \"follow_up_required\": \"No\", \"primary_party_role\": \"Defendant\", \"assigned_vehicle_id\": \"\", \"date_of_first_visit\": \"\", \"return_to_work_date\": \"\", \"investigation_status\": \"Open\", \"is_commercial_driver\": false, \"estimated_repair_cost\": \"\", \"secondary_party_roles\": [], \"driver_citation_issued\": false, \"driver_citation_number\": \"\", \"estimated_medical_cost\": \"\", \"insurance_claim_number\": \"\", \"police_citation_issued\": \"No\", \"police_citation_number\": \"\", \"assigned_driver_party_id\": \"\", \"assigned_witness_party_id\": \"\", \"assigned_insurance_party_id\": \"\", \"assigned_passenger_party_id\": \"\"}, {\"id\": \"party_1785561239474\", \"city\": \"\", \"email\": \"lead@example.com\", \"notes\": \"\", \"phone\": \"9729068560\", \"state\": \"\", \"address\": \"\", \"hasRole\": {\"Plaintiff\": true, \"InsuranceCompany\": true, \"Insurance Company\": true}, \"website\": \"\", \"employer\": \"\", \"hospital\": \"\", \"zip_code\": \"\", \"diagnosis\": \"\", \"drug_test\": \"Not Tested\", \"full_name\": \"Sedgwick\", \"role_data\": {}, \"cdl_number\": \"\", \"claim_date\": \"\", \"date_hired\": \"\", \"deductible\": \"\", \"department\": \"\", \"lost_wages\": \"\", \"occupation\": \"\", \"owner_name\": \"\", \"party_role\": \"Insurance Company\", \"party_type\": \"Organization\", \"role_count\": 2, \"body_camera\": \"No\", \"case_number\": \"\", \"dash_camera\": \"No\", \"paid_amount\": \"\", \"party_roles\": [\"Insurance Company\", \"Plaintiff\"], \"repair_shop\": \"\", \"report_date\": \"\", \"alcohol_test\": \"Not Tested\", \"badge_number\": \"\", \"claim_amount\": \"\", \"claim_number\": \"4A2607PSJ4B-0001\", \"claim_status\": \"Open\", \"company_name\": \"Sedgwick\", \"officer_name\": \"\", \"patient_name\": \"\", \"payment_date\": \"\", \"police_notes\": \"\", \"relationship\": \"\", \"witness_type\": \"Independent\", \"adjuster_name\": \"Emma Divens\", \"date_of_birth\": \"\", \"employer_name\": \"\", \"employer_type\": \"Corporation\", \"facility_name\": \"\", \"government_id\": \"\", \"injury_status\": \"Uninjured\", \"license_class\": \"\", \"license_state\": \"\", \"medical_notes\": \"\", \"officer_phone\": \"\", \"owner_contact\": \"\", \"policy_holder\": \"Dolphin Hotel Management\", \"policy_number\": \"\", \"property_type\": \"Vehicle\", \"provider_name\": \"\", \"provider_type\": \"Doctor\", \"relief_sought\": \"\", \"repair_status\": \"Not Started\", \"report_number\": \"\", \"seat_position\": \"Front Right\", \"seatbelt_used\": \"Unknown\", \"witness_notes\": \"\", \"adjuster_email\": \"\", \"adjuster_phone\": \"9729068560\", \"balance_amount\": \"\", \"contact_person\": \"\", \"coverage_limit\": \"\", \"driver_profile\": null, \"employer_email\": \"\", \"employer_notes\": \"\", \"employer_phone\": \"\", \"follow_up_date\": \"\", \"insurance_type\": \"Other\", \"license_expiry\": \"\", \"license_number\": \"\", \"property_notes\": \"\", \"specialization\": \"\", \"statement_date\": \"\", \"transported_by\": \"Unknown\", \"airbag_deployed\": \"Unknown\", \"damage_severity\": \"Minor\", \"insurance_notes\": \"\", \"lost_wage_notes\": \"\", \"passenger_notes\": \"\", \"statement_given\": \"No\", \"supervisor_name\": \"\", \"country_of_birth\": \"\", \"employer_address\": \"\", \"hospital_address\": \"\", \"insurance_number\": \"4A2607PSJ4B-0001\", \"patient_party_id\": \"\", \"payment_received\": \"No\", \"photos_available\": \"No\", \"reporting_agency\": \"\", \"settlement_offer\": \"\", \"treatment_status\": \"Active\", \"years_experience\": \"\", \"currently_working\": \"Yes\", \"employment_status\": \"Full Time\", \"insurance_company\": \"\", \"last_working_date\": \"\", \"passenger_profile\": null, \"work_restrictions\": \"No\", \"actual_repair_cost\": \"\", \"damage_description\": \"\", \"date_of_last_visit\": \"\", \"evidence_collected\": \"\", \"follow_up_required\": \"No\", \"primary_party_role\": \"Insurance Company\", \"assigned_vehicle_id\": \"\", \"date_of_first_visit\": \"\", \"return_to_work_date\": \"\", \"investigation_status\": \"Open\", \"is_commercial_driver\": false, \"estimated_repair_cost\": \"\", \"secondary_party_roles\": [\"Plaintiff\"], \"driver_citation_issued\": false, \"driver_citation_number\": \"\", \"emergency_contact_name\": \"\", \"estimated_medical_cost\": \"\", \"insurance_claim_number\": \"\", \"police_citation_issued\": \"No\", \"police_citation_number\": \"\", \"emergency_contact_phone\": \"\", \"assigned_driver_party_id\": \"\", \"assigned_witness_party_id\": \"\", \"assigned_insurance_party_id\": \"\", \"assigned_passenger_party_id\": \"\"}]', '[]', '{\"injured\":false,\"reliefSought\":\"Green Card / Permanent Residency\",\"spouseInvolved\":false,\"immigrationRole\":\"Applicant\",\"childrenInvolved\":false,\"vehiclesInvolved\":true,\"insuranceInvolved\":false,\"passengersInvolved\":false,\"referral_source\":\"Beverly Hills Bar Association Referral Service\",\"referral_category\":\"Bar Association\",\"referral_fee_type\":\"percentage\",\"referral_fee_value\":25,\"referral_agreement_on_file\":true,\"crpc_151_consent_obtained\":true}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(94, 'PI-2026-0014', 'tessttttttt', 86, 9, 'Real Estate', 'Commercial Lease', NULL, NULL, 'investigation', '2026-08-05 00:00:00.000', NULL, 1, '2026-08-05 05:34:47.989', '2026-08-06 05:22:31.087', NULL, '60', 'indore', 'asdfs', '2026-08-05 00:00:00.000', '2026-08-05 00:00:00.000', 'qwerty', 'medium', '2026-08-05 00:00:00.000', '[]', '[{\"vin\": \"FGDFGDFG\", \"make\": \"tertt\", \"year\": \"2026\", \"color\": \"dgdfgd\", \"model\": \"gdfgdf\", \"notes\": \"hfth\", \"status\": \"active\", \"created_at\": \"2026-08-05T05:34:32.212Z\", \"passengers\": [], \"vehicle_id\": \"veh_1785908072212\", \"repair_shop\": \"fdhgdfg\", \"claim_number\": \"gdfgd\", \"vehicle_type\": \"Car\", \"license_plate\": \"GDGTDTG\", \"license_state\": \"\", \"policy_number\": \"hdfghdfgh\", \"owner_party_id\": \"\", \"driver_party_id\": \"\", \"tow_information\": \"ghdfgdf\", \"storage_location\": \"hfghfgh\", \"insurance_company\": \"hfgh\", \"damage_description\": \"hdfghfg\", \"insurance_party_id\": \"\", \"registration_number\": \"\"}]', '{\"fee_type\": \"Contingency Fee\", \"reliefSought\": \"Green Card / Permanent Residency\", \"current_stage\": \"Investigation\", \"immigrationRole\": \"Beneficiary\", \"referral_source\": \"Direct Intake\", \"vehiclesInvolved\": true}', '2027-08-05 00:00:00.000', '1_year', 'court', '32323', '3', 'Los Angeles', 199999.98, NULL, 'state', NULL),
(95, 'PI-2026-0015', 'Personal Injury 01', 100, NULL, 'Personal Injury', 'Personal Injury', NULL, 'it takes time ', 'pending', NULL, NULL, 1, '2026-08-27 23:10:11.014', '2026-10-06 09:36:09.505', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'medium', NULL, '[]', '[]', '{\"current_stage\":\"Intake\"}', NULL, '2_years', 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(96, 'CA-2026-0016', 'TsBSwbnnLcWxsHXUM - Car accident / injury', 101, NULL, 'Car accident / injury', 'Car accident / injury', NULL, 'it is going to be end soon. ', 'resolution', NULL, NULL, 1, '2026-10-08 13:01:01.490', '2026-10-09 12:30:49.091', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'medium', NULL, NULL, NULL, '{\"current_stage\":\"Resolution\"}', NULL, NULL, 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL),
(98, 'PI-2026-0018', 'Shelton vs. Bear Valley ', 103, NULL, 'Personal Injury', 'Personal Injury', NULL, NULL, 'pending', NULL, NULL, 1, '2026-12-12 01:05:52.615', '2026-12-12 01:05:52.615', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'high', NULL, '[]', '[]', '{\"current_stage\":\"Intake\"}', NULL, '2_years', 'court', NULL, NULL, NULL, NULL, NULL, 'state', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `matter_communications`
--

CREATE TABLE `matter_communications` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Note',
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `communication_date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `contact_id` int(11) DEFAULT NULL,
  `document_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matter_communications`
--

INSERT INTO `matter_communications` (`id`, `matter_id`, `type`, `subject`, `description`, `communication_date`, `contact_id`, `document_ids`, `created_by`, `created_at`, `updated_at`, `parent_id`) VALUES
(1, 14, 'Note', 'Workplace Violence and Abuse Claim', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nClient Notes – Title 8 CCR §334.2Client Overview\n  Client Role: Certified Nursing Assistant (CNA)  Worksite: Prison/Jail Facility – Lancaster, California  Employment Status: Full-time  Schedule: Monday–Friday, 7:00 a.m. – 3:00 p.m.  Hourly Rate: $29/hour  Start Date: April 2025  Prior Employment: Home health agency  Employment Contract: 12-month full employment contract          Renewal Date: July 7, 2025      Job Duties  Works directly with incarcerated patients  Provides support to nursing staff  Frequently on feet during shifts  Periods of prolonged sitting during suicide watch assignmentsApplicable Regulation  Title 8 California Code of Regulations (CCR) §334.2          Workplace safety requirements      Heat exposure and environmental conditions      Employer duty to provide a safe and healthful workplace      Heat Exposure & Environmental Conditions  Facility lacks air conditioning  Client reports extreme heat exposure during shifts  Heat exposure brought to attention of senior management          Manager Notified: Victor (senior management / warehouse)      Management Response: Acknowledged no AC in facility        Potential violations related to:          Excessive heat      Failure to mitigate known hazardous conditions      Break and Meal Period Violations  Only scheduled break is a 30-minute lunch  No 10-minute rest breaks provided  At times, 30-minute lunch is also missed or interrupted  Pattern suggests:          Systemic denial of legally required rest periods      Wage and hour implications in addition to safety concerns      Hazardous Substance Exposure  Exposure to illicit drugs, specifically:          “Spice” being created, smoked, or used by inmates        Exposure occurs within the workplace environment  Raises concerns regarding:          Air quality      Secondhand exposure      Employer failure to control known hazards      Workplace Violence & Harassment  Client reports workplace violence and harassment  Alleged Perpetrator:          Name: Eileen Alvarez      Gender: Female      Approx. Height: 5’5”      Approx. Weight: 180 lbs      Relationship: Co-worker        Nature of conduct: Details to be provided  Potential issues include:          Failure to prevent workplace violence      Failure to investigate or remediate harassment      Retaliation risk      Risk & Liability Considerations (Preliminary)  Known unsafe conditions acknowledged by management  Repeated exposure to extreme heat  Failure to provide required breaks  Exposure to controlled substances in the workplace  Allegations of violence/harassment by a co-worker  Client is under a renewable contract nearing expiration (retaliation timing risk)Next Steps / To Be Added  Detailed facts of workplace violence incident(s)  Any written complaints, emails, or reports made  Witnesses to heat exposure, break violations, or harassment  Medical symptoms or treatment related to heat or exposure  Employer policies on safety, breaks, and workplace violence  Cal/OSHA citation details (if available)Fear for her safety \n\n\nClient says violence is repetitive.  The client says co-worker invaded her personal space 3-4 times and made contact with her. She reported all 4 incidents to Supervisor Olisa and Kristen Cooper.\n\n\nIncident 1 July/2025-Warehouse\n-Pushed Trash Cans towards another employee snatched papers out of hands and took pens out of the pockets of her scrubs.\n\n\nIncident 2 December 2nd  2025 On the Yard\n\n\nCo worker came up behind her from her left and hip shoved the client pushing to the right and said \"I got it \" referring to the cart. The client says she was already pushing the cart so there was no reason for her to come up from behind to take the cart. There was a correction office behind them but she is not sure if he saw it. However he was equipped with body cam.\n\n\nIncident 3 January 14th 2026- Yard inside housing unit behind podium\n\n\nInmate was approaching the client with questions, then co-worker approached shoved client with her left shoulder and got in front of her to talk to the inmate. She continued to stand in front of the client. The client told the co-worker not to touch her and the co-worker responded by saying dont talk to me like that. \n\n\nIncident 4 January 28, 2026\n\n\nClient walking to sign out with books. She saw the co-worker standing there in the hall near the sign out book, and before you could approach she said \"excuse me\". Client stopped walking towards the book and the co-worker then walked straight into her making contact.\n\n\nShe always makes contact with her shoulders and hips. Client does not recall her facial expression. The co-worker has not made any verbal threats. The client says she is afraid because it could escalate due to the repettition. She reiterates that she reported the first 3 incidents and the most were caught on surveillance. \n\n\nWhen she reported the issue to Hooper for December through January, she is told that the videos do not establish intent or could be validated. Hooper is the Chief Executive Nurse. They continue to have the client work with the same co-worker since July.', '2026-01-30 18:30:00.000', NULL, NULL, 1, '2026-01-30 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(2, 13, 'Note', 'Demand Letter', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nLetter of Representation and Demand Letter sent by certified mail to Defendant(s), on 01/31/2026', '2026-02-01 18:30:00.000', NULL, NULL, 1, '2026-02-01 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(3, 11, 'Note', 'Copy of Settlement Invitation Sent Via First Class Mail', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nCopy of invitation to settle sent to plaintiff counsel via first class mail.', '2026-02-02 18:30:00.000', NULL, NULL, 1, '2026-02-02 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(4, 8, 'Note', 'Case Status', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nTo date the opposing party has not filed an answer to our complaint and we are now in active default.\nNext steps:\nFile statement of Damages\nReach out to Court Regarding the Motion on the Second Amended Complaint', '2026-02-23 18:30:00.000', NULL, NULL, 1, '2026-02-23 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(5, 15, 'Note', 'Meet and Confer', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nOn February 26, 2026, at approximately 5:30 p.m., I spoke telephonically with defense counsel, Mr. Poliquin, regarding the upcoming conference scheduled for Tuesday, March 3, 2026. During that call, we discussed Plaintiff’s anticipated request for a continuance. Mr. Poliquin indicated Defendants’ position that two newly added parties were improperly included and stated that he likely intends to file a demurrer. He inquired whether Plaintiff would dismiss the parent company and the individual doctor; I advised that he may proceed with any responsive pleading he deems appropriate. Mr. Poliquin also asked whether Plaintiff had a settlement demand. I informed him I would confer with my client.\n\nAfter conferring with Plaintiff regarding valuation, including discussion of MICRA caps and applicable statutory limitations, Plaintiff authorized a settlement demand of $7,000,000.', '2026-02-25 18:30:00.000', NULL, NULL, 1, '2026-02-25 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(6, 15, 'Note', 'Settlment Offer Presented to Defense Counsel', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nOn February 27, 2026, at approximately 1:31 p.m., I telephonically communicated the $7,000,000 settlement demand to Mr. Poliquin. He stated he would present the demand to his clients. The call concluded thereafter.', '2026-02-26 18:30:00.000', NULL, NULL, 1, '2026-02-26 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(7, 8, 'Note', 'CDPH P028891-030226', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\n​Public Records Request Filed', '2026-03-01 18:30:00.000', NULL, NULL, 1, '2026-03-01 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(8, 15, 'Note', 'Requests for Records', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nRequest for Public Records was sent to CDPH P028892-030226', '2026-03-01 18:30:00.000', NULL, NULL, 1, '2026-03-01 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(9, 11, 'Note', 'Counter Offer', '[Imported from Clio]\nOriginal Author: Victoria Tulsidas, Esq.\n--------------------\n\nText sent to Client advised them that opposing counsel was open to negotiations. The client asked me to offer them 10K settlement offer.', '2026-03-18 18:30:00.000', NULL, NULL, 1, '2026-03-18 18:30:00.000', '2026-08-01 20:54:27.000', NULL),
(10, 8, 'Call', 'Medical Records and Logged', 'Called to obtain copies of treatment logs and protocols. Left ma essage on voicemail for medical records.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4529526286', '2026-01-13 08:34:00.000', NULL, NULL, 1, '2026-01-13 08:34:00.000', '2026-08-01 20:54:27.000', NULL),
(11, 8, 'Call', 'Medical Records and Logs', 'Called to obtain fax or email address in order to obtain medical records. Sonia Prieto is the Medical Records DIrector her email address is Sonia.Prieto@linskhealth.com\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4529603041', '2026-01-13 09:03:00.000', NULL, NULL, 1, '2026-01-13 09:03:00.000', '2026-08-01 20:54:27.000', NULL),
(12, 8, 'Email', 'Medical Records and Logs', 'Email sent to Medical Records Director Sonia Prieto requesting the decedent\'s medical records and treatment logs.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4529708521', '2026-01-13 10:01:00.000', NULL, NULL, 1, '2026-01-13 10:01:00.000', '2026-08-01 20:54:27.000', NULL),
(13, 8, 'Call', 'Follow Up on Written Request for Logs', 'Sonia, the Director of Medical records said she is in receipt of my email and will respond shortly.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531683286', '2026-01-14 09:28:00.000', NULL, NULL, 1, '2026-01-14 09:28:00.000', '2026-08-01 20:54:27.000', NULL),
(14, 8, 'Call', 'Death Certificate', 'Sent client a text message requesting a copy of the death certificate.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531684546', '2026-01-14 09:28:00.000', NULL, NULL, 1, '2026-01-14 09:28:00.000', '2026-08-01 20:54:27.000', NULL),
(15, 8, 'Call', 'Medical Expert', 'Left a message on voicemail with Stark Solutions LLC to speak with Aarika Pardino, DMSc\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531692391', '2026-01-14 09:32:00.000', NULL, NULL, 1, '2026-01-14 09:32:00.000', '2026-08-01 20:54:27.000', NULL),
(16, 8, 'Email', 'Contact to Medical Expert', 'Sent email to Medical expert to place her on notice that case is schedule for pleadings on 1/21/26\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4531696171', '2026-01-14 09:34:00.000', NULL, NULL, 1, '2026-01-14 09:34:00.000', '2026-08-01 20:54:27.000', NULL),
(17, 8, 'Email', 'Bill \'1\': A bill from Law Office of Victoria Tulsidas', 'Dear Kathy McMillan-Blake,\n\nYour bill is ready. You can see your account summary below.\n\nThank you for your business.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4535075311', '2026-01-16 05:26:00.000', NULL, NULL, 1, '2026-01-16 05:26:00.000', '2026-08-01 20:54:27.000', NULL),
(18, 11, 'Call', 'Settlement Attempt', 'Left a message with Secretary Michelle for Mr. Koonce to discuss a possible settlement.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4558230736', '2026-02-02 03:43:00.000', NULL, NULL, 1, '2026-02-02 03:43:00.000', '2026-08-01 20:54:27.000', NULL),
(19, 13, 'Email', 'Demand Letter', 'Demand Letter emailed to S. Sweeney, Counsel for the defendant, contact provided by the Plaintiff.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4558254091', '2026-02-02 03:49:00.000', NULL, NULL, 1, '2026-02-02 03:49:00.000', '2026-08-01 20:54:27.000', NULL),
(20, 15, 'Email', 'Bill \'2\': A bill from Law Office of Victoria Tulsidas', 'Dear Sheila Jones,\n\nYour bill is ready. You can see your account summary below.\n\nThank you for your business.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4559610016', '2026-02-02 09:36:00.000', NULL, NULL, 1, '2026-02-02 09:36:00.000', '2026-08-01 20:54:27.000', NULL),
(21, 15, 'Call', 'Called Plaintiff Witness Nadia Vann', 'Called Nadia Vann left message on vm 323.408.0960\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562660761', '2026-02-03 09:07:00.000', NULL, NULL, 1, '2026-02-03 09:07:00.000', '2026-08-01 20:54:27.000', NULL),
(22, 15, 'Call', 'Called Client', 'Called Client to inquire about facts of the case and to request access to pictures she shared from her Google drive.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562667061', '2026-02-03 09:08:00.000', NULL, NULL, 1, '2026-02-03 09:08:00.000', '2026-08-01 20:54:27.000', NULL),
(23, 15, 'Call', 'Medical Expert', 'Reached out to Potential Medical Expert for Advise on Guidance on the case\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562670346', '2026-02-03 09:08:00.000', NULL, NULL, 1, '2026-02-03 09:08:00.000', '2026-08-01 20:54:27.000', NULL),
(24, 11, 'Email', 'Invitation to Settlement Negotiations', 'An invitation to settlement negotiations was sent to the Frank Law group attention to Gregory Koonce and David Frank.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4562763856', '2026-02-03 09:26:00.000', NULL, NULL, 1, '2026-02-03 09:26:00.000', '2026-08-01 20:54:28.000', NULL),
(25, 13, 'Email', 'Status update', 'Good morning, Ibrahim,\n\nI hope you’re having a good week.\n\nI wanted to provide you with a brief weekly update. To date, we have not heard from opposing counsel. They still have until the 17th of this month to respond to our demands, and at this point, I have not followed up, as we are allowing the full demand period to run.\n\nAccordingly, we are still within the 14-day demand window, which does not expire until the 17th.\n\nSeparately, I did happen to drive by one of their facilities and observed signage stating “We Love LA,” which I found notable given the circumstances. That said, our focus remains on allowing the demand period to conclude and proceeding strategically based on their response—or lack thereof.\n\nPlease feel free to reach out if you have any questions. I’ll continue to keep you informed as things develop.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4575166561', '2026-02-09 04:19:00.000', NULL, NULL, 1, '2026-02-09 04:19:00.000', '2026-08-01 20:54:28.000', NULL),
(26, 14, 'Email', 'Status update', 'Good morning, Aaliyah,\n\nI hope you are doing well.\n\nI wanted to provide you with a brief status update on your matter. At this point, we are likely to proceed either with mediation or a formal demand, depending on how the next step develops.\n\nI am currently waiting to hear back from Mr. Lopez regarding the citation. Once that information is received and reviewed, we will be in a position to move forward accordingly.\n\nIn the meantime, please feel free to reach out to me if anything has changed at work, if any new issues have emerged, or if you have additional information that you believe is relevant. Otherwise, we will allow this process to play out and proceed once the outstanding item is resolved.\n\nAs always, I will keep you updated as things progress.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4575172786', '2026-02-09 04:20:00.000', NULL, NULL, 1, '2026-02-09 04:20:00.000', '2026-08-01 20:54:28.000', NULL),
(27, 12, 'Email', 'Status update', 'Good morning, Mr. Sesay,\n\nI hope you are doing well. I wanted to provide you with a brief status update on your case. As of today, it has been seven (7) days since my last conversation with the insurance adjuster, who indicated that he would need approximately seven days to review the claims.\n\nI will be sending a follow-up email to the adjuster today to check on the status of that review. In the meantime, I wanted to place you on notice of where things currently stand.\n\nUntil we receive a response, there is nothing further required from you at this time. As always, if anything has changed on your end or if you have any questions, please do not hesitate to reach out.\n\nI will keep you updated as soon as I hear back.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4575206386', '2026-02-09 04:29:00.000', NULL, NULL, 1, '2026-02-09 04:29:00.000', '2026-08-01 20:54:28.000', NULL),
(28, 17, 'Email', 'Bill \'4\': A bill from Law Office of Victoria Tulsidas', 'Dear Ms Abdullah,\n\nYour bill is ready. You can see your account summary below. You may make payment via Zelle to (323) 830-3145\n\nThank you for your business.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4582362991', '2026-02-11 12:28:00.000', NULL, NULL, 1, '2026-02-11 12:28:00.000', '2026-08-01 20:54:28.000', NULL),
(29, 14, 'Email', 'Reponse to our Letter of Representation', 'Received an email from CDR\'s counsel acknowledging us as counsel for Aliyah Wilson.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4601663896', '2026-02-24 06:18:00.000', NULL, NULL, 1, '2026-02-24 06:18:00.000', '2026-08-01 20:54:28.000', NULL),
(30, 14, 'Email', 'Response', 'Sent email responding to Counsel\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4601673631', '2026-02-24 06:20:00.000', NULL, NULL, 1, '2026-02-24 06:20:00.000', '2026-08-01 20:54:28.000', NULL),
(31, 17, 'Call', 'Mediation Confirmation', 'Lmsg on vm for Re: upcoming mediation:\nBarbara Pepi\nEEO Specialist\nCell: 858-232-1982\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4610452306', '2026-02-27 09:10:00.000', NULL, NULL, 1, '2026-02-27 09:10:00.000', '2026-08-01 20:54:28.000', NULL),
(32, 8, 'Call', 'Meet and Confer', 'Lmsg on vm for Bryan Reid\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4614869671', '2026-03-02 04:31:00.000', NULL, NULL, 1, '2026-03-02 04:31:00.000', '2026-08-01 20:54:28.000', NULL),
(33, 8, 'Email', 'Meet and Confer Email to Bryan and Peter', 'Counsel,\n\nI recently left messages for both of you regarding this matter and am following up in writing.\n\nI understand that correspondence inviting a meet and confer was sent to Plaintiff shortly before my substitution of attorney was filed. Now that I am counsel of record, please direct all future communications to my office. I would have reached out sooner had that correspondence come through me directly.\n\nIn the meantime, our review of the records has continued to develop. In addition to the tracheostomy and airway management issues, the documentation reflects significant pressure ulcers and circumstances under which Plaintiff was not permitted to visit her husband despite his deteriorating condition. These facts materially affect our evaluation of exposure.\n\nBefore either side incurs further motion and discovery expenses, I would welcome a discussion regarding a potential resolution. Please also confirm the available liability coverage for the relevant period, including any primary and excess layers, pursuant to CCP 2017.210.\n\nI look forward to your response.\n\nBest regards,\nVictoria Tulsidas, Esq.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4614873466', '2026-03-02 04:33:00.000', NULL, NULL, 1, '2026-03-02 04:33:00.000', '2026-08-01 20:54:28.000', NULL),
(34, 15, 'Email', 'Meet and Confer', 'Spoke with Peter regarding MTS/Demurrer. We discussed possible policy limts but he did not disclose the deductible or policy limits. Advised we are open to settlement and intend to respond to the Motions he filed.\n\nAlso requested production of any documents he has in their possesion.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4620267631', '2026-03-04 07:07:00.000', NULL, NULL, 1, '2026-03-04 07:07:00.000', '2026-08-01 20:54:28.000', NULL),
(35, 15, 'Call', 'Meet and Confer', 'Texted client to advise her that I spoke to Opposing counsel and advised that the Plaintiff seeks 22 million for her husband\'s wrongful death.\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4620277591', '2026-03-04 07:08:00.000', NULL, NULL, 1, '2026-03-04 07:08:00.000', '2026-08-01 20:54:28.000', NULL),
(36, 15, 'Email', 'Skip Trace Request', 'Sent request to Getem for Skip Tracing of the Corporate Entity\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4620281086', '2026-03-04 07:09:00.000', NULL, NULL, 1, '2026-03-04 07:09:00.000', '2026-08-01 20:54:28.000', NULL),
(37, 11, 'Email', 'Counter Offer 10K', 'Dear Mr. Koonce,\n\nI hope you are well.\n\nI write regarding the DMG Wellness matter. After further discussion with our client, I have confirmed they are prepared to extend a $10,000 settlement offer to resolve this matter in its entirety.\n\nWhile our client continues to deny the allegations and maintains that the claims lack merit, this offer is being made in the interest of avoiding the time and expense associated with continued litigation. As you can appreciate, further proceedings will likely result in increased attorneys’ fees and costs on both sides, with no guarantee of a materially different outcome.\n\nAdditionally, without waiving any defenses, I believe it is important to be candid that our client has already sustained significant financial losses in connection with this underlying investment and is not in a position to meaningfully expand this offer. As such, this proposal reflects a practical effort to bring finality to the dispute rather than an assessment of liability.\n\nWe remain open to discussing a reasonable resolution and are hopeful that the parties can reach an agreement without the need for court intervention.\n\nPlease let me know your thoughts.\n\nBest regards,\n\n--- IMPORT METADATA ---\nOriginal Sender: Victoria Tulsidas, Esq.\nClio UniqueId: 4651817911', '2026-03-19 05:35:00.000', NULL, NULL, 1, '2026-03-19 05:35:00.000', '2026-08-01 20:54:28.000', NULL),
(38, 22, 'Email', 'Test Case Communication', 'Hello, this is the root message of the thread.', '2026-10-06 13:21:07.000', NULL, NULL, 1, '2026-10-06 13:21:07.000', '2026-10-06 13:21:07.000', NULL),
(39, 22, 'Email', 'Test Case Communication', 'Hello, this is the root message of the thread.', '2026-10-06 13:22:26.000', NULL, NULL, 1, '2026-10-06 13:22:26.000', '2026-10-06 13:22:26.000', NULL),
(40, 22, 'Note', 'Re: Test Case Communication', 'This is a test reply to the thread.', '2026-10-06 13:22:26.000', NULL, NULL, 1, '2026-10-06 13:22:26.000', '2026-10-06 13:22:26.000', 39),
(41, 22, 'Email', 'Test Case Communication', 'Hello, this is the root message of the thread.', '2026-10-06 13:23:34.000', NULL, NULL, 1, '2026-10-06 13:23:34.000', '2026-10-06 13:23:34.000', NULL),
(42, 22, 'Note', 'Re: Test Case Communication', 'This is a test reply to the thread.', '2026-10-06 13:23:34.000', NULL, NULL, 1, '2026-10-06 13:23:34.000', '2026-10-06 13:23:34.000', 41),
(43, 8, 'Email', 'Regression Communication Subject', 'Root discussion body text', '2026-10-06 14:30:42.000', NULL, NULL, 1, '2026-10-06 14:30:42.000', '2026-10-06 14:30:42.000', NULL),
(45, 8, 'Note', 'Re: Regression Communication Subject', 'Regression reply to root communication message', '2026-10-06 09:00:42.000', NULL, NULL, 1, '2026-10-06 09:00:42.000', '2026-10-07 16:35:33.000', NULL),
(46, 8, 'Email', 'Regression Communication Subject', 'Root discussion body text', '2026-10-07 16:58:31.000', NULL, NULL, 1, '2026-10-07 16:58:31.000', '2026-10-07 16:58:31.000', NULL),
(47, 8, 'Note', 'Re: Regression Communication Subject', 'Regression reply to root communication message', '2026-10-07 16:58:32.000', NULL, NULL, 1, '2026-10-07 16:58:32.000', '2026-10-07 16:58:32.000', 46),
(48, 8, 'Email', 'Regression Communication Subject', 'Root discussion body text', '2026-10-07 17:09:22.000', NULL, NULL, 1, '2026-10-07 17:09:22.000', '2026-10-07 17:09:22.000', NULL),
(49, 8, 'Note', 'Re: Regression Communication Subject', 'Regression reply to root communication message', '2026-10-07 17:09:22.000', NULL, NULL, 1, '2026-10-07 17:09:22.000', '2026-10-07 17:09:22.000', 48),
(50, 8, 'Email', 'Regression Communication Subject', 'Root discussion body text', '2026-10-07 17:12:45.000', NULL, NULL, 1, '2026-10-07 17:12:45.000', '2026-10-07 17:12:45.000', NULL),
(51, 8, 'Note', 'Re: Regression Communication Subject', 'Regression reply to root communication message', '2026-10-07 17:12:45.000', NULL, NULL, 1, '2026-10-07 17:12:45.000', '2026-10-07 17:12:45.000', 50),
(52, 8, 'Email', 'Regression Communication Subject', 'Root discussion body text', '2026-10-07 17:58:37.000', NULL, NULL, 1, '2026-10-07 17:58:37.000', '2026-10-07 17:58:37.000', NULL),
(53, 8, 'Note', 'Re: Regression Communication Subject', 'Regression reply to root communication message', '2026-10-07 17:58:37.000', NULL, NULL, 1, '2026-10-07 17:58:37.000', '2026-10-07 17:58:37.000', 52),
(54, 22, 'Email', 'Email Communication', 'he', '2026-10-08 17:59:39.000', NULL, NULL, 3, '2026-10-08 17:59:39.000', '2026-10-08 17:59:39.000', NULL),
(55, 20, 'Email', 'Email Communication', 'Email sent to Medlytix\n\nEmail sent to Medlytix regarding outstanding invoice.', '2026-12-03 19:01:14.000', NULL, NULL, 1, '2026-12-03 19:01:14.000', '2026-12-03 19:01:14.000', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `matter_custom_field_values`
--

CREATE TABLE `matter_custom_field_values` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `field_definition_id` int(11) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matter_custom_field_values`
--

INSERT INTO `matter_custom_field_values` (`id`, `matter_id`, `field_definition_id`, `value`, `created_at`, `updated_at`) VALUES
(37, 22, 3, 'High Court', '2026-07-24 06:01:05.620', '2026-07-24 07:59:05.195'),
(38, 23, 3, '', '2026-07-24 07:54:07.018', '2026-07-24 07:54:07.018'),
(39, 24, 3, '', '2026-07-24 07:57:36.543', '2026-07-29 09:01:19.497'),
(40, 86, 3, '', '2026-07-31 11:50:30.869', '2026-07-31 11:50:30.869'),
(41, 90, 3, '', '2026-08-01 05:20:03.302', '2026-08-01 05:20:03.302'),
(42, 20, 3, '', '2026-08-01 05:49:48.660', '2026-08-01 06:45:36.796'),
(43, 17, 3, '', '2026-08-01 06:04:58.180', '2026-08-01 07:50:06.813'),
(44, 11, 3, 'Los Angeles County', '2026-08-01 06:13:11.146', '2026-08-01 06:13:11.146'),
(45, 15, 3, 'Los Angeles County', '2026-08-01 07:00:51.170', '2026-08-01 07:04:22.981'),
(46, 14, 3, '', '2026-08-01 07:30:42.184', '2026-08-01 07:30:42.184'),
(47, 13, 3, '', '2026-08-01 07:48:45.285', '2026-08-01 07:48:45.285'),
(48, 92, 3, '', '2026-08-01 21:36:47.770', '2026-08-02 03:02:02.184');

-- --------------------------------------------------------

--
-- Table structure for table `matter_relationships`
--

CREATE TABLE `matter_relationships` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `from_contact_id` int(11) DEFAULT NULL,
  `from_contact_name` varchar(255) DEFAULT NULL,
  `to_contact_id` int(11) DEFAULT NULL,
  `to_contact_name` varchar(255) DEFAULT NULL,
  `relationship_type` varchar(100) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `matter_settlements`
--

CREATE TABLE `matter_settlements` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `demand_amount` decimal(12,2) DEFAULT 0.00,
  `initial_offer` decimal(12,2) DEFAULT 0.00,
  `counter_offer` decimal(12,2) DEFAULT 0.00,
  `final_settlement_amount` decimal(12,2) DEFAULT 0.00,
  `future_medical_expenses` decimal(12,2) DEFAULT 0.00,
  `pain_and_suffering` decimal(12,2) DEFAULT 0.00,
  `out_of_pocket_expenses` decimal(12,2) DEFAULT 0.00,
  `miscellaneous_damages` decimal(12,2) DEFAULT 0.00,
  `punitive_damages` decimal(12,2) DEFAULT 0.00,
  `status` varchar(50) DEFAULT 'Open',
  `settlement_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matter_settlements`
--

INSERT INTO `matter_settlements` (`id`, `matter_id`, `demand_amount`, `initial_offer`, `counter_offer`, `final_settlement_amount`, `future_medical_expenses`, `pain_and_suffering`, `out_of_pocket_expenses`, `miscellaneous_damages`, `punitive_damages`, `status`, `settlement_date`, `notes`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 96, 100.00, 70.00, 75.00, 80.00, 100.00, 1000.00, 0.00, 0.00, 0.00, 'Open', '2026-10-09', 'Record it', 1, '2026-10-09 17:57:49', '2026-10-09 17:57:49');

-- --------------------------------------------------------

--
-- Table structure for table `matter_status_history`
--

CREATE TABLE `matter_status_history` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `old_status` varchar(191) NOT NULL,
  `new_status` varchar(191) NOT NULL,
  `changed_by_user_id` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `portal_visible` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matter_status_history`
--

INSERT INTO `matter_status_history` (`id`, `matter_id`, `old_status`, `new_status`, `changed_by_user_id`, `note`, `created_at`, `portal_visible`) VALUES
(3, 90, 'pending', 'investigation', 1, NULL, '2026-08-05 05:17:12.653', 1),
(4, 90, 'investigation', 'treatment', 1, NULL, '2026-08-05 05:17:16.108', 1),
(5, 90, 'treatment', 'demand', 1, NULL, '2026-08-05 05:17:18.975', 1),
(6, 90, 'demand', 'negotiation', 1, NULL, '2026-08-05 05:17:21.203', 1),
(7, 90, 'negotiation', 'intake', 1, NULL, '2026-08-05 05:17:24.354', 1),
(8, 90, 'intake', 'investigation', 1, NULL, '2026-08-05 05:17:28.663', 1),
(9, 90, 'investigation', 'treatment', 1, NULL, '2026-08-05 05:17:33.858', 1),
(10, 90, 'treatment', 'demand', 1, NULL, '2026-08-05 05:17:41.009', 1),
(11, 90, 'demand', 'negotiation', 1, NULL, '2026-08-05 05:17:47.731', 1),
(12, 90, 'negotiation', 'resolution', 1, NULL, '2026-08-05 05:17:52.521', 1),
(13, 90, 'resolution', 'intake', 1, NULL, '2026-08-05 05:17:56.273', 1),
(14, 94, 'pending', 'investigation', 1, NULL, '2026-08-05 05:34:58.982', 1),
(15, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 05:34:59.909', 1),
(16, 94, 'treatment', 'investigation', 1, NULL, '2026-08-05 05:35:02.415', 1),
(17, 94, 'investigation', 'demand', 1, NULL, '2026-08-05 05:35:07.068', 1),
(18, 94, 'demand', 'investigation', 1, NULL, '2026-08-05 05:35:24.263', 1),
(19, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 05:35:25.372', 1),
(20, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 05:35:26.787', 1),
(21, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 05:35:28.211', 1),
(22, 94, 'negotiation', 'investigation', 1, NULL, '2026-08-05 05:37:17.058', 1),
(23, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 05:41:44.205', 1),
(24, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 05:41:45.106', 1),
(25, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 05:41:45.856', 1),
(26, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 05:44:52.972', 1),
(27, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 05:44:53.834', 1),
(28, 94, 'resolution', 'intake', 1, NULL, '2026-08-05 05:44:54.968', 1),
(29, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 05:44:56.022', 1),
(30, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 05:44:56.597', 1),
(31, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 05:44:57.308', 1),
(32, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 05:44:57.835', 1),
(33, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 05:44:58.362', 1),
(34, 94, 'litigation', 'intake', 1, NULL, '2026-08-05 05:45:00.077', 1),
(35, 88, 'pending', 'investigation', 1, NULL, '2026-08-05 07:31:51.556', 1),
(36, 88, 'investigation', 'treatment', 1, NULL, '2026-08-05 07:31:53.134', 1),
(37, 88, 'treatment', 'demand', 1, NULL, '2026-08-05 07:31:54.793', 1),
(38, 88, 'demand', 'negotiation', 1, NULL, '2026-08-05 07:31:55.750', 1),
(39, 88, 'negotiation', 'litigation', 1, NULL, '2026-08-05 07:31:56.661', 1),
(40, 88, 'litigation', 'resolution', 1, NULL, '2026-08-05 07:32:03.238', 1),
(41, 88, 'resolution', 'demand', 1, NULL, '2026-08-05 07:32:05.487', 1),
(42, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 07:34:04.972', 1),
(43, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 07:34:05.807', 1),
(44, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 07:34:06.724', 1),
(45, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 07:34:07.523', 1),
(46, 94, 'negotiation', 'treatment', 1, NULL, '2026-08-05 08:42:06.982', 1),
(47, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 08:42:07.656', 1),
(48, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 08:42:08.277', 1),
(49, 94, 'negotiation', 'demand', 1, NULL, '2026-08-05 08:42:08.976', 1),
(50, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 08:42:09.945', 1),
(51, 94, 'negotiation', 'demand', 1, NULL, '2026-08-05 08:42:12.918', 1),
(52, 94, 'demand', 'treatment', 1, NULL, '2026-08-05 08:42:13.603', 1),
(53, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 08:44:46.980', 1),
(54, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 08:44:48.232', 1),
(55, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 08:44:48.890', 1),
(56, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 08:44:50.437', 1),
(57, 94, 'resolution', 'investigation', 1, NULL, '2026-08-05 08:44:51.621', 1),
(58, 94, 'investigation', 'intake', 1, NULL, '2026-08-05 08:44:52.298', 1),
(59, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 08:44:54.217', 1),
(60, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 08:44:54.839', 1),
(61, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 08:44:55.758', 1),
(62, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 08:44:56.296', 1),
(63, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 08:44:56.693', 1),
(64, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 08:44:57.166', 1),
(65, 94, 'resolution', 'investigation', 1, NULL, '2026-08-05 09:01:05.714', 1),
(66, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 09:01:07.282', 1),
(67, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 09:01:08.755', 1),
(68, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 09:01:10.422', 1),
(69, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 09:01:11.686', 1),
(70, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 09:01:13.197', 1),
(71, 94, 'resolution', 'intake', 1, NULL, '2026-08-05 09:01:16.214', 1),
(72, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 09:01:17.163', 1),
(73, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 09:01:17.893', 1),
(74, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 09:01:18.509', 1),
(75, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 09:01:19.116', 1),
(76, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 09:01:19.709', 1),
(77, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 09:01:20.371', 1),
(78, 94, 'resolution', 'intake', 1, NULL, '2026-08-05 09:01:22.695', 1),
(79, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 09:01:35.022', 1),
(80, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 09:01:38.493', 1),
(81, 94, 'treatment', 'investigation', 1, NULL, '2026-08-05 09:01:40.481', 1),
(82, 94, 'investigation', 'demand', 1, NULL, '2026-08-05 09:01:42.517', 1),
(83, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 09:01:44.020', 1),
(84, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 09:01:45.347', 1),
(85, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 09:01:47.101', 1),
(86, 94, 'resolution', 'intake', 1, NULL, '2026-08-05 09:01:49.165', 1),
(87, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 09:01:50.283', 1),
(88, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 09:01:50.900', 1),
(89, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 09:01:51.299', 1),
(90, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 09:01:52.021', 1),
(91, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 09:01:52.519', 1),
(92, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 09:01:53.340', 1),
(93, 94, 'resolution', 'investigation', 1, NULL, '2026-08-05 09:04:49.302', 1),
(94, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 09:04:50.197', 1),
(95, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 09:04:51.119', 1),
(96, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 09:04:51.869', 1),
(97, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 09:04:52.550', 1),
(98, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 09:04:53.380', 1),
(99, 94, 'resolution', 'intake', 1, NULL, '2026-08-05 09:04:55.020', 1),
(100, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 09:04:55.796', 1),
(101, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 09:04:56.310', 1),
(102, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 09:04:57.251', 1),
(103, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 09:04:57.792', 1),
(104, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 09:04:58.277', 1),
(105, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 09:04:58.794', 1),
(106, 94, 'resolution', 'intake', 1, NULL, '2026-08-05 09:05:00.076', 1),
(107, 94, 'intake', 'investigation', 1, NULL, '2026-08-05 09:05:07.162', 1),
(108, 94, 'investigation', 'treatment', 1, NULL, '2026-08-05 09:05:08.708', 1),
(109, 94, 'treatment', 'demand', 1, NULL, '2026-08-05 09:05:09.854', 1),
(110, 94, 'demand', 'negotiation', 1, NULL, '2026-08-05 09:05:10.988', 1),
(111, 94, 'negotiation', 'litigation', 1, NULL, '2026-08-05 09:05:13.445', 1),
(112, 94, 'litigation', 'resolution', 1, NULL, '2026-08-05 09:05:14.724', 1),
(113, 94, 'resolution', 'intake', 1, NULL, '2026-08-05 09:05:16.123', 1),
(114, 22, 'pending', 'filed', 1, NULL, '2026-08-05 11:11:36.981', 1),
(115, 94, 'intake', 'investigation', 1, NULL, '2026-08-06 05:22:31.097', 1),
(116, 20, 'active', 'treatment', 1, NULL, '2026-08-22 20:19:51.587', 1),
(117, 20, 'treatment', 'demand', 1, NULL, '2026-08-22 20:20:02.985', 1),
(118, 20, 'demand', 'negotiation', 1, NULL, '2026-08-22 20:20:06.356', 1),
(119, 15, 'active', 'demand', 1, NULL, '2026-10-06 13:30:07.312', 1),
(120, 15, 'demand', 'negotiation', 1, NULL, '2026-10-06 13:30:10.400', 1),
(121, 15, 'negotiation', 'treatment', 1, NULL, '2026-10-06 13:30:13.029', 1),
(122, 86, 'pending', 'investigation', 1, NULL, '2026-10-08 13:01:57.580', 1),
(123, 86, 'investigation', 'demand', 1, NULL, '2026-10-08 13:02:03.903', 1),
(124, 96, 'pending', 'demand', 1, NULL, '2026-10-09 11:44:22.154', 1),
(125, 96, 'demand', 'negotiation', 1, NULL, '2026-10-09 11:44:33.292', 1),
(126, 96, 'negotiation', 'litigation', 1, NULL, '2026-10-09 12:25:32.147', 1),
(127, 96, 'litigation', 'resolution', 1, NULL, '2026-10-09 12:30:49.109', 1);

-- --------------------------------------------------------

--
-- Table structure for table `matter_tasks`
--

CREATE TABLE `matter_tasks` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `assigned_user_id` int(11) DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `priority` varchar(20) DEFAULT 'Medium',
  `status` varchar(20) DEFAULT 'Pending',
  `recurrence` varchar(20) DEFAULT 'One Time',
  `depends_on_task_id` int(11) DEFAULT NULL,
  `reminder_minutes_before` int(11) DEFAULT 60,
  `reminder_type` varchar(20) DEFAULT 'System',
  `reminder_sent` tinyint(1) DEFAULT 0,
  `completed_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `message` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `reference_id`, `is_read`, `created_at`) VALUES
(59, 3, 'Calendar Invitation: hearing', 'You have been invited to an event scheduled for 7/14/2026.', 'system', 16, 0, '2026-07-14 07:50:34.479'),
(60, 3, 'Calendar Invitation: hearing', 'You have been invited to an event scheduled for 7/14/2026.', 'system', 16, 0, '2026-07-14 07:50:34.482'),
(61, 3, 'Calendar Invitation: ;lk', 'You have been invited to an event scheduled for 7/15/2026.', 'system', 19, 0, '2026-07-15 10:16:39.740'),
(66, 3, 'New Document Uploaded', 'A new document \"Invoice-INV-2026-0004.pdf\" has been added to matter MAT-2026-001.', 'document', 21, 0, '2026-07-18 13:13:11.507'),
(70, 3, 'New Document Uploaded', 'A new document \"report-1.pdf\" has been added to matter MT-00009.', 'document', 22, 0, '2026-07-24 07:36:08.692'),
(71, 9, 'New Message Received', 'Sarah mitchell sent you a message regarding matter MT-00009.', 'system', 22, 0, '2026-07-24 09:01:16.094'),
(72, 9, 'New Message Received', 'Sarah mitchell sent you a message regarding matter MT-00009.', 'system', 22, 0, '2026-07-24 09:01:17.598'),
(73, 9, 'New Message Received', 'Sourabh sent you a message regarding matter MT-00011.', 'system', 24, 0, '2026-07-24 09:06:05.132'),
(74, 3, 'New Message Received', 'lawyer john sent you a message regarding matter MT-00009.', 'system', 22, 0, '2026-07-25 05:36:24.246'),
(75, 3, 'New Document Uploaded', 'A new document \"Untitled document (4).pdf\" has been added to matter MT-00009.', 'document', 22, 0, '2026-07-28 06:36:01.751'),
(76, 3, 'New Document Uploaded', 'A new document \"Untitled document (4).pdf\" has been added to matter MT-00009.', 'document', 22, 0, '2026-07-28 06:36:39.238'),
(78, 9, 'Critical Alert: Filing_deadline', 'New filing_deadline \"Filing Deadline: er\" set for matter MT-00011.', 'deadline', 86, 0, '2026-07-31 10:16:34.148'),
(80, 9, 'New Client Document Uploaded', 'Client uploaded document \"Kiaan Technology.docx\" to Client Uploads/Medical records.', 'document', 22, 0, '2026-07-31 11:06:28.628'),
(81, 9, 'Critical Alert: Hearing', 'New hearing \"Hearing: er\" set for matter MT-00011.', 'deadline', 86, 0, '2026-07-31 11:50:30.868'),
(83, 9, 'Court Alert: Hearing: er', 'Court appearance \"Hearing: er\" is in 1 day for Matter MT-00011', 'court_appearance', 86, 0, '2026-07-31 12:30:00.051'),
(84, 9, 'New Client Document Uploaded', 'Client uploaded document \"railway (5) (3).sql\" to Client Uploads/Evidence.', 'document', 87, 0, '2026-07-31 12:53:08.580'),
(87, 9, 'Critical Alert: Filing_deadline', 'New filing_deadline \"Filing Deadline: testtt\" set for matter MT-00014.', 'deadline', 89, 0, '2026-07-31 14:27:00.369'),
(89, 9, 'Court Alert: Trial: testtt', 'Court appearance \"Trial: testtt\" is in 1 day for Matter MT-00014', 'court_appearance', 89, 0, '2026-07-31 15:00:00.116'),
(92, 70, 'New Document Uploaded', 'A new document \"Levy-Engagement Agreement, HIPAA Authorization, and Medical Lien & Reimbursement Acknowledgment.pdf\" has been added to matter MT-00015.', 'document', 90, 0, '2026-08-01 06:18:09.697'),
(93, 70, 'New Document Uploaded', 'A new document \"Levy-Engagement Agreement, HIPAA Authorization, and Medical Lien & Reimbursement Acknowledgment (1).pdf\" has been added to matter MT-00015.', 'document', 90, 0, '2026-08-01 06:22:25.183'),
(97, 9, 'Critical Alert: Filing_deadline', 'New filing_deadline \"Filing Deadline: john1\" set for matter PI-2026-0016.', 'deadline', 91, 0, '2026-08-01 10:18:58.349'),
(98, 9, 'Critical Alert: Filing_deadline', 'New filing_deadline \"Filing Deadline: John\" set for matter PR-2026-0017.', 'deadline', 92, 0, '2026-08-01 10:58:55.885'),
(101, 75, 'Court Alert: Hearing: Sheila Jones vs. Western Dental', 'Court appearance \"Hearing: Sheila Jones vs. Western Dental\" is in 1 day for Matter 00010-Jones', 'court_appearance', 15, 0, '2026-08-03 00:00:00.356'),
(102, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:12.657'),
(103, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:16.119'),
(104, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:18.979'),
(105, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:21.206'),
(106, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:24.358'),
(107, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:28.666'),
(108, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:33.863'),
(109, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:41.013'),
(110, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:47.738'),
(111, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:52.525'),
(112, 70, 'Case Progress Update: MT-00015', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 90, 0, '2026-08-05 05:17:56.277'),
(114, 9, 'Critical Alert: Filing_deadline', 'New filing_deadline \"Filing Deadline: tessttttttt\" set for matter PI-2026-0014.', 'deadline', 94, 0, '2026-08-05 05:34:48.016'),
(115, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:34:58.987'),
(116, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:34:59.912'),
(117, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:35:02.420'),
(118, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:35:07.071'),
(119, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:35:24.267'),
(120, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:35:25.377'),
(121, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:35:26.790'),
(122, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:35:28.215'),
(123, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:37:17.063'),
(124, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:41:44.211'),
(125, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:41:45.130'),
(126, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:41:45.952'),
(127, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:52.976'),
(128, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:53.841'),
(129, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:54.971'),
(130, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:56.025'),
(131, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:56.601'),
(132, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:57.311'),
(133, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:57.843'),
(134, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:44:58.367'),
(135, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 05:45:00.080'),
(136, 78, 'New Document Uploaded', 'A new document \"Untitled document (1) (1).docx\" has been added to matter PI-2026-0014.', 'document', 94, 0, '2026-08-05 06:20:11.692'),
(137, 78, 'New Document Uploaded', 'A new document \"mohamed-rishfaan-dRWGGrlVOmk-unsplash.jpg\" has been added to matter PI-2026-0014.', 'document', 94, 0, '2026-08-05 06:29:11.846'),
(138, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 07:34:04.976'),
(139, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 07:34:05.810'),
(140, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 07:34:06.728'),
(141, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 07:34:07.527'),
(142, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:42:06.985'),
(143, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:42:07.663'),
(144, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:42:08.280'),
(145, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:42:08.980'),
(146, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:42:09.950'),
(147, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:42:12.921'),
(148, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:42:13.608'),
(149, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:46.986'),
(150, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:48.238'),
(151, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:48.893'),
(152, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:50.442'),
(153, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:51.626'),
(154, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:52.302'),
(155, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:54.220'),
(156, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:54.842'),
(157, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:55.763'),
(158, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:56.301'),
(159, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:56.696'),
(160, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 08:44:57.170'),
(161, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:05.719'),
(162, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:07.286'),
(163, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:08.760'),
(164, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:10.426'),
(165, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:11.691'),
(166, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:13.201'),
(167, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:16.217'),
(168, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:17.167'),
(169, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:17.900'),
(170, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:18.512'),
(171, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:19.120'),
(172, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:19.712'),
(173, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:20.375'),
(174, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:22.699'),
(175, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:35.025'),
(176, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:38.496'),
(177, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:40.483'),
(178, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:42.521'),
(179, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:44.024'),
(180, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:45.351'),
(181, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:47.104'),
(182, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:49.168'),
(183, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:50.286'),
(184, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:50.903'),
(185, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:51.305'),
(186, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:52.025'),
(187, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:52.523'),
(188, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:01:53.343'),
(189, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:49.306'),
(190, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:50.205'),
(191, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:51.123'),
(192, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:51.871'),
(193, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:52.554'),
(194, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:53.384'),
(195, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:55.023'),
(196, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:55.800'),
(197, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:56.312'),
(198, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:57.255'),
(199, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:57.796'),
(200, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:58.283'),
(201, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:04:58.797'),
(202, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:00.079'),
(203, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:07.170'),
(204, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"treatment\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:08.712'),
(205, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:09.858'),
(206, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"negotiation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:10.990'),
(207, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"litigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:13.448'),
(208, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"resolution\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:14.728'),
(209, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"intake\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-05 09:05:16.126'),
(210, 3, 'Case Progress Update: MT-00009', 'Your matter stage has advanced to \"filed\". Check your portal for attorney guidance.', 'matter', 22, 1, '2026-08-05 11:11:36.987'),
(211, 78, 'Case Progress Update: PI-2026-0014', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 94, 0, '2026-08-06 05:22:31.102'),
(212, 1, 'Court Alert: Filing Deadline: John', 'Filing deadline \"Filing Deadline: John\" is due in 7 days', 'filing_deadline', NULL, 0, '2026-08-21 00:00:00.279'),
(213, 1, 'Court Alert: Filing Deadline: John', 'Filing deadline \"Filing Deadline: John\" is due in 3 days', 'filing_deadline', NULL, 0, '2026-08-25 00:00:00.262'),
(214, 70, 'New Document Uploaded', 'A new document \"inglewood_1708.pdf\" has been added to matter MT-00015.', 'document', 90, 0, '2026-08-25 21:50:57.922'),
(215, 70, 'New Document Uploaded', 'A new document \"Upton Lavern.pdf\" has been added to matter MT-00015.', 'document', 90, 0, '2026-08-25 21:50:58.121'),
(216, 70, 'New Document Uploaded', 'A new document \"Earning Statement.pdf\" has been added to matter MT-00015.', 'document', 90, 0, '2026-08-25 23:52:30.200'),
(217, 70, 'New Document Uploaded', 'A new document \"Lavern - Kaiser.jpeg\" has been added to matter MT-00015.', 'document', 90, 0, '2026-08-25 23:52:31.805'),
(218, 70, 'New Document Uploaded', 'A new document \"Laverne - ID.jpeg\" has been added to matter MT-00015.', 'document', 90, 0, '2026-08-25 23:52:32.423'),
(219, 1, 'Court Alert: Filing Deadline: John', 'Filing deadline \"Filing Deadline: John\" is due in 1 day', 'filing_deadline', NULL, 0, '2026-08-27 00:00:00.252'),
(221, 78, 'Case Progress Update: MT-00011', 'Your matter stage has advanced to \"investigation\". Check your portal for attorney guidance.', 'matter', 86, 0, '2026-10-08 13:01:57.588'),
(222, 78, 'Case Progress Update: MT-00011', 'Your matter stage has advanced to \"demand\". Check your portal for attorney guidance.', 'matter', 86, 0, '2026-10-08 13:02:03.908'),
(223, 78, 'New Document Uploaded', 'A new document \"download.pdf\" has been added to matter MT-00011.', 'document', 86, 0, '2026-10-08 13:02:21.721');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(191) DEFAULT NULL,
  `payment_reference` varchar(191) DEFAULT NULL,
  `paid_on` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `created_by_user_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `invoice_id`, `matter_id`, `amount`, `payment_method`, `payment_reference`, `paid_on`, `created_by_user_id`, `created_at`, `updated_at`) VALUES
(1, 47, 96, 100.00, 'manual', 'internal-manual', '2026-10-09 13:13:33.692', 82, '2026-10-09 13:13:33.696', '2026-10-09 13:13:33.696'),
(2, 49, 90, 15450.00, 'manual', 'internal-manual', '2026-10-10 07:31:12.989', 70, '2026-10-10 07:31:12.994', '2026-10-10 07:31:12.994');

-- --------------------------------------------------------

--
-- Table structure for table `physical_mail_dispatches`
--

CREATE TABLE `physical_mail_dispatches` (
  `id` int(11) NOT NULL,
  `document_id` int(11) DEFAULT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `recipient_name` varchar(255) NOT NULL,
  `address_line1` varchar(255) NOT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `postal_code` varchar(20) NOT NULL,
  `mail_type` varchar(50) NOT NULL DEFAULT 'usps_certified',
  `provider` varchar(50) NOT NULL DEFAULT 'lob',
  `status` varchar(50) NOT NULL DEFAULT 'queued',
  `tracking_number` varchar(100) DEFAULT NULL,
  `tracking_url` text DEFAULT NULL,
  `cost` double DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `practice_areas`
--

CREATE TABLE `practice_areas` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `practice_areas`
--

INSERT INTO `practice_areas` (`id`, `name`, `is_active`, `created_at`, `updated_at`) VALUES
(9, 'Personal Injury', 1, '2026-07-06 09:11:38.602', '2026-07-06 09:11:38.602'),
(10, 'Immigration', 1, '2026-07-06 09:11:38.619', '2026-07-06 09:11:38.619'),
(11, 'Property Damage', 1, '2026-07-06 09:11:38.625', '2026-07-06 09:11:38.625'),
(12, 'Unlawful Detainer', 1, '2026-07-06 09:11:38.629', '2026-07-06 09:11:38.629'),
(13, 'Employment', 1, '2026-07-06 09:11:38.635', '2026-07-06 09:11:38.635'),
(15, 'Wrongful Death', 1, '2026-07-06 09:11:38.647', '2026-07-06 09:11:38.647'),
(16, 'Medical Malpractice', 1, '2026-07-06 09:11:38.653', '2026-07-06 09:11:38.653'),
(17, 'Contracts', 1, '2026-07-06 09:11:38.659', '2026-07-06 09:11:38.659'),
(18, 'Civil Rights', 1, '2026-07-06 09:11:38.664', '2026-07-06 09:11:38.664'),
(19, 'Civil Litigation', 1, '2026-07-11 07:20:59.974', '2026-07-11 07:20:59.974'),
(20, 'Civil Rights / Constitutional', 1, '2026-07-11 07:20:59.983', '2026-07-11 07:20:59.983'),
(21, 'Worker\'s Compensation', 1, '2026-07-11 07:21:00.021', '2026-07-11 07:21:00.021'),
(22, 'Family Law', 1, '2026-07-16 10:08:25.443', '2026-07-16 10:08:25.443'),
(23, 'Criminal Defense', 1, '2026-07-16 10:08:25.453', '2026-07-16 10:08:25.453'),
(24, 'Corporate Law', 1, '2026-07-16 10:08:25.464', '2026-07-16 10:08:25.464'),
(25, 'Real Estate', 1, '2026-07-16 10:08:25.483', '2026-07-16 10:08:25.483'),
(26, 'Employment Law', 1, '2026-07-16 10:08:25.492', '2026-07-16 10:08:25.492'),
(27, 'Intellectual Property', 1, '2026-07-16 10:08:25.505', '2026-07-16 10:08:25.505');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` datetime(3) NOT NULL,
  `end_date` datetime(3) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `title`, `category`, `start_date`, `end_date`, `data`, `created_by`, `created_at`) VALUES
(1, 'Quarterly Tax Summary', 'Operational', '2026-07-25 00:00:00.000', '2026-07-25 00:00:00.000', '{\"leads\":72,\"matters\":34,\"revenue\":428900,\"hours\":840}', 1, '2026-07-24 07:09:17.524'),
(2, 'Annual Financial Performance & Revenue Audit', 'Financial', '2025-01-01 00:00:00.000', '2025-12-31 00:00:00.000', '{\"leads\":165,\"matters\":74,\"revenue\":895400,\"hours\":1950}', 1, '2026-10-08 12:16:12.915'),
(3, 'Operational Caseload & Litigation Velocity', 'Operational', '2026-01-01 00:00:00.000', '2026-09-30 00:00:00.000', '{\"leads\":118,\"matters\":56,\"revenue\":642300,\"hours\":1520}', 1, '2026-10-08 12:16:12.919'),
(4, 'Market Attribution & Client Intake Conversion', 'Marketing', '2026-01-01 00:00:00.000', '2026-09-30 00:00:00.000', '{\"leads\":210,\"matters\":62,\"revenue\":780000,\"hours\":1340}', 1, '2026-10-08 12:16:12.922'),
(5, 'CRPC 1.5.1 Referral Fee Split & Co-Counsel Audit', 'Financial', '2026-01-01 00:00:00.000', '2026-10-01 00:00:00.000', '{\"leads\":48,\"matters\":24,\"revenue\":385000,\"hours\":620}', 1, '2026-10-08 12:16:12.927'),
(6, 'Staff Billable Hours & Attorney Productivity Audit', 'Operational', '2026-06-01 00:00:00.000', '2026-08-31 00:00:00.000', '{\"leads\":52,\"matters\":38,\"revenue\":412000,\"hours\":960}', 1, '2026-10-08 12:16:12.929'),
(7, 'Trust Account Compliance & Retainer Audit', 'Financial', '2026-01-01 00:00:00.000', '2026-06-30 00:00:00.000', '{\"leads\":92,\"matters\":45,\"revenue\":535000,\"hours\":1180}', 1, '2026-10-08 12:16:12.932');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `key` varchar(191) NOT NULL,
  `value` varchar(191) NOT NULL,
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `updated_at`) VALUES
(1, 'firm_name', 'VkTori Legal', '2026-08-02 00:10:04.561'),
(2, 'specialty', 'Civil & Corporate Litigation', '2026-08-02 00:10:04.631'),
(3, 'email', 'info@victoriatulsidaslaw.com', '2026-08-02 00:10:04.666'),
(4, 'phone', '147852411', '2026-08-02 00:10:04.685'),
(5, 'billing_rate', '350', '2026-08-02 00:10:04.708'),
(6, 'auto_invoice', 'true', '2026-08-02 00:10:04.731'),
(7, 'notify_new_lead', 'true', '2026-08-02 00:10:04.758'),
(8, 'notify_direct_message', 'true', '2026-08-02 00:10:04.779'),
(9, 'notify_matter_deadlines', 'true', '2026-08-02 00:10:04.801'),
(10, 'notify_task_assignments', 'true', '2026-08-02 00:10:04.821'),
(11, 'firm_logo_base64', 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxISEhUSEBIVFRUVFRcYFhUWFRUVFhgXFRUWFhUYGBcYHSggGRolGxUVITEhJSkrLi4uFx8zODMtNygtLisBCgoKDg0OGxAQGi0lICUtLSstKy0tLS0tLi0tLS0tLS0tLS0t', '2026-08-02 00:10:04.842'),
(12, 'firm_logo_name', 'images.jpg', '2026-08-02 00:10:04.863'),
(13, 'titan_sync_calendar', 'true', '2026-10-08 05:35:38.461');

-- --------------------------------------------------------

--
-- Table structure for table `signatures`
--

CREATE TABLE `signatures` (
  `id` int(11) NOT NULL,
  `draft_id` int(11) NOT NULL,
  `signed_by_user_id` int(11) NOT NULL,
  `signature_data` longtext DEFAULT NULL,
  `signed_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `ip_address` varchar(191) DEFAULT NULL,
  `device_info` varchar(191) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `signatures`
--

INSERT INTO `signatures` (`id`, `draft_id`, `signed_by_user_id`, `signature_data`, `signed_at`, `ip_address`, `device_info`, `created_at`) VALUES
(2, 17, 1, 'data:image/png;base64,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', '2026-08-03 08:55:12.043', '0.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-03 08:55:12.044'),
(3, 25, 1, 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAvsAAAD6CAYAAAA/QojCAAAQAElEQVR4AezdsYsk2X0H8Ma5kUJxcOfMGA6HJ8xxjpweWJwDgcBwkcG7gZIJGisXF1yiQHsgJ8KCg0tkCWQwGGfDBreZjcB/gkJJ/gPs/s7ub+5Nbc9Md09Xdb2qj9Bv36tXVa/e+7zu6t/U9uz9yf/5HwECBAgQIECAAAECixT4k43/ESBA4FZAhQABAgQIEFiSgGR/SatpLgQIECBA4JwC+iJAoHsByX73S2gCBAgQIECAAAECBPYLnDPZ338FrQQIECBAgAABAgQIXERAsn8RdhclsAYBcyRAgAABAgQuLSDZv/QKuD4BAgQIEFiDgDkSIHARAcn+RdhdlAABAgQIECBAgMD4AnNN9sefuSsQIECAAAECBAgQWLiAZH/hC2x6BJYhYBYECBAgQIDAKQKS/VPUnEOAAAECBAhcTsCVCRA4WECyfzCVAwkQIECAAAECBAj0JbCGZL+vFTFaAgQIECBAgAABAmcSkOyfCVI3BAj0ImCcBAgQIEBgPQKS/fWstZkSIECAAAECQwHbBBYuINlf+AKbHgECBAgQIECAwHoFJPvHrb2jCRAgQIAAAQIECHQjINnvZqkMlACB+QkYEQECBAgQmLeAZH/e62N0BAgQIECAQC8CxklghgKS/RkuiiERIECAAAECBAgQOIeAZP8ciqf14SwCBAgQIECAAAECowpI9kfl1TkBAgQOFXAcAQIECBA4v4Bk//ymeiRAgAABAgQIPE3A2QTOJCDZPxOkbggQIECAAAECBAjMTUCyP7cVOW08ziJAgAABAgQIECDwloBk/y0SDQQIEOhdwPgJECBAgMBrAcn+awd/EiBAgAABAgSWKWBWqxaQ7K96+U2eAAECBAgQIEBgyQKS/SWv7mlzcxYBAgQIECBAgMBCBCT7C1lI0yBAgMA4AnolQIAAgZ4FJPs9r56xEyBAgAABAgSmFHCt7gQk+90tmQETIECAAAECBAgQOExAsn+Yk6NOE3AWAQIECBAgQIDABQUk+xfEd2kCBAisS8BsCRAgQGBqAcn+1OKuR4AAAQIECBAgsNkwmERAsj8Js4sQIECAAAECBAgQmF5Asj+9uSueJuAsAgQIECBAgACBIwUk+0eCOZwAAQIE5iBgDAQIECBwiIBk/xAlxxAgQIAAAQIECMxXwMjuFZDs30tjBwECBAgQIECAAIG+BST7fa+f0Z8m4CwCBAgQIECAwCoEJPurWGaTJECAAIH7BewhQIDAcgUk+8tdWzMjQIAAAQIECBA4VmBhx0v2F7agpkOAAAECBAgQIECgBCT7JaEkcJqAswgQIECAAAECsxWQ7M92aQyMAAECBPoTMGICBAjMS0CyP6/1MBoCBAgQIECAAIGlCMxgHpL9GSyCIRAgQIAAAQIECBAYQ0CyP4aqPgmcJuAsAgQIECBAgMBZBST7Z+XUGQECBAgQOJeAfggQIPB0Acn+0w31QIAAAQIECBAgQGBcgRN7l+yfCOc0AgQIECBAgAABAnMXkOzPfYVmNL4/+/O/2nz7O+9vPv7k0xmNylDuEdBMgAABAgQIENhI9r0IDhL44me/2Pzhj/97c+z1y1ebbN9s+IMAAQIEOhAwRAIE1iog2V/ryj9x3n/44x+f2IPTCRAgQIAAAQIExhbYm+yPfVH99yfwj//w95v33n3nduCfff7itq5CgAABAgQIECAwTwHJ/jzXZZajevGTH98ZV77Oc6fBxlIFzIsAAQIECBDoVECy3+nCXWLYH334wZ3Lfvb5T+9s2yBAgACBNQiYIwECPQlI9ntarRmMtU3482Q/MYNhGQIBAgQIECBAgMAegdGT/T3X1NSxwPbq+Z3Re7p/h8MGAQIECBAgQGBWApL9WS3H/AfTPtnPaPNkP5G6IHCAgEMIECBAgACBCQUk+xNiL+VSw4Tf0/2lrKx5ECBAYGoB1yNAYGwByf7Ywgvsf/hVnjzZTyxwqqZEgAABAgQIEOhaoKtkv2vphQ/e0/2FL7DpESBAgAABAl0KSPa7XLbLDjpf40m0o8iT/Wc//FHbpE5gbAH9EyBAgAABAo8ISPYfAbJ7v8Aw2c9RX371qxSCAAECBAhcQMAlCRDYJyDZ36ei7VGBjz787t5jfJ1nL4tGAgQIECBAgMBFBFab7F9Ee0EXzZP9xHBKn33+YpOv9AzbbRMgQIAAAQIECEwvINmf3nwxVxz+qzw1MU/3S0LZkYChEiBAgACBRQpI9he5rNNMKk/2E8Or5cl+YthumwABAgQI9CFglASWIyDZX85aXmQm9z3d//iTTy8yHhclQIAAAQIECBD4RkCy/43FybU1n5gn+9urZ3sJPN3fy6KRAAECBAgQIDCZgGR/MurlXmh79XyTpH84Q9/dH4rYXomAaRIgQIAAgdkISPZnsxR9D+Q3v/z5WxPIk/0vfvaLt9o1ECBAgACB9QiYKYHLCkj2L+u/qKvvS/j/7d//c1FzNBkCBAgQIECAQE8Ckv2ZrVbPw8lXed579507U8jT/TsNNggQIECAAAECBCYTkOxPRr2OC734yY/fmqiE/y0SDQQOFXAcAQIECBB4koBk/0l8Th4K5Ol+om33i7qthjoBAgQIEDhVwHkEjheQ7B9v5oxHBPKv87SH5Ml+om1TJ0CAAAECBAgQGF9Asj++8cWucKkLD5/sZxye7kdBECBAgAABAgSmFZDsT+u9mqsNE/482U+sBsBECcxPwIgIECBAYIUCkv0VLvoUU973z3Bev/x6iku7BgECBAgQIPCogAPWIiDZX8tKX2Ce+57uX2AYLkmAAAECBAgQWK2AZH+1S3/cxE852i/qnqLmHAIECBAgQIDA+QQk++ez1NNAYPhkP7v9om4UBIHuBUyAAAECBDoRkOx3slC9DnP43f3rl682iV7nY9wECBAgQIDAUMD2nAUk+3NenQWMzdP9BSyiKRAgQIAAAQLdCkj2u126fgY+TPg92e9n7YyUAAECBAgQ6FtAst/3+nUx+uEv6mbQEv4oCAIENpsNBAIECBAYUUCyPyJuL10n8R7zF2fzZD/Reox5vfY66gQIECBAgEBPAsZ6bgHJ/rlFO+kvCX7i408+3SQ++/zF5tvfeX+00Q+f7ufao11MxwQIECBAgAABAjcCkv0bhnX8kQQ7iX0baWtnP9xu9z2lPnyyn77Oca30IwgQIECAAAECBPYLSPb3uyyqNV+ZqQQ/CXZi3wSTkCf27TtH2/bq2Z1uMq47DTYIECDwNAFnEyBAgMBAQLI/AFnSZpLpfDUnX9F5LMHPv4efGHP+H3343Tvd3zemOwfZIECAAAECBAicJOCkCEj2o7CwSBKdRD9J/r6p5el9nrInua9I275jz9mWayTaPjPWdludAAECBAgQIEDgfAKS/fNZzqKnJPn5ys4w0U+SncT+97/77Sbl9ur5Jm1TDzrXba+Z8bbbl6y7NgECBAgQIEBgaQKS/YWsaJ6Q70vyt1fPbpL7JPiXSO6HvBlDotoz7qorCRAgMCMBQyFAgMAiBCT7C1jGJPmJNnFOQp2n+NsLPcF/iDVja/e3427b1QkQIECAAAEC8xDodxSS/X7XbpOvwOxL8vMUPzHXqQ1/UXeu4zQuAgQIECBAgEDvApL9DlcwT8KT5Od7+anXFPLEPEl+ymqbY5nxJWps+aGl6kspzYMAAQIECBAgMAcByf4cVuGIMSQxTqK/L8lPon9EVxc9NF8vqgFkLonaVhIgQGBhAqZDgACBiwlI9i9Gf/yFk+TnaX575vbNL+C2T8rb/XOtZ7yJuY7PuAgQIECAAAEC4whM26tkf1rvk6+WRL99+p1EOU/yt1fPT+7z0ie2Y8/fWFx6PK5PgAABAgQIEFiagGS/gxUdJvrbTp/mD6nzA0u1tT/IVJvytYA/CRAgQIAAAQKnCkj2T5Wb6Lxhot/70/whW5vwD/fZJkCAAIG3BDQQIEDgKAHJ/lFc0x6cr7a0T7zzRH9pyXF+eCnV/GBTdSUBAgQIECBAgMBjAo/vl+w/bnSRI5Lot7+Mm0R/2/H38x9CXNoPMA/N1T4CBAgQIECAwJQCkv0ptQ+8Vp7mryXRD0n9EJN5J9ImxhHQKwECBAgQILAuAcn+DNf7y6/+9XZU26tnm+1Cn+jXJPNkP5Ht65dfpxAECBAgML6AKxAgsAIByf7MFjlf3/nyq1/fjmrpiX5NtJL99m80ap+SAAECBAgQIEDgNIHDk/3T+nfWEQJJ9Ntk9/e/++0RZ/d9aPtDzfXLV31PxugJECBAgAABAjMRkOzPZCEyjDbJ3V49S9Oq4pun+z9d1bx7naxxEyBAgAABAvMXkOzPZI3yVL+S/SS924V/T38fe805Dol9x2gjQIAAgVkKGBQBAjMVkOzPZGHar+8k2Z/JsCYdRjvv/PAz6cVdjAABAgQIECCwQIHLJPsLhHzKlNrEdnu1/H995yGrSvg92X9IyT4CBAgQIECAwGECkv3DnEY9SmL7De+2+foSl29cll4zPwIECBAgQGAcAcn+OK4H95qENlEntMluta2prCf7mXP7Nx7ZFgQIECCwCgGTJEDgjAKS/TNintLVdfMfkWoT3VP6Wso55XD98tUmsZR5mQcBAgQuIZD76DDyMKViuG/f9iXG7ZoECJxHoP9k/zwOepmRwNr/dmNGS2EoBAhcWCCJd4aQMpF6kvTUP/7k003qKRNV//Z33t9kO1Ft17sHS6lXXDcPU653+4ZRx6WPRPpMVHvKjEUQIDB/Acn+hdfoow+/ezuC693NNzfVtd9E82Q/EZi1W8RAHCfgaAJTCOR+Xdep+rCs+1fK7EuZqHrK3PNTpj2RepLqlNmuuH6TkOf4fG5k+ze//Pkm9Twgaev5DzJmO5F92U6Z7WGkfV/UcTm3Im3tnDPOjOfZD39UzUoCBGYoINm/8KJUUlvDuN4l/PlnOHMTrZt87VtTWS7xSKxp7uZKgMDpAu39IvVEekvZRu6vtZ16RZLXqqfMMe39OPvTVmWOSf8pr28S8lc3T9uvd/fyiuxPJDFPpJ7IfS6Jdsq0Vz3JddqynQQ7ZUW2a1/1ke1hPdvnjlynHUfGme333n1nE6NzX+9M/emGwOoFJPszeAlsr57tHUWS/kRuovkgSew9cIGN+eBb4LRMiQCBBwQqOW7L3PeGkUR7GDlmX1vaE9c3ifjXN1dP/abS/JF7TmJ79XyTSP11fLBJgp22ROpJepPopkxblVWvY6qs9hxXkbZcPtttmXpPUePvaczGSmBtApL9dsUvVM9N/wff/9sHr56kP5HEPx9o+fB68ITOd+YDJJFpLH2umaMg0KPAdfP0eljP+7Yi96xDoo6/fpOYZ/t6d43YJPFOmUgSnftmRW2nTBKeso06LmXuKykTqSfaerZzjZSJqqcUdwWyNvlMShnvu3ttESAwFwHJ/kxW4sVPfrzJh9R295Q/8dCwcmOtxD832nwgJtL+0Hm97su8Er2O37j7FVjyDrLuQQAAEABJREFUyPOe2he5l1Tcl6DnvpNo99c5128S9dZu++ZpeZVJDB+K4XHZTuKdMpG+s12RbTGNwPXuh6+sddY+Za1j1mKaEbgKAQLHCkj2jxUb+fh8kCUq8T/kBprEP5Gbbz6AE7kJJ3JjTow87FG6j8MoHeuUQOcCeU8PI+/3NnI/2Be5PyTafe15bb+5/1Tk/ZhIcpf70zDSnsgxw6g+quycf7XDr9dJALLGWe+sabZXEqZJoEsByf6Ml61upvlQ3e6e+B9zU03yn6gP9Hy4V1RblXUDT9l+0IemtlOfOtr5ZmxTX9/1CDxFYPjeqe2UeT23kbZ6P1aZ/fWeHZY5JvvbSB8VGXfePxXbN0/Wk5zlfjKMtO+LOi9l9ZW+xXoE8hqr11tmnddJvR6yLQgQmL+AZH+sNTpzv7m55iabD+ntLvFPnHqJSgiqzA8FFbmpVyTBaOvZTqStyvaDIPUvfvaL23+JItt1jZQZ77Bs21IfRhKMtNV5qQsCDwnUa6Ut23rOzXYbaWtfr6knckzKROp57Q/r2U57vSdSr6h92U79+uXXt++P65evbv7ZxFz7etee13pi+yYxz3fU855P5H0/jLTfF9VHlek3kWsJAg8JXO9el9lfr9l8NuR1lNdjyuwTBAj0JSDZ72u9bkabG26iPvy3b5L/qT7M68MgZT4Iqkz9i3/+l10y8+LmP+iS7XxgVAyToWwnsj9lYlhP3zeT3v3x13/zdzf95pgkTikTqSfaerbbSD+Jaku9jV33N/+13rYt9bQvKTKniuG8qr3K7K96lfGresr7ttOeqGNSTwy3s2aJ7Etkf7YT2U6krcq8RlJPmfYclzJtbaSt3Ze5ZP/1LqlOmUhbtl/H68Q79bQnktxUWfXtm0Q87VWvMu/HNvkebmdfjk1Zkfds2tpI2zByPUFgTIHrl6//ydC8bxJ5DeZ1mddx6okxr69vAgTGE5Dsj2c7Wc+5ISeSQOTGnLJi2/wgkJt1YjiwtFXUvtoelumv2qqesuIH3//e7mnlB5ts57hhmbZcI2VFbafMB07KRFvP9n//9n9uE/L8IJH9idQTbT3bbeTDK1FtqbeR5LHdrnrazxXV52Plua63r5/22sP97b7Usz9lG/G7bzsJdPanzFq8jq9v1yxrWPtST+Q1sN0l0JVMpy3bef2mLfW0pZ5j0562lNlOvcrUE7Uv74Xsq+3sqxi25bhE9rdl6sN4PZ4Pbl7nqSdyTEpBoCeBvEfznqz3et6/25vPjOe7e/jznqbS41iNmcBkApL9yainu1ASj4rtLpFKJLmpSBLURrWnrPbU90XbV9VTtpHzsr2vTNswcs20payo7ZR/+f5f3OClzHaOSbm9+VB69ubfwH62+3B6O75xeL2vth8qby42wh/5YD0kHrv0Q2N/aF957Svjmah9qbcR80S1pT6M7Etbyort7vV3Xz37EjXmth6DtFfZ1qutLVMXBAgcJpD7UP3QngQ/Z9V7t96HaRMECCxDQLLfwzqucIxtcvetb/3pjUDKtj0fSom0pdwXbaKZ/bX9UJkPvWPiob7afcf0mWPr3NTbqPZjy8z/vohhovan3sbNAuz+qLZd1f8JEOhIIAl++xQ/23k/b3cPTXJ/yVSynVIQILAsAcn+stZzkbOpD6B8OCXmNsmM75A4dtzV57HnOX75AmZI4FCB3DOHT/Fzb6mHBdvd374d2pfjCBDoU0Cy3+e6rWrU+b52Tfj65ddVVRIgQIDAQOC6+UXb+i5+2nJYm+SnnjaxCAGTIPCggGT/QR475yCQD6VExlLfL01dECBAgMDm5pfg8/S+kvvcJyvBj0/un/UkP/W0CQIE1iMg2V/PWr+eaad/tn/V3H6IdTodwyZAgMCTBHIfHH4Hf9hhEntJ/lDFNoH1CUj217fm3c84H3DdT8IECMxEwDD6EUiCnyf4FXmCPxx9Jfj5pdsk+tkeHmObAIF1CUj217Xe3c42H1iJTCAfeCkFAQIEliyQe10iyX19RSfbieG8c39Mcp9IfbjfNoEDBRy2QAHJ/gIXdalT8lWepa6seREgUAJJ5JPct5G22t+WSeqT3K/hKX4ZpEy0DuoECDwsINl/2MfehwQm3pcPtrqkr/KUhJIAgZ4Fkrgmktw/9vQ+88x9cKkJfhwSub/HIxGTRNVTJtIWD0GAwOMCkv3HjRwxI4F80GU4+UBIKQgQmI+AkRwmkPtXEtY20rbv7NzzEktI8GuOKe9L6GOS30XIMYl9JtoIEDhOQLJ/nJejCRAgQIDASQJtgptENrGvo0ruk+BXpG3fsXNpy1wq2nnmCXwS+GF5aEKfeSe2V882ifJIOZe5G8e9AnbMRECyP5OFMIzHBfIBkg+Tx490BAECBOYjkHtXkt1KcIcjq2Q2CWz7/fu0D4+dw3buw5lTkvhE5payouaZ4zLeKlNvI/OrGCbycUjEJLG9er5L9p9v6viUbV/qBAjcLyDZv9/GnikFDrhW+4Gx3T3lOeAUhxAgQODiAkl+h4NIspokthLa7S6ZTdvwuEtt536bGCb1ldhnTtmfeGyMmVdiu7tvZ86Jmnfqie2b+ee4xGN92k+AwOECkv3DrRx5YYF8GGQI+SCoerYFAQLLE1jKjIbJ8A++/73dE+pnmyS4uZede551vZSJJOtVpv7sh/+0SZmn8FWmniS+jbQlTknqM7ck8xXZTuS+nTknzj1v/REgcL+AZP9+G3tmJpAPiHx45ENjZkMzHAIECOwVyH3rvXffud335Ve/2iXbLzaVWCehbiMJeKLaUk/Udlumj2ynrKjtlIkk61Wm/uVXv765/usfAF5sUiZuB3hgJfNK5H6cqHtz6mk/sBuHEThUwHFPEJDsPwHPqQQIECBA4DGB/3r1HzdP8/cdl0S7jSTkiWpLPVHbbZn+sp1yzEjyvr3nKzjZlxjz+vomQOBpApL9p/k5e44CxkSAAIGZCWyvnm/q6fd2lziPkSBXn23Z1kOSv2VIW0XG0kaezFdkvIlsb3fjr3PSjyBAoB8ByX4/a2WkBAgQIHCCwJxOScKcxDkJdBLpYaS9Ivvaem2nTGRfyorabsu2nuPytwxpq8hY2sj4KubkZiwECJwuINk/3c6ZBAgQIEDgrAKVaKdMxykTqSfuq2efIEDgIIHVHSTZX92SmzABAgQIECBAgMBaBCT7a1lp8zxNwFkECBAgQIAAgY4FJPsdL56hEyBAgMC0Aq5GgACB3gQk+72tmPESIECAAAECBAjMQaCLMUj2u1gmgyRAgAABAgQIECBwvIBk/3gzZxA4TcBZBAgQIECAAIGJBST7E4O7HAECBAgQiIAgQIDAFAKS/SmUXYMAAQIECBAgQIDA/QKj7ZHsj0arYwIECBAgQIAAAQKXFZDsX9bf1QmcJuAsAgQIECBAgMABApL9A5AcQoAAAQIE5ixgbAQIELhPQLJ/n4x2AgQIECBAgAABAv0J3BmxZP8Ohw0CBAgQIECAAAECyxGQ7C9nLc2EwGkCziJAgAABAgQWKyDZX+zSmhgBAgQIEDhewBkECCxLQLK/rPU0GwIECBAgQIAAAQK3Ak9M9m/7USFAgAABAgQIECBAYGYCkv2ZLYjhEOhawOAJECBAgACBWQlI9me1HAZDgAABAgSWI2AmBAhcXkCyf/k1MAICBAgQIECAAAECowjMKNkfZX46JUCAAAECBAgQILBaAcn+apfexAnMXMDwCBAgQIAAgScLSPafTKgDAgQIECBAYGwB/RMgcJqAZP80N2cRIECAAAECBAgQmL3AQpP92bsbIAECBAgQIECAAIHRBST7oxO7AAECFxcwAAIECBAgsFIByf5KF960CRAgQIDAWgXMm8CaBCT7a1ptcyVAgAABAgQIEFiVgGT/0eV2AAECBAgQIECAAIE+BST7fa6bURMgcCkB1yVAgAABAh0JSPY7WixDJUCAAAECBOYlYDQE5i4g2Z/7ChkfAQIECBAgQIAAgRMFJPsnwp12mrMIECBAgAABAgQITCcg2Z/O2pUIECBwV8AWAQIECBAYWUCyPzKw7gkQIECAAAEChwg4hsAYApL9MVT1SYAAAQIECBAgQGAGApL9GSzCaUNwFgECBAgQIECAAIGHBST7D/vYS4AAgT4EjJIAAQIECOwRkOzvQdFEgAABAgQIEOhZwNgJlIBkvySUBAgQIECAAAECBBYmINlf2IKeNh1nESBAgAABAgQILFFAsr/EVTUnAgQIPEXAuQQIECCwGAHJ/mKW0kQIECBAgAABAucX0GPfApL9vtfP6AkQIECAAAECBAjcKyDZv5fGjtMEnEWAAAECBAgQIDAXAcn+XFbCOAgQILBEAXMiQIAAgYsKSPYvyu/iBAgQIECAAIH1CJjp9AKS/enNXZEAAQIECBAgQIDAJAKS/UmYXeQ0AWcRIECAAAECBAg8RUCy/xQ95xIgQIDAdAKuRIAAAQJHC0j2jyZzAgECBAgQIECAwKUFXP8wAcn+YU6OIkCAAAECBAgQINCdgGS/uyUz4NMEnEWAAAECBAgQWJ+AZH99a27GBAgQIECAAAECKxGQ7K9koU2TAAECBAgQIEBgv8CSWyX7S15dcyNAgAABAgQIEFi1gGR/1ctv8qcJOIsAAQIECBAg0IeAZL+PdTJKAgQIEJirgHERIEBgxgKS/RkvjqERIECAAAECBAj0JTC30Ur257YixkOAAAECBAgQIEDgTAKS/TNB6obAaQLOIkCAAAECBAiMJyDZH89WzwQIECBA4DgBRxMgQODMApL9M4PqjgABAgQIECBAgMA5BM7Rh2T/HIr6IECAAAECBAgQIDBDAcn+DBfFkAicJuAsAgQIECBAgMBdAcn+XQ9bBAgQIEBgGQJmQYAAgZ2AZH+H4P8ECBAgQIAAAQIElihQyf4S52ZOBAgQIECAAAECBFYtINlf9fKbPIH7BLQTIECAAAECSxCQ7C9hFc2BAAECBAiMKaBvAgS6FZDsd7t0Bk6AAAECBAgQIEDgYYExkv2Hr2gvAQIECBAgQIAAAQKTCEj2J2F2EQJrFjB3AgQIECBA4FICkv1LybsuAQIECBBYo4A5EyAwqYBkf1JuFyNAgAABAgQIECAwncDck/3pJFyJAAECBAgQIECAwMIEJPsLW1DTIbBsAbMjQIAAAQIEjhGQ7B+j5VgCBAgQIEBgPgJGQoDAowKS/UeJHECAAAECBAgQIECgT4E1Jft9rpBREyBAgAABAgQIEDhRQLJ/IpzTCBDoXcD4CRAgQIDA8gUk+8tfYzMkQIAAAQIEHhOwn8BCBST7C11Y0yJAgAABAgQIECAg2T/tNeAsAgQIECBAgAABArMXkOzPfokMkACB+QsYIQECBAgQmKeAZH+e62JUBAgQIECAQK8Cxk1gRgKS/RkthqEQIECAAAECBAgQOKeAZP+cmqf15SwCBAgQIECAAAECowhI9kdh1SkBAgROFXAeAQIECBA4n9thTU8AAADySURBVIBk/3yWeiJAgAABAgQInFdAbwSeKCDZfyKg0wkQIECAAAECBAjMVUCyP9eVOW1cziJAgAABAgQIECBwKyDZv6VQIUCAwNIEzIcAAQIE1i4g2V/7K8D8CRAgQIAAgXUImOUqBST7q1x2kyZAgAABAgQIEFiDgGR/Dat82hydRYAAAQIECBAg0LmAZL/zBTR8AgQITCPgKgQIECDQo4Bkv8dVM2YCBAgQIECAwCUFXLsbAcl+N0tloAQIECBAgAABAgSOE5DsH+fl6NMEnEWAAAECBAgQIHABAcn+BdBdkgABAusWMHsCBAgQmErg/wEAAP//r2txzwAAAAZJREFUAwA8twFx8pe0CQAAAABJRU5ErkJggg==', '2026-10-09 12:29:03.635', '0.0.0.0', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', '2026-10-09 12:29:03.637');

-- --------------------------------------------------------

--
-- Table structure for table `signature_requests`
--

CREATE TABLE `signature_requests` (
  `id` int(11) NOT NULL,
  `draft_id` int(11) NOT NULL,
  `token` varchar(191) NOT NULL,
  `recipient_email` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'pending',
  `expires_at` datetime(3) NOT NULL,
  `completed_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `signature_requests`
--

INSERT INTO `signature_requests` (`id`, `draft_id`, `token`, `recipient_email`, `status`, `expires_at`, `completed_at`, `created_at`, `updated_at`) VALUES
(3, 17, '3ce2d9c09647a266dacd897eb95bd00317e8c09321b0851ef08cc880e05a8033', 'lead@example.com', 'completed', '2026-08-10 08:54:49.960', '2026-08-03 08:55:12.049', '2026-08-03 08:54:49.961', '2026-08-03 08:55:12.050'),
(4, 20, '3c9006c92ea25102ed5ae96ad4002913584cc5f0445b04c04834620c486a3973', 'client@vktori.com', 'pending', '2026-08-12 11:11:56.746', NULL, '2026-08-05 11:11:56.747', '2026-08-05 11:11:56.747'),
(5, 25, '4706adb11c8f8411b9318349fb2b07b30c1e1e11934c405b2112b2ff783cc68d', 'la.y.ob.u.xog88@gmail.com', 'completed', '2026-10-16 12:28:50.825', '2026-10-09 12:29:03.640', '2026-10-09 12:28:50.827', '2026-10-09 12:29:03.642');

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` int(11) NOT NULL,
  `platform` enum('LinkedIn','Instagram','Facebook','YouTube') NOT NULL,
  `url` varchar(191) DEFAULT NULL,
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `platform`, `url`, `updated_at`) VALUES
(1, 'LinkedIn', '', '2026-06-24 10:31:48.025'),
(2, 'Instagram', '', '2026-06-24 10:31:48.025'),
(3, 'Facebook', '', '2026-06-24 10:31:48.025'),
(4, 'YouTube', '', '2026-06-24 10:31:48.025');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `priority` varchar(191) NOT NULL DEFAULT 'medium',
  `status` varchar(191) NOT NULL DEFAULT 'open',
  `task_type` varchar(191) DEFAULT 'general',
  `assigned_user_id` int(11) DEFAULT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `due_date` datetime(3) DEFAULT NULL,
  `completed_at` datetime(3) DEFAULT NULL,
  `reminder_date` datetime(3) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `reminder_sent` tinyint(1) NOT NULL DEFAULT 0,
  `activity_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `team_chat_messages`
--

CREATE TABLE `team_chat_messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `channel` varchar(100) NOT NULL DEFAULT 'general',
  `message` text NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `team_chat_messages`
--

INSERT INTO `team_chat_messages` (`id`, `user_id`, `channel`, `message`, `is_deleted`, `created_at`, `updated_at`) VALUES
(1, 1, 'case-updates', 'fgfh', 0, '2026-08-03 09:18:08.377', '2026-08-03 09:18:08.377'),
(2, 1, 'urgent', '....', 0, '2026-08-03 09:18:14.555', '2026-08-03 09:18:14.555'),
(3, 1, 'general', '1232', 0, '2026-08-03 09:18:19.258', '2026-08-03 09:18:19.258'),
(4, 9, 'general', '232', 0, '2026-08-03 09:18:56.819', '2026-08-03 09:18:56.819'),
(5, 9, 'case-updates', '323', 0, '2026-08-03 09:18:59.778', '2026-08-03 09:18:59.778'),
(6, 9, 'urgent', '.....', 0, '2026-08-03 09:19:03.260', '2026-08-03 09:19:03.260'),
(7, 1, 'general', '00', 0, '2026-08-06 05:24:16.852', '2026-08-06 05:24:16.852');

-- --------------------------------------------------------

--
-- Table structure for table `templates`
--

CREATE TABLE `templates` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `content` longtext DEFAULT NULL,
  `category` varchar(191) DEFAULT 'court_form',
  `practice_area` varchar(191) DEFAULT NULL,
  `matter_type` varchar(191) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `templates`
--

INSERT INTO `templates` (`id`, `title`, `content`, `category`, `practice_area`, `matter_type`, `created_by_user_id`, `created_at`, `updated_at`, `description`, `is_active`) VALUES
(1, 'qwerty', 'qwerty\nasvdfg', 'agreement', 'Family Law', 'Family Law', 1, '2026-07-06 09:38:21.646', '2026-07-06 09:38:21.646', NULL, 1),
(2, '4edrftgyhuygtiyjgtbvtrvdcrtfgvctrfvcrt', 'hngbghn', 'court_form', NULL, NULL, 1, '2026-07-06 09:51:17.006', '2026-07-06 09:51:17.006', NULL, 1),
(3, 'CONTRACT ', 'A contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.\n\n\n\nA contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.', 'contract', NULL, NULL, 1, '2026-07-06 11:19:45.247', '2026-07-06 11:19:45.247', NULL, 1),
(4, 'testing', 'A content template is a standardized blueprint for web pages, articles, or documents. It acts as a paragraph-level guide for writers and designers, detailing required headings, word counts, and formatting. By streamlining content creation, it ensures brand consistency and efficiency across your digital platforms.Why use a content template?Efficiency: Eliminates the guesswork of starting from a blank slate.Consistency: Ensures every published page follows the same structural and stylistic rules.SEO & UX: Provides clear guidelines for meta descriptions, image placement, and content hierarchy.Standard Blog & Article Template StructureWhen drafting a blog post, a standard template organizes information into these core building blocks:Working Title: A placeholder for the main headline.Target Keywords: Specific SEO phrases to include in the copy.Introduction ($50$ - $100$ words): The hook and thesis statement.', 'agreement', 'Family Law', 'Family Law', 1, '2026-07-09 07:25:06.842', '2026-07-09 07:25:06.842', NULL, 1),
(6, 'hj', '# Implementation Plan - Reusable Legal Document Templates (Strict Scope)\n\nThis plan details how we will enhance the existing template and draft functionality without introducing new tables, new sidebars, or redesigning the UI.\n\n## Proposed Changes\n\n### [legel-backend]\n\n#### [MODIFY] [schema.prisma](file:///i:/legal%20case%20sonu/legel-backend/prisma/schema.prisma)\n1. Add `description` (`String? @db.Text`) and `is_active` (`Boolean @default(true)`) fields to the existing `Template` model.\n\n#### [MODIFY] [drafts.service.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/drafts/drafts.service.js)\n1. Add a helper function `resolveTemplateVariables(content, draft, matter, company)` to dynamically replace variables during PDF generation:\n   - `{{FirmName}}` -> `company.company_name`\n   - `{{AttorneyName}}` -> `matter.assigned_lawyer?.full_name`\n   - `{{MatterNumber}}` -> `matter.matter_number`\n   - `{{MatterTitle}}` -> `matter.title`\n   - `{{PartyName}}`, `{{RecipientName}}` -> `matter.client?.full_name`\n   - `{{RecipientAddress}}` -> Full multiline address of client\n   - `{{TodayDate}}` -> Today\'s formatted date\n   - `{{CaseNumber}}` -> `matter.case_number` or `matter.matter_number`\n   - `{{CourtName}}` -> `matter.court_name`\n2. Integrate this helper in both PDF generation template branches (letterhead and burgundy wave) so variables are resolved only when generating the PDF.\n\n#### [MODIFY] [templates.service.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.service.js)\n1. Update `getAll` to filter out templates where `is_active` is `false` when queried by non-admin users (or retrieve all and filter as appropriate).\n2. Support `description` and `is_active` fields in `create` and `update` methods.\n3. Add `duplicate(id, user)` method to clone a template:\n   - Sets title to `[Original Title] (Copy)`.\n   - Copies description, category, content, practice area, matter type, and status.\n\n#### [MODIFY] [templates.controller.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.controller.js)\n1. Implement `duplicate` controller.\n\n#### [MODIFY] [templates.routes.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.routes.js)\n1. Add `POST /templates/:id/duplicate` endpoint.\n\n---\n\n### [frontend]\n\n#### [MODIFY] [api.js](file:///i:/legal%20case%20sonu/frontend/src/services/api.js)\n1. Add template duplicate endpoint:\n   `duplicate: (id) => request(\\`/templates/\\${id}/duplicate\\`, { method: \'POST\', body: {} })`\n\n#### [MODIFY] [App.jsx](file:///i:/legal%20case%20sonu/frontend/src/App.jsx)\n1. **Create Draft Workflow**: Update the \"Create New Draft\" modal to let the user select a template from a dropdown (if starting from a template), copy the content verbatim, and save.\n2. **Template Creation Modal (`add-template`)**: Add inputs for `description` and `is_active` status.\n3. **Template Editing Modal (`edit-template`)**: Implement new modal with same fields for updating existing templates.\n4. **API Submit Hooks**: Support `edit-template` and `duplicate` in modal state machine.\n\n#### [MODIFY] [AdminPages.jsx](file:///i:/legal%20case%20sonu/frontend/src/pages/AdminPages.jsx)\n1. **`TemplateLibrary`**: Enhance the modal lists to:\n   - Display each template\'s `description`.\n   - Provide **Edit**, **Duplicate**, and **Delete** actions next to each template item.\n   - Refilter dynamically on status, search, and category.\n\n---\n\n## Verification Plan\n\n1. Execute prisma schema update: `npx prisma db push`.\n2. Verify creating a blank draft works.\n3. Verify creating a draft from a template copies content with variables (`{{FirmName}}`, etc.) intact in the editor.\n4. Export the draft as PDF and verify placeholders resolve correctly.\n5. Verify template duplicate and search functionality.\n', 'letter', NULL, NULL, 1, '2026-07-09 08:51:17.698', '2026-07-09 08:51:17.698', 'kjh', 1),
(7, 'notice', 'proceed \nor command se work mt krna files me krna taki me reject undo kru to code vaps vesa hi ho jaye\nand do not toouch anything else\n', 'notice', NULL, NULL, 1, '2026-07-09 09:03:34.619', '2026-07-09 09:03:34.619', 'alp ghj', 1),
(8, 'rt', 'Ye prompt use karo. Ye **strictly sirf Letter Preview ko polish karega**. Kisi aur module ko touch nahi karega.\n\n\n---\n\n# Deliverable\n\nRefine only the **Letter Preview layout** to a polished, professional legal document standard.\n\nThe implementation must remain isolated, minimal, production-safe, ', 'contract', NULL, NULL, 1, '2026-07-09 09:44:09.310', '2026-07-09 09:44:09.310', 'ytr', 1);

-- --------------------------------------------------------

--
-- Table structure for table `time_entries`
--

CREATE TABLE `time_entries` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `start_time` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `end_time` datetime(3) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `is_running` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `time_entries`
--

INSERT INTO `time_entries` (`id`, `matter_id`, `user_id`, `start_time`, `end_time`, `duration_minutes`, `is_running`, `created_at`) VALUES
(85, 20, 1, '2026-07-11 07:25:38.720', '2026-07-11 07:26:33.197', 6, 0, '2026-07-11 07:25:38.721'),
(86, 20, 1, '2026-07-11 09:27:39.968', '2026-07-11 09:31:38.892', 6, 0, '2026-07-11 09:27:39.969'),
(88, 8, 1, '2026-01-12 18:30:00.000', NULL, 60, 0, '2026-07-11 09:40:57.588'),
(89, 8, 1, '2026-01-12 18:30:00.000', NULL, 6, 0, '2026-07-11 09:40:57.595'),
(91, 11, 1, '2026-01-22 18:30:00.000', NULL, 60, 0, '2026-07-11 09:40:57.605'),
(92, 11, 1, '2026-02-01 18:30:00.000', NULL, 176, 0, '2026-07-11 09:40:57.609'),
(93, 17, 1, '2026-02-06 18:30:00.000', NULL, 72, 0, '2026-07-11 09:40:57.614'),
(94, 17, 1, '2026-02-08 18:30:00.000', NULL, 138, 0, '2026-07-11 09:40:57.621'),
(95, 17, 1, '2026-02-10 18:30:00.000', NULL, 108, 0, '2026-07-11 09:40:57.625'),
(96, 17, 1, '2026-02-10 18:30:00.000', NULL, 42, 0, '2026-07-11 09:40:57.630'),
(97, 17, 1, '2026-02-10 18:30:00.000', NULL, 120, 0, '2026-07-11 09:40:57.635'),
(101, 20, 1, '2026-07-11 10:00:41.020', '2026-07-11 10:00:42.665', 6, 0, '2026-07-11 10:00:41.021'),
(108, 20, 1, '2026-07-17 20:29:38.803', '2026-07-17 20:29:55.653', 6, 0, '2026-07-17 20:29:38.804'),
(109, 8, 1, '2026-07-17 21:15:08.031', '2026-07-17 21:23:43.649', 12, 0, '2026-07-17 21:15:08.032'),
(119, 15, 1, '2026-07-23 22:04:39.853', '2026-07-23 22:05:15.246', 6, 0, '2026-07-23 22:04:39.853'),
(121, 20, 1, '2026-07-24 05:56:00.271', '2026-07-24 05:56:24.093', 6, 0, '2026-07-24 05:56:00.272'),
(122, 22, 1, '2026-07-24 06:01:21.546', '2026-07-24 06:02:32.035', 6, 0, '2026-07-24 06:01:21.547'),
(123, 20, 1, '2026-07-24 06:02:55.451', '2026-07-24 06:05:21.038', 6, 0, '2026-07-24 06:02:55.453'),
(124, 20, 1, '2026-07-24 06:10:47.705', '2026-07-24 06:11:04.756', 6, 0, '2026-07-24 06:10:47.706'),
(125, 22, 1, '2026-07-24 06:31:20.221', '2026-07-24 06:31:29.210', 6, 0, '2026-07-24 06:31:20.222'),
(126, 22, 1, '2026-07-24 07:02:42.817', '2026-07-24 07:03:07.965', 6, 0, '2026-07-24 07:02:42.818'),
(127, 22, 1, '2026-07-24 07:39:42.859', '2026-07-24 07:39:54.999', 6, 0, '2026-07-24 07:39:42.860'),
(129, 22, 1, '2026-07-24 07:58:42.642', '2026-07-24 07:58:46.880', 6, 0, '2026-07-24 07:58:42.643'),
(169, 85, 1, '2026-07-31 10:08:39.369', '2026-07-31 10:08:49.408', 6, 0, '2026-07-31 10:08:39.369'),
(170, 86, 1, '2026-07-31 10:16:37.953', '2026-07-31 10:17:20.007', 6, 0, '2026-07-31 10:16:37.954'),
(171, 86, 1, '2026-07-31 10:17:23.033', '2026-07-31 12:16:47.477', 120, 0, '2026-07-31 10:17:23.035'),
(172, 86, 9, '2026-07-31 11:50:22.695', '2026-07-31 11:50:32.490', 6, 0, '2026-07-31 11:50:22.695'),
(173, 86, 9, '2026-07-31 11:50:34.099', '2026-07-31 11:59:43.448', 12, 0, '2026-07-31 11:50:34.100'),
(174, 86, 9, '2026-07-31 12:02:05.341', '2026-07-31 12:10:51.684', 12, 0, '2026-07-31 12:02:05.342'),
(175, 86, 9, '2026-07-31 12:10:51.753', '2026-07-31 12:12:52.994', 6, 0, '2026-07-31 12:10:51.754'),
(176, 86, 9, '2026-07-31 12:12:57.477', '2026-07-31 12:14:00.406', 6, 0, '2026-07-31 12:12:57.478'),
(177, 86, 9, '2026-07-31 12:14:00.761', '2026-07-31 12:15:08.369', 6, 0, '2026-07-31 12:14:00.762'),
(188, 90, 1, '2026-08-01 19:52:55.057', '2026-08-01 19:53:20.928', 6, 0, '2026-08-01 19:52:55.058'),
(189, 90, 1, '2026-08-01 19:52:55.071', '2026-08-01 19:53:18.680', 6, 0, '2026-08-01 19:52:55.072'),
(204, 90, 1, '2026-08-02 06:32:20.585', '2026-08-02 06:32:34.002', 6, 0, '2026-08-02 06:32:20.586'),
(207, 22, 1, '2026-08-03 06:48:19.488', '2026-08-03 06:48:23.689', 6, 0, '2026-08-03 06:48:19.489'),
(208, 22, 1, '2026-08-03 06:48:19.490', '2026-08-03 06:48:25.260', 6, 0, '2026-08-03 06:48:19.491'),
(209, 8, 1, '2026-08-03 06:48:25.273', '2026-08-03 06:48:55.001', 6, 0, '2026-08-03 06:48:25.273'),
(210, 8, 1, '2026-08-03 06:48:25.283', '2026-08-03 06:48:40.879', 6, 0, '2026-08-03 06:48:25.283'),
(211, 88, 1, '2026-08-03 06:48:55.019', '2026-08-03 06:48:59.913', 6, 0, '2026-08-03 06:48:55.020'),
(212, 88, 1, '2026-08-03 06:49:01.281', '2026-08-03 06:49:28.550', 6, 0, '2026-08-03 06:49:01.282'),
(216, 88, 1, '2026-08-03 08:54:37.220', '2026-08-03 08:58:46.514', 6, 0, '2026-08-03 08:54:37.221'),
(217, 88, 1, '2026-08-03 08:54:37.222', '2026-08-03 08:55:21.573', 6, 0, '2026-08-03 08:54:37.223'),
(218, 88, 1, '2026-08-03 08:58:47.176', '2026-08-03 08:59:39.407', 6, 0, '2026-08-03 08:58:47.177'),
(219, 88, 1, '2026-08-03 09:27:15.428', '2026-08-03 09:30:38.468', 6, 0, '2026-08-03 09:27:15.430'),
(220, 88, 1, '2026-08-03 09:27:15.429', '2026-08-05 05:06:15.025', 2622, 0, '2026-08-03 09:27:15.431'),
(221, 90, 1, '2026-08-05 05:10:51.020', '2026-08-05 05:11:30.013', 6, 0, '2026-08-05 05:10:51.030'),
(222, 90, 1, '2026-08-05 05:17:09.787', '2026-08-05 05:26:05.817', 12, 0, '2026-08-05 05:17:09.789'),
(223, 90, 1, '2026-08-05 05:26:10.000', '2026-08-05 05:32:05.166', 6, 0, '2026-08-05 05:26:10.002'),
(224, 90, 1, '2026-08-05 05:26:10.003', '2026-08-05 05:26:16.881', 6, 0, '2026-08-05 05:26:10.005'),
(225, 94, 1, '2026-08-05 05:34:57.269', '2026-08-05 05:52:57.216', 18, 0, '2026-08-05 05:34:57.270'),
(226, 94, 1, '2026-08-05 05:34:57.272', '2026-08-05 05:40:07.268', 6, 0, '2026-08-05 05:34:57.273'),
(227, 94, 1, '2026-08-05 05:52:57.557', '2026-08-05 05:52:58.400', 6, 0, '2026-08-05 05:52:57.573'),
(228, 94, 1, '2026-08-05 05:52:58.710', '2026-08-05 05:52:59.786', 6, 0, '2026-08-05 05:52:58.727'),
(229, 94, 1, '2026-08-05 05:53:00.081', '2026-08-05 05:55:57.283', 6, 0, '2026-08-05 05:53:00.097'),
(230, 94, 1, '2026-08-05 05:55:57.315', '2026-08-05 05:56:32.260', 6, 0, '2026-08-05 05:55:57.320'),
(231, 94, 1, '2026-08-05 05:56:32.267', '2026-08-05 05:59:37.997', 6, 0, '2026-08-05 05:56:32.272'),
(232, 94, 1, '2026-08-05 06:03:09.130', '2026-08-05 06:03:13.794', 6, 0, '2026-08-05 06:03:09.131'),
(233, 86, 1, '2026-08-05 06:03:15.509', '2026-08-05 06:07:55.248', 6, 0, '2026-08-05 06:03:15.511'),
(234, 86, 1, '2026-08-05 06:07:55.258', '2026-08-05 06:10:34.936', 6, 0, '2026-08-05 06:07:55.262'),
(235, 86, 1, '2026-08-05 06:10:35.275', '2026-08-05 06:11:16.039', 6, 0, '2026-08-05 06:10:35.277'),
(236, 94, 1, '2026-08-05 06:11:16.848', '2026-08-05 06:25:12.256', 18, 0, '2026-08-05 06:11:16.849'),
(237, 94, 1, '2026-08-05 06:11:16.850', '2026-08-05 06:22:09.242', 12, 0, '2026-08-05 06:11:16.851'),
(238, 94, 1, '2026-08-05 06:25:12.280', '2026-08-05 06:28:48.234', 6, 0, '2026-08-05 06:25:12.281'),
(239, 94, 1, '2026-08-05 06:29:00.251', '2026-08-05 06:30:31.801', 6, 0, '2026-08-05 06:29:00.253'),
(240, 94, 1, '2026-08-05 06:37:27.227', '2026-08-05 06:39:21.257', 6, 0, '2026-08-05 06:37:27.228'),
(241, 94, 1, '2026-08-05 06:39:21.266', '2026-08-05 06:40:26.675', 6, 0, '2026-08-05 06:39:21.267'),
(242, 94, 1, '2026-08-05 06:40:27.012', '2026-08-05 06:43:44.266', 6, 0, '2026-08-05 06:40:27.014'),
(243, 88, 1, '2026-08-05 07:31:49.775', '2026-08-05 07:33:15.901', 6, 0, '2026-08-05 07:31:49.776'),
(244, 88, 1, '2026-08-05 07:31:49.777', '2026-08-05 07:34:03.734', 6, 0, '2026-08-05 07:31:49.779'),
(245, 94, 1, '2026-08-05 07:34:03.738', '2026-08-05 08:44:42.673', 72, 0, '2026-08-05 07:34:03.740'),
(246, 94, 1, '2026-08-05 07:34:03.757', '2026-08-05 08:44:52.705', 72, 0, '2026-08-05 07:34:03.759'),
(247, 94, 1, '2026-08-05 08:44:52.723', '2026-08-05 08:45:01.500', 6, 0, '2026-08-05 08:44:52.724'),
(250, 94, 1, '2026-08-05 09:01:04.225', '2026-08-05 09:03:31.668', 6, 0, '2026-08-05 09:01:04.226'),
(251, 94, 1, '2026-08-05 09:03:31.672', '2026-08-05 09:05:03.725', 6, 0, '2026-08-05 09:03:31.674'),
(252, 94, 1, '2026-08-05 09:05:04.040', '2026-08-05 11:11:34.464', 132, 0, '2026-08-05 09:05:04.048'),
(253, 94, 1, '2026-08-05 09:05:04.044', '2026-08-06 05:25:32.753', 1224, 0, '2026-08-05 09:05:04.051'),
(254, 22, 1, '2026-08-05 11:11:34.483', '2026-08-22 20:17:21.608', 25026, 0, '2026-08-05 11:11:34.484'),
(255, 20, 1, '2026-08-22 20:17:21.726', '2026-08-22 20:18:40.366', 6, 0, '2026-08-22 20:17:21.726'),
(256, 20, 1, '2026-08-22 20:19:01.028', '2026-08-22 20:21:18.548', 6, 0, '2026-08-22 20:19:01.029'),
(257, 85, 1, '2026-08-22 20:26:25.970', '2026-08-22 20:26:54.087', 6, 0, '2026-08-22 20:26:25.971'),
(258, 88, 1, '2026-08-24 15:44:43.148', '2026-08-24 15:45:04.141', 6, 0, '2026-08-24 15:44:43.149'),
(259, 90, 1, '2026-08-24 15:49:54.827', '2026-08-24 15:50:46.693', 6, 0, '2026-08-24 15:49:54.828'),
(260, 8, 1, '2026-08-24 15:52:58.947', '2026-08-24 15:54:15.127', 6, 0, '2026-08-24 15:52:58.947'),
(261, 8, 1, '2026-08-24 15:54:17.030', '2026-08-24 15:54:52.956', 6, 0, '2026-08-24 15:54:17.030'),
(262, 90, 1, '2026-08-25 21:50:46.208', '2026-08-25 21:51:47.608', 6, 0, '2026-08-25 21:50:46.208'),
(263, 13, 1, '2026-08-25 22:02:03.117', '2026-08-25 22:12:11.001', 12, 0, '2026-08-25 22:02:03.118'),
(264, 90, 1, '2026-08-25 23:34:49.795', '2026-08-25 23:40:01.182', 6, 0, '2026-08-25 23:34:49.796'),
(265, 14, 1, '2026-08-25 23:40:37.401', '2026-08-25 23:48:05.006', 12, 0, '2026-08-25 23:40:37.402'),
(266, 20, 1, '2026-08-25 23:48:05.214', '2026-08-25 23:49:21.882', 6, 0, '2026-08-25 23:48:05.215'),
(267, 90, 1, '2026-08-25 23:49:29.658', '2026-08-25 23:50:44.632', 6, 0, '2026-08-25 23:49:29.658'),
(268, 13, 1, '2026-08-25 23:51:11.354', '2026-08-25 23:51:47.165', 6, 0, '2026-08-25 23:51:11.354'),
(269, 90, 1, '2026-08-25 23:54:01.913', '2026-08-25 23:54:25.723', 6, 0, '2026-08-25 23:54:01.914'),
(270, 90, 1, '2026-08-25 23:56:58.319', '2026-08-25 23:59:01.232', 6, 0, '2026-08-25 23:56:58.320'),
(271, 94, 1, '2026-08-27 21:28:40.399', '2026-08-27 21:28:46.730', 6, 0, '2026-08-27 21:28:40.400'),
(272, 94, 1, '2026-08-27 21:29:01.065', '2026-08-27 21:29:22.039', 6, 0, '2026-08-27 21:29:01.065'),
(273, 95, 1, '2026-08-27 23:10:17.309', '2026-08-27 23:14:54.440', 6, 0, '2026-08-27 23:10:17.310'),
(274, 95, 1, '2026-08-27 23:15:10.122', '2026-08-27 23:15:16.676', 6, 0, '2026-08-27 23:15:10.123'),
(275, 95, 1, '2026-08-27 23:15:19.857', '2026-08-28 21:16:24.243', 1326, 0, '2026-08-27 23:15:19.857'),
(276, 20, 1, '2026-08-28 21:31:21.881', '2026-10-06 07:47:35.718', 55338, 0, '2026-08-28 21:31:21.882'),
(277, 22, 1, '2026-10-06 07:47:35.740', '2026-10-06 07:48:12.041', 6, 0, '2026-10-06 07:47:35.741'),
(278, 95, 1, '2026-10-06 09:35:33.198', '2026-10-06 13:30:02.449', 234, 0, '2026-10-06 09:35:33.200'),
(279, 15, 1, '2026-10-06 13:30:02.471', '2026-10-06 13:32:20.685', 6, 0, '2026-10-06 13:30:02.474'),
(280, 95, 1, '2026-10-08 05:47:48.370', '2026-10-08 05:47:50.134', 6, 0, '2026-10-08 05:47:48.371'),
(281, 20, 1, '2026-10-08 11:53:57.393', '2026-10-08 11:54:51.992', 6, 0, '2026-10-08 11:53:57.395'),
(282, 94, 9, '2026-10-08 12:23:21.333', '2026-10-08 12:23:35.170', 6, 0, '2026-10-08 12:23:21.335'),
(283, 86, 1, '2026-10-08 13:01:42.849', '2026-10-08 13:02:57.127', 6, 0, '2026-10-08 13:01:42.850'),
(284, 86, 1, '2026-10-08 13:03:09.418', '2026-10-08 13:03:11.858', 6, 0, '2026-10-08 13:03:09.420'),
(285, 86, 1, '2026-10-08 13:03:43.701', '2026-10-08 13:05:14.370', 6, 0, '2026-10-08 13:03:43.702'),
(286, 86, 1, '2026-10-08 13:05:23.644', '2026-10-08 13:05:25.858', 6, 0, '2026-10-08 13:05:23.645'),
(287, 86, 1, '2026-10-08 13:05:29.122', '2026-10-08 13:05:38.547', 6, 0, '2026-10-08 13:05:29.123'),
(288, 96, 1, '2026-10-09 09:45:24.394', '2026-10-09 09:45:28.079', 6, 0, '2026-10-09 09:45:24.395'),
(289, 96, 1, '2026-10-09 11:35:08.035', '2026-10-09 11:44:14.910', 12, 0, '2026-10-09 11:35:08.037'),
(290, 96, 1, '2026-10-09 11:44:20.599', '2026-10-09 11:44:25.752', 6, 0, '2026-10-09 11:44:20.601'),
(291, 96, 1, '2026-10-09 11:44:31.786', '2026-10-09 11:44:34.320', 6, 0, '2026-10-09 11:44:31.788'),
(292, 96, 1, '2026-10-09 12:25:13.068', '2026-10-09 12:29:30.849', 6, 0, '2026-10-09 12:25:13.070'),
(293, 96, 1, '2026-10-09 12:29:43.444', '2026-10-09 12:29:48.119', 6, 0, '2026-10-09 12:29:43.446'),
(294, 96, 1, '2026-10-09 12:30:40.718', '2026-10-09 12:31:41.600', 6, 0, '2026-10-09 12:30:40.719'),
(295, 96, 1, '2026-10-09 12:32:22.420', '2026-10-09 12:37:10.020', 6, 0, '2026-10-09 12:32:22.421'),
(296, 96, 1, '2026-10-09 12:51:08.467', '2026-10-09 12:53:05.555', 6, 0, '2026-10-09 12:51:08.468'),
(297, 96, 1, '2026-10-09 12:53:10.634', '2026-10-09 12:54:31.846', 6, 0, '2026-10-09 12:53:10.635'),
(298, 20, 1, '2026-12-03 19:00:28.747', '2026-12-03 19:03:11.256', 6, 0, '2026-12-03 19:00:28.748'),
(299, 20, 1, '2026-12-03 19:03:25.347', '2026-12-12 01:05:57.457', 11886, 0, '2026-12-03 19:03:25.348'),
(300, 98, 1, '2026-12-12 01:05:57.536', '2026-12-16 04:46:27.241', 5982, 0, '2026-12-12 01:05:57.537'),
(302, 96, 1, '2026-12-16 04:47:47.823', '2026-12-16 04:48:05.289', 6, 0, '2026-12-16 04:47:47.825'),
(303, 96, 1, '2026-12-16 04:48:20.235', '2026-12-16 04:49:36.119', 6, 0, '2026-12-16 04:48:20.237'),
(304, 85, 1, '2026-12-16 04:49:59.677', '2026-12-16 04:50:07.524', 6, 0, '2026-12-16 04:49:59.678'),
(305, 96, 1, '2026-12-16 04:50:18.551', '2026-12-16 04:50:32.784', 6, 0, '2026-12-16 04:50:18.552'),
(306, 8, 1, '2026-12-16 04:51:10.083', '2026-12-16 04:53:10.901', 6, 0, '2026-12-16 04:51:10.084'),
(307, 98, 1, '2026-12-18 09:20:01.156', '2026-12-18 09:20:56.481', 6, 0, '2026-12-18 09:20:01.157'),
(308, 88, 1, '2026-12-18 09:22:08.739', '2026-12-18 09:23:38.335', 6, 0, '2026-12-18 09:22:08.741'),
(309, 96, 1, '2026-12-18 09:23:42.014', '2026-12-18 09:23:51.743', 6, 0, '2026-12-18 09:23:42.016'),
(310, 86, 1, '2026-12-18 09:23:56.535', '2026-12-18 09:27:12.744', 6, 0, '2026-12-18 09:23:56.537');

-- --------------------------------------------------------

--
-- Table structure for table `trust_accounts`
--

CREATE TABLE `trust_accounts` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `trust_transactions`
--

CREATE TABLE `trust_transactions` (
  `id` int(11) NOT NULL,
  `trust_account_id` int(11) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `transaction_type` enum('deposit','applied_to_invoice','refund','adjustment') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reference` varchar(191) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password_hash` varchar(191) NOT NULL,
  `role` enum('admin','lawyer','client') NOT NULL DEFAULT 'client',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `must_reset_password` tinyint(1) NOT NULL DEFAULT 0,
  `last_login_at` datetime(3) DEFAULT NULL,
  `outlook_refresh_token` text DEFAULT NULL,
  `outlook_token` text DEFAULT NULL,
  `outlook_token_expires` datetime(3) DEFAULT NULL,
  `signature` text DEFAULT NULL,
  `email_verified` tinyint(1) NOT NULL DEFAULT 0,
  `invite_send_failed` tinyint(1) NOT NULL DEFAULT 0,
  `invite_sent_at` datetime(3) DEFAULT NULL,
  `invite_token` varchar(191) DEFAULT NULL,
  `invite_token_expires` datetime(3) DEFAULT NULL,
  `magic_link_expires` datetime(3) DEFAULT NULL,
  `magic_link_token` varchar(191) DEFAULT NULL,
  `middle_name` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password_hash`, `role`, `is_active`, `created_at`, `updated_at`, `must_reset_password`, `last_login_at`, `outlook_refresh_token`, `outlook_token`, `outlook_token_expires`, `signature`, `email_verified`, `invite_send_failed`, `invite_sent_at`, `invite_token`, `invite_token_expires`, `magic_link_expires`, `magic_link_token`, `middle_name`) VALUES
(1, 'Victoria Admin', 'admin@vktori.com', '$2b$10$bbs0M.M8oUpm7qT6uKP5/uC2dRckM8uiIBY8uaipRtLLJtaRFHw.u', 'admin', 1, '2026-04-21 12:47:06.172', '2026-12-18 09:18:38.533', 0, '2026-12-18 09:18:38.530', NULL, NULL, NULL, '<img src=\"data:image/png;base64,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\" alt=\"Digital Signature\" draggable=\"true\" style=\"max-height: 50px; vertical-align: middle; display: inline-block; cursor: grab;\" />', 0, 0, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Sarah mitchell', 'client@vktori.com', '$2b$10$deUM39QsT793dHQ6946VeOna6tNmkzmphhLdMbdRXNTkQfPuHoB7a', 'client', 1, '2026-04-21 12:47:06.355', '2026-11-24 09:02:38.452', 0, '2026-11-24 09:02:38.451', NULL, NULL, NULL, NULL, 0, 0, '2026-08-03 11:08:03.611', 'ad350ab0b1ab5d3ef456434977957c03595ddf5c47c782be092fd7b0c4cbd116', '2026-08-10 11:08:03.611', NULL, NULL, NULL),
(9, 'lawyer john', 'lawyer@vktori.com', '$2b$10$i9nXREvgEgASr9uuro2J2.aZKCkLQ3tsf.gFcDK9dpNhr9h1fKuku', 'lawyer', 1, '2026-07-24 07:23:59.778', '2026-11-24 09:02:01.925', 0, '2026-11-24 09:02:01.924', NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL),
(70, 'Lavern Levy Upton', 'henrylaverne11@yahoo.com', '$2b$10$AYnTmmZYr/9CBF1kEF7dA.Uv.S8nC0sQ6qkphutxwcFcJCrAWeyCm', 'client', 1, '2026-08-01 05:16:26.813', '2026-10-10 07:29:41.994', 0, '2026-10-10 07:29:41.992', NULL, NULL, NULL, NULL, 0, 0, '2026-08-03 11:09:28.645', 'b172206a89abff0f1108d10e0c647f80e77e62befda45e1bbe78b63a76345821', '2026-08-10 11:09:28.644', NULL, NULL, NULL),
(75, 'Lucia Teran', 'lucia@vktori.com', '$2b$10$SYm19i627l3x1zv6vuZ4BOPH6ixZrRkUA4qydY3FP8sSXd1N8S/3K', 'lawyer', 1, '2026-08-02 00:14:07.608', '2026-08-31 21:13:23.187', 0, '2026-08-31 21:13:23.187', NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL),
(78, 'hgg', 'g2gmail.com', '6d85776e610e9706889f5518091d9945ab9f2588f1348375307ca68b45e23c4d', 'client', 1, '2026-08-03 08:49:56.130', '2026-08-03 08:49:56.141', 0, NULL, NULL, NULL, NULL, NULL, 0, 0, '2026-08-03 08:49:56.140', '6686874cc92e8ce1b03196dce3cb77d48436ee2376d0dc0d5f54fe47a1424c2a', '2026-08-10 08:49:56.140', NULL, NULL, NULL),
(81, 'Azi Jegbefume', 'realnameisazi@gmail.com', '$2b$10$GJytt/.D0s6OGkqod36iCOECOJcQzl91Bd9EeuFNPQJj4T1YKONOG', 'client', 1, '2026-08-26 00:06:22.657', '2026-08-26 00:06:22.657', 1, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL),
(82, 'client 123', 'client123@vktori.com', '$2b$10$.bpilp8P/0/iib5D.nRl0O.o3kOE7TeKP.OGWJb1neg.hO0h5fP26', 'client', 1, '2026-10-09 13:04:28.870', '2026-10-09 13:13:20.388', 0, '2026-10-09 13:13:20.386', NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL),
(83, 'Joya Shelton', 'joya.shelton@yahoo.com', '$2b$10$m0UaZq.mAlsA2KjTg8ormOkNrUTsRG7dN1y8tNI7JqUl7KsNypPQi', 'client', 1, '2026-12-12 01:05:11.634', '2026-12-12 01:05:11.634', 1, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`id`, `user_id`, `role`) VALUES
(24, 1, 'admin'),
(25, 1, 'lawyer'),
(23, 3, 'client'),
(27, 9, 'lawyer'),
(31, 75, 'lawyer'),
(32, 82, 'client');

-- --------------------------------------------------------

--
-- Table structure for table `_matterparties`
--

CREATE TABLE `_matterparties` (
  `A` int(11) NOT NULL,
  `B` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `_matterparties`
--

INSERT INTO `_matterparties` (`A`, `B`) VALUES
(1, 22),
(22, 88),
(86, 85),
(86, 86),
(86, 94),
(88, 90),
(100, 95),
(103, 98);

-- --------------------------------------------------------

--
-- Table structure for table `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('0cae0170-0c5d-4c91-b82c-e908956a3021', 'f4e7df75550dc2e5ce56e6f83800babe12daf760c12009a098b6a0ec20c65d45', '2026-07-14 11:01:53.648', '20260706130700_add_missing_tables', '', NULL, '2026-07-14 11:01:53.648', 0),
('41dbf8c7-0622-4621-b3fa-a2e8812b2d52', 'f4e7df75550dc2e5ce56e6f83800babe12daf760c12009a098b6a0ec20c65d45', NULL, '20260706130700_add_missing_tables', 'A migration failed to apply. New migrations cannot be applied before the error is recovered from. Read more about how to resolve migration issues in a production database: https://pris.ly/d/migrate-resolve\n\nMigration name: 20260706130700_add_missing_tables\n\nDatabase error code: 1060\n\nDatabase error:\nDuplicate column name \'business_address\'\n\nPlease check the query number 1 from the migration file.\n\n   0: sql_schema_connector::apply_migration::apply_script\n           with migration_name=\"20260706130700_add_missing_tables\"\n             at schema-engine\\connectors\\sql-schema-connector\\src\\apply_migration.rs:106\n   1: schema_core::commands::apply_migrations::Applying migration\n           with migration_name=\"20260706130700_add_missing_tables\"\n             at schema-engine\\core\\src\\commands\\apply_migrations.rs:91\n   2: schema_core::state::ApplyMigrations\n             at schema-engine\\core\\src\\state.rs:226', '2026-07-14 11:01:53.647', '2026-07-14 11:01:45.192', 0),
('57a1dc74-ebea-4d93-a44c-599d996224df', 'fa764bf488439f9b9447ccb4116cd9a048ee7d9da2c22d548eeeee93138b7b48', '2026-07-14 11:02:00.646', '20260714110000_add_signature_and_email_tracking', NULL, NULL, '2026-07-14 11:02:00.628', 1),
('605c9074-1a97-4e95-84b3-f5f2114bc4eb', '114ae13a877a6ee0e3d36fa97bb4cd2032350470a45140976088b8de17e4a9ce', '2026-07-06 12:18:19.755', '20260418114557_add_communication_read_status', '', NULL, '2026-07-06 12:18:19.755', 0),
('e02b580c-f655-48f9-9b33-218cf21f6c15', 'b24ada50a2f76ac3d7ce5251adee882eb9b4355369fe3ca841010fb4b8f19e44', '2026-07-28 13:50:59.438', '20260728140000_add_matter_adaptive_fields', '', NULL, '2026-07-28 13:50:59.438', 0),
('e86d63eb-4f47-42e9-842c-80be6189f004', 'a053af150014b0e4bd3f8847a1380986640fb45eb2ac241b13cd342c4a4c3f20', '2026-07-06 12:17:59.028', '20260414121909_init', '', NULL, '2026-07-06 12:17:59.028', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activities_matter_id_fkey` (`matter_id`),
  ADD KEY `activities_actor_user_id_fkey` (`actor_user_id`);

--
-- Indexes for table `calendar_categories`
--
ALTER TABLE `calendar_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `calendar_categories_name_key` (`name`);

--
-- Indexes for table `calendar_events`
--
ALTER TABLE `calendar_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `calendar_events_matter_id_fkey` (`matter_id`),
  ADD KEY `calendar_events_activity_id_fkey` (`activity_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clients_user_id_key` (`user_id`),
  ADD KEY `clients_created_at_idx` (`created_at`);

--
-- Indexes for table `communications`
--
ALTER TABLE `communications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `communications_matter_id_fkey` (`matter_id`),
  ADD KEY `communications_activity_id_fkey` (`activity_id`),
  ADD KEY `communications_sender_user_id_fkey` (`sender_user_id`),
  ADD KEY `communications_parent_id_fkey` (`parent_id`),
  ADD KEY `communications_email_account_id_fkey` (`email_account_id`);

--
-- Indexes for table `company_profile`
--
ALTER TABLE `company_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `conflict_checks`
--
ALTER TABLE `conflict_checks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conflict_checks_created_by_user_id_fkey` (`created_by_user_id`);

--
-- Indexes for table `court_efiling_submissions`
--
ALTER TABLE `court_efiling_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_efile_matter` (`matter_id`),
  ADD KEY `idx_efile_status` (`status`);

--
-- Indexes for table `court_form_field_mappings`
--
ALTER TABLE `court_form_field_mappings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `court_form_field_mappings_template_id_fkey` (`template_id`);

--
-- Indexes for table `court_form_mappings`
--
ALTER TABLE `court_form_mappings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `court_form_mappings_template_id_pdf_field_name_key` (`template_id`,`pdf_field_name`);

--
-- Indexes for table `court_form_templates`
--
ALTER TABLE `court_form_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `court_form_templates_form_number_key` (`form_number`);

--
-- Indexes for table `custom_field_definitions`
--
ALTER TABLE `custom_field_definitions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documents_matter_id_fkey` (`matter_id`),
  ADD KEY `documents_uploaded_by_user_id_fkey` (`uploaded_by_user_id`),
  ADD KEY `documents_folder_id_fkey` (`folder_id`);

--
-- Indexes for table `document_categories`
--
ALTER TABLE `document_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `document_categories_name_key` (`name`);

--
-- Indexes for table `drafts`
--
ALTER TABLE `drafts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `drafts_matter_id_fkey` (`matter_id`),
  ADD KEY `drafts_created_by_user_id_fkey` (`created_by_user_id`),
  ADD KEY `drafts_last_updated_by_user_id_fkey` (`last_updated_by_user_id`);

--
-- Indexes for table `email_accounts`
--
ALTER TABLE `email_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_accounts_user_id_fkey` (`user_id`);

--
-- Indexes for table `esign_requests`
--
ALTER TABLE `esign_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_esign_matter` (`matter_id`),
  ADD KEY `idx_esign_status` (`status`);

--
-- Indexes for table `event_attendees`
--
ALTER TABLE `event_attendees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_attendees_event_id_fkey` (`event_id`),
  ADD KEY `event_attendees_user_id_fkey` (`user_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_matter_id_idx` (`matter_id`),
  ADD KEY `expenses_created_at_idx` (`created_at`),
  ADD KEY `expenses_created_by_id_fkey` (`created_by_id`);

--
-- Indexes for table `folders`
--
ALTER TABLE `folders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `folders_matter_id_fkey` (`matter_id`);

--
-- Indexes for table `generated_forms`
--
ALTER TABLE `generated_forms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `generated_forms_template_id_fkey` (`template_id`),
  ADD KEY `generated_forms_matter_id_fkey` (`matter_id`),
  ADD KEY `generated_forms_created_by_fkey` (`created_by`);

--
-- Indexes for table `generic_activities`
--
ALTER TABLE `generic_activities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `intake_module_definitions`
--
ALTER TABLE `intake_module_definitions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `intake_module_definitions_key_key` (`key`);

--
-- Indexes for table `intake_module_field_definitions`
--
ALTER TABLE `intake_module_field_definitions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `intake_module_field_definitions_module_id_fkey` (`module_id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_invoice_number_key` (`invoice_number`),
  ADD KEY `invoices_matter_id_fkey` (`matter_id`),
  ADD KEY `invoices_created_by_user_id_fkey` (`created_by_user_id`);

--
-- Indexes for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_items_invoice_id_fkey` (`invoice_id`);

--
-- Indexes for table `lawyers`
--
ALTER TABLE `lawyers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `lawyers_user_id_key` (`user_id`);

--
-- Indexes for table `leads`
--
ALTER TABLE `leads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leads_created_by_user_id_fkey` (`created_by_user_id`),
  ADD KEY `leads_converted_client_id_fkey` (`converted_client_id`);

--
-- Indexes for table `lead_documents`
--
ALTER TABLE `lead_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lead_documents_lead_id_fkey` (`lead_id`);

--
-- Indexes for table `matters`
--
ALTER TABLE `matters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `matters_matter_number_key` (`matter_number`),
  ADD KEY `matters_client_id_idx` (`client_id`),
  ADD KEY `matters_assigned_lawyer_id_idx` (`assigned_lawyer_id`),
  ADD KEY `matters_status_idx` (`status`),
  ADD KEY `matters_created_at_idx` (`created_at`),
  ADD KEY `matters_created_by_user_id_fkey` (`created_by_user_id`);

--
-- Indexes for table `matter_communications`
--
ALTER TABLE `matter_communications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_type` (`type`),
  ADD KEY `idx_contact` (`contact_id`),
  ADD KEY `idx_comm_date` (`communication_date`);

--
-- Indexes for table `matter_custom_field_values`
--
ALTER TABLE `matter_custom_field_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `matter_custom_field_values_matter_id_field_definition_id_key` (`matter_id`,`field_definition_id`),
  ADD KEY `matter_custom_field_values_field_definition_id_fkey` (`field_definition_id`);

--
-- Indexes for table `matter_relationships`
--
ALTER TABLE `matter_relationships`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`);

--
-- Indexes for table `matter_settlements`
--
ALTER TABLE `matter_settlements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`);

--
-- Indexes for table `matter_status_history`
--
ALTER TABLE `matter_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matter_status_history_matter_id_fkey` (`matter_id`);

--
-- Indexes for table `matter_tasks`
--
ALTER TABLE `matter_tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_assigned_user` (`assigned_user_id`),
  ADD KEY `idx_due_date` (`due_date`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_depends_on` (`depends_on_task_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_fkey` (`user_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_invoice_id_fkey` (`invoice_id`),
  ADD KEY `payments_matter_id_fkey` (`matter_id`),
  ADD KEY `payments_created_by_user_id_fkey` (`created_by_user_id`);

--
-- Indexes for table `physical_mail_dispatches`
--
ALTER TABLE `physical_mail_dispatches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_mail_matter` (`matter_id`),
  ADD KEY `idx_mail_status` (`status`);

--
-- Indexes for table `practice_areas`
--
ALTER TABLE `practice_areas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `practice_areas_name_key` (`name`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_key` (`key`);

--
-- Indexes for table `signatures`
--
ALTER TABLE `signatures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `signatures_draft_id_fkey` (`draft_id`);

--
-- Indexes for table `signature_requests`
--
ALTER TABLE `signature_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `signature_requests_token_key` (`token`),
  ADD KEY `signature_requests_draft_id_fkey` (`draft_id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `social_links_platform_key` (`platform`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tasks_assigned_user_id_fkey` (`assigned_user_id`),
  ADD KEY `tasks_created_by_user_id_fkey` (`created_by_user_id`),
  ADD KEY `tasks_matter_id_fkey` (`matter_id`),
  ADD KEY `tasks_activity_id_fkey` (`activity_id`);

--
-- Indexes for table `team_chat_messages`
--
ALTER TABLE `team_chat_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chat_channel` (`channel`),
  ADD KEY `idx_chat_created` (`created_at`);

--
-- Indexes for table `templates`
--
ALTER TABLE `templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `templates_created_by_user_id_fkey` (`created_by_user_id`);

--
-- Indexes for table `time_entries`
--
ALTER TABLE `time_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `time_entries_matter_id_fkey` (`matter_id`),
  ADD KEY `time_entries_user_id_fkey` (`user_id`);

--
-- Indexes for table `trust_accounts`
--
ALTER TABLE `trust_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `trust_accounts_client_id_key` (`client_id`);

--
-- Indexes for table `trust_transactions`
--
ALTER TABLE `trust_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trust_transactions_trust_account_id_fkey` (`trust_account_id`),
  ADD KEY `trust_transactions_matter_id_fkey` (`matter_id`),
  ADD KEY `trust_transactions_client_id_fkey` (`client_id`),
  ADD KEY `trust_transactions_created_by_user_id_fkey` (`created_by_user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_key` (`email`),
  ADD UNIQUE KEY `users_invite_token_key` (`invite_token`),
  ADD UNIQUE KEY `users_magic_link_token_key` (`magic_link_token`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_roles_user_id_role_key` (`user_id`,`role`);

--
-- Indexes for table `_matterparties`
--
ALTER TABLE `_matterparties`
  ADD UNIQUE KEY `_matterparties_AB_unique` (`A`,`B`),
  ADD KEY `_matterparties_B_index` (`B`);

--
-- Indexes for table `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1636;

--
-- AUTO_INCREMENT for table `calendar_categories`
--
ALTER TABLE `calendar_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `calendar_events`
--
ALTER TABLE `calendar_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=365;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `communications`
--
ALTER TABLE `communications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=269;

--
-- AUTO_INCREMENT for table `company_profile`
--
ALTER TABLE `company_profile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `conflict_checks`
--
ALTER TABLE `conflict_checks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `court_efiling_submissions`
--
ALTER TABLE `court_efiling_submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `court_form_field_mappings`
--
ALTER TABLE `court_form_field_mappings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `court_form_mappings`
--
ALTER TABLE `court_form_mappings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=772;

--
-- AUTO_INCREMENT for table `court_form_templates`
--
ALTER TABLE `court_form_templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=147;

--
-- AUTO_INCREMENT for table `custom_field_definitions`
--
ALTER TABLE `custom_field_definitions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=340;

--
-- AUTO_INCREMENT for table `document_categories`
--
ALTER TABLE `document_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `drafts`
--
ALTER TABLE `drafts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `email_accounts`
--
ALTER TABLE `email_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `esign_requests`
--
ALTER TABLE `esign_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_attendees`
--
ALTER TABLE `event_attendees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5070;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `folders`
--
ALTER TABLE `folders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `generated_forms`
--
ALTER TABLE `generated_forms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `generic_activities`
--
ALTER TABLE `generic_activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `intake_module_definitions`
--
ALTER TABLE `intake_module_definitions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `intake_module_field_definitions`
--
ALTER TABLE `intake_module_field_definitions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `invoice_items`
--
ALTER TABLE `invoice_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=276;

--
-- AUTO_INCREMENT for table `lawyers`
--
ALTER TABLE `lawyers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `leads`
--
ALTER TABLE `leads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `lead_documents`
--
ALTER TABLE `lead_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `matters`
--
ALTER TABLE `matters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `matter_communications`
--
ALTER TABLE `matter_communications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `matter_custom_field_values`
--
ALTER TABLE `matter_custom_field_values`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `matter_relationships`
--
ALTER TABLE `matter_relationships`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `matter_settlements`
--
ALTER TABLE `matter_settlements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `matter_status_history`
--
ALTER TABLE `matter_status_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=129;

--
-- AUTO_INCREMENT for table `matter_tasks`
--
ALTER TABLE `matter_tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=224;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `physical_mail_dispatches`
--
ALTER TABLE `physical_mail_dispatches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `practice_areas`
--
ALTER TABLE `practice_areas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `signatures`
--
ALTER TABLE `signatures`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `signature_requests`
--
ALTER TABLE `signature_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `team_chat_messages`
--
ALTER TABLE `team_chat_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `templates`
--
ALTER TABLE `templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `time_entries`
--
ALTER TABLE `time_entries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=312;

--
-- AUTO_INCREMENT for table `trust_accounts`
--
ALTER TABLE `trust_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `trust_transactions`
--
ALTER TABLE `trust_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activities`
--
ALTER TABLE `activities`
  ADD CONSTRAINT `activities_actor_user_id_fkey` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `activities_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `calendar_events`
--
ALTER TABLE `calendar_events`
  ADD CONSTRAINT `calendar_events_activity_id_fkey` FOREIGN KEY (`activity_id`) REFERENCES `generic_activities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calendar_events_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `clients`
--
ALTER TABLE `clients`
  ADD CONSTRAINT `clients_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `communications`
--
ALTER TABLE `communications`
  ADD CONSTRAINT `communications_activity_id_fkey` FOREIGN KEY (`activity_id`) REFERENCES `generic_activities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `communications_email_account_id_fkey` FOREIGN KEY (`email_account_id`) REFERENCES `email_accounts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `communications_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `communications_parent_id_fkey` FOREIGN KEY (`parent_id`) REFERENCES `communications` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `communications_sender_user_id_fkey` FOREIGN KEY (`sender_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `conflict_checks`
--
ALTER TABLE `conflict_checks`
  ADD CONSTRAINT `conflict_checks_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `court_form_field_mappings`
--
ALTER TABLE `court_form_field_mappings`
  ADD CONSTRAINT `court_form_field_mappings_template_id_fkey` FOREIGN KEY (`template_id`) REFERENCES `court_form_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `court_form_mappings`
--
ALTER TABLE `court_form_mappings`
  ADD CONSTRAINT `court_form_mappings_template_id_fkey` FOREIGN KEY (`template_id`) REFERENCES `court_form_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_folder_id_fkey` FOREIGN KEY (`folder_id`) REFERENCES `folders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_uploaded_by_user_id_fkey` FOREIGN KEY (`uploaded_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `drafts`
--
ALTER TABLE `drafts`
  ADD CONSTRAINT `drafts_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `drafts_last_updated_by_user_id_fkey` FOREIGN KEY (`last_updated_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `drafts_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `email_accounts`
--
ALTER TABLE `email_accounts`
  ADD CONSTRAINT `email_accounts_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `event_attendees`
--
ALTER TABLE `event_attendees`
  ADD CONSTRAINT `event_attendees_event_id_fkey` FOREIGN KEY (`event_id`) REFERENCES `calendar_events` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `event_attendees_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_created_by_id_fkey` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `folders`
--
ALTER TABLE `folders`
  ADD CONSTRAINT `folders_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `generated_forms`
--
ALTER TABLE `generated_forms`
  ADD CONSTRAINT `generated_forms_created_by_fkey` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `generated_forms_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `generated_forms_template_id_fkey` FOREIGN KEY (`template_id`) REFERENCES `court_form_templates` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `intake_module_field_definitions`
--
ALTER TABLE `intake_module_field_definitions`
  ADD CONSTRAINT `intake_module_field_definitions_module_id_fkey` FOREIGN KEY (`module_id`) REFERENCES `intake_module_definitions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `invoice_items_invoice_id_fkey` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lawyers`
--
ALTER TABLE `lawyers`
  ADD CONSTRAINT `lawyers_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `leads`
--
ALTER TABLE `leads`
  ADD CONSTRAINT `leads_converted_client_id_fkey` FOREIGN KEY (`converted_client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `leads_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lead_documents`
--
ALTER TABLE `lead_documents`
  ADD CONSTRAINT `lead_documents_lead_id_fkey` FOREIGN KEY (`lead_id`) REFERENCES `leads` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `matters`
--
ALTER TABLE `matters`
  ADD CONSTRAINT `matters_assigned_lawyer_id_fkey` FOREIGN KEY (`assigned_lawyer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `matters_client_id_fkey` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `matters_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `matter_custom_field_values`
--
ALTER TABLE `matter_custom_field_values`
  ADD CONSTRAINT `matter_custom_field_values_field_definition_id_fkey` FOREIGN KEY (`field_definition_id`) REFERENCES `custom_field_definitions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `matter_status_history`
--
ALTER TABLE `matter_status_history`
  ADD CONSTRAINT `matter_status_history_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_invoice_id_fkey` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `signatures`
--
ALTER TABLE `signatures`
  ADD CONSTRAINT `signatures_draft_id_fkey` FOREIGN KEY (`draft_id`) REFERENCES `drafts` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `signature_requests`
--
ALTER TABLE `signature_requests`
  ADD CONSTRAINT `signature_requests_draft_id_fkey` FOREIGN KEY (`draft_id`) REFERENCES `drafts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_activity_id_fkey` FOREIGN KEY (`activity_id`) REFERENCES `generic_activities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_assigned_user_id_fkey` FOREIGN KEY (`assigned_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `templates`
--
ALTER TABLE `templates`
  ADD CONSTRAINT `templates_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `time_entries`
--
ALTER TABLE `time_entries`
  ADD CONSTRAINT `time_entries_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `time_entries_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `trust_accounts`
--
ALTER TABLE `trust_accounts`
  ADD CONSTRAINT `trust_accounts_client_id_fkey` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `trust_transactions`
--
ALTER TABLE `trust_transactions`
  ADD CONSTRAINT `trust_transactions_client_id_fkey` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `trust_transactions_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `trust_transactions_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `trust_transactions_trust_account_id_fkey` FOREIGN KEY (`trust_account_id`) REFERENCES `trust_accounts` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `_matterparties`
--
ALTER TABLE `_matterparties`
  ADD CONSTRAINT `_matterparties_A_fkey` FOREIGN KEY (`A`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `_matterparties_B_fkey` FOREIGN KEY (`B`) REFERENCES `matters` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
