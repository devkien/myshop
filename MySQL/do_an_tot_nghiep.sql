-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th6 22, 2025 lúc 09:54 AM
-- Phiên bản máy phục vụ: 5.7.33
-- Phiên bản PHP: 8.1.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `do_an_tot_nghiep`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` int(11) NOT NULL DEFAULT '2'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `name`, `created_at`, `updated_at`, `email`, `role`) VALUES
(0, 'root', 'root', 'Admin root', '2024-05-16 03:12:39', '2024-05-16 03:12:39', 'liebedeutschland@gmail.com', 1),
(6, 'adminkien', '$2y$10$G937mAMpIrDuP5wnwWymzuRNGrN1oRgGDVexAlBzNicnpChS.XjOG', 'adminkien', NULL, NULL, 'damtrungkien229@gmail.com', 1),
(7, 'operator', '$2y$12$e/UoJ0Lea//C1P8opQ3zA.zxaN/9JM6UIFnBOgNPVPGanuQlgWEc6', 'Xinchao', '2025-05-13 08:53:11', '2025-05-13 08:53:11', 'xinchao@gmail.com', 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `articles`
--

CREATE TABLE `articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` bigint(20) UNSIGNED NOT NULL,
  `image_link` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `articles`
--

INSERT INTO `articles` (`id`, `name`, `meta_description`, `content`, `author_id`, `image_link`, `created_at`, `updated_at`) VALUES
(1, '5 lợi ích của tương tác qua lại giúp phát triển não bộ ở trẻ', 'NỘI DUNG BÀI VIẾT\r\nTương tác qua lại là gì và vì sao quan trọng?\r\nNhững lợi ích của tương tác qua lại với sự phát triển não bộ ở trẻ\r\nKích thích sự phát triển', '<p dir=\"ltr\"><strong>Tương t&aacute;c qua lại</strong>&nbsp;l&agrave; ch&igrave;a kh&oacute;a v&agrave;ng gi&uacute;p trẻ ph&aacute;t triển n&atilde;o bộ to&agrave;n diện trong những năm đầu đời. Bạn c&oacute; biết rằng chỉ cần một &aacute;nh mắt, một c&aacute;i &ocirc;m hay một tr&ograve; chơi đơn giản cũng c&oacute; thể tạo n&ecirc;n h&agrave;ng triệu kết nối thần kinh trong n&atilde;o trẻ? H&atilde;y c&ugrave;ng Mykingdom kh&aacute;m ph&aacute; sức mạnh kỳ diệu của tương t&aacute;c qua lại v&agrave; c&aacute;ch bạn c&oacute; thể &aacute;p dụng điều n&agrave;y mỗi ng&agrave;y để nu&ocirc;i dưỡng tr&iacute; tuệ v&agrave; cảm x&uacute;c của con y&ecirc;u.</p>\r\n<h2 id=\"tuong-tac-qua-lai-la-gi-va-vi-sao-quan-trong\" dir=\"ltr\">Tương t&aacute;c qua lại l&agrave; g&igrave; v&agrave; v&igrave; sao quan trọng?</h2>\r\n<p dir=\"ltr\">Tương t&aacute;c qua lại l&agrave; qu&aacute; tr&igrave;nh giao tiếp hai chiều giữa ba mẹ v&agrave; trẻ, nơi cả hai c&ugrave;ng tham gia, phản hồi v&agrave; kết nối cảm x&uacute;c. Điều n&agrave;y c&oacute; thể diễn ra qua &aacute;nh mắt, nụ cười, lời n&oacute;i, cử chỉ hay những tr&ograve; chơi đơn giản. Theo UNICEF, việc ba mẹ phản hồi lại t&iacute;n hiệu của trẻ một c&aacute;ch nhạy b&eacute;n sẽ gi&uacute;p k&iacute;ch th&iacute;ch n&atilde;o bộ ph&aacute;t triển, đặc biệt trong giai đoạn 1000 ng&agrave;y đầu đời.</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/tuong-tac-qua-lai-1.jpg?v=1747022854\" alt=\"\"></p>\r\n<p dir=\"ltr\"><em>Tương t&aacute;c qua lại gi&uacute;p ba mẹ v&agrave; trẻ kết nối cảm x&uacute;c chặt chẽ</em></p>\r\n<h2 id=\"nhung-loi-ich-cua-tuong-tac-qua-lai-voi-su-phat-trien-nao-bo-o-tre\" dir=\"ltr\">Những lợi &iacute;ch của tương t&aacute;c qua lại với sự ph&aacute;t triển n&atilde;o bộ ở trẻ</h2>\r\n<p dir=\"ltr\">Ch&uacute;ng ta đ&atilde; biết&nbsp;<a href=\"https://www.mykingdom.com.vn/blogs/day-con-thong-minh/chia-khoa-de-phat-trien-ky-nang-tuong-tac-cho-tre?srsltid=AfmBOooP-wggMjJx8WEgAAItibMwnTE9zsytQGDjlQaw497Xo5DY7a3Q\">ch&igrave;a kh&oacute;a để ph&aacute;t triển kỹ năng tương t&aacute;c x&atilde; hội cho trẻ</a>&nbsp;l&agrave; c&aacute;c hoạt động tăng cường tr&iacute; tuệ cảm x&uacute;c, hoạt động giao tiếp vui nhộn, hoạt động giải quyết xung đột trong giao tiếp. Từ đ&oacute;, những lợi &iacute;ch của tương t&aacute;c qua lại với sự ph&aacute;t triển n&atilde;o bộ ở trẻ l&agrave;:</p>\r\n<h3 id=\"kich-thich-su-phat-trien-cua-cac-ket-noi-than-kinh\" dir=\"ltr\">K&iacute;ch th&iacute;ch sự ph&aacute;t triển của c&aacute;c kết nối thần kinh</h3>\r\n<p dir=\"ltr\">Mỗi lần bạn tr&ograve; chuyện, chơi đ&ugrave;a hay &ocirc;m ấp con, h&agrave;ng triệu kết nối thần kinh mới được h&igrave;nh th&agrave;nh trong n&atilde;o trẻ. Những trải nghiệm n&agrave;y gi&uacute;p x&acirc;y dựng nền tảng cho khả năng học hỏi, ghi nhớ v&agrave; tư duy sau n&agrave;y. Ngo&agrave;i ra, giao tiếp sớm v&agrave; thường xuy&ecirc;n với trẻ sẽ th&uacute;c đẩy sự ph&aacute;t triển n&atilde;o bộ một c&aacute;ch mạnh mẽ.</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/tuong-tac-qua-lai-2.jpg?v=1747022854\" alt=\"\"></p>\r\n<p dir=\"ltr\"><em>Giao tiếp sớm v&agrave; thường xuy&ecirc;n với trẻ sẽ th&uacute;c đẩy sự ph&aacute;t triển n&atilde;o bộ</em></p>\r\n<h3 id=\"phat-trien-ngon-ngu-va-ky-nang-giao-tiep\" dir=\"ltr\">Ph&aacute;t triển ng&ocirc;n ngữ v&agrave; kỹ năng giao tiếp</h3>\r\n<p dir=\"ltr\">Trẻ học n&oacute;i v&agrave; hiểu ng&ocirc;n ngữ th&ocirc;ng qua việc lắng nghe v&agrave; bắt chước. Khi bạn thường xuy&ecirc;n tr&ograve; chuyện, h&aacute;t ru hay kể chuyện cho con nghe, trẻ sẽ dần ph&aacute;t triển vốn từ vựng v&agrave; khả năng biểu đạt cảm x&uacute;c. Điều n&agrave;y kh&ocirc;ng chỉ gi&uacute;p trẻ giao tiếp tốt m&agrave; c&ograve;n tăng cường sự tự tin v&agrave; khả năng kết nối x&atilde; hội.</p>\r\n<h3 id=\"tang-cuong-kha-nang-tap-trung-va-giai-quyet-van-de\" dir=\"ltr\">Tăng cường khả năng tập trung v&agrave; giải quyết vấn đề</h3>\r\n<p dir=\"ltr\">Th&ocirc;ng qua c&aacute;c tr&ograve; chơi tương t&aacute;c như xếp h&igrave;nh, t&igrave;m đồ vật hay chơi&nbsp;<a href=\"https://www.mykingdom.com.vn/blogs/choi-cung-con/peekaboo-tro-choi-don-gian-mang-lai-nhieu-loi-ich-cho-be\">&uacute; &ograve;a (peekaboo)</a>, trẻ học c&aacute;ch quan s&aacute;t, suy nghĩ v&agrave; đưa ra quyết định. Những hoạt động n&agrave;y gi&uacute;p r&egrave;n luyện khả năng tập trung, ghi nhớ v&agrave; giải quyết vấn đề, những kỹ năng quan trọng cho việc học tập sau n&agrave;y.</p>\r\n<h3 id=\"phat-trien-cam-xuc-va-ky-nang-xa-hoi\" dir=\"ltr\">Ph&aacute;t triển cảm x&uacute;c v&agrave; kỹ năng x&atilde; hội</h3>\r\n<p dir=\"ltr\">Tương t&aacute;c qua lại gi&uacute;p trẻ nhận biết v&agrave; hiểu được cảm x&uacute;c của bản th&acirc;n v&agrave; người kh&aacute;c. Khi bạn phản hồi lại cảm x&uacute;c của con một c&aacute;ch y&ecirc;u thương v&agrave; thấu hiểu, trẻ sẽ học được c&aacute;ch đồng cảm, chia sẻ v&agrave; x&acirc;y dựng mối quan hệ l&agrave;nh mạnh với mọi người xung quanh.</p>\r\n<h3 id=\"tao-nen-tang-cho-su-phat-trien-toan-dien\" dir=\"ltr\">Tạo nền tảng cho sự ph&aacute;t triển to&agrave;n diện</h3>\r\n<p dir=\"ltr\">Sự kết hợp giữa ph&aacute;t triển tr&iacute; tuệ, ng&ocirc;n ngữ, cảm x&uacute;c v&agrave; kỹ năng x&atilde; hội th&ocirc;ng qua tương t&aacute;c qua lại sẽ gi&uacute;p trẻ ph&aacute;t triển to&agrave;n diện. Điều n&agrave;y kh&ocirc;ng chỉ ảnh hưởng đến th&agrave;nh c&ocirc;ng trong học tập m&agrave; c&ograve;n định h&igrave;nh nh&acirc;n c&aacute;ch v&agrave; cuộc sống hạnh ph&uacute;c của trẻ trong tương lai.</p>\r\n<h2 id=\"goi-y-hoat-dong-tuong-tac-qua-lai-cung-con\" dir=\"ltr\">Gợi &yacute; hoạt động tương t&aacute;c qua lại c&ugrave;ng con</h2>\r\n<p dir=\"ltr\">Dưới đ&acirc;y l&agrave; c&aacute;c tr&ograve; chơi tương t&aacute;c qua lại gi&uacute;p ph&aacute;t triển n&atilde;o bộ ở trẻ chi tiết, dễ hiểu v&agrave; ph&ugrave; hợp để phụ huynh &aacute;p dụng hằng ng&agrave;y:</p>\r\n<h3 id=\"tro-chuyen-va-dat-cau-hoi-cung-con\" dir=\"ltr\">Tr&ograve; chuyện v&agrave; đặt c&acirc;u hỏi c&ugrave;ng con</h3>\r\n<p dir=\"ltr\">Ngay từ khi c&ograve;n nhỏ, trẻ đ&atilde; c&oacute; khả năng tiếp nhận ng&ocirc;n ngữ th&ocirc;ng qua tương t&aacute;c lời n&oacute;i. Việc ba mẹ thường xuy&ecirc;n tr&ograve; chuyện, đặt c&acirc;u hỏi mở như &ldquo;Con th&iacute;ch quả t&aacute;o hay quả chuối?&rdquo;, &ldquo;H&ocirc;m nay con vui kh&ocirc;ng?&rdquo; gi&uacute;p b&eacute; r&egrave;n luyện tư duy phản biện, học c&aacute;ch lắng nghe v&agrave; phản hồi. Đ&acirc;y l&agrave; nền tảng ph&aacute;t triển ng&ocirc;n ngữ v&agrave; giao tiếp x&atilde; hội.</p>\r\n<h3 id=\"tro-choi-u-oa-peekaboo\" dir=\"ltr\">Tr&ograve; chơi &uacute; &ograve;a (peekaboo)</h3>\r\n<p dir=\"ltr\"><a href=\"https://www.mykingdom.com.vn/blogs/choi-cung-con/peekaboo-tro-choi-don-gian-mang-lai-nhieu-loi-ich-cho-be\">Peekapoo</a>&nbsp;l&agrave; tr&ograve; chơi kinh điển nhưng cực kỳ hiệu quả cho trẻ sơ sinh. Khi ba mẹ che mặt v&agrave; đột ngột mở ra, b&eacute; dần nhận ra sự &ldquo;xuất hiện &ndash; biến mất&rdquo; của vật thể, từ đ&oacute; ph&aacute;t triển kỹ năng nhận thức về thế giới xung quanh. Đ&acirc;y cũng l&agrave; tiền đề cho kh&aacute;i niệm &ldquo;vật thể tồn tại&rdquo; trong tư duy logic.</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/tuong-tac-qua-lai-3.jpg?v=1747022854\" alt=\"\"></p>\r\n<p dir=\"ltr\"><em>Tr&ograve; &uacute; &ograve;a vui nhộn gi&uacute;p trẻ&nbsp;ph&aacute;t triển kỹ năng nhận thức về thế giới xung quanh</em></p>\r\n<h3 id=\"bat-chuoc-am-thanh-va-hanh-dong\" dir=\"ltr\">Bắt chước &acirc;m thanh v&agrave; h&agrave;nh động</h3>\r\n<p dir=\"ltr\">Trẻ nhỏ rất th&iacute;ch bắt chước người lớn. Khi bạn tạo ra &acirc;m thanh vui nhộn hoặc l&agrave;m c&aacute;c cử chỉ đơn giản như vỗ tay, gật đầu, b&eacute; sẽ dần học theo. Tr&ograve; chơi n&agrave;y gi&uacute;p k&iacute;ch th&iacute;ch tr&iacute; nhớ ngắn hạn, khả năng quan s&aacute;t v&agrave; phản xạ vận động &ndash; tất cả đều g&oacute;p phần quan trọng v&agrave;o sự ph&aacute;t triển to&agrave;n diện của n&atilde;o bộ.</p>\r\n<h3 id=\"choi-lap-rap\" dir=\"ltr\">Chơi lắp r&aacute;p&nbsp;</h3>\r\n<p dir=\"ltr\">Đồ chơi lắp r&aacute;p kh&ocirc;ng chỉ gi&uacute;p trẻ r&egrave;n luyện khả năng cầm nắm v&agrave; phối hợp tay mắt, m&agrave; c&ograve;n th&uacute;c đẩy tư duy logic v&agrave; tr&iacute; tưởng tượng.</p>\r\n<ul>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\"><a href=\"https://www.mykingdom.com.vn/products/thu-ng-ga-ch-duplo-sa-ng-ta-o-10913\">LEGO&reg; DUPLO&reg; Town - Hộp gạch s&aacute;ng tạo&nbsp;</a>(d&agrave;nh cho trẻ từ 1 tuổi) với m&agrave;u sắc rực rỡ v&agrave; h&igrave;nh khối đa dạng để b&eacute; tự do s&aacute;ng tạo.</p>\r\n</li>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\"><a href=\"https://www.mykingdom.com.vn/products/do-choi-lap-rap-doan-tau-hoc-chu-10421\">Đo&agrave;n t&agrave;u học chữ LEGO DUPLO</a>&nbsp;&nbsp;gi&uacute;p b&eacute; vừa chơi vừa học đếm, học nhận diện số.</p>\r\n</li>\r\n</ul>\r\n<p><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/tuong-tac-qua-lai-4.jpg?v=1747022854\" alt=\"\"></p>\r\n<p><em>Chơi lắp r&aacute;p gi&uacute;p th&uacute;c đẩy tư duy logic ở trẻ</em></p>\r\n<h3 id=\"doc-sach-tuong-tac-cung-con\" dir=\"ltr\">Đọc s&aacute;ch tương t&aacute;c c&ugrave;ng con</h3>\r\n<p dir=\"ltr\">Đọc s&aacute;ch cho b&eacute; l&agrave; một trong những hoạt động tương t&aacute;c tuyệt vời. Khi ba mẹ chỉ v&agrave;o tranh, m&ocirc; tả v&agrave; đặt c&acirc;u hỏi như &ldquo;Đ&acirc;y l&agrave; con g&igrave;?&rdquo;, b&eacute; sẽ học từ mới nhanh hơn, h&igrave;nh th&agrave;nh khả năng tưởng tượng v&agrave; ghi nhớ tốt hơn. N&ecirc;n chọn c&aacute;c s&aacute;ch c&oacute; h&igrave;nh minh họa lớn, m&agrave;u sắc r&otilde; n&eacute;t v&agrave; ng&ocirc;n từ đơn giản.</p>\r\n<h3 id=\"tro-choi-truy-tim-do-vat\" dir=\"ltr\">Tr&ograve; chơi truy t&igrave;m đồ vật</h3>\r\n<p dir=\"ltr\">Giấu một m&oacute;n đồ quen thuộc như th&uacute; nhồi b&ocirc;ng y&ecirc;u th&iacute;ch hoặc khối xếp h&igrave;nh, rồi đưa ra gợi &yacute; để b&eacute; t&igrave;m kiếm sẽ gi&uacute;p trẻ r&egrave;n luyện kỹ năng quan s&aacute;t v&agrave; tư duy định hướng kh&ocirc;ng gian. Tr&ograve; chơi n&agrave;y c&agrave;ng hiệu quả hơn nếu chơi trong m&ocirc;i trường quen thuộc như ph&ograve;ng ngủ hay ph&ograve;ng kh&aacute;ch.</p>\r\n<h3 id=\"xep-hinh-va-ghep-khoi-theo-mau\" dir=\"ltr\">Xếp h&igrave;nh v&agrave; gh&eacute;p khối theo mẫu</h3>\r\n<p dir=\"ltr\">Đ&acirc;y l&agrave; hoạt động gi&uacute;p trẻ ph&aacute;t triển tư duy logic, ph&acirc;n biệt h&igrave;nh dạng v&agrave; học c&aacute;ch giải quyết vấn đề. Khi b&eacute; cố gắng gh&eacute;p đ&uacute;ng h&igrave;nh v&agrave;o vị tr&iacute;, n&atilde;o bộ sẽ hoạt động t&iacute;ch cực để ph&acirc;n t&iacute;ch v&agrave; đưa ra lựa chọn.ykingdom:</p>\r\n<ul>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\"><a href=\"https://www.mykingdom.com.vn/products/xep-hinh-2d-nat-geo-trung-khung-long-pterosaur-ds1044h\">Xếp h&igrave;nh 2D Nat Geo: Trứng Khủng long</a>,&nbsp;<a href=\"https://www.mykingdom.com.vn/products/bo-xep-hinh-24-mieng-bup-be-lol-20124880\">Bộ xếp h&igrave;nh 24 miếng - B&uacute;p B&ecirc; LOL SPIN GAMES</a>&nbsp;d&agrave;nh cho trẻ từ 3 tuổi trở l&ecirc;n, vừa học vừa chơi.</p>\r\n</li>\r\n</ul>\r\n<p><iframe title=\"YouTube video player\" src=\"https://www.youtube.com/embed/2tj_dvyakyQ?si=k0RL5Iajfyz_6h5R\" width=\"560\" height=\"315\"></iframe></p>\r\n<ul>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\"><a href=\"https://www.mykingdom.com.vn/products/do-choi-nhan-dang-hinh-khoi-ffc84\">Đồ chơi nhận dạng h&igrave;nh khối FISHER PRICE MATTEL</a>&nbsp;gi&uacute;p r&egrave;n luyện khả năng tư duy h&igrave;nh học ngay từ nhỏ.</p>\r\n</li>\r\n</ul>\r\n<p><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/tuong-tac-qua-lai-5.jpg?v=1747022854\" alt=\"\"></p>\r\n<p><em>Trẻ sẽ c&oacute; tư duy h&igrave;nh học ngay từ nhỏ nhờ nhận dạng h&igrave;nh khối&nbsp;</em></p>\r\n<h3 id=\"hat-va-van-dong-theo-nhac\" dir=\"ltr\">H&aacute;t v&agrave; vận động theo nhạc</h3>\r\n<p dir=\"ltr\">&Acirc;m nhạc c&oacute; t&aacute;c động t&iacute;ch cực đến cảm x&uacute;c v&agrave; khả năng ghi nhớ của trẻ. Khi vừa h&aacute;t vừa nhảy m&uacute;a hoặc vỗ tay theo nhịp, trẻ sẽ học c&aacute;ch phối hợp giữa nghe &ndash; nh&igrave;n &ndash; vận động. Ngo&agrave;i ra, c&aacute;c b&agrave;i h&aacute;t thiếu nhi c&ograve;n gi&uacute;p b&eacute; mở rộng vốn từ vựng v&agrave; l&agrave;m quen với c&aacute;c kh&aacute;i niệm như nhanh/chậm, to/nhỏ.</p>\r\n<h3 id=\"tro-choi-nhap-vai-don-gian\" dir=\"ltr\">Tr&ograve; chơi nhập vai đơn giản</h3>\r\n<p dir=\"ltr\">D&ugrave;ng b&uacute;p b&ecirc;, th&uacute; nhồi b&ocirc;ng hoặc c&aacute;c nh&acirc;n vật đồ chơi để tạo ra những t&igrave;nh huống hằng ng&agrave;y như &ldquo;cho b&uacute;p b&ecirc; ăn&rdquo;, &ldquo;dắt th&uacute; đi dạo&rdquo;. Trẻ sẽ học c&aacute;ch tưởng tượng, đồng cảm v&agrave; hiểu quy luật x&atilde; hội th&ocirc;ng qua tr&ograve; chơi nhập vai.&nbsp;</p>\r\n<ul>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\"><a href=\"https://www.mykingdom.com.vn/products/be-cherry-tieu-thu-e6943\">B&eacute; Cherry tiểu thư BABY ALIVE</a>&nbsp;để trẻ chăm s&oacute;c b&eacute; y&ecirc;u, tự tay cho ăn, thay tả, tạo kiểu t&oacute;c mới cho em</p>\r\n</li>\r\n</ul>\r\n<p><iframe title=\"YouTube video player\" src=\"https://www.youtube.com/embed/3W-jWk-mn0w?si=DDDsjOgU6qUYbaR4\" width=\"560\" height=\"315\"></iframe></p>\r\n<ul>\r\n<li dir=\"ltr\" aria-level=\"1\">\r\n<p dir=\"ltr\" role=\"presentation\"><a href=\"https://www.mykingdom.com.vn/products/do-choi-nha-si-thu-cung-pab010\">Đồ chơi nha sĩ th&uacute; cưng PEEK A BOO</a>&nbsp;b&eacute; c&oacute; thể h&oacute;a th&acirc;n th&agrave;nh những nha sĩ thực thụ</p>\r\n</li>\r\n</ul>\r\n<p><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/tuong-tac-qua-lai-6.jpg?v=1747022854\" alt=\"\"></p>\r\n<p><em>Trẻ sẽ học c&oacute; sự đồng cảm v&agrave; hiểu quy luật x&atilde; hội th&ocirc;ng qua tr&ograve; chơi nhập vai</em></p>\r\n<p dir=\"ltr\">Ngo&agrave;i ra b&eacute; c&ograve;n c&oacute; thể&nbsp;<a href=\"https://www.mykingdom.com.vn/blogs/hom-nay-con-choi-gi/giai-tri-cuc-dinh-cung-do-choi-tuong-tac-tai-mykingdom\">giải tr&iacute; cực đỉnh c&ugrave;ng đồ chơi tương t&aacute;c</a>&nbsp;kh&aacute;c như boardgame, tr&ograve; chơi gi&aacute;o dục, tr&ograve; chơi giải đố&hellip; để b&eacute; ph&aacute;t triển n&atilde;o bộ từ sớm. Tất cả c&aacute;c sản phẩm đều được Mykingdom chọn lọc kỹ lưỡng để đảm bảo an to&agrave;n v&agrave; ph&ugrave; hợp với sự ph&aacute;t triển của trẻ, ba mẹ c&oacute; thể ho&agrave;n y&ecirc;n t&acirc;m nh&eacute;.</p>\r\n<p dir=\"ltr\">H&atilde;y bắt đầu h&agrave;nh tr&igrave;nh nu&ocirc;i dưỡng tr&iacute; tuệ v&agrave; cảm x&uacute;c cho con y&ecirc;u bằng những<strong>&nbsp;tương t&aacute;c qua lại</strong> đơn giản nhưng đầy &yacute; nghĩa. Mykingdom lu&ocirc;n đồng h&agrave;nh c&ugrave;ng bạn trong từng khoảnh khắc qu&yacute; gi&aacute; n&agrave;y.</p>', 6, 'img/article_images/1747068001_tuong-tac-qua-lai_c6b3295b-6561-4856-880d-f0cd59860d66.jpg', '2024-05-15 21:37:04', '2025-05-12 09:40:01'),
(2, 'Lịch sử ngày Quốc tế Thiếu Nhi và thông điệp yêu thương dành cho bé', 'NỘI DUNG BÀI VIẾT\r\nLịch sử ngày Quốc tế Thiếu Nhi\r\nTừ bi kịch lịch sử đến ngày dành riêng cho trẻ em\r\nQuốc tế Thiếu Nhi nhắc nhở thế giới về tình yêu và trách', '<p dir=\"ltr\"><strong>Lịch sử ng&agrave;y Quốc tế Thiếu Nhi&nbsp;</strong>bắt đầu từ đ&acirc;u? C&acirc;u hỏi tưởng chừng đơn giản nhưng lại mở ra một c&acirc;u chuyện đầy cảm x&uacute;c v&agrave; &yacute; nghĩa, đặc biệt với những ai đang l&agrave;m ba mẹ. Với Mykingdom, việc hiểu r&otilde; nguồn gốc của ng&agrave;y lễ n&agrave;y kh&ocirc;ng chỉ l&agrave; c&acirc;u chuyện lịch sử, m&agrave; c&ograve;n l&agrave; dịp để ch&uacute;ng ta nh&igrave;n lại, tr&acirc;n trọng tuổi thơ của con v&agrave; tạo n&ecirc;n những kỷ niệm hạnh ph&uacute;c cho b&eacute;.</p>\r\n<h2 id=\"lich-su-ngay-quoc-te-thieu-nhi\" dir=\"ltr\">Lịch sử ng&agrave;y Quốc tế Thiếu Nhi</h2>\r\n<h3 id=\"tu-bi-kich-lich-su-den-ngay-danh-rieng-cho-tre-em\" dir=\"ltr\">Từ bi kịch lịch sử đến ng&agrave;y d&agrave;nh ri&ecirc;ng cho trẻ em</h3>\r\n<p dir=\"ltr\">Ng&agrave;y Quốc tế Thiếu Nhi 1/6 kh&ocirc;ng đơn thuần l&agrave; dịp tặng qu&agrave;, tổ chức lễ hội hay đưa con đi chơi. &Iacute;t ai biết rằng, lịch sử ng&agrave;y Quốc tế Thiếu Nhi lại bắt nguồn từ một sự kiện đau thương trong Thế chiến thứ hai.</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/lich-su-ngay-quoc-te-thieu-nhi-1.jpg?v=1747045850\" alt=\"\"></p>\r\n<p dir=\"ltr\"><em>Lịch sử ng&agrave;y Quốc tế Thiếu Nhi bắt nguồn từ một sự kiện chiến tranh đau thương&nbsp;&nbsp;</em></p>\r\n<p dir=\"ltr\">Rạng s&aacute;ng ng&agrave;y 1/6/1942, qu&acirc;n Ph&aacute;t x&iacute;t Đức tr&agrave;n v&agrave;o ng&ocirc;i l&agrave;ng Lidice thuộc Tiệp Khắc, bắt giữ to&agrave;n bộ d&acirc;n l&agrave;ng gồm 173 người đ&agrave;n &ocirc;ng c&ugrave;ng 196 phụ nữ v&agrave; trẻ em. Tại đ&acirc;y, ch&uacute;ng thực hiện cuộc thảm s&aacute;t đẫm m&aacute;u, giết chết 66 người tại chỗ, đưa 104 trẻ em v&agrave;o trại tập trung, nơi 88 em đ&atilde; thiệt mạng trong c&aacute;c buồng hơi ngạt, chỉ 9 em sống s&oacute;t nhưng bị &eacute;p l&agrave;m tay sai. Ng&ocirc;i l&agrave;ng Lidice bị x&oacute;a sổ ho&agrave;n to&agrave;n, trở th&agrave;nh biểu tượng bi thương cho tội &aacute;c chiến tranh.</p>\r\n<p dir=\"ltr\">C&ugrave;ng thời điểm đ&oacute;, h&agrave;ng ngh&igrave;n trẻ em v&ocirc; tội tr&ecirc;n thế giới bị bắt, bị tra tấn, mất ba mẹ v&agrave; chịu nhiều nỗi đau bởi chiến tranh. Để l&ecirc;n &aacute;n tội &aacute;c n&agrave;y, Hội nghị Quốc tế Phụ nữ tổ chức tại Li&ecirc;n X&ocirc; năm 1949 đ&atilde; quyết định lấy ng&agrave;y 1/6 hằng năm l&agrave; Ng&agrave;y Quốc tế Thiếu Nhi, k&ecirc;u gọi bảo vệ quyền sống, quyền học tập v&agrave; vui chơi của mọi trẻ em tr&ecirc;n thế giới.</p>\r\n<h3 id=\"quoc-te-thieu-nhi-nhac-nho-the-gioi-ve-tinh-yeu-va-trach-nhiem\" dir=\"ltr\">Quốc tế Thiếu Nhi nhắc nhở thế giới về t&igrave;nh y&ecirc;u v&agrave; tr&aacute;ch nhiệm</h3>\r\n<p dir=\"ltr\">Ch&uacute;ng ta đang sống trong một thế giới y&ecirc;n b&igrave;nh hơn, nhưng điều đ&oacute; kh&ocirc;ng c&oacute; nghĩa mọi trẻ em đều đang c&oacute; một tuổi thơ trọn vẹn. H&atilde;y để ng&agrave;y Quốc tế Thiếu Nhi trở th&agrave;nh lời nhắc rằng: mỗi đứa trẻ đều xứng đ&aacute;ng được y&ecirc;u thương, được bảo vệ v&agrave; được ph&aacute;t triển to&agrave;n diện.</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/lich-su-ngay-quoc-te-thieu-nhi-2.jpg?v=1747045849\" alt=\"\"></p>\r\n<p dir=\"ltr\"><em>Trẻ đều xứng đ&aacute;ng được y&ecirc;u thương, được bảo vệ v&agrave; được ph&aacute;t triển to&agrave;n diện</em></p>\r\n<h2 id=\"y-nghia-cua-ngay-16-trong-doi-song-hien-dai\" dir=\"ltr\">&Yacute; nghĩa của ng&agrave;y 1/6 trong đời sống hiện đại</h2>\r\n<p dir=\"ltr\">Từ một lời nhắc nhở về nỗi đau, ng&agrave;y Quốc tế Thiếu Nhi dần trở th&agrave;nh biểu tượng của y&ecirc;u thương v&agrave; sự quan t&acirc;m. Hiểu r&otilde; lịch sử ng&agrave;y Quốc tế Thiếu Nhi kh&ocirc;ng chỉ gi&uacute;p ch&uacute;ng ta tr&acirc;n trọng hơn thời khắc n&agrave;y, m&agrave; c&ograve;n truyền cảm hứng để dạy trẻ về t&igrave;nh y&ecirc;u thương, l&ograve;ng nh&acirc;n &aacute;i v&agrave; quyền được hạnh ph&uacute;c của mọi bạn nhỏ.&nbsp;</p>\r\n<p dir=\"ltr\">Với phụ huynh, ng&agrave;y n&agrave;y l&agrave; dịp để tạm g&aacute;c những bận rộn, c&ugrave;ng con vui chơi, tr&ograve; chuyện, hoặc đơn giản l&agrave; nắm tay con v&agrave; lắng nghe con nhiều hơn. Bạn c&oacute; thể c&ugrave;ng con đọc những mẩu chuyện cảm động về trẻ em tr&ecirc;n thế giới, c&ugrave;ng vẽ tranh, l&agrave;m thiệp, hoặc tổ chức một &ldquo;ng&agrave;y y&ecirc;u thương&rdquo; nhỏ ngay tại nh&agrave;.</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/lich-su-ngay-quoc-te-thieu-nhi-3.jpg?v=1747045850\" alt=\"\"></p>\r\n<p dir=\"ltr\"><em>Ba mẹ h&atilde;y c&ugrave;ng con vui chơi, tr&ograve; chuyện v&agrave; lắng nghe con nhiều hơn</em></p>\r\n<p dir=\"ltr\">Mykingdom cũng lu&ocirc;n xem 1/6 l&agrave; cơ hội để gi&uacute;p ba mẹ tạo dựng những trải nghiệm &yacute; nghĩa cho con. Kh&ocirc;ng chỉ l&agrave; m&oacute;n qu&agrave;, m&agrave; c&ograve;n l&agrave; thời gian chất lượng, l&agrave; &aacute;nh mắt hạnh ph&uacute;c v&agrave; tiếng cười gi&ograve;n tan của b&eacute;. H&atilde;y cho con thấy rằng, mỗi ng&agrave;y b&ecirc;n gia đ&igrave;nh l&agrave; một đặc &acirc;n. V&agrave; ng&agrave;y 1/6 &ndash; d&ugrave; chỉ một ng&agrave;y &ndash; cũng c&oacute; thể để lại dấu ấn ấm &aacute;p suốt tuổi thơ.</p>\r\n<h2 id=\"quoc-te-thieu-nhi-ngay-cua-nhung-hoat-dong-am-ap\" dir=\"ltr\">Quốc tế thiếu nhi - Ng&agrave;y của những hoạt động ấm &aacute;p&nbsp;</h2>\r\n<p dir=\"ltr\">Tại Mykingdom, ch&uacute;ng t&ocirc;i tin rằng kỷ niệm kh&ocirc;ng nằm ở gi&aacute; trị m&oacute;n qu&agrave; m&agrave; ở cảm x&uacute;c đọng lại. Một buổi picnic nhỏ trong c&ocirc;ng vi&ecirc;n, một buổi tối c&ugrave;ng chơi&nbsp;<a href=\"https://www.mykingdom.com.vn/blogs/choi-cung-con/tro-choi-boardgame-hay-cho-be-tu-3-den-7-tuoi\">boardgame&nbsp;</a>hoặc một m&oacute;n đồ chơi mới m&agrave; con y&ecirc;u th&iacute;ch&hellip; tất cả đều c&oacute; thể trở th&agrave;nh k&yacute; ức đẹp đẽ trong l&ograve;ng trẻ.</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/lich-su-ngay-quoc-te-thieu-nhi-4.jpg?v=1747045850\" alt=\"\"></p>\r\n<p dir=\"ltr\"><em>Tặng con qu&agrave; tặng &yacute; nghĩa trong dịp Quốc tế Thi&ecirc;u Nhi</em></p>\r\n<p dir=\"ltr\">Nếu bạn đang t&igrave;m một m&oacute;n qu&agrave; vừa giải tr&iacute; vừa k&iacute;ch th&iacute;ch tư duy cho con dịp n&agrave;y, c&aacute;c&nbsp;<a href=\"https://www.mykingdom.com.vn/search?q=lego\">sản phẩm LEGO</a>, s&aacute;ch tương t&aacute;c hoặc đồ chơi STEAM lu&ocirc;n l&agrave; lựa chọn tuyệt vời. Để biết th&ecirc;m c&aacute;c hoạt động &yacute; nghĩa cho trẻ trong ng&agrave;y 1/6, mời ba mẹ xem th&ecirc;m b&agrave;i viết&nbsp;<a href=\"https://www.mykingdom.com.vn/blogs/vong-quanh-the-gioi/tet-thieu-nhi-1-6#hoat-dong-y-nghia-trong-ngay-tet-thieu-nhi-16\">Hoạt động &yacute; nghĩa trong ng&agrave;y Tết Thiếu Nhi 1/6</a>.</p>\r\n<p dir=\"ltr\">Với Mykingdom, ch&uacute;ng t&ocirc;i lu&ocirc;n mong rằng mỗi m&ugrave;a 1/6 sẽ l&agrave; cột mốc đ&aacute;ng nhớ để gia đ&igrave;nh th&ecirc;m gần nhau, để tiếng cười trẻ thơ vang khắp mọi nơi, v&agrave; để<strong>&nbsp;</strong><strong>lịch sử ng&agrave;y Quốc tế Thiếu Nhi</strong> tiếp tục truyền cảm hứng cho những điều tốt đẹp trong cuộc sống.</p>', 6, 'img/article_images/1747067921_lich-su-ngay-quoc-te-thieu-nhi_ea51f75a-deb7-44b0-a88e-a606d7ddf271.jpg', '2024-05-15 21:43:57', '2025-05-12 09:38:41'),
(4, 'Độc quyền Online - Hot Wheels trở lại vượt ngàn chông gai', 'Từ 10/3 - 31/3/2025, Mykingdom Online bùng nổ ưu đãi Mua 1 Tặng 1 cực hot, giúp Ba Mẹ dễ dàng chọn ngay quà đỉnh cao cho bé chỉ trong ngày!\r\n\r\n👉  Đừng chần', '<h2 id=\"top-qua-hot-wheels-be-me-ba-me-mua-lien\" dir=\"ltr\">🔥 TOP QU&Agrave; HOT WHEELS &ndash; B&Eacute; M&Ecirc;, BA MẸ MUA LIỀN!</h2>\r\n<p dir=\"ltr\">🎁&nbsp;QU&Agrave; TẶNG KHỦNG:&nbsp;Tặng 1 si&ecirc;u xe Nissan Silvia hoặc 1 si&ecirc;u xe Porsche 356 Outlaw phi&ecirc;n bản giới hạn&nbsp;khi mua Hot Wheels chọn lọc!</p>\r\n<p dir=\"ltr\">🔹&nbsp;<a href=\"https://www.mykingdom.com.vn/products/xe-van-chuyen-cao-toc-gvg37\">Đồ Chơi HOT WHEELS Xe Vận Chuyển Cao Tốc GVG37</a>&nbsp;l&agrave; một xe tải đa năng tuyệt vời, vừa lưu trữ được 20 chiếc xe vừa biến th&agrave;nh đường đua Hot Wheels d&agrave;i tới 6 feet! Khi k&eacute;o chốt ph&iacute;a sau, xe tải mở ra th&agrave;nh đường đua ho&agrave;nh tr&aacute;ng với bệ ph&oacute;ng k&eacute;p từ cabin, tạo n&ecirc;n những m&agrave;n đối đầu gay cấn giữa c&aacute;c xe.&nbsp;👉&nbsp;Gi&aacute; 1.399.000 VNĐ!</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/HotWheels-tro-lai-vuot-ngan-chong-gai-1.jpg?v=1741860444\" alt=\"\"></p>\r\n<p dir=\"ltr\">🔹&nbsp;<a href=\"https://www.mykingdom.com.vn/products/thu-thach-khung-long-t-rex-nuot-chung-sieu-xe-hot-wheels-hkx42\">Đồ Chơi Thử Th&aacute;ch Khủng Long T-Rex Nuốt Chửng Si&ecirc;u Xe HOT WHEELS HKX42</a>&nbsp;mang đến cuộc phi&ecirc;u lưu kịch t&iacute;nh khi trẻ em phải vượt qua khủng long T-Rex khổng lồ để cứu lấy thế giới. Bộ đồ chơi c&oacute; cơ chế trượt v&agrave; v&ograve;ng quay độc đ&aacute;o, gi&uacute;p ph&oacute;ng xe Hot Wheels để hạ gục qu&aacute;i vật, biến đ&ocirc;i mắt T-Rex từ m&agrave;u v&agrave;ng giận dữ sang chữ X bất tỉnh đầy th&uacute; vị.&nbsp;👉&nbsp;Gi&aacute; 1.359.000 VNĐ!</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/HotWheels-tro-lai-vuot-ngan-chong-gai-3.jpg?v=1741860444\" alt=\"\"></p>\r\n<p dir=\"ltr\">🔹&nbsp;<a href=\"https://www.mykingdom.com.vn/products/bo-thu-thach-duong-dua-xoan-kep-xoay-vong-hot-wheels-htk17\">Bộ Đồ Chơi Thử Th&aacute;ch Đường Đua Xoắn K&eacute;p Xoay V&ograve;ng Hot Wheels HTK17</a>&nbsp;c&oacute; thiết kế xoắn k&eacute;p v&agrave; v&ograve;ng xoay độc đ&aacute;o, tạo n&ecirc;n những pha đua xe đầy ngoạn mục. H&atilde;y đặt hai si&ecirc;u xe Hot Wheels 1:64 l&ecirc;n đường đua song song, khởi động c&ocirc;ng tắc v&agrave; vượt qua chướng ngại để trở th&agrave;nh người chiến thắng nh&eacute; c&aacute;c b&eacute;!&nbsp;👉&nbsp;Gi&aacute; 1.099.000 VNĐ VNĐ!</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/HotWheels-tro-lai-vuot-ngan-chong-gai-4.jpg?v=1741860444\" alt=\"\"></p>\r\n<p dir=\"ltr\"><br>🔹<a href=\"https://www.mykingdom.com.vn/products/chien-xe-ca-map-cuong-no-gvg36\">M&ocirc; H&igrave;nh Đồ Chơi Hot Wheels Chiến Xe C&aacute; Mập Cuồng Nộ (GVG36)</a>&nbsp;với cơ chế cuộn d&acirc;y đặc biệt, c&aacute; mập c&oacute; thể ngoạm v&agrave; nuốt chiếc xe v&agrave;o bụng khi b&eacute; đẩy xe, tạo trải nghiệm th&uacute; vị v&agrave; độc đ&aacute;o. Chiến xe c&aacute; mập chứa đến 5 xe Hot Wheels v&agrave; c&oacute; đường tho&aacute;t ở ph&iacute;a sau để dễ d&agrave;ng lấy xe ra, ph&ugrave; hợp cho trẻ em từ 4 tuổi trở l&ecirc;n.👉&nbsp;Gi&aacute; 769.000 VNĐ!</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/HotWheels-tro-lai-vuot-ngan-chong-gai-5.jpg?v=1741860444\" alt=\"\"></p>\r\n<p dir=\"ltr\">🔹<a href=\"https://www.mykingdom.com.vn/products/bo-10-sieu-xe-hot-wheels-54886\">Đồ Chơi Bộ 10 Si&ecirc;u Xe Hot Wheels 54886</a>&nbsp;l&agrave; lựa chọn tuyệt vời cho c&aacute;c nh&agrave; sưu tập v&agrave; những người đam m&ecirc; xe hơi ở mọi lứa tuổi. Bộ gồm 10 xe Hot Wheels tỉ lệ 1:64 được thiết kế tinh xảo từ nhựa v&agrave; kim loại cao cấp, với chi tiết sắc n&eacute;t, lốp xe cao su ch&acirc;n thực v&agrave; m&agrave;u sắc cuốn h&uacute;t.&nbsp;&nbsp;👉 Gi&aacute;&nbsp;679.000 VNĐ</p>\r\n<p dir=\"ltr\"><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/files/HotWheels-tro-lai-vuot-ngan-chong-gai-2.jpg?v=1741860444\" alt=\"\"></p>\r\n<p dir=\"ltr\">Mua ngay!!! SỐ LƯỢNG C&Oacute; HẠN&nbsp;</p>\r\n<p dir=\"ltr\">&nbsp;</p>\r\n<h2 id=\"mua-de-nhu-tro-ban-tay-chi-4-buoc\" dir=\"ltr\">🛒 MUA DỄ NHƯ TRỞ B&Agrave;N TAY &ndash; CHỈ 4 BƯỚC:</h2>\r\n<p dir=\"ltr\">1️⃣ Truy cập website ch&iacute;nh thức:<a href=\"https://www.mykingdom.com.vn/pages/doc-quyen-online\">&nbsp;Mykingdom.com.vn</a>&nbsp;</p>\r\n<p dir=\"ltr\">2️⃣ Chọn sản phẩm y&ecirc;u th&iacute;ch v&agrave; th&ecirc;m v&agrave;o giỏ h&agrave;ng&nbsp;</p>\r\n<p dir=\"ltr\">3️⃣ Thanh to&aacute;n dễ d&agrave;ng với nhiều phương thức linh hoạt&nbsp;</p>\r\n<p dir=\"ltr\">4️⃣ Nhận h&agrave;ng ngay với giao h&agrave;ng si&ecirc;u tốc trong&nbsp;4h, freeship từ 500.000 VNĐ</p>\r\n<p dir=\"ltr\">☎ Hotline hỗ trợ: 1900 1208<br>📩 Inbox hoặc comment để đặt h&agrave;ng ngay!</p>', 6, 'img/article_images/1747067816_hotwheels-vuot-ngan-chong-gai.jpg', '2024-06-08 08:00:52', '2025-05-12 09:36:56');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `brands`
--

INSERT INTO `brands` (`id`, `name`, `created_at`, `updated_at`) VALUES
(0, 'Chưa gắn nhãn hãng', '2024-05-07 05:42:53', '2024-05-07 05:43:02'),
(12, 'SUNRISEPOP', '2025-05-12 09:47:09', '2025-05-12 09:47:09'),
(13, 'AMONG US', '2025-05-13 06:23:07', '2025-05-13 06:23:07'),
(14, 'DINOS', '2025-05-13 06:23:17', '2025-05-13 06:23:17'),
(15, 'COOLKISDS', '2025-05-13 06:23:38', '2025-05-13 06:23:38'),
(16, 'EOLO', '2025-05-13 20:10:52', '2025-05-13 20:10:52'),
(17, 'HEYONE', '2025-05-13 20:11:10', '2025-05-13 20:11:10'),
(18, 'IWKO', '2025-05-13 20:11:26', '2025-05-13 20:11:34');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(46, 10, '2025-05-13 18:35:37', '2025-05-13 18:35:37'),
(58, 18, '2025-05-29 08:16:57', '2025-05-29 08:16:57'),
(61, 19, '2025-05-30 06:15:07', '2025-05-30 06:15:07');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(124, 58, 32, 1, '2025-05-29 08:33:05', '2025-05-29 08:33:05'),
(125, 58, 33, 1, '2025-05-29 08:33:21', '2025-05-29 08:33:21'),
(126, 58, 35, 1, '2025-05-29 08:33:26', '2025-05-29 08:33:26'),
(151, 61, 37, 1, '2025-05-30 06:15:07', '2025-05-30 06:15:07');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `catalogs`
--

CREATE TABLE `catalogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `catalog_name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `catalogs`
--

INSERT INTO `catalogs` (`id`, `catalog_name`, `parent_id`, `created_at`, `updated_at`) VALUES
(0, 'Không có danh mục cha', 0, '2024-05-03 23:07:20', '2024-05-03 23:07:20'),
(5, 'Sản phẩm', 0, '2024-05-03 14:45:30', '2025-05-10 07:55:25'),
(19, 'Đồ chơi theo phim', 5, '2025-05-10 08:50:58', '2025-05-10 08:50:58'),
(20, 'Đồ chơi phương tiện', 5, '2025-05-10 08:51:13', '2025-05-10 08:51:19'),
(21, 'Đồ chơi lắp ghép', 5, '2025-05-10 08:51:39', '2025-05-10 08:51:39'),
(26, 'Ưu Đãi Độc Quyền Website', 32, '2025-05-13 06:52:35', '2025-05-13 10:18:34'),
(27, 'Danh mục Hot', 32, '2025-05-13 06:56:19', '2025-05-13 10:18:45'),
(28, 'Hàng Mới Về - Bé Thích Mê', 32, '2025-05-13 06:59:47', '2025-05-13 10:18:53'),
(29, 'Săn deal giá sốc', 32, '2025-05-13 07:03:11', '2025-05-13 10:19:02'),
(32, 'Độc quyền online', 0, '2025-05-13 10:18:17', '2025-05-13 10:18:17');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `features`
--

CREATE TABLE `features` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `features`
--

INSERT INTO `features` (`id`, `name`, `created_at`, `updated_at`) VALUES
(0, 'Chưa xác định thiết kế', '2024-05-07 05:42:02', '2024-05-07 05:42:10'),
(26, 'Đồ chơi truyền thống', '2025-05-22 08:34:05', '2025-05-22 08:34:05'),
(27, 'Đồ chơi hiện đại – công nghệ', '2025-05-22 08:34:14', '2025-05-22 08:34:14'),
(28, 'Đồ chơi giáo dục (STEAM)', '2025-05-22 08:34:28', '2025-05-22 08:34:28'),
(29, 'Đồ chơi mô phỏng (role-play)', '2025-05-22 08:34:37', '2025-05-22 08:34:37'),
(30, 'Đồ chơi xây dựng – lắp ráp', '2025-05-22 08:34:46', '2025-05-22 08:34:46'),
(31, 'Đồ chơi vận động', '2025-05-22 08:34:58', '2025-05-22 08:34:58'),
(32, 'Đồ chơi mỹ thuật & sáng tạo', '2025-05-22 08:35:06', '2025-05-22 08:35:06'),
(33, 'Đồ chơi theo nhân vật / thương hiệu', '2025-05-22 08:35:15', '2025-05-22 08:35:15');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `footer`
--

CREATE TABLE `footer` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `hotline1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hotline2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hotline3` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hotline4` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_facebook` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_zalo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_instagram` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_tiktok` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `footer`
--

INSERT INTO `footer` (`id`, `hotline1`, `hotline2`, `hotline3`, `hotline4`, `address`, `email`, `link_facebook`, `link_zalo`, `link_instagram`, `link_tiktok`, `created_at`, `updated_at`) VALUES
(1, '012.456.7890', '012.456.7890', '012.456.7890', '012.456.7890', 'Tây Mỗ, Nam Từ Liêm, Hà Nội, Việt Nam', 'damtrungkien229@gmail.com', 'https://www.facebook.com/mykingdomvn', '096.253.8373', 'https://www.instagram.com/mykingdomvn', 'https://www.tiktok.com/mykingdomvn', '2024-05-29 02:28:52', '2025-05-13 09:11:17');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `images`
--

CREATE TABLE `images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `images`
--

