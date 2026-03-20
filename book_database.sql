-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 13, 2026 at 06:35 AM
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
-- Database: `book_database`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `email`, `password`, `timestamp`) VALUES
(1, 'admin@example.com', '$2a$12$jR.iLps7N6sO5XWfDMUU7.r/nY5xnYyGau.04Vi5FJCgmCtILzJYq', '2025-03-10 08:31:06'),
(2, 'gautam@gmail.com', '$2a$12$8yl2LydkOWMdowh88Vw2UuADTNEyQO1c25EqylnkmZ4V37ihk6g0.', '2025-03-10 08:31:06');

-- --------------------------------------------------------

--
-- Table structure for table `audio_progress`
--

CREATE TABLE `audio_progress` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `progress` float NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audio_progress`
--

INSERT INTO `audio_progress` (`id`, `user_id`, `book_id`, `progress`, `updated_at`) VALUES
(85, 1, 227, 98.77, '2025-07-23 08:29:59'),
(86, 225, 227, 100, '2025-07-17 09:35:46'),
(87, 225, 228, 100, '2025-07-17 11:56:00'),
(88, 225, 229, 10.94, '2025-07-17 11:59:54'),
(89, 1, 231, 100, '2025-07-17 16:00:16'),
(90, 223, 231, 100, '2025-07-18 11:55:33'),
(91, 223, 230, 100, '2025-08-11 13:59:01'),
(92, 223, 229, 100, '2025-08-11 13:34:01'),
(93, 223, 227, 100, '2025-08-27 19:31:14'),
(94, 238, 227, 100, '2025-07-23 08:05:54'),
(95, 241, 227, 100, '2025-08-05 07:40:03'),
(97, 243, 227, 100, '2025-08-08 12:02:07'),
(98, 243, 228, 100, '2025-08-08 12:02:51'),
(99, 243, 229, 16.41, '2025-08-08 12:07:08'),
(101, 223, 228, 100, '2025-08-11 13:32:09'),
(102, 223, 238, 100, '2025-08-12 15:32:43'),
(103, 223, 239, 100, '2025-08-12 18:20:52'),
(104, 244, 227, 100, '2025-08-13 06:03:43'),
(105, 245, 227, 31.87, '2025-08-29 07:44:26'),
(106, 245, 239, 100, '2025-08-26 04:56:50'),
(107, 245, 228, 100, '2025-08-26 05:06:04'),
(108, 245, 229, 100, '2025-08-26 05:37:12'),
(109, 245, 230, 100, '2025-08-26 06:03:31'),
(110, 245, 231, 100, '2025-08-26 06:34:28'),
(111, 245, 238, 100, '2025-08-26 06:36:42'),
(112, 246, 227, 100, '2025-08-26 07:34:09'),
(113, 246, 228, 100, '2025-08-26 07:50:14'),
(116, 248, 231, 100, '2025-08-27 19:34:54'),
(117, 248, 230, 100, '2025-08-27 19:37:30'),
(118, 248, 228, 100, '2025-08-27 19:39:17'),
(119, 248, 239, 100, '2025-08-27 19:43:00'),
(120, 249, 227, 100, '2025-08-29 07:48:11'),
(121, 249, 228, 100, '2025-08-29 07:49:46'),
(122, 249, 229, 100, '2025-08-29 12:46:30'),
(123, 249, 230, 100, '2025-08-29 13:04:14'),
(124, 249, 239, 100, '2025-08-29 13:15:55'),
(125, 249, 238, 100, '2025-08-29 16:32:07'),
(126, 250, 230, 100, '2025-09-01 13:48:30'),
(127, 255, 238, 100, '2025-09-03 17:22:52'),
(128, 256, 231, 100, '2025-09-06 09:29:34'),
(129, 256, 230, 100, '2025-09-06 09:31:16'),
(130, 250, 239, 44.21, '2025-09-11 17:43:04'),
(131, 236, 238, 100, '2025-10-14 14:59:29'),
(132, 236, 229, 100, '2025-10-15 19:47:19');

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `category_id` int(11) NOT NULL,
  `book_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `image` varchar(500) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `author` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `flip_book_url` varchar(500) NOT NULL,
  `audio_book_url` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`id`, `user_id`, `category_id`, `book_name`, `description`, `status`, `image`, `timestamp`, `author`, `title`, `flip_book_url`, `audio_book_url`) VALUES
(227, 0, 8, 'Rich Dad Poor Dad', 'İki baba, iki farklı hayat: Biri diplomalı ama cebi boş, diğeri okulu yarım bırakmış ama servet içinde! Robert Kiyosaki, yoksul babasının “Çok çalış, iyi bir iş bul” nasihatini çöpe atıp, zengin babanın para sırlarını keşfediyor. Evinizin bir tuzak, paranın ise köleniz olabileceğini söylesek? Vergilerden kaçmanın, riskleri alt etmenin ve cesaretle fırsatları yakalamanın yollarını öğrenmek ister misiniz? 9 yaşında çizgi romanlarla başlayan bu yolculuk, finansal özgürlüğün kapısını aralıyor. Zenginlik bankada değil, zihninizde saklı – peki, siz paraya hükmetmeye hazır mısınız? Bu özet bir başlangıç, ama asıl sırlar bu kitapta sizi bekliyor!', 'active', 'https://smartlifeacademys.b-cdn.net/books/images/deed604c-a044-48ad-a379-f904aa485756_DALLE2_1.jpg', '2025-07-12 18:10:47', 'Robert Toru Kiyosaki1', NULL, 'https://designrr.page?id=458319&token=2662595516&h=7895', 'https://smartlifeacademys.b-cdn.net/books/audio/f932ab11-cc7c-4a30-ace6-281bf695983c_zengin_baba_Fakir_baba.mp3'),
(228, 0, 8, 'Milyoner Hiz Yolu ', 'Milyoner Hızlı Şeridi: Zenginlik Kodunu Çöz ve Ömür Boyu Zengin Yaşa\r\nZenginlik için 65 yaşını beklemek zorunda olmadığınızı biliyor musunuz? MJ DeMarco’nun Milyoner Hızlı Şeridi kitabı, geleneksel “çok çalış, biriktir, bekle” yöntemlerini bir kenara bırakarak zenginliğe giden hızlı bir yol sunuyor! 33 yaşında milyoner olup emekli olan DeMarco, asimetrik getirilerle servet inşa etmenin sırlarını paylaşıyor: Kendi işinizi kurun, kontrolü elinizde tutun ve milyonlara dokunun! Kaldırımcı veya yavaş şeritçi olmaktan vazgeçip hızlı şeride geçmek için bu özeti hemen dinleyin ve zenginlik kodunu çözerek özgür bir hayata adım atın!\r\n', 'active', 'https://smartlifeacademys.b-cdn.net/books/images/0e19b677-1548-480d-b41d-dbc3aafad92a_image.jpg', '2025-07-13 19:46:59', 'MJ DeMarco', NULL, 'https://designrr.page/?id=478405&token=3908271404&h=9959', 'https://smartlifeacademys.b-cdn.net/books/audio/c3b47410-1cf2-4f84-86ef-60dbe994f2d7_Milyoner_H_zl___erid__1_.mp3'),
(229, 0, 8, '80 20 KURALI', '80/20 İlkesi - Daha Azla Daha Fazla Başarın!\r\nHayatınızın kontrolünü elinize almak ister misiniz? Peki ya daha az çabayla çok daha büyük sonuçlar elde etmeye ne dersiniz? Richard Koch’un devrim niteliğindeki kitabı 80/20 İlkesi, size tam da bunu vaat ediyor! Çabanızın yalnızca yüzde 20’sinin, başarılarınızın yüzde 80’ini yarattığını biliyor muydunuz? Bu basit ama güçlü kural, iş hayatından kişisel ilişkilerinize kadar her alanda gizli bir hazine saklıyor. Karmaşayı geride bırakın, verimsizliği silin ve gerçekten önemli olanı keşfedin! Acaba sizin yüzde 20’niz hangisi? Bu kitap, hayatınızdaki sihri ortaya çıkaracak anahtarı sunuyor – sayfaları çevirmeye cesaretiniz var mı?\r\n', 'active', 'https://smartlifeacademys.b-cdn.net/books/images/88def9a0-973c-41ac-994f-11e407336d1c_DALLE2_2.jpg', '2025-07-13 21:23:57', 'Richard Koch', NULL, 'https://designrr.page/?id=455770&token=935334723&h=9627', 'https://smartlifeacademys.b-cdn.net/books/audio/07554b3b-929e-4cf9-9902-60a3350770b9_80_20__lkesi___Daha__1_.mp3'),
(230, 0, 8, 'Milyoner Aklin Sirlari ', ': Milyoner Aklın Sırları: Zenginliğin İçsel Oyununu Yönetmek\r\nZenginlik hayallerinizi gerçeğe dönüştürmeye hazır mısınız? T. Harv Eker’ın Milyoner Aklın Sırları kitabı, servetinizi belirleyen gizli düşünce kalıplarını ortaya çıkarıyor ve milyoner gibi düşünmenin yollarını adım adım öğretiyor! Çocuklukta kazandığınız para alışkanlıklarını nasıl kıracağınızı, bilinçaltınızı zenginlik için nasıl programlayacağınızı ve finansal kaderinizi kendi ellerinize nasıl alacağınızı keşfedin. Bu özetle, zenginliğin içsel oyununu yönetmeyi öğrenerek hayallerinize bir adım daha yaklaşacaksınız—hemen dinleyin ve milyoner aklınızı harekete geçirin!\r\n', 'active', 'https://smartlifeacademys.b-cdn.net/books/images/ffee49d4-4468-4973-b0b0-d8f2034ecc37_ChatGPT_Image_Apr_12__2025__02_59_41_PM.png', '2025-07-16 13:18:43', 'T. Harv Eker ', NULL, 'https://designrr.page/?id=477551&token=1859613854&h=7409', 'https://smartlifeacademys.b-cdn.net/books/audio/fdd603f8-09b4-4894-a7a4-cd67c94b4a3f_Milyoner_Akl_n_S_rla.mp3'),
(231, 0, 8, 'Gunluk Milyonerler ', 'Günlük Milyonerler: Sıradan İnsanlar Olağanüstü Servetler Nasıl İnşa Etti ve Siz de Nasıl Yapabilirsiniz\r\nMilyonerlerin doğuştan zengin olduğunu mu düşünüyorsunuz? Yanılıyorsunuz! Chris Hogan’ın Günlük Milyonerler kitabı, sıradan insanların nasıl olağanüstü servetler inşa ettiğini ve sizin de bunu nasıl başarabileceğinizi ortaya koyuyor! 10 binden fazla milyonerle yapılan kapsamlı bir araştırmaya dayanarak, milyoner olmanın sırrını öğrenin: Sıkı çalışma, bilinçli kararlar ve finansal sorumluluk! Zenginlik hayallerinizi gerçeğe dönüştürmek için ihtiyacınız olan ilhamı ve pratik adımları bu özetle keşfedin—hemen dinleyin ve kendi milyonerlik yolculuğunuza başlayın!\r\n\r\n', 'active', 'https://smartlifeacademys.b-cdn.net/books/images/6dd5679e-7c31-49f5-84da-50a5497e745b_ChatGPT_Image_Apr_13__2025__02_09_30_PM.jpg', '2025-07-17 21:16:28', 'Chris Hogan ', NULL, 'https://designrr.page/?id=521464&token=3822956803', 'https://smartlifeacademys.b-cdn.net/books/audio/d20587a1-2007-48e1-85f6-dc565bad4c13_audio1.mp3'),
(236, 0, 2, 'ram testing', 'A book about habits', 'completed', 'https://smartlifeacademys.b-cdn.net/books/images/83fa23a4-6e85-4f99-97cb-0b0056229eca_7eb9b512-17e9-4168-9983-0707b7d576a7_download.jpg', '2025-07-28 10:59:39', 'Charles Duhigg', NULL, 'https://designrr.page?id=454498&token=1363834327&h=9017', 'https://smartlifeacademys.b-cdn.net/books/audio/22f30f05-12cc-42b0-9d53-028c32e20eaf_8e2551d1-dacc-467e-acd8-cddfe19bbc95_audio1.mp3'),
(237, 0, 2, 'nitesh testing', 'A book about habits', 'completed', 'https://smartlifeacademys.b-cdn.net/books/images/04fef654-2c02-4bf5-84b4-a8899bbe2fee_7eb9b512-17e9-4168-9983-0707b7d576a7_download.jpg', '2025-08-01 06:02:37', 'Charles Duhigg', NULL, 'https://designrr.page?id=454498&token=1363834327&h=9017', 'https://smartlifeacademys.b-cdn.net/books/audio/e0eed2c3-b09c-420e-892f-2179a28ab61a_8e2551d1-dacc-467e-acd8-cddfe19bbc95_audio1.mp3'),
(238, 0, 12, 'Atomik Aliskanliklar ', 'Atomik Alışkanlıklar: Küçük Adımlarla Dev Değişimler Yaratın!\r\nHayatınızda bir şeyleri değiştirmek istiyor, ama büyük adımlar atmaktan mı çekiniyorsunuz? James Clear’ın Atomik Alışkanlıklar kitabı tam size göre! Daha fit olmak, daha çok okumak ya da hayallerinizdeki beceriyi kazanmak… Bunlar için devrimsel değişimlere ihtiyacınız yok. Minik, günlük alışkanlıklarla mucizeler yaratabilirsiniz! Bir uçağın rotasını 3,5 derece değiştirdiğinizde bile varış noktası tamamen farklı olur; peki ya hayatınızdaki küçük alışkanlıkları değiştirirseniz neler olur? Bu kitap, dopamin gücünden çevrenizi hacklemeye kadar, alışkanlıkların bilimini sizin lehinize çeviriyor. Hazır mısınız? Atomik Alışkanlıklar ile büyük sonuçların küçük sırlarını keşfedin ve kendinizin en iyi versiyonuna adım atın!\r\n\r\n', 'active', 'https://smartlifeacademys.b-cdn.net/books/images/d758891d-1d9a-4d4d-99c7-9efed0b5d24a_ChatGPT_Image_Mar_31__2025__10_13_09_AM.png', '2025-08-12 15:31:18', 'James Clear ', NULL, 'https://designrr.page/?id=470397&token=340515161&h=8403', 'https://smartlifeacademys.b-cdn.net/books/audio/96773056-8d35-41b8-bd67-6915f593a1c2_Atomik_Al__kanl_klar.mp3'),
(239, 0, 12, 'Etkili Insanlarin 7 Aliskanligi', 'Hayatınızda bir şeyleri değiştirmek istiyor, ama nereden başlayacağınızı bilmiyor musunuz? Stephen Covey’nin Etkili İnsanların 7 Alışkanlığı, sadece hayallerinizi değil, kendinizi de yeniden inşa etmenin yolunu gösteriyor! Proaktif olmaktan kazan-kazan düşüncesine, küçük adımlarla büyük başarılara ulaşmanın sırlarını bu kitapta bulacaksınız. Peki, gerçekten istediğiniz hayatı yaşamak için neyi bekliyorsunuz? Bu alışkanlıklar, iş yerinde zirveye çıkmaktan ilişkilerinizi güçlendirmeye kadar her alanda sizi bir adım öne taşıyacak. Merak etmeyin, devasa değişimlere gerek yok; sadece doğru alışkanlıklarla tanışmanız yeterli. Bu kitabı okuyun ve etkili bir insan olmanın kapılarını aralayın – pişman olmayacaksınız!', 'active', 'https://smartlifeacademys.b-cdn.net/books/images/5be9fcd1-0eba-474f-a253-842e691a96e6_KAPAK_RESMI.png', '2025-08-12 18:12:59', 'Steven Covey', NULL, 'https://designrr.page/?id=465133&token=2648961635&h=9941', 'https://smartlifeacademys.b-cdn.net/books/audio/3432e76d-9b80-4fb5-82f4-d606d337757e_ElevenLabs_Etkili__nsanlar_n_7_Al__kanl____TURKCE.docx.mp3');

-- --------------------------------------------------------

--
-- Table structure for table `bookcategory`
--

