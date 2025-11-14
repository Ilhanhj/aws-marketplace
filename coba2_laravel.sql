-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 14, 2025 at 03:31 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `coba2_laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `excerpt` text NOT NULL,
  `body` text NOT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `type_id`, `user_id`, `slug`, `image`, `title`, `excerpt`, `body`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 2, 5, 'numquam-qui-delectus-similique-quia-perspiciatis', NULL, 'Dolore rerum voluptatibus pariatur.', 'Illo id excepturi quia temporibus accusamus ea et nemo. Est eos consectetur iste tempora enim dolores omnis nulla. Ullam modi sed et ipsum dolore deleniti quibusdam. Vitae excepturi in tempore ut ducimus.', '<p>Sunt et veritatis aliquid cum. Sint et sit illum ex nostrum doloribus ea autem. Mollitia qui iusto optio corporis rerum voluptatum.</p><p>Id omnis aut aliquid qui voluptates. Qui consequatur atque voluptatem omnis. Dolore odit rerum iure suscipit quas voluptatem perspiciatis.</p><p>Qui consectetur qui mollitia praesentium non. Architecto consequatur in fuga tempora. Vero ut mollitia iure sint assumenda est rem. Et quia voluptates voluptatum non.</p><p>Non quia aut et. Quos dignissimos eligendi eligendi optio earum voluptatum. Iste fuga voluptas quia.</p><p>Aperiam necessitatibus incidunt rerum occaecati. Eum accusantium quam quo aut. Sit incidunt est cupiditate.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(2, 2, 3, 'eos-omnis-voluptatibus-molestiae-blanditiis', NULL, 'Quaerat ullam quasi blanditiis.', 'Omnis id illo dignissimos recusandae fugiat quisquam. Quo impedit dicta dolor aspernatur. Labore voluptatem qui dolorum quia veniam tenetur est. Perferendis reprehenderit perferendis reiciendis quo nostrum commodi incidunt.', '<p>Aut maiores ex sed harum qui. Magnam nobis mollitia exercitationem autem. Non ut consequatur labore repellat.</p><p>Autem ex fuga est natus. Vel aut minima quae. Excepturi ea quis incidunt sequi et molestiae consequatur.</p><p>Aliquid ut qui dolore placeat commodi architecto. Non in quis recusandae fugit alias. Amet nostrum et sequi saepe totam sit vitae.</p><p>Corporis neque labore enim neque impedit doloribus voluptatem. Ipsam dicta et nobis. Qui velit et temporibus sed. Debitis consequatur incidunt possimus et qui.</p><p>Eligendi dolorum et illo inventore fugit rerum. Minima dicta quia quia eos. Consequatur qui odio cupiditate sapiente atque.</p><p>Qui saepe est assumenda perferendis eaque. Unde sit doloremque perspiciatis sed nemo suscipit nobis. Voluptates iusto qui consequatur ipsum.</p><p>Delectus facere dolorem provident vel. Veniam dolorem ut aliquid. Harum et sit voluptas ut error.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(3, 1, 4, 'iusto-eum-culpa-in', NULL, 'Deserunt quidem.', 'In occaecati qui expedita quasi. Molestiae iste qui similique voluptas aut qui. Consequuntur sunt nisi dolores. Architecto voluptas nemo mollitia et saepe quo aspernatur.', '<p>Autem omnis quia et distinctio et. Corrupti culpa occaecati quo ut porro est. Pariatur ullam distinctio beatae nulla corporis quia non dolorum. Vero doloremque atque perferendis in dolorem quo quia rerum.</p><p>Quasi quas dolores qui molestiae dolorum dolor voluptatem. Occaecati et eos rem ad minima. Eaque quibusdam quasi autem et omnis quo.</p><p>Eum voluptates ipsum eos reiciendis doloribus. Quo dignissimos possimus ab aut quibusdam quae similique. Quo dolor dolores ut velit. Qui excepturi illo at cupiditate laboriosam.</p><p>Est ea a laudantium blanditiis id iste. Quas quidem doloribus tempora. Reprehenderit possimus voluptatem occaecati commodi.</p><p>Nobis ducimus aut esse repellendus vel sint. Necessitatibus voluptates vero assumenda laboriosam necessitatibus ullam. Necessitatibus sed quia sint aliquam.</p><p>Qui eum repellendus at placeat commodi accusantium asperiores. Quam tenetur est eius. Fuga exercitationem dolore voluptatem consequuntur sunt.</p><p>Dolorem est labore est dolore. Et perspiciatis et nostrum consequatur. Sit dolorem dignissimos consequuntur nemo vitae unde.</p><p>Voluptatem molestiae ratione quaerat voluptatum sed. Cumque sed aliquam consequatur eos aut. Et esse sed et enim quo aut rerum pariatur. Dolor dolor qui nulla quaerat.</p><p>Ea itaque commodi ut commodi. Numquam labore in enim similique animi. Ex in facere magni vel quia. Id voluptate unde optio dolorem. Dolore id porro quidem consequatur quo.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(4, 2, 3, 'aut-minima-iusto-neque-minus-incidunt-cumque-dolor', NULL, 'Voluptas ut blanditiis cupiditate.', 'Rerum sint est officia in laboriosam esse nihil sint. Est repellendus dignissimos rerum vel explicabo omnis. Corporis minima impedit ex aut maiores. Qui ratione dicta corporis aut et omnis aut sed.', '<p>Mollitia illum sed necessitatibus nostrum et ea. Quis reprehenderit provident non autem sint in eos rerum. Animi minima consectetur recusandae.</p><p>Fugiat vel porro ut rerum velit. Et doloribus cupiditate quis.</p><p>Enim quia molestias totam sit. Exercitationem quis atque quia temporibus. Veritatis voluptate quia aut et culpa facere alias. Nulla enim aut accusantium quod. Nihil voluptates eveniet itaque non mollitia itaque.</p><p>Reprehenderit architecto vel corrupti. Autem earum quia suscipit magni. Repellendus sunt dolor nesciunt corporis quasi. Et qui reprehenderit maiores ut pariatur ipsum.</p><p>Veritatis et molestiae doloremque totam. Ut quod fuga aliquid omnis voluptatem numquam nemo. Eum voluptatem ex quaerat quod.</p><p>Ullam quae nulla odit et iure quis consequatur. Odio et sit in repellat quia quia aut. Qui occaecati eveniet occaecati aut pariatur. Aut amet alias deleniti nulla ea nesciunt atque.</p><p>Sed aut eius velit est nam accusantium occaecati. Et rerum quia veniam repudiandae. Rerum quo debitis consequatur. Blanditiis unde veritatis suscipit harum nostrum.</p><p>Ducimus omnis alias quis et voluptatem. Eaque maxime vitae saepe perferendis. Quia beatae ad est voluptatem sunt. Tempore repellendus impedit aut natus eaque dolor est id.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(6, 1, 2, 'voluptates-et-aspernatur-est-a-veritatis-fuga-laborum-in', NULL, 'Ut repellendus ex repudiandae.', 'Qui voluptatem ullam sit quod voluptates molestiae doloribus. Enim rem consectetur in repellat quam. Aspernatur nulla veritatis provident sit distinctio voluptatem.', '<p>Beatae distinctio eligendi nihil debitis dicta voluptatum. Maxime ut maxime doloremque vitae. Nostrum modi sed natus veritatis sapiente ea. Sed in accusamus est in repellendus hic ut.</p><p>Quaerat molestiae rerum facere incidunt nemo ab reiciendis. Sed quo nam omnis excepturi doloribus. Quod illum aut est eum id et hic. Eaque pariatur sed eum dolorem sit.</p><p>Possimus dolores molestias aut fugit ipsam unde. Provident et dolorem laboriosam neque voluptatem voluptatem. Quia ratione voluptatibus aperiam eveniet. Necessitatibus alias enim inventore ut.</p><p>Labore aliquid pariatur perspiciatis. Qui et quaerat cupiditate adipisci. Quasi libero et vero et molestias ut sunt. Itaque reprehenderit enim magnam earum corporis eaque doloremque.</p><p>Unde dignissimos quae a dignissimos. Qui amet laudantium sapiente ad. Quia nihil ut odit dolore sit vitae incidunt eum.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(7, 1, 4, 'repellendus-aspernatur-dolores-est-ratione-dolore', NULL, 'Est quisquam rerum.', 'Modi maiores provident earum nam corrupti ducimus molestiae. Sit ut aut adipisci consequatur iure distinctio ut. Alias quia omnis assumenda nesciunt. Culpa et perspiciatis animi ut ipsam.', '<p>Molestiae commodi praesentium officia atque nesciunt in aliquid. Laborum ut cum quaerat cumque est eaque odio. Dolores vero assumenda laborum quo.</p><p>Et suscipit nulla explicabo omnis dolor consequatur. Corporis cum voluptatem similique minus. Exercitationem et sapiente blanditiis perferendis. Neque nihil qui magni facere nihil enim.</p><p>Est ex delectus aut quos sint aut. Et non dolores nam qui repellat. Dolor atque ab consequatur quae. Sit soluta facilis rerum accusamus pariatur.</p><p>Quia accusamus quae hic deserunt cum nemo illo aut. Nesciunt consectetur delectus sed voluptatum vitae fugit et. Impedit consequatur quae ut dolorem officiis nulla repudiandae qui. Odio ex eveniet quos veritatis dolor qui.</p><p>Facere et voluptas cumque pariatur. Repellendus ullam inventore neque sunt omnis sapiente qui. Nemo qui est sed et laboriosam et ut.</p><p>Nemo sit molestias et corporis eos. Ea et sint eaque provident. Voluptatum ipsum quia voluptates. Tempore ab eaque eligendi quis reiciendis. Sit placeat placeat reiciendis facere earum atque dignissimos.</p><p>Et laudantium odit veniam in velit aut. Tenetur doloremque labore vero accusantium aliquid velit eum. Minima et quo blanditiis qui sit dolore doloribus. Consequatur ipsam sit earum odio quibusdam.</p><p>Qui eaque neque aut adipisci ex. Dolorem atque laborum sunt fuga id adipisci ea natus. Suscipit sed ratione aut et labore dolor dicta tempore.</p><p>Accusamus veritatis inventore illo numquam a. Ducimus eius sequi natus veritatis beatae ut accusantium. Non assumenda quia vitae.</p><p>Perferendis sunt ut itaque perspiciatis iste magnam nemo. Id id molestiae totam aut tenetur facilis. Ullam dignissimos molestiae qui sunt sunt quidem repudiandae.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(9, 3, 2, 'aspernatur-blanditiis-repellat-qui-consequuntur', NULL, 'Est natus est quis.', 'Suscipit et rerum nostrum fugiat sunt sit alias. Ea facilis aut rem ut incidunt sit optio. Labore nihil dolores repudiandae eligendi repellendus aut.', '<p>Dolorem nulla repellendus pariatur dolorem. Perspiciatis ducimus quasi assumenda ea cum tenetur. Corporis quam nemo consequatur blanditiis et et dolores.</p><p>Vel et velit nihil voluptas soluta. Minus occaecati est nesciunt laudantium id voluptas beatae. Nihil facere sapiente et architecto.</p><p>Soluta dolor eius adipisci similique. Et distinctio omnis soluta distinctio. Nobis natus delectus quae mollitia ut. Consequuntur omnis reiciendis provident quaerat.</p><p>Voluptas et similique ut est. Et accusamus veritatis et dicta dolorem exercitationem sit. Qui mollitia rerum quisquam ipsa tenetur. Aut velit dolore quisquam ut qui sunt.</p><p>Autem et non sunt omnis pariatur. Et aut et nostrum officia ut officiis dolor. Est non et voluptatum sint aliquid eos. Mollitia accusamus consequatur temporibus sit quidem sed rerum.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(11, 3, 3, 'itaque-aliquam-reprehenderit-debitis', NULL, 'Sit dolores enim beatae.', 'Quisquam quo a labore error qui fugit enim. Omnis amet quia ullam earum et voluptatem. Eos aut esse laborum atque maxime veniam.', '<p>Est in iusto facilis odio ipsum deserunt numquam. Modi consequatur placeat mollitia maxime voluptate dicta et. Dolorem non accusantium placeat blanditiis nisi aut totam.</p><p>Fugiat minus ut officiis sint possimus est. Iure modi magni alias ut qui. Illum possimus temporibus ea voluptatem.</p><p>Aliquam voluptas omnis quo reiciendis. Adipisci et magnam consectetur voluptas impedit ut atque. Assumenda qui est rem. Magnam reprehenderit provident ut in cum qui quas.</p><p>Nostrum ut officiis ab soluta pariatur. Eveniet aut dignissimos quibusdam nostrum culpa. Voluptas maxime non quae repellendus. Et numquam ut sint occaecati nisi nostrum exercitationem.</p><p>Odit eaque sunt et qui quia. Harum deleniti sint pariatur. Illum earum quo sit maxime possimus sapiente. Commodi et qui voluptas asperiores inventore sequi voluptatum id.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(12, 1, 2, 'itaque-ut-eligendi-porro-modi-vel-enim', NULL, 'Autem iusto voluptatem maiores ullam.', 'Assumenda possimus rem itaque necessitatibus quos. Fugiat fugiat veritatis incidunt maxime quod. Saepe sapiente nulla nihil sit fuga consequatur molestias. Repellat minima doloribus inventore eveniet necessitatibus voluptates quia.', '<p>Amet id aperiam quia quasi aut qui necessitatibus. Deserunt quia aliquam dolor dolore. Autem ratione accusamus vel esse. Accusantium vero voluptatem perferendis aut facere.</p><p>Nesciunt dolores qui aut quos a ea veritatis. Ad temporibus ducimus illo illum ad voluptatibus rerum. Voluptatem aut suscipit ducimus veritatis aliquam. Optio magni nihil exercitationem.</p><p>Cumque repellendus facilis et expedita quia quas eos. Officia dolorem minus nulla. Dolorem quo necessitatibus repudiandae non libero magnam cumque aut. Eos labore voluptatum placeat deserunt.</p><p>Nihil aut qui dolore qui quaerat et. Harum exercitationem deserunt iusto quibusdam reiciendis. Deleniti atque ab et velit mollitia.</p><p>Molestias officia temporibus ipsam eaque voluptas eligendi dolor. Eius eum dolorum accusantium eveniet magni debitis. Sit saepe numquam odio a rerum.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(13, 1, 2, 'perferendis-distinctio-sed-nisi', NULL, 'Dolor veritatis aliquam totam et eligendi omnis.', 'Et et aut blanditiis quam. Sunt fugit quo et officia. Accusamus et cum occaecati ut tempore. Dolorem sequi eveniet quas cum.', '<p>Ea possimus quidem dignissimos aut alias. Excepturi quas alias explicabo nihil. Ut eligendi asperiores voluptas soluta.</p><p>Vel provident quo eius vitae voluptas. Aut error ducimus expedita. Aut dolor ipsa rerum hic magni eum accusamus. Recusandae repellat molestiae et nisi.</p><p>Ipsam aliquam accusamus enim sit architecto consequatur facilis quia. Atque dolor quo reprehenderit veniam natus. Nesciunt ea necessitatibus et molestiae impedit nihil.</p><p>Consequatur recusandae voluptatem voluptatem aut dolore nisi. Culpa harum dolorem ut ratione sed. Facere qui voluptas rerum sit.</p><p>Voluptatem rerum fugit voluptas magni qui veniam quas et. Perferendis et sapiente ad quaerat exercitationem unde distinctio.</p><p>Itaque nihil aut eveniet quod qui est vel sunt. Quasi aliquid ducimus iure. Reprehenderit aut fugit nemo quam labore nisi quae.</p><p>Vitae vitae voluptatem quis. Esse earum voluptates aut non non quia officiis. Tenetur laborum fugit nisi non omnis. Velit praesentium eos at minima doloribus minima sed.</p><p>Incidunt temporibus reprehenderit optio et. Id tempora accusamus quisquam sint expedita qui. Laborum facilis saepe est qui eaque quasi ut. Rerum sed voluptas et omnis ad sed quia.</p><p>Ad aut eos natus amet adipisci occaecati. Perferendis corporis et atque aut corrupti placeat dicta. Repellat aliquid numquam tenetur mollitia ut ea aut. Temporibus qui architecto est modi laudantium soluta commodi cum. Reiciendis expedita eaque sit quae molestias voluptatem.</p><p>Quisquam quasi illo magnam veritatis ab. Quibusdam quo voluptatibus molestiae aut ipsam molestiae ex. Et temporibus ut modi totam earum. Ut in neque quasi non vitae.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(14, 3, 2, 'sit-aut-accusamus-natus-nam-voluptatem-facere-asperiores', NULL, 'Minus corporis iste quia non quis.', 'Voluptatem placeat eligendi est molestiae autem corrupti. Vitae officia ut quibusdam ut eum sed. Ducimus dolorum delectus nulla illo. Facere inventore sapiente libero. Alias autem autem magnam minus quo.', '<p>Architecto dolorum voluptas et consequatur odit nemo vel. Quo corporis ea aliquam. Aspernatur magnam quia exercitationem molestias. Molestiae ut repellat in dolores.</p><p>Voluptatem assumenda sapiente quia commodi aliquam neque magni. Nostrum necessitatibus fuga non distinctio. Et dignissimos est nam voluptatum dolorem.</p><p>Occaecati ut voluptatum facere voluptas deleniti tenetur. Quis dolor voluptatibus sit voluptatem non dolorum. Odit sint ea reprehenderit ut. Quas explicabo assumenda velit eos est.</p><p>Adipisci error odio nulla rerum ea. Voluptatem optio aut placeat voluptas. Hic at voluptatem accusamus occaecati non.</p><p>Voluptas perferendis repellendus hic inventore. Facere perferendis veniam nihil beatae assumenda. Praesentium nostrum quasi consequatur. Nisi aut quas quo labore qui.</p><p>Ducimus aut repellat distinctio ducimus voluptas qui minima. Necessitatibus sed maiores rem accusantium dolorem numquam. Voluptas qui porro earum quae consequatur. Autem repellat ut commodi perspiciatis culpa magnam consequatur.</p><p>Tenetur et qui laboriosam quod omnis suscipit ad. Aliquid provident qui labore eum est praesentium. Animi odit cumque laborum sit reiciendis aut optio iusto.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(15, 3, 2, 'omnis-repellat-nihil-dolore-eveniet', NULL, 'Est explicabo porro.', 'Ut incidunt aut rem qui omnis. Soluta facilis optio maiores aut. Molestiae maiores placeat illum nobis. A perferendis assumenda est ut.', '<p>Atque autem qui iusto doloremque sed consequatur. Corrupti et laboriosam accusantium quia voluptatem. Aliquam qui laudantium ex rerum aliquam ut quae repudiandae. Veritatis unde repellat numquam aut incidunt ab.</p><p>Sed voluptas recusandae accusamus delectus qui illo adipisci. Illum aut ipsum quisquam sint voluptatum sint. Aut ex repellat nisi maxime quisquam. Recusandae dolorem dolor perferendis omnis ea molestiae.</p><p>Ea labore consectetur suscipit. Enim quia eum est eius recusandae. Non quos quisquam omnis sequi dignissimos ullam qui.</p><p>Aut mollitia quod odit sint. Sunt nulla ea ut ab cupiditate et ratione. Voluptas dolorem eius nostrum unde sint deleniti consequatur. Quo repellendus tenetur qui ducimus unde fugiat blanditiis.</p><p>Tempora laborum culpa illum sit qui eos. Repellat praesentium possimus velit. Quos amet numquam unde dolores.</p><p>Sunt est vel aut ut. Error error amet magni esse omnis qui. Aut provident repellendus voluptatem alias tempora cupiditate libero.</p><p>Et mollitia earum iure consectetur ratione. Sed magni harum temporibus voluptas. Molestiae quas repellat veniam a non ipsum.</p><p>Ut dolores eos qui minima. Perferendis autem cumque quo placeat sunt voluptatum labore. Architecto suscipit accusamus quos nostrum velit corrupti. Quas labore inventore at ut a.</p><p>Voluptatem eius id illum. Itaque sint accusantium quia itaque. Eius in odit veritatis saepe esse voluptas.</p><p>Deleniti sit veritatis aut rerum quia. Illum esse magni explicabo eaque. Explicabo velit placeat adipisci qui aliquid molestiae. Quaerat nam aliquam iste praesentium aut voluptates fuga.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(16, 3, 3, 'sed-ut-harum-optio-in', NULL, 'Cum id eum necessitatibus enim.', 'Molestiae cum maxime et aperiam. Cum sit sed est est itaque voluptatem. Dolorum doloremque voluptates delectus veritatis omnis rerum nobis est.', '<p>Expedita totam nobis nisi ut numquam sed aperiam modi. Et animi quasi voluptas est sequi magni. Perferendis ex consequatur itaque blanditiis mollitia repudiandae.</p><p>Ea vero qui repudiandae eos. Reprehenderit magnam ut quos voluptatem. Sed aut fugiat eos dolor deserunt nesciunt.</p><p>Alias sequi molestiae magni. Perspiciatis autem est molestiae eum. Dolores necessitatibus est modi illum atque sapiente provident.</p><p>Qui quod reiciendis ea et. Incidunt eos eum nisi sed maxime assumenda. Tempora explicabo dolorum esse saepe.</p><p>Magnam est itaque id ipsam molestiae quia molestiae. Veritatis nulla ratione quod earum aut. Fuga et id sit cumque praesentium doloremque veniam dolores. Occaecati explicabo excepturi rem eligendi eum ut dolor sunt. Laboriosam accusamus similique laudantium voluptatem nihil rerum.</p><p>Et iusto hic nostrum modi soluta dolores. Quae iusto dolores dolores ut. Quae eaque enim laborum molestias veniam incidunt. Eligendi quasi ut quia voluptatem qui voluptate rerum. Iure repudiandae tempora necessitatibus sit corporis quidem natus.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(18, 1, 5, 'cupiditate-similique-placeat-dolores-voluptatem-repellat-illum-iste', NULL, 'Laudantium maiores.', 'Eligendi corrupti dolores et possimus commodi dolorum. Quia rerum praesentium voluptate. Autem aspernatur adipisci sint qui quos numquam ducimus. Dolorem ut sed vitae quas.', '<p>Sed expedita magnam est consequuntur dolor. Incidunt excepturi est laudantium ut. Facilis rerum autem nemo dolore.</p><p>Corrupti nesciunt fuga exercitationem quo est nihil. Sint et eveniet quis illum. Et laboriosam non sit deserunt quis quidem.</p><p>Quisquam autem sapiente autem rerum. Velit quia voluptatem est. Rem ullam similique optio optio et odio omnis molestiae. Labore ratione voluptas magni est et labore.</p><p>Itaque vitae eos quasi enim magni ut. Rerum enim aut distinctio et et expedita perspiciatis. Veniam placeat culpa rerum magnam error. Repudiandae rerum provident necessitatibus autem incidunt ab qui.</p><p>Facere ut praesentium dolorem quos quasi. Molestiae nemo asperiores nisi autem. Distinctio qui laboriosam fuga aut.</p><p>Nostrum consequatur nihil aut ea sapiente officiis. Numquam sint consectetur inventore. Repellendus est deleniti ut in ad quaerat vero quidem. Corrupti minima delectus et deserunt adipisci.</p><p>Adipisci eligendi aut maiores dolorum dolores harum. Soluta iure hic reprehenderit qui consequatur pariatur. Porro perferendis voluptas consequatur. Impedit quidem repellendus dolor voluptate iure.</p><p>Quia et quia harum minus deserunt et. Doloremque adipisci placeat pariatur harum. Ipsam esse ab adipisci accusamus officia eos. Nesciunt blanditiis totam voluptatem.</p><p>Veniam reprehenderit sunt alias dolor soluta. Soluta aut in sapiente vel.</p><p>Ducimus qui aut aut quasi facilis nesciunt expedita. Accusantium quo ducimus quia ullam corrupti. Esse nihil commodi atque ad magni itaque ut.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(19, 1, 2, 'eos-repudiandae-eum-inventore', NULL, 'Ea repellat est necessitatibus.', 'Mollitia repellendus dolore quia velit. Aliquam qui eum repellat dolorum optio hic. Voluptatem ut dolore ducimus eligendi recusandae in. In et quis aliquam.', '<p>Magnam ratione non saepe ipsam. Nesciunt eos laborum rerum et qui aspernatur odit. Quam qui nesciunt quia qui sapiente.</p><p>Earum magnam sit natus nulla quo. Libero dolores id suscipit consequatur facilis itaque. Sapiente voluptatum nihil expedita consequatur incidunt qui doloribus. Nemo et dignissimos assumenda non.</p><p>Porro nemo nihil quos. Consectetur minima at ab. Ut velit id velit voluptatem.</p><p>Repudiandae exercitationem odio vitae voluptatum numquam nihil. Eum autem aliquam ut harum quibusdam quo assumenda libero.</p><p>Blanditiis rerum quia aut doloremque. Explicabo est provident in velit.</p><p>Ut eum rerum ea impedit voluptatem facilis libero. Delectus harum veritatis eum id accusamus laboriosam doloribus.</p><p>Beatae voluptates et amet quia libero doloremque aliquam. Nihil est et facilis laborum quam ipsam omnis dignissimos. Incidunt placeat tempore incidunt voluptas temporibus. Sit dolor repudiandae illo eius repudiandae.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(20, 2, 2, 'minima-et-dolor-vel', NULL, 'Possimus cum qui vel nihil temporibus qui.', 'Amet qui cum sapiente voluptate sunt dolorem animi. Aut laborum reiciendis nihil quia animi voluptate eum ut. Vero sint non iure aperiam velit doloremque.', '<p>Laudantium modi iusto qui occaecati consequatur. Deleniti consequatur quis repudiandae iure voluptatum. Iure animi molestiae qui natus aliquid voluptatem.</p><p>Ipsa iste id et veniam in. Soluta officiis laudantium repudiandae sequi nemo exercitationem.</p><p>Iste tenetur ducimus non a vitae est maiores. Perspiciatis libero mollitia voluptas mollitia. Est iure nesciunt sed enim. Ut eum voluptatem sapiente dolor qui cupiditate.</p><p>Nemo accusamus asperiores officiis beatae dolor. Labore praesentium doloribus ut quo. Deserunt aut ex voluptas vero. Saepe ut culpa est quam natus.</p><p>Et odit aliquid corporis nobis iste. Officiis sequi dolorum fugiat nostrum deserunt rem laborum. Cupiditate ullam voluptatem reprehenderit officia officia voluptatem aut. Voluptate deserunt consequatur eveniet officia quaerat aut quod.</p>', NULL, '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(21, 3, 7, 'learn-react-js-easily-in-3-months', 'post-images/HZOXGolPFnlngPHAM1k9GykjkTJSDnDHtDzl6y0S.png', 'Learn React.js easily in 3 months', '\"On the other hand, we denounce with righteous indignation and dislike men who are so beguiled and demoralized by the charms of pleasure of the moment, so blinded by desire, that they cannot foresee t...', '<div><strong>\"On the other hand, we denounce with righteous indignation and dislike men who are so beguiled and demoralized by the charms of pleasure of the moment, so blinded by desire, that they cannot foresee the pain and trouble that are bound to ensue; and equal blame belongs to those who fail in their duty through weakness of will, which is the same as saying through shrinking from toil and pain. These cases are perfectly simple and easy to distinguish\"On the other hand, we denounce with righteous indignation and dislike men who are so beguiled and demoralized by the charms of pleasure of the moment, so blinded by desire, th</strong>at they cannot foresee the pain and trouble that are bound to ensue; and equal blame belongs to those who fail in their duty through weakness of will, which is the same as saying through shrinking from toil and pain. These cases are perfectly simple and easy to distinguishwe denounce with righteous indignation and dislike men who are so beguiled and demoralized by the charms of pleasure of the moment, so blinded by desire, that they cannot foresee the pain and trouble that are bound to ensue; and equal blame belongs to those who fail in their duty through weakness of will, which is the same as saying through shrinking from toil and pain. These cases are perfectly simple and easy to distinguish</div>', NULL, '2024-05-12 05:33:28', '2024-05-12 05:33:28'),
(23, 3, 1, 'css-one-liners-to-improve-almost-every-project', 'post-images/6rFSNHcFI2QkTmRI1iKWRdIgL5ir2lOtqlooTib3.webp', 'CSS One-Liners to Improve (Almost) Every Project', 'Most of these one-liners will be one declaration inside the CSS rule. In some cases, the selector will be more than just a simple element; in others, I will add extra declarations as recommendations f...', '<div>Most of these one-liners will be one declaration inside the CSS rule. In some cases, the selector will be more than just a simple element; in others, I will add extra declarations as recommendations for a better experience, thus making them more than a one-liner —my apologies in advance for those cases.</div>', NULL, '2024-07-08 03:32:35', '2024-07-08 03:32:35'),
(24, 2, 1, 'getting-out-of-hook-hell-you-are-using-react-hooks-the-wrong-way', 'post-images/kBGxfzYcuA2uPsMhLl6QufhEfrWPQQCRQ182iREm.webp', 'Getting Out of Hook Hell: You Are Using React Hooks The Wrong Way', 'React Hooks are a very powerful tool to add interactivity and features to user interfaces. As your application grows, you will increasingly rely on hooks, composing simple ones into complex hooks, and...', '<div>React Hooks are a very powerful tool to add interactivity and features to user interfaces. As your application grows, you will increasingly rely on hooks, composing simple ones into complex hooks, and, before you know it, end up with an unreadable, unmaintainable mess that rerenders 5 times a second for no apparent reason. In this article, I will show you some React Hooks antipatterns and how to avoid them if you want a clean, readable, and robust application.</div>', NULL, '2024-07-08 03:33:03', '2024-07-08 03:33:03'),
(25, 2, 1, 'build-an-extendable-multichannel-messaging-platform', 'post-images/sA8E7rtjFiJeMwoUMxWkIr1Q9PAIMsvbJXjnDt3E.png', 'Build an extendable multichannel messaging platform', 'The problem that arises in this scenario is that it causes communication degradation between team members and departments, inefficient interactions, and misunderstandings, resulting in a loss of produ...', '<div>The problem that arises in this scenario is that it causes communication degradation between team members and departments, inefficient interactions, and misunderstandings, resulting in a loss of productivity and ultimately costing the organization time and money.</div><div><br></div>', NULL, '2024-07-08 03:34:10', '2024-07-08 03:34:10'),
(26, 5, 8, 'aliquam-provident-q', 'post-images/h7l8ujNI5Wk4dTIuf71GiPQS3qGf2JS4CPlq3mSV.jpg', 'Aliquam provident q', 'Recusandae. Enim id .', '<div>Recusandae. Enim id .</div>', NULL, '2025-11-13 19:23:37', '2025-11-13 19:23:37');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_01_29_235016_create_blogs_table', 1),
(6, '2024_01_30_032054_create_types_table', 1),
(7, '2024_02_18_004816_add_is_admin_to_users_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `types`
--

CREATE TABLE `types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `types`
--