INSERT INTO `images` (`id`, `image_link`, `group`, `created_at`, `updated_at`) VALUES
(1, '1746889526_logo-254x76_1.PNG', 1, '2024-05-16 12:30:39', '2025-05-10 08:05:26'),
(2, '1750580197_6._1280x496_3804e48f-8542-4403-96c8-be60ea2f6a99.webp', 2, NULL, '2025-06-22 01:16:37'),
(3, '1750580197_header-banner__1280x496px.webp', 2, NULL, '2025-06-22 01:16:37'),
(4, '1750580197_panini_1280_x_496_1.webp', 2, NULL, '2025-06-22 01:16:37'),
(5, '1747067610_resized_image_1.jpg', 3, NULL, '2025-05-12 09:33:30'),
(6, '1747067610_resized_image_3.jpg', 3, NULL, '2025-05-12 09:33:30'),
(7, '1747067610_resized_image_4.jpg', 3, NULL, '2025-05-12 09:33:30'),
(8, '1747067610_resized_image_2.jpg', 3, NULL, '2025-05-12 09:33:30');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_05_02_042426_create_admin_table', 1),
(7, '2024_05_02_042513_create_catalog_table', 1),
(8, '2024_05_02_042523_create_product_table', 2),
(9, '2024_05_02_042533_create_transaction_table', 3),
(10, '2024_05_02_042544_create_order_table', 3),
(11, '2024_05_03_010324_rename_tables', 4),
(12, '2024_05_03_012747_change_password_length', 5),
(13, '2024_05_03_191106_add_role_and_emails_to_admins', 6),
(15, '2024_05_03_203336_changedefaultparentid', 7),
(16, '2024_05_05_021418_create_brand_table', 8),
(22, '2024_05_05_021439_create_feature_table', 9),
(23, '2024_05_05_021431_create_type_table', 10),
(24, '2024_05_05_023858_edit_products_table', 11),
(25, '2024_05_05_025531_edit_products_table_catalog_id', 12),
(28, '2024_05_05_025904_edit_products_table_catalog_id_column', 13),
(30, '2024_05_16_025758_create_articles_table', 14),
(31, '2024_05_16_120707_create_images_table', 15),
(32, '2024_05_20_132352_rename_image_link_column_in_images_table', 16),
(33, '2024_05_29_022259_create_table_footer', 17),
(34, '2024_06_08_132444_alter_image_link_columns_in_products_table', 18),
(35, '2024_06_11_101039_add_phonenumber_to_users_table', 19),
(36, '2024_06_11_110140_create_policies_table', 20),
(37, '2024_06_11_110657_add_content_to_policies_table', 21),
(38, '2024_06_20_081538_create_carts_table', 22),
(40, '2024_06_20_081545_create_cart_items_table', 23),
(41, '2024_06_21_083428_update_orders_table', 24),
(42, '2024_06_21_084858_create_order_items_table', 25),
(43, '2024_06_21_090823_remove_orders_table', 26),
(44, '2024_06_21_100412_add_status_to_orders_table', 27),
(45, '2024_06_23_090658_add_payment_status_to_orders_table', 28),
(47, '2024_06_26_054858_update_order_items', 29),
(48, '2024_06_30_050843_add_address_to_users_table', 30),
(49, '2024_06_30_051629_add_address_to_users_table', 31),
(50, '2024_06_30_051729_add_address_to_users_table', 31),
(51, '2024_06_30_132211_add_revenue_to_orders_table', 32),
(52, '2024_07_01_105425_create_product_reviews_table', 33),
(53, '2025_05_29_000001_add_receiver_info_to_orders_table', 34);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Chưa giao',
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Chưa thanh toán',
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Gọi điện cho khách xác nhận địa chỉ',
  `revenue` decimal(15,2) DEFAULT NULL,
  `receiver_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receiver_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `total_amount`, `created_at`, `updated_at`, `user_id`, `payment_method`, `status`, `payment_status`, `address`, `revenue`, `receiver_name`, `receiver_phone`) VALUES
(33, 299000, '2025-05-13 05:41:08', '2025-05-13 08:02:14', 7, 'cod', 'Đã giao', 'Đã thanh toán', 'Mai dịch cầu giấy hà nội', 149000.00, NULL, NULL),
(35, 1194000, '2025-05-13 08:12:47', '2025-05-13 08:13:17', 8, 'cod', 'Đã giao', 'Đã thanh toán', 'khu 2 hoàng cương thanh ba phú thọ', 294000.00, NULL, NULL),
(36, 1940000000, '2025-05-13 08:17:46', '2025-05-13 08:18:04', 8, 'cod', 'Đã giao', 'Đã thanh toán', 'hà nội', 440000000.00, NULL, NULL),
(39, 2518000, '2025-05-13 09:42:09', '2025-05-13 09:42:09', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'hà nội', 518000.00, NULL, NULL),
(40, 22740000, '2025-05-14 08:27:00', '2025-05-14 08:27:29', 12, 'cod', 'Đã giao', 'Đã thanh toán', 'Khu 2 hoàng cương thanh ba phú thọ', 7740000.00, NULL, NULL),
(41, 1259000, '2025-05-15 02:35:14', '2025-05-15 02:35:14', 13, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Mai dịch cầu giấy hà nội', 259000.00, NULL, NULL),
(42, 12590000, '2025-05-16 00:12:03', '2025-05-16 00:19:58', 14, 'cod', 'Đã giao', 'Đã thanh toán', 'Mai dịch cầu giấy hà nội', 2590000.00, NULL, NULL),
(43, 2274000, '2025-05-22 08:40:03', '2025-05-22 09:12:40', 15, 'cod', 'Đã giao', 'Đã thanh toán', 'Mai dịch cầu giấy hà nội', 774000.00, NULL, NULL),
(44, 1247000, '2025-05-22 09:31:39', '2025-05-22 09:31:39', 15, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Mai dịch cầu giấy hà nội', 447000.00, NULL, NULL),
(45, 2274000, '2025-05-22 09:37:23', '2025-05-22 09:37:23', 15, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Lục ngạn bắc giang', 774000.00, NULL, NULL),
(46, 1259000, '2025-05-29 06:33:06', '2025-05-29 06:33:06', 16, 'bank_transfer', 'Chưa giao', 'Chưa thanh toán', 'Hà Nội', 259000.00, NULL, NULL),
(47, 1247000, '2025-05-29 06:35:16', '2025-05-29 06:35:16', 16, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Sài gòn', 447000.00, NULL, NULL),
(48, 404000, '2025-05-29 06:59:14', '2025-05-29 06:59:14', 16, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Khu 2 hoàng cương thnah ba phú thọ', 54000.00, 'Đàm Trung Kiên', '037695259'),
(49, 322000, '2025-05-29 07:01:23', '2025-05-29 07:01:23', 17, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Hà Nội', 172000.00, 'Đàm Trung Kiên', '0385910777'),
(50, 479000, '2025-05-29 07:42:27', '2025-05-29 07:42:27', 18, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Trung Quốc', -21000.00, 'Sếp mai sino', '307695259'),
(51, 35433000, '2025-05-30 00:19:15', '2025-05-30 00:19:40', 19, 'cod', 'Đã giao', 'Đã thanh toán', 'Hà Nội', 8583000.00, 'Đàm Trung Kiên', '0376952599'),
(52, 14744000, '2025-05-30 05:58:33', '2025-05-30 05:59:16', 19, 'cod', 'Đã giao', 'Đã thanh toán', 'Đà Nẵng', 5244000.00, 'Khongbietten', '123456789'),
(53, 1940000, '2025-06-20 08:40:31', '2025-06-20 08:40:31', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'hà nội', 440000.00, 'tạ đức chung', '37695259'),
(54, 1259000, '2025-06-20 19:41:31', '2025-06-22 00:30:52', 8, 'cod', 'Đã giao', 'Đã thanh toán', 'hà nội', 259000.00, 'tạ đức chung', '37695259'),
(55, 1247000, '2025-06-20 19:59:44', '2025-06-20 20:13:34', 8, 'cod', 'Đã giao', 'Đã thanh toán', 'hà nội', 447000.00, 'tạ đức chung', '37695259'),
(56, 1940000, '2025-06-20 20:13:04', '2025-06-20 20:13:20', 8, 'cod', 'Đã giao', 'Đã thanh toán', 'hà nội', 440000.00, 'tạ đức chung', '37695259'),
(57, 5184000, '2025-06-22 01:53:41', '2025-06-22 01:53:41', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'hn', 1534000.00, 'tạ đức chung', '37695259'),
(59, 2274000, '2025-06-22 02:07:38', '2025-06-22 02:07:38', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Nam từ liêm - Hà Nội', 774000.00, 'tạ đức chung', '37695259'),
(60, 1259000, '2025-06-22 02:08:21', '2025-06-22 02:08:21', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Nam từ liêm - Hà Nội', 259000.00, 'botenkien', '37695259'),
(61, 1940000, '2025-06-22 02:08:48', '2025-06-22 02:08:48', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Nam từ liêm - Hà Nội', 440000.00, 'kien', '37695259'),
(63, 2274000, '2025-06-22 02:15:29', '2025-06-22 02:17:02', 8, 'cod', 'Đã giao', 'Đã thanh toán', 'Nam từ liêm - Hà Nội', 774000.00, 'tạ đức chung', '37695259'),
(64, 322000, '2025-06-22 02:27:04', '2025-06-22 02:27:04', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Nam từ liêm - Hà Nội', 172000.00, 'tạ đức chung', '37695259'),
(65, 1259000, '2025-06-22 02:31:28', '2025-06-22 02:33:25', 8, 'cod', 'Đã giao', 'Đã thanh toán', 'Nam từ liêm - Hà Nội', 259000.00, 'tạ đức chung', '37695259'),
(66, 755000, '2025-06-22 02:34:07', '2025-06-22 02:34:07', 8, 'cod', 'Chưa giao', 'Chưa thanh toán', 'Nam từ liêm - Hà Nội', 255000.00, 'tạ đức chung', '37695259');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `quantity`, `price`, `created_at`, `updated_at`, `product_name`) VALUES
(50, 33, 1, 299000.00, '2025-05-13 05:41:08', '2025-05-13 05:41:08', 'Đồ Chơi Vật Phẩm Nhân Vật Trang Trí - Aki Chainsaw Man SUNRISEPOP CMAC038'),
(52, 35, 6, 199000.00, '2025-05-13 08:12:47', '2025-05-13 08:12:47', 'Robot biến hình xe cứu hộ Babe Roy ROBOCAR POLI ZR919'),
(53, 36, 1000, 1940000.00, '2025-05-13 08:17:47', '2025-05-13 08:17:47', 'Xe đạp trẻ em Chipmunk 18 inch Màu Xanh CM18-1'),
(56, 39, 2, 1259000.00, '2025-05-13 09:42:09', '2025-05-13 09:42:09', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(57, 40, 10, 2274000.00, '2025-05-14 08:27:00', '2025-05-14 08:27:00', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(58, 41, 1, 1259000.00, '2025-05-15 02:35:14', '2025-05-15 02:35:14', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(59, 42, 10, 1259000.00, '2025-05-16 00:12:03', '2025-05-16 00:12:03', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(60, 43, 1, 2274000.00, '2025-05-22 08:40:03', '2025-05-22 08:40:03', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(61, 44, 1, 1247000.00, '2025-05-22 09:31:39', '2025-05-22 09:31:39', 'Đồ chơi lắp ráp Mô hình Cáo đỏ LEGO CREATOR 31154'),
(62, 45, 1, 2274000.00, '2025-05-22 09:37:23', '2025-05-22 09:37:23', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(63, 46, 1, 1259000.00, '2025-05-29 06:33:06', '2025-05-29 06:33:06', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(64, 47, 1, 1247000.00, '2025-05-29 06:35:16', '2025-05-29 06:35:16', 'Đồ chơi lắp ráp Mô hình Cáo đỏ LEGO CREATOR 31154'),
(65, 48, 1, 404000.00, '2025-05-29 06:59:14', '2025-05-29 06:59:14', 'Trạm Giữ Xe Hot Wheels City HOT WHEELS HDR24'),
(66, 49, 1, 322000.00, '2025-05-29 07:01:23', '2025-05-29 07:01:23', 'Ba Lô Fancy - Ban Nhạc Tinh Nghịch CLEVERHIPPO BK1105'),
(67, 50, 1, 479000.00, '2025-05-29 07:42:27', '2025-05-29 07:42:27', 'Đồ Chơi Lắp Ráp Tàu Lửa Học Đếm Số LEGO DUPLO 10954'),
(68, 51, 2, 311000.00, '2025-05-30 00:19:15', '2025-05-30 00:19:15', 'Robot Siêu Cảnh Sát Tuần Tra Patrol Cop Điện Năng Miniforce 505001'),
(69, 51, 17, 1259000.00, '2025-05-30 00:19:15', '2025-05-30 00:19:15', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(70, 51, 2, 1247000.00, '2025-05-30 00:19:15', '2025-05-30 00:19:15', 'Đồ chơi lắp ráp Mô hình Cáo đỏ LEGO CREATOR 31154'),
(71, 51, 7, 404000.00, '2025-05-30 00:19:15', '2025-05-30 00:19:15', 'Trạm Giữ Xe Hot Wheels City HOT WHEELS HDR24'),
(72, 51, 6, 322000.00, '2025-05-30 00:19:15', '2025-05-30 00:19:15', 'Ba Lô Fancy - Ban Nhạc Tinh Nghịch CLEVERHIPPO BK1105'),
(73, 51, 2, 1940000.00, '2025-05-30 00:19:15', '2025-05-30 00:19:15', 'Xe đạp trẻ em Chipmunk 18 inch Màu Xanh CM18-1'),
(74, 51, 1, 2274000.00, '2025-05-30 00:19:15', '2025-05-30 00:19:15', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(75, 52, 10, 1247000.00, '2025-05-30 05:58:33', '2025-05-30 05:58:33', 'Đồ chơi lắp ráp Mô hình Cáo đỏ LEGO CREATOR 31154'),
(76, 52, 1, 2274000.00, '2025-05-30 05:58:33', '2025-05-30 05:58:33', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(77, 53, 1, 1940000.00, '2025-06-20 08:40:31', '2025-06-20 08:40:31', 'Xe đạp trẻ em Chipmunk 18 inch Màu Xanh CM18-1'),
(78, 54, 1, 1259000.00, '2025-06-20 19:41:31', '2025-06-20 19:41:31', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(79, 55, 1, 1247000.00, '2025-06-20 19:59:44', '2025-06-20 19:59:44', 'Đồ chơi lắp ráp Mô hình Cáo đỏ LEGO CREATOR 31154'),
(80, 56, 1, 1940000.00, '2025-06-20 20:13:04', '2025-06-20 20:13:04', 'Xe đạp trẻ em Chipmunk 18 inch Màu Xanh CM18-1'),
(81, 57, 1, 1247000.00, '2025-06-22 01:53:41', '2025-06-22 01:53:41', 'Đồ chơi lắp ráp Mô hình Cáo đỏ LEGO CREATOR 31154'),
(82, 57, 1, 1259000.00, '2025-06-22 01:53:42', '2025-06-22 01:53:42', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(83, 57, 1, 2274000.00, '2025-06-22 01:53:42', '2025-06-22 01:53:42', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(84, 57, 1, 404000.00, '2025-06-22 01:53:42', '2025-06-22 01:53:42', 'Trạm Giữ Xe Hot Wheels City HOT WHEELS HDR24'),
(86, 59, 1, 2274000.00, '2025-06-22 02:07:38', '2025-06-22 02:07:38', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(87, 60, 1, 1259000.00, '2025-06-22 02:08:21', '2025-06-22 02:08:21', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(88, 61, 1, 1940000.00, '2025-06-22 02:08:48', '2025-06-22 02:08:48', 'Xe đạp trẻ em Chipmunk 18 inch Màu Xanh CM18-1'),
(90, 63, 1, 2274000.00, '2025-06-22 02:15:29', '2025-06-22 02:15:29', 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18'),
(91, 64, 1, 322000.00, '2025-06-22 02:27:04', '2025-06-22 02:27:04', 'Ba Lô Fancy - Ban Nhạc Tinh Nghịch CLEVERHIPPO BK1105'),
(92, 65, 1, 1259000.00, '2025-06-22 02:31:28', '2025-06-22 02:31:28', 'Thảm chơi piano FISHER PRICE MATTEL FGG45'),
(93, 66, 1, 755000.00, '2025-06-22 02:34:07', '2025-06-22 02:34:07', 'Xe scooter 3 bánh Royal Baby RO203M-3 xanh đen');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('damtrungkien229@gmail.com', '$2y$12$RkN6h4oLT3GOApZNnvAJAOEcYJ/FonFVTmvxS6SsdCdJMk/ZerZfS', '2025-05-29 07:24:15');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `policies`
--

CREATE TABLE `policies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `policies`
--