CREATE TABLE `bookcategory` (
  `id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookcategory`
--

INSERT INTO `bookcategory` (`id`, `category_name`) VALUES
(7, 'Strategic Thinking'),
(8, 'Financial Freedom'),
(9, 'Healthy Habits'),
(10, 'Mastering Relationships'),
(11, 'Inspirational Biographies'),
(12, 'Personal Development');

-- --------------------------------------------------------

--
-- Table structure for table `bookquestions`
--

CREATE TABLE `bookquestions` (
  `id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `question` varchar(255) NOT NULL,
  `option_1` varchar(255) NOT NULL,
  `option_2` varchar(255) NOT NULL,
  `option_3` varchar(255) NOT NULL,
  `option_4` varchar(255) NOT NULL,
  `correct_option` varchar(255) NOT NULL,
  `qustionexplanation` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookquestions`
--

INSERT INTO `bookquestions` (`id`, `book_id`, `question`, `option_1`, `option_2`, `option_3`, `option_4`, `correct_option`, `qustionexplanation`) VALUES
(194, 165, 'a', 'a', 'b', 'c', 'd', '1', 'demo'),
(195, 165, 'b', 'a', 'b', 'c', 'd', '2', 'demo'),
(196, 165, 'c', 'a', 'b', 'c', 'd', '3', 'test'),
(197, 166, 'a', 'a', 'b', 'c', 'd', '1', 'demo'),
(198, 166, 'b', 'a', 'b', 'c', 'd', '2', 'demo'),
(199, 167, 'What is the first step in strategic thinking?', 'Implementation', 'Clear Vision ✅', 'Resource Allocation', 'Execution', '2', ' Strategic thinking starts with a clear vision of the goal.'),
(200, 167, 'Strategic thinking is primarily about?', 'Copying competitors', 'Working harder', 'Long-term planning ✅', 'Ignoring risks', '3', 'It emphasizes proactive long-term planning.'),
(201, 168, 'a', 'a', 'b', 'c', 'd', '2', 'demo'),
(202, 169, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(203, 169, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(204, 169, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(205, 169, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(206, 169, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(207, 170, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(208, 170, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(209, 170, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(210, 170, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(211, 170, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(212, 171, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(213, 171, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(214, 171, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(215, 171, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(216, 171, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(217, 172, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(218, 172, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(219, 172, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(220, 172, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(221, 172, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(222, 173, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(223, 173, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(224, 173, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(225, 173, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(226, 173, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(227, 174, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(228, 174, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(229, 174, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(230, 174, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(231, 174, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(232, 175, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(233, 175, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(234, 175, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(235, 175, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(236, 175, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(237, 176, 'ChatGPT’yi müşteri hizmetlerinde kullanırken hangi adım önemlidir? ', 'a) Müşteri sorularını görmezden gelmek ', 'b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek ', 'c) Tüm müşteri etkileşimlerini manuel olarak yönetmek ', 'd) ChatGPT’yi yalnızca satış sonrası destek için kullanmak', '2', 'Doğru Cevap: b) ChatGPT’yi markanızın sesi ve müşteri sorularıyla eğitmek\nAçıklama: Kitap, ChatGPT’nin markanıza özgü bir deneyim sunabilmesi için markanızın tonu ve sıkça sorulan sorularla özelleştirilmesi gerektiğini vurgular.\n'),
(238, 176, 'ChatGPT ile çalışırken, insan dokunuşunun önemi neden vurgulanır? ', 'a) ChatGPT her şeyi tek başına yapabilir ', 'b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır ', 'c) İnsanlar yapay zekadan daha ucuzdur ', 'd) ChatGPT yalnızca teknik görevlerde etkilidir', '2', 'Doğru Cevap: b) ChatGPT, stratejik düşünme ve yaratıcılıkta yetersiz kalır\nAçıklama: Kitapta, ChatGPT’nin içerik üretimi gibi konularda başarılı olduğu ancak stratejik kararlar ve yaratıcı süreçlerde insan katkısının şart olduğu belirtilir.\n'),
(239, 176, 'Yapay zeka ile işinizi büyütürken hangi etik konuya dikkat etmelisiniz? ', 'a) Yapay zekanın veri kullanımını göz ardı etmek ', 'b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek ', 'c) Tüm kararları yapay zekaya bırakmak', ' d) Güvenlik önlemlerini azaltmak', '2', 'Doğru Cevap: b) Yapay zekanın önyargılı kararlar vermesini önlemek için verileri izlemek\nAçıklama: Kitap, yapay zekanın beslendiği verilerin dikkatle incelenmesi gerektiğini, aksi halde önyargılı veya hatalı sonuçlar doğabileceğini ifade eder.\n'),
(240, 176, 'ChatGPT ile sosyal medya yönetimi yaparken hangi özellikten yararlanabilirsiniz? ', 'a) Platforma özgü içerik önerileri almak', ' b) Takipçi sayısını otomatik olarak artırmak ', 'c) Tüm yorumları silmek ', 'd) Sosyal medya hesaplarını kapatmak', '1', 'Doğru Cevap: a) Platforma özgü içerik önerileri almak\nAçıklama: ChatGPT, her sosyal medya platformunun dinamiklerine uygun içerik önerileri sunarak sosyal medya stratejinizi destekler.\n'),
(241, 176, 'ChatGPT, iş süreçlerinde en çok hangi alanda size yardımcı olabilir? ', 'a) Finansal analizler yaparak ', 'b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek ', 'c) Ürün tasarımı yaparak ', 'd) Hukuki danışmanlık sağlayarak', '2', 'Doğru Cevap: b) İçerik stratejileri geliştirerek ve müşteri etkileşimlerini kişiselleştirerek\nAçıklama: Kitap, ChatGPT’nin özellikle içerik oluşturma, planlama ve müşteri hizmetlerinde kişiselleştirilmiş çözümler sunma gibi alanlarda etkili olduğunu öne çıkarır.\n'),
(242, 177, 'demo', '1', '2', '3', '4', '1', 'demo'),
(243, 178, 'demo', '1', '3', '2', '4', '2', 'demo'),
(244, 179, '12', '1', '1', '1', '1', '1', 'demo'),
(245, 180, 'demo', 'demo', '1', '2', '3', '3', 'demo'),
(246, 181, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(247, 182, 'a', 'a', 'b', 'c', 'd', '2', 'demo'),
(248, 183, 'qedwdf', 'a', 'b', 'c', 'd', '3', 'sdfdf'),
(249, 184, 'a', 'a', 'b', 'c', 'd', '1', 'demo'),
(250, 185, 'a', 'a', 'b', 'c', 'd', '1', 'demo'),
(251, 186, 'a', 'a', 'b', 'c', 'd', '1', 'demo'),
(252, 187, 'a', 'a', 'b', 'c', 'd', '1', 'demo'),
(253, 188, '1.	Chris Hogan’a göre milyonerlerin çoğu servetlerini nasıl kazanmıştır? ', 'a) Miras yoluyla ', 'b) Şans eseri ', 'c) Sıkı çalışma ve planlı davranışlarla', ' d) Hızlı zengin olma yöntemleriyle', '3', 'Doğru Cevap: c) Sıkı çalışma ve planlı davranışlarla\nAçıklama: Hogan’ın çalışması, milyonerlerin yüzde 79’unun miras almadığını ve servetlerini sıkı çalışma, fedakârlık ve bir plana sadık kalarak kazandığını gösteriyor\n'),
(254, 188, '2.	Milyonerler genellikle hangi tür yatırımlardan kaçınır? ', 'a) Büyüme hisse senedi yatırım fonları ', 'b) İşveren sponsorluğundaki emeklilik planları ', 'c) Tek hisse senetleri ve kripto paralar ', 'd) Mevduat sertifikaları ve tahviller', '3', 'Doğru Cevap: c) Tek hisse senetleri ve kripto paralar\nAçıklama: Milyonerler, yüksek riskli yatırımlardan (tek hisse senetleri, kripto paralar) kaçınır ve daha öngörülebilir, dengeli risk sunan büyüme hisse senedi yatırım fonlarını tercih eder.\n'),
(255, 188, '3.	SMART Goal kavramında “Achievable” ne anlama gelir? ', 'a) Hedeflerin net ve detaylı olması', ' b) Hedeflerin gerçekçi ve ulaşılabilir olması ', 'c) Hedeflerin bir son tarihi olması ', 'd) Hedeflerin ölçülebilir olması', '2', 'Doğru Cevap: b) Hedeflerin gerçekçi ve ulaşılabilir olması\nAçıklama: SMART Goal kavramında “Achievable” (Ulaşılabilir), hedeflerin gerçekçi olması ve başarılabilirlik düzeyinde tutulması anlamına gelir.\n'),
(256, 188, '5.	Milyonerlerin çoğu servetlerini kaç yılda inşa etmiştir? ', 'a) Bir gecede ', 'b) 5 yıldan kısa sürede ', 'c) 10 yıldan fazla sürede ', 'd) 20 yıldan kısa sürede', '3', 'Doğru Cevap: c) 10 yıldan fazla sürede\nAçıklama: Kitaba göre, milyonerlerin yüzde 95’i servetlerini 10 yıldan fazla sürede inşa etmiş ve çoğu ilk milyonlarını 49 yaşına kadar kazanmamıştır.\n'),
(257, 188, '4.	Milyonerlerin finansal başarılarının temelinde ne yatar?', ' a) Prestijli bir eğitim almak ', 'b) Yüksek maaşlı bir işte çalışmak ', 'c) Kendi finansal sorumluluklarını almak ', 'd) Hızlı zengin olma fırsatlarını değerlendirmek', '3', 'Doğru Cevap: c) Kendi finansal sorumluluklarını almak\nAçıklama: Milyonerlerin yüzde 97’si, finansal başarılarının kendi sorumluluklarını almalarından kaynaklandığını ve kaderlerinin kendi ellerinde olduğunu söylüyor.\n'),
(258, 189, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(259, 190, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(260, 191, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(261, 192, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(262, 193, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(263, 194, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(264, 195, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(265, 196, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(266, 197, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(267, 198, 'sd', 'asd', 'sad', 'asd', 'asd', '3', 'sdsad'),
(268, 199, 'question 1 st', '1', '2', '3', '4', '1', 'escplanmation'),
(269, 200, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(270, 201, 'a', 'ab', 'b', 'c', 'd', '2', ''),
(271, 202, 'hello means what?', 'a', 'b', 'd', 'c', '3', 'good choise '),
(272, 203, '1', '2', '3', '4', '5', '1', 'demo'),
(273, 204, 'demo', '1', '3', '4', '5', '2', 'demo'),
(274, 205, 'gg', 'gg', 'gg', 'gg', 'gggg', '3', 'ggg'),
(275, 206, '0=0-', 'y65', 'y6y', 'y6y', 'y6', '2', 'y6'),
(276, 207, 'sdfds', 'dsfs', 'dsf', 'sdf', 'sdf', '3', 'sdfdsf'),
(277, 208, 'asdsa', 'sadsa', 'sadsa', 'asd', 'sadsa', '3', 'sadsad'),
(278, 209, '5', '5', '5', '5', '5', '3', '5555'),
(279, 210, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(280, 211, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(281, 212, 'thgh', '', '', '', '', '1', '€dcsafsdfds'),
(282, 213, 'jhjh', 'hjhjh', 'jhjh', 'jhjh', 'jhj', '2', 'jhjh'),
(283, 214, 'r7yui', 'i7i7', 'i7i', '7i7i', '7i7i', '2', 'ukiujy'),
(284, 215, 'rr', 'y5y', 'y5', 'y5y', '5y', '2', '5y5'),
(285, 216, '89o89', '8998', '989', '898', '9898', '3', '9898'),
(286, 217, 'ert', 'rtr', 'tr', 'tr', 'trt', '1', ''),
(287, 218, '3t', '5y', 'y5y', '5', 'y55', '3', '5y5y5'),
(288, 219, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(289, 220, 'fvxcvcv', '', '', '', '', '1', 'vxcvxcv'),
(290, 221, 'Check', 'A', 'B', 'C', 'D', '3', ''),
(291, 222, '1.	Hangi para zihniyeti zenginliğe götüren tek yol olarak tanımlanır? ', 'a) Kaldırımcı ', 'b) Yavaş şeritçi ', 'c) Hızlı şeritçi ', 'd) Orta şeritçi', '3', 'c) Hızlı şeritçi\nAçıklama: Kitap, kaldırımcıların yoksulluğa, yavaş şeritçilerin sıradanlığa gittiğini, sadece hızlı şeritçi zihniyetinin zenginliğe götürdüğünü belirtiyor.\n'),
(292, 222, '2.	Hızlı şerit denklemi nedir? ', 'a) Zenginlik eşittir gelir artı borç ', 'b) Zenginlik eşittir iş artı piyasa yatırımları ', 'c) Zenginlik eşittir net kâr artı varlık değeri', ' d) Zenginlik eşittir saatlik ücret artı tasarruf', '3', 'Doğru Cevap: c) Zenginlik eşittir net kâr artı varlık değeri\nAçıklama: Hızlı şerit denklemi, net kârın (satılan ürün sayısı çarpı birim kâr) ve varlık değerinin (sektör çarpanlarına göre) toplamıyla zenginlik yaratmayı ifade eder.\n'),
(293, 222, '5.	Yavaş şerit zihniyetinin en büyük sorunu nedir? ', 'a) Çok fazla borç alması ', 'b) Zamanın sınırlı olması ve dış faktörlere bağımlılık ', 'c) Hiçbir yatırım yapmaması ', 'd) Hızlı kâr elde etmeye odaklanması', '2', 'b) Zamanın sınırlı olması ve dış faktörlere bağımlılık\nAçıklama: Yavaş şeritçiler, sınırlı zamanlarını takas eder ve ekonomi, işveren gibi kontrol edemedikleri faktörlere bağımlıdır, bu da zenginlik yaratımını zorlaştırır.\n\n'),
(294, 222, '3.	SENSE ilkelerinden “Kontrol” neyi ifade eder? ', 'a) İşinizin coğrafi olarak ölçeklenebilir olması ', 'b) İşinizin tüm yönleri üzerinde tam yetki sahibi olmak ', 'c) Sektöre girişin kolay olması ', 'd) İşinizin bir sorunu çözmesi', '2', 'Doğru Cevap: b) İşinizin tüm yönleri üzerinde tam yetki sahibi olmak\nAçıklama: Kontrol ilkesi, işinizin tüm yönlerinde tam yetki sahibi olmanızı ve başka birinin işinizi riske atabilecek kararlar almasını engellemeyi gerektirir.\n'),
(295, 222, '4.	MJ DeMarco’nun hızlı şeride geçişi nasıl başladı? ', 'a) Bir taksi şirketi satın alarak ', 'b) Borsaya yatırım yaparak ', 'c) Müşteri ihtiyacını karşılayan bir web sitesi kurarak ', 'd) Geleneksel bir işte çalışarak', '3', 'Doğru Cevap: c) Müşteri ihtiyacını karşılayan bir web sitesi kurarak\nAçıklama: DeMarco, taksi şoförüyken müşterilerin diğer şehirlerde rezervasyon hizmeti talebini fark etti ve bu ihtiyacı karşılamak için bir web sitesi kurdu.\n'),
(296, 223, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(297, 224, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(298, 225, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(299, 226, 'gdfg', 'dfg', 'dfgd', 'dfg', 'dfgdf', '2', 'dfgdf'),
(300, 227, 'What is the primary lesson Rich Dad teaches about wealth?', 'Save more money in banks', 'Get a high-paying job', 'Make money work for you', ' Avoid taking financial risks', '3', 'explanation is here '),
(301, 228, '\"Rich Dad Poor Dad\" kitabına göre, finansal özgürlüğe ulaşmak için en önemli adım nedir? ', 'a) Yüksek maaşlı bir iş bulmak ', 'b) Kredi kartı borçlarını artırmak ', 'c) Kendi işini kurmak ve varlıklarını artırmak ', 'd) Sürekli olarak tasarruf yapmak', '3', 'Doğru Cevap: c) Kendi işini kurmak ve varlıklarını artırmak\nAçıklama: Kitapta, finansal özgürlüğün yüksek maaşlı bir işe bağımlı olmaktan ziyade, kendi işini kurarak ve varlık (örneğin, gayrimenkul veya yatırımlar) oluşturarak elde edilebileceği vurgulanır. Varlıklar, pasif gelir sağlar ve zamanla zenginliği artırır.\n'),
(302, 228, 'Kitapta \"varlık\" ve \"borç\" arasındaki temel fark nedir? ', 'a) Varlık, harcamalarınızı artırır; borç, gelirinizi artırır ', 'b) Varlık, size para kazandırır; borç, size para kaybettirir ', 'c) Varlık, sadece ev gibi büyük alımlardır; borç, günlük harcamalardır ', 'd) Varlık ve borç aynı anlama gelir', '2', 'Doğru Cevap: b) Varlık, size para kazandırır; borç, size para kaybettirir\nAçıklama: Kitapta, varlıkların (örneğin, kira getiren bir ev veya hisse senetleri) size para kazandıran yatırımlar olduğu, borçların ise (örneğin, lüks araba veya kredi kartı borcu) sizi fakirleştiren harcamalar olduğu açıklanır. Finansal eğitim, bu ayrımı anlamayı gerektirir.\n'),
(303, 228, 'Rich Dad, Poor Dad\'a göre neden finansal okuryazarlık önemlidir?', 'a) Daha iyi bir maaş pazarlığı yapabilmek için  ', 'b) Kendi paranızı yönetmeyi öğrenmek ve zenginlik oluşturmak için', ' c) Bankadan daha fazla kredi alabilmek için ', 'd) Vergilerden kaçınmak için', '2', 'Doğru Cevap: b) Kendi paranızı yönetmeyi öğrenmek ve zenginlik oluşturmak için\nAçıklama: Kitap, finansal okuryazarlığın, parayı nasıl kazanacağınızı, koruyacağınızı ve yatıracağınızı anlamak için temel olduğunu belirtir. Bu, uzun vadeli zenginlik oluşturmanın anahtarıdır, sadece maaş pazarlığı veya kredi alma ile sınırlı değildir.\n'),
(304, 228, 'Kitapta önerilen yatırım türlerinden hangisi, pasif gelir kaynağı olarak öne çıkar? ', 'a) Lüks bir araba almak ', 'b) Gayrimenkul (kira getiren evler)', ' c) Tasarım kıyafetler ', 'd) Yeni bir telefon modeli', '2', 'Doğru Cevap: b) Gayrimenkul (kira getiren evler)\nAçıklama: Rich Dad, pasif gelirin önemini vurgular ve gayrimenkul yatırımlarının (örneğin, kira getiren evler) düzenli gelir sağlayarak finansal özgürlüğe katkıda bulunduğunu belirtir. Lüks araba, kıyafet veya telefon gibi harcamalar ise borç kategorisine girer.\n________________________________________\n'),
(305, 228, 'Poor Dad ile Rich Dad arasındaki temel düşünce farkı nedir? ', 'a) Poor Dad tasarruf yapmayı, Rich Dad harcamayı savunur ', 'b) Poor Dad güvenli bir işte çalışmayı, Rich Dad risk alarak yatırım yapmayı önerir', ' c) Poor Dad borç almayı, Rich Dad varlık satmayı tercih eder ', 'd) Poor Dad zenginliği miras almayı, Rich Dad çalışmayı savunur', '2', 'Açıklama: Kitapta, Poor Dad’ın geleneksel bir işten maaş alarak güvenli bir hayat sürmeyi savunduğu, Rich Dad’ın ise risk alarak (örneğin, iş kurma veya yatırım yapma) zenginlik yaratmanın daha etkili olduğu görüşünü benimsediği anlatılır. Bu, kitabın ana temalarından biridir.'),
(306, 229, 'Bir işletme, 80/20 İlkesi’ni uygularken hangi stratejiyi izlemelidir? ', 'a) Ürün yelpazesini genişletmek ', 'b) En kârlı yüzde 20’lik ürüne odaklanmak ', 'c) Tüm müşterilere eşit hizmet sunmak ', 'd) Reklam bütçesini her alanda artırmak', '2', 'Doğru Cevap: b) En kârlı yüzde 20’lik ürüne odaklanmak\nAçıklama: Kitapta, bir işletmenin kârının büyük bir kısmının (yüzde 80) ürün yelpazesinin sadece yüzde 20’sinden geldiği vurgulanır. Bu yüzde 20’ye odaklanarak kaynaklar optimize edilir ve verimlilik artar, örneğin yazarın elektronik şirketi örneğinde olduğu gibi.\n'),
(307, 229, 'Günlük hayatta 80/20 düşüncesi nasıl uygulanabilir? ', 'a) Tüm arkadaşlarla eşit zaman geçirmek ', 'b) Mutluluğun yüzde 80’ini sağlayan yüzde 20’lik ilişkilere odaklanmak ', 'c) Her aktiviteye aynı önemi vermek ', 'd) Zamanı sadece iş için kullanmak', '2', 'Doğru Cevap: b) Mutluluğun yüzde 80’ini sağlayan yüzde 20’lik ilişkilere odaklanmak\nAçıklama: 80/20 düşüncesi, kişisel hayatta nicelikten çok niteliğe odaklanmayı önerir. Kitapta, ilişkilerinizin yüzde 20’sinin mutluluğunuzun yüzde 80’ini sağladığı belirtilir ve bu değerli ilişkileri derinleştirmek önerilir.\n'),
(308, 229, '80/20 İlkesi’nin temel mesajı nedir? ', 'a) Her çaba aynı ödülü getirir ', 'b) Girdilerin yüzde 20’si sonuçların yüzde 80’ini üretir', ' c) Dengeli bir çaba her zaman en iyisidir ', 'd) Az çalışmak her zaman yeterlidir', '2', 'Doğru Cevap: b) Girdilerin yüzde 20’si sonuçların yüzde 80’ini üretir\nAçıklama: Kitabın ana teması, çabaların ve sonuçların dengesiz bir ilişki içinde olduğudur. Bu ilke, verimliliği artırmak için az ama etkili çabaya odaklanmayı öğretir ve işten kişisel hayata kadar her alanda uygulanabilir.\n'),
(309, 229, '80/20 İlkesi\'ne göre, iş sonuçlarının yüzde 80’i hangi oranda çaba ile elde edilir? ', 'a) Çabanın yüzde 50’si ', 'b) Çabanın yüzde 80’i ', 'c) Çabanın yüzde 20’si ', 'd) Çabanın yüzde 100’ü', '3', 'Doğru Cevap: c) Çabanın yüzde 20’si\nAçıklama: 80/20 İlkesi, iş sonuçlarının yaklaşık yüzde 80’inin çabanızın sadece yüzde 20’sinden geldiğini belirtir. Bu, çabalarınızın çoğunun verimsiz olduğunu ve odaklanmanın daha az ama etkili çalışmalara kaydırılması gerektiğini öğretir.\n'),
(310, 229, '80/20 İlkesi’ne göre, zaman yönetimi yerine neye odaklanmalısınız? ', 'a) Daha fazla görev sığdırmak ', 'b) Başarının yüzde 80’ini üreten yüzde 20’lik görevlere öncelik vermek ', 'c) Tüm görevleri aynı anda tamamlamak ', 'd) Günlük planı doldurmak', '2', 'Doğru Cevap: b) Başarının yüzde 80’ini üreten yüzde 20’lik görevlere öncelik vermek\nAçıklama: Kitapta, geleneksel zaman yönetiminin yerine “zaman devrimi” önerilir. Bu, verimsiz görevler yerine en etkili yüzde 20’lik işlere odaklanarak zamanı daha verimli kullanmayı sağlar, örneğin yazarın danışmanlık firması örneğinde olduğu gibi.\n'),
(311, 230, '1.	Zenginlik seviyemizi en çok ne belirler?', ' a) İş stratejilerimiz ve finansal bilgilerimiz', ' b) Şansımız ve kaderimiz', ' c) Bilinçaltımızdaki düşünce kalıpları', ' d) Yatırım yapma becerilerimiz', '3', 'Doğru Cevap: c) Bilinçaltımızdaki düşünce kalıpları\nAçıklama: Kitap, gelirimizin ve zenginlik seviyemizin, becerilerden veya şanstan çok, çocuklukta bilinçaltımıza kazınan düşünce kalıplarına bağlı olduğunu vurguluyor.\n'),
(312, 230, '2.	Ebeveynlerimizin para hakkındaki tutumları bizi nasıl etkiler?', ' a) Hiçbir etkisi olmaz', ' b) Finansal planımızı şekillendirir', ' c) Sadece kısa vadeli bir etki yapar ', 'd) İş seçimlerimizi belirler', '2', 'Doğru Cevap: b) Finansal planımızı şekillendirir\nAçıklama: Ebeveynlerimizin para hakkında söyledikleri ve davranışları, zihnimizde kalıcı bir para planı oluşturur ve yetişkinlikte para ile ilişkimizi doğrudan etkiler.\n'),
(313, 230, '5.	Zengin insanlar finansal hayatlarında neyi kontrol eder? ', 'a) Şanslarını ', 'b) Kendi finansal hayatlarını ', 'c) Başkalarının kararlarını ', 'd) Ekonomik durumu', '2', 'Doğru Cevap: b) Kendi finansal hayatlarını\nAçıklama: Zengin insanlar, finansal hayatlarının kontrolünün kendilerinde olduğunu bilir ve başkalarına bağımlı olmaz.\n'),
(314, 230, '4.	Finansal başarı için ilk adım nedir? ', 'a) Daha fazla para kazanmak ', 'b) Düşünce kalıplarını fark etmek', ' c) Yeni bir iş kurmak ', 'd) Tasarruf yapmak', '2', 'Doğru Cevap: b) Düşünce kalıplarını fark etmek\nAçıklama: Kitap, finansal başarının ilk adımının, bilinçsiz düşünce kalıplarını fark etmek ve bunları değiştirmek olduğunu belirtiyor.\n'),
(315, 230, '3.	Zenginlik termostatı düşük olan insanlar ne yapar? ', 'a) Ellerine geçen parayı biriktirir ', 'b) Hemen harcar ', 'c) Yatırım yapar ', 'd) Parayı güvenli bir yerde saklar', '2', 'Doğru Cevap: b) Hemen harcar\nAçıklama: Termostatı düşük olanlar, bilinçaltlarının etkisiyle ellerine geçen fazla parayı hızla harcar ve zenginliklerini koruyamaz\n'),
(316, 231, '', '', '', '', '', '1', ''),
(317, 232, '', '', '', '', '', '1', ''),
(318, 233, 'q', 'b', 'c', 'd', 'e', '2', 'test explanation'),
(319, 234, 'q', 'b', 'c', 'd', 'e', '2', 'test explanation'),
(320, 235, 'q', 'b', 'c', 'd', 'e', '2', 'test explanation'),
(321, 236, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(322, 237, 'What is a habit?', 'A repeated action', 'A one-time event', 'A conscious decision', 'A reflex', '1', ''),
(323, 238, 'Alışkanlık oluşum sürecinin doğru sıralaması aşağıdakilerden hangisidir? ', 'A) Arzu → Ödül → Tepki → İpucu', ' B) İpucu → Arzu → Tepki → Ödül ', 'C) Tepki → İpucu → Arzu → Ödül ', 'D) Ödül → İpucu → Tepki → Arzu', '2', 'Doğru Cevap: B\nAçıklama: James Clear’a göre her alışkanlık dört aşamadan oluşur: İpucu (tetikleyici), arzu, tepki (davranış) ve ödül. Bu sıra hem iyi hem kötü alışkanlıklar için geçerlidir.\n'),
(324, 238, 'James Clear’a göre küçük alışkanlıkların gücünü en iyi açıklayan örnek aşağıdakilerden hangisidir?', ' A) Bir günde 5 kilo vermek için yoğun diyet yapmak ', 'B) Her gün 20 dakika koşmak ve zamanla daha fit hale gelmek', ' C) Yeni bir dil öğrenmek için sadece tatilde çalışmak ', 'D) Spor salonuna bir kez gidip uzun süre ara vermek', '2', 'Doğru Cevap: B\nAçıklama: Kitapta, küçük ve tekrarlanan davranışların zamanla büyük sonuçlara yol açacağı vurgulanıyor. Her gün 20 dakika koşmak, kısa vadede değişim yaratmasa da uzun vadede kalıcı faydalar sağlar.\n________________________________________\n'),
(325, 238, '5. Steven Luby’nin Karaçi’de yaptığı çalışmanın ana çıkarımı nedir? ', 'A) Sağlık bilgisinin tek başına davranış değişikliğine yol açmadığı', ' B) İnsanların yalnızca ekonomik teşviklerle motive olduğu ', 'C) Tatmin edici hale getirilen davranışların daha kolay alışkanlığa dönüştüğü ', 'D) Alışkanlık sözleşmelerinin sağlık alanında etkisiz olduğu', '3', 'Doğru Cevap: C\nAçıklama: Luby, sabunu kolay köpüren ve hoş kokulu hale getirerek el yıkamayı tatmin edici bir deneyime dönüştürdü. Böylece hijyen davranışı hızla kalıcı bir alışkanlığa dönüştü.\n\n'),
(326, 238, '3. “Baştan çıkarma paketleme” yöntemi neyi amaçlar? ', 'A) Kötü alışkanlıkları ortadan kaldırmak ', 'B) Önemli ama çekici olmayan bir davranışı keyifli bir davranışla birleştirmek ', 'C) Alışkanlıkların ipuçlarını ortadan kaldırmak', ' D) Yeni alışkanlıkları yalnızca kısa vadeli hedeflere bağlamak', '2', 'Doğru Cevap: B\nAçıklama: Baştan çıkarma paketleme, yapılması gereken ama keyifli bulunmayan bir eylemi, doğal olarak hoşlandığınız bir eylemle eşleştirme yöntemidir. Örneğin egzersiz yaparken sevdiğiniz bir diziyi izlemek.\n'),
(327, 238, '. İki dakika kuralının temel amacı nedir? ', 'A) Alışkanlıkları olabildiğince zorlaştırmak ', 'B) Yeni alışkanlıkları uzun vadeli hedeflere bağlamak ', 'C) Yeni bir davranışı yönetilebilir ve başlanabilir hale getirmek ', 'D) Yalnızca kötü alışkanlıkları azaltmak', '3', 'Doğru Cevap: C\nAçıklama: İki dakika kuralı, her yeni alışkanlığı yalnızca iki dakikalık küçük bir versiyonla başlatmayı önerir. Amaç, başlama engelini ortadan kaldırmak ve küçük adımlarla büyük alışkanlıklar oluşturmaktır.\n'),
(328, 239, 'Üçüncü alışkanlıkta kullanılan “zaman yönetimi matrisi”nde, uzun vadeli başarı için en çok hangi bölgeye odaklanılmalıdır?  ', 'a) Birinci Bölge: Acil ve önemli görevler   ', 'b) İkinci Bölge: Önemli ama acil olmayan görevler', '   c) Üçüncü Bölge: Acil ama kritik olmayan görevler  ', ' d) Dördüncü Bölge: Ne acil ne de önemli görevler  ', '2', 'Doğru Cevap:** b) İkinci Bölge: Önemli ama acil olmayan görevler  \n**Açıklama:** İkinci Bölge, uzun vadeli projelere odaklanarak krizleri önler ve verimliliği artırır.\n'),
(329, 239, 'Birinci alışkanlık olan “Proaktif Olun” neyi vurgular?   ', 'a) Her durumu kontrol etme gücüne sahip olduğumuzu   ', ' b) Dış koşullara tepki vermeden önce durup kendi yanıtımızı seçebileceğimizi  ', 'c) Sorunların kök nedenlerini görmezden gelip hızlı çözümler üretmemizi   ', 'd) Hayvanlar gibi önceden programlanmış tepkiler vermemizi  ', '2', 'Doğru Cevap:** b) Dış koşullara tepki vermeden önce durup kendi yanıtımızı seçebileceğimizi  \n**Açıklama:** Proaktiflik, öz farkındalıkla tepkiyi seçme özgürlüğünü ifade eder; Viktor Frankl örneği bunu destekler.\n'),
(330, 239, 'Stephen Covey’nin “karakter etiği” paradigması, başarının temelinde neyin olduğunu savunur?  ', ' a) Doğru konuşma tekniklerinin ve görevlerin tamamlanmasının ', '  b) Değişmeyen evrensel ilkelerin ve iç karakterin   ', 'c) Çevresel koşulların ve dış etkilerin   ', 'd) Genetik yapının ve ebeveyn etkisinin  ', '2', 'Doğru Cevap:** b) Değişmeyen evrensel ilkelerin ve iç karakterin  \n**Açıklama:** Covey, “kişilik etiği”nin yüzeysel olduğunu, gerçek başarının ise adalet, empati gibi ilkelere dayalı bir karakterle geldiğini söyler.\n'),
(331, 239, 'Altıncı alışkanlık olan “Sinerji Yaratın”ın temelinde yatan fikir nedir?    ', 'a) Bireylerin tek başına çalışarak daha iyi sonuçlar elde etmesi    ', 'b) Farklı insanların güçlü yönlerini birleştirerek bütünün parçalardan büyük olması ', 'c) Herkesin aynı fikirde olmasını sağlamak   ', 'd) Grup içinde yalnızca en yetkin kişinin liderlik yapması  ', '2', 'Doğru Cevap:** b) Farklı insanların güçlü yönlerini birleştirerek bütünün parçalardan büyük olması  \n**Açıklama:** Sinerji, iş birliğiyle ortaya çıkan yaratıcı gücü ifade eder; David Lilienthal örneği bunu gösterir.\n'),
(332, 239, 'Dördüncü alışkanlık olan “Kazan-Kazan Düşünün” hangi zihniyete dayanır?    ', 'a) Kıtlık zihniyetine; iyi şeylerin sınırlı olduğuna inanmaya  ', 'b) Bol bol zihniyetine; herkes için yeterince değer olduğuna inanmaya   ', 'c) Rekabet zihniyetine; birinin kazanması için diğerinin kaybetmesi gerektiğine  ', 'd) Bağımsızlık zihniyetine; yalnızca kendi çıkarlarını düşünmeye  ', '2', 'Doğru Cevap:** b) Bol bol zihniyetine; herkes için yeterince değer olduğuna inanmaya  \n**Açıklama:** Kazan-kazan, iş birliğini teşvik eder ve bol bol zihniyetiyle herkesin kazanabileceği sonuçlar arar.\n');

-- --------------------------------------------------------

--
-- Table structure for table `book_test_results`
--

CREATE TABLE `book_test_results` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `correct_answers` varchar(255) NOT NULL,
  `total_questions` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `attempt_number` varchar(255) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_test_results`
--

INSERT INTO `book_test_results` (`id`, `user_id`, `book_id`, `correct_answers`, `total_questions`, `status`, `attempt_number`, `created_at`) VALUES
(135, 225, 227, '1', '1', 'Completed Successfully', '1', '2025-07-17 12:03:26'),
(136, 223, 231, '0', '1', 'Completed', '1', '2025-07-18 11:56:18'),
(137, 223, 230, '5', '5', 'Completed Successfully', '1', '2025-07-18 11:59:32'),
(138, 223, 229, '0', '5', 'Completed', '1', '2025-07-18 12:01:44'),
(139, 238, 227, '1', '1', 'Completed Successfully', '1', '2025-07-23 08:33:17'),
(142, 243, 227, '1', '1', 'Completed Successfully', '1', '2025-08-08 08:06:06'),
(143, 223, 228, '5', '5', 'Completed Successfully', '1', '2025-08-11 13:33:10'),
(145, 223, 238, '5', '5', 'Completed Successfully', '1', '2025-08-12 15:33:56'),
(146, 223, 239, '5', '5', 'Completed Successfully', '1', '2025-08-12 18:23:00'),
(147, 244, 227, '1', '1', 'Completed Successfully', '1', '2025-08-13 06:03:50'),
(148, 245, 227, '0', '1', 'Completed', '1', '2025-08-26 04:48:11'),
(149, 245, 239, '2', '5', 'Completed', '1', '2025-08-26 04:57:08'),
(150, 245, 228, '1', '5', 'Completed', '1', '2025-08-26 05:06:44'),
(151, 245, 229, '2', '5', 'Completed', '1', '2025-08-26 05:38:21'),
(152, 245, 230, '2', '5', 'Completed', '1', '2025-08-26 06:03:51'),
(153, 245, 238, '3', '5', 'Completed', '1', '2025-08-26 06:37:21'),
(154, 246, 227, '0', '1', 'Completed', '1', '2025-08-26 07:35:08'),
(155, 246, 228, '3', '5', 'Completed', '1', '2025-08-26 07:50:42'),
(158, 223, 227, '1', '1', 'Completed Successfully', '1', '2025-08-27 19:31:38'),
(159, 248, 230, '4', '5', 'Completed Successfully', '1', '2025-08-27 19:38:15'),
(160, 248, 228, '5', '5', 'Completed Successfully', '1', '2025-08-27 19:39:54'),
(161, 248, 239, '5', '5', 'Completed Successfully', '1', '2025-08-27 19:45:48'),
(162, 249, 227, '1', '1', 'Completed Successfully', '1', '2025-08-29 07:48:57'),
(163, 249, 228, '2', '5', 'Completed', '1', '2025-08-29 07:50:12'),
(164, 249, 229, '2', '5', 'Completed', '1', '2025-08-29 12:47:04'),
(165, 249, 230, '2', '5', 'Completed', '1', '2025-08-29 13:04:34'),
(166, 249, 239, '0', '5', 'Completed', '1', '2025-08-29 13:16:10'),
(167, 249, 238, '3', '5', 'Completed', '1', '2025-08-29 16:32:39'),
(168, 250, 230, '4', '5', 'Completed Successfully', '1', '2025-09-01 13:49:37'),
(169, 256, 231, '0', '1', 'Completed', '1', '2025-09-06 09:30:27'),
(170, 256, 230, '4', '5', 'Completed Successfully', '1', '2025-09-06 09:31:54'),
(171, 236, 238, '5', '5', 'Completed Successfully', '1', '2025-10-14 15:00:55'),
(172, 236, 229, '5', '5', 'Completed Successfully', '1', '2025-10-15 19:48:31');

-- --------------------------------------------------------

--
-- Table structure for table `commission`
--

CREATE TABLE `commission` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `earned_by` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `commission`
--

INSERT INTO `commission` (`id`, `user_id`, `earned_by`, `amount`, `status`, `timestamp`) VALUES
(25, 216, 'gautam@gmail.com', '269.8', 'pending', '2025-06-27 08:07:44'),
(26, 217, 'sagar@gmail.com', '365', 'pending', '2025-06-27 08:09:36'),
(27, 217, 'vishal@gmail.com', '89.8', 'pending', '2025-06-27 09:20:02'),
(28, 223, 'seynep@hotmail.com', '89.8', 'pending', '2025-07-11 15:59:47'),
(29, 253, 'dev@gmail.com', '89.8', 'pending', '2025-09-03 08:03:32'),
(30, 257, 'newpromo2@gmail.com', '89.8', 'pending', '2025-09-10 06:15:52'),
(31, 256, 'mahmuttuncer@hotmail.com', '89.8', 'pending', '2025-10-28 18:30:02'),
(32, 261, 'khushi@example.com', '89.8', 'pending', '2025-10-30 07:16:50'),
(33, 256, 'devrim@hotmail.com', '89.8', 'pending', '2025-10-31 08:36:04'),
(34, 256, 'devrim@hotmail.com', '89.8', 'pending', '2025-10-31 08:36:04'),
(35, 266, 'rashi@gmail.com', '89.8', 'pending', '2025-11-18 10:42:13'),
(36, 268, 'lakhan@example.com', '89.8', 'pending', '2025-11-19 13:01:18'),
(37, 256, 'sermin@hotmail.com', '365', 'pending', '2025-11-19 18:03:01'),
(38, 266, 'dipanshu@gmail.com', '89.8', 'pending', '2025-11-20 07:50:30'),
(39, 272, 'monakshi@example.com', '89.8', 'pending', '2025-11-20 11:13:31'),
(40, 272, 'yash@exampel.com', '89.8', 'pending', '2025-11-20 11:36:28'),
(41, 275, 'aadesh@exampel.com', '89.8', 'pending', '2025-11-20 11:54:39'),
(42, 277, 'promo21@gmail.com', '89.8', 'pending', '2025-12-01 10:13:07'),
(43, 279, 'kapil@gmail.com', '89.8', 'pending', '2025-12-09 06:47:39'),
(44, 279, 'deepika@gmail.com', '89.8', 'pending', '2025-12-09 11:21:13'),
(45, 279, 'dika@example.com', '89.8', 'pending', '2025-12-09 12:23:08'),
(46, 279, 'vighan@example.com', '89.8', 'pending', '2025-12-09 12:28:54'),
(47, 279, 'gopal@gmail.com', '89.8', 'pending', '2025-12-09 12:48:41'),
(48, 279, 'ganibhai@gmail.com', '89.8', 'pending', '2025-12-09 13:10:04'),
(49, 250, 'dursun@gmail.com', '89.8', 'pending', '2026-02-14 17:36:07'),
(50, 293, 'trump@gmail.com', '99.8', 'pending', '2026-03-12 11:45:14');

-- --------------------------------------------------------

--
-- Table structure for table `progress_tracking`
--

CREATE TABLE `progress_tracking` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `books_completed` varchar(255) NOT NULL DEFAULT '0',
  `email_sent` varchar(255) NOT NULL DEFAULT '0',
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `progress_tracking`
--

INSERT INTO `progress_tracking` (`id`, `user_id`, `books_completed`, `email_sent`, `timestamp`) VALUES
(49, 216, '2', '0', '2025-07-03 13:26:05'),
(50, 219, '0', '0', '2025-06-27 08:10:57'),
(51, 220, '1', '0', '2025-06-27 09:23:46'),
(52, 222, '0', '0', '2025-06-30 15:36:21'),
(53, 223, '7', '0', '2025-08-27 19:31:38'),
(54, 224, '0', '0', '2025-07-05 09:22:04'),
(55, 225, '1', '0', '2025-07-17 12:03:26'),
(56, 226, '2', '0', '2025-07-07 07:38:52'),
(57, 227, '0', '0', '2025-07-07 06:24:52'),
(58, 228, '0', '0', '2025-07-07 06:26:30'),
(59, 229, '0', '0', '2025-07-07 06:27:46'),
(60, 230, '2', '0', '2025-07-07 08:07:49'),
(61, 232, '0', '0', '2025-07-07 06:57:12'),
(62, 233, '0', '0', '2025-07-07 07:51:55'),
(63, 234, '0', '0', '2025-07-07 09:42:28'),
(64, 235, '0', '0', '2025-07-10 21:19:40'),
(65, 236, '2', '0', '2025-10-15 19:48:31'),
(66, 237, '0', '0', '2025-07-23 08:02:57'),
(67, 238, '1', '0', '2025-07-23 08:33:17'),
(68, 240, '0', '0', '2025-08-02 17:08:29'),
(69, 241, '0', '0', '2025-08-05 07:38:38'),
(70, 242, '0', '0', '2025-08-08 07:12:06'),
(71, 243, '1', '0', '2025-08-08 08:06:07'),
(72, 244, '1', '0', '2025-08-13 06:03:50'),
(73, 245, '0', '0', '2025-08-26 04:45:43'),
(74, 246, '0', '0', '2025-08-26 07:32:17'),
(75, 247, '0', '0', '2025-08-26 08:18:32'),
(76, 248, '3', '0', '2025-08-27 19:45:48'),
(77, 249, '1', '0', '2025-08-29 07:48:57'),
(78, 250, '1', '0', '2025-09-01 13:49:37'),
(79, 251, '0', '0', '2025-09-02 18:52:09'),
(80, 252, '0', '0', '2025-09-03 07:15:10'),
(81, 253, '0', '0', '2025-09-03 07:32:13'),
(82, 254, '0', '0', '2025-09-03 08:03:32'),
(83, 255, '0', '0', '2025-09-03 17:19:28'),
(84, 256, '1', '0', '2025-09-06 09:31:54'),
(85, 257, '0', '0', '2025-09-10 06:14:15'),
(86, 258, '0', '0', '2025-09-10 06:15:52'),
(87, 259, '0', '0', '2025-10-08 11:45:43'),
(88, 260, '0', '0', '2025-10-28 18:30:02'),
(89, 261, '0', '0', '2025-10-30 07:14:51'),
(90, 262, '0', '0', '2025-10-30 07:16:50'),
(91, 263, '0', '0', '2025-10-31 08:36:04'),
(92, 265, '0', '0', '2025-11-17 10:56:18'),
(93, 266, '0', '0', '2025-11-18 10:40:06'),
(94, 267, '0', '0', '2025-11-18 10:42:13'),
(95, 268, '0', '0', '2025-11-19 13:00:07'),
(96, 269, '0', '0', '2025-11-19 13:01:18'),
(97, 271, '0', '0', '2025-11-20 07:50:32'),
(98, 272, '0', '0', '2025-11-20 11:12:17'),
(99, 273, '0', '0', '2025-11-20 11:13:32'),
(100, 274, '0', '0', '2025-11-20 11:36:30'),
(101, 275, '0', '0', '2025-11-20 11:53:51'),
(102, 276, '0', '0', '2025-11-20 11:54:40'),
(103, 277, '0', '0', '2025-12-01 09:32:27'),
(104, 278, '0', '0', '2025-12-01 10:13:08'),
(105, 279, '0', '0', '2025-12-09 06:43:14'),
(106, 280, '0', '0', '2025-12-09 06:47:39'),
(107, 281, '0', '0', '2025-12-09 11:21:13'),
(108, 282, '0', '0', '2025-12-09 11:55:20'),
(109, 283, '0', '0', '2025-12-09 12:05:51'),
(110, 284, '0', '0', '2025-12-09 12:08:57'),
(111, 285, '0', '0', '2025-12-09 12:15:40'),
(112, 286, '0', '0', '2025-12-09 12:23:08'),
(113, 287, '0', '0', '2025-12-09 12:28:54'),
(114, 288, '0', '0', '2025-12-09 12:48:41'),
(115, 289, '0', '0', '2025-12-09 13:10:04'),
(116, 290, '0', '0', '2025-12-09 20:34:57'),
(117, 291, '0', '0', '2025-12-10 09:58:13'),
(118, 292, '0', '0', '2026-02-14 17:36:07'),
(119, 293, '0', '0', '2026-03-12 11:43:02'),
(120, 294, '0', '0', '2026-03-12 11:45:14');

-- --------------------------------------------------------

--
-- Table structure for table `promocode`
--

CREATE TABLE `promocode` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `promocode` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `promocode`
--

INSERT INTO `promocode` (`id`, `admin_id`, `promocode`, `user_id`, `status`, `timestamp`) VALUES
(131, 1, 'KRI6616', 216, 'active', '2025-06-27 06:00:59'),
(132, 1, 'GAU2720', 217, 'active', '2025-06-27 08:07:44'),
(133, 1, 'SAG4631', 218, 'active', '2025-06-27 08:09:36'),
(134, 1, 'RIT3958', 219, 'active', '2025-06-27 08:10:57'),
(135, 1, 'VIS1852', 220, 'active', '2025-06-27 09:20:02'),
(136, 1, 'ANK6643', 221, 'active', '2025-06-27 10:48:03'),
(137, 1, 'ISM3371', 222, 'active', '2025-06-30 15:36:21'),
(138, 1, 'ISM1656', 223, 'active', '2025-07-03 12:28:03'),
(139, 1, 'RAM1630', 224, 'active', '2025-07-05 09:22:04'),
(140, 1, 'SER1990', 225, 'active', '2025-07-05 16:17:58'),
(141, 1, 'STU1786', 226, 'active', '2025-07-07 06:19:34'),
(142, 1, 'STU5952', 227, 'active', '2025-07-07 06:24:52'),
(143, 1, 'STU3038', 228, 'active', '2025-07-07 06:26:30'),
(144, 1, 'STU8715', 229, 'active', '2025-07-07 06:27:46'),
(145, 1, 'JOH6370', 230, 'active', '2025-07-07 06:34:45'),
(146, 1, 'STU4565', 231, 'active', '2025-07-07 06:48:53'),
(147, 1, 'STU9932', 232, 'active', '2025-07-07 06:57:12'),
(148, 1, 'JOH7036', 233, 'active', '2025-07-07 07:51:55'),
(149, 1, 'JOH5827', 234, 'active', '2025-07-07 09:42:28'),
(150, 1, 'ZEL9206', 235, 'active', '2025-07-10 21:19:40'),
(151, 1, 'ZEY5252', 236, 'active', '2025-07-11 15:59:48'),
(152, 1, 'ALE5259', 237, 'active', '2025-07-23 08:02:57'),
(153, 1, 'KUN3663', 238, 'active', '2025-07-23 08:04:21'),
(154, 1, 'DEM3483', 239, 'active', '2025-07-31 09:40:41'),
(155, 1, 'TAN1698', 240, 'active', '2025-08-02 17:08:29'),
(156, 1, 'GAU9438', 241, 'active', '2025-08-05 07:38:38'),
(157, 1, 'LAK5477', 242, 'active', '2025-08-08 07:12:06'),
(158, 1, 'LAK2948', 243, 'active', '2025-08-08 08:04:26'),
(159, 1, 'CHA9762', 244, 'active', '2025-08-13 05:50:41'),
(160, 1, 'GAU5518', 245, 'active', '2025-08-26 04:45:43'),
(161, 1, 'AMA8395', 246, 'active', '2025-08-26 07:32:17'),
(162, 1, 'AJA8559', 247, 'active', '2025-08-26 08:18:32'),
(163, 1, 'HUS2916', 248, 'active', '2025-08-27 19:34:09'),
(164, 1, 'VAR1341', 249, 'active', '2025-08-29 07:46:48'),
(165, 1, 'ZEY3252', 250, 'active', '2025-09-01 08:52:27'),
(166, 1, 'SHA6687', 251, 'active', '2025-09-02 18:52:09'),
(167, 1, 'DEV6036', 252, 'active', '2025-09-03 07:15:10'),
(168, 1, 'DEV6618', 253, 'active', '2025-09-03 07:32:13'),
(169, 1, 'DEV5158', 254, 'active', '2025-09-03 08:03:32'),
(170, 1, 'DEN9224', 255, 'active', '2025-09-03 17:19:28'),
(171, 1, 'HAF2954', 256, 'active', '2025-09-06 08:41:34'),
(172, 1, 'NEW7715', 257, 'active', '2025-09-10 06:14:15'),
(173, 1, 'NEW7900', 258, 'active', '2025-09-10 06:15:52'),
(174, 1, 'LAL6319', 259, 'active', '2025-10-08 11:45:43'),
(175, 1, 'MAH6107', 260, 'active', '2025-10-28 18:30:02'),
(176, 1, 'ANK1895', 261, 'active', '2025-10-30 07:14:51'),
(177, 1, 'KHU8279', 262, 'active', '2025-10-30 07:16:50'),
(178, 1, 'DEV3157', 263, 'active', '2025-10-31 08:36:04'),
(179, 1, 'FGF7108', 265, 'active', '2025-11-17 10:56:18'),
(180, 1, 'VIS7929', 266, 'active', '2025-11-18 10:40:06'),
(181, 1, 'RAS6249', 267, 'active', '2025-11-18 10:42:13'),
(182, 1, 'RAJ5626', 268, 'active', '2025-11-19 13:00:07'),
(183, 1, 'LAK5672', 269, 'active', '2025-11-19 13:01:18'),
(184, 1, 'SER2144', 270, 'active', '2025-11-19 18:03:01'),
(185, 1, 'DIP7298', 271, 'active', '2025-11-20 07:50:32'),
(186, 1, 'SON7152', 272, 'active', '2025-11-20 11:12:17'),
(187, 1, 'MIN9199', 273, 'active', '2025-11-20 11:13:32'),
(188, 1, 'YAS8559', 274, 'active', '2025-11-20 11:36:29'),
(189, 1, 'VIS1883', 275, 'active', '2025-11-20 11:53:51'),
(190, 1, 'AAD9578', 276, 'active', '2025-11-20 11:54:40'),
(191, 1, 'GAU1540', 277, 'active', '2025-12-01 09:32:27'),
(192, 1, 'PRO3324', 278, 'active', '2025-12-01 10:13:08'),
(193, 1, 'SAI1877', 279, 'active', '2025-12-09 06:43:14'),
(194, 1, 'KAP8016', 280, 'active', '2025-12-09 06:47:39'),
(195, 1, 'DEE9719', 281, 'active', '2025-12-09 11:21:13'),
(196, 1, 'NAT5747', 282, 'active', '2025-12-09 11:55:20'),
(197, 1, 'SHR6943', 283, 'active', '2025-12-09 12:05:51'),
(198, 1, 'NIT2966', 284, 'active', '2025-12-09 12:08:57'),
(199, 1, 'TEE6625', 285, 'active', '2025-12-09 12:15:40'),
(200, 1, 'DIK2714', 286, 'active', '2025-12-09 12:23:08'),
(201, 1, 'VIG9860', 287, 'active', '2025-12-09 12:28:54'),
(202, 1, 'GOP1496', 288, 'active', '2025-12-09 12:48:41'),
(203, 1, 'GAN5973', 289, 'active', '2025-12-09 13:10:04'),
(204, 1, 'FEY4398', 290, 'active', '2025-12-09 20:34:57'),
(205, 1, 'JIG3758', 291, 'active', '2025-12-10 09:58:13'),
(206, 1, 'ABD9971', 292, 'active', '2026-02-14 17:36:07'),
(207, 1, 'ALS7491', 293, 'active', '2026-03-12 11:43:02'),
(208, 1, 'TRU1467', 294, 'active', '2026-03-12 11:45:14');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `book_id` int(11) DEFAULT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(255) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `book_id`, `rating`, `comment`, `created_at`, `updated_at`, `status`) VALUES
(40, 238, 227, 0, 'fgfggg', '2025-07-23 08:31:43', '2025-10-31 08:20:35', 'rejected'),
(42, 250, 230, 0, 'good book ', '2025-09-01 13:52:06', '2025-10-13 10:32:08', 'approved');

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `plan_name` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT '0',
  `original_price` varchar(255) NOT NULL,
  `discount_applied` varchar(255) NOT NULL,
  `referred_by` int(11) DEFAULT NULL,
  `promocode` varchar(50) DEFAULT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `end_date` datetime NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `challenge_eligible` varchar(255) NOT NULL DEFAULT '0',
  `books_completed` varchar(255) NOT NULL DEFAULT '0',
  `remaining_days` int(11) DEFAULT 0,
  `shopier_link_normal` varchar(500) DEFAULT NULL,
  `shopier_link_discount` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `user_id`, `plan_name`, `amount`, `description`, `original_price`, `discount_applied`, `referred_by`, `promocode`, `start_date`, `end_date`, `is_active`, `challenge_eligible`, `books_completed`, `remaining_days`, `shopier_link_normal`, `shopier_link_discount`) VALUES
(1, 0, '30 Days', '499.00', '30 Day Challenge is only available for 1 Month Membership Plan.', '499.00', '1', 8, 'F7EBC922', '2025-03-11 12:56:38', '2025-04-11 18:26:38', 1, '0', '0', 0, 'https://www.shopier.com/smartlifeacademy/44117212', 'https://www.shopier.com/smartlifeacademy/44126052'),
(3, 0, '1 Year', '1999.00', '0', '1999.00', '0', NULL, 'FA7F71DC', '2025-03-11 13:36:51', '2026-03-11 19:06:51', 1, '0', '0', 0, 'https://www.shopier.com/smartlifeacademy/44117530', 'https://www.shopier.com/smartlifeacademy/44126358'),
(4, 0, '6 Months', '1399.00', '0', '1399.00', '1', 7, 'FC7D7F8E', '2025-03-11 12:04:34', '2025-09-11 17:34:34', 1, '0', '0', 0, 'https://www.shopier.com/smartlifeacademy/44117413', 'https://www.shopier.com/smartlifeacademy/44126248'),
(144, 216, '1 Month', '449', '0', '449', '0', NULL, 'KRI6616', '2025-06-27 06:00:59', '2025-07-27 11:30:59', 1, '0', '0', 30, NULL, NULL),
(145, 217, '6 Months', '1079.2', '0', '1349', '269.8', 216, 'GAU2720', '2025-06-27 08:07:44', '2025-12-27 08:07:44', 1, '0', '0', 183, NULL, NULL),
(146, 218, '1 Year', '1460', '0', '1825', '365', 217, 'SAG4631', '2025-06-27 08:09:36', '2026-06-27 08:09:36', 1, '0', '0', 365, NULL, NULL),
(147, 219, '1 Month', '449', '0', '449', '0', NULL, 'RIT3958', '2025-06-27 08:10:57', '2025-07-27 08:10:57', 1, '0', '0', 30, NULL, NULL),
(148, 220, '1 Month', '359.2', '0', '449', '89.8', 217, 'VIS1852', '2025-06-27 09:20:02', '2025-07-27 09:20:02', 1, '0', '0', 30, NULL, NULL),
(149, 221, '6 Months', '1349', '0', '1349', '0', NULL, 'ANK6643', '2025-06-27 10:48:03', '2025-12-27 10:48:03', 1, '0', '0', 183, NULL, NULL),
(150, 222, '1 Month', '449', '0', '449', '0', NULL, 'ISM3371', '2025-06-30 15:36:21', '2025-07-30 15:36:21', 1, '0', '0', 30, NULL, NULL),
(151, 223, '1 Month', '449', '0', '449', '0', NULL, 'ISM1656', '2025-07-03 12:28:04', '2025-08-03 12:28:04', 1, '0', '0', 31, NULL, NULL),
(152, 224, '1 Month', '449', '0', '449', '0', NULL, 'RAM1630', '2025-07-05 09:22:04', '2025-08-05 09:22:04', 1, '0', '0', 31, NULL, NULL),
(153, 225, '1 Month', '449', '0', '449', '0', NULL, 'SER1990', '2025-07-05 16:17:59', '2025-08-05 16:17:59', 1, '0', '0', 31, NULL, NULL),
(154, 226, '1 Month', '449', '0', '449', '0', NULL, 'STU1786', '2025-07-07 06:19:35', '2025-08-07 06:19:35', 1, '0', '0', 31, NULL, NULL),
(155, 227, '1 Month', '449', '0', '449', '0', NULL, 'STU5952', '2025-07-07 06:24:52', '2025-08-07 06:24:52', 1, '0', '0', 31, NULL, NULL),
(156, 228, '1 Month', '449', '0', '449', '0', NULL, 'STU3038', '2025-07-07 06:26:31', '2025-08-07 06:26:31', 1, '0', '0', 31, NULL, NULL),
(157, 229, '1 Month', '449', '0', '449', '0', NULL, 'STU8715', '2025-07-07 06:27:46', '2025-08-07 06:27:46', 1, '0', '0', 31, NULL, NULL),
(158, 230, '1 Month', '449', '0', '449', '0', NULL, 'JOH6370', '2025-07-07 06:34:46', '2025-08-07 06:34:46', 1, '0', '0', 31, NULL, NULL),
(159, 231, '1 Year', '1825', '0', '1825', '0', NULL, 'STU4565', '2025-07-07 06:48:53', '2026-07-07 06:48:53', 1, '0', '0', 365, NULL, NULL),
(160, 232, '1 Month', '449', '0', '449', '0', NULL, 'STU9932', '2025-07-07 06:57:12', '2025-08-07 06:57:12', 1, '0', '0', 31, NULL, NULL),
(161, 233, '1 Month', '449', '0', '449', '0', NULL, 'JOH7036', '2025-07-07 07:51:55', '2025-08-07 07:51:55', 1, '0', '0', 31, NULL, NULL),
(162, 234, '1 Month', '449', '0', '449', '0', NULL, 'JOH5827', '2025-07-07 09:42:29', '2025-08-07 09:42:29', 1, '0', '0', 31, NULL, NULL),
(163, 235, '1 Month', '449', '0', '449', '0', NULL, 'ZEL9206', '2025-07-10 21:19:40', '2025-08-10 21:19:40', 1, '0', '0', 31, NULL, NULL),
(164, 236, '1 Month', '359.2', '0', '449', '89.8', 223, 'ZEY5252', '2025-07-11 15:59:48', '2025-08-11 15:59:48', 1, '0', '0', 31, NULL, NULL),
(165, 237, '1 Month', '449', '0', '449', '0', NULL, 'ALE5259', '2025-07-23 08:02:58', '2025-08-23 08:02:58', 1, '0', '0', 31, NULL, NULL),
(166, 238, '1 Month', '449', '0', '449', '0', NULL, 'KUN3663', '2025-07-23 08:04:21', '2025-08-23 08:04:21', 1, '0', '0', 31, NULL, NULL),
(167, 239, '1 Year', '1825', '0', '1825', '0', NULL, 'DEM3483', '2025-07-31 09:40:41', '2026-07-31 09:40:41', 0, '0', '0', 365, NULL, NULL),
(168, 240, '1 Month', '449', '0', '449', '0', NULL, 'TAN1698', '2025-08-02 17:08:30', '2025-09-02 17:08:30', 1, '0', '0', 31, NULL, NULL),
(169, 241, '1 Month', '449', '0', '449', '0', NULL, 'GAU9438', '2025-08-05 07:38:38', '2025-09-05 07:38:38', 1, '0', '0', 31, NULL, NULL),
(170, 242, '1 Month', '449', '0', '449', '0', NULL, 'LAK5477', '2025-08-08 07:12:07', '2025-09-08 07:12:07', 1, '0', '0', 31, NULL, NULL),
(171, 243, '1 Month', '449', '0', '449', '0', NULL, 'LAK2948', '2025-08-08 13:34:26', '2025-09-08 13:34:26', 1, '0', '0', 31, NULL, NULL),
(172, 244, '1 Month', '449', '0', '449', '0', NULL, 'CHA9762', '2025-08-13 05:50:41', '2025-09-13 05:50:41', 1, '0', '0', 31, NULL, NULL),
(173, 245, '1 Month', '449', '0', '449', '0', NULL, 'GAU5518', '2025-08-26 04:45:43', '2025-09-26 04:45:43', 1, '0', '0', 31, NULL, NULL),
(174, 246, '1 Month', '449', '0', '449', '0', NULL, 'AMA8395', '2025-08-26 13:02:17', '2025-09-26 13:02:17', 1, '0', '0', 31, NULL, NULL),
(175, 247, '1 Month', '449', '0', '449', '0', NULL, 'AJA8559', '2025-08-26 08:18:32', '2025-09-26 08:18:32', 1, '0', '0', 31, NULL, NULL),
(176, 248, '1 Month', '449', '0', '449', '0', NULL, 'HUS2916', '2025-08-27 19:34:09', '2025-09-27 19:34:09', 1, '0', '0', 31, NULL, NULL),
(177, 249, '1 Month', '449', '0', '449', '0', NULL, 'VAR1341', '2025-08-29 07:46:49', '2025-09-29 07:46:49', 1, '0', '0', 31, NULL, NULL),
(178, 250, '1 Month', '449', '0', '449', '0', NULL, 'ZEY3252', '2025-09-01 08:52:27', '2025-10-01 08:52:27', 0, '0', '0', 30, NULL, NULL),
(179, 251, '1 Year', '1825', 'Upgraded plan with remaining days added', '1825.00', '0', NULL, 'FA7F71DC', '2025-09-02 18:52:09', '2026-10-02 18:54:56', 0, '1', '0', 395, NULL, NULL),
(180, 252, '1 Month', '449', '0', '449', '0', NULL, 'DEV6036', '2025-09-03 07:15:11', '2025-10-03 07:15:11', 0, '0', '0', 30, NULL, NULL),
(181, 253, '1 Month', '449', '0', '449', '0', NULL, 'DEV6618', '2025-09-03 07:32:13', '2025-10-03 07:32:13', 1, '0', '0', 30, NULL, NULL),
(182, 254, '1 Month', '359.2', '0', '449', '89.8', 253, 'DEV5158', '2025-09-03 08:03:32', '2025-10-03 08:03:32', 1, '0', '0', 30, NULL, NULL),
(183, 255, '1 Month', '449', '0', '449', '0', NULL, 'DEN9224', '2025-09-03 17:19:29', '2025-10-03 17:19:29', 1, '0', '0', 30, NULL, NULL),
(184, 256, '1 Month', '359.2', '0', '449', '89.8', 250, 'HAF2954', '2025-09-06 08:41:35', '2025-10-06 08:41:35', 0, '0', '0', 30, NULL, NULL),
(185, 257, '1 Month', '449', '0', '449', '0', NULL, 'NEW7715', '2025-09-10 06:14:15', '2025-10-10 06:14:15', 1, '0', '0', 30, NULL, NULL),
(186, 258, '1 Month', '359.2', '0', '449', '89.8', 257, 'NEW7900', '2025-09-10 06:15:52', '2025-10-10 06:15:52', 1, '0', '0', 30, NULL, NULL),
(187, 259, '1 Month', '449', '0', '449', '0', NULL, 'LAL6319', '2025-10-08 11:45:43', '2025-11-08 11:45:43', 1, '0', '0', 31, NULL, NULL),
(188, 260, '1 Month', '359.2', '0', '449', '89.8', 256, 'MAH6107', '2025-10-28 18:30:02', '2025-11-28 18:30:02', 1, '0', '0', 31, NULL, NULL),
(189, 261, '1 Month', '449', '0', '449', '0', NULL, 'ANK1895', '2025-10-30 07:14:51', '2025-11-30 07:14:51', 1, '0', '0', 31, NULL, NULL),
(190, 262, '1 Month', '359.2', '0', '449', '89.8', 261, 'KHU8279', '2025-10-30 07:16:51', '2025-11-30 07:16:51', 1, '0', '0', 31, NULL, NULL),
(191, 263, '1 Year', '1825', 'Upgraded plan with remaining days added', '1825.00', '0', NULL, 'FA7F71DC', '2025-10-31 08:36:05', '2026-12-01 08:37:45', 0, '1', '0', 396, NULL, NULL),
(192, 265, '1 Month', '449', '0', '449', '0', NULL, 'FGF7108', '2025-11-17 10:56:18', '2025-12-17 10:56:18', 1, '0', '0', 30, NULL, NULL),
(193, 266, '1 Year', '1460', 'Upgraded plan with remaining days added', '1825.00', '1', 266, 'VIS7929', '2025-11-18 10:40:07', '2026-12-18 12:56:43', 1, '1', '0', 394, NULL, NULL),
(194, 267, '1 Year', '1825', 'Upgraded plan with remaining days added', '1825.00', '0', NULL, 'FC7D7F8E', '2025-11-18 10:42:14', '2027-06-16 12:48:46', 1, '1', '0', 574, NULL, NULL),
(195, 268, '1 Month', '449', '0', '449', '0', NULL, 'RAJ5626', '2025-11-19 13:00:08', '2025-12-19 13:00:08', 1, '0', '0', 30, NULL, NULL),
(196, 269, '1 Year', '1460', 'Upgraded plan with remaining days added', '1825.00', '1', 269, 'LAK5672', '2025-11-19 13:01:19', '2027-06-17 13:06:05', 1, '1', '0', 575, NULL, NULL),
(197, 270, '1 Year', '1460', '0', '1825', '365', 256, 'SER2144', '2025-11-19 18:03:01', '2026-11-19 18:03:01', 0, '0', '0', 365, NULL, NULL),
(198, 271, '1 Year', '1460', 'Upgraded plan with remaining days added', '1825.00', '1', 266, 'VIS7929', '2025-11-20 13:20:32', '2027-06-18 13:26:42', 0, '1', '0', 575, NULL, NULL),
(199, 272, '1 Month', '449', '0', '449', '0', NULL, 'SON7152', '2025-11-20 16:42:17', '2025-12-20 16:42:17', 0, '0', '0', 30, NULL, NULL),
(200, 273, '1 Month', '359.2', '0', '449', '89.8', 272, 'MIN9199', '2025-11-20 16:43:32', '2025-12-20 16:43:32', 0, '0', '0', 30, NULL, NULL),
(201, 273, '6 Months', '1079.2', 'Upgraded plan - new subscription created', '1349.00', '1', 272, 'SON7152', '2025-11-20 11:19:29', '2026-06-18 16:49:29', 0, '0', '0', 210, NULL, NULL),
(202, 274, '1 Month', '359.2', '0', '449', '89.8', 272, 'YAS8559', '2025-11-20 17:06:29', '2025-12-20 17:06:29', 0, '0', '0', 30, NULL, NULL),
(203, 272, '6 Months', '1349', 'Upgraded plan - new subscription created', '1349.00', '0', NULL, 'FC7D7F8E', '2025-11-20 11:41:44', '2026-06-18 17:11:44', 0, '0', '0', 210, NULL, NULL),
(204, 272, '1 Year', '1825', 'Upgraded plan - new subscription created', '1825.00', '0', NULL, 'FA7F71DC', '2025-11-20 11:43:25', '2027-06-18 17:13:25', 1, '0', '0', 575, NULL, NULL),
(205, 274, '6 Months', '1079.2', 'Upgraded plan - new subscription created', '1349.00', '1', 272, 'SON7152', '2025-11-20 11:50:47', '2026-06-18 17:20:47', 1, '0', '0', 210, NULL, NULL),
(206, 275, '1 Month', '449', '0', '449', '0', NULL, 'VIS1883', '2025-11-20 17:23:51', '2025-12-20 17:23:51', 0, '0', '0', 30, NULL, NULL),
(207, 276, '6 Months', '359.2', '0', '449', '89.8', 275, 'AAD9578', '2025-11-20 17:24:40', '2025-12-20 17:24:40', 1, '0', '0', 31, NULL, NULL),
(208, 276, '6 Months', '1079.2', 'Upgraded plan - new subscription created', '1349.00', '1', 275, 'AAD9578', '2025-11-20 11:56:11', '2026-06-18 17:26:11', 1, '0', '0', 210, NULL, NULL),
(209, 277, '1 Month', '449', '0', '449', '0', NULL, 'GAU1540', '2025-12-01 15:02:27', '2026-01-01 15:02:27', 1, '0', '0', 31, NULL, NULL),
(210, 278, '1 Month', '359.2', '0', '449', '89.8', 277, 'PRO3324', '2025-12-01 15:43:08', '2026-01-01 15:43:08', 1, '0', '0', 31, NULL, NULL),
(211, 279, '6 Months', '449', '0', '449', '0', NULL, 'SAI1877', '2025-12-09 06:43:15', '2026-01-09 06:43:15', 0, '0', '0', 31, NULL, NULL),
(212, 280, '1 Month', '359.2', '0', '449', '89.8', 279, 'KAP8016', '2025-12-09 06:47:40', '2026-01-09 06:47:40', 1, '0', '0', 31, NULL, NULL),
(213, 279, '6 Months', '1349', 'Upgraded plan - new subscription created', '1349.00', '0', NULL, 'SAI1877', '2025-12-09 10:52:56', '2026-07-08 10:52:57', 0, '0', '0', 211, NULL, NULL),
(214, 281, '1 Month', '359.2', '0', '449', '89.8', 279, 'DEE9719', '2025-12-09 11:21:14', '2026-01-09 11:21:14', 1, '0', '0', 31, NULL, NULL),
(215, 282, '1 Month', '449', '0', '449', '0', NULL, 'NAT5747', '2025-12-09 11:55:20', '2026-01-09 11:55:20', 1, '0', '0', 31, NULL, NULL),
(216, 283, '1 Month', '449', '0', '449', '0', NULL, 'SHR6943', '2025-12-09 12:05:52', '2026-01-09 12:05:52', 1, '0', '0', 31, NULL, NULL),
(217, 284, '1 Month', '449', '0', '449', '0', NULL, 'NIT2966', '2025-12-09 12:08:58', '2026-01-09 12:08:58', 1, '0', '0', 31, NULL, NULL),
(218, 285, '1 Month', '449', '0', '449', '0', NULL, 'TEE6625', '2025-12-09 12:15:41', '2026-01-09 12:15:41', 0, '0', '0', 31, NULL, NULL),
(219, 286, '6 Months', '359.2', '0', '449', '89.8', 279, 'DIK2714', '2025-12-09 12:23:09', '2026-01-09 12:23:09', 0, '0', '0', 31, NULL, NULL),
(220, 287, '6 Months', '359.2', '0', '449', '89.8', 279, 'VIG9860', '2025-12-09 12:28:54', '2026-01-09 12:28:54', 0, '0', '0', 31, NULL, NULL),
(221, 288, '1 Month', '359.2', '0', '449', '89.8', 279, 'GOP1496', '2025-12-09 12:48:41', '2026-01-09 12:48:41', 1, '0', '0', 31, NULL, NULL),
(222, 289, '1 Month', '359.2', '0', '449', '89.8', 279, 'GAN5973', '2025-12-09 13:10:04', '2026-01-09 13:10:04', 1, '0', '0', 31, NULL, NULL),
(223, 290, '1 Month', '449', '0', '449', '0', NULL, 'FEY4398', '2025-12-09 20:34:57', '2026-01-09 20:34:57', 0, '0', '0', 31, NULL, NULL),
(224, 256, '1 Year', '1460', 'Upgraded plan - new subscription created', '1825.00', '1', 250, 'ZEY3252', '2025-12-09 20:40:44', '2026-12-09 20:40:45', 0, '0', '0', 365, NULL, NULL),
(225, 290, '6 Months', '1349', 'Upgraded plan - new subscription created', '1349.00', '0', NULL, 'FC7D7F8E', '2025-12-09 20:57:52', '2026-07-08 20:57:53', 1, '0', '0', 211, NULL, NULL),
(226, 291, '1 Month', '449', '0', '449', '0', NULL, 'JIG3758', '2025-12-10 09:58:14', '2026-01-10 09:58:14', 1, '0', '0', 31, NULL, NULL),
(227, 279, '1 Year', '1825', 'Upgraded plan - new subscription created', '1825.00', '0', NULL, 'FA7F71DC', '2025-12-10 10:05:20', '2027-07-09 10:05:20', 1, '0', '0', 576, NULL, NULL),
(228, 287, '6 Months', '1079.2', 'Upgraded plan - new subscription created', '1349.00', '1', 279, 'VIG9860', '2025-12-10 10:12:58', '2026-07-09 10:12:59', 0, '0', '0', 211, NULL, NULL),
(229, 287, '1 Year', '1460', 'Upgraded plan - new subscription created', '1825.00', '1', 279, 'SAI1877', '2025-12-10 10:27:53', '2027-07-09 10:27:54', 1, '0', '0', 576, NULL, NULL),
(230, 286, '6 Months', '1079.2', 'Upgraded plan - new subscription created', '1349.00', '1', 279, 'DIK2714', '2025-12-10 10:31:39', '2026-07-09 10:31:40', 0, '0', '0', 211, NULL, NULL),
(231, 286, '1 Year', '1460', 'Upgraded plan - new subscription created', '1825.00', '1', 279, 'SAI1877', '2025-12-10 10:46:32', '2027-07-09 10:46:33', 1, '0', '0', 576, NULL, NULL),
(232, 285, '6 Months', '1349', 'Upgraded plan - new subscription created', '1349.00', '0', NULL, 'FC7D7F8E', '2025-12-10 11:04:16', '2026-07-09 11:04:17', 0, '0', '0', 211, NULL, NULL),
(233, 285, '1 Year', '1825', 'Upgraded plan - new subscription created', '1825.00', '0', NULL, 'FA7F71DC', '2025-12-10 11:11:08', '2027-07-09 11:11:09', 1, '0', '0', 576, NULL, NULL),
(234, 250, '6 Months', '1349', 'Upgraded plan - new subscription created', '1349.00', '0', NULL, 'FC7D7F8E', '2025-12-15 16:20:56', '2026-06-13 16:20:56', 1, '0', '0', 180, NULL, NULL),
(235, 292, '1 Month', '359.2', '0', '449', '89.8', 250, 'ABD9971', '2026-02-14 17:36:07', '2026-03-14 17:36:07', 1, '0', '0', 28, NULL, NULL),
(236, 293, '1 Month', '449', '0', '449', '0', NULL, 'ALS7491', '2026-03-12 11:43:02', '2026-04-12 17:13:02', 1, '0', '0', 31, NULL, NULL),
(237, 294, '30 Days', '399.2', '0', '499', '99.8', 293, 'TRU1467', '2026-03-12 11:45:14', '2026-04-12 17:15:14', 1, '0', '0', 31, 'https://www.shopier.com/smartlifeacademy/44117212', 'https://www.shopier.com/smartlifeacademy/44126052');

-- --------------------------------------------------------

--
-- Table structure for table `test_scores`
--

CREATE TABLE `test_scores` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `score` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `userprogress`
--

CREATE TABLE `userprogress` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `progress_percentage` varchar(255) NOT NULL DEFAULT '0',
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL DEFAULT '0',
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `confirmpassword` varchar(255) NOT NULL DEFAULT '0',
  `phone_number` varchar(20) DEFAULT NULL,
  `whatsapp_number` varchar(20) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1,
  `promocode` varchar(255) NOT NULL,
  `last_login` timestamp NULL DEFAULT NULL,
  `referred_by` int(11) DEFAULT NULL,
  `is_logged_in` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `email`, `password`, `confirmpassword`, `phone_number`, `whatsapp_number`, `timestamp`, `is_active`, `promocode`, `last_login`, `referred_by`, `is_logged_in`) VALUES
(217, 'gautam', '0', 'gautam@gmail.com', '$2b$10$GuwU40XlxwTsLGGczR9Co.IqgtvOqCDbn6sluePq3DwRghUzr3Z2m', '123', NULL, NULL, '2025-06-28 06:07:44', 1, 'GAU2720', NULL, 216, 0),
(218, 'sagar', '0', 'sagar@gmail.com', '$2b$10$MHRloyEBSyR0GbrQsk90f.hu4aJmYgysDRykOPhtJ/wpM.1Rm2cw2', '123', NULL, NULL, '2025-06-27 08:09:36', 1, 'SAG4631', '2025-11-24 10:25:12', 217, 1),
(221, 'ankit', '0', 'ankit@gmail.com', '$2b$10$dJX9w.AQ2Y16GzcVc7hEiuTNkZlFmMjy2Q7ipxE1tAh0zYlaedBUa', 'ankit@123', NULL, NULL, '2025-06-27 10:48:03', 1, 'ANK6643', '2025-11-24 10:17:29', NULL, 0),
(223, 'ismail', '0', 'ismailkarasulu@hotmail.com', '$2b$10$tsCkk5/mv3i54gaxFq4TBOkw8x.aDAid3hA76g4g.86gWQDye2Hza', '123', NULL, NULL, '2025-07-03 12:28:03', 1, 'ISM1656', '2025-08-27 19:29:25', NULL, 0),
(224, 'ramesh', '0', 'ramesh@gmail.com', '$2b$10$YLe5VifnfcAENNDoqSUamOlJuqHq.ZpCO4vNDvt1xCWsS4WIbK/Na', '123', NULL, NULL, '2025-07-05 09:22:04', 1, 'RAM1630', '2025-07-05 09:53:47', NULL, 0),
(225, 'Serdar', '0', 'karasuluserdar10@gmail.com', '$2b$10$y6uGwBKdeavTCso/YR.MYufmCwLoZXx92J4iqkX94z1sMhGqk1NBm', '123', NULL, NULL, '2025-07-06 08:47:58', 1, 'SER1990', '2025-07-17 12:03:02', NULL, 1),
(226, 'student', '0', 'student@example.com', '$2b$10$BFvxuI0X2g6/zWyWu2gq4OeQgwjf1eFyUTyWBhSfOdciktdvF5hnq', '123', NULL, NULL, '2025-07-07 11:49:34', 1, 'STU1786', '2025-07-07 13:20:31', NULL, 0),
(227, 'student', '0', 'test@gmail.com', '$2b$10$BkpxLgOQDjaiLZAMDR50auciomSK1TC0ZBDKO45s2Xkl/wiVDIwAW', '123', NULL, NULL, '2025-07-07 06:24:52', 1, 'STU5952', '2025-07-07 06:25:46', NULL, 0),
(228, 'student2', '0', 'test2@gmail.com', '$2b$10$IWfaQjl4RMEcuJ4CP1K1WuZr4UbSkmtd5AMmiRq7G3xMyD.f8EBxq', '123', NULL, NULL, '2025-07-07 06:26:30', 1, 'STU3038', NULL, NULL, 0),
(229, 'student2', '0', 'test3@gmail.com', '$2b$10$BiSuFOOpVNI8TkKOL.glC.gD196xIDn63X.Tcpzm.pB916c05MHYq', '123', NULL, NULL, '2025-07-07 11:57:46', 1, 'STU8715', '2025-07-07 12:52:00', NULL, 0),
(230, 'John Snow', '0', 'test4@gmail.com', '$2b$10$WwFvM9FLDQMbiLx2/51Ti.3ZPagC.dWXv42kao/gy5eVNVPQcwTKy', '123', NULL, NULL, '2025-07-07 06:34:45', 1, 'JOH6370', '2025-07-07 08:17:23', NULL, 0),
(231, 'student2', '0', 'test6@gmail.com', '$2b$10$UeWc80GC6FvlzIYwvsLB1ejMYAevgpKvrR21qcT2h.X/7UjNLEI3W', '123', NULL, NULL, '2025-07-07 06:48:53', 1, 'STU4565', NULL, NULL, 0),
(232, 'student', '0', 'test8@gmail.com', '$2b$10$bfbGSQXT8nnQ0xKbSSJNlOdN/CniUNZBpkY58D4Z7h.spHhe9MOhq', '123', NULL, NULL, '2025-07-07 06:57:12', 1, 'STU9932', '2025-07-07 08:21:36', NULL, 0),
(233, 'John Snow', '0', 'admin1@gmail.com', '$2b$10$7yTgEBA6R1IXK6CLQj2WI.D0Kpzpu5nu.x1TZW/2zWlD6yCQqRLgq', '123', NULL, NULL, '2025-07-07 07:51:55', 1, 'JOH7036', NULL, NULL, 0),
(234, 'John Snow', '0', 'test9@gmail.com', '$2b$10$C7GbCyjccqlUlK9PLuH./e5/Pjdp1rCgHouVPh3dPMuoIOjW0o7IW', '123', NULL, NULL, '2025-07-07 09:42:28', 1, 'JOH5827', '2025-07-07 12:00:20', NULL, 0),
(235, 'Zeliha ', '0', 'Zelihakarasulu@hotmail.com', '$2b$10$OBy681FTNyc68DVxI6T4Ketn2EO1i5GqvNHDt6.6syPLqVDaDkYbS', '123', NULL, NULL, '2025-07-10 21:19:40', 1, 'ZEL9206', '2025-07-10 21:20:10', NULL, 1),
(236, 'zeynep', '0', 'seynep@hotmail.com', '$2b$10$g288RriQ6nIQDwRnj2Nhv.XQu6N51zUkhKdjwJuCyolyfsN3tGJbC', '123', NULL, NULL, '2025-07-11 15:59:47', 1, 'ZEY5252', '2025-10-16 15:03:20', 223, 1),
(237, 'alex', '0', 'alex@gmail.com', '$2b$10$UUBEIi2Of9ZB/H31ox5tZuBgUaSm.hO9gnz0rhwb8b4YQLuE6wRGa', 'alex', NULL, NULL, '2025-07-23 08:02:57', 1, 'ALE5259', NULL, NULL, 0),
(238, 'kundan', '0', 'kundan@gmail.com', '$2b$10$z1b5y2bu5F6leqaWU0.k6efOPxFjaPfUqM5kZ9PQhtBvVdmNeCd4S', 'kundan', NULL, NULL, '2025-07-23 08:04:21', 1, 'KUN3663', '2025-07-23 08:51:04', NULL, 0),
(239, 'demo', '0', 'demo@gmail.com', '$2b$10$UE2MpPra4KTuvaRlka.pUewSIzpm764CdpFQasf/9mGYq6sfNtZ0K', '1111', NULL, NULL, '2025-07-31 09:40:41', 0, 'DEM3483', '2025-07-31 13:46:57', NULL, 1),
(240, 'Tan Menlikli', '0', 'tan.menlikli@gmail.com', '$2b$10$vd9.O82lYlm.KPcjpoNI.Obej5AMIOI.XoTqiWJzE6iIjuYgK0A5C', 'Y123456Y', NULL, NULL, '2025-08-02 17:08:29', 1, 'TAN1698', '2025-08-02 17:08:52', NULL, 1),
(241, 'gautam', '0', 'gautam12@gmail.com', '$2b$10$ilHjipQeuakYOWkBzaeTFuKS7O28X2l/9MRkz2sA0RNOoN67PqVOu', '123', NULL, NULL, '2025-08-05 07:38:38', 1, 'GAU9438', '2025-08-05 07:38:48', NULL, 0),
(243, 'Lakhan Mandloi', '0', 'mandloilakhan5012@gmail.com', '$2b$10$ZbltlfwMdjeFfEleA4H8J.iRJcYDjxgt80BzKXHSYkaNSRmxcE8TK', '123', NULL, NULL, '2025-08-08 19:04:25', 1, 'LAK2948', '2025-08-08 12:36:06', NULL, 0),
(244, 'chandani', '0', 'chandani@gmail.com', '$2b$10$zjeb2BzLcrgYzG2HgqMy9eYlTT7pigE455x6aZk3vQzNaGbKxhxOi', '123', NULL, NULL, '2025-08-13 05:50:41', 1, 'CHA9762', '2025-08-13 06:02:55', NULL, 0),
(245, 'gautamtest123', '0', 'gautamtest123@example.com', '$2b$10$C0Hhrp1qAyXTBVWVL7Tmg.Whh5Omx5SRz1OfeNoF.Lrdha43XA1GG', '123', NULL, NULL, '2025-08-26 10:15:43', 1, 'GAU5518', '2025-08-29 07:43:13', NULL, 0),
(246, 'aman', '0', 'aman@example.com', '$2b$10$NPihEWg2j01Nfg46g3BGJ.D7d7PeqWaX02nB410DZY5kLd/SNWrbe', '123', NULL, NULL, '2025-08-26 07:32:17', 1, 'AMA8395', '2025-08-26 07:51:31', NULL, 0),
(248, 'huseyin celik', '0', 'huseyincelik@hotmail.com', '$2b$10$WfTPzRmAW8cyuNhPnIvUuuFLpfU5qQWKgYlo1eZ.6hTAwYU6yT356', 'huso', NULL, NULL, '2025-08-27 19:34:09', 1, 'HUS2916', '2025-08-27 19:36:15', NULL, 0),
(249, 'varsha', '0', 'varsha@gmail.com', '$2b$10$j4mvGLA696OEswQSVtFQqOU/pUWvn5mmokTk7IYQ5Th.VdzlbBWnu', '123', NULL, NULL, '2025-08-29 18:46:48', 1, 'VAR1341', '2025-09-01 12:15:15', NULL, 0),
(250, 'zeynep', '0', 'zeynepkara@hotmail.com', '$2b$10$WVAiC6.tBFgkRb.BqEkQi.x1hMTZfEb.E7GMe3t2.5/ei6DCa1csG', '123', NULL, NULL, '2025-09-01 08:52:27', 1, 'ZEY3252', '2026-02-14 17:48:30', NULL, 0),
(251, 'shahbaz', '0', 'shaikhshahbaz99705@gmail.com', '$2b$10$u8mztsTA2tCdykJHnOpECud.dYoI3Rc/wPawzuHSxTcCx6qdOhW7G', 'shaikhshahbaz99705@gmail.com', NULL, NULL, '2025-09-02 18:52:09', 0, 'SHA6687', '2025-09-02 19:18:00', NULL, 1),
(252, 'dev', '0', 'shahbazirfan99705@gmail.com', '$2b$10$BF4ssxcBrlWbo.Azk91uce7KfGvNjFRoT4aawIfzkrgi4yRs.3zMi', 'shahbazirfan99705@gmail.com', NULL, NULL, '2025-09-03 07:15:10', 0, 'DEV6036', '2025-09-03 09:58:41', NULL, 0),
(253, 'dev', '0', 'devtest@gmail.com', '$2b$10$Og7lMD6YbWxObe994Zljd.2nQUBkaYiNsHDjm7R62G.PlxW8NY6tK', 'devtest@gmail.com', NULL, NULL, '2025-09-03 07:32:13', 1, 'DEV6618', '2025-09-03 07:36:07', NULL, 0),
(254, 'dev', '0', 'dev@gmail.com', '$2b$10$cCmSF0YUvh76.XTdRQFlb.ExTvf7rxaBRxrRiimnGLtBxfyyuvt82', 'dev@gmail.com', NULL, NULL, '2025-09-03 08:03:32', 1, 'DEV5158', '2025-09-03 08:03:59', 253, 1),
(255, 'Deniz', '0', 'hdenizapaydin@gmail.com', '$2b$10$9XqNXvDo4LENntCR/5wY9et1HDTOeBKY6ROtIbZaljkQK539KKlAW', 'Karya.1506', NULL, NULL, '2025-09-03 17:19:28', 1, 'DEN9224', '2025-09-03 17:19:56', NULL, 1),
(256, 'hafiz', '0', 'hafiz@gmail.com', '$2b$10$vy4ODFal/7WhCfa475fJueZIbp5hbg0oj8rFJn.7JRxUjUNPggY02', '123', NULL, NULL, '2025-09-06 08:41:34', 0, 'HAF2954', '2025-12-15 16:19:13', 250, 0),
(257, 'newpromo1', '0', 'newpromo1@gmail.com', '$2b$10$Aopo40e7b4kziAauxwJDhuMH6uSvmzlha9EibKf/EA0VdEfVZo1NC', '123', NULL, NULL, '2025-09-10 06:14:15', 1, 'NEW7715', '2025-09-10 06:14:50', NULL, 0),
(258, 'newpromo2', '0', 'newpromo2@gmail.com', '$2b$10$gKDVXjh4tMQ35RO7Hx/9uua8T4hwWlSHP50bAWjfewOyMw/gP6qRS', '123', NULL, NULL, '2025-09-10 06:15:52', 1, 'NEW7900', NULL, 257, 0),
(259, 'Lalit', '0', 'ltlalit15@gmail.com', '$2b$10$O4PN6nwh6u.ANhxd5KGACOHSgWA8Jt8FxDMPgVL1Bpb3SXdPGi/TS', 'asdf@123', NULL, NULL, '2025-10-08 11:45:43', 1, 'LAL6319', NULL, NULL, 0),
(260, 'mahmut tuncer ', '0', 'mahmuttuncer@hotmail.com', '$2b$10$CUJBELSNB6Wz/u3HDTNMK.gI8bPCKdvdfvfvQ6tmMMp6mSYTnBTA2', '123', NULL, NULL, '2025-10-28 18:30:02', 1, 'MAH6107', '2025-11-19 18:44:35', 256, 0),
(261, 'Ankita', '0', 'Ankita@example.com', '$2b$10$CyVU7l.STvqznKwpX0KoMuA2MSEmwtvABzGkA8EVTZ1On.fpwd8Oa', '123', NULL, NULL, '2025-10-30 07:14:51', 1, 'ANK1895', NULL, NULL, 0),
(262, 'khushi', '0', 'khushi@example.com', '$2b$10$hgL35SZU3oX3IbfYiFZEJeUtIw9JKCAo2QQhaw49yjQgr9Bf5DKNC', '123', NULL, NULL, '2025-10-30 07:16:50', 1, 'KHU8279', NULL, 261, 0),
(263, 'devrim mevrim ', '0', 'devrim@hotmail.com', '$2b$10$nL.Xlh.6SW7Q.tNkNHWccuPNaGQSMwF7fxaJD8xzeIdFGQiPBKTcK', '123', NULL, NULL, '2025-10-31 08:36:04', 0, 'DEV3157', '2025-12-15 16:19:59', 256, 1),
(265, 'fgffjjhhjhgghhg', '0', 'hghghghjgsghjgh@gmail.com', '$2b$10$TnW8/QV8PsrXy7pFijx8qu8rlbk2vL233pHECFGqgJGjBd0tUEpoi', '123456789', NULL, NULL, '2025-11-17 10:56:18', 1, 'FGF7108', NULL, NULL, 0),
(266, 'vishal', '0', 'vishal@gmail.com', '$2b$10$IR9m8A1AfoZVwtay9L4LuuwIrDBBTwRJ0/knrj1xNxbYMHMRIS25a', '123', NULL, NULL, '2025-11-18 10:40:06', 1, 'VIS7929', '2025-11-20 10:19:02', NULL, 0),
(267, 'rashi', '0', 'rashi@gmail.com', '$2a$12$zBYsxhVkXNrvEgnzwuo8VOhdI6DeSxjoCzPGengFxTGGtgHu7KcFC', '123', NULL, NULL, '2025-11-18 10:42:13', 1, 'RAS6249', '2025-11-20 10:16:56', 266, 0),
(268, 'raj', '0', 'raj@example.com', '$2b$10$pieVi3C43FglbL6GjhFco.QJVTCvfAYGF0xE4dYl.5Ykk/UOHYi1S', '123', NULL, NULL, '2025-11-19 13:00:07', 1, 'RAJ5626', '2025-11-19 13:02:02', NULL, 0),
(269, 'lakhan', '0', 'lakhan@example.com', '$2b$10$faaiP2AdQv.zdQnOzmS.iuHuL60rfZiHLG61D52GvjfM4KRITPqf6', '123', NULL, NULL, '2025-11-19 13:01:18', 1, 'LAK5672', '2025-11-19 13:02:36', 268, 1),
(270, 'sermin ', '0', 'sermin@hotmail.com', '$2b$10$SLb.QOuMBgiLtnPFBXdnruyfhjmn1WElaaGJqdNCKj4xYM3.CTdoO', '123', NULL, NULL, '2025-11-19 18:03:01', 1, 'SER2144', '2025-11-20 12:12:01', 256, 0),
(271, 'dipanshu', '0', 'dipanshu@gmail.com', '$2b$10$zFo8zC98M603xZ4bf/GYTeH5pe0a8.ahBBOWMSLTdkigEfLGjt3dC', '123', NULL, NULL, '2025-11-20 07:50:31', 0, 'DIP7298', '2025-11-20 10:14:38', 266, 0),
(272, 'sonakshi', '0', 'sonakshi@eaxmple.com', '$2b$10$f627nPyL6.mhMG1ly3P7weRTJ2H085tzOdjbTqxVJdoaSuAwk68TC', '1234', NULL, NULL, '2025-11-20 11:12:17', 1, 'SON7152', '2025-11-20 11:37:52', NULL, 0),
(273, 'minakshi', '0', 'monakshi@example.com', '$2b$10$AVpClCfCRe0HBX3aPTHdV.FakFFvz3J8fSOkHxKF7NHur/NdtLdP2', '12345', NULL, NULL, '2025-11-20 11:13:32', 0, 'MIN9199', '2025-11-20 11:49:54', 272, 0),
(275, 'vishesh', '0', 'vishesh@example.com', '$2b$10$VU3ERr9tFH9EGrmAaAtmhOFPEWcRAo6cAYXGwtyissjb.A39DDC1.', '123', NULL, NULL, '2025-11-20 11:53:50', 0, 'VIS1883', '2025-11-21 09:49:31', NULL, 1),
(276, 'aadesh', '0', 'aadesh@exampel.com', 'a2/0A/o4YpD14NLmHQx1N.oUThdiiUNH9sA930B7uRn60d/tuuUH.', '123', NULL, NULL, '2025-11-20 11:54:40', 0, 'AAD9578', '2025-11-21 09:27:41', 275, 0),
(277, 'gautamss', '0', 'gautamss@gmail.com', '$2b$10$GOY9sJyGM0IwLkq9hIgqRuh1Cm31hTHSblRWAh2odfAkR9AiM2Kre', '123', NULL, NULL, '2025-12-01 09:32:27', 0, 'GAU1540', '2025-12-08 12:49:17', NULL, 0),
(278, 'promo21', '0', 'promo21@gmail.com', '$2b$10$Zf2ihhC//O0szuTIWjvF9.J3JSTYYMnYMdpeRsAoqm3f7MKtWQs3K', '123', NULL, NULL, '2025-12-01 10:13:07', 1, 'PRO3324', NULL, 277, 0),
(279, 'saif', '0', 'saif@gmail.com', '$2b$10$o1JK/wncn5PuGym4F157seciDfgEtIgD155DeMoA5SIcRCGRNuAYm', '123', NULL, NULL, '2025-12-09 06:43:14', 1, 'SAI1877', '2025-12-10 16:47:33', NULL, 0),
(280, 'kapil', '0', 'kapil@gmail.com', '$2b$10$YXYxSqS28lEuzQ9eL0gFg.WO/eONLTV/iWEKfwM.YwoAyNLzSO70O', '123', NULL, NULL, '2025-12-09 06:47:39', 1, 'KAP8016', '2025-12-09 11:27:31', 279, 0),
(281, 'deepika', '0', 'deepika@gmail.com', '$2b$10$Dblgk9h1VO/OrhR/Z5aCWeCDf/m/udhUvkZzvb9YxXHmJzh.2ZbSW', '123', NULL, NULL, '2025-12-09 11:21:13', 1, 'DEE9719', '2025-12-09 11:21:26', 279, 0),
(282, 'natasha', '0', 'natasha@example.com', '$2b$10$uSC.QZFxo51tpJMU4rInv.J.n5GcfUuvADGbwSq0RfoTATC.U6YDm', '123', NULL, NULL, '2025-12-09 11:55:20', 1, 'NAT5747', NULL, NULL, 0),
(283, 'shrikant', '0', 'sheikant@example.com', '$2b$10$FSfZOtpo6QJLtPTvCLYXCu0pOa1rPf7lPIXZoQn0dKS2lxqxDjoFK', '123', NULL, NULL, '2025-12-09 12:05:51', 1, 'SHR6943', NULL, NULL, 0),
(284, 'nitya', '0', 'nitya@exampl.com', '$2b$10$pPqeCH9xzGp84f.92SPvKedokJkpliNSfVvTpcrvIzQuFWfXrPBGG', '123', NULL, NULL, '2025-12-09 12:08:57', 1, 'NIT2966', NULL, NULL, 0),
(285, 'teena', '0', 'teena@example.com', '$2b$10$.TQdZdac9rTHnIO4CfTc2OfddRgEP95R7iKoS/A5/ugYCDZnokdxi', '123', NULL, NULL, '2025-12-09 12:15:40', 0, 'TEE6625', '2025-12-10 11:10:49', NULL, 0),
(286, 'dika', '0', 'dika@example.com', '$2b$10$k1O9jSKyBrs.8/dV1Wd6GuFdgz2Z95eEEpJzaqbho0jscFfAzCn6q', '123', NULL, NULL, '2025-12-09 12:23:08', 1, 'DIK2714', '2025-12-10 10:46:17', 279, 0),
(287, 'vighan', '0', 'vighan@example.com', '$2b$10$9VYLOovkjwvXD0AJO85oJu2LL7hxBkJxyZHyP1F1HV3nZRLV1qw/6', '123', NULL, NULL, '2025-12-09 12:28:54', 1, 'VIG9860', '2025-12-10 10:27:41', 279, 0),
(288, 'gopal', '0', 'gopal@gmail.com', '$2b$10$UBUvaIISvnEPxGA9HJdX/uli54rMOYDyJ5/MfeIpx2c/Med2BFyji', '123', NULL, NULL, '2025-12-09 12:48:41', 1, 'GOP1496', NULL, 279, 0),
(289, 'ganibhai', '0', 'ganibhai@gmail.com', '$2b$10$OQ/UU0VKyRXbLrOeDt0x1uhjIXFsN1SFDShbg3tD7JpLV9ybEvuEu', '123', NULL, NULL, '2025-12-09 13:10:04', 1, 'GAN5973', NULL, 279, 0),
(290, 'fey', '0', 'fey@gmail.com', '$2b$10$IEus/dSyhUnrj/XquvWUF.p8Wba2BydnKPetu34TPyn7CL9p3roPe', '123', NULL, NULL, '2025-12-09 20:34:57', 1, 'FEY4398', '2025-12-09 20:56:57', NULL, 0),
(291, 'jigyasa', '0', 'jigyasa@exampel.com', '$2b$10$lIeq2jT6wYpglCzlAlnfLeBHLqO5PHvLv99PUXn5393nVBfMxhR8y', '123', NULL, NULL, '2025-12-10 09:58:13', 1, 'JIG3758', NULL, NULL, 0),
(292, 'abdullah dursun ', '0', 'dursun@gmail.com', '$2b$10$AbgZGzhAU3hY98mKHEoK.OFquLWEzqMtNbP8ms.X9gnUinRkcNeX.', '123', NULL, NULL, '2026-02-14 17:36:07', 1, 'ABD9971', '2026-02-14 17:41:37', 250, 1),
(293, 'alsi', '0', 'alsi@gmail.com', '$2b$10$acjRyl6pGZlnwftGndOnb.9CfECEau1yugtxR4S14snG2/olN1YX.', '123', '1234657897', '1234567897', '2026-03-12 11:43:02', 1, 'ALS7491', NULL, NULL, 0),
(294, 'trump', '0', 'trump@gmail.com', '$2b$10$tV8cT7htciJ82bcLi6q8Wu85MuWxrViQfUG53oh0giQR9DH.cglG.', '123', '1234567897', '1234567897', '2026-03-12 11:45:14', 1, 'TRU1467', NULL, 293, 0);

-- --------------------------------------------------------

--
-- Table structure for table `visiteduser`
--

CREATE TABLE `visiteduser` (
  `id` int(11) NOT NULL,
  `Uemail` varchar(255) NOT NULL,
  `purchaseStatus` tinyint(1) DEFAULT NULL,
  `createdAt` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `visiteduser`
--

INSERT INTO `visiteduser` (`id`, `Uemail`, `purchaseStatus`, `createdAt`) VALUES
(17, 'lightlabcreation@gmail.com', 0, '2025-06-27 07:22:03.531816'),
(18, 'gautam@gmail.com', 1, '2025-06-27 08:15:53.739294'),
(19, 'krishnarajputkiaan@gmail.com', 0, '2025-06-27 09:15:58.175754'),
(20, 'admin@example.com', 0, '2025-06-29 12:25:03.604686'),
(21, 'ltlalit15@gmail.com', 1, '2025-10-13 10:23:13.362043'),
(22, 'krishna@gmail.com', 1, '2025-07-05 05:18:50.298728'),
(23, 'pankit1205@gmail.com', 0, '2025-07-04 05:55:40.563505'),
(24, 'karasuluserdar10@gmail.com', 1, '2025-07-07 09:49:50.315572'),
(25, 'gautambairagi22@gmail.com', 0, '2025-07-07 06:08:57.281937'),
(26, 'student@example.com', 1, '2025-07-07 09:49:50.348904'),
(27, 'test3@gmail.com', 1, '2025-07-07 09:49:50.372833'),
(28, 'test6@gmail.com', 1, '2025-07-07 09:49:50.396725'),
(29, 'test@gmail.com', 1, '2025-07-07 09:49:50.419947'),
(30, 'admin@gmail.com', 0, '2025-07-07 07:06:08.817632'),
(31, 'sagar.kiaan12@gmail.com', 0, '2025-07-07 07:46:55.275750'),
(32, 'raju@gmail.com', 0, '2025-07-07 12:34:15.616335'),
(33, 'kemalkarasulu@hotmail.com', 0, '2025-07-09 15:34:13.952542'),
(34, 'erika16@rambler.ru', 0, '2025-07-09 15:39:06.296621'),
(35, 'serdarkarasulu@hotmail.com', 0, '2025-07-09 16:21:19.196621'),
(36, 'Kemal@hotmail.com', 0, '2025-07-10 20:21:42.245301'),
(37, 'serdar', 0, '2025-07-10 20:38:57.952432'),
(38, 'zelihakarasulu@hotmail.com', 1, '2025-07-30 06:26:58.553469'),
(39, 'testemail@gmail.com', 0, '2025-07-10 21:23:59.902028'),
(40, 're@hotmail.com', 0, '2025-07-11 13:39:34.237325'),
(41, 're', 0, '2025-07-11 14:06:12.299614'),
(42, 'r', 0, '2025-07-11 15:48:17.746575'),
(43, 'demo', 0, '2025-07-12 11:40:21.446860'),
(44, 'employee@example.com', 0, '2025-07-14 05:20:32.954079'),
(45, 'Serde', 0, '2025-07-16 20:57:27.347043'),
(46, 'shivanikush2002@gmail.com', 0, '2025-07-17 10:27:28.573491'),
(47, 'vishal@gmail.com', 1, '2025-11-19 18:14:32.081261'),
(48, ' gautambairagi221999@gmail.com', 0, '2025-07-25 06:42:22.680326'),
(49, 'seynep@hotmail.com', 1, '2025-07-30 06:26:58.709964'),
(50, 'arunbadode08@gmail.com', 0, '2025-07-28 05:23:31.442433'),
(51, 'lalit.thakur040404@gmail.com', 0, '2025-08-01 04:51:16.928873'),
(52, 'ismailkarasulu@hotmail.com', 1, '2025-08-15 07:20:42.110356'),
(53, 'tan.menlikli@gmail.com', 1, '2025-08-15 07:20:42.132924'),
(54, 'adam@gmail.com', 0, '2025-08-06 06:45:02.334041'),
(55, 'kundan12@gmail.com', 0, '2025-08-08 10:19:29.878148'),
(56, 'movies4india.in@gmail.com', 0, '2025-08-08 12:26:25.276380'),
(57, 'anand_ayn@yahoo.co.in', 0, '2025-08-15 07:15:31.663081'),
(58, 'jhon@gmail.com', 0, '2025-08-15 09:18:21.564725'),
(59, 'vishaumahjaan@gmail.com', 0, '2025-08-26 05:29:00.893438'),
(60, 'sagarcheck@gmail.com', 0, '2025-08-26 06:55:39.225455'),
(61, 'rania.alkabir.alhusani@gmail.com', 0, '2025-08-27 20:48:11.509343'),
(62, 'rania.alkabir.alhusani@gmail.com', 0, '2025-08-27 20:48:11.509426'),
(63, 'rania.alkabir.alhusani@gmail.com', 0, '2025-08-27 20:48:11.509852'),
(64, 'rania.alkabir.alhusani@gmail.com', 0, '2025-08-27 20:48:11.510128'),
(65, 'varsha123singh.singrauli@gmail.com', 0, '2025-08-29 05:30:30.403139'),
(66, 'varsh@gmail.com', 0, '2025-08-29 08:09:50.033334'),
(67, 'varsha@gmail.com', 1, '2025-09-10 07:29:15.856226'),
(68, 'gautambairagi221999@gmail.com', 0, '2025-08-29 16:29:25.398784'),
(69, 'geethalaxman19@gmail.com', 0, '2025-08-30 11:07:27.532345'),
(70, 'G', 0, '2025-09-01 10:32:26.647158'),
(71, 'designer@example.com', 0, '2025-09-01 12:17:12.843273'),
(72, 'rana@hotmail.com', 0, '2025-09-01 13:37:39.528650'),
(73, 'shaikhshahbaz99705@gmail.com', 1, '2025-09-10 07:29:15.881537'),
(74, 'devtest@gmail.com', 1, '2025-09-10 07:29:15.899090'),
(75, 'shahbazirfan99705@gmail.com', 1, '2025-09-10 07:29:15.906926'),
(76, 'dev@gmail.com', 1, '2025-09-10 07:29:15.916013'),
(77, 'shahbazkhan756446@gmail.com', 0, '2025-09-03 09:55:46.942933'),
(78, 'hdenizapaydin@gmail.com', 1, '2025-09-10 07:29:15.921846'),
(79, 'hafiz@gmail.com', 1, '2025-09-10 07:29:15.926465'),
(80, 'demo@gmail.com', 1, '2025-09-10 07:29:15.931036'),
(81, 'koray@koray.com', 0, '2025-09-22 07:59:28.250040'),
(82, 'qwqqeqwwqeew@gmail.com', 0, '2025-09-24 07:33:22.066580'),
(83, 'asdsad', 0, '2025-10-03 10:20:09.925690'),
(84, 'siamrahman1622@gmail.com', 0, '2025-10-07 17:30:37.718603'),
(85, 'raohaseebrajpoot069@gmail.com', 0, '2025-10-08 14:40:08.611349'),
(86, 'ganesh@gmail.com', 0, '2025-10-13 10:22:07.340796'),
(87, 'venn@gmail.com', 0, '2025-10-18 09:57:16.672926'),
(88, 'Seen@hotmail.com', 0, '2025-10-18 17:39:05.643170'),
(89, 'aadityagupta9770@gmail.com', 0, '2025-10-28 06:31:23.680454'),
(90, 'hjh@gmail.com', 0, '2025-10-29 09:52:00.358068'),
(91, 'numtest@gmail.com', 0, '2025-10-29 11:52:21.397402'),
(92, 'vishaumahajan@gmail.com', 0, '2025-10-29 13:58:47.247609'),
(93, 'somesh@gmail.com', 0, '2025-10-30 05:13:42.514969'),
(94, 'sdasd@gmail.com', 0, '2025-10-30 05:36:46.529175'),
(95, 'devrim@hotmail.com', 1, '2025-11-18 07:18:09.929161'),
(96, 'devrim@hotmail.com', 1, '2025-11-18 07:18:09.929161'),
(97, 'production@gmail.com', 0, '2025-11-08 05:41:01.804648'),
(98, 'junny14@example.com', 0, '2025-11-10 07:08:22.262308'),
(99, 'hjgsdh@gmail.com', 0, '2025-11-18 06:41:20.327052'),
(100, 'hgh@gmail.com', 0, '2025-11-18 06:54:26.755583'),
(101, 'gfhg@gmail.com', 0, '2025-11-18 09:12:37.316139'),
(102, 'sdff@gmaol.com', 0, '2025-11-18 09:17:58.013860'),
(103, 'prajpati898@gmail.com', 0, '2025-11-18 10:59:43.423996'),
(104, 'demo12@example.com', 0, '2025-11-19 12:43:37.474334'),
(105, 'sermin@hotmail.com', 1, '2025-11-20 18:23:41.914044'),
(106, 'john@gmail.com', 0, '2025-11-20 05:53:59.546608'),
(107, 'abcd@gmail.com', 0, '2025-11-20 09:02:33.302489'),
(108, 'rashi@gmail.com', 1, '2025-11-24 10:02:03.794474'),
(109, 'monakshi@example.com', 1, '2025-11-24 10:02:03.801150'),
(110, 'aadesh@exampel.com', 1, '2025-11-24 10:02:03.807200'),
(111, 'tobbywomiloju@gmail.com', 0, '2025-11-28 10:02:15.623960'),
(112, 'user@restaurant.com', 0, '2025-12-10 08:55:53.818919'),
(113, 'kapilpatidarkapil0812@gmail.com', 0, '2025-12-10 09:08:51.677031'),
(114, 'asdf@gmail.com', 0, '2025-12-12 13:16:30.434019'),
(115, 'asdfghjk@gmail.com', 0, '2025-12-12 13:19:01.128316'),
(116, 'shrikantsullere@gmail.com', 0, '2025-12-12 13:21:00.220712'),
(117, 'sullereshrikant@gmail.com', 0, '2025-12-12 13:21:57.230480'),
(118, 'rashreerweei@gmail.com', 0, '2026-02-13 09:36:44.335127'),
(119, 'ltlalit151111@gmail.com', 0, '2026-02-13 09:49:42.579400'),
(120, 'zelis@hotmail.com', 0, '2026-02-14 17:16:43.794283');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `audio_progress`
--
ALTER TABLE `audio_progress`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookcategory`
--
ALTER TABLE `bookcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookquestions`
--
ALTER TABLE `bookquestions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `book_test_results`
--
ALTER TABLE `book_test_results`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `commission`
--
ALTER TABLE `commission`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `progress_tracking`
--
ALTER TABLE `progress_tracking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `promocode`
--
ALTER TABLE `promocode`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `test_scores`
--
ALTER TABLE `test_scores`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `userprogress`
--
ALTER TABLE `userprogress`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `visiteduser`
--
ALTER TABLE `visiteduser`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `audio_progress`
--
ALTER TABLE `audio_progress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=133;

--
-- AUTO_INCREMENT for table `book`
--
ALTER TABLE `book`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=240;

--
-- AUTO_INCREMENT for table `bookcategory`
--
ALTER TABLE `bookcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `bookquestions`
--
ALTER TABLE `bookquestions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=333;

--
-- AUTO_INCREMENT for table `book_test_results`
--
ALTER TABLE `book_test_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=173;

--
-- AUTO_INCREMENT for table `commission`
--
ALTER TABLE `commission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `progress_tracking`
--
ALTER TABLE `progress_tracking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT for table `promocode`
--
ALTER TABLE `promocode`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=238;

--
-- AUTO_INCREMENT for table `test_scores`
--
ALTER TABLE `test_scores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `userprogress`
--
ALTER TABLE `userprogress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=295;

--
-- AUTO_INCREMENT for table `visiteduser`
--
ALTER TABLE `visiteduser`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