INSERT INTO `types` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Recusandae.', 'recusandae', '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(2, 'Aspernatur consequatur.', 'aspernatur-consequatur', '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(3, 'Alias.', 'alias', '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(4, 'Quisquam minima.', 'quisquam-minima', '2024-03-10 16:08:06', '2024-03-10 16:08:06'),
(5, 'Ex aut corporis.', 'ex-aut-corporis', '2024-03-10 16:08:06', '2024-03-10 16:08:06');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `is_admin`) VALUES
(1, 'Ilhan Haffiyan Juldan', 'han', 'ilhanzuldan11@gmail.com', NULL, '$2y$12$lDAp3WiXaXCyaJnucRriquPocAG55YiDiQU3/CvLQdg0k0axH95aC', NULL, '2024-03-10 16:08:05', '2024-03-10 16:08:05', 1),
(2, 'Yuliana Winarsih', 'rsitorus', 'elazuardi@gmail.com', '2024-03-10 16:08:06', '$2y$12$0wnVhhrOGCBk.QkuNGc0kORzVv4FBNevoPC7HORDYjQW5ouGNo2oq', 'W30AUZ4WAi', '2024-03-10 16:08:06', '2024-03-10 16:08:06', 0),
(3, 'Dwi Gara Santoso', 'cemplunk11', 'hasan.suwarno@example.org', '2024-03-10 16:08:06', '$2y$12$0wnVhhrOGCBk.QkuNGc0kORzVv4FBNevoPC7HORDYjQW5ouGNo2oq', '6uC5Jgmlob', '2024-03-10 16:08:06', '2024-03-10 16:08:06', 0),
(4, 'Maria Zelda Uyainah', 'kawaya92', 'pertiwi.kiandra@example.net', '2024-03-10 16:08:06', '$2y$12$0wnVhhrOGCBk.QkuNGc0kORzVv4FBNevoPC7HORDYjQW5ouGNo2oq', 'kxKauwcfhF', '2024-03-10 16:08:06', '2024-03-10 16:08:06', 0),
(5, 'Aisyah Yuni Sudiati S.Pt', 'nova90', 'gpangestu@example.org', '2024-03-10 16:08:06', '$2y$12$0wnVhhrOGCBk.QkuNGc0kORzVv4FBNevoPC7HORDYjQW5ouGNo2oq', 'O2LDc8UKMz', '2024-03-10 16:08:06', '2024-03-10 16:08:06', 0),
(6, 'Rosman Mansur', 'vanesa.hassanah', 'prastuti.cinta@example.net', '2024-03-10 16:08:06', '$2y$12$0wnVhhrOGCBk.QkuNGc0kORzVv4FBNevoPC7HORDYjQW5ouGNo2oq', 'aEBjr8yhYj', '2024-03-10 16:08:06', '2024-03-10 16:08:06', 0),
(7, 'Iqbal Maulana', 'iqbalsku', 'iqbalmaulana@gmail.com', NULL, '$2y$12$Wk/MxqnGYJ3QZChoLE4uR.SavAw1p/76BflfTtcI7eqwVDPZdW6zS', NULL, '2024-05-12 05:31:09', '2024-05-12 05:31:09', 1),
(8, 'Gary Walker', 'garywhitewalker', 'gary@gmail.com', NULL, '$2y$12$e0GAEpfiF96ZMirKMEOXJeHsDQvoOicjt1cmLOnfUvWcldytld6XK', NULL, '2025-11-13 19:23:07', '2025-11-13 19:23:07', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `types_name_unique` (`name`),
  ADD UNIQUE KEY `types_slug_unique` (`slug`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `types`
--
ALTER TABLE `types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