INSERT INTO `policies` (`id`, `name`, `group`, `content`, `created_at`, `updated_at`) VALUES
(1, 'Chính sách bảo mật', 'secure', '<ul id=\"Slider-template--18891036098839__1d09e513-a15f-4bbe-ab00-4a5d65c5fa12\" class=\"normal custom-columns  multicolumn-list contains-content-container grid grid--1-col-tablet-down grid--1-col-desktop\" role=\"list\" data-size=\"6\">\r\n<li id=\"Slide-template--18891036098839__1d09e513-a15f-4bbe-ab00-4a5d65c5fa12-1\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">1. Mục đ&iacute;ch thu thập th&ocirc;ng tin c&aacute; nh&acirc;n</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Bạn c&oacute; thể gh&eacute; thăm v&agrave; duyệt Website của ch&uacute;ng t&ocirc;i b&igrave;nh thường m&agrave; kh&ocirc;ng tiết lộ Th&ocirc;ng tin C&aacute; nh&acirc;n của m&igrave;nh.</p>\r\n<p>Tuy nhi&ecirc;n, trong trường hợp bạn muốn mua h&agrave;ng, bạn cần phải đăng k&yacute;: (a) họ v&agrave; t&ecirc;n của bạn, (b) số điện thoại, (c) địa chỉ thư điện tử, (d) mật khẩu, (e) ng&agrave;y sinh; (f) địa chỉ nơi cư tr&uacute; với Website.</p>\r\n<p>Mục đ&iacute;ch thu nhập th&ocirc;ng tin l&agrave; để ch&uacute;ng t&ocirc;i c&oacute; cơ sở để x&aacute;c nhận đơn h&agrave;ng của qu&yacute; vị.</p>\r\n<p>Nếu bạn đ&atilde; l&agrave; th&agrave;nh vi&ecirc;n của website Cleverhippo.vn th&igrave; bạn chỉ cần chọn đổi mật khẩu để k&iacute;ch hoạt t&agrave;i khoản tr&ecirc;n trang Mykingdom.com.vn.</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891036098839__1d09e513-a15f-4bbe-ab00-4a5d65c5fa12-2\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">2. Phạm vi sử dụng th&ocirc;ng tin</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Cung cấp th&ocirc;ng tin quảng b&aacute;, khuyến m&atilde;i.</p>\r\n<p>X&aacute;c nhận đặt h&agrave;ng hoặc c&aacute;c dịch vụ Qu&yacute; kh&aacute;ch y&ecirc;u cầu.</p>\r\n<p>Cải thiện v&agrave; n&acirc;ng cao chất lượng dịch vụ b&aacute;n h&agrave;ng.</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891036098839__1d09e513-a15f-4bbe-ab00-4a5d65c5fa12-3\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">3. Thời gian lưu trữ th&ocirc;ng tin</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Th&ocirc;ng tin sẽ được lưu trữ từ khi kh&aacute;ch h&agrave;ng cung cấp tr&ecirc;n hệ thống của Mykingdom.com.vn v&agrave; kh&ocirc;ng bị mất đi ( lưu trữ vĩnh viễn).</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891036098839__1d09e513-a15f-4bbe-ab00-4a5d65c5fa12-4\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">4. Những người hoặc tổ chức c&oacute; thể được tiếp cận với th&ocirc;ng tin đ&oacute;</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Ch&uacute;ng t&ocirc;i cam kết kh&ocirc;ng chia sẻ hay tiết lộ dữ liệu th&ocirc;ng tin của Qu&yacute; kh&aacute;ch cho một b&ecirc;n thứ 3 n&agrave;o kh&aacute;c. Ngoại trừ c&aacute;c trường hợp sau:</p>\r\n<ul>\r\n<li>C&aacute;c đối t&aacute;c vận chuyển, truyền th&ocirc;ng v&agrave; xử l&yacute; th&ocirc;ng tin.</li>\r\n<li>C&aacute;c cơ quan nh&agrave; nước c&oacute; thẩm quyền với y&ecirc;u cầu cụ thể.</li>\r\n</ul>\r\n<p>Khi nhận th&ocirc;ng tin từ kh&aacute;ch h&agrave;ng cung cấp, ch&uacute;ng t&ocirc;i đảm bảo an to&agrave;n v&agrave; bảo mật to&agrave;n bộ th&ocirc;ng tin bằng c&aacute;c c&ocirc;ng cụ v&agrave; giải ph&aacute;p bảo mật tốt nhất.</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891036098839__1d09e513-a15f-4bbe-ab00-4a5d65c5fa12-5\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">5. Địa chỉ của đơn vị thu thập v&agrave; quản l&yacute; th&ocirc;ng tin</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>C&ocirc;ng ty cổ phần Việt Tinh Anh</p>\r\n<p>Địa chỉ: 33-35 đường số D4, khu Đ&ocirc; thị mới Him Lam, Phường T&acirc;n Hưng, Quận 7, TP. Hồ Ch&iacute; Minh</p>\r\n<p>Email:&nbsp;<a title=\"mailto:hotro@mykingdom.com.vn\" href=\"mailto:hotro@mykingdom.com.vn\" target=\"_blank\" rel=\"noopener\">hotro@mykingdom.com.vn</a></p>\r\n<p>Điện thoại: Hot Line:&nbsp;<a title=\"tel:19001208\" href=\"tel:19001208\" target=\"_blank\" rel=\"noopener\">1900 1208</a>&nbsp;(Từ thứ Hai đến thứ Bảy (08:00 - 17:00) Chủ nhật (08:00 - 12:00))</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891036098839__1d09e513-a15f-4bbe-ab00-4a5d65c5fa12-6\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">6. Thay đổi th&ocirc;ng tin</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Nếu Qu&yacute; kh&aacute;ch h&agrave;ng muốn:</p>\r\n<ul>\r\n<li>Từ chối việc nhận bất kỳ th&ocirc;ng tin khuyến mại, quảng c&aacute;o, email, bản tin, tin nhắn văn bản, cuộc gọi điện thoại v&agrave; thư.</li>\r\n<li>Chỉnh sửa, thay đổi th&ocirc;ng tin c&aacute; nh&acirc;n</li>\r\n</ul>\r\n<p>Qu&yacute; kh&aacute;ch vui l&ograve;ng li&ecirc;n hệ Hot Line:&nbsp;<a title=\"tel:19001208\" href=\"tel:19001208\" target=\"_blank\" rel=\"noopener\">1900 1208</a> (Từ thứ Hai đến thứ Bảy (08:00 - 17:00) Chủ nhật (08:00 - 12:00)), hoặc địa chỉ email hotro@mykingdom.com.vn để được hướng dẫn chi tiết.</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n</ul>', NULL, '2025-05-10 10:09:45'),
(2, 'Chính sách đổi trả', 'return', '<ul id=\"Slider-template--18891644731671__e17b73c3-3eca-4331-9ed8-ff1771e3e6ab\" class=\"normal custom-columns  multicolumn-list contains-content-container grid grid--1-col-tablet-down grid--1-col-desktop\" role=\"list\" data-size=\"6\">\r\n<li id=\"Slide-template--18891644731671__e17b73c3-3eca-4331-9ed8-ff1771e3e6ab-1\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">1. Ch&iacute;nh s&aacute;ch bảo h&agrave;nh</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Sản phẩm c&ograve;n trong thời gian bảo h&agrave;nh được ghi nhận tr&ecirc;n phiếu bảo h&agrave;nh hoặc h&oacute;a đơn mua h&agrave;ng của webiste Mykingdom v&agrave; được x&aacute;c định l&agrave; lỗi nh&agrave; sản xuất. Việc x&aacute;c định lỗi được thực hiện đơn phương bởi cửa h&agrave;ng Mykingdom.</p>\r\n<p>Kh&aacute;ch h&agrave;ng c&oacute; thể đem sản phẩm đến c&aacute;c cửa h&agrave;ng trong chuỗi hệ thống cửa h&agrave;ng Mykingdom ghi tr&ecirc;n phiếu bảo h&agrave;nh hoặc gửi sản phẩm về cửa h&agrave;ng ghi tr&ecirc;n h&oacute;a đơn qua đường bưu điện. Chi ph&iacute; vận chuyển sẽ do kh&aacute;ch h&agrave;ng chi trả.</p>\r\n<p>Ph&iacute;a Mykingdom sẽ tiến h&agrave;nh kiểm tra tổng quan sản phẩm, nếu ph&aacute;t hiện lỗi hư hỏng do từ ph&iacute;a Kh&aacute;ch h&agrave;ng kh&ocirc;ng phải lỗi kỷ thuật từ nh&agrave; sản xuất (Bể, nước v&agrave;o sản phẩm, ..) th&igrave; Mykingdom tư vấn cho Kh&aacute;ch h&agrave;ng v&agrave; từ chối tiếp nhận bảo h&agrave;nh. Nếu KH vẫn mong muốn được hỗ trợ sửa chữa th&igrave; tư vấn cho Kh&aacute;ch h&agrave;ng theo Quy tr&igrave;nh sửa chữa t&iacute;nh ph&iacute;.</p>\r\n<p>Thời gian bảo h&agrave;nh:</p>\r\n<ul>\r\n<li>Khu vực HCM: 7 ng&agrave;y l&agrave;m việc (kể cả thời gian vận chuyển)</li>\r\n<li>Khu vực tỉnh: 17 ng&agrave;y l&agrave;m việc (kể cả thời gian vận chuyển)</li>\r\n</ul>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891644731671__e17b73c3-3eca-4331-9ed8-ff1771e3e6ab-2\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">2. Điều kiện được đổi / trả h&agrave;ng h&oacute;a</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Sản phẩm bị lỗi kỹ thuật do nh&agrave; sản xuất hoặc thiếu chi tiết nhưng b&ecirc;n ngo&agrave;i sản phẩm kh&ocirc;ng bị trầy xước/ bể/ vỡ/ m&oacute;p m&eacute;o.</p>\r\n<p>Sản phẩm kh&aacute;ch h&agrave;ng nhận kh&ocirc;ng đ&uacute;ng sản phẩm đ&atilde; đặt h&agrave;ng v&agrave; sản phẩm c&ograve;n bao b&igrave; nguy&ecirc;n vẹn, kh&ocirc;ng bị r&aacute;ch/ m&oacute;p.</p>\r\n<p>Sản phẩm c&oacute; bao b&igrave; cũ, bị m&oacute;p m&eacute;o, trầy xước kh&ocirc;ng phải do lỗi của kh&aacute;ch h&agrave;ng (ngoại trừ sản phẩm được th&ocirc;ng tin l&agrave; h&agrave;ng b&aacute;n thanh l&yacute;).</p>\r\n<p>Qu&yacute; kh&aacute;ch vui l&ograve;ng đ&iacute;nh k&egrave;m video b&oacute;c hộp h&agrave;ng để đối chứng.</p>\r\n<p>Thời gian đổi trả trong v&ograve;ng 03 ng&agrave;y kể từ ng&agrave;y kh&aacute;ch h&agrave;ng nhận được h&agrave;ng h&oacute;a (thời gian n&agrave;y căn cứ thời gian kh&aacute;ch h&agrave;ng k&yacute; nhận tr&ecirc;n vận đơn giao h&agrave;ng). Sản phẩm đổi trả phải c&ograve;n h&oacute;a đơn b&aacute;n h&agrave;ng do Cửa h&agrave;ng Mykingdom gửi k&egrave;m theo kiện h&agrave;ng.</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891644731671__e17b73c3-3eca-4331-9ed8-ff1771e3e6ab-3\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">3. Ch&iacute;nh s&aacute;ch đổi h&agrave;ng</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p>Kh&aacute;ch h&agrave;ng đem sản phẩm đến đổi h&agrave;ng trực tiếp tại hệ thống chuỗi c&aacute;c cửa h&agrave;ng Mykingdom.</p>\r\n<p>Kh&ocirc;ng nhận đổi h&agrave;ng qua bưu điện. Nếu kh&aacute;ch h&agrave;ng kh&ocirc;ng đến được cửa h&agrave;ng để đổi h&agrave;ng trực tiếp th&igrave; gửi trả h&agrave;ng lại v&agrave; C&ocirc;ng ty VTA sẽ ho&agrave;n tiền theo nội dung số 3.</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891644731671__e17b73c3-3eca-4331-9ed8-ff1771e3e6ab-4\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">4. Ch&iacute;nh s&aacute;ch đổi h&agrave;ng</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p><strong>Đơn h&agrave;ng thanh to&aacute;n COD / Thẻ</strong></p>\r\n<p>H&igrave;nh thức ho&agrave;n tiền: chuyển khoản cho c&aacute;c đơn h&agrave;ng thanh to&aacute;n COD/ Thẻ.</p>\r\n<p>Thời gian chuyển khoản trong v&ograve;ng 7 ng&agrave;y l&agrave;m việc kể từ ng&agrave;y cửa h&agrave;ng MKD nhận được h&agrave;ng h&oacute;a kh&aacute;ch h&agrave;ng gửi lại.</p>\r\n<p><strong>Đơn h&agrave;ng c&oacute; sử dụng E-Gift card thanh to&aacute;n</strong></p>\r\n<p>H&igrave;nh thức ho&agrave;n tiền: gửi lại 1 E-Gift card mới bằng với số tiền của h&agrave;ng h&oacute;a trả lại.</p>\r\n<p>Thời gian gửi ho&agrave;n E-Gift card mới: trong v&ograve;ng 3 ng&agrave;y l&agrave;m việc kể từ ng&agrave;y cửa h&agrave;ng x&aacute;c nhận đ&atilde; nhận h&agrave;ng trả lại từ kh&aacute;ch h&agrave;ng.</p>\r\n<p>Trường hợp kh&aacute;ch h&agrave;ng đến trực tiếp cửa h&agrave;ng trả h&agrave;ng th&igrave; nh&acirc;n vi&ecirc;n b&aacute;n h&agrave;ng sẽ ho&agrave;n trả 1 Top up card c&oacute; số tiền bằng số tiền h&agrave;ng h&oacute;a đ&atilde; trả ngay tại thời điểm trả h&agrave;ng.</p>\r\n<p><strong>C&aacute;ch thức gửi trả h&agrave;ng:</strong></p>\r\n<p><strong>Bước 1:</strong>&nbsp;Kh&aacute;ch h&agrave;ng chụp h&igrave;nh/ quay clip sản phẩm bị lỗi hoặc bị hư hỏng&hellip; gửi th&ocirc;ng tin v&agrave; y&ecirc;u cầu trả h&agrave;ng qua một trong c&aacute;c k&ecirc;nh được liệt k&ecirc; ở mục 4.</p>\r\n<p><strong>Bước 2:</strong>&nbsp;Kh&aacute;ch h&agrave;ng gửi trả h&agrave;ng theo 1 trong những c&aacute;ch sau:</p>\r\n<ul>\r\n<li>C&aacute;ch 1: Kh&aacute;ch h&agrave;ng mang h&agrave;ng trực tiếp đến trả tại cửa h&agrave;ng gần kh&aacute;ch h&agrave;ng nhất</li>\r\n<li>C&aacute;ch 2: Gửi về địa chỉ cửa h&agrave;ng tr&ecirc;n kiện h&agrave;ng kh&aacute;ch đ&atilde; nhận.</li>\r\n</ul>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891644731671__e17b73c3-3eca-4331-9ed8-ff1771e3e6ab-5\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">5.Th&ocirc;ng tin li&ecirc;n hệ xử l&yacute; y&ecirc;u cầu đổi / trả h&agrave;ng</h3>\r\n<div class=\"rte    has-image \">\r\n<div class=\"content-boxs\">\r\n<p>Zalo: Mykingdom</p>\r\n<p>Email: hotro@mykingdom.com.vn</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n<li id=\"Slide-template--18891644731671__e17b73c3-3eca-4331-9ed8-ff1771e3e6ab-6\" class=\"multicolumn-list__item grid__item\">\r\n<div class=\"multicolumn-card content-container\">\r\n<div class=\"multicolumn-card__info\">\r\n<h3 class=\"inline-richtext\">6. Những C&acirc;u hỏi thường gặp</h3>\r\n<div class=\"rte   \">\r\n<div class=\"content-boxs\">\r\n<p><strong>T&ocirc;i c&oacute; thể đổi trả h&agrave;ng nếu kh&ocirc;ng ưng &yacute;?</strong></p>\r\n<p>Hiện nay MKD chỉ &aacute;p dụng ch&iacute;nh s&aacute;ch đổi trả h&agrave;ng trong v&ograve;ng 03 ng&agrave;y kể từ ng&agrave;y kh&aacute;ch nhận h&agrave;ng, nếu sản phẩm bị lỗi từ nh&agrave; sản xuất/lỗi kỹ thuật</p>\r\n<p><strong>T&ocirc;i được tặng 1 sản phẩm Mykingdom, nhưng ph&aacute;t hiện ra sản phẩm n&agrave;y tr&ugrave;ng với sản phẩm con t&ocirc;i đ&atilde; c&oacute; sẵn ở nh&agrave;, vậy t&ocirc;i c&oacute; thể đổi sản phẩm kh&aacute;c tại cửa h&agrave;ng kh&ocirc;ng?</strong></p>\r\n<p>Bạn li&ecirc;n hệ hotline 19001208 để nh&acirc;n vi&ecirc;n hỗ trợ nh&eacute;!</p>\r\n</div>\r\n</div>\r\n</div>\r\n</div>\r\n</li>\r\n</ul>', NULL, '2025-05-10 10:09:07'),
(3, 'Điều khoản dịch vụ', 'service', '<h2 id=\"docs-internal-guid-6adb27d0-7fff-e294-6747-02ca54eb334c\" dir=\"ltr\">Điều 1: Mục đ&iacute;ch</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n được t&iacute;ch lũy điểm th&ocirc;ng qua việc mua sắm c&aacute;c sản phẩm tại c&aacute;c chuỗi tham gia chương tr&igrave;nh My Points v&agrave; c&oacute; thể sử dụng t&agrave;i khoản được t&iacute;ch lũy để mua c&aacute;c sản phẩm, dịch vụ tại c&aacute;c cửa h&agrave;ng c&oacute; tham gia chương tr&igrave;nh.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n cung cấp th&ocirc;ng tin t&agrave;i khoản th&agrave;nh vi&ecirc;n (Số điện thoại/ Email) đ&atilde; đăng k&yacute; để được nhận c&aacute;c th&ocirc;ng tin ưu đ&atilde;i mới (nếu c&oacute;) v&agrave; hưởng ưu đ&atilde;i của My Points d&agrave;nh ri&ecirc;ng cho th&agrave;nh vi&ecirc;n</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Mục đ&iacute;ch của mọi điều khoản để quy định tất cả quyền, nghĩa vụ của th&agrave;nh vi&ecirc;n v&agrave; c&aacute;c thủ tục để th&agrave;nh vi&ecirc;n được sử dụng ch&iacute;nh s&aacute;ch th&agrave;nh vi&ecirc;n th&acirc;n thiết do My Points cung cấp.</p>\r\n<h2 dir=\"ltr\">Điều 2: Định nghĩa</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n l&agrave; c&aacute;c kh&aacute;ch h&agrave;ng chấp thuận điều khoản chương tr&igrave;nh, đăng k&yacute; th&ocirc;ng tin để trở th&agrave;nh th&agrave;nh vi&ecirc;n chương tr&igrave;nh My Points, được gọi chung l&agrave; th&agrave;nh vi&ecirc;n.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Ch&iacute;nh s&aacute;ch th&agrave;nh vi&ecirc;n l&agrave; c&aacute;c ch&iacute;nh s&aacute;ch chăm s&oacute;c do My Points x&acirc;y dựng d&agrave;nh ri&ecirc;ng cho th&agrave;nh vi&ecirc;n, v&agrave; được gọi chung l&agrave; ch&iacute;nh s&aacute;ch.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; T&agrave;i khoản th&agrave;nh vi&ecirc;n l&agrave; t&agrave;i khoản t&iacute;ch lũy điểm của th&agrave;nh vi&ecirc;n. Mỗi th&agrave;nh vi&ecirc;n chỉ c&oacute; 01 (một) t&agrave;i khoản, t&agrave;i khoản sẽ được x&aacute;c minh dựa tr&ecirc;n/ căn cứ tr&ecirc;n CMND/CCCD/Passport.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Điểm l&agrave; đơn vị t&iacute;nh của c&aacute;c giao dịch chi ti&ecirc;u th&agrave;nh vi&ecirc;n t&iacute;ch lũy tại t&agrave;i khoản.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; T&iacute;ch lũy chi ti&ecirc;u l&agrave; số tiền th&agrave;nh vi&ecirc;n đ&atilde; mua sản phẩm hoặc sử dụng dịch vụ tại&nbsp; c&aacute;c chuỗi Mykingdom, Hobiverse, Clever Collection trong kỳ x&eacute;t hạng 12 th&aacute;ng theo quy định của My Points v&agrave; được sử dụng để x&eacute;t Hạng Th&agrave;nh Vi&ecirc;n.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Hạng th&agrave;nh vi&ecirc;n l&agrave; cấp bậc m&agrave; th&agrave;nh vi&ecirc;n được c&ocirc;ng nhận dựa tr&ecirc;n cơ sở số điểm x&eacute;t hạng m&agrave; th&agrave;nh vi&ecirc;n đ&atilde; t&iacute;ch lũy theo quy định. C&oacute; 03 (ba) cấp bậc th&agrave;nh vi&ecirc;n: Hạng Bạc (Silver), Hạng V&agrave;ng (Gold) v&agrave; Hạng Kim Cương (Diamond). T&ugrave;y thuộc v&agrave;o tổng tiền chi ti&ecirc;u th&agrave;nh vi&ecirc;n tại My Points v&agrave; c&aacute;c thương hiệu đối t&aacute;c m&agrave; Hạng th&agrave;nh vi&ecirc;n c&oacute; thể bị thay đổi.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Điểm T&iacute;ch Lũy l&agrave; điểm th&agrave;nh vi&ecirc;n t&iacute;ch lũy theo tỷ lệ do My Points quy định v&agrave; th&ocirc;ng b&aacute;o khi th&agrave;nh vi&ecirc;n mua c&aacute;c sản phẩm hoặc dịch vụ từ My Points v&agrave; th&agrave;nh vi&ecirc;n c&oacute; thể sử dụng phần điểm n&agrave;y để mua sản phẩm hoặc sử dụng dịch vụ tại Mykingdom, Hobiverse, Clever Collection c&oacute; tham gia chương tr&igrave;nh.</p>\r\n<h2 dir=\"ltr\">Điều 3: Ch&iacute;nh s&aacute;ch Th&agrave;nh vi&ecirc;n</h2>\r\n<p dir=\"ltr\">Ch&iacute;nh s&aacute;ch ưu đ&atilde;i cho th&agrave;nh vi&ecirc;n theo cơ chế sau:</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; T&iacute;ch lũy chi ti&ecirc;u: Th&agrave;nh vi&ecirc;n sau khi mua sản phẩm hoặc sử dụng dịch vụ tại c&aacute;c chuỗi Mykingdom, Hobiverse, Clever Collection sẽ được t&iacute;ch lũy theo quy định v&agrave; dựa v&agrave;o điểm x&eacute;t hạng để quyết định Hạng Th&agrave;nh Vi&ecirc;n (tỉ lệ sẽ được t&iacute;ch lũy sau V.A.T, sau khi trừ c&aacute;c ưu đ&atilde;i khuyến m&atilde;i v&agrave; sau khi trừ điểm t&iacute;ch lũy sử dụng)</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; T&iacute;ch lũy v&agrave; sử dụng Điểm T&iacute;ch Lũy: Th&agrave;nh vi&ecirc;n được sử dụng điểm để mua sản phẩm hoặc sử dụng dịch vụ tại c&aacute;c chuỗi cửa h&agrave;ng tham gia chương tr&igrave;nh My Points theo quy định của My Points.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Chương tr&igrave;nh &aacute;p dụng ưu đ&atilde;i (Cho tất cả th&agrave;nh vi&ecirc;n hoặc theo hạng th&agrave;nh vi&ecirc;n): C&aacute;c th&agrave;nh vi&ecirc;n c&oacute; thể sử dụng ưu đ&atilde;i do My Points đề ra v&agrave; th&ocirc;ng b&aacute;o tr&ecirc;n c&aacute;c k&ecirc;nh truyền th&ocirc;ng do My Points quyết định.</p>\r\n<h2 dir=\"ltr\">Điều 4: Đối tượng v&agrave; điều kiện đăng k&yacute; th&agrave;nh vi&ecirc;n</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Đối tượng</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Mọi kh&aacute;ch h&agrave;ng từ 18 tuổi trở l&ecirc;n đều được trở th&agrave;nh th&agrave;nh vi&ecirc;n của My Points, kh&aacute;ch h&agrave;ng sẽ đăng k&yacute; th&agrave;nh vi&ecirc;n tại cửa h&agrave;ng Mykingdom, Hobiverse, Clever Collection hoặc tr&ecirc;n website Mykingdom bằng việc điền c&aacute;c th&ocirc;ng tin bắt buộc m&agrave; My Points đ&atilde; quy định v&agrave; đồng &yacute; c&aacute;c điều khoản chấp thuận về thu thập, sử dụng th&ocirc;ng tin c&aacute; nh&acirc;n.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n kh&ocirc;ng được ph&eacute;p chuyển đổi, chuyển nhượng tư c&aacute;ch th&agrave;nh vi&ecirc;n cho b&ecirc;n thứ ba v&agrave; kh&ocirc;ng được sử dụng để l&agrave;m vật bảo đảm.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Điều kiện đăng k&yacute;</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Kh&aacute;ch h&agrave;ng đăng k&yacute; t&agrave;i khoản th&agrave;nh vi&ecirc;n miễn ph&iacute; tại c&aacute;c cửa h&agrave;ng&nbsp; Mykingdom, Hobiverse, Clever Collection v&agrave; website Mykingdom.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Kh&aacute;ch h&agrave;ng phải cung cấp đ&uacute;ng &amp; đầy đủ c&aacute;c th&ocirc;ng tin c&aacute; nh&acirc;n của m&igrave;nh (Số Điện Thoại, họ v&agrave; t&ecirc;n l&agrave; c&aacute;c th&ocirc;ng tin m&agrave; My Points cần bắt buộc khi đăng k&yacute; t&agrave;i khoản trở th&agrave;nh th&agrave;nh vi&ecirc;n)</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Mỗi c&aacute; nh&acirc;n chỉ được tạo một t&agrave;i khoản. Th&agrave;nh vi&ecirc;n mới sẽ nhận được tin nhắn x&aacute;c thực qua số điện thoại đăng k&yacute; để k&iacute;ch hoạt t&agrave;i khoản th&agrave;nh c&ocirc;ng.</p>\r\n<h2 dir=\"ltr\">Điều 5: Phạm vi sử dụng:</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Mykingdom, Hobiverse, Clever Collection.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Website Mykingdom</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; C&aacute;c đối t&aacute;c của Việt Tinh Anh trong qu&aacute; tr&igrave;nh kinh doanh.</p>\r\n<h2 dir=\"ltr\">Điều 6: Sử dụng v&agrave; Quản l&yacute; t&agrave;i khoản th&agrave;nh vi&ecirc;n</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n phải cung cấp th&ocirc;ng tin t&agrave;i khoản của m&igrave;nh để t&iacute;ch lũy trước khi ra h&oacute;a đơn thanh to&aacute;n.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; T&agrave;i khoản th&agrave;nh vi&ecirc;n kh&ocirc;ng được quyền chuyển đổi, chuyển nhượng hay uỷ quyền cho b&ecirc;n thứ ba sử dụng hoặc l&agrave;m t&agrave;i sản bảo đảm khi kh&ocirc;ng c&oacute; sự đồng &yacute; trước của My Points.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Khi th&agrave;nh vi&ecirc;n sử dụng c&aacute;c ưu đ&atilde;i, điểm t&iacute;ch lũy, dịch vụ hoặc thay đổi th&ocirc;ng tin c&aacute; nh&acirc;n, My Points c&oacute; quyền y&ecirc;u cầu th&agrave;nh vi&ecirc;n xuất tr&igrave;nh chứng minh nh&acirc;n d&acirc;n để x&aacute;c nhận.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; My Points kh&ocirc;ng chịu tr&aacute;ch nhiệm đối với bất cứ thiệt hại n&agrave;o đối với th&agrave;nh vi&ecirc;n do th&agrave;nh vi&ecirc;n vi phạm quy định, hay do th&agrave;nh vi&ecirc;n bất cẩn trong việc quản l&yacute; t&agrave;i khoản th&agrave;nh vi&ecirc;n.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Nếu t&agrave;i khoản th&agrave;nh vi&ecirc;n bị mất hoặc nghi ngờ bị đ&aacute;nh cắp, vui l&ograve;ng th&ocirc;ng b&aacute;o ngay cho My Points để được hỗ trợ xử l&yacute;. My Points sẽ kh&ocirc;ng chịu tr&aacute;ch nhiệm đối với bất cứ mất m&aacute;t n&agrave;o xảy ra trước khi th&agrave;nh vi&ecirc;n thực hiện việc th&ocirc;ng b&aacute;o v&agrave; đ&atilde; được My Points ghi nhận sự cố tr&ecirc;n hệ thống.</p>\r\n<h2 dir=\"ltr\">Điều 7: Ti&ecirc;u chuẩn x&eacute;t Hạng Th&agrave;nh Vi&ecirc;n</h2>\r\n<h3 dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Chu kỳ x&eacute;t hạng:</h3>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Chu kỳ x&eacute;t hạng của th&agrave;nh vi&ecirc;n l&agrave; 12 th&aacute;ng kể từ ng&agrave;y 07/07/2022.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Thời điểm bắt đầu chu kỳ x&eacute;t hạng t&iacute;nh v&agrave;o 07/07 h&agrave;ng năm.</p>\r\n<p dir=\"ltr\">■&nbsp; &nbsp; &nbsp; V&iacute; dụ:</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n đăng k&yacute; 01/05/2023 th&igrave; 07/07/2023 sẽ được x&eacute;t Hạng Th&agrave;nh Vi&ecirc;n theo T&iacute;ch lũy chi ti&ecirc;u từ ng&agrave;y 01/05/2023 đến 06/07/2023</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n đăng k&yacute; 15/06/2022 th&igrave; chu kỳ x&eacute;t hạng sẽ từ 07/07/2022 đến 06/07/2023, trong thời gian n&agrave;y th&agrave;nh vi&ecirc;n t&iacute;ch lũy chi ti&ecirc;u được bao nhi&ecirc;u sẽ được ứng với hạn mức tương ứng sẽ được x&eacute;t Hạng Th&agrave;nh Vi&ecirc;n theo T&iacute;ch lũy chi ti&ecirc;u.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Quy định x&eacute;t Hạng</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n sau khi mua sản phẩm hoặc sử dụng dịch vụ tại c&aacute;c chuỗi b&aacute;n lẻ tham gia chương tr&igrave;nh My Points sẽ được t&iacute;ch lũy theo quy định.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Tổng chi ti&ecirc;u cần t&iacute;ch lũy tối thiểu trong mỗi chu kỳ x&eacute;t hạng đối với mỗi Hạng Th&agrave;nh Vi&ecirc;n như sau:</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; T&iacute;ch lũy chi ti&ecirc;u trong 12 th&aacute;ng (VNĐ)</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Từ ng&agrave;y 07/07/2022 đến ng&agrave;y 06/07/2023, nếu tổng chi ti&ecirc;u của th&agrave;nh vi&ecirc;n đạt từ:</p>\r\n<div dir=\"ltr\" align=\"left\">\r\n<table><colgroup><col width=\"208\"><col width=\"208\"><col width=\"208\"></colgroup>\r\n<tbody>\r\n<tr>\r\n<td>\r\n<p dir=\"ltr\">Dưới 5 triệu</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">Từ 5 triệu đến dưới 15 triệu</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">Từ 15 triệu trở l&ecirc;n</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p dir=\"ltr\">Silver</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">Gold</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">Diamond</p>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Kh&ocirc;ng giới hạn số lần t&iacute;ch lũy.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Hệ thống sẽ tự động t&iacute;ch lũy 100% Gi&aacute; trị H&oacute;a Đơn Th&agrave;nh Vi&ecirc;n Thanh To&aacute;n v&agrave;o t&agrave;i khoản (sau V.A.T v&agrave; sau khi trừ c&aacute;c ưu đ&atilde;i khuyến m&atilde;i) &amp; sẽ cập nhật v&agrave;o t&agrave;i khoản kh&aacute;ch sau 3 ng&agrave;y l&agrave;m việc kể từ thời điểm kh&aacute;ch h&agrave;ng mua đơn h&agrave;ng, bắt đầu từ ng&agrave;y 07/07/2022.</p>\r\n<h3 dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Thăng hạng, giữ hạng v&agrave; hạ hạng</h3>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Ngay khi th&agrave;nh vi&ecirc;n t&iacute;ch lũy chi ti&ecirc;u đủ theo quy định My Points, sau 3 ng&agrave;y l&agrave;m việc Hạng Th&agrave;nh Vi&ecirc;n sẽ được n&acirc;ng l&ecirc;n hạng tương ứng.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Để duy tr&igrave; hạng, Th&agrave;nh vi&ecirc;n cần t&iacute;ch lũy chi ti&ecirc;u tối thiểu theo mức quy định x&eacute;t hạng của My Points trong v&ograve;ng 12 th&aacute;ng kể từ ng&agrave;y bắt đầu 07/07/2021.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Nếu th&agrave;nh vi&ecirc;n kh&ocirc;ng đ&aacute;p ứng được c&aacute;c y&ecirc;u cầu duy tr&igrave;, Hạng Th&agrave;nh Vi&ecirc;n sẽ bị hạ theo từng điều kiện x&eacute;t hạng tương ứng.</p>\r\n<h2 dir=\"ltr\">Điều 8: Chi tiết ưu đ&atilde;i của ch&iacute;nh s&aacute;ch Th&agrave;nh vi&ecirc;n</h2>\r\n<h3 dir=\"ltr\">Ch&iacute;nh s&aacute;ch ưu đ&atilde;i th&agrave;nh vi&ecirc;n (T&iacute;ch luỹ, sử dụng v&agrave; thời hạn):</h3>\r\n<div dir=\"ltr\" align=\"left\">\r\n<table><colgroup><col width=\"210\"><col width=\"138\"><col width=\"138\"><col width=\"138\"></colgroup>\r\n<tbody>\r\n<tr>\r\n<td>\r\n<p dir=\"ltr\">Ưu Đ&atilde;i</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">BẠC- SILVER</p>\r\n<p dir=\"ltr\">(Tham gia miễn ph&iacute;)</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">V&Agrave;NG - GOLD</p>\r\n<p dir=\"ltr\">(chi ti&ecirc;u từ 5 tr trở l&ecirc;n)</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">KIM CƯƠNG- DIAMOND</p>\r\n<p dir=\"ltr\">(chi ti&ecirc;u từ 15 triệu trở l&ecirc;n)</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p dir=\"ltr\">Ưu đ&atilde;i cho th&agrave;nh vi&ecirc;n mới (**)</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">E-voucher -10% (*)</p>\r\n</td>\r\n<td colspan=\"2\">\r\n<p dir=\"ltr\">&nbsp;</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p dir=\"ltr\">Qu&agrave; tặng hấp dẫn khi l&ecirc;n hạng</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">&nbsp;</p>\r\n</td>\r\n<td colspan=\"2\">\r\n<p dir=\"ltr\">E-voucher -10% (*)</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td rowspan=\"2\">\r\n<p dir=\"ltr\">T&iacute;ch lũy điểm</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">1%</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">1.5%</p>\r\n</td>\r\n<td>\r\n<p dir=\"ltr\">2%</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td colspan=\"3\">\r\n<p dir=\"ltr\">Tr&ecirc;n tổng gi&aacute; trị h&oacute;a đơn sau VAT v&agrave; sau c&aacute;c ưu đ&atilde;i, khuyến m&atilde;i kh&aacute;c nếu c&oacute;</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p dir=\"ltr\">Ng&agrave;y hội th&agrave;nh vi&ecirc;n</p>\r\n</td>\r\n<td colspan=\"3\">\r\n<p dir=\"ltr\">x2 điểm t&iacute;ch lũy v&agrave;o ng&agrave;y 22 h&agrave;ng th&aacute;ng</p>\r\n<p dir=\"ltr\">&Aacute;p dụng tại cửa h&agrave;ng</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p dir=\"ltr\">Qu&agrave; tặng sinh nhật</p>\r\n</td>\r\n<td colspan=\"3\">\r\n<p dir=\"ltr\">E-voucher -30% (*)(***)</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td rowspan=\"2\">\r\n<p dir=\"ltr\">Ưu đ&atilde;i th&agrave;nh vi&ecirc;n</p>\r\n</td>\r\n<td colspan=\"3\">\r\n<p dir=\"ltr\">Giảm th&ecirc;m &iacute;t nhất 10% ở c&aacute;c CTKM tại CH</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td colspan=\"3\">\r\n<p dir=\"ltr\">CTKM mua tặng tại CH</p>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n</div>\r\n<p dir=\"ltr\">(*) &Aacute;p dụng h&agrave;ng nguy&ecirc;n gi&aacute;, kh&ocirc;ng &aacute;p dụng thương hiệu POP MART</p>\r\n<p dir=\"ltr\">(**) &Aacute;p dụng khi KH qu&eacute;t QR code tại cửa h&agrave;ng, 1 KH chỉ được nhận 1 e-voucher</p>\r\n<p dir=\"ltr\">(***) Gi&aacute; trị giảm tối đa 1.000.000vnd</p>\r\n<p dir=\"ltr\">(***) Từ ng&agrave;y 1.1.2025 &aacute;p dụng theo điều kiện b&ecirc;n dưới (kh&ocirc;ng &aacute;p dụng thương hiệu POP MART, IMOO):</p>\r\n<p dir=\"ltr\">Th&agrave;nh vi&ecirc;n kh&ocirc;ng c&oacute; chi ti&ecirc;u trong 12 th&aacute;ng trước ng&agrave;y sinh nhật 30 ng&agrave;y: tiếp tục chi ti&ecirc;u để thăng hạng v&agrave; hưởng c&aacute;c ưu đ&atilde;i hấp dẫn</p>\r\n<p dir=\"ltr\">Th&agrave;nh vi&ecirc;n c&oacute; chi ti&ecirc;u trong 12 th&aacute;ng trước ng&agrave;y sinh nhật 30 ng&agrave;y dưới 5 triệu vnd: -30% tối đa 200,000vnd&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;</p>\r\n<p dir=\"ltr\">Th&agrave;nh vi&ecirc;n c&oacute; chi ti&ecirc;u trong 12 th&aacute;ng trước ng&agrave;y sinh nhật 30 ng&agrave;y từ 5 triệu vnd: -30% tối đa 500,000vnd&nbsp;</p>\r\n<p dir=\"ltr\">Th&agrave;nh vi&ecirc;n c&oacute; chi ti&ecirc;u trong 12 th&aacute;ng trước ng&agrave;y sinh nhật 30 ng&agrave;y&nbsp; từ 15 triệu vnd: -30% tối đa 1,000,000vnd</p>\r\n<h2 dir=\"ltr\">8.1.1.&nbsp; H&igrave;nh thức t&iacute;ch luỹ điểm</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Điểm t&iacute;ch lũy sẽ c&oacute; hiệu lực sau 3 ng&agrave;y kể từ thời điểm kh&aacute;ch h&agrave;ng mua đơn h&agrave;ng.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Số Điểm T&iacute;ch Lũy sẽ được t&iacute;ch lũy theo mức ưu đ&atilde;i của từng hạng tr&ecirc;n tổng gi&aacute; trị h&oacute;a đơn thanh to&aacute;n v&agrave;o t&agrave;i khoản th&agrave;nh vi&ecirc;n (sau VAT, sau khi trừ điểm t&iacute;ch lũy sử dụng v&agrave; sau khi trừ c&aacute;c ưu đ&atilde;i khuyến m&atilde;i)</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Kh&ocirc;ng giới hạn số lần t&iacute;ch lũy.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; 1 điểm c&oacute; gi&aacute; trị tương đương 1 VNĐ khi thanh to&aacute;n. (1 điểm = 1 đồng)</p>\r\n<p dir=\"ltr\">V&iacute; dụ:</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n hạng Silver chi ti&ecirc;u lần 1: 500.000VNĐ &ndash; t&iacute;ch lũy 1% = 5.000 điểm (sau 3 ng&agrave;y).</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n tiếp tục chi ti&ecirc;u lần 2: 560.000 VNĐ &ndash; t&iacute;ch lũy 1% = 5.600 điểm (sau 3 ng&agrave;y).</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Tổng Điểm T&iacute;ch Lũy được: 10.600 điểm 🡪Chưa đủ để sử dụng.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n tiếp tục chi ti&ecirc;u lần 3: 5.000.000VNĐ &ndash; t&iacute;ch lũy 1% = 50.000 điểm (sau 3 ng&agrave;y)</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Tổng Điểm T&iacute;ch Lũy được: 60.600 điểm.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Tổng điểm t&iacute;ch lũy c&oacute; thể để sử dụng: 60.600 đồng. V&agrave; được l&ecirc;n Hạng Gold.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Điểm t&iacute;ch lũy c&oacute; gi&aacute; trị sử dụng đến 31/03 năm sau.</p>\r\n<h2 dir=\"ltr\">8.1.2. Điều kiện &aacute;p dụng c&aacute;c ưu đ&atilde;i</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Chỉ &aacute;p dụng cho th&agrave;nh vi&ecirc;n đến sử dụng trực tiếp tại danh s&aacute;ch cửa h&agrave;ng c&oacute; tham gia chương tr&igrave;nh My Points hoặc website Mykingdom (Kh&ocirc;ng t&iacute;ch lũy chi ph&iacute; giao h&agrave;ng).</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Mỗi th&agrave;nh vi&ecirc;n khi qu&eacute;t QR lần đầu ti&ecirc;n sẽ nhận được qu&agrave; tặng c&oacute; hạn sử dụng v&agrave; được ghi r&otilde; trong nội dung tin.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Mỗi th&agrave;nh vi&ecirc;n sẽ nhận được ưu đ&atilde;i d&agrave;nh cho sinh nhật như sau:</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Đăng k&yacute; hoặc cập nhật trước ng&agrave;y sinh nhật 30 ng&agrave;y.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n được đăng k&yacute; sinh nhật cho bản th&acirc;n th&agrave;nh vi&ecirc;n, cho b&eacute; hoặc cho người kh&aacute;c (nếu c&oacute;), tuy nhi&ecirc;n chỉ được nhận tối đa 1 ưu đ&atilde;i/th&agrave;nh vi&ecirc;n/năm.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Mỗi th&agrave;nh vi&ecirc;n khi n&acirc;ng hạng sẽ nhận được ưu đ&atilde;i qu&agrave; tặng đặc quyền theo từng hạng.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Trong trường hợp phần t&iacute;ch lũy bị &aacute;p thuế hoặc c&aacute;c khoản ph&iacute;, lệ ph&iacute; kh&aacute;c theo quy định của cơ quan quản l&yacute; c&oacute; thẩm quyền, th&igrave; khoản thuế, ph&iacute; hoặc/v&agrave; lệ ph&iacute; n&agrave;y sẽ do th&agrave;nh vi&ecirc;n chịu.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Xem danh s&aacute;ch c&aacute;c cửa h&agrave;ng được &aacute;p dụng ưu đ&atilde;i cho th&agrave;nh vi&ecirc;n<a href=\"https://mypoints.com.vn/danh-sach-cua-hang/\"> TẠI Đ&Acirc;Y</a></p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Xem danh s&aacute;ch c&aacute;c cửa h&agrave;ng được sử dụng điểm t&iacute;ch luỹ<a href=\"https://mypoints.com.vn/danh-sach-cua-hang/\"> TẠI Đ&Acirc;Y</a></p>\r\n<h2 dir=\"ltr\">Điều 9: R&uacute;t loại v&agrave; hủy/kh&oacute;a tư c&aacute;ch th&agrave;nh vi&ecirc;n.</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Bất cứ th&agrave;nh vi&ecirc;n n&agrave;o, v&agrave;o bất cứ l&uacute;c n&agrave;o, th&agrave;nh vi&ecirc;n c&oacute; thể y&ecirc;u cầu r&uacute;t tư c&aacute;ch th&agrave;nh vi&ecirc;n bằng văn bản, tin nhắn điện thoại hoặc bằng bất k&igrave; phương tiện n&agrave;o kh&aacute;c do My Points quy định v&agrave; My Points sẽ hỗ trợ để giải quyết r&uacute;t tư c&aacute;ch th&agrave;nh vi&ecirc;n theo y&ecirc;u cầu của th&agrave;nh vi&ecirc;n.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; My Points c&oacute; quyền huỷ/kh&oacute;a tư c&aacute;ch th&agrave;nh vi&ecirc;n khi c&oacute; bất cứ một trong những sự kiện sau:</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Th&ocirc;ng tin đăng k&yacute; kh&ocirc;ng đ&uacute;ng/kh&ocirc;ng x&aacute;c thực.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; &Aacute;p dụng/sử dụng chương tr&igrave;nh kh&ocirc;ng đ&uacute;ng quy định (tr&aacute;i luật) hoặc mục đ&iacute;ch kh&ocirc;ng ph&ugrave; hợp như t&iacute;ch lũy v&agrave; sử dụng t&agrave;i khoản kh&ocirc;ng đ&uacute;ng.</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n c&oacute; li&ecirc;n quan đến c&aacute;c trường hợp bị cấm hoặc tr&aacute;i với trật tự c&ocirc;ng cộng v&agrave; thuần phong mỹ tục như ngăn cản c&aacute;c th&agrave;nh vi&ecirc;n kh&aacute;c sử dụng website My Points hoặc ứng dụng My Points hay lạm dụng c&aacute;c th&ocirc;ng tin li&ecirc;n quan c&oacute; từ website kh&aacute;c hoặc vi phạm c&aacute;c nghĩa vụ đ&atilde; được quy định trong văn bản n&agrave;y.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Việc r&uacute;t tư c&aacute;ch th&agrave;nh vi&ecirc;n hoặc việc huỷ/kh&oacute;a tư c&aacute;ch th&agrave;nh vi&ecirc;n theo quy định sẽ c&oacute; hiệu lực v&agrave;o:</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Ng&agrave;y th&agrave;nh vi&ecirc;n y&ecirc;u cầu r&uacute;t tư c&aacute;ch th&agrave;nh vi&ecirc;n</p>\r\n<p dir=\"ltr\">○&nbsp; &nbsp; &nbsp; Ng&agrave;y th&agrave;nh vi&ecirc;n nhận được th&ocirc;ng b&aacute;o huỷ/kh&oacute;a tư c&aacute;ch th&agrave;nh vi&ecirc;n</p>\r\n<h2 dir=\"ltr\">Điều 10: Xử l&yacute; t&agrave;i khoản khi r&uacute;t tư c&aacute;ch th&agrave;nh vi&ecirc;n</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Khi Th&agrave;nh vi&ecirc;n y&ecirc;u cầu r&uacute;t tư c&aacute;ch th&agrave;nh vi&ecirc;n, Th&agrave;nh vi&ecirc;n kh&ocirc;ng sử dụng hết số điểm đ&atilde; t&iacute;ch lũy, to&agrave;n bộ số điểm sẽ tự động hết hạn.</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Khi Th&agrave;nh vi&ecirc;n bị hủy/kh&oacute;a theo quy định, số điểm t&iacute;ch lũy sẽ tự động hết hạn.</p>\r\n<h2 dir=\"ltr\">Điều 11: Thay đổi hoặc chấm dứt Ch&iacute;nh s&aacute;ch th&agrave;nh vi&ecirc;n</h2>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; My Points c&oacute; quyền thay đổi cơ cấu v&agrave; điều khoản ch&iacute;nh s&aacute;ch th&agrave;nh vi&ecirc;n hoặc chấm dứt ch&iacute;nh s&aacute;ch th&agrave;nh vi&ecirc;n một (01) phần hoặc chấm dứt to&agrave;n bộ chương tr&igrave;nh m&agrave; kh&ocirc;ng cần b&aacute;o trước, v&agrave; c&oacute; sẽ th&ocirc;ng b&aacute;o cho c&aacute;c Th&agrave;nh vi&ecirc;n th&ocirc;ng qua bất kỳ phương tiện truyền th&ocirc;ng n&agrave;o của My Points (Website, Zalo OA, &hellip;.)</p>\r\n<p dir=\"ltr\">●&nbsp; &nbsp; &nbsp; Th&agrave;nh vi&ecirc;n sẽ kh&ocirc;ng được hưởng tất ưu đ&atilde;i ch&iacute;nh s&aacute;ch th&agrave;nh vi&ecirc;n sau ng&agrave;y My Points đ&atilde; th&ocirc;ng b&aacute;o v&agrave; quy định.</p>', NULL, '2025-05-10 10:11:26');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `catalog_id` bigint(20) UNSIGNED NOT NULL,
  `type_id` bigint(20) UNSIGNED NOT NULL,
  `feature_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int(11) NOT NULL DEFAULT '0',
  `old_price` int(11) NOT NULL DEFAULT '0',
  `quantity` int(11) NOT NULL DEFAULT '0',
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `specifications` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_link` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_list` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `import_price` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `catalog_id`, `type_id`, `feature_id`, `brand_id`, `name`, `model`, `price`, `old_price`, `quantity`, `content`, `specifications`, `image_link`, `image_list`, `created_at`, `updated_at`, `import_price`) VALUES
(27, 19, 25, 32, 12, 'Đồ Chơi Vật Phẩm Nhân Vật Trang Trí - Aki Chainsaw Man SUNRISEPOP CMAC038', 'HR4N7520DSWDXVN1', 299000, 300000, 999, '<div class=\"title\">M&ocirc; tả sản phẩm</div>\r\n<div class=\"product-detail__product-description-content\">\r\n<h2>Đồ Chơi Vật Phẩm Nh&acirc;n Vật Trang Tr&iacute; - Aki Chainsaw Man SUNRISEPOP CMAC038</h2>\r\n<p>Bộ sưu tập c&aacute;c vật phẩm si&ecirc;u xịn đến từ bộ anime đ&igrave;nh đ&aacute;m \"\"Chainsaw Man\"\" đ&atilde; xuất hiện rồi đ&acirc;y !<br>Vật phẩm trang tr&iacute; Acrylic standee nh&acirc;n vật Aki đến từ thế giới Chainsaw Man n&agrave;y chắc chắn sẽ chiều l&ograve;ng được c&aacute;c fan h&acirc;m mộ:<br>+ H&igrave;nh ảnh in sắc n&eacute;t với c&aacute;c nh&acirc;n vật từ bộ anime gốc<br>+ K&iacute;ch thước: 160 x 220 x 4 mm<br>+ Chất liệu nhựa bền đẹp, ch&acirc;n đế vững, th&iacute;ch hợp để trang tr&iacute; tr&ecirc;n b&agrave;n học, b&agrave;n l&agrave;m việc, tủ k&iacute;nh,..</p>\r\n</div>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">CHAINSAWMAN</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">CMAC038</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">15 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">SUNRISEPOP</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Nhật Bản</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Boy</div>\r\n</div>', 'img/product_images/1747068369HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747068369HR4N7520DSWDXVN1.jpg\"]', '2025-05-12 09:46:09', '2025-05-22 08:36:31', 150000),
(28, 19, 22, 33, 13, 'Robot Siêu Cảnh Sát Tuần Tra Patrol Cop Điện Năng Miniforce 505001', 'HR4N7520DSWDXVN11', 311000, 479000, 998, '<h2>Robot Si&ecirc;u Cảnh S&aacute;t Tuần Tra Patrol Cop Điện Năng Miniforce 505001</h2>\r\n<p>Robot si&ecirc;u cảnh s&aacute;t tuần tra Patrol Cop điện năng l&agrave; sản phẩm thuộc thương hiệu SAMG Entertainment đến từ Series phim hoạt h&igrave;nh được nhiều bạn nhỏ y&ecirc;u th&iacute;ch &ndash; MINIFORCE.</p>\r\n<p>Đồ đồ chơi m&ocirc; phỏng nh&acirc;n vật Si&ecirc;u cảnh s&aacute;t tuần tra - Patrol Cop điện năng, c&oacute; c&aacute;c đặc điểm sau:&nbsp;<br>- B&eacute; ph&aacute;t triển vận động tinh, học c&aacute;ch thực hiện theo s&aacute;ch hướng dẫn sử dụng;<br>- Bộ sản phẩm c&oacute; thể bẻ c&aacute;c khớp tay, ch&acirc;n.. để biến h&igrave;nh robot th&agrave;nh m&ocirc; h&igrave;nh đầu nh&acirc;n vật v&agrave; ngược lại<br>- Đi k&egrave;m 1 vũ kh&iacute; Patrol Magnum v&agrave; 1 huy hiệu cảnh s&aacute;t c&oacute; thể d&ugrave;ng để trưng b&agrave;y m&ocirc; h&igrave;nh đầu nh&acirc;n vật</p>\r\n<p>Th&ocirc;ng tin sản phẩm:&nbsp;<br>- Chứa c&aacute;c chi tiết đều được l&agrave;m ho&agrave;n to&agrave;n từ chất liệu nhựa ABS cao cấp, r&aacute;p nối với nhau một c&aacute;ch tỉ mỉ, đảm bảo độ chắc chắn cũng như t&iacute;nh mỹ quan của sản phẩm.<br>- Chất liệu nhựa kh&ocirc;ng bao gồm những th&agrave;nh phần độc hại cho sức khoẻ của trẻ nhỏ khi sử dụng trong thời gian d&agrave;i.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">MINIFORCE 6 HEAD COPS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">TRUNG QUỐC</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">505001</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 Tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">MINIFORCE</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">H&Agrave;N QUỐC</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Boy</div>\r\n</div>', 'img/product_images/1747142850HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747142850HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 06:27:30', '2025-05-30 00:19:15', 200000),
(29, 19, 23, 29, 12, 'Robot biến hình xe cứu hộ Babe Roy ROBOCAR POLI ZR919', 'HR4N7520DSWDXVN7', 199000, 249000, 994, '<h2>Đồ Chơi Robot Biến H&igrave;nh Xe Cứu Hộ Babe Roy ROBOCAR POLI ZR919</h2>\r\n<p>ROY - nh&acirc;n vật cứu hỏa, v&ocirc; c&ugrave;ng can đảm v&agrave; c&oacute; niềm tin. Cậu l&agrave; người đ&aacute;ng tin cậy, phụ tr&aacute;ch việc kiểm tra tai nạn an to&agrave;n ch&aacute;y nổ, dập lửa v&agrave; cứu nạn. Cậu được trang bị nhiều tiện &iacute;ch, dụng cụ cứu hộ bao gồm cả một cần cẩu.</p>\r\n<p>- Bộ đồ chơi biến h&igrave;nh từ xe cứu hỏa th&agrave;nh robot v&agrave; ngược lại chỉ trong 4 bước chơi.<br>- Xe cứu hoả chạy si&ecirc;u mượt<br>- Chất liệu m&ocirc; h&igrave;nh cứng c&aacute;p, an to&agrave;n, kh&ocirc;ng g&acirc;y hại sức khỏe.<br>- K&iacute;ch thước to lớn, dễ d&agrave;ng quan s&aacute;t.<br>- Sản phẩm kh&ocirc;ng chỉ l&agrave; m&oacute;n đồ chơi giải tr&iacute; m&agrave; c&ograve;n gi&uacute;p b&eacute; thực h&agrave;nh kỹ năng giải quyết vấn đề, ph&aacute;t triển vận động tinh, gi&uacute;p phối hợp tay v&agrave; mắt; đặc biệt ph&aacute;t huy sự s&aacute;ng tạo của ch&iacute;nh m&igrave;nh khi h&oacute;a th&acirc;n v&agrave;o nh&acirc;n vật m&agrave; c&aacute;c b&eacute; y&ecirc;u th&iacute;ch.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">ROBOCAR POLI BABE TRANSFORM</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">ZR919</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">ROBOCAR POLI</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">H&agrave;n Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747142928HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747142928HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 06:28:48', '2025-05-22 08:37:18', 150000),
(30, 20, 0, 0, 12, 'Đồ Chơi Siêu Xe Premium Fast&Furious Alfa Romeo Giulia Sprint GTA HOT WHEELS HNW46', 'HR4N7520DSWDXVN13', 269000, 300000, 1000, '<h2>Đồ Chơi Si&ecirc;u Xe Premium Fast&amp;Furious Alfa Romeo Giulia Sprint GTA HOT WHEELS JBM04/HNW46</h2>\r\n<p>- Sở hữu ngay Si&ecirc;u xe Premium Fast&amp;Furious Alfa Romeo Giulia Sprint GTA với tỷ lệ 1:64.<br>- M&ocirc; h&igrave;nh si&ecirc;u xe được chế t&aacute;c tinh xảo, mang đến sự ho&agrave;n thiện đỉnh cao với lốp xe Real Riders&trade; v&agrave; th&acirc;n xe c&ugrave;ng khung gầm Metal/Metal&trade; độc quyền từ nh&agrave; Hot Wheels.<br>- Bạn c&oacute; thể t&igrave;m thấy cảm gi&aacute;c hồi hộp v&agrave; tốc độ của loạt phim bom tấn Fast &amp; Furious&trade; qua những chiếc xe hiện đại v&agrave; cổ điển, nổi bật với phong c&aacute;ch v&agrave; tốc độ ấn tượng.&nbsp;<br>- Đ&acirc;y l&agrave; m&oacute;n qu&agrave; l&yacute; tưởng cho c&aacute;c fan h&acirc;m mộ Fast &amp; Furious&trade;.&nbsp;</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">HOT WHEELS DIECAST PREMIUM</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Th&aacute;i Lan</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">JBM04/HNW46</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">HOT WHEELS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747143095HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747143095HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 06:31:35', '2025-05-22 08:30:24', 150000),
(31, 21, 0, 0, 0, 'Đồ Chơi Lắp Ráp Xe Cảnh Sát LEGO CITY 60312', 'HR4N7520DSWDXVN12', 299000, 450000, 1000, '<h2>Đồ Chơi LEGO CITY Xe Cảnh S&aacute;t 60312</h2>\r\n<p>Đưa c&aacute;c b&eacute; đến với một thế giới vui nhộn, s&ocirc;i động với bộ m&ocirc; h&igrave;nh LEGO&reg; City Xe cảnh s&aacute;t (60312) gồm c&oacute; một chiếc xe tuần tra đồ chơi thể thao của cảnh s&aacute;t với v&agrave;nh m&aacute;t, chắn b&ugrave;n rộng v&agrave; lốp xe b&aacute;m đất. Chỉ cần th&ecirc;m m&ocirc; h&igrave;nh cảnh s&aacute;t thu nhỏ v&agrave; ho&agrave;n chỉnh với một ngọn đuốc c&ugrave;ng mũ cảnh s&aacute;t cho h&agrave;ng giờ h&agrave;nh động truy đuổi kẻ gian gi&agrave;u tr&iacute; tưởng tượng!</p>\r\n<p>Bộ n&agrave;y cho trẻ từ 5 tuổi trở l&ecirc;n, bao gồm hướng dẫn lắp r&aacute;p từng bước bằng h&igrave;nh ảnh v&agrave; hướng dẫn kỹ thuật số tương t&aacute;c c&oacute; trong ứng dụng Hướng dẫn lắp r&aacute;p LEGO miễn ph&iacute;. Hướng dẫn kỹ thuật số trực quan đi k&egrave;m với c&aacute;c c&ocirc;ng cụ thu ph&oacute;ng v&agrave; xoay tuyệt vời cho ph&eacute;p trẻ h&igrave;nh dung m&ocirc; h&igrave;nh từ mọi g&oacute;c độ khi lắp r&aacute;p. Ch&agrave;o mừng c&aacute;c b&eacute; đến với thế giới của tr&iacute; tưởng tượng phong ph&uacute;.</p>\r\n<p>Bộ m&ocirc; h&igrave;nh LEGO City Police đưa trẻ em v&agrave;o trung t&acirc;m của mọi h&agrave;nh động với những m&oacute;n đồ chơi th&uacute; vị gi&uacute;p mang vui chơi gi&agrave;u tr&iacute; tưởng tượng v&agrave;o thực tế. Trẻ em c&oacute; thể kh&aacute;m ph&aacute; thế giới th&ocirc;ng qua c&aacute;c kịch bản vui chơi m&ocirc; tả cuộc sống thực vui nhộn v&agrave; th&uacute; vị.</p>\r\n<p>M&ocirc; h&igrave;nh lắp r&aacute;p để vui chơi gi&agrave;u tr&iacute; tưởng tượng - Trẻ em c&oacute; thể kh&aacute;m ph&aacute; Xe cảnh s&aacute;t đồ chơi khi lắp r&aacute;p, trước khi mang vi&ecirc;n cảnh s&aacute;t đặt v&agrave;o ngồi sau tay l&aacute;i v&agrave; bắt đầu cuộc phi&ecirc;u lưu truy đuổi kẻ gian.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">LEGO CITY POLICE</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">60312</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">5 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">LEGO CITY</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">ĐAN MẠCH</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Boy</div>\r\n</div>', 'img/product_images/1747143250HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747143250HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 06:34:10', '2025-05-22 08:30:24', 200000),
(32, 26, 25, 31, 15, 'Thảm chơi piano FISHER PRICE MATTEL FGG45', 'HR4N7520DSWDXVN5', 1259000, 1799000, 958, '<p dir=\"ltr\"><span style=\"font-size: x-large;\"><strong>Đồ Chơi FISHER PRICE Thảm Chơi Piano FGG45</strong></span></p>\r\n<p dir=\"ltr\"><strong>Đồ chơi Fisher Price thảm chơi piano FGG45</strong>&nbsp;l&agrave; h&atilde;ng đồ chơi d&agrave;nh cho trẻ sơ sinh tại Mỹ. Đồ chơi của h&atilde;ng gi&uacute;p cho b&eacute; c&oacute; thể vui chơi, thư gi&atilde;n, học hỏi, tiếp cận, vận động, di chuyển ph&aacute;t triển thể lực, t&iacute;nh phối hợp v&agrave; sự tự tin của b&eacute;. Từ đ&oacute; gi&uacute;p b&eacute; tăng khả năng nhận thức: khuyến kh&iacute;ch b&eacute; cảm nhận, lắng nghe, chạm v&agrave;o v&agrave; nhận thức th&ocirc;ng qua c&aacute;c tr&ograve; chơi, k&iacute;ch th&iacute;ch sự t&ograve; m&ograve; tự nhi&ecirc;n, cũng như x&acirc;y dựng khả năng s&aacute;ng tạo v&agrave; tr&iacute; th&ocirc;ng minh cho b&eacute;.</p>\r\n<p dir=\"ltr\"><strong>Đồ chơi sơ sinh</strong>&nbsp;Fisher Price thảm chơi piano FGG45&nbsp;g&acirc;y ấn tượng với những đặc điểm nổi bật sau đ&acirc;y:</p>\r\n<p>- Bộ sản phẩm c&oacute; thiết kế tinh tế, kết hợp với thảm gi&uacute;p b&eacute; c&oacute; thể nằm hoặc ngồi chơi cực kỳ thoải m&aacute;i cho từng giai đoạn ph&aacute;t triển của trẻ.</p>\r\n<p>- Sở hữu 5 ph&iacute;m đ&agrave;n piano v&agrave; v&ograve;m treo lục lạc, c&oacute; gương mini cũng như 03 chế độ &acirc;m nhạc gi&uacute;p phụ huynh c&oacute; thể vừa chơi vừa tương t&aacute;c với b&eacute;.</p>\r\n<p>- Nhờ những loại đồ chơi t&iacute;ch hợp sẽ k&iacute;ch th&iacute;ch b&eacute; vận động để chạm v&agrave;o c&aacute;c đồ vật.&nbsp;</p>\r\n<p>- B&eacute; cũng được học về m&agrave;u sắc, h&igrave;nh d&aacute;ng đồ vật hay c&aacute;c con số. Bước đầu học hỏi v&agrave; nhận biết c&aacute;c loại đồ vật xung quanh.</p>\r\n<p>- Đồ chơi được l&agrave;m từ chất liệu cực kỳ &ecirc;m v&agrave; mềm mại, phần nhựa l&agrave;m từ nhựa cao cấp kh&ocirc;ng g&oacute;c cạnh gi&uacute;p đảm bảo an to&agrave;n cho b&eacute; trong qu&aacute; tr&igrave;nh chơi.</p>\r\n<p>- Sản phẩm ph&ugrave; hợp với c&aacute;c b&eacute; sơ sinh.</p>\r\n<p>&nbsp;</p>\r\n<p><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/FGG45.jpg?v=1687540925\" width=\"600\" height=\"600\"></p>\r\n<p dir=\"ltr\">Bộ sản phẩm&nbsp;<strong>Fisher Price thảm chơi piano FGG45</strong>&nbsp;bao gồm:&nbsp;&nbsp;01 bộ thảm chơi piano.</p>\r\n<p dir=\"ltr\"><strong>V&agrave;i n&eacute;t về thương hiệu:</strong></p>\r\n<p dir=\"ltr\">FISHER PRICE 19 l&agrave; thương hiệu đồ chơi h&agrave;ng đầu của Mỹ với bề d&agrave;y lịch sử hơn 90 năm. Top 5 về nhận dạng thương hiệu tr&ecirc;n Thế giới, đ&atilde; c&oacute; mặt tr&ecirc;n 150 Quốc gia. Kh&ocirc;ng chỉ cung cấp những sản phẩm đồ chơi chất lượng, c&oacute; nhiều chức năng cho vui chơi v&agrave; t&igrave;m hiểu, Fisher Price c&ograve;n c&oacute; những sản phẩm cần thiết hỗ trợ b&eacute; ph&aacute;t triển to&agrave;n diện từ thời điểm lọt l&ograve;ng</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">MATTEL NEW BORN TOY</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">FGG45</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">0 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">FISHER PRICE MATTEL</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Preschool</div>\r\n</div>', 'img/product_images/1747144547HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747144547HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 06:55:47', '2025-06-22 02:31:28', 1000000),
(33, 27, 0, 0, 13, 'Đồ Chơi Lắp Ráp Tàu Lửa Học Đếm Số LEGO DUPLO 10954', 'HR4N7520DSWDXV10', 479000, 799000, 999, '<h2><strong>LEGO DUPLO 10954 T&agrave;u lửa học đếm số (23 chi tiết)</strong></h2>\r\n<p>Bắt t&agrave;u LEGO DUPLO 10954 T&agrave;u lửa học đếm số (23 chi tiết) mới đầy m&agrave;u sắc. Với 10 vi&ecirc;n gạch số để trẻ mới biết đi c&oacute; thể vui chơi thỏa th&iacute;ch. Trẻ mới biết đi c&oacute; thể đặt c&aacute;c vi&ecirc;n gạch số l&ecirc;n v&agrave; ra khỏi toa xe, xếp ch&uacute;ng theo đ&uacute;ng thứ tự v&agrave; x&acirc;y ch&uacute;ng lại với nhau th&agrave;nh một bức tường số. Với b&aacute;nh xe di chuyển, m&aacute;i che mở v&agrave; c&aacute;c nh&acirc;n vật DUPLO th&acirc;n thiện để chia sẻ niềm vui, Chuyến t&agrave;u số sẽ đưa trẻ mới biết đi của bạn đến một thế giới chơi gi&agrave;u tr&iacute; tưởng tượng v&agrave; ph&aacute;t triển! Đồ chơi gi&aacute;o dục thực h&agrave;nh tuyệt vời cho trẻ mới biết đi Đồ chơi LEGO DUPLO đặt niềm vui, sự tự thể hiện bản th&acirc;n v&agrave; việc học tập vui vẻ v&agrave;o tay trẻ mẫu gi&aacute;o. Với vở kịch DUPLO, cha mẹ v&agrave; trẻ nhỏ c&oacute; thể chia sẻ những cột mốc ph&aacute;t triển qu&yacute; gi&aacute; khi họ c&ugrave;ng nhau x&acirc;y dựng.</p>\r\n<p>&bull; Gi&uacute;p trẻ mới biết đi l&agrave;m quen c&aacute;c con số với LEGO DUPLO 10954 T&agrave;u lửa học đếm số (23 chi tiết) &bull; Phi&ecirc;n bản mới gi&agrave;u t&iacute;nh biểu tượng mang đến niềm vui học tập đầy m&agrave;u sắc hơn bao giờ hết.</p>\r\n<p>&bull; Bao gồm 10 vi&ecirc;n gạch số được mang trong c&aacute;c toa của đo&agrave;n t&agrave;u đẩy, c&ugrave;ng với c&aacute;c nh&acirc;n vật LEGO&reg; DUPLO&reg; của cậu b&eacute;, c&ocirc; g&aacute;i v&agrave; ch&uacute; ch&oacute; để truyền cảm hứng cho c&aacute;ch nhập vai gi&agrave;u tr&iacute; tưởng tượng.</p>\r\n<p>&bull; Trẻ mới biết đi cải thiện kỹ năng vận động của m&igrave;nh khi l&aacute;i t&agrave;u sau đ&oacute; xếp, dỡ, xếp v&agrave; ph&acirc;n loại c&aacute;c vi&ecirc;n gạch số. Khi trẻ kh&aacute;m ph&aacute; c&aacute;c khả năng chơi, ch&uacute;ng cũng kh&aacute;m ph&aacute; ra m&agrave;u sắc v&agrave; c&aacute;c con số.</p>\r\n<p>&bull; Với c&aacute;c nh&acirc;n vật dễ thương v&agrave; c&aacute;c khối h&igrave;nh nhiều m&agrave;u sắc, dễ xử l&yacute;, Number Train l&yacute; tưởng cho trẻ mới biết đi từ 18 th&aacute;ng tuổi trở l&ecirc;n - v&agrave; cho c&aacute;c bậc cha mẹ muốn chia sẻ c&aacute;c mốc ph&aacute;t triển của trẻ mẫu gi&aacute;o.</p>\r\n<p>&bull; Bộ Lego c&oacute; k&iacute;ch thước cao hơn 3,5 inch (10 cm) v&agrave; d&agrave;i 18,5 inch (47 cm) v&agrave; dễ d&agrave;ng kết hợp với c&aacute;c bộ LEGO&reg; DUPLO&reg; kh&aacute;c để truyền cảm hứng cho khả năng chơi gi&agrave;u tr&iacute; tưởng tượng hơn nữa. &bull; Tất cả c&aacute;c bộ đồ chơi LEGO&reg; DUPLO&reg; đều được thiết kế chuy&ecirc;n nghiệp với c&aacute;c t&iacute;nh năng gi&agrave;u tr&iacute; tưởng tượng để khuyến kh&iacute;ch tr&ograve; chơi ph&aacute;t triển c&oacute; kết th&uacute;c mở m&agrave; cha mẹ c&oacute; thể chia sẻ với những đứa con nhỏ của họ.</p>\r\n<p>&bull; Bộ đồ chơi LEGO&reg; DUPLO&reg; đ&aacute;p ứng c&aacute;c ti&ecirc;u chuẩn chất lượng nghi&ecirc;m ngặt của ng&agrave;nh để đảm bảo c&aacute;c ng&oacute;n tay b&eacute; x&iacute;u dễ d&agrave;ng vui chơi, cầm nắm.</p>\r\n<p>&bull; C&aacute;c vi&ecirc;n gạch v&agrave; mảnh LEGO&reg; DUPLO&reg; được ph&acirc;n t&iacute;ch để đảm bảo ch&uacute;ng đ&aacute;p ứng c&aacute;c ti&ecirc;u chuẩn khắt khe về an to&agrave;n cho trẻ em.</p>\r\n<p>Th&ocirc;ng tin chi tiết:</p>\r\n<p>- Chất liệu nhựa an to&agrave;n kh&ocirc;ng g&acirc;y hại cho sức khỏe của b&eacute; khi sử dụng.</p>\r\n<p>- Độ tuổi ph&ugrave; hợp: 18 th&aacute;ng +</p>\r\n<p>- Bộ gồm: 23 chi tiết.</p>\r\n<p>&nbsp;</p>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/5e11791f36d69ad8dbfe8d5eecbd2445.jpg?v=1687566324\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/3da19eab55daf2480b50c1bed1fad3f4.jpg?v=1687566329\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/9fca9b9a0159067456118ec25941ffc4.jpg?v=1687566334\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/5fe8d7160374d3eb02e197e0d7b7d4a9.jpg?v=1687566338\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/808763270941db37f86e13fb2a2036d6.jpg?v=1687566344\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/7648f8288409d0ce6ddf4074191eadfd.jpg?v=1687566351\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/38e5b3a76212cbd12d640795c413b6cd.jpg?v=1687566357\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/bef5b0d859fb5222999fb243b04276c5.jpg?v=1687566362\"></div>\r\n<div><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/06fe9aded3e9f428e8c5622b54610ef8.jpg?v=1687566367\"></div>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">LEGO DUPLO MY FIRST</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">10954</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">18 th&aacute;ng tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">LEGO DUPLO</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Đan Mạch</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Preschool</div>\r\n</div>', 'img/product_images/1747144732HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747144732HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 06:58:52', '2025-05-29 07:42:27', 500000),
(34, 28, 0, 0, 15, 'Trái BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm Bí Ẩn HB3301', 'HR4N7520DSWDXVN9', 1789000, 2000000, 1000, '<h2 dir=\"ltr\">Tr&aacute;i BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm B&iacute; Ẩn HB3301</h2>\r\n<p dir=\"ltr\">Sở hữu ngay tr&aacute;i &aacute;c quỷ BLox Fruits Rồng khổng lồ cực ngầu chứa đựng nhiều bất ngờ. Sản phẩm gồm 12 vật phẩm:</p>\r\n<p dir=\"ltr\">_3 minifigures</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng nhỏ 10 cm</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng lớn 30 cm</p>\r\n<p dir=\"ltr\">_3 thẻ game</p>\r\n<p dir=\"ltr\">_2 code game DLC (1 code premium + 1 code mythical)</p>\r\n<p dir=\"ltr\">_1 tấm poster</p>\r\n<p dir=\"ltr\">_Đặc biệt: nhấn n&uacute;t để mắt rồng ph&aacute;t s&aacute;ng - tr&aacute;i rồng c&oacute; thể t&aacute;i sử dụng như một &ldquo;heo đất&rdquo; để bỏ tiền v&agrave; xu v&agrave;o.</p>\r\n<p dir=\"ltr\">Tr&aacute;i Dragon (hay c&ograve;n gọi l&agrave;&nbsp;Tr&aacute;i Rồng) l&agrave; một trong những&nbsp;tr&aacute;i hệ Thần Thoại (Mythical) đắt nhất v&agrave; mạnh nhất&nbsp;trong&nbsp;Blox Fruits.</p>\r\n<p dir=\"ltr\">Blox Fruits l&agrave; một game Roblox lấy cảm hứng từ One Piece, nơi người chơi thu thập Tr&aacute;i &Aacute;c Quỷ (Blox Fruits) để c&oacute; sức mạnh đặc biệt. Game c&oacute; lối chơi nhập vai, chiến đấu với boss, kh&aacute;m ph&aacute; thế giới rộng lớn, c&agrave;y level v&agrave; PvP. Đ&acirc;y l&agrave; một trong những game hot nhất tr&ecirc;n Roblox!</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BLOX FRUITS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">HB3301</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">6 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BLOX FRUITS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747144917HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747144917HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 07:01:57', '2025-05-22 08:30:24', 1500000),
(35, 29, 0, 0, 13, 'Đồ Chơi Máy Quay Bóng Thần Kì Của Jett SUPERWINGS EU770651', 'HR4N7520DSWDXVN8', 649000, 800000, 1000, '<h2>Đồ Chơi M&aacute;y Quay B&oacute;ng Thần K&igrave; Của Jett SUPERWINGS EU770651</h2>\r\n<p>M&aacute;y quay b&oacute;ng thần kỳ của Jett &ndash; C&ugrave;ng kh&aacute;m ph&aacute; những điều bất ngờ th&uacute; vị!</p>\r\n<p>Jett l&agrave; một nh&acirc;n vật đến từ Super Wings, bộ phim hoạt h&igrave;nh được đ&ocirc;ng đảo c&aacute;c bạn nhỏ tr&ecirc;n to&agrave;n thế giới y&ecirc;u th&iacute;ch. Với thiết kế th&ocirc;ng minh v&agrave; hiện đại, Jett mang đến một trải nghiệm đầy hấp dẫn với m&aacute;y quay b&oacute;ng thần kỳ, gi&uacute;p b&eacute; kh&aacute;m ph&aacute; những điều bất ngờ mỗi khi chơi. Sản phẩm đồ chơi gi&uacute;p c&aacute;c b&eacute; tập c&aacute;c vận động cầm nắm cũng như ph&acirc;n biệt m&agrave;u sắc th&ocirc;ng qua việc chơi v&agrave; tương t&aacute;c với bạn Jett.&nbsp;</p>\r\n<p>Chỉ cần lắc tay Jett, b&eacute; sẽ nhận được những phần thưởng th&uacute; vị ẩn chứa b&ecirc;n trong. Bộ sản phẩm bao gồm 6 quả b&oacute;ng may mắn v&agrave; c&aacute;c m&ocirc; h&igrave;nh mini, gi&uacute;p b&eacute; sưu tập v&agrave; s&aacute;ng tạo n&ecirc;n nhiều c&acirc;u chuyện vui nhộn c&ugrave;ng Jett. Đặc biệt, b&eacute; c&ograve;n c&oacute; thể tự tay trang tr&iacute; Jett theo &yacute; th&iacute;ch với c&aacute;c h&igrave;nh d&aacute;n m&agrave;u sắc đi k&egrave;m, thỏa sức s&aacute;ng tạo v&agrave; l&agrave;m cho Jett trở n&ecirc;n độc đ&aacute;o hơn bao giờ hết!</p>\r\n<p>Sản phẩm được l&agrave;m từ nhựa cao cấp, kh&ocirc;ng chứa chất độc hại, an to&agrave;n cho trẻ nhỏ. C&aacute;c g&oacute;c bo tr&ograve;n, kh&ocirc;ng c&oacute; cạnh sắc, đảm bảo an to&agrave;n khi chơi. Ph&ugrave; hợp với trẻ từ 3 tuổi trở l&ecirc;n.</p>\r\n<p>Để giữ sản phẩm bền đẹp, n&ecirc;n tr&aacute;nh va đập mạnh, vệ sinh bằng khăn mềm v&agrave; tr&aacute;nh h&oacute;a chất tẩy rửa mạnh. Bảo quản nơi kh&ocirc; r&aacute;o, tho&aacute;ng m&aacute;t.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">SUPERWINGS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">EU770651</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">SUPERWINGS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Preschool</div>\r\n</div>', 'img/product_images/1747145076HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747145076HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 07:04:36', '2025-05-22 08:30:19', 500000),
(36, 26, 0, 0, 0, 'Xe đạp trẻ em Chipmunk 18 inch Màu Xanh CM18-1', 'HR4N7520DSWDXVN2', 1940000, 2984000, 94, '<h2>Xe Đạp Trẻ Em Chipmunk MK 18\", M&agrave;u Xanh, B&eacute; Từ 5-9 Tuổi&nbsp;CM18-1/BLUE</h2>\r\n<p>RoyalBaby l&agrave; thương hiệu xe đạp trẻ em được y&ecirc;u th&iacute;ch nhất khu vực Bắc &Acirc;u v&agrave; b&aacute;n chạy tr&ecirc;n Amazon trong &nbsp;nhiều năm liền.</p>\r\n<p>Khung xe l&agrave;m bằng th&eacute;p cường lực, lắp r&aacute;p bằng robot, tải trọng 2 người lớn đảm bảo an to&agrave;n tuyệt đối cho b&eacute;.</p>\r\n<h3 dir=\"ltr\">M&ocirc; tả sản phẩm:&nbsp;</h3>\r\n<div>\r\n<p>- Chipmunk l&agrave; d&ograve;ng xe cho b&eacute;, thuộc thương hiệu RoyalBaby được y&ecirc;u th&iacute;ch tại Bắc &Acirc;u, thiết kế sản phẩm v&agrave; m&agrave;u sắc ph&ugrave; hợp với cơ thể của b&eacute; y&ecirc;u, c&ugrave;ng độ an to&agrave;n cao sẽ l&agrave; lựa chọn tuyệt vời của bố mẹ d&agrave;nh cho b&eacute; thỏa sức vui chơi vận động mỗi ng&agrave;y.<br>- Sản phẩm được nhập khẩu v&agrave; ph&acirc;n phối ch&iacute;nh h&atilde;ng bởi MYKINGDOM, với thời hạn bảo h&agrave;nh l&ecirc;n đến 5 năm.</p>\r\n</div>\r\n<div>\r\n<h3 dir=\"ltr\">Điểm nổi bật của sản phẩm:</h3>\r\n<div>\r\n<p>+ CẤU TR&Uacute;C KHUNG độc đ&aacute;o, cho b&eacute; l&ecirc;n v&agrave; xuống xe dễ d&agrave;ng.<br>+ HỘP X&Iacute;CH bằng nhựa ABS si&ecirc;u bền.<br>+ B&Agrave;N ĐẠP chống trượt.<br>+ M&Agrave;U SẮC tươi s&aacute;ng, năng động ph&ugrave; hợp b&eacute; y&ecirc;u.<br>+ CHẮN B&Ugrave;N trước v&agrave; sau xe, hạn chế vấy bẩn trang phục b&eacute;.</p>\r\n</div>\r\n</div>\r\n<p><strong>CHẾ ĐỘ BẢO H&Agrave;NH:</strong></p>\r\n<ul>\r\n<li><strong>KHUNG XE:&nbsp;</strong>Được bảo h&agrave;nh miến ph&iacute; trong thời gian 5 năm kể từ ng&agrave;y mua h&agrave;ng đầu ti&ecirc;n.</li>\r\n<li><strong>RUỘT V&Agrave; LỐP XE:</strong>&nbsp;Được bảo h&agrave;nh miễn ph&iacute; trong thời gian 30 ng&agrave;y kể từ ng&agrave;y mua h&agrave;ng đầu ti&ecirc;n.</li>\r\n<li><strong>PHỤ T&Ugrave;NG KH&Aacute;C:</strong> Bao gồm tất cả phụ t&ugrave;ng của xe (ngoại từ vỏ v&agrave; ruột b&aacute;nh) đều được bảo h&agrave;nh miễn ph&iacute; trong thời gian 60 ng&agrave;y kể từ ng&agrave;y mua h&agrave;ng đầu ti&ecirc;n.</li>\r\n</ul>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BIKE ROYALBABY CHIPMUNK</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">CM18-1/BLUE</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">5 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BIKE</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747149420HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747149420HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 08:17:00', '2025-06-22 02:40:06', 1500000),
(37, 26, 0, 0, 0, 'Trạm Giữ Xe Hot Wheels City HOT WHEELS HDR24', 'HR4N7520DSWDXVN6', 404000, 539000, 991, '<h2>M&ocirc; H&igrave;nh Đồ Chơi Hot Wheels Trạm Giữ Xe HDR28/HDR24</h2>\r\n<p>✅ Nhận h&agrave;ng nhanh ch&oacute;ng từ 1 - 3 ng&agrave;y (kh&ocirc;ng t&iacute;nh T7 - CN)</p>\r\n<p>✅ Sản phẩm mới 100% Full Box, 3 ng&agrave;y miễn ph&iacute; trả h&agrave;ng</p>\r\n<p>✅ Sản phẩm được Mykingdom ph&acirc;n phối ch&iacute;nh h&atilde;ng từ thương hiệu HOT WHEELS</p>\r\n<p>*** Lưu &yacute;: Sản phẩm được trả phải trong t&igrave;nh trạng nguy&ecirc;n vẹn như khi nhận h&agrave;ng, chưa b&oacute;c hộp, chưa qua sử dụng</p>\r\n<p>1️⃣ Th&ocirc;ng tin sản phẩm:</p>\r\n<p>M&ocirc; H&igrave;nh Đồ Chơi Hot Wheels Trạm Giữ Xe (M&atilde; sản phẩm: HDR28/HDR24)</p>\r\n<p>Hot Wheels l&agrave; d&ograve;ng đồ chơi xe m&ocirc; h&igrave;nh cực k&igrave; được y&ecirc;u th&iacute;ch tại Mỹ v&agrave; nhiều nước tr&ecirc;n thế giới, trực thuộc tập đo&agrave;n đồ chơi Mattel nổi tiếng h&agrave;ng đầu hiện nay. Với kỹ thuật hiện đại v&agrave; thiết kế tinh xảo, những chiếc xe Hot Wheels kh&ocirc;ng chỉ l&agrave; đồ chơi, m&agrave; n&oacute; c&ograve;n mang đến trải nghiệm ho&agrave;n hảo cho người m&ecirc; xe m&ocirc; h&igrave;nh. M&ocirc; h&igrave;nh xe Hot Wheels gi&uacute;p trẻ ph&aacute;t triển tư duy, k&iacute;ch th&iacute;ch tr&iacute; s&aacute;ng tạo v&agrave; r&egrave;n luyện sự linh hoạt cho đ&ocirc;i tay của c&aacute;c b&eacute;.</p>\r\n<p>- K&iacute;ch thước hộp h&agrave;ng sản phẩm: 25.5x21.7x7.7 cm</p>\r\n<p>- Chất liệu sản phẩm:&nbsp;Nhựa ABS Cao Cấp, Kim loại</p>\r\n<p>- Đ&oacute;ng g&oacute;i sản phẩm: Hộp ti&ecirc;u chuẩn, bao b&igrave; hộp m&agrave;u</p>\r\n<p>2️⃣ Nguồn gốc xuất xứ sản phẩm</p>\r\n<p>- Thương hiệu sản xuất: HOT WHEELS</p>\r\n<p>- Ph&acirc;n phối ch&iacute;nh h&atilde;ng: Mykingdom</p>\r\n<p>- Nơi sản xuất: Việt Nam</p>\r\n<p>☎️ Dịch vụ chăm s&oacute;c kh&aacute;ch h&agrave;ng</p>\r\n<p>- Mọi thắc mắc sau khi mua sản phẩm, vui l&ograve;ng li&ecirc;n hệ với bộ phận chăm s&oacute;c kh&aacute;ch h&agrave;ng của Mykingdom qua số hotline</p>\r\n<p>- Lưu &yacute;: Do c&aacute;c phương ph&aacute;p đo kh&aacute;c nhau, k&iacute;ch thước sản phẩm sẽ c&oacute; sai số từ 1-3cm, thuộc phạm vi b&igrave;nh thường</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">HOT WHEELS CITY</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">VIETNAM</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">HDR28/HDR24</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">4 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">HOT WHEELS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747152626HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747152626HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 09:10:26', '2025-06-22 01:53:42', 350000),
(38, 26, 0, 0, 0, 'Xe đạp trẻ em Royal Baby Little Swan 16 inch Hồng RB16-18', 'HR4N7520DSWDXVN4', 2274000, 3249000, 983, '<h2 class=\"product-name\">Xe Đạp Trẻ Em RoyalBaby Little Swan 16\", M&agrave;u Hồng, B&eacute; G&aacute;i 4-7 Tuổi RB16-18</h2>\r\n<h3 dir=\"ltr\">&nbsp;</h3>\r\n<p dir=\"ltr\">RoyalBaby l&agrave; thương hiệu xe đạp trẻ em được y&ecirc;u th&iacute;ch nhất khu vực Bắc &Acirc;u v&agrave; b&aacute;n chạy tr&ecirc;n Amazon trong nhiều năm liền. Khung xe l&agrave;m bằng th&eacute;p cường lực, lắp r&aacute;p bằng robot, tải trọng 2 người lớn đảm bảo an to&agrave;n tuyệt đối cho b&eacute;.&nbsp;</p>\r\n<p dir=\"ltr\">&nbsp;</p>\r\n<p dir=\"ltr\">&nbsp;</p>\r\n<h3 dir=\"ltr\">M&ocirc; tả sản phẩm:&nbsp;</h3>\r\n<h3 dir=\"ltr\">&nbsp;</h3>\r\n<p>- Little Swan l&agrave; d&ograve;ng xe đ&aacute;ng y&ecirc;u d&agrave;nh cho b&eacute; g&aacute;i, thuộc thương hiệu RoyalBaby được y&ecirc;u th&iacute;ch tại Bắc &Acirc;u, thiết kế sản phẩm v&agrave; m&agrave;u sắc ph&ugrave; hợp với cơ thể của b&eacute; y&ecirc;u, c&ugrave;ng độ an to&agrave;n cao sẽ l&agrave; lựa chọn tuyệt vời của bố mẹ d&agrave;nh cho b&eacute; thỏa sức vui chơi vận động mỗi ng&agrave;y.</p>\r\n<p>- Sản phẩm được nhập khẩu v&agrave; ph&acirc;n phối ch&iacute;nh h&atilde;ng bởi MYKINGDOM, với thời hạn bảo h&agrave;nh l&ecirc;n đến 5 năm.</p>\r\n<h3 dir=\"ltr\">Điểm nổi bật của sản phẩm:</h3>\r\n<p>+ LỐP CAO SU kh&iacute; n&eacute;n rộng 5.5cm<br>+ PHANH TAY được thiết kế ph&ugrave; hợp với k&iacute;ch thước b&agrave;n tay &amp; lực b&oacute;p của b&eacute;<br>+ B&Agrave;N ĐẠP chống trượt<br>+ TAY CẦM cao su chống trượt đạt ti&ecirc;u chuẩn EU<br>+ Y&Ecirc;N XE bằng foam vinyl &ecirc;m &aacute;i, c&oacute; thanh đỡ ph&iacute;a sau.<br>+ GIỎ XE ĐẠP thiết kế m&agrave;u hồng đ&aacute;ng y&ecirc;u, tiện lợi cho b&eacute; để dụng cụ c&aacute; nh&acirc;n.</p>\r\n<p dir=\"ltr\"><iframe title=\"YouTube video player\" src=\"https://www.youtube.com/embed/Q_c5PglQkOQ\" width=\"560\" height=\"315\" frameborder=\"0\" allowfullscreen=\"allowfullscreen\"></iframe></p>\r\n<h3><strong>Hướng dẫn lắp r&aacute;p:</strong></h3>\r\n<p><iframe title=\"YouTube video player\" src=\"https://www.youtube.com/embed/85JhYAt3El8\" width=\"560\" height=\"315\" frameborder=\"0\" allowfullscreen=\"allowfullscreen\"></iframe></p>\r\n<h3 dir=\"ltr\"><strong>CHẾ ĐỘ BẢO H&Agrave;NH:</strong></h3>\r\n<ul>\r\n<li><strong>KHUNG XE:&nbsp;</strong>Được bảo h&agrave;nh miến ph&iacute; trong thời gian 5 năm kể từ ng&agrave;y mua h&agrave;ng đầu ti&ecirc;n.</li>\r\n<li><strong>RU&Ocirc;T V&Agrave; LỐP XE:</strong>&nbsp;Được bảo h&agrave;nh miễn ph&iacute; trong thời gian 30 ng&agrave;y kể từ ng&agrave;y mua h&agrave;ng đầu ti&ecirc;n.</li>\r\n<li><strong>PHỤ T&Ugrave;NG KH&Aacute;C:</strong>&nbsp;Bao gồm tất cả phụ t&ugrave;ng của xe (ngoại từ vỏ v&agrave; ruột b&aacute;nh) đều được bảo h&agrave;nh miễn ph&iacute; trong thời gian 60 ng&agrave;y kể từ ng&agrave;y mua h&agrave;ng đầu ti&ecirc;n.</li>\r\n</ul>\r\n<h3>Chi tiết bảo h&agrave;nh xem tại&nbsp;<a href=\"https://www.mykingdom.com.vn/bao-hanh-xe-dap\" target=\"_blank\" rel=\"noopener\">Đ&Acirc;Y</a></h3>\r\n<h3 dir=\"ltr\">Th&ocirc;ng số kỹ thuật:<br><br></h3>\r\n<table border=\"1\" cellspacing=\"0\" cellpadding=\"0\">\r\n<tbody>\r\n<tr>\r\n<td valign=\"top\" width=\"174\">\r\n<p>K&iacute;ch thước b&aacute;nh xe</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Chiều cao tay l&aacute;i (cm)</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Chiều d&agrave;i xe&nbsp;(cm)</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Chiều cao y&ecirc;n xe&nbsp;(cm)</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Ph&ugrave; hợp với b&eacute; c&oacute; độ cao (cm)</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Ph&ugrave; hợp với b&eacute; trong độ tuổi</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Trọng lượng xe (kg)</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Phụ kiện đi k&egrave;m</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td valign=\"top\" width=\"174\">\r\n<p>&nbsp;16\"&nbsp;&nbsp;(~40cm)</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>76-84 cm</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>112 cm</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>53 &ndash; 65 cm</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>105-135 cm</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>4-7&nbsp;tuổi</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>12.1</p>\r\n</td>\r\n<td valign=\"top\" width=\"120\">\r\n<p>Phụ kiện đi k&egrave;m</p>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<p>&nbsp;</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BIKE ROYALBABY LITTLE SWAN</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">RB16-18</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">4 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BIKE</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Girl</div>\r\n</div>', 'img/product_images/1747157025HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747157025HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 10:23:45', '2025-06-22 02:15:29', 1500000),
(39, 26, 0, 0, 15, 'Đồ chơi lắp ráp Mô hình Cáo đỏ LEGO CREATOR 31154', 'HR4N7520DSWDXVN3', 1247000, 1559000, 1982, '<h2>Đồ Chơi Lắp R&aacute;p M&ocirc; H&igrave;nh C&aacute;o Đỏ LEGO CREATOR 31154 (667 chi tiết)</h2>\r\n<p>Nếu bạn y&ecirc;u th&iacute;ch những lo&agrave;i động vật hoang d&atilde; xinh đẹp th&igrave; đ&acirc;y ch&iacute;nh l&agrave; bộ sản phẩm ho&agrave;n hảo d&agrave;nh cho bạn. C&ugrave;ng lắp r&aacute;p một con c&aacute;o m&agrave;u đỏ tuyệt đẹp b&ecirc;n cạnh gốc c&acirc;y phủ đầy tuyết ở giữa khu rừng huyền diệu. Sau đ&oacute;, h&atilde;y lắp lại n&oacute; th&agrave;nh một con c&uacute; đỏ duy&ecirc;n d&aacute;ng c&oacute; thể xoay đầu ho&agrave;n to&agrave;n khi đậu tr&ecirc;n c&agrave;nh c&acirc;y hoặc một con s&oacute;c đỏ đang gặm một quả sồi lớn.<br>&bull; 3 lo&agrave;i động vật LEGO&reg; trong 1 hộp &ndash; C&aacute;c b&eacute; c&oacute; thể lắp đến 3 lo&agrave;i động vật kh&aacute;c nhau chỉ trong một bộ : C&aacute;o đỏ, chim c&uacute; v&agrave; s&oacute;c. B&eacute; c&oacute; thể sử dụng tr&iacute; tưởng tượng của m&igrave;nh để tưởng tượng ra những c&acirc;u chuyện với 3 lo&agrave;i động vật kh&aacute;c nhau.<br>&bull; Tạo d&aacute;ng linh hoạt &ndash; Đồ chơi con c&aacute;o c&oacute; thể di chuyển đầu, cổ, ch&acirc;n, miệng, b&agrave;n ch&acirc;n v&agrave; đu&ocirc;i, con c&uacute; c&oacute; thể xoay đầu 360 độ. Đầu, tai v&agrave; b&agrave;n ch&acirc;n của s&oacute;c đỏ c&oacute; thể di chuyển được<br>&bull; Gi&aacute; đỡ v&agrave; phụ kiện &ndash; Đồ chơi c&aacute;o đỏ đi k&egrave;m với một gốc c&acirc;y phủ đầy tuyết v&agrave; gi&aacute; đỡ, con c&uacute; c&oacute; thể được đặt tr&ecirc;n gi&aacute; đỡ c&agrave;nh c&acirc;y v&agrave; con s&oacute;c đỏ đi k&egrave;m với một quả sồi lớn<br>&bull; &Yacute; tưởng qu&agrave; tặng tuy&ecirc;t vời&ndash; Bộ tr&ograve; chơi 3 trong 1 n&agrave;y chắc chắn sẽ l&agrave; m&oacute;n đồ chơi th&uacute; vị cho b&eacute; y&ecirc;u c&oacute; sở th&iacute;ch kh&aacute;m ph&aacute; thi&ecirc;n nhi&ecirc;n v&agrave; c&aacute;c lo&agrave;i động vật hoang d&atilde;<br>&bull; LEGO&reg; Creator 3 trong 1&ndash; Mỗi LEGO&reg; Creator cho ph&eacute;p b&eacute; c&oacute; thể x&acirc;y dựng 3 m&ocirc; h&igrave;nh kh&aacute;c nhau chỉ trong 1 bộ, c&oacute; thể bao gồm động vật, xe cộ v&agrave; cảnh quan chi tiết của th&agrave;nh phố&hellip;<br>&bull; K&iacute;ch thước &ndash; Bộ tr&ograve; chơi LEGO&reg; n&agrave;y gồm 667 mảnh gh&eacute;p, sau khi ho&agrave;n thiện con c&uacute; c&oacute; thể cao tr&ecirc;n 7 inch (18 cm)</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">LEGO CREATOR CREATURES</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">31154</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">9 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">LEGO CREATOR</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">ĐAN MẠCH</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Boy</div>\r\n</div>', 'img/product_images/1747185774HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747185774HR4N7520DSWDXVN1.jpg\"]', '2025-05-13 18:22:54', '2025-06-22 02:12:41', 800000),
(40, 27, 0, 0, 12, 'Ba Lô Fancy - Ban Nhạc Tinh Nghịch CLEVERHIPPO BK1105', 'HR4N7520DSWDXVN14', 322000, 644000, 992, '<h2>Ba L&ocirc; CLEVER HIPPO Fancy - Ban Nhạc Tinh Nghịch BK1105</h2>\r\n<p>Mẫu ba l&ocirc; Fancy chủ đề &acirc;m nhạc l&agrave; sự kết hợp mới lạ giữa h&igrave;nh ảnh c&aacute;c nh&acirc;n vật dễ thương c&ugrave;ng với sắc xanh lam thời trang, mới lạ.</p>\r\n<p>K&iacute;ch thước sản phẩm: 29 x 16 x 35 (cm). Th&iacute;ch hợp cho b&eacute; từ lớp 1 đến lớp 3</p>\r\n<p>Trọng lượng: 800g</p>\r\n<p>D&ograve;ng ba l&ocirc; chống g&ugrave; Fancy c&oacute; c&aacute;c đặc điểm nổi bật sau:</p>\r\n<p>&nbsp;</p>\r\n<p><img src=\"https://cdn.shopify.com/s/files/1/0731/6514/4343/t/7/assets/BK1105.jpg?v=1687541535\" width=\"1366\" height=\"1154\"></p>\r\n<p>Đ&acirc;y l&agrave; thiết kế độc quyền từ &Uacute;c, thuộc nh&atilde;n h&agrave;ng Clever Hippo - l&agrave; thương hiệu cao cấp chuy&ecirc;n về ba l&ocirc;, văn ph&ograve;ng phẩm v&agrave; phụ kiện với chất lượng lu&ocirc;n đặt l&ecirc;n h&agrave;ng đầu.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">FANCY S</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">VIỆT NAM</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">BK1105</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">6 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">CLEVERHIPPO</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">VIỆT NAM</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Girl</div>\r\n</div>', 'img/product_images/1747235868HR4N7520DSWDXVN14.jpg', '[\"img\\/product_images\\/1747235868HR4N7520DSWDXVN141.jpg\"]', '2025-05-14 08:17:48', '2025-06-22 02:27:04', 150000),
(41, 27, 24, 26, 0, 'Xe đạp trẻ em Royal Baby Little Swan 18 inch Hồng RB18-18', 'HR4N7520DSWDXVN', 2085000, 3475000, 999, '<h2 class=\"product-name\">Xe Đạp Trẻ Em RoyalBaby Little Swan 18 inch, M&agrave;u Hồng, B&eacute; G&aacute;i 5-8 Tuổi&nbsp;&nbsp;RB18-18</h2>\r\n<p dir=\"ltr\">RoyalBaby l&agrave; thương hiệu xe đạp trẻ em được y&ecirc;u th&iacute;ch nhất khu vực Bắc &Acirc;u v&agrave; b&aacute;n chạy tr&ecirc;n Amazon trong nhiều năm liền. Khung xe l&agrave;m bằng th&eacute;p cường lực, lắp r&aacute;p bằng robot, tải trọng 2 người lớn đảm bảo an to&agrave;n tuyệt đối cho b&eacute;.&nbsp;</p>\r\n<h3 dir=\"ltr\">M&ocirc; tả sản phẩm:&nbsp;</h3>\r\n<p>- Little Swan l&agrave; d&ograve;ng xe đ&aacute;ng y&ecirc;u d&agrave;nh cho b&eacute; g&aacute;i, thuộc thương hiệu RoyalBaby được y&ecirc;u th&iacute;ch tại Bắc &Acirc;u, thiết kế sản phẩm v&agrave; m&agrave;u sắc ph&ugrave; hợp với cơ thể của b&eacute; y&ecirc;u, c&ugrave;ng độ an to&agrave;n cao sẽ l&agrave; lựa chọn tuyệt vời của bố mẹ d&agrave;nh cho b&eacute; thỏa sức vui chơi vận động mỗi ng&agrave;y.</p>\r\n<p>- Sản phẩm được nhập khẩu v&agrave; ph&acirc;n phối ch&iacute;nh h&atilde;ng bởi MYKINGDOM, với thời hạn bảo h&agrave;nh l&ecirc;n đến 5 năm.</p>\r\n<h3 dir=\"ltr\">Điểm nổi bật của sản phẩm:</h3>\r\n<p>+ LỐP CAO SU kh&iacute; n&eacute;n rộng 5.5cm<br>+ PHANH TAY được thiết kế ph&ugrave; hợp với k&iacute;ch thước b&agrave;n tay &amp; lực b&oacute;p của b&eacute;<br>+ B&Agrave;N ĐẠP chống trượt<br>+ TAY CẦM cao su chống trượt đạt ti&ecirc;u chuẩn EU<br>+ Y&Ecirc;N XE bằng foam vinyl &ecirc;m &aacute;i, c&oacute; thanh đỡ ph&iacute;a sau.<br>+ GIỎ XE ĐẠP thiết kế m&agrave;u hồng đ&aacute;ng y&ecirc;u, tiện lợi cho b&eacute; để dụng cụ c&aacute; nh&acirc;n.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BIKE ROYALBABY LITTLE SWAN</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Anh</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">RB18-18</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">7 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BIKE</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n</div>', 'img/product_images/1750435217HR4N7520DSWDXVN.webp', '[\"img\\/product_images\\/1750435217HR4N7520DSWDXVN1.webp\"]', '2025-06-20 09:00:17', '2025-06-20 09:00:17', 1500000);
INSERT INTO `products` (`id`, `catalog_id`, `type_id`, `feature_id`, `brand_id`, `name`, `model`, `price`, `old_price`, `quantity`, `content`, `specifications`, `image_link`, `image_list`, `created_at`, `updated_at`, `import_price`) VALUES
(42, 27, 24, 0, 0, 'Xe scooter 3 bánh Royal Baby RO203M-3 xanh đen', 'HR4N7520DSWDXVN', 755000, 1259000, 998, '<h2>Xe trượt xanh đen c&oacute; điều chỉnh độ cao ROYAL BABY RO203M-3/GR-BK</h2>\r\n<p><strong>Xe scooter 3 b&aacute;nh Royal Baby RO203M-3</strong>&nbsp;xanh đen cho b&eacute; từ 4-8 tuổi l&agrave; sản phẩm b&aacute;n chạy nhất trong d&ograve;ng sản phẩm scooter.<br>RoyalBaby l&agrave; thương hiệu chuy&ecirc;n sản xuất xe đạp trẻ em được y&ecirc;u th&iacute;ch nhất tại Bắc &Acirc;u v&agrave; b&aacute;n chạy nhiều năm liền tr&ecirc;n Amazon. Nhờ tập trung v&agrave;o mảng xe đạp trẻ em, xe scooter trẻ em, c&aacute;c sản phẩm của RoyalBaby được nghi&ecirc;n cứu v&agrave; thiết kế để đảm bảo đạt chuẩn an to&agrave;n, tiện lợi v&agrave; thoải m&aacute;i nhất cho b&eacute; khi sử dụng.<br><br>Khi chơi scooter, b&eacute; được học v&agrave; cải thiện rất nhiều kỹ năng cần thiết như: Ph&aacute;t triển vận động th&ocirc;, c&aacute;c cơ lớn như tay, ch&acirc;n; ph&aacute;t triển khả năng phản xạ v&agrave; sự kết hợp tay, mắt. Ngo&agrave;i ra, tham gia c&aacute;c hoạt động ngo&agrave;i trời c&ograve;n gi&uacute;p b&eacute; học được kỹ năng giao tiếp, kỹ năng x&atilde; hội,...<br><br><strong>Đặc điểm nổi bật của sản phẩm:</strong></p>\r\n<p><strong>Xe scooter Royal Baby RO203M-3/GR-BK</strong>&nbsp;c&oacute; thể điều chỉnh độ cao l&agrave; sản phẩm c&oacute; thiết kế cơ chế l&aacute;i trụ độc đ&aacute;o, b&agrave;n để ch&acirc;n rộng v&agrave; đặc biệt c&oacute; thể điều chỉnh độ cao tay l&aacute;i kh&aacute;c nhau để ph&ugrave; hợp với độ tuổi của b&eacute;.</p>\r\n<p>- Với loại xe n&agrave;y, b&eacute; chỉ cần đặt một ch&acirc;n l&ecirc;n mặt xe v&agrave; d&ugrave;ng ch&acirc;n c&ograve;n lại đẩy c&ugrave;ng với điều khiển tay l&aacute;i xe l&agrave; c&oacute; thể di chuyển đến c&aacute;c địa điểm y&ecirc;u th&iacute;ch.</p>\r\n<p>- Sản phẩm c&oacute; kiểu d&aacute;ng nhỏ gọn dễ gấp gọn, dễ di chuyển, cất giữ gi&uacute;p b&eacute; c&oacute; thể chơi bất cứ nơi đ&acirc;u.</p>\r\n<p>- Sản phẩm ph&ugrave; hợp cho cả b&eacute; trai v&agrave; b&eacute; g&aacute;i, c&oacute; 2 m&agrave;u cho b&eacute; lựa chọn, gi&uacute;p b&eacute;:</p>\r\n<ul>\r\n<li>R&egrave;n luyện sức khỏe, tập phản xạ v&agrave; điều khiển đồ vật</li>\r\n<li>Gi&uacute;p b&eacute; năng động hơn v&agrave; tăng khả năng tự luyện tập</li>\r\n<li>Gi&uacute;p b&eacute; lu&ocirc;n tự tin v&agrave; ph&aacute;t triển thể chất, tinh thần một c&aacute;ch l&agrave;nh mạnh</li>\r\n</ul>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">RB SCOOTER</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">RO203M-3/GR-BK</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">SCOOTER</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Anh</div>\r\n</div>', 'img/product_images/1750435328HR4N7520DSWDXVN.webp', '[\"img\\/product_images\\/1750435328HR4N7520DSWDXVN1.webp\"]', '2025-06-20 09:02:08', '2025-06-22 02:34:07', 500000),
(43, 27, 24, 0, 0, 'Xe đạp trẻ em Royal Baby Freestyle 18 inch Màu Đỏ RB18B-6', 'HR4N7520DSWDXVN', 1852000, 3367000, 993, '<h2 class=\"product-name\">Xe Đạp Trẻ Em RoyalBaby Freestyle 18&nbsp; inch, M&agrave;u Đỏ, B&eacute; Từ 5-9 Tuổi RB18B-6/RED</h2>\r\n<p>&nbsp;</p>\r\n<p dir=\"ltr\">RoyalBaby l&agrave; thương hiệu xe đạp trẻ em được y&ecirc;u th&iacute;ch nhất khu vực Bắc &Acirc;u v&agrave; b&aacute;n chạy tr&ecirc;n Amazon trong nhiều năm liền. Khung xe l&agrave;m bằng th&eacute;p cường lực, lắp r&aacute;p bằng robot, tải trọng 2 người lớn đảm bảo an to&agrave;n tuyệt đối cho b&eacute;.&nbsp;</p>\r\n<p>&nbsp;</p>\r\n<h3 dir=\"ltr\">M&ocirc; tả sản phẩm:&nbsp;</h3>\r\n<p>&nbsp;</p>\r\n<div>&nbsp;</div>\r\n<p>&nbsp;</p>\r\n<p>- Freestyle l&agrave; d&ograve;ng xe cho b&eacute; với thiết kế thể thao năng động, thuộc thương hiệu RoyalBaby được y&ecirc;u th&iacute;ch tại Bắc &Acirc;u, thiết kế sản phẩm v&agrave; m&agrave;u sắc ph&ugrave; hợp với cơ thể của b&eacute; y&ecirc;u, c&ugrave;ng độ an to&agrave;n cao sẽ l&agrave; lựa chọn tuyệt vời của bố mẹ d&agrave;nh cho b&eacute; thỏa sức vui chơi vận động mỗi ng&agrave;y.<br>- Sản phẩm được nhập khẩu v&agrave; ph&acirc;n phối ch&iacute;nh h&atilde;ng bởi MYKINGDOM, với thời hạn bảo h&agrave;nh l&ecirc;n đến 5 năm.</p>\r\n<p>&nbsp;</p>\r\n<h3 dir=\"ltr\">Điểm nổi bật của sản phẩm:</h3>\r\n<p>&nbsp;</p>\r\n<p>+ KHUNG TH&Eacute;P được h&agrave;n TIG<br>+ LỐP CAO SU kh&iacute; n&eacute;n rộng 6cm<br>+ HỘP X&Iacute;CH bằng nhựa ABS si&ecirc;u bền<br>+ PHANH TAY được thiết kế ph&ugrave; hợp với k&iacute;ch thước b&agrave;n tay &amp; lực b&oacute;p của b&eacute;<br>+ B&Agrave;N ĐẠP chống trượt<br>+ TAY CẦM cao su chống trượt đạt ti&ecirc;u chuẩn EU<br>+ V&Ograve;NG BI CẢI TIẾN gi&uacute;p đạp v&agrave; di chuyển nhẹ nh&agrave;ng<br>+ PHỤ KIỆN B&Igrave;NH NƯỚC tiện lợi, c&aacute; t&iacute;nh.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BIKE ROYALBABY FREESTYLE</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">RB18B-6-RED</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">5year-11year</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BIKE</div>\r\n</div>', 'img/product_images/1750435430HR4N7520DSWDXVN.webp', '[\"img\\/product_images\\/1750435430HR4N7520DSWDXVN1.jpg\"]', '2025-06-20 09:03:50', '2025-06-20 09:03:50', 1000000),
(45, 28, 0, 0, 15, 'Trái BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm Bí Ẩn HB3301', 'HR4N7520DSWDXVN9', 1789000, 2000000, 1000, '<h2 dir=\"ltr\">Tr&aacute;i BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm B&iacute; Ẩn HB3301</h2>\r\n<p dir=\"ltr\">Sở hữu ngay tr&aacute;i &aacute;c quỷ BLox Fruits Rồng khổng lồ cực ngầu chứa đựng nhiều bất ngờ. Sản phẩm gồm 12 vật phẩm:</p>\r\n<p dir=\"ltr\">_3 minifigures</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng nhỏ 10 cm</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng lớn 30 cm</p>\r\n<p dir=\"ltr\">_3 thẻ game</p>\r\n<p dir=\"ltr\">_2 code game DLC (1 code premium + 1 code mythical)</p>\r\n<p dir=\"ltr\">_1 tấm poster</p>\r\n<p dir=\"ltr\">_Đặc biệt: nhấn n&uacute;t để mắt rồng ph&aacute;t s&aacute;ng - tr&aacute;i rồng c&oacute; thể t&aacute;i sử dụng như một &ldquo;heo đất&rdquo; để bỏ tiền v&agrave; xu v&agrave;o.</p>\r\n<p dir=\"ltr\">Tr&aacute;i Dragon (hay c&ograve;n gọi l&agrave;&nbsp;Tr&aacute;i Rồng) l&agrave; một trong những&nbsp;tr&aacute;i hệ Thần Thoại (Mythical) đắt nhất v&agrave; mạnh nhất&nbsp;trong&nbsp;Blox Fruits.</p>\r\n<p dir=\"ltr\">Blox Fruits l&agrave; một game Roblox lấy cảm hứng từ One Piece, nơi người chơi thu thập Tr&aacute;i &Aacute;c Quỷ (Blox Fruits) để c&oacute; sức mạnh đặc biệt. Game c&oacute; lối chơi nhập vai, chiến đấu với boss, kh&aacute;m ph&aacute; thế giới rộng lớn, c&agrave;y level v&agrave; PvP. Đ&acirc;y l&agrave; một trong những game hot nhất tr&ecirc;n Roblox!</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BLOX FRUITS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">HB3301</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">6 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BLOX FRUITS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747144917HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747144917HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:22:18', '2025-06-22 02:22:18', 1500000),
(46, 28, 0, 0, 15, 'Trái BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm Bí Ẩn HB3301', 'HR4N7520DSWDXVN9', 1789000, 2000000, 1000, '<h2 dir=\"ltr\">Tr&aacute;i BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm B&iacute; Ẩn HB3301</h2>\r\n<p dir=\"ltr\">Sở hữu ngay tr&aacute;i &aacute;c quỷ BLox Fruits Rồng khổng lồ cực ngầu chứa đựng nhiều bất ngờ. Sản phẩm gồm 12 vật phẩm:</p>\r\n<p dir=\"ltr\">_3 minifigures</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng nhỏ 10 cm</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng lớn 30 cm</p>\r\n<p dir=\"ltr\">_3 thẻ game</p>\r\n<p dir=\"ltr\">_2 code game DLC (1 code premium + 1 code mythical)</p>\r\n<p dir=\"ltr\">_1 tấm poster</p>\r\n<p dir=\"ltr\">_Đặc biệt: nhấn n&uacute;t để mắt rồng ph&aacute;t s&aacute;ng - tr&aacute;i rồng c&oacute; thể t&aacute;i sử dụng như một &ldquo;heo đất&rdquo; để bỏ tiền v&agrave; xu v&agrave;o.</p>\r\n<p dir=\"ltr\">Tr&aacute;i Dragon (hay c&ograve;n gọi l&agrave;&nbsp;Tr&aacute;i Rồng) l&agrave; một trong những&nbsp;tr&aacute;i hệ Thần Thoại (Mythical) đắt nhất v&agrave; mạnh nhất&nbsp;trong&nbsp;Blox Fruits.</p>\r\n<p dir=\"ltr\">Blox Fruits l&agrave; một game Roblox lấy cảm hứng từ One Piece, nơi người chơi thu thập Tr&aacute;i &Aacute;c Quỷ (Blox Fruits) để c&oacute; sức mạnh đặc biệt. Game c&oacute; lối chơi nhập vai, chiến đấu với boss, kh&aacute;m ph&aacute; thế giới rộng lớn, c&agrave;y level v&agrave; PvP. Đ&acirc;y l&agrave; một trong những game hot nhất tr&ecirc;n Roblox!</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BLOX FRUITS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">HB3301</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">6 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BLOX FRUITS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747144917HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747144917HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:22:21', '2025-06-22 02:22:21', 1500000),
(47, 28, 0, 0, 15, 'Trái BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm Bí Ẩn HB3301', 'HR4N7520DSWDXVN9', 1789000, 2000000, 1000, '<h2 dir=\"ltr\">Tr&aacute;i BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm B&iacute; Ẩn HB3301</h2>\r\n<p dir=\"ltr\">Sở hữu ngay tr&aacute;i &aacute;c quỷ BLox Fruits Rồng khổng lồ cực ngầu chứa đựng nhiều bất ngờ. Sản phẩm gồm 12 vật phẩm:</p>\r\n<p dir=\"ltr\">_3 minifigures</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng nhỏ 10 cm</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng lớn 30 cm</p>\r\n<p dir=\"ltr\">_3 thẻ game</p>\r\n<p dir=\"ltr\">_2 code game DLC (1 code premium + 1 code mythical)</p>\r\n<p dir=\"ltr\">_1 tấm poster</p>\r\n<p dir=\"ltr\">_Đặc biệt: nhấn n&uacute;t để mắt rồng ph&aacute;t s&aacute;ng - tr&aacute;i rồng c&oacute; thể t&aacute;i sử dụng như một &ldquo;heo đất&rdquo; để bỏ tiền v&agrave; xu v&agrave;o.</p>\r\n<p dir=\"ltr\">Tr&aacute;i Dragon (hay c&ograve;n gọi l&agrave;&nbsp;Tr&aacute;i Rồng) l&agrave; một trong những&nbsp;tr&aacute;i hệ Thần Thoại (Mythical) đắt nhất v&agrave; mạnh nhất&nbsp;trong&nbsp;Blox Fruits.</p>\r\n<p dir=\"ltr\">Blox Fruits l&agrave; một game Roblox lấy cảm hứng từ One Piece, nơi người chơi thu thập Tr&aacute;i &Aacute;c Quỷ (Blox Fruits) để c&oacute; sức mạnh đặc biệt. Game c&oacute; lối chơi nhập vai, chiến đấu với boss, kh&aacute;m ph&aacute; thế giới rộng lớn, c&agrave;y level v&agrave; PvP. Đ&acirc;y l&agrave; một trong những game hot nhất tr&ecirc;n Roblox!</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BLOX FRUITS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">HB3301</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">6 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BLOX FRUITS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747144917HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747144917HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:22:26', '2025-06-22 02:22:26', 1500000),
(48, 28, 0, 0, 15, 'Trái BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm Bí Ẩn HB3301', 'HR4N7520DSWDXVN9', 1789000, 2000000, 1000, '<h2 dir=\"ltr\">Tr&aacute;i BLOX FRUITS Rồng Khổng Lồ Với Nhiều Vật Phẩm B&iacute; Ẩn HB3301</h2>\r\n<p dir=\"ltr\">Sở hữu ngay tr&aacute;i &aacute;c quỷ BLox Fruits Rồng khổng lồ cực ngầu chứa đựng nhiều bất ngờ. Sản phẩm gồm 12 vật phẩm:</p>\r\n<p dir=\"ltr\">_3 minifigures</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng nhỏ 10 cm</p>\r\n<p dir=\"ltr\">_1 th&uacute; b&ocirc;ng lớn 30 cm</p>\r\n<p dir=\"ltr\">_3 thẻ game</p>\r\n<p dir=\"ltr\">_2 code game DLC (1 code premium + 1 code mythical)</p>\r\n<p dir=\"ltr\">_1 tấm poster</p>\r\n<p dir=\"ltr\">_Đặc biệt: nhấn n&uacute;t để mắt rồng ph&aacute;t s&aacute;ng - tr&aacute;i rồng c&oacute; thể t&aacute;i sử dụng như một &ldquo;heo đất&rdquo; để bỏ tiền v&agrave; xu v&agrave;o.</p>\r\n<p dir=\"ltr\">Tr&aacute;i Dragon (hay c&ograve;n gọi l&agrave;&nbsp;Tr&aacute;i Rồng) l&agrave; một trong những&nbsp;tr&aacute;i hệ Thần Thoại (Mythical) đắt nhất v&agrave; mạnh nhất&nbsp;trong&nbsp;Blox Fruits.</p>\r\n<p dir=\"ltr\">Blox Fruits l&agrave; một game Roblox lấy cảm hứng từ One Piece, nơi người chơi thu thập Tr&aacute;i &Aacute;c Quỷ (Blox Fruits) để c&oacute; sức mạnh đặc biệt. Game c&oacute; lối chơi nhập vai, chiến đấu với boss, kh&aacute;m ph&aacute; thế giới rộng lớn, c&agrave;y level v&agrave; PvP. Đ&acirc;y l&agrave; một trong những game hot nhất tr&ecirc;n Roblox!</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">BLOX FRUITS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">HB3301</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">6 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">BLOX FRUITS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Mỹ</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Unisex</div>\r\n</div>', 'img/product_images/1747144917HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747144917HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:22:34', '2025-06-22 02:22:34', 1500000),
(49, 29, 0, 0, 13, 'Đồ Chơi Máy Quay Bóng Thần Kì Của Jett SUPERWINGS EU770651', 'HR4N7520DSWDXVN8', 649000, 800000, 1000, '<h2>Đồ Chơi M&aacute;y Quay B&oacute;ng Thần K&igrave; Của Jett SUPERWINGS EU770651</h2>\r\n<p>M&aacute;y quay b&oacute;ng thần kỳ của Jett &ndash; C&ugrave;ng kh&aacute;m ph&aacute; những điều bất ngờ th&uacute; vị!</p>\r\n<p>Jett l&agrave; một nh&acirc;n vật đến từ Super Wings, bộ phim hoạt h&igrave;nh được đ&ocirc;ng đảo c&aacute;c bạn nhỏ tr&ecirc;n to&agrave;n thế giới y&ecirc;u th&iacute;ch. Với thiết kế th&ocirc;ng minh v&agrave; hiện đại, Jett mang đến một trải nghiệm đầy hấp dẫn với m&aacute;y quay b&oacute;ng thần kỳ, gi&uacute;p b&eacute; kh&aacute;m ph&aacute; những điều bất ngờ mỗi khi chơi. Sản phẩm đồ chơi gi&uacute;p c&aacute;c b&eacute; tập c&aacute;c vận động cầm nắm cũng như ph&acirc;n biệt m&agrave;u sắc th&ocirc;ng qua việc chơi v&agrave; tương t&aacute;c với bạn Jett.&nbsp;</p>\r\n<p>Chỉ cần lắc tay Jett, b&eacute; sẽ nhận được những phần thưởng th&uacute; vị ẩn chứa b&ecirc;n trong. Bộ sản phẩm bao gồm 6 quả b&oacute;ng may mắn v&agrave; c&aacute;c m&ocirc; h&igrave;nh mini, gi&uacute;p b&eacute; sưu tập v&agrave; s&aacute;ng tạo n&ecirc;n nhiều c&acirc;u chuyện vui nhộn c&ugrave;ng Jett. Đặc biệt, b&eacute; c&ograve;n c&oacute; thể tự tay trang tr&iacute; Jett theo &yacute; th&iacute;ch với c&aacute;c h&igrave;nh d&aacute;n m&agrave;u sắc đi k&egrave;m, thỏa sức s&aacute;ng tạo v&agrave; l&agrave;m cho Jett trở n&ecirc;n độc đ&aacute;o hơn bao giờ hết!</p>\r\n<p>Sản phẩm được l&agrave;m từ nhựa cao cấp, kh&ocirc;ng chứa chất độc hại, an to&agrave;n cho trẻ nhỏ. C&aacute;c g&oacute;c bo tr&ograve;n, kh&ocirc;ng c&oacute; cạnh sắc, đảm bảo an to&agrave;n khi chơi. Ph&ugrave; hợp với trẻ từ 3 tuổi trở l&ecirc;n.</p>\r\n<p>Để giữ sản phẩm bền đẹp, n&ecirc;n tr&aacute;nh va đập mạnh, vệ sinh bằng khăn mềm v&agrave; tr&aacute;nh h&oacute;a chất tẩy rửa mạnh. Bảo quản nơi kh&ocirc; r&aacute;o, tho&aacute;ng m&aacute;t.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">SUPERWINGS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">EU770651</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">SUPERWINGS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Preschool</div>\r\n</div>', 'img/product_images/1747145076HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747145076HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:23:38', '2025-06-22 02:23:38', 500000),
(50, 29, 0, 0, 13, 'Đồ Chơi Máy Quay Bóng Thần Kì Của Jett SUPERWINGS EU770651', 'HR4N7520DSWDXVN8', 649000, 800000, 1000, '<h2>Đồ Chơi M&aacute;y Quay B&oacute;ng Thần K&igrave; Của Jett SUPERWINGS EU770651</h2>\r\n<p>M&aacute;y quay b&oacute;ng thần kỳ của Jett &ndash; C&ugrave;ng kh&aacute;m ph&aacute; những điều bất ngờ th&uacute; vị!</p>\r\n<p>Jett l&agrave; một nh&acirc;n vật đến từ Super Wings, bộ phim hoạt h&igrave;nh được đ&ocirc;ng đảo c&aacute;c bạn nhỏ tr&ecirc;n to&agrave;n thế giới y&ecirc;u th&iacute;ch. Với thiết kế th&ocirc;ng minh v&agrave; hiện đại, Jett mang đến một trải nghiệm đầy hấp dẫn với m&aacute;y quay b&oacute;ng thần kỳ, gi&uacute;p b&eacute; kh&aacute;m ph&aacute; những điều bất ngờ mỗi khi chơi. Sản phẩm đồ chơi gi&uacute;p c&aacute;c b&eacute; tập c&aacute;c vận động cầm nắm cũng như ph&acirc;n biệt m&agrave;u sắc th&ocirc;ng qua việc chơi v&agrave; tương t&aacute;c với bạn Jett.&nbsp;</p>\r\n<p>Chỉ cần lắc tay Jett, b&eacute; sẽ nhận được những phần thưởng th&uacute; vị ẩn chứa b&ecirc;n trong. Bộ sản phẩm bao gồm 6 quả b&oacute;ng may mắn v&agrave; c&aacute;c m&ocirc; h&igrave;nh mini, gi&uacute;p b&eacute; sưu tập v&agrave; s&aacute;ng tạo n&ecirc;n nhiều c&acirc;u chuyện vui nhộn c&ugrave;ng Jett. Đặc biệt, b&eacute; c&ograve;n c&oacute; thể tự tay trang tr&iacute; Jett theo &yacute; th&iacute;ch với c&aacute;c h&igrave;nh d&aacute;n m&agrave;u sắc đi k&egrave;m, thỏa sức s&aacute;ng tạo v&agrave; l&agrave;m cho Jett trở n&ecirc;n độc đ&aacute;o hơn bao giờ hết!</p>\r\n<p>Sản phẩm được l&agrave;m từ nhựa cao cấp, kh&ocirc;ng chứa chất độc hại, an to&agrave;n cho trẻ nhỏ. C&aacute;c g&oacute;c bo tr&ograve;n, kh&ocirc;ng c&oacute; cạnh sắc, đảm bảo an to&agrave;n khi chơi. Ph&ugrave; hợp với trẻ từ 3 tuổi trở l&ecirc;n.</p>\r\n<p>Để giữ sản phẩm bền đẹp, n&ecirc;n tr&aacute;nh va đập mạnh, vệ sinh bằng khăn mềm v&agrave; tr&aacute;nh h&oacute;a chất tẩy rửa mạnh. Bảo quản nơi kh&ocirc; r&aacute;o, tho&aacute;ng m&aacute;t.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">SUPERWINGS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">EU770651</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">SUPERWINGS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Preschool</div>\r\n</div>', 'img/product_images/1747145076HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747145076HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:23:39', '2025-06-22 02:23:39', 500000),
(51, 29, 0, 0, 13, 'Đồ Chơi Máy Quay Bóng Thần Kì Của Jett SUPERWINGS EU770651', 'HR4N7520DSWDXVN8', 649000, 800000, 1000, '<h2>Đồ Chơi M&aacute;y Quay B&oacute;ng Thần K&igrave; Của Jett SUPERWINGS EU770651</h2>\r\n<p>M&aacute;y quay b&oacute;ng thần kỳ của Jett &ndash; C&ugrave;ng kh&aacute;m ph&aacute; những điều bất ngờ th&uacute; vị!</p>\r\n<p>Jett l&agrave; một nh&acirc;n vật đến từ Super Wings, bộ phim hoạt h&igrave;nh được đ&ocirc;ng đảo c&aacute;c bạn nhỏ tr&ecirc;n to&agrave;n thế giới y&ecirc;u th&iacute;ch. Với thiết kế th&ocirc;ng minh v&agrave; hiện đại, Jett mang đến một trải nghiệm đầy hấp dẫn với m&aacute;y quay b&oacute;ng thần kỳ, gi&uacute;p b&eacute; kh&aacute;m ph&aacute; những điều bất ngờ mỗi khi chơi. Sản phẩm đồ chơi gi&uacute;p c&aacute;c b&eacute; tập c&aacute;c vận động cầm nắm cũng như ph&acirc;n biệt m&agrave;u sắc th&ocirc;ng qua việc chơi v&agrave; tương t&aacute;c với bạn Jett.&nbsp;</p>\r\n<p>Chỉ cần lắc tay Jett, b&eacute; sẽ nhận được những phần thưởng th&uacute; vị ẩn chứa b&ecirc;n trong. Bộ sản phẩm bao gồm 6 quả b&oacute;ng may mắn v&agrave; c&aacute;c m&ocirc; h&igrave;nh mini, gi&uacute;p b&eacute; sưu tập v&agrave; s&aacute;ng tạo n&ecirc;n nhiều c&acirc;u chuyện vui nhộn c&ugrave;ng Jett. Đặc biệt, b&eacute; c&ograve;n c&oacute; thể tự tay trang tr&iacute; Jett theo &yacute; th&iacute;ch với c&aacute;c h&igrave;nh d&aacute;n m&agrave;u sắc đi k&egrave;m, thỏa sức s&aacute;ng tạo v&agrave; l&agrave;m cho Jett trở n&ecirc;n độc đ&aacute;o hơn bao giờ hết!</p>\r\n<p>Sản phẩm được l&agrave;m từ nhựa cao cấp, kh&ocirc;ng chứa chất độc hại, an to&agrave;n cho trẻ nhỏ. C&aacute;c g&oacute;c bo tr&ograve;n, kh&ocirc;ng c&oacute; cạnh sắc, đảm bảo an to&agrave;n khi chơi. Ph&ugrave; hợp với trẻ từ 3 tuổi trở l&ecirc;n.</p>\r\n<p>Để giữ sản phẩm bền đẹp, n&ecirc;n tr&aacute;nh va đập mạnh, vệ sinh bằng khăn mềm v&agrave; tr&aacute;nh h&oacute;a chất tẩy rửa mạnh. Bảo quản nơi kh&ocirc; r&aacute;o, tho&aacute;ng m&aacute;t.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">SUPERWINGS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">EU770651</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">SUPERWINGS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Preschool</div>\r\n</div>', 'img/product_images/1747145076HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747145076HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:23:41', '2025-06-22 02:23:41', 500000),
(52, 29, 0, 0, 13, 'Đồ Chơi Máy Quay Bóng Thần Kì Của Jett SUPERWINGS EU770651', 'HR4N7520DSWDXVN8', 649000, 800000, 1000, '<h2>Đồ Chơi M&aacute;y Quay B&oacute;ng Thần K&igrave; Của Jett SUPERWINGS EU770651</h2>\r\n<p>M&aacute;y quay b&oacute;ng thần kỳ của Jett &ndash; C&ugrave;ng kh&aacute;m ph&aacute; những điều bất ngờ th&uacute; vị!</p>\r\n<p>Jett l&agrave; một nh&acirc;n vật đến từ Super Wings, bộ phim hoạt h&igrave;nh được đ&ocirc;ng đảo c&aacute;c bạn nhỏ tr&ecirc;n to&agrave;n thế giới y&ecirc;u th&iacute;ch. Với thiết kế th&ocirc;ng minh v&agrave; hiện đại, Jett mang đến một trải nghiệm đầy hấp dẫn với m&aacute;y quay b&oacute;ng thần kỳ, gi&uacute;p b&eacute; kh&aacute;m ph&aacute; những điều bất ngờ mỗi khi chơi. Sản phẩm đồ chơi gi&uacute;p c&aacute;c b&eacute; tập c&aacute;c vận động cầm nắm cũng như ph&acirc;n biệt m&agrave;u sắc th&ocirc;ng qua việc chơi v&agrave; tương t&aacute;c với bạn Jett.&nbsp;</p>\r\n<p>Chỉ cần lắc tay Jett, b&eacute; sẽ nhận được những phần thưởng th&uacute; vị ẩn chứa b&ecirc;n trong. Bộ sản phẩm bao gồm 6 quả b&oacute;ng may mắn v&agrave; c&aacute;c m&ocirc; h&igrave;nh mini, gi&uacute;p b&eacute; sưu tập v&agrave; s&aacute;ng tạo n&ecirc;n nhiều c&acirc;u chuyện vui nhộn c&ugrave;ng Jett. Đặc biệt, b&eacute; c&ograve;n c&oacute; thể tự tay trang tr&iacute; Jett theo &yacute; th&iacute;ch với c&aacute;c h&igrave;nh d&aacute;n m&agrave;u sắc đi k&egrave;m, thỏa sức s&aacute;ng tạo v&agrave; l&agrave;m cho Jett trở n&ecirc;n độc đ&aacute;o hơn bao giờ hết!</p>\r\n<p>Sản phẩm được l&agrave;m từ nhựa cao cấp, kh&ocirc;ng chứa chất độc hại, an to&agrave;n cho trẻ nhỏ. C&aacute;c g&oacute;c bo tr&ograve;n, kh&ocirc;ng c&oacute; cạnh sắc, đảm bảo an to&agrave;n khi chơi. Ph&ugrave; hợp với trẻ từ 3 tuổi trở l&ecirc;n.</p>\r\n<p>Để giữ sản phẩm bền đẹp, n&ecirc;n tr&aacute;nh va đập mạnh, vệ sinh bằng khăn mềm v&agrave; tr&aacute;nh h&oacute;a chất tẩy rửa mạnh. Bảo quản nơi kh&ocirc; r&aacute;o, tho&aacute;ng m&aacute;t.</p>', '<div class=\"item\">\r\n<div class=\"title\">Chủ đề</div>\r\n<div class=\"content\">SUPERWINGS PLAYSET</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">M&atilde; VT</div>\r\n<div class=\"content\">EU770651</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Tuổi</div>\r\n<div class=\"content\">3 tuổi trở l&ecirc;n</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Thương hiệu</div>\r\n<div class=\"content\">SUPERWINGS</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Xuất xứ thương hiệu</div>\r\n<div class=\"content\">Trung Quốc</div>\r\n</div>\r\n<div class=\"item\">\r\n<div class=\"title\">Giới t&iacute;nh</div>\r\n<div class=\"content\">Preschool</div>\r\n</div>', 'img/product_images/1747145076HR4N7520DSWDXVN.jpg', '[\"img\\/product_images\\/1747145076HR4N7520DSWDXVN1.jpg\"]', '2025-06-22 02:23:42', '2025-06-22 02:23:42', 500000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_reviews`
--

INSERT INTO `product_reviews` (`id`, `product_id`, `user_id`, `comment`, `created_at`, `updated_at`) VALUES
(11, 27, 7, 'hay', '2025-05-13 05:34:08', '2025-05-13 05:34:08'),
(12, 32, 8, 'sản phẩm tốt', '2025-05-13 08:10:55', '2025-05-13 08:10:55'),
(13, 29, 8, 'tốt', '2025-05-13 08:12:16', '2025-05-13 08:12:16'),
(14, 32, 8, 'hay vc', '2025-05-13 10:09:34', '2025-05-13 10:09:34'),
(16, 32, 12, 'sản phẩm này chán quá', '2025-05-14 08:49:34', '2025-05-14 08:49:34'),
(17, 32, 13, 'hay', '2025-05-15 02:34:54', '2025-05-15 02:34:54'),
(18, 32, 14, 'hay quá', '2025-05-16 00:10:43', '2025-05-16 00:10:43');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `types`
--

CREATE TABLE `types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `types`
--

INSERT INTO `types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(0, 'Chưa phân loại', '2024-05-07 05:42:23', '2024-05-07 05:42:35'),
(21, 'Dưới 1 tuổi (sơ sinh)', '2025-05-22 08:25:18', '2025-05-22 08:25:18'),
(22, '1–3 tuổi (mầm non)', '2025-05-22 08:25:27', '2025-05-22 08:25:27'),
(23, '4–6 tuổi (mẫu giáo)', '2025-05-22 08:25:35', '2025-05-22 08:25:35'),
(24, '7–10 tuổi (thiếu nhi)', '2025-05-22 08:25:46', '2025-05-22 08:25:46'),
(25, 'Trên 10 tuổi (thiếu niên)', '2025-05-22 08:25:54', '2025-05-22 08:25:54');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone_number` varchar(14) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `phone_number`, `address`) VALUES
(3, 'test', 'test@test.com', NULL, '$2y$12$xOSTgkZHQe6vMuL5ywbZWO2.O6yH4z7We8zC/Y3Jk.8/8.7LjqLxG', NULL, '2024-06-03 18:08:55', '2024-06-03 18:08:55', NULL, NULL),
(4, 'Cơ', 'trongco@gmail.com', NULL, '$2y$12$tca7N1o7M43zDK5EzABAv.ezLlbFpn5iHEOwVqgKJQmZoMLZ6ScKy', NULL, '2024-06-11 03:17:22', '2024-06-11 03:17:22', '0913047388', NULL),
(6, 'kiên', 'damtrungkien229@gmail.com', NULL, '$2y$12$u8xgIid1ABUpZbUQL4p4juamHBEevBGTOhF/kUVS6dmqtYorumqfy', NULL, '2025-05-10 07:38:51', '2025-05-10 07:38:51', '37695259', 'Mai dịch cầu giấy hà nội'),
(7, 'kienuser', 'kienuser@gmail.com', NULL, '$2y$12$lMsjvvcpDE6nfuM/pZ3fVe//svjo4PjJhtlwirHbHkdGS/z52ckHq', NULL, '2025-05-13 05:33:49', '2025-05-13 05:33:49', '37695259', 'Mai dịch cầu giấy hà nội'),
(8, 'tạ đức chung', 'taducchung24@gmail.com', NULL, '$2y$12$3CT4j4H47S1Ul3jpfH7OEu99gEl78iF8Fw3IIx5i4zb2ZiI6FI3NK', 'ngrRfum542dhIBI2mmqWRAlWdoGY2QgUi62tQg9LuGJNv9jqcDb3C4L1D9Eq', '2025-05-13 07:57:01', '2025-06-22 01:14:28', '37695259', 'Nam từ liêm - Hà Nội'),
(9, 'xinchao', 'xinchao123@gmail.com', NULL, '$2y$12$D6dIlVyW/UQ3s4Qq7ikb3Of6XdDbqkkB.S3DbaDQO2nMsbAR70AoO', NULL, '2025-05-13 10:25:22', '2025-05-13 10:25:39', '37695259', 'Hai Bà Trưng'),
(10, 'kienuser', 'kienuser1@gmail.com', NULL, '$2y$12$MOU3oeX.ov9hNJUycdpnEuFtARWN2OFcJskbZcyxUkv.ydArd4KsK', NULL, '2025-05-13 18:34:47', '2025-05-13 18:34:47', '37695259', 'Hà nội'),
(11, 'haha', 'eel75513@nezid.com', NULL, '$2y$12$YNiLmg9XtvbWBQUhLikugugJpS2eUbkDW8zpekuhBSgcpT2VxJbfe', NULL, '2025-05-13 23:01:14', '2025-05-13 23:01:14', '37695259', 'haha'),
(12, 'Hoàng Văn Lĩnh', 'hoangvanlinh@gmail.com', NULL, '$2y$12$9moCez1IqWw.yw2IdwJMdujETJ8ltLwqzSl58EM8yZw0IZmpg15ru', NULL, '2025-05-14 08:25:54', '2025-05-14 08:25:54', '37695111', 'Sài Gòn'),
(13, 'son', 'son@gmail.com', NULL, '$2y$12$oTTqkQln2uft7na6BRT/QemKdZxFe80YZn/hUxmvpp4Cq/2XDch.y', NULL, '2025-05-15 02:34:29', '2025-05-15 02:34:29', '37695259', 'Mai dịch cầu giấy hà nội'),
(14, 'kien', 'kien1@gmail.com', NULL, '$2y$12$whKhx.bEeoZHtFRcCNc3M.4niEFYc.G7G.nhQsFwIbLsIyYazztB2', NULL, '2025-05-16 00:08:11', '2025-05-16 00:08:45', '37695259', 'Mai dịch cầu giấy hà nội'),
(15, 'botenkien', 'botenkien@gmail.com', NULL, '$2y$12$L4Nn7FP22HnLwoLeFxP.1.2KvNO1Pe10ugvNiD07avDZVxoVwWdo6', NULL, '2025-05-22 08:38:24', '2025-05-22 08:38:24', '37695259', 'Mai dịch cầu giấy hà nội'),
(16, 'Nothing', 'Nothing123@gmial.com', NULL, '$2y$12$Er5rK9IrWqtZ/iqICthI7ehsXzoDUV./63UpJUy4J78/9lLBHLtKG', NULL, '2025-05-29 06:32:39', '2025-05-29 06:32:39', '37695259', 'Hà Nội'),
(17, 'Anh', 'anh123@gmail.com', NULL, '$2y$12$Z.9qv/IWVFnzsEjtQdMu0epJ5ZbeU1bmGwP14ZL.ODiBWhC/adh6m', NULL, '2025-05-29 07:00:13', '2025-05-29 07:00:13', '037695299', 'Sài gòn'),
(18, 'dam', 'honhi6150@gmail.com', NULL, '$2y$12$6XnyIAoiiVtCpox6sss7zeN6byeGyIOLAskHbxExgA.dKumx0HcO.', '744VoT7wCJUBkxJbGWyBVPqS58CkIQSF676vD1J9NQXXXcilRBFUvO58RgmE', '2025-05-29 07:35:58', '2025-05-29 07:40:41', '37695259', 'Đà Nẵng'),
(19, 'xuanxuan', 'xuanxuan@gmail.com', NULL, '$2y$12$JmvvRGevUPC8LQCJiZvvhu0pW99ZrKbRZZ/mbvTKQfqqbS5BQZrDm', NULL, '2025-05-29 23:45:41', '2025-05-29 23:45:41', '123456789', 'Hà Nội');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Chỉ mục cho bảng `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `articles_author_id_foreign` (`author_id`);

--
-- Chỉ mục cho bảng `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Chỉ mục cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`);

--
-- Chỉ mục cho bảng `catalogs`
--
ALTER TABLE `catalogs`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Chỉ mục cho bảng `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `footer`
--
ALTER TABLE `footer`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`);

--
-- Chỉ mục cho bảng `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Chỉ mục cho bảng `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Chỉ mục cho bảng `policies`
--
ALTER TABLE `policies`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_feature_id_foreign` (`feature_id`),
  ADD KEY `products_type_id_foreign` (`type_id`),
  ADD KEY `products_catalog_id_foreign` (`catalog_id`);

--
-- Chỉ mục cho bảng `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_reviews_product_id_foreign` (`product_id`),
  ADD KEY `product_reviews_user_id_foreign` (`user_id`);

--
-- Chỉ mục cho bảng `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `articles`
--
ALTER TABLE `articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT cho bảng `catalogs`
--
ALTER TABLE `catalogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT cho bảng `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `features`
--
ALTER TABLE `features`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT cho bảng `footer`
--
ALTER TABLE `footer`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `images`
--
ALTER TABLE `images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT cho bảng `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `policies`
--
ALTER TABLE `policies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT cho bảng `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `types`
--
ALTER TABLE `types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Ràng buộc đối với các bảng kết xuất
--

--
-- Ràng buộc cho bảng `articles`
--
ALTER TABLE `articles`
  ADD CONSTRAINT `articles_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `admins` (`id`);

--
-- Ràng buộc cho bảng `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ràng buộc cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `products_catalog_id_foreign` FOREIGN KEY (`catalog_id`) REFERENCES `catalogs` (`id`),
  ADD CONSTRAINT `products_feature_id_foreign` FOREIGN KEY (`feature_id`) REFERENCES `features` (`id`),
  ADD CONSTRAINT `products_type_id_foreign` FOREIGN KEY (`type_id`) REFERENCES `types` (`id`);

--
-- Ràng buộc cho bảng `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD CONSTRAINT `product_reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
