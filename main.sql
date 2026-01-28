/*
 Navicat Premium Dump SQL

 Source Server         : 桌面
 Source Server Type    : SQLite
 Source Server Version : 3045000 (3.45.0)
 Source Schema         : main

 Target Server Type    : SQLite
 Target Server Version : 3045000 (3.45.0)
 File Encoding         : 65001

 Date: 28/11/2025 15:39:18
*/

PRAGMA foreign_keys = false;

-- ----------------------------
-- Table structure for PopularVideo
-- ----------------------------
DROP TABLE IF EXISTS "PopularVideo";
CREATE TABLE "PopularVideo" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "aid" bigint NOT NULL UNIQUE, "title" varchar(500) NOT NULL, "pic" varchar(500) NOT NULL, "cid" bigint NOT NULL, "short_link_v2" varchar(200) NOT NULL, "view" bigint NOT NULL, "danmaku" integer NOT NULL, "reply" integer NOT NULL, "favorite" integer NOT NULL, "coin" integer NOT NULL, "share" integer NOT NULL, "now_rank" integer NOT NULL, "his_rank" integer NOT NULL, "like" integer NOT NULL, "dislike" integer NOT NULL, "vt" integer NOT NULL, "vv" bigint NOT NULL, "fav_g" integer NOT NULL, "like_g" integer NOT NULL, "bvid" varchar(50) NOT NULL, "tname" varchar(100) NOT NULL, "owner_name" varchar(200) NOT NULL);

-- ----------------------------
-- Records of PopularVideo
-- ----------------------------
BEGIN;
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (1, 115594045424121, '我13岁开始吸毒，吸了26年，其中有20年时间在戒毒所度过，要不是国家帮我强制戒毒，我早就死了', 'http://i0.hdslb.com/bfs/archive/33707cca00ad43cdeaee03269701f90a1b1a9afc.jpg', 34189803924, 'https://b23.tv/BV1FkUxBbEcs', 2108080, 13105, 10492, 20871, 37599, 14788, 0, 12, 75802, 0, 0, 2108080, 0, 0, 'BV1FkUxBbEcs', '出行', '摩的司机徐师傅');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (2, 115621022931514, '恶意煽情？不！它生来就是为了陪伴你！没条件不能看的电影，不然他会打乱你的生活计划', 'http://i1.hdslb.com/bfs/archive/c226256bf9d79a99b0a1ab5942a337756a497035.jpg', 34304822891, 'https://b23.tv/BV1xUSMBxESB', 652439, 216, 216, 3714, 1108, 356, 0, 0, 18959, 0, 0, 652439, 0, 0, 'BV1xUSMBxESB', '影视杂谈', '长片短解');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (3, 115619999515821, '逼观众给《疯狂动物城2》明星中配道歉？是你疯了还是我疯了？', 'http://i0.hdslb.com/bfs/archive/24ca85d9ce759c98a5736f90807d1ff83df7d78e.jpg', 34299645365, 'https://b23.tv/BV1gsUzBJEB9', 1190591, 3195, 3048, 6735, 14169, 5194, 0, 48, 70837, 0, 0, 1190591, 0, 108, 'BV1gsUzBJEB9', '影视杂谈', '三代鹿人');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (4, 115621224255987, '这个贵州五线小城，凭什么是中国“吃商”最高的城市？', 'http://i2.hdslb.com/bfs/archive/30878e36aab0af0601bd7349332411fd91467be3.jpg', 34306394173, 'https://b23.tv/BV1v8SMBBEdG', 563261, 1975, 1597, 8093, 9143, 7570, 0, 0, 29163, 0, 0, 563261, 0, 26, 'BV1v8SMBBEdG', '美食侦探', '盗月社食遇记');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (5, 115620754491719, '接家里开大车的一路平安', 'http://i0.hdslb.com/bfs/archive/8fee8affc61b75c2dcec9fe6e30c1f28393aab0a.jpg', 34303902134, 'https://b23.tv/BV1VVSuBuEcd', 843150, 805, 848, 2517, 3130, 442, 0, 0, 57039, 0, 0, 843150, 0, 223, 'BV1VVSuBuEcd', '搞笑', '七颗猩猩QKXX');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (6, 115619445867705, '欧洲无能的反抗', 'http://i1.hdslb.com/bfs/archive/ce0e9d4cf7d8797375cb1a7bcb1030e2ed93f949.jpg', 34296693370, 'https://b23.tv/BV11LU6B5Edd', 1687019, 10874, 7086, 16129, 31077, 2028, 0, 11, 115705, 0, 0, 1687019, 0, 0, 'BV11LU6B5Edd', '人文历史', '燕三嘤嘤嘤');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (7, 115621173985584, '高手的一天', 'http://i2.hdslb.com/bfs/archive/9f10aecfa1aeb8c449f8db3cd8c687160f68fd10.jpg', 34306196590, 'https://b23.tv/BV1PgSMBpEvW', 729875, 1947, 1216, 1825, 2836, 479, 0, 0, 45806, 0, 0, 729875, 0, 9, 'BV1PgSMBpEvW', '搞笑', '真子日记');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (8, 115621375252562, '《收手机是你的谎言》', 'http://i0.hdslb.com/bfs/archive/9458b9ec31591a32f08d57d14d3cde5693425e8a.jpg', 34307246899, 'https://b23.tv/BV19QSTBeEVa', 336798, 331, 282, 2000, 897, 314, 0, 0, 21620, 0, 0, 336798, 0, 0, 'BV19QSTBeEVa', '搞笑', '郑凯伦伦伦');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (9, 115619110329230, '网飞科幻神剧！3万字《怪奇物语》前四季回顾！无缝连接第五季！', 'http://i1.hdslb.com/bfs/archive/072a26a444ec4989f901cb18915ac3a18dcb6f7b.jpg', 34294663371, 'https://b23.tv/BV1d9UqBDEu3', 593792, 2700, 1267, 25608, 15672, 4104, 0, 51, 32730, 0, 0, 593792, 0, 33, 'BV1d9UqBDEu3', '影视杂谈', '迷影至下Filmlast');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (10, 115622264511408, '【大鸣王潮1566】黑海岸的规矩', 'http://i2.hdslb.com/bfs/archive/1b6bb57177282bbf38030513bfa4b5bcb85d9ace.jpg', 34313404551, 'https://b23.tv/BV1uNSgBeE43', 335189, 1727, 2292, 5838, 17000, 2590, 0, 0, 40515, 0, 0, 335189, 0, 0, 'BV1uNSgBeE43', '同人·手书', '寞桀緣才');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (11, 115618137251309, '《原神》杜林角色PV——「一封家书」', 'http://i1.hdslb.com/bfs/archive/1445cc6754b38f7e34c0390d9ff5b750cf1aa1ac.jpg', 34292304350, 'https://b23.tv/BV1dUUvBjEe9', 1553054, 11827, 10460, 32508, 48313, 15954, 0, 2, 162307, 0, 0, 1553054, 0, 2665, 'BV1dUUvBjEe9', '手机游戏', '原神');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (12, 115616090489186, '血崩的衡水模式：它从不生产学霸，它只是学霸的搬运工！', 'http://i1.hdslb.com/bfs/archive/baf746a177f425b9bd538947a3eb737db92948ff.jpg', 34283652230, 'https://b23.tv/BV12rUaBsEsH', 801480, 2185, 7121, 5683, 3172, 1924, 0, 0, 19143, 0, 0, 801480, 0, 30, 'BV12rUaBsEsH', '日常', '宋翔宇和江户川雨');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (13, 115616107337580, '地球首枚1.8纳米芯片，人类科技的双重豪赌：GAA晶体管与晶圆背部供电【英特尔18A深度解读】', 'http://i0.hdslb.com/bfs/archive/468f547e0e973816824faad3513a338ac48bba68.jpg', 34283654243, 'https://b23.tv/BV1MzUaBoE6k', 499662, 1991, 2001, 6142, 6612, 1853, 0, 0, 15733, 0, 0, 499662, 0, 24, 'BV1MzUaBoE6k', '科工机械', '谈三圈');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (14, 115615771794940, '带朋友玩大坝真是太爽啦！【三角洲动画】', 'http://i2.hdslb.com/bfs/archive/4c86c74787c57445af34782b1a6cc602fca61811.jpg', 34286209381, 'https://b23.tv/BV1N1UaBXEFt', 1545851, 2591, 3607, 51908, 42461, 7444, 0, 5, 129393, 0, 0, 1545851, 0, 9225, 'BV1N1UaBXEFt', '同人·手书', '神·潜行瞬杀');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (15, 115616845400713, '没开玩笑，腕豪骑摩托来了', 'http://i2.hdslb.com/bfs/archive/c79ca2fd74990e287f4f8f67ac616436298ec618.jpg', 34288241161, 'https://b23.tv/BV1iWUeByE5Q', 642698, 1650, 937, 1988, 1624, 1020, 0, 0, 24299, 0, 0, 642698, 0, 0, 'BV1iWUeByE5Q', '汽车生活', '争取最后的自由');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (16, 115615385782320, '史上最“伤风败俗”的作家，死于黄色小说，满屏的欲望和人性！', 'http://i0.hdslb.com/bfs/archive/21ff3b2132f5171769e866da3fc3927c3a10c847.jpg', 34279261813, 'https://b23.tv/BV1QQUYBiEVx', 1458187, 764, 581, 9851, 904, 316, 0, 83, 25162, 0, 0, 1458187, 0, 0, 'BV1QQUYBiEVx', '影视杂谈', '一目十影');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (17, 115614429485923, '社恐外卖员', 'http://i2.hdslb.com/bfs/archive/558ac4cb32f152fb6e19ee747914ed4543c5be52.jpg', 34313668637, 'https://b23.tv/BV1caUhBkEcw', 378159, 112, 264, 1149, 2528, 114, 0, 0, 13282, 0, 0, 378159, 0, 346, 'BV1caUhBkEcw', '日常', '基崽jiz');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (18, 115615637445562, '安史之乱|| 盛唐梦碎！烟尘千里！渔阳鼙鼓动地来！', 'http://i0.hdslb.com/bfs/archive/47c219634487a34860d5426724e14e478997e44a.jpg', 34280964563, 'https://b23.tv/BV1TpUYB4EjH', 689428, 3305, 1591, 11219, 13863, 773, 0, 77, 35783, 0, 0, 689428, 0, 18, 'BV1TpUYB4EjH', '人文历史', '渤海小吏');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (19, 115615318673491, '真跳30分钟，哭不算时间啊？？', 'http://i1.hdslb.com/bfs/archive/60df873d3d781400163c3fab792ab791725f03ba.jpg', 34278281016, 'https://b23.tv/BV1UZUYBaEJK', 1376691, 1521, 2137, 26535, 18503, 2352, 0, 10, 116950, 0, 0, 1376691, 0, 623, 'BV1UZUYBaEJK', '日常', '矮乐多Aliga');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (20, 115621928896717, '动物世界有自己的西西弗斯', 'http://i1.hdslb.com/bfs/archive/442a7e5a75b167f61951ae81ddbe6b76cc3ef5fe.jpg', 34310520895, 'https://b23.tv/BV1y3SgBbEqE', 190872, 236, 148, 841, 740, 153, 0, 0, 11794, 0, 0, 190872, 0, 0, 'BV1y3SgBbEqE', '动物二创', '知了解压萌物');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (21, 115602484102357, '【纪录片】天使也有实习期 02 我也想做得更好', 'http://i1.hdslb.com/bfs/archive/fd18fbcdd064bd384f92e4c1861b727a6df810ea.jpg', 34220871218, 'https://b23.tv/BV1suUVBeE3s', 770734, 367, 111, 398, 259, 105, 0, 0, 1951, 0, 0, 770734, 0, 801, 'BV1suUVBeE3s', '社会·美食·旅行', '哔哩哔哩纪录片');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (22, 115602618321166, '安全？千万人偶用于实验', 'http://i2.hdslb.com/bfs/archive/05909301309824581fcd780fe850571b1a445300.jpg', 34221330207, 'https://b23.tv/BV1kaUGBfELJ', 1415019, 584, 1113, 4449, 687, 187, 0, 94, 75483, 0, 0, 1415019, 0, 730, 'BV1kaUGBfELJ', '汽车生活', '几分钟义务教室');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (23, 115594749806807, '2025年，谁是最强电车？', 'http://i2.hdslb.com/bfs/archive/9c8bf8a13aca62dc17fd92f6dde3a9ba3d0fdd8a.jpg', 34193146648, 'https://b23.tv/BV1fqUcBdEmG', 2313623, 13870, 6134, 27136, 103609, 5011, 0, 14, 137182, 0, 0, 2313623, 0, 3437, 'BV1fqUcBdEmG', '汽车生活', '极速拍档');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (24, 115602551217559, '这不是AI！也不是真泡泡！', 'http://i1.hdslb.com/bfs/archive/a871570acb0e7eb6ff8db86fd4c64cc89785601f.jpg', 34221131149, 'https://b23.tv/BV16BUGBRELE', 2622592, 936, 610, 16478, 4900, 754, 0, 37, 96985, 0, 0, 2622592, 0, 8831, 'BV16BUGBRELE', '美食制作', '叶子吖OHYEZI');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (25, 115622499327396, '鸡爪常见英雄出装铭文讲解，牢玩家禁学', 'http://i1.hdslb.com/bfs/archive/59388a16a9fd7f8a52093225aee40dc5442e259d.jpg', 34314388024, 'https://b23.tv/BV1MxSuBcE3u', 140740, 341, 1651, 2060, 1067, 497, 0, 0, 14436, 0, 0, 140740, 0, 7, 'BV1MxSuBcE3u', '手机游戏', '磊哥游戏');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (26, 115619613712109, '当我没考上大学进了厂....', 'http://i1.hdslb.com/bfs/archive/490663203be35bf2e3c8544ab2748c45356d754b.jpg', 34297088854, 'https://b23.tv/BV1fhU6BPEfr', 444967, 199, 1136, 1506, 638, 338, 0, 0, 26128, 0, 0, 444967, 0, 0, 'BV1fhU6BPEfr', '搞笑', '熬一耶ye');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (27, 115620368618423, '你们在大学寝室做过生意吗？', 'http://i1.hdslb.com/bfs/archive/90260a11b71fa8b5ea60d9a6da257745cda3a0e4.jpg', 25918117132, 'https://b23.tv/BV1xoUBBBEJw', 255026, 434, 377, 1086, 2901, 456, 0, 0, 14981, 0, 0, 255026, 0, 0, 'BV1xoUBBBEJw', '日常', '灵霖七');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (28, 115614010051487, '【无限暖暖】2.0巨木之森+蜗牛城 宝箱+灵感露珠+奇想星 一条龙全收集', 'http://i2.hdslb.com/bfs/archive/c3efdaabd98d00d63b613c9986ca4ce3ab9bc882.jpg', 34269890081, 'https://b23.tv/BV1PEUbBCE5s', 1324707, 8177, 2280, 20466, 23914, 2100, 0, 36, 27020, 0, 0, 1324707, 0, 29, 'BV1PEUbBCE5s', '手机游戏', '莴苣某人');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (29, 115615385846190, '马路礼仪，开车时的人情世故！', 'http://i1.hdslb.com/bfs/archive/0a98b10dbbebce2f8bcdfd4aa98ce9e54ece1f0c.jpg', 34279459177, 'https://b23.tv/BV1GQUYBqEHA', 456026, 593, 411, 1400, 661, 225, 0, 0, 13439, 0, 0, 456026, 0, 0, 'BV1GQUYBqEHA', '汽车生活', '没脸鉴车');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (30, 115609329211044, '【实机】非凡者一生必去的6大景点——诡秘之主游戏', 'http://i2.hdslb.com/bfs/archive/28675c6eb9b6aa1ecb26b6633aec6525b2aad49d.jpg', 25917920348, 'https://b23.tv/BV18TUSBrEKa', 942094, 723, 3151, 6548, 4113, 5351, 0, 0, 31244, 0, 0, 942094, 0, 1163, 'BV18TUSBrEKa', '音乐综合', '诡秘之主游戏');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (31, 115620217821411, '赤石挑战x sr9挑战✓', 'http://i2.hdslb.com/bfs/archive/30bae7755d144d2e3309792e9334b2054cfe256a.jpg', 34298332642, 'https://b23.tv/BV1KvUzBCEZF', 643896, 1690, 1037, 5265, 4923, 972, 0, 0, 43605, 0, 0, 643896, 0, 0, 'BV1KvUzBCEZF', '网络游戏', '老飞宇66');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (32, 115614916155349, '坐水上公交游长江三峡，从奉节到巫山，去江边看看移民后的城市', 'http://i2.hdslb.com/bfs/archive/fd1cf797a23f2eb77a9c1ba073213f2cf6cd5a48.jpg', 34273034459, 'https://b23.tv/BV1F9U8BzE3F', 800433, 7908, 3485, 21437, 34708, 5655, 0, 28, 58304, 0, 0, 800433, 0, 229, 'BV1F9U8BzE3F', '出行', '赖导AboutLai');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (33, 115615318739238, '《发枪如山》', 'http://i2.hdslb.com/bfs/archive/b863d574110efdf5463b3c5b04558b159e2d62b3.jpg', 34279063998, 'https://b23.tv/BV1MZUYBYERt', 1074517, 308, 923, 11291, 8339, 5245, 0, 60, 82203, 0, 0, 1074517, 0, 24, 'BV1MZUYBYERt', '电子竞技', '野牛教主');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (34, 115614932868770, '颗秒！硬核版来了，你就说颗秒不颗秒！！', 'http://i2.hdslb.com/bfs/archive/61123b1639958f9db20024457740b5fa20a60513.jpg', 34275918971, 'https://b23.tv/BV1zXU8BuE1D', 1238608, 1440, 11959, 22047, 18777, 18872, 0, 21, 188275, 0, 0, 1238608, 0, 1, 'BV1zXU8BuE1D', '人文历史', '吉林共青团');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (35, 115614882468843, '「一点即兴」即兴喜剧｜尽享天伦之乐', 'http://i0.hdslb.com/bfs/archive/e2a595d8ded1c4c920509b67935c5b58798daf2c.jpg', 34276052771, 'https://b23.tv/BV1nDU8B6EZr', 369177, 91, 273, 5833, 974, 2817, 0, 0, 34882, 0, 0, 369177, 0, 0, 'BV1nDU8B6EZr', '搞笑', '一点即兴');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (36, 115616140756230, '《明日方舟：终末地》干员叙事 [陈千语：执剑者]', 'http://i2.hdslb.com/bfs/archive/7dd0b750b760e9366e7b69a7f02b853bec763483.jpg', 34282737413, 'https://b23.tv/BV1skUaB9ERy', 860571, 2362, 19817, 9620, 15256, 13153, 0, 38, 47696, 0, 0, 860571, 0, 37, 'BV1skUaB9ERy', '手机游戏', '明日方舟终末地');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (37, 115613993275592, '准备了两杯酒却来了三个领导，不同情商的牢大怎么做？ （Sora2）', 'http://i1.hdslb.com/bfs/archive/749cf5ed4793b4298d49d351c65bb63698277b57.jpg', 34269561964, 'https://b23.tv/BV1w4UbBMEVf', 1268837, 1327, 2364, 22618, 8053, 19660, 0, 15, 83132, 0, 0, 1268837, 0, 0, 'BV1w4UbBMEVf', '鬼畜剧场', '萌面乖兽A');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (38, 115613926165139, '荒野求生我比贝爷吃的饱', 'http://i1.hdslb.com/bfs/archive/ff6d41d70cabb24ad81f5bfcfc527ed591d3032e.jpg', 34269364585, 'https://b23.tv/BV1uMUbBnE3z', 1961311, 5645, 6152, 13151, 16939, 8392, 0, 7, 164158, 0, 0, 1961311, 0, 1077, 'BV1uMUbBnE3z', '田园美食', '刘教户外');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (39, 115620268020040, '当精神小妹成为日本首相会发生什么事？？', 'http://i0.hdslb.com/bfs/archive/a86b3f1027017ac80d41c0f8a328fa71f7d84d0f.jpg', 34299379903, 'https://b23.tv/BV1yFUzBiEV8', 346853, 893, 873, 2862, 1960, 806, 0, 0, 16956, 0, 0, 346853, 0, 0, 'BV1yFUzBiEV8', '社科·法律·心理', '纳豆奶奶');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (40, 115619546530121, '官宣：即日起我们在新办公室办公了', 'http://i2.hdslb.com/bfs/archive/986b962a86d45e5b1680e099fa2a33cfaeb9ef91.jpg', 34297285740, 'https://b23.tv/BV1mGU6BjE2M', 569351, 435, 586, 2802, 13805, 308, 0, 100, 62006, 0, 0, 569351, 0, 6, 'BV1mGU6BjE2M', '美食记录', '明天谁做东');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (41, 115623388516838, '【毕导】光一直在欺骗你，而只有开塞露可以揭穿它', 'http://i0.hdslb.com/bfs/archive/515d7d5da386fc3ee5357e0e5e6d6d8a14d5dc03.jpg', 34243939914, 'https://b23.tv/BV1cyS3BdECH', 220270, 2163, 1536, 7443, 20536, 2497, 0, 0, 34818, 0, 0, 220270, 0, 40, 'BV1cyS3BdECH', '科学科普', '毕导');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (42, 115620637055905, '【散人】悬疑推理《你去死吧-多数表决死亡游戏》P1', 'http://i0.hdslb.com/bfs/archive/f47a951f0a0f9b4b6a857fff8218b2d4ba73ba4a.jpg', 25918117211, 'https://b23.tv/BV1nfSMBUEDr', 164106, 140, 940, 4053, 6133, 404, 0, 0, 9430, 0, 0, 164106, 0, 1, 'BV1nfSMBUEDr', '单机游戏', '逍遥散人');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (43, 115615553554441, '贪官杀手！山西农民连杀14人，被捕时面带微笑', 'http://i1.hdslb.com/bfs/archive/adb7b8391f03822914287b7a745fb4f91f3c712a.jpg', 34280508834, 'https://b23.tv/BV1w8UYBQEjg', 426199, 2980, 984, 2327, 1256, 671, 0, 0, 18989, 0, 0, 426199, 0, 0, 'BV1w8UYBQEjg', '影视杂谈', '好奇零零漆');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (44, 115607768931873, '捕鱼达人 "捕鱼达人 "小黄鱼 "砂金 "', 'http://i1.hdslb.com/bfs/archive/cde18162c9f5807386a49537c3021928c2c1aa44.jpg', 34242366803, 'https://b23.tv/BV1CBUUBhEgm', 1353311, 276, 559, 786, 796, 132, 0, 0, 20618, 0, 0, 1353311, 0, 6, 'BV1CBUUBhEgm', '手工', '手艺人非遗');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (45, 115615201302464, '让我们来签署《在外互助父母协议》吧！', 'http://i2.hdslb.com/bfs/archive/3e119aaf48932c9a01788afd0ab2a604ba17379c.jpg', 34278343187, 'https://b23.tv/BV1jyUYBGEfe', 444454, 271, 278, 2194, 803, 227, 0, 0, 26772, 0, 0, 444454, 0, 27, 'BV1jyUYBGEfe', '搞笑', '王锋0317');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (46, 115619764636068, '科比高中的一天，学霸是怎样炼成的！', 'http://i2.hdslb.com/bfs/archive/36ac7eaaaaf4b4add5277851cdf17b169f5c3a67.jpg', 34298004467, 'https://b23.tv/BV1oXUzBFE8c', 308039, 397, 1405, 5864, 840, 3579, 0, 0, 26326, 0, 0, 308039, 0, 0, 'BV1oXUzBFE8c', '鬼畜剧场', 'KM二号');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (47, 115610000430027, '地铁逃生角色动画短片：克莱恩少将', 'http://i2.hdslb.com/bfs/archive/3e5ebf91f227d7161a379bad80aef6e96eb32369.jpg', 34254490506, 'https://b23.tv/BV1X2UQBXECs', 924660, 321, 697, 19909, 961, 627, 0, 91, 38819, 0, 0, 924660, 0, 9921, 'BV1X2UQBXECs', '手机游戏', '和平精英');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (48, 115592770165304, '公主版增进友谊小游戏~', 'http://i2.hdslb.com/bfs/archive/c7bb4491f57f388ce638cd67738366e27dea49b1.jpg', 34182530519, 'https://b23.tv/BV1MmUsBMEck', 2028949, 1087, 1493, 8189, 2283, 3218, 0, 0, 96452, 0, 0, 2028949, 0, 1174, 'BV1MmUsBMEck', '搞笑', '瓜哥超爱玩QAQ');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (49, 115621912122318, '「小白」华为Mate 80 Pro Max测评：Max在哪里？', 'http://i0.hdslb.com/bfs/archive/e30dc13fc047ae860fbcf05506082ea13a9dad80.jpg', 34310721070, 'https://b23.tv/BV1CESgB9EN3', 192401, 4109, 3085, 1791, 3355, 834, 0, 0, 9978, 0, 0, 192401, 0, 5, 'BV1CESgB9EN3', '数码', '小白测评');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (50, 115617902363796, '《曹操：我真服了》', 'http://i0.hdslb.com/bfs/archive/d05d5278e8c7d221bd4b76a9ed101202b4e8fd57.jpg', 34292041176, 'https://b23.tv/BV1mPUiBKECA', 1092113, 580, 4249, 4518, 1826, 1238, 0, 69, 103542, 0, 0, 1092113, 0, 10, 'BV1mPUiBKECA', '搞笑', '伤心欲茄222');
INSERT INTO "PopularVideo" ("id", "aid", "title", "pic", "cid", "short_link_v2", "view", "danmaku", "reply", "favorite", "coin", "share", "now_rank", "his_rank", "like", "dislike", "vt", "vv", "fav_g", "like_g", "bvid", "tname", "owner_name") VALUES (51, 115593575405063, '这集经肺爆炸！！！', 'http://i1.hdslb.com/bfs/archive/afaedad28426f1ec92f4cab1ad8c57019b2c79ad.jpg', 34187578975, 'https://b23.tv/BV1WYUWBZEE1', 5605025, 2312, 6830, 128560, 122807, 76185, 0, 2, 372316, 0, 0, 5605025, 0, 24411, 'BV1WYUWBZEE1', '小剧场', '限时理想-背带侠');
COMMIT;

-- ----------------------------
-- Table structure for Text
-- ----------------------------
DROP TABLE IF EXISTS "Text";
CREATE TABLE "Text" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "name" varchar(32) NOT NULL, "cid" varchar(32) NOT NULL, "text" text NOT NULL, "time" varchar(65) NOT NULL);

-- ----------------------------
-- Records of Text
-- ----------------------------
BEGIN;
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1, '动物世界有自己的西西弗斯', '34310520895', '你现在看到的是朱迪和尼克的爱情结晶', '2025-11-27 21:49:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (2, '动物世界有自己的西西弗斯', '34310520895', '符合当前版本，同居就是家属', '2025-11-27 22:23:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (3, '动物世界有自己的西西弗斯', '34310520895', '塞翁失马焉知非福', '2025-11-27 21:54:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (4, '动物世界有自己的西西弗斯', '34310520895', '圣甲虫的BGM是太阳照常升起，很合理2333', '2025-11-27 21:50:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (5, '动物世界有自己的西西弗斯', '34310520895', '活下来的那只是主角', '2025-11-27 21:45:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (6, '动物世界有自己的西西弗斯', '34310520895', '啊～～～芬达！！！', '2025-11-27 23:35:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (7, '动物世界有自己的西西弗斯', '34310520895', '渲染了紧张的氛围，暗示了命运的无情', '2025-11-27 22:03:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (8, '动物世界有自己的西西弗斯', '34310520895', '正义的狐', '2025-11-27 23:16:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (9, '动物世界有自己的西西弗斯', '34310520895', '你们不要再打啦！（破音）', '2025-11-27 21:49:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (10, '动物世界有自己的西西弗斯', '34310520895', 'woc，这么美的星空', '2025-11-27 21:48:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (11, '动物世界有自己的西西弗斯', '34310520895', '@西贝', '2025-11-28 01:13:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (12, '动物世界有自己的西西弗斯', '34310520895', '有一只蜣螂在渡雷劫', '2025-11-28 00:08:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (13, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈，哎呀这是命运呐', '2025-11-27 23:13:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (14, '动物世界有自己的西西弗斯', '34310520895', '这不得去上海高级私人餐厅去吃？？doge', '2025-11-27 22:58:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (15, '动物世界有自己的西西弗斯', '34310520895', '老爷爷', '2025-11-27 22:09:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (16, '动物世界有自己的西西弗斯', '34310520895', '20分（超绝气泡音）', '2025-11-27 22:03:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (17, '动物世界有自己的西西弗斯', '34310520895', '空洞骑士', '2025-11-27 21:58:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (18, '动物世界有自己的西西弗斯', '34310520895', '熟悉的桑冲行为', '2025-11-27 21:57:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (19, '动物世界有自己的西西弗斯', '34310520895', '光辉战斗机', '2025-11-27 21:54:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (20, '动物世界有自己的西西弗斯', '34310520895', '渲染紧张的气氛（即答）', '2025-11-27 21:46:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (21, '动物世界有自己的西西弗斯', '34310520895', '烘托气氛暗示主角的凄凉下场', '2025-11-28 10:05:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (22, '动物世界有自己的西西弗斯', '34310520895', '摄影师是谁', '2025-11-28 09:13:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (23, '动物世界有自己的西西弗斯', '34310520895', '懂了 光辉战机', '2025-11-28 08:38:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (24, '动物世界有自己的西西弗斯', '34310520895', '苍蜣登阶失败', '2025-11-28 08:10:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (25, '动物世界有自己的西西弗斯', '34310520895', '大象的脚掌非常软', '2025-11-28 07:45:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (26, '动物世界有自己的西西弗斯', '34310520895', '表达了作者的思乡之情', '2025-11-28 06:52:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (27, '动物世界有自己的西西弗斯', '34310520895', '王老六', '2025-11-28 01:44:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (28, '动物世界有自己的西西弗斯', '34310520895', '还得是我社会平头哥~不挑食', '2025-11-28 01:21:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (29, '动物世界有自己的西西弗斯', '34310520895', '今天的视频味道够重！', '2025-11-28 01:20:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (30, '动物世界有自己的西西弗斯', '34310520895', '国际大盗麦克进入我市盗取玉石', '2025-11-28 01:16:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (31, '动物世界有自己的西西弗斯', '34310520895', '这片儿啊，看得都太杂了……', '2025-11-28 01:15:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (32, '动物世界有自己的西西弗斯', '34310520895', '你就说圆不圆吧！', '2025-11-28 01:12:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (33, '动物世界有自己的西西弗斯', '34310520895', '嫂子別回頭.我是我哥.', '2025-11-28 00:51:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (34, '动物世界有自己的西西弗斯', '34310520895', '西格玛蜣螂', '2025-11-28 00:44:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (35, '动物世界有自己的西西弗斯', '34310520895', '这么大条？', '2025-11-28 00:12:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (36, '动物世界有自己的西西弗斯', '34310520895', '重装机兵', '2025-11-27 23:12:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (37, '动物世界有自己的西西弗斯', '34310520895', '不能一直冒青烟', '2025-11-27 22:54:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (38, '动物世界有自己的西西弗斯', '34310520895', '预示着主人公悲惨的命运', '2025-11-27 22:46:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (39, '动物世界有自己的西西弗斯', '34310520895', '他竟然能搓的那么圆', '2025-11-27 22:45:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (40, '动物世界有自己的西西弗斯', '34310520895', '大象脚掌是软的', '2025-11-27 22:17:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (41, '动物世界有自己的西西弗斯', '34310520895', '芬达！', '2025-11-27 22:17:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (42, '动物世界有自己的西西弗斯', '34310520895', '光', '2025-11-27 22:16:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (43, '动物世界有自己的西西弗斯', '34310520895', '电浆虫', '2025-11-27 22:10:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (44, '动物世界有自己的西西弗斯', '34310520895', '真圆嘿', '2025-11-27 22:02:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (45, '动物世界有自己的西西弗斯', '34310520895', '问：此处BGM的歌曲名称？（10分）', '2025-11-27 21:58:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (46, '动物世界有自己的西西弗斯', '34310520895', '哇塞塞塞搓得好圆', '2025-11-27 21:57:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (47, '动物世界有自己的西西弗斯', '34310520895', '城市光污染严重 你去西藏那种地方就能有这景色', '2025-11-27 21:56:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (48, '动物世界有自己的西西弗斯', '34310520895', '下饭', '2025-11-27 21:55:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (49, '动物世界有自己的西西弗斯', '34310520895', '不是这咋摄影的', '2025-11-27 21:51:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (50, '动物世界有自己的西西弗斯', '34310520895', '大道都磨灭了', '2025-11-27 21:46:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (51, '动物世界有自己的西西弗斯', '34310520895', '摄像头的位置仍就是个谜', '2025-11-27 21:46:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (52, '动物世界有自己的西西弗斯', '34310520895', '真圆啊', '2025-11-27 21:46:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (53, '动物世界有自己的西西弗斯', '34310520895', '啥 我点到爱一凡了 ？', '2025-11-28 11:04:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (54, '动物世界有自己的西西弗斯', '34310520895', '虽然自然界有牛头人，但和我们这不太一样', '2025-11-28 11:02:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (55, '动物世界有自己的西西弗斯', '34310520895', '花来', '2025-11-28 10:48:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (56, '动物世界有自己的西西弗斯', '34310520895', '赊着', '2025-11-28 10:45:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (57, '动物世界有自己的西西弗斯', '34310520895', '应该是祖坟鄢懋卿了', '2025-11-28 10:45:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (58, '动物世界有自己的西西弗斯', '34310520895', '饿啊', '2025-11-28 10:35:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (59, '动物世界有自己的西西弗斯', '34310520895', '你就说坑不坑虫吧', '2025-11-28 10:23:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (60, '动物世界有自己的西西弗斯', '34310520895', '原来她是倒着推的', '2025-11-28 10:22:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (61, '动物世界有自己的西西弗斯', '34310520895', '还有ntr', '2025-11-28 10:21:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (62, '动物世界有自己的西西弗斯', '34310520895', '还真是走到黑', '2025-11-28 10:21:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (63, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈', '2025-11-28 10:19:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (64, '动物世界有自己的西西弗斯', '34310520895', '没有帽子戏法  差评', '2025-11-28 10:19:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (65, '动物世界有自己的西西弗斯', '34310520895', '我顶你个肺啊', '2025-11-28 10:17:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (66, '动物世界有自己的西西弗斯', '34310520895', '哈哈', '2025-11-28 10:16:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (67, '动物世界有自己的西西弗斯', '34310520895', '玛德，我在蹲坑', '2025-11-28 10:07:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (68, '动物世界有自己的西西弗斯', '34310520895', '被抢了说是', '2025-11-28 09:56:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (69, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈哈哈哈哈哈', '2025-11-28 09:56:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (70, '动物世界有自己的西西弗斯', '34310520895', '神秘摄影师', '2025-11-28 09:55:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (71, '动物世界有自己的西西弗斯', '34310520895', '软的，你给大象踩一下试试有没有事，还软的都来了', '2025-11-28 09:54:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (72, '动物世界有自己的西西弗斯', '34310520895', '请解析雷电在此处的作用', '2025-11-28 09:51:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (73, '动物世界有自己的西西弗斯', '34310520895', '西撒！！！！！', '2025-11-28 09:46:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (74, '动物世界有自己的西西弗斯', '34310520895', '有牛啊', '2025-11-28 09:43:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (75, '动物世界有自己的西西弗斯', '34310520895', '卧槽，疼痛之王都畏惧的存在', '2025-11-28 09:41:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (76, '动物世界有自己的西西弗斯', '34310520895', '投弹甲虫？', '2025-11-28 09:40:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (77, '动物世界有自己的西西弗斯', '34310520895', '这么圆', '2025-11-28 09:38:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (78, '动物世界有自己的西西弗斯', '34310520895', '啊，我的密集恐惧症要犯了', '2025-11-28 09:36:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (79, '动物世界有自己的西西弗斯', '34310520895', '劫道的', '2025-11-28 09:21:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (80, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈哈哈', '2025-11-28 09:21:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (81, '动物世界有自己的西西弗斯', '34310520895', '666还有堵桥', '2025-11-28 09:19:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (82, '动物世界有自己的西西弗斯', '34310520895', '无能的丈夫', '2025-11-28 09:19:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (83, '动物世界有自己的西西弗斯', '34310520895', '阿三日常', '2025-11-28 09:18:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (84, '动物世界有自己的西西弗斯', '34310520895', '蹲撤离点', '2025-11-28 09:07:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (85, '动物世界有自己的西西弗斯', '34310520895', '芬达哥', '2025-11-28 09:05:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (86, '动物世界有自己的西西弗斯', '34310520895', '一路坎坷啊', '2025-11-28 09:03:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (87, '动物世界有自己的西西弗斯', '34310520895', '飞不了一点', '2025-11-28 09:00:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (88, '动物世界有自己的西西弗斯', '34310520895', '被资本做局了', '2025-11-28 08:58:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (89, '动物世界有自己的西西弗斯', '34310520895', '摄影师也是蜣螂。', '2025-11-28 08:56:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (90, '动物世界有自己的西西弗斯', '34310520895', '回去会被同伴嫌弃吧（）', '2025-11-28 08:56:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (91, '动物世界有自己的西西弗斯', '34310520895', '龙二和福贵', '2025-11-28 08:55:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (92, '动物世界有自己的西西弗斯', '34310520895', '我去，有牛', '2025-11-28 08:51:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (93, '动物世界有自己的西西弗斯', '34310520895', '开心锤锤：发芽的轰！！！！！', '2025-11-28 08:50:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (94, '动物世界有自己的西西弗斯', '34310520895', '他们为什么打架？', '2025-11-28 08:46:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (95, '动物世界有自己的西西弗斯', '34310520895', '软脚掌也不行啊，要不你给大象踩一脚？', '2025-11-28 08:46:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (96, '动物世界有自己的西西弗斯', '34310520895', '我顶你个肺', '2025-11-28 08:41:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (97, '动物世界有自己的西西弗斯', '34310520895', '回看機械人，還有很大的進步。。。空間', '2025-11-28 08:33:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (98, '动物世界有自己的西西弗斯', '34310520895', '确实是卡路里', '2025-11-28 08:32:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (99, '动物世界有自己的西西弗斯', '34310520895', '昆虫界的化学大师！', '2025-11-28 08:29:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (100, '动物世界有自己的西西弗斯', '34310520895', 'fire from the hole吧', '2025-11-28 08:24:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (101, '动物世界有自己的西西弗斯', '34310520895', '不嫌臭吗？', '2025-11-28 08:19:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (102, '动物世界有自己的西西弗斯', '34310520895', 'cs灯草', '2025-11-28 08:18:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (103, '动物世界有自己的西西弗斯', '34310520895', '嘎嘣脆鸡肉味蛋白是牛肉的好几倍', '2025-11-28 08:16:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (104, '动物世界有自己的西西弗斯', '34310520895', '食雪汉（指正', '2025-11-28 08:14:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (105, '动物世界有自己的西西弗斯', '34310520895', '所以植物是有智慧的', '2025-11-28 08:10:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (106, '动物世界有自己的西西弗斯', '34310520895', '苍蜣登阶呢吧', '2025-11-28 08:06:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (107, '动物世界有自己的西西弗斯', '34310520895', '摄影师永远是个迷', '2025-11-28 07:58:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (108, '动物世界有自己的西西弗斯', '34310520895', '并没有，放过虫虫吧', '2025-11-28 07:57:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (109, '动物世界有自己的西西弗斯', '34310520895', '宵夜省了~', '2025-11-28 07:56:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (110, '动物世界有自己的西西弗斯', '34310520895', '什么都@只会害了你~', '2025-11-28 07:55:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (111, '动物世界有自己的西西弗斯', '34310520895', '臭臭的感情', '2025-11-28 07:54:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (112, '动物世界有自己的西西弗斯', '34310520895', '打得天崩地裂', '2025-11-28 07:53:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (113, '动物世界有自己的西西弗斯', '34310520895', '真没必要硬走吧', '2025-11-28 07:52:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (114, '动物世界有自己的西西弗斯', '34310520895', '祖坟：我cd好了', '2025-11-28 07:47:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (115, '动物世界有自己的西西弗斯', '34310520895', '666还有堵撤离点的', '2025-11-28 07:46:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (116, '动物世界有自己的西西弗斯', '34310520895', '男娘？', '2025-11-28 07:39:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (117, '动物世界有自己的西西弗斯', '34310520895', '请求起飞', '2025-11-28 07:31:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (118, '动物世界有自己的西西弗斯', '34310520895', '《疯狂的石头》', '2025-11-28 07:11:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (119, '动物世界有自己的西西弗斯', '34310520895', '马鹿野郎', '2025-11-28 07:10:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (120, '动物世界有自己的西西弗斯', '34310520895', '入腹为安', '2025-11-28 07:08:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (121, '动物世界有自己的西西弗斯', '34310520895', '《疯狂的石头》', '2025-11-28 07:06:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (122, '动物世界有自己的西西弗斯', '34310520895', '投弹甲虫', '2025-11-28 07:01:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (123, '动物世界有自己的西西弗斯', '34310520895', '大玉儿！', '2025-11-28 06:57:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (124, '动物世界有自己的西西弗斯', '34310520895', '这怎么拍的', '2025-11-28 06:54:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (125, '动物世界有自己的西西弗斯', '34310520895', ' 长曝光拍', '2025-11-28 06:42:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (126, '动物世界有自己的西西弗斯', '34310520895', '经典比例放大', '2025-11-28 06:41:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (127, '动物世界有自己的西西弗斯', '34310520895', '什么年轻黄毛ntr', '2025-11-28 06:08:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (128, '动物世界有自己的西西弗斯', '34310520895', '男闺蜜吗', '2025-11-28 05:56:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (129, '动物世界有自己的西西弗斯', '34310520895', '1555555555---+++', '2025-11-28 05:37:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (130, '动物世界有自己的西西弗斯', '34310520895', 'BYD赌撤离点', '2025-11-28 05:25:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (131, '动物世界有自己的西西弗斯', '34310520895', '牛角虫…', '2025-11-28 05:18:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (132, '动物世界有自己的西西弗斯', '34310520895', '还是散弹枪？', '2025-11-28 05:08:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (133, '动物世界有自己的西西弗斯', '34310520895', '经典皮肤了', '2025-11-28 05:05:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (134, '动物世界有自己的西西弗斯', '34310520895', '味道不对的都灭绝了，味道就对了', '2025-11-28 04:49:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (135, '动物世界有自己的西西弗斯', '34310520895', '看到现在头皮开始发麻，全是虫好多虫', '2025-11-28 04:02:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (136, '动物世界有自己的西西弗斯', '34310520895', '众所周知，活下来的是主角', '2025-11-28 03:23:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (137, '动物世界有自己的西西弗斯', '34310520895', '还是个折叠翼', '2025-11-28 03:22:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (138, '动物世界有自己的西西弗斯', '34310520895', '点赞6666，不忍打破doge', '2025-11-28 03:17:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (139, '动物世界有自己的西西弗斯', '34310520895', '黄虫和红虫里的', '2025-11-28 03:02:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (140, '动物世界有自己的西西弗斯', '34310520895', '哇好绒哦', '2025-11-28 02:34:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (141, '动物世界有自己的西西弗斯', '34310520895', '活着里的龙二是吧', '2025-11-28 02:13:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (142, '动物世界有自己的西西弗斯', '34310520895', '圆 妙不可言', '2025-11-28 02:10:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (143, '动物世界有自己的西西弗斯', '34310520895', '这倒是提醒我了', '2025-11-28 02:09:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (144, '动物世界有自己的西西弗斯', '34310520895', '你滚你也圆', '2025-11-28 02:07:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (145, '动物世界有自己的西西弗斯', '34310520895', '“泄弹腔”', '2025-11-28 02:04:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (146, '动物世界有自己的西西弗斯', '34310520895', '缘妙不可言', '2025-11-28 01:58:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (147, '动物世界有自己的西西弗斯', '34310520895', '卧槽，背摔', '2025-11-28 01:16:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (148, '动物世界有自己的西西弗斯', '34310520895', 'Go  go  go', '2025-11-28 01:14:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (149, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈哈', '2025-11-28 01:14:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (150, '动物世界有自己的西西弗斯', '34310520895', '祖坟：续上了！', '2025-11-28 01:12:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (151, '动物世界有自己的西西弗斯', '34310520895', '迈克，还高手', '2025-11-28 01:11:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (152, '动物世界有自己的西西弗斯', '34310520895', '冷门歌手-孙燕姿-哎呀我说命运呐是一道《绿光》', '2025-11-28 01:08:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (153, '动物世界有自己的西西弗斯', '34310520895', '怎么拍的', '2025-11-28 01:07:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (154, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈', '2025-11-28 01:02:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (155, '动物世界有自己的西西弗斯', '34310520895', '雷雨我知道 雷雨就是讲义气嘛', '2025-11-28 00:50:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (156, '动物世界有自己的西西弗斯', '34310520895', '啊？？？', '2025-11-28 00:45:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (157, '动物世界有自己的西西弗斯', '34310520895', '最终赢得是主角', '2025-11-28 00:42:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (158, '动物世界有自己的西西弗斯', '34310520895', '塞翁失马焉知非福', '2025-11-28 00:38:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (159, '动物世界有自己的西西弗斯', '34310520895', '更有效率啊', '2025-11-28 00:38:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (160, '动物世界有自己的西西弗斯', '34310520895', '以逸待劳，坐收渔利', '2025-11-28 00:38:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (161, '动物世界有自己的西西弗斯', '34310520895', '我去这都怎么拍的呀', '2025-11-28 00:34:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (162, '动物世界有自己的西西弗斯', '34310520895', '合成的视频', '2025-11-28 00:31:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (163, '动物世界有自己的西西弗斯', '34310520895', '熏燕子的绿缸', '2025-11-28 00:25:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (164, '动物世界有自己的西西弗斯', '34310520895', '苍蜣登阶', '2025-11-28 00:24:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (165, '动物世界有自己的西西弗斯', '34310520895', '随一泡', '2025-11-28 00:22:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (166, '动物世界有自己的西西弗斯', '34310520895', '666666', '2025-11-28 00:21:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (167, '动物世界有自己的西西弗斯', '34310520895', '需要反诈APP', '2025-11-28 00:18:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (168, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈哈哈哈哈', '2025-11-28 00:18:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (169, '动物世界有自己的西西弗斯', '34310520895', '真的不是AI吗？', '2025-11-28 00:16:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (170, '动物世界有自己的西西弗斯', '34310520895', '谁活着谁就是主角', '2025-11-28 00:15:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (171, '动物世界有自己的西西弗斯', '34310520895', '嫂子别回头，我是我哥', '2025-11-27 23:57:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (172, '动物世界有自己的西西弗斯', '34310520895', '神秘出手椿', '2025-11-27 23:54:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (173, '动物世界有自己的西西弗斯', '34310520895', '真圆啊', '2025-11-27 23:51:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (174, '动物世界有自己的西西弗斯', '34310520895', '把我的爱情还给我', '2025-11-27 23:48:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (175, '动物世界有自己的西西弗斯', '34310520895', '看个动物世界都要NTR', '2025-11-27 23:37:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (176, '动物世界有自己的西西弗斯', '34310520895', '银河。。。', '2025-11-27 23:35:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (177, '动物世界有自己的西西弗斯', '34310520895', '这么圆', '2025-11-27 23:34:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (178, '动物世界有自己的西西弗斯', '34310520895', '《解压萌物》', '2025-11-27 23:31:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (179, '动物世界有自己的西西弗斯', '34310520895', '我被大象踩过，你有被踩过么', '2025-11-27 23:30:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (180, '动物世界有自己的西西弗斯', '34310520895', '这是疯狂石头', '2025-11-27 23:28:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (181, '动物世界有自己的西西弗斯', '34310520895', '毕竟共用同一个祖坟，手心手背都是肉，干脆不冒青烟了', '2025-11-27 23:22:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (182, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈哈哈哈', '2025-11-27 23:09:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (183, '动物世界有自己的西西弗斯', '34310520895', '喷射战士', '2025-11-27 23:08:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (184, '动物世界有自己的西西弗斯', '34310520895', '一哥来了', '2025-11-27 23:06:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (185, '动物世界有自己的西西弗斯', '34310520895', '这植物是真的厉害，竟然能这样进化！！', '2025-11-27 23:05:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (186, '动物世界有自己的西西弗斯', '34310520895', '把我随的赞退给我', '2025-11-27 23:03:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (187, '动物世界有自己的西西弗斯', '34310520895', '有味道', '2025-11-27 23:03:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (188, '动物世界有自己的西西弗斯', '34310520895', '随', '2025-11-27 23:03:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (189, '动物世界有自己的西西弗斯', '34310520895', '被雨浇灭了', '2025-11-27 23:02:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (190, '动物世界有自己的西西弗斯', '34310520895', '6666', '2025-11-27 23:02:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (191, '动物世界有自己的西西弗斯', '34310520895', '大胯都磨没了', '2025-11-27 23:01:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (192, '动物世界有自己的西西弗斯', '34310520895', '美团拼好饭', '2025-11-27 23:00:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (193, '动物世界有自己的西西弗斯', '34310520895', '瓜子儿！', '2025-11-27 22:59:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (194, '动物世界有自己的西西弗斯', '34310520895', '我被大象踩过你被踩过吗', '2025-11-27 22:59:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (195, '动物世界有自己的西西弗斯', '34310520895', '。。。。', '2025-11-27 22:54:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (196, '动物世界有自己的西西弗斯', '34310520895', '你们不要打啦', '2025-11-27 22:45:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (197, '动物世界有自己的西西弗斯', '34310520895', '二手月季', '2025-11-27 22:45:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (198, '动物世界有自己的西西弗斯', '34310520895', '给你币', '2025-11-27 22:39:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (199, '动物世界有自己的西西弗斯', '34310520895', '谁赢谁就是主角', '2025-11-27 22:36:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (200, '动物世界有自己的西西弗斯', '34310520895', '表现了作者的思乡之情', '2025-11-27 22:21:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (201, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈', '2025-11-27 22:20:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (202, '动物世界有自己的西西弗斯', '34310520895', '外骨骼厉害吧', '2025-11-27 22:17:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (203, '动物世界有自己的西西弗斯', '34310520895', '冷门歌手孙燕姿唱的绿光', '2025-11-27 22:16:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (204, '动物世界有自己的西西弗斯', '34310520895', '第一部主角是瓢哥来着？', '2025-11-27 22:15:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (205, '动物世界有自己的西西弗斯', '34310520895', '好圆', '2025-11-27 22:14:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (206, '动物世界有自己的西西弗斯', '34310520895', '我让大象轧过 你轧过吗', '2025-11-27 22:13:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (207, '动物世界有自己的西西弗斯', '34310520895', '陆军马陆', '2025-11-27 22:12:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (208, '动物世界有自己的西西弗斯', '34310520895', '这味是怎么知道的', '2025-11-27 22:12:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (209, '动物世界有自己的西西弗斯', '34310520895', '假的，怎么可能地球上看星空是这样的', '2025-11-27 22:10:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (210, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈', '2025-11-27 22:09:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (211, '动物世界有自己的西西弗斯', '34310520895', '你想起来要更新了', '2025-11-27 22:06:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (212, '动物世界有自己的西西弗斯', '34310520895', '你祖坟还是你祖坟', '2025-11-27 22:04:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (213, '动物世界有自己的西西弗斯', '34310520895', '两位至尊战至宇宙的尽头', '2025-11-27 22:04:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (214, '动物世界有自己的西西弗斯', '34310520895', '我随两个，别客气', '2025-11-27 22:03:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (215, '动物世界有自己的西西弗斯', '34310520895', '入肚为安(指正', '2025-11-27 22:03:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (216, '动物世界有自己的西西弗斯', '34310520895', '羊粑粑', '2025-11-27 22:02:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (217, '动物世界有自己的西西弗斯', '34310520895', '你这是祖坟在喷火了都', '2025-11-27 22:02:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (218, '动物世界有自己的西西弗斯', '34310520895', '还有高手？', '2025-11-27 22:02:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (219, '动物世界有自己的西西弗斯', '34310520895', '小时候用水灌洞里就跑出来了', '2025-11-27 22:02:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (220, '动物世界有自己的西西弗斯', '34310520895', '不是说不会的不考吗', '2025-11-27 22:01:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (221, '动物世界有自己的西西弗斯', '34310520895', '前面的，它在粑粑里，你怎么抓的？？？', '2025-11-27 21:59:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (222, '动物世界有自己的西西弗斯', '34310520895', '卧槽 这以后还怎么面对螺丝粉啊', '2025-11-27 21:59:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (223, '动物世界有自己的西西弗斯', '34310520895', '属于是祖坟冒起了黑烟', '2025-11-27 21:59:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (224, '动物世界有自己的西西弗斯', '34310520895', '今天的主题好恶心啊，在喝水都没胃口。', '2025-11-27 21:58:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (225, '动物世界有自己的西西弗斯', '34310520895', '太坏了，人家辛辛苦苦一天，还冒着生命危险', '2025-11-27 21:58:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (226, '动物世界有自己的西西弗斯', '34310520895', '这也行', '2025-11-27 21:57:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (227, '动物世界有自己的西西弗斯', '34310520895', '666', '2025-11-27 21:56:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (228, '动物世界有自己的西西弗斯', '34310520895', '我去，很筋道啊。。。', '2025-11-27 21:56:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (229, '动物世界有自己的西西弗斯', '34310520895', '来看群友了', '2025-11-27 21:56:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (230, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈', '2025-11-27 21:55:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (231, '动物世界有自己的西西弗斯', '34310520895', '就断俩吗', '2025-11-27 21:54:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (232, '动物世界有自己的西西弗斯', '34310520895', '?', '2025-11-27 21:54:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (233, '动物世界有自己的西西弗斯', '34310520895', '我来组成弹幕', '2025-11-27 21:54:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (234, '动物世界有自己的西西弗斯', '34310520895', '抓过', '2025-11-27 21:53:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (235, '动物世界有自己的西西弗斯', '34310520895', '这是怎么活下来的，哥们儿？！', '2025-11-27 21:52:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (236, '动物世界有自己的西西弗斯', '34310520895', '好像犀牛啊', '2025-11-27 21:50:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (237, '动物世界有自己的西西弗斯', '34310520895', '预制菜', '2025-11-27 21:50:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (238, '动物世界有自己的西西弗斯', '34310520895', '233333', '2025-11-27 21:49:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (239, '动物世界有自己的西西弗斯', '34310520895', '祖坟再次冒青烟', '2025-11-27 21:49:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (240, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈，这个配音，太绝了', '2025-11-27 21:49:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (241, '动物世界有自己的西西弗斯', '34310520895', '尼克：哟，儿子', '2025-11-27 21:49:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (242, '动物世界有自己的西西弗斯', '34310520895', '咦～～～', '2025-11-27 21:48:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (243, '动物世界有自己的西西弗斯', '34310520895', '“大道都磨灭了”', '2025-11-27 21:48:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (244, '动物世界有自己的西西弗斯', '34310520895', '歧视小仙女好评', '2025-11-27 21:48:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (245, '动物世界有自己的西西弗斯', '34310520895', '恁娘', '2025-11-27 21:47:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (246, '动物世界有自己的西西弗斯', '34310520895', '我去，这怎么拍的，好美', '2025-11-27 21:47:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (247, '动物世界有自己的西西弗斯', '34310520895', '圣甲虫', '2025-11-27 21:47:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (248, '动物世界有自己的西西弗斯', '34310520895', '怎么看都是the hole goes fire', '2025-11-27 21:47:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (249, '动物世界有自己的西西弗斯', '34310520895', '哈哈哈哈哈哈', '2025-11-27 21:46:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (250, '动物世界有自己的西西弗斯', '34310520895', '好圆', '2025-11-27 21:44:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (670, '测试1', '34269561964', '游标卡尺一出来就没绷住', '2025-11-26 20:53:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (671, '测试1', '34269561964', '哇还有谋科比', '2025-11-26 17:26:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (672, '测试1', '34269561964', '666连体酒杯', '2025-11-26 15:11:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (673, '测试1', '34269561964', '细节:三瓶冰红茶', '2025-11-26 17:46:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (674, '测试1', '34269561964', '细节第一杯有毒假喝', '2025-11-26 18:11:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (675, '测试1', '34269561964', '游标卡尺绷不住了', '2025-11-27 06:11:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (676, '测试1', '34269561964', '最现实', '2025-11-26 15:34:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (677, '测试1', '34269561964', '二桃杀三士', '2025-11-26 13:23:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (678, '测试1', '34269561964', '这种员工才是捡到宝了', '2025-11-26 22:40:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (679, '测试1', '34269561964', '给牢大急的话都说反了', '2025-11-27 00:48:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (680, '测试1', '34269561964', '666你都说完了我说什么', '2025-11-27 00:18:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (681, '测试1', '34269561964', '小领导真绷不住了', '2025-11-26 14:02:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (682, '测试1', '34269561964', '这个还真行', '2025-11-27 08:46:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (683, '测试1', '34269561964', '二桃杀三士啊', '2025-11-27 06:36:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (684, '测试1', '34269561964', '你让小王打包的剩酒？', '2025-11-27 09:23:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (685, '测试1', '34269561964', '礼在哪里', '2025-11-26 16:09:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (686, '测试1', '34269561964', '你猜酒为什么是白色的', '2025-11-26 19:03:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (687, '测试1', '34269561964', '夺门而入', '2025-11-26 22:33:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (688, '测试1', '34269561964', '哇还有黑曼巴', '2025-11-26 15:11:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (689, '测试1', '34269561964', '笑炸了这个', '2025-11-27 13:04:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (690, '测试1', '34269561964', '你这游标卡尺是量什么的（）', '2025-11-26 20:30:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (691, '测试1', '34269561964', '狼人杀开始', '2025-11-27 15:18:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (692, '测试1', '34269561964', '孩子们，上述操作都会来到这个结局', '2025-11-27 15:19:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (693, '测试1', '34269561964', '辅助系也干了', '2025-11-27 07:53:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (694, '测试1', '34269561964', '666海胆', '2025-11-27 05:16:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (695, '测试1', '34269561964', '这个是真绷不住', '2025-11-27 04:09:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (696, '测试1', '34269561964', '社交的手榴弹', '2025-11-27 21:53:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (697, '测试1', '34269561964', '逆天动漫量', '2025-11-27 04:39:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (698, '测试1', '34269561964', '还回来喝酒吗？', '2025-11-26 20:06:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (699, '测试1', '34269561964', '就这个了', '2025-11-26 14:10:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (700, '测试1', '34269561964', '潮水啊我已归来', '2025-11-27 06:49:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (701, '测试1', '34269561964', '还是海外员工（）', '2025-11-26 22:02:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (702, '测试1', '34269561964', '跑了没绷住', '2025-11-27 03:31:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (703, '测试1', '34269561964', '不兑这颜色', '2025-11-27 14:12:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (704, '测试1', '34269561964', '气笑了', '2025-11-27 12:00:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (705, '测试1', '34269561964', '我就问这谁能绷住', '2025-11-27 09:46:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (706, '测试1', '34269561964', '细节穿得厚防止玻璃碎片划到自己', '2025-11-27 09:41:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (707, '测试1', '34269561964', '喝辅助系的剩酒吗', '2025-11-27 11:26:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (708, '测试1', '34269561964', '哇，还有曼巴战衣', '2025-11-27 06:13:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (709, '测试1', '34269561964', '最爽一集', '2025-11-27 09:50:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (710, '测试1', '34269561964', '耿直boy', '2025-11-26 16:52:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (711, '测试1', '34269561964', '湖人', '2025-11-27 16:57:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (712, '测试1', '34269561964', '漫！', '2025-11-27 11:12:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (713, '测试1', '34269561964', '细节冰红茶颜色不一样', '2025-11-26 23:38:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (714, '测试1', '34269561964', '顶级智斗', '2025-11-26 16:53:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (715, '测试1', '34269561964', '《嘻嘻》', '2025-11-26 16:08:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (716, '测试1', '34269561964', '最正常的一段', '2025-11-27 07:56:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (717, '测试1', '34269561964', '这里只有两瓶，猜猜还有一瓶藏哪了', '2025-11-27 02:08:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (718, '测试1', '34269561964', '哈哈哈哈ai最拿手的一集', '2025-11-26 22:49:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (719, '测试1', '34269561964', '刘总不会察觉', '2025-11-26 22:24:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (720, '测试1', '34269561964', '解放思想，开动脑筋', '2025-11-26 20:13:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (721, '测试1', '34269561964', '不要告诉别人哦', '2025-11-27 17:07:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (722, '测试1', '34269561964', '拿到专武了', '2025-11-27 14:23:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (723, '测试1', '34269561964', '我真没招儿了', '2025-11-27 11:55:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (724, '测试1', '34269561964', '这个真绷不住了', '2025-11-26 13:26:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (725, '测试1', '34269561964', '嬉皮笑脸真绷不住了', '2025-11-27 19:51:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (726, '测试1', '34269561964', '智斗来了', '2025-11-26 20:43:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (727, '测试1', '34269561964', '花鸟风月～', '2025-11-26 20:02:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (728, '测试1', '34269561964', '手上拿着两瓶，自己是第三瓶吗', '2025-11-27 19:37:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (729, '测试1', '34269561964', '计划通', '2025-11-26 23:59:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (730, '测试1', '34269561964', '末日铁拳空手道皮肤', '2025-11-26 23:20:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (731, '测试1', '34269561964', '古今第一阳谋', '2025-11-26 19:53:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (732, '测试1', '34269561964', '还有连体酒杯', '2025-11-26 16:36:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (733, '测试1', '34269561964', '不是，那难不成专门来喝酒的？', '2025-11-26 21:30:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (734, '测试1', '34269561964', '这种那可太有趣了', '2025-11-27 15:41:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (735, '测试1', '34269561964', '我看你是舍不得这张帅案吧（张飞音）！', '2025-11-27 14:22:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (736, '测试1', '34269561964', '从哪里拿出来的？', '2025-11-27 13:14:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (737, '测试1', '34269561964', '这是相思型罢', '2025-11-27 12:42:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (738, '测试1', '34269561964', '羡慕嘛来了', '2025-11-27 00:16:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (739, '测试1', '34269561964', '还带物理效果', '2025-11-26 23:52:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (740, '测试1', '34269561964', '破口大笑', '2025-11-26 23:40:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (741, '测试1', '34269561964', '细节91', '2025-11-26 16:43:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (742, '测试1', '34269561964', '梦到啥说啥', '2025-11-27 12:50:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (743, '测试1', '34269561964', '牢大太调皮了', '2025-11-27 10:36:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (744, '测试1', '34269561964', '嘿嘿～', '2025-11-26 20:06:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (745, '测试1', '34269561964', '可爱捏', '2025-11-26 19:23:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (746, '测试1', '34269561964', '导员没说啊', '2025-11-27 12:02:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (747, '测试1', '34269561964', '细节浓度不一样', '2025-11-27 11:46:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (748, '测试1', '34269561964', '最真实的', '2025-11-26 20:30:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (749, '测试1', '34269561964', '太带派了', '2025-11-26 13:26:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (750, '测试1', '34269561964', '手柄变手机！高科技啊！', '2025-11-27 18:53:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (751, '测试1', '34269561964', '细节颜色不一样，生产批次说是', '2025-11-27 12:36:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (752, '测试1', '34269561964', '字正腔圆', '2025-11-27 04:12:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (753, '测试1', '34269561964', '没绷住', '2025-11-27 00:07:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (754, '测试1', '34269561964', '科比转会奇才了', '2025-11-26 20:36:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (755, '测试1', '34269561964', '666二桃杀三士', '2025-11-26 19:44:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (756, '测试1', '34269561964', '篮球哈气了', '2025-11-27 13:06:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (757, '测试1', '34269561964', '被领导开了哈哈哈', '2025-11-27 12:02:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (758, '测试1', '34269561964', '哇还有初音未来', '2025-11-27 03:28:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (759, '测试1', '34269561964', '手柄变成手机了', '2025-11-26 15:20:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (760, '测试1', '34269561964', '被开了说是', '2025-11-27 12:51:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (761, '测试1', '34269561964', '谋士这一块', '2025-11-27 11:43:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (762, '测试1', '34269561964', '《数学忘子》', '2025-11-27 10:26:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (763, '测试1', '34269561964', '我准备了两杯酒，却来了三个人，这杯酒怎么喝？！', '2025-11-27 10:08:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (764, '测试1', '34269561964', '不行，濒死喝酒会复活的', '2025-11-27 07:46:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (765, '测试1', '34269561964', '未必是水', '2025-11-27 06:31:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (766, '测试1', '34269561964', '这是皮球吧', '2025-11-27 06:12:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (767, '测试1', '34269561964', '认错什么？', '2025-11-27 03:45:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (768, '测试1', '34269561964', '还有辅助系', '2025-11-27 03:14:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (769, '测试1', '34269561964', '黑曼巴', '2025-11-26 19:42:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (770, '测试1', '34269561964', '什么刺球', '2025-11-26 19:30:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (771, '测试1', '34269561964', '最真实的一集', '2025-11-26 14:59:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (772, '测试1', '34269561964', '秘技·水淹七军', '2025-11-27 14:52:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (773, '测试1', '34269561964', '磁吸酒杯', '2025-11-27 13:41:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (774, '测试1', '34269561964', '我超没绷住', '2025-11-26 19:55:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (775, '测试1', '34269561964', '有界科比武科比神科比吗', '2025-11-26 19:34:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (776, '测试1', '34269561964', '细节头盔防摔', '2025-11-26 17:00:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (777, '测试1', '34269561964', '这下谁都别喝了', '2025-11-26 15:31:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (778, '测试1', '34269561964', '动漫量', '2025-11-26 12:48:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (779, '测试1', '34269561964', '认真的牢大最帅了', '2025-11-27 20:58:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (780, '测试1', '34269561964', '666想无限期休假了', '2025-11-27 14:06:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (781, '测试1', '34269561964', '动漫中的自卑角色就像：', '2025-11-26 21:10:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (782, '测试1', '34269561964', '最直白', '2025-11-26 21:04:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (783, '测试1', '34269561964', '这个真没绷住', '2025-11-26 19:29:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (784, '测试1', '34269561964', '难绷', '2025-11-26 15:03:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (785, '测试1', '34269561964', '手柄变手机了是吧', '2025-11-27 12:25:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (786, '测试1', '34269561964', '能忍住不笑的也是神人了', '2025-11-27 01:05:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (787, '测试1', '34269561964', '这句话起始一个UP主面试豆包', '2025-11-26 21:39:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (788, '测试1', '34269561964', '笑死我了', '2025-11-26 20:02:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (789, '测试1', '34269561964', '你这就不懂酒卓礼仪了，酒满茶半', '2025-11-26 16:08:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (790, '测试1', '34269561964', '电锯惊魂说是', '2025-11-27 19:19:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (791, '测试1', '34269561964', '品牌代言人的魅力（确信）', '2025-11-27 12:50:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (792, '测试1', '34269561964', '刘谦上班', '2025-11-27 12:28:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (793, '测试1', '34269561964', '绷不住了', '2025-11-27 02:57:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (794, '测试1', '34269561964', '事业型', '2025-11-26 23:33:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (795, '测试1', '34269561964', '倒反天罡', '2025-11-26 18:05:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (796, '测试1', '34269561964', '来，换大盏！', '2025-11-26 17:55:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (797, '测试1', '34269561964', '三子何不计功而饮酒？', '2025-11-26 16:58:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (798, '测试1', '34269561964', '专武', '2025-11-26 16:53:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (799, '测试1', '34269561964', '对啊，吃什么', '2025-11-27 18:49:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (800, '测试1', '34269561964', '完了完了给老大学会意力了', '2025-11-27 11:23:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (801, '测试1', '34269561964', '这个太难绷了', '2025-11-27 01:16:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (802, '测试1', '34269561964', '这个神了', '2025-11-27 00:14:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (803, '测试1', '34269561964', '堪比钟离假死的智斗', '2025-11-26 20:27:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (804, '测试1', '34269561964', '哪来的别问', '2025-11-26 18:33:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (805, '测试1', '34269561964', '洛杉矶小伙立正了', '2025-11-26 16:44:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (806, '测试1', '34269561964', '细节鲁国的纸', '2025-11-27 17:25:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (807, '测试1', '34269561964', '爆笑来袭', '2025-11-27 05:18:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (808, '测试1', '34269561964', '我去 不早说', '2025-11-27 02:53:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (809, '测试1', '34269561964', '乌鸦型', '2025-11-26 23:33:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (810, '测试1', '34269561964', '还有末日铁拳', '2025-11-26 20:14:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (811, '测试1', '34269561964', '等下这是水吗', '2025-11-26 20:00:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (812, '测试1', '34269561964', '依旧昆汀这一块', '2025-11-26 16:04:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (813, '测试1', '34269561964', '这个巧妙', '2025-11-26 13:45:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (814, '测试1', '34269561964', '带派', '2025-11-27 18:58:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (815, '测试1', '34269561964', '真 脚滑型', '2025-11-27 13:54:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (816, '测试1', '34269561964', '你这颜色上火了啊', '2025-11-27 11:02:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (817, '测试1', '34269561964', '黑哥们的语言是不通的', '2025-11-27 03:20:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (818, '测试1', '34269561964', '这个真笑了', '2025-11-27 02:48:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (819, '测试1', '34269561964', '这种第二天因为左脚先进大门被开了doge', '2025-11-27 01:49:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (820, '测试1', '34269561964', '听到666绷不住了', '2025-11-26 23:55:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (821, '测试1', '34269561964', '跳出来没绷住', '2025-11-26 20:37:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (822, '测试1', '34269561964', '诡道也', '2025-11-26 20:14:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (823, '测试1', '34269561964', '细节颜色不一样', '2025-11-26 20:02:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (824, '测试1', '34269561964', '堪比钟离驾驶', '2025-11-26 19:15:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (825, '测试1', '34269561964', '哈哈哈哈', '2025-11-26 17:46:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (826, '测试1', '34269561964', '哭一杯不就完事了', '2025-11-26 14:04:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (827, '测试1', '34269561964', '哈哈哈绷不住了', '2025-11-26 13:56:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (828, '测试1', '34269561964', '礼在哪呢', '2025-11-27 23:15:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (829, '测试1', '34269561964', '伤心太平洋', '2025-11-27 22:43:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (830, '测试1', '34269561964', 'ai的梗都来自民间...什么源自豆包', '2025-11-27 17:15:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (831, '测试1', '34269561964', '我不行了', '2025-11-27 14:20:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (832, '测试1', '34269561964', '头盔绷不住', '2025-11-27 14:10:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (833, '测试1', '34269561964', '量水用卡尺？', '2025-11-27 12:59:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (834, '测试1', '34269561964', '结果是黑曼巴啊？', '2025-11-27 12:00:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (835, '测试1', '34269561964', '噔噔噔噔噔噔', '2025-11-27 11:53:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (836, '测试1', '34269561964', '海绵宝宝型', '2025-11-27 11:51:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (837, '测试1', '34269561964', '太对辣', '2025-11-27 11:11:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (838, '测试1', '34269561964', '符合人设', '2025-11-27 08:40:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (839, '测试1', '34269561964', '笑话！我根本就没起', '2025-11-27 04:31:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (840, '测试1', '34269561964', '使用技能：二桃杀三士', '2025-11-27 01:52:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (841, '测试1', '34269561964', '这个我真不知道有谁能绷住了   我真不行了', '2025-11-27 01:48:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (842, '测试1', '34269561964', '可以喝个够了', '2025-11-27 01:05:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (843, '测试1', '34269561964', '不是一言不发，第二天早上在公司门口cos晴天娃娃？', '2025-11-26 23:27:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (844, '测试1', '34269561964', '等等在哪拿出来的', '2025-11-26 20:22:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (845, '测试1', '34269561964', '太草了', '2025-11-26 20:20:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (846, '测试1', '34269561964', '看到衣服就知道要发生什么了', '2025-11-26 19:58:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (847, '测试1', '34269561964', '细节戴头盔', '2025-11-26 19:45:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (848, '测试1', '34269561964', '666笑死我了', '2025-11-26 19:09:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (849, '测试1', '34269561964', '转移矛盾', '2025-11-26 17:36:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (850, '测试1', '34269561964', '牛逼', '2025-11-26 17:30:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (851, '测试1', '34269561964', 'ai专长', '2025-11-26 16:59:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (852, '测试1', '34269561964', '结果平均', '2025-11-26 16:49:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (853, '测试1', '34269561964', '这能绷得住啊', '2025-11-26 15:29:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (854, '测试1', '34269561964', '没毛病，随手把门拆成两半，想干什么也没人敢说。', '2025-11-26 15:09:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (855, '测试1', '34269561964', '那就别谈了！', '2025-11-26 15:06:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (856, '测试1', '34269561964', '绷不住', '2025-11-26 13:51:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (857, '测试1', '34269561964', '还有二桃杀三士', '2025-11-28 01:55:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (858, '测试1', '34269561964', '《数学王子科老师》', '2025-11-27 23:01:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (859, '测试1', '34269561964', '等待戈多', '2025-11-27 20:17:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (860, '测试1', '34269561964', '小巧思这一块', '2025-11-27 18:01:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (861, '测试1', '34269561964', '我看出来了是这ai', '2025-11-27 16:53:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (862, '测试1', '34269561964', '湖人牙膏没绷住', '2025-11-27 16:51:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (863, '测试1', '34269561964', '奖励和惩罚总不能是一样的吧', '2025-11-27 12:54:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (864, '测试1', '34269561964', '我的悲伤是水做的', '2025-11-27 12:32:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (865, '测试1', '34269561964', '不愧是数学王子！轻易做到了，我们不敢做到的事！', '2025-11-27 11:58:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (866, '测试1', '34269561964', '细节肘开门', '2025-11-27 11:48:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (867, '测试1', '34269561964', '还是传统派', '2025-11-27 11:20:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (868, '测试1', '34269561964', '我去，这个太狠了', '2025-11-27 11:08:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (869, '测试1', '34269561964', '公平公正，需要牺牲（', '2025-11-27 07:49:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (870, '测试1', '34269561964', '666还有头脑运动', '2025-11-27 07:13:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (871, '测试1', '34269561964', '四根脚趾？', '2025-11-27 04:56:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (872, '测试1', '34269561964', '细节四根指头', '2025-11-27 00:54:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (873, '测试1', '34269561964', '骗酒喝', '2025-11-26 23:14:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (874, '测试1', '34269561964', '智斗巅峰', '2025-11-26 22:29:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (875, '测试1', '34269561964', '对啊，干嘛来了', '2025-11-26 21:38:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (876, '测试1', '34269561964', '妙啊这个', '2025-11-26 21:30:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (877, '测试1', '34269561964', '《悄悄》', '2025-11-26 20:31:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (878, '测试1', '34269561964', '老大别哭', '2025-11-26 20:30:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (879, '测试1', '34269561964', '666还有狼人杀', '2025-11-26 20:01:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (880, '测试1', '34269561964', '正曼八经型', '2025-11-26 19:28:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (881, '测试1', '34269561964', '领导喝饱了', '2025-11-26 18:15:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (882, '测试1', '34269561964', '这个好', '2025-11-26 16:51:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (883, '测试1', '34269561964', '什么俄罗斯转盘', '2025-11-26 16:50:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (884, '测试1', '34269561964', '好办法', '2025-11-26 16:44:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (885, '测试1', '34269561964', '美式无厘头喜剧', '2025-11-26 16:44:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (886, '测试1', '34269561964', '这个没绷住', '2025-11-26 16:09:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (887, '测试1', '34269561964', '能忍住不笑的是神人了', '2025-11-26 15:28:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (888, '测试1', '34269561964', '这个好hhhhhh', '2025-11-26 13:50:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (889, '测试1', '34269561964', '团结 精确 完美', '2025-11-28 01:39:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (890, '测试1', '34269561964', '终于代言了一次', '2025-11-27 23:45:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (891, '测试1', '34269561964', '还有窃听风云', '2025-11-27 22:17:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (892, '测试1', '34269561964', '这个蹦出来我不行了', '2025-11-27 21:12:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (893, '测试1', '34269561964', '哈哈哈，这个也好笑', '2025-11-27 20:59:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (894, '测试1', '34269561964', '这两个酒杯？是波纹使者！', '2025-11-27 19:34:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (895, '测试1', '34269561964', '呼风唤雨（doge）', '2025-11-27 19:19:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (896, '测试1', '34269561964', '还是暖的红茶，哈哈', '2025-11-27 17:08:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (897, '测试1', '34269561964', '想喝直说', '2025-11-27 14:56:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (898, '测试1', '34269561964', '最高情商选择', '2025-11-27 14:49:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (899, '测试1', '34269561964', '看我无敌铁拳', '2025-11-27 12:34:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (900, '测试1', '34269561964', '哈哈哈哈哈哈哈哈', '2025-11-27 12:02:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (901, '测试1', '34269561964', '羡慕领导', '2025-11-27 11:59:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (902, '测试1', '34269561964', '惩罚是和老大坐同一辆飞机吗？', '2025-11-27 11:51:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (903, '测试1', '34269561964', '神人这话，并不起始于豆包，只是视频比较火', '2025-11-27 10:45:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (904, '测试1', '34269561964', '骇死我力', '2025-11-27 10:26:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (905, '测试1', '34269561964', '这个真的崩不住', '2025-11-27 09:34:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (906, '测试1', '34269561964', '杰米来了', '2025-11-27 06:32:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (907, '测试1', '34269561964', '二桃杀三士啊，这题好解', '2025-11-27 06:04:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (908, '测试1', '34269561964', '青年大学习', '2025-11-27 04:21:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (909, '测试1', '34269561964', '专业对口', '2025-11-27 02:39:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (910, '测试1', '34269561964', '哈哈哈南蚌', '2025-11-26 23:44:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (911, '测试1', '34269561964', '这个太绷不住了', '2025-11-26 23:32:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (912, '测试1', '34269561964', '细思在哪？', '2025-11-26 22:25:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (913, '测试1', '34269561964', '第一次感觉四分钟好长', '2025-11-26 21:30:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (914, '测试1', '34269561964', '哈哈哈哈哈哈', '2025-11-26 19:46:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (915, '测试1', '34269561964', '逆天', '2025-11-26 19:40:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (916, '测试1', '34269561964', '你就说有没有大义', '2025-11-26 19:11:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (917, '测试1', '34269561964', '这个能绷住啊', '2025-11-26 18:47:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (918, '测试1', '34269561964', '恭喜接广', '2025-11-26 18:35:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (919, '测试1', '34269561964', '笑死', '2025-11-26 17:56:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (920, '测试1', '34269561964', '我轩尼诗哪去了', '2025-11-26 17:42:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (921, '测试1', '34269561964', '不点赞就肘击你们(⁎⚈᷀᷁ᴗ⚈᷀᷁⁎)', '2025-11-26 16:30:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (922, '测试1', '34269561964', '你成功逗笑我了', '2025-11-26 15:24:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (923, '测试1', '34269561964', '还有顶级智斗', '2025-11-26 13:54:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (924, '测试1', '34269561964', '这冰红茶似乎并非茶', '2025-11-28 10:06:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (925, '测试1', '34269561964', '科比转会魔术师', '2025-11-27 22:30:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (926, '测试1', '34269561964', '我听到了探囊的回响。', '2025-11-27 22:20:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (927, '测试1', '34269561964', '每份3/2个人哈哈啊哈', '2025-11-27 21:30:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (928, '测试1', '34269561964', '卧槽太带派了', '2025-11-27 21:05:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (929, '测试1', '34269561964', '借刀杀人！', '2025-11-27 20:02:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (930, '测试1', '34269561964', '堪比钟离假死', '2025-11-27 19:38:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (931, '测试1', '34269561964', '最难绷', '2025-11-27 19:19:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (932, '测试1', '34269561964', '想要外套', '2025-11-27 18:58:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (933, '测试1', '34269561964', '自罚这个是最合适的吧有一说一', '2025-11-27 18:10:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (934, '测试1', '34269561964', '大力王', '2025-11-27 17:56:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (935, '测试1', '34269561964', '怎么还没完', '2025-11-27 15:45:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (936, '测试1', '34269561964', '看我二桃杀三士', '2025-11-27 15:01:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (937, '测试1', '34269561964', '科比转会魔术', '2025-11-27 14:37:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (938, '测试1', '34269561964', '哈哈哈哈哈哈哈哈哈哈哈哈哈', '2025-11-27 14:08:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (939, '测试1', '34269561964', '领导心理学', '2025-11-27 13:14:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (940, '测试1', '34269561964', '牢大又调皮了', '2025-11-27 12:34:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (941, '测试1', '34269561964', '字幕可以再遮住一些，差点看到了', '2025-11-27 12:28:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (942, '测试1', '34269561964', '这不加个蹬蹬蹬噔噔蹬', '2025-11-27 11:39:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (943, '测试1', '34269561964', '最正常的', '2025-11-27 11:37:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (944, '测试1', '34269561964', '核心出装', '2025-11-27 11:18:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (945, '测试1', '34269561964', '蚌埠住了', '2025-11-27 10:54:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (946, '测试1', '34269561964', '最成效的一集', '2025-11-27 10:09:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (947, '测试1', '34269561964', '哇塞还能这样', '2025-11-27 09:25:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (948, '测试1', '34269561964', '依刺传递', '2025-11-27 09:16:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (949, '测试1', '34269561964', '哈哈哈哈哈哈哈哈哈哈哈', '2025-11-27 03:18:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (950, '测试1', '34269561964', '你以为老板不会把问题再抛回给你？', '2025-11-27 03:04:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (951, '测试1', '34269561964', '最正常的一个', '2025-11-27 01:54:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (952, '测试1', '34269561964', '家乡话', '2025-11-26 23:51:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (953, '测试1', '34269561964', '这身好帅啊', '2025-11-26 23:42:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (954, '测试1', '34269561964', '门捷列夫', '2025-11-26 23:21:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (955, '测试1', '34269561964', '这个是真笑死我了', '2025-11-26 22:48:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (956, '测试1', '34269561964', '我也笑了', '2025-11-26 20:08:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (957, '测试1', '34269561964', '冬 泳 怪 鸽', '2025-11-26 20:06:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (958, '测试1', '34269561964', '标准洛杉矶口音', '2025-11-26 19:33:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (959, '测试1', '34269561964', '哈哈哈', '2025-11-26 19:18:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (960, '测试1', '34269561964', '你们开始厮杀吧 谁活到最后可以喝两杯酒', '2025-11-26 19:14:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (961, '测试1', '34269561964', '什么金苹果', '2025-11-26 19:00:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (962, '测试1', '34269561964', '这个题太难了，我自罚两杯。', '2025-11-26 17:57:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (963, '测试1', '34269561964', '哎呦，太有意思了', '2025-11-26 17:57:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (964, '测试1', '34269561964', '？', '2025-11-26 17:36:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (965, '测试1', '34269561964', '哈哈哈哈哈哈哈哈哈', '2025-11-26 16:48:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (966, '测试1', '34269561964', '猜疑链', '2025-11-26 16:48:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (967, '测试1', '34269561964', '曼巴', '2025-11-26 16:46:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (968, '测试1', '34269561964', '哈哈哈哈哈，不能正常交流型', '2025-11-26 16:10:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (969, '测试1', '34269561964', '哈哈哈哈哈', '2025-11-26 15:02:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (970, '测试1', '34269561964', '北影厂彪子', '2025-11-28 12:36:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (971, '测试1', '34269561964', '风林火山', '2025-11-28 10:57:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (972, '测试1', '34269561964', '美食特写', '2025-11-28 10:52:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (973, '测试1', '34269561964', '不开会难道来喝酒吗', '2025-11-28 10:10:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (974, '测试1', '34269561964', '细节静以修身', '2025-11-28 07:08:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (975, '测试1', '34269561964', '还有连招', '2025-11-28 06:45:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (976, '测试1', '34269561964', '小王：领导来了上司只准备两杯酒让我变一杯出来', '2025-11-28 02:48:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (977, '测试1', '34269561964', '这个厉害', '2025-11-28 02:38:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (978, '测试1', '34269561964', '初音未来', '2025-11-28 01:50:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (979, '测试1', '34269561964', '肘飞一个', '2025-11-28 00:20:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (980, '测试1', '34269561964', '一定要茅台哦', '2025-11-28 00:20:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (981, '测试1', '34269561964', '还有一瓶是他自己', '2025-11-27 23:31:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (982, '测试1', '34269561964', '《静以修身》', '2025-11-27 23:06:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (983, '测试1', '34269561964', '这下有水喝了', '2025-11-27 23:02:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (984, '测试1', '34269561964', '狡猾的小子', '2025-11-27 22:28:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (985, '测试1', '34269561964', '吓哭了', '2025-11-27 22:19:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (986, '测试1', '34269561964', '真的笑死我了，太难绷了', '2025-11-27 22:01:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (987, '测试1', '34269561964', '我是幼师，我笑崩了', '2025-11-27 21:51:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (988, '测试1', '34269561964', '曼巴精神', '2025-11-27 21:42:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (989, '测试1', '34269561964', '问我吗？', '2025-11-27 21:31:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (990, '测试1', '34269561964', '魔术师约翰逊', '2025-11-27 21:09:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (991, '测试1', '34269561964', '自己喝完两杯，再上桌袅进三个空杯里给领导', '2025-11-27 21:06:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (992, '测试1', '34269561964', '二桃杀三士这一块。', '2025-11-27 21:01:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (993, '测试1', '34269561964', '睡衣可爱捏', '2025-11-27 20:59:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (994, '测试1', '34269561964', '这个最难绷', '2025-11-27 20:16:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (995, '测试1', '34269561964', '包袱笑了', '2025-11-27 20:05:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (996, '测试1', '34269561964', '跟着笑的真有了', '2025-11-27 19:44:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (997, '测试1', '34269561964', '划重点，三瓶', '2025-11-27 19:27:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (998, '测试1', '34269561964', '好我吃', '2025-11-27 19:21:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (999, '测试1', '34269561964', '那咋了', '2025-11-27 19:21:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1000, '测试1', '34269561964', '游标卡尺:我来量水吗？', '2025-11-27 19:01:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1001, '测试1', '34269561964', '高啊', '2025-11-27 18:45:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1002, '测试1', '34269561964', '这是用在凯特琳身上的道具吧', '2025-11-27 18:45:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1003, '测试1', '34269561964', '细节', '2025-11-27 18:31:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1004, '测试1', '34269561964', '酒被老大自己喝了，喝饱睡觉', '2025-11-27 17:01:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1005, '测试1', '34269561964', '就业', '2025-11-27 16:50:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1006, '测试1', '34269561964', '甜菜', '2025-11-27 16:49:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1007, '测试1', '34269561964', '自罚两杯', '2025-11-27 16:45:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1008, '测试1', '34269561964', '问题是准备了一桌饭来了两桌客人，这饭怎么吃?!', '2025-11-27 16:08:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1009, '测试1', '34269561964', '刚才来了个纪委的同志，看了一下这场饭局的名单，就把其中的一杯酒倒了。', '2025-11-27 15:40:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1010, '测试1', '34269561964', '进度条怎么还有一半', '2025-11-27 15:20:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1011, '测试1', '34269561964', '那个是遥控器吗？', '2025-11-27 15:17:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1012, '测试1', '34269561964', '海绵宝宝', '2025-11-27 15:09:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1013, '测试1', '34269561964', '❁ sora', '2025-11-27 15:00:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1014, '测试1', '34269561964', '细说检查', '2025-11-27 14:51:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1015, '测试1', '34269561964', '哈哈哈哈哈哈哈', '2025-11-27 14:26:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1016, '测试1', '34269561964', '你是故意找茬是不是啊', '2025-11-27 13:32:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1017, '测试1', '34269561964', '这不还是幼师型嘛', '2025-11-27 13:12:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1018, '测试1', '34269561964', '于是NBA领导让他做直升机走 ', '2025-11-27 13:06:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1019, '测试1', '34269561964', '不喝？那就别喝了！', '2025-11-27 13:02:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1020, '测试1', '34269561964', '简直是我', '2025-11-27 12:49:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1021, '测试1', '34269561964', '绝杀', '2025-11-27 12:49:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1022, '测试1', '34269561964', '笑死了', '2025-11-27 12:40:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1023, '测试1', '34269561964', '怎么牢大也逃了', '2025-11-27 12:27:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1024, '测试1', '34269561964', '两杯酒给职位低的，然后职位高的会觉得受辱而自杀，然后两个职位低的见职位高的没得到自杀，自己羞愧也自杀！', '2025-11-27 11:48:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1025, '测试1', '34269561964', '问题是我准备了一桌子菜，却来了两桌子客人，这饭怎么吃？', '2025-11-27 11:48:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1026, '测试1', '34269561964', '问题是我准备了两杯酒，却来了三个人，这酒怎么喝！', '2025-11-27 11:48:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1027, '测试1', '34269561964', '嬉皮笑脸', '2025-11-27 11:43:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1028, '测试1', '34269561964', '666河豚都来了', '2025-11-27 11:41:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1029, '测试1', '34269561964', '嘴馋型', '2025-11-27 11:36:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1030, '测试1', '34269561964', '还掺水', '2025-11-27 11:00:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1031, '测试1', '34269561964', '中间这不是饮食男女里的父亲吗', '2025-11-27 10:53:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1032, '测试1', '34269561964', '细节衣服上的字', '2025-11-27 10:50:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1033, '测试1', '34269561964', '破门而入', '2025-11-27 10:48:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1034, '测试1', '34269561964', '这下看懂了', '2025-11-27 10:31:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1035, '测试1', '34269561964', '没有杯', '2025-11-27 09:58:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1036, '测试1', '34269561964', '还有测水的电阻率', '2025-11-27 09:27:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1037, '测试1', '34269561964', '这个真蚌埠住了', '2025-11-27 08:18:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1038, '测试1', '34269561964', '末日铁拳', '2025-11-27 08:15:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1039, '测试1', '34269561964', '三个领导得敬你一杯', '2025-11-27 07:48:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1040, '测试1', '34269561964', '海绵宝宝嘛hhh', '2025-11-27 07:32:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1041, '测试1', '34269561964', '乐死我了', '2025-11-27 07:20:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1042, '测试1', '34269561964', '就这样', '2025-11-27 05:48:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1043, '测试1', '34269561964', '亚当能拍一千集', '2025-11-27 04:49:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1044, '测试1', '34269561964', '这能绷住的也是神人了', '2025-11-27 04:29:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1045, '测试1', '34269561964', '豪老师', '2025-11-27 03:00:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1046, '测试1', '34269561964', '吃什么！', '2025-11-27 02:49:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1047, '测试1', '34269561964', '蟹老板', '2025-11-27 02:46:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1048, '测试1', '34269561964', 'hhhhhhhhhhhh', '2025-11-27 01:51:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1049, '测试1', '34269561964', '哇，还有水淹七军', '2025-11-27 01:15:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1050, '测试1', '34269561964', '笑不活了', '2025-11-27 00:37:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1051, '测试1', '34269561964', '你这个小玊喝酒是不是还要打包剩酒？', '2025-11-27 00:36:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1052, '测试1', '34269561964', '这个酒，怎么喝！', '2025-11-27 00:16:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1053, '测试1', '34269561964', '究极手粘到一起的吗？', '2025-11-26 23:47:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1054, '测试1', '34269561964', '动作指导——乌鸦', '2025-11-26 23:12:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1055, '测试1', '34269561964', '从裤腿里掏的手机是吧', '2025-11-26 22:37:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1056, '测试1', '34269561964', '中间这瓶大一点黑一点', '2025-11-26 22:37:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1057, '测试1', '34269561964', '哲学家进餐问题', '2025-11-26 21:56:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1058, '测试1', '34269561964', '正manba型？', '2025-11-26 21:21:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1059, '测试1', '34269561964', '食物特写', '2025-11-26 20:48:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1060, '测试1', '34269561964', '2.5悟：....', '2025-11-26 20:28:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1061, '测试1', '34269561964', '手柄变手机的魔法牢大', '2025-11-26 20:25:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1062, '测试1', '34269561964', '黑手哥型', '2025-11-26 20:10:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1063, '测试1', '34269561964', '上分析天平', '2025-11-26 20:08:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1064, '测试1', '34269561964', '人才', '2025-11-26 19:24:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1065, '测试1', '34269561964', '谁就有酒喝', '2025-11-26 17:53:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1066, '测试1', '34269561964', '玉', '2025-11-26 17:17:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1067, '测试1', '34269561964', '过程平均', '2025-11-26 16:49:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1068, '测试1', '34269561964', '哈哈还哈哈', '2025-11-26 16:44:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1069, '测试1', '34269561964', '还有彩蛋', '2025-11-26 16:37:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1070, '测试1', '34269561964', '666游标卡尺', '2025-11-26 16:16:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1071, '测试1', '34269561964', '哪掏出来的？', '2025-11-26 15:36:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1072, '测试1', '34269561964', '这么带派', '2025-11-26 14:16:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1073, '测试1', '34269561964', '海绵宝宝！', '2025-11-28 14:30:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1074, '测试1', '34269561964', '谋牢大', '2025-11-28 13:25:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1075, '测试1', '34269561964', '泪如泉涌', '2025-11-28 13:08:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1076, '测试1', '34269561964', '销冠来了', '2025-11-28 13:01:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1077, '测试1', '34269561964', '我求你了', '2025-11-28 13:00:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1078, '测试1', '34269561964', '你这冰红茶冒热气呢', '2025-11-28 12:59:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1079, '测试1', '34269561964', '那就都别喝了！！', '2025-11-28 12:51:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1080, '测试1', '34269561964', '浙江口音', '2025-11-28 12:43:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1081, '测试1', '34269561964', '哈哈哈，这个是真没绷住', '2025-11-28 12:19:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1082, '测试1', '34269561964', '喝完最后那抬头一笑没绷住', '2025-11-28 12:13:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1083, '测试1', '34269561964', '曼巴被out了', '2025-11-28 12:12:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1084, '测试1', '34269561964', '！！！', '2025-11-28 12:12:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1085, '测试1', '34269561964', '窝囊组', '2025-11-28 12:11:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1086, '测试1', '34269561964', '？？？？？！！！！！', '2025-11-28 12:11:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1087, '测试1', '34269561964', '我超！谋科比！', '2025-11-28 12:10:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1088, '测试1', '34269561964', '尼罗河怪鸽', '2025-11-28 12:05:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1089, '测试1', '34269561964', '肘掉两个不就行了', '2025-11-28 12:05:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1090, '测试1', '34269561964', '哈啊哈', '2025-11-28 11:58:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1091, '测试1', '34269561964', '怎么还有四个威斯布鲁克？', '2025-11-28 11:56:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1092, '测试1', '34269561964', '自罚两杯，然后出去再拿', '2025-11-28 11:51:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1093, '测试1', '34269561964', '惩罚指肘击', '2025-11-28 11:48:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1094, '测试1', '34269561964', 'byd还没讲就起身走了', '2025-11-28 11:43:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1095, '测试1', '34269561964', '《刺豚》', '2025-11-28 11:34:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1096, '测试1', '34269561964', '一桃杀三士', '2025-11-28 11:00:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1097, '测试1', '34269561964', '水遁', '2025-11-28 10:56:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1098, '测试1', '34269561964', '两桃杀三士', '2025-11-28 10:54:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1099, '测试1', '34269561964', '这两瓶不是一天尿的', '2025-11-28 10:54:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1100, '测试1', '34269561964', '肘飞一个呗', '2025-11-28 10:48:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1101, '测试1', '34269561964', '《王霸》', '2025-11-28 10:30:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1102, '测试1', '34269561964', '难办？就别办了！', '2025-11-28 10:27:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1103, '测试1', '34269561964', '吃我一拳！', '2025-11-28 10:07:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1104, '测试1', '34269561964', '学会了', '2025-11-28 10:03:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1105, '测试1', '34269561964', '堪比卡提假死的顶级智斗', '2025-11-28 10:02:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1106, '测试1', '34269561964', '喝得完的有奖励，喝不完的有惩罚', '2025-11-28 09:34:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1107, '测试1', '34269561964', '还真是', '2025-11-28 09:27:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1108, '测试1', '34269561964', 'nmd', '2025-11-28 09:09:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1109, '测试1', '34269561964', '上来就没绷住', '2025-11-28 08:50:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1110, '测试1', '34269561964', '阿库娅', '2025-11-28 08:36:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1111, '测试1', '34269561964', '漫长的四分钟', '2025-11-28 08:35:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1112, '测试1', '34269561964', 'what is love', '2025-11-28 08:14:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1113, '测试1', '34269561964', '球在谁手里就肘击谁', '2025-11-28 07:52:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1114, '测试1', '34269561964', '我们不是来分两杯酒的吗', '2025-11-28 07:51:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1115, '测试1', '34269561964', '可爱死了', '2025-11-28 07:49:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1116, '测试1', '34269561964', '太tm搞笑了', '2025-11-28 07:39:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1117, '测试1', '34269561964', '肘击', '2025-11-28 07:14:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1118, '测试1', '34269561964', '我就问你够不够喝。', '2025-11-28 07:13:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1119, '测试1', '34269561964', '真难顶', '2025-11-28 06:56:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1120, '测试1', '34269561964', '鬼看条', '2025-11-28 06:42:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1121, '测试1', '34269561964', '酒不满大家都不满意', '2025-11-28 04:20:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1122, '测试1', '34269561964', '抢答肘一个', '2025-11-28 04:10:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1123, '测试1', '34269561964', '谋科比说是', '2025-11-28 03:03:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1124, '测试1', '34269561964', '999四根脚趾', '2025-11-28 02:53:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1125, '测试1', '34269561964', '兄弟，真得肘你', '2025-11-28 02:36:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1126, '测试1', '34269561964', '黑曼巴之毒', '2025-11-28 01:44:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1127, '测试1', '34269561964', '这个最难绷哈哈哈哈哈哈哈哈哈哈哈哈哈', '2025-11-28 01:37:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1128, '测试1', '34269561964', '嬉皮笑脸，故意的是吧', '2025-11-28 01:36:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1129, '测试1', '34269561964', '谋科比', '2025-11-28 01:35:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1130, '测试1', '34269561964', '最期待的一集', '2025-11-28 01:35:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1131, '测试1', '34269561964', '这个哈哈哈衣服绷不住了', '2025-11-28 01:33:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1132, '测试1', '34269561964', '牢总牢大梦幻联动', '2025-11-28 01:32:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1133, '测试1', '34269561964', '游标卡尺6', '2025-11-28 01:19:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1134, '测试1', '34269561964', '四个脚趾', '2025-11-28 01:14:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1135, '测试1', '34269561964', '这个牛啊', '2025-11-28 01:05:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1136, '测试1', '34269561964', '哈哈好', '2025-11-28 01:04:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1137, '测试1', '34269561964', '是我了', '2025-11-28 00:54:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1138, '测试1', '34269561964', '《哦》笑死', '2025-11-28 00:45:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1139, '测试1', '34269561964', '领导气笑了', '2025-11-28 00:29:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1140, '测试1', '34269561964', '依次泼在他们脸上，到最后一个人的时候对他说“算你走运”', '2025-11-28 00:27:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1141, '测试1', '34269561964', '健忘症', '2025-11-28 00:23:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1142, '测试1', '34269561964', '我去，不早说', '2025-11-28 00:22:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1143, '测试1', '34269561964', '666', '2025-11-28 00:21:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1144, '测试1', '34269561964', '电锯惊魂，你够了', '2025-11-28 00:10:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1145, '测试1', '34269561964', '哈哈，正常，你够了', '2025-11-28 00:09:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1146, '测试1', '34269561964', '4根脚趾', '2025-11-28 00:04:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1147, '测试1', '34269561964', '吗的笑死我了', '2025-11-28 00:03:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1148, '测试1', '34269561964', 'BYD游标卡尺量液体是吧', '2025-11-27 23:59:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1149, '测试1', '34269561964', '没说话就起来了说是', '2025-11-27 23:55:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1150, '测试1', '34269561964', '把其中一个肘飞', '2025-11-27 23:54:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1151, '测试1', '34269561964', '哇还有大逃杀', '2025-11-27 23:54:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1152, '测试1', '34269561964', '？？怎么说英文', '2025-11-27 23:51:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1153, '测试1', '34269561964', '6', '2025-11-27 23:51:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1154, '测试1', '34269561964', '四根脚趾，别问我为什么能注意到', '2025-11-27 23:50:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1155, '测试1', '34269561964', '坠机了', '2025-11-27 23:46:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1156, '测试1', '34269561964', '直接举报', '2025-11-27 23:38:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1157, '测试1', '34269561964', '三个王八两杯水，要喝的王八请张嘴', '2025-11-27 23:37:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1158, '测试1', '34269561964', '今日要闻', '2025-11-27 23:35:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1159, '测试1', '34269561964', '真三杯', '2025-11-27 23:25:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1160, '测试1', '34269561964', 'man', '2025-11-27 23:24:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1161, '测试1', '34269561964', '高情商', '2025-11-27 23:20:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1162, '测试1', '34269561964', '小馋猫', '2025-11-27 23:16:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1163, '测试1', '34269561964', '认错鸡急', '2025-11-27 23:16:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1164, '测试1', '34269561964', '太逆天了', '2025-11-27 23:15:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1165, '测试1', '34269561964', '游标卡尺合意味', '2025-11-27 23:13:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1166, '测试1', '34269561964', '哈哈哈啊哈', '2025-11-27 23:11:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1167, '测试1', '34269561964', '尿一杯就好了', '2025-11-27 23:08:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1168, '测试1', '34269561964', '谁想出来的 人才', '2025-11-27 23:04:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1169, '测试1', '34269561964', '兵者，诡道也', '2025-11-27 23:01:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1170, '测试1', '34269561964', '海胆球', '2025-11-27 23:00:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1171, '测试1', '34269561964', '调皮哈哈哈哈', '2025-11-27 22:53:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1172, '测试1', '34269561964', '简单，干掉一个不就是了(擦手', '2025-11-27 22:51:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1173, '测试1', '34269561964', '我绷不住了', '2025-11-27 22:45:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1174, '测试1', '34269561964', '666领导坠机了', '2025-11-27 22:44:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1175, '测试1', '34269561964', '再发找人弄你', '2025-11-27 22:43:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1176, '测试1', '34269561964', '量了个寂寞', '2025-11-27 22:35:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1177, '测试1', '34269561964', '游标卡尺没绷住', '2025-11-27 22:34:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1178, '测试1', '34269561964', '前面的，你再这样我就给三国杀打好评。', '2025-11-27 22:20:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1179, '测试1', '34269561964', '4个脚趾', '2025-11-27 22:10:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1180, '测试1', '34269561964', '超雄科比', '2025-11-27 22:10:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1181, '测试1', '34269561964', '合理密植', '2025-11-27 21:59:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1182, '测试1', '34269561964', '这是乌鸦型', '2025-11-27 21:59:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1183, '测试1', '34269561964', '“毁天灭地！”', '2025-11-27 21:59:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1184, '测试1', '34269561964', '皮得一', '2025-11-27 21:59:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1185, '测试1', '34269561964', '再倒一杯', '2025-11-27 21:51:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1186, '测试1', '34269561964', '全部自己喝', '2025-11-27 21:48:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1187, '测试1', '34269561964', '黑曼巴毒蛇', '2025-11-27 21:48:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1188, '测试1', '34269561964', '偷喝了', '2025-11-27 21:44:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1189, '测试1', '34269561964', '有个瓶盖有个再来一瓶', '2025-11-27 21:44:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1190, '测试1', '34269561964', '那我问你', '2025-11-27 21:43:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1191, '测试1', '34269561964', '左边一瓶新鲜尿，右边是放了三天的尿', '2025-11-27 21:41:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1192, '测试1', '34269561964', 'this is my house！', '2025-11-27 21:38:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1193, '测试1', '34269561964', '那还说啥，直接悍跳预言家啊', '2025-11-27 21:38:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1194, '测试1', '34269561964', '领导：byd一直在挑衅我', '2025-11-27 21:35:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1195, '测试1', '34269561964', '阿巴阿巴', '2025-11-27 21:23:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1196, '测试1', '34269561964', '办不了，那就别办了', '2025-11-27 21:16:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1197, '测试1', '34269561964', '皮肤好多啊喂', '2025-11-27 21:15:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1198, '测试1', '34269561964', '阿帕茶', '2025-11-27 21:15:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1199, '测试1', '34269561964', '别吊死在公司门口', '2025-11-27 21:13:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1200, '测试1', '34269561964', '这我学集贸啊', '2025-11-27 21:12:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1201, '测试1', '34269561964', '主公何故发笑', '2025-11-27 21:12:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1202, '测试1', '34269561964', '诗人？', '2025-11-27 21:10:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1203, '测试1', '34269561964', '我给你们哭一杯出来', '2025-11-27 21:09:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1204, '测试1', '34269561964', '水浅王八多，遍地是大哥', '2025-11-27 21:09:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1205, '测试1', '34269561964', '罗德Man！', '2025-11-27 21:00:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1206, '测试1', '34269561964', '哈哈，这个', '2025-11-27 20:49:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1207, '测试1', '34269561964', '一杯杀三（波）士', '2025-11-27 20:49:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1208, '测试1', '34269561964', '江浙优秀传统文化', '2025-11-27 20:47:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1209, '测试1', '34269561964', '我要喝中间黑色这杯', '2025-11-27 20:47:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1210, '测试1', '34269561964', '我的悲伤是水做的，水做的', '2025-11-27 20:45:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1211, '测试1', '34269561964', '你量你嘛呢', '2025-11-27 20:44:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1212, '测试1', '34269561964', '这个是我了', '2025-11-27 20:34:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1213, '测试1', '34269561964', '刺球', '2025-11-27 20:26:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1214, '测试1', '34269561964', '打死一个领导', '2025-11-27 20:24:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1215, '测试1', '34269561964', '难办，那就别办喽！', '2025-11-27 20:21:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1216, '测试1', '34269561964', '建议配上饥荒战斗曲食用', '2025-11-27 20:16:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1217, '测试1', '34269561964', '智斗', '2025-11-27 20:12:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1218, '测试1', '34269561964', '这不是有第三个杯子…', '2025-11-27 20:08:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1219, '测试1', '34269561964', '一个杯子你量个蛋啊', '2025-11-27 20:06:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1220, '测试1', '34269561964', '最幻想的一集', '2025-11-27 19:43:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1221, '测试1', '34269561964', '二酒杀三士', '2025-11-27 19:42:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1222, '测试1', '34269561964', '斩矛大力哥曼巴', '2025-11-27 19:40:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1223, '测试1', '34269561964', '细节四根脚趾', '2025-11-27 19:31:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1224, '测试1', '34269561964', '二酒杀三佬', '2025-11-27 19:29:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1225, '测试1', '34269561964', '老大太调皮了', '2025-11-27 19:25:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1226, '测试1', '34269561964', '全喝了说没有', '2025-11-27 19:24:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1227, '测试1', '34269561964', 'byd用游标卡尺精确是吧', '2025-11-27 19:23:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1228, '测试1', '34269561964', '这个是登Du A郎', '2025-11-27 19:22:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1229, '测试1', '34269561964', '领导:manba谁找我', '2025-11-27 19:21:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1230, '测试1', '34269561964', '假动作', '2025-11-27 19:20:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1231, '测试1', '34269561964', '问题是，我只准备了一桌饭，却来了两桌客人', '2025-11-27 19:19:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1232, '测试1', '34269561964', '细说惩罚', '2025-11-27 19:09:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1233, '测试1', '34269561964', '肘击一个', '2025-11-27 19:09:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1234, '测试1', '34269561964', '野', '2025-11-27 19:07:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1235, '测试1', '34269561964', '牢大看你了', '2025-11-27 19:02:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1236, '测试1', '34269561964', '我是晏婴', '2025-11-27 19:02:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1237, '测试1', '34269561964', '是液体所以要用游的对吧', '2025-11-27 18:55:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1238, '测试1', '34269561964', '吓出母语', '2025-11-27 18:49:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1239, '测试1', '34269561964', '牢秦你虾仁', '2025-11-27 18:48:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1240, '测试1', '34269561964', '这简直就是我', '2025-11-27 18:46:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1241, '测试1', '34269561964', '焦急', '2025-11-27 18:43:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1242, '测试1', '34269561964', '哲学家晚餐这一块', '2025-11-27 18:43:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1243, '测试1', '34269561964', '参考二桃杀三士', '2025-11-27 18:37:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1244, '测试1', '34269561964', '草', '2025-11-27 18:34:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1245, '测试1', '34269561964', '二酒杀三导', '2025-11-27 18:33:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1246, '测试1', '34269561964', '儿', '2025-11-27 18:33:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1247, '测试1', '34269561964', '潮锤了', '2025-11-27 18:32:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1248, '测试1', '34269561964', '我准备了一桌饭，来了两桌的人，这个饭怎么吃？', '2025-11-27 18:30:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1249, '测试1', '34269561964', '浇它们头上', '2025-11-27 18:30:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1250, '测试1', '34269561964', '強姦犯', '2025-11-27 18:25:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1251, '测试1', '34269561964', '此处四个脚趾', '2025-11-27 18:23:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1252, '测试1', '34269561964', '好，好好猜疑链开始了。', '2025-11-27 18:20:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1253, '测试1', '34269561964', '球衣细节kkb', '2025-11-27 18:17:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1254, '测试1', '34269561964', '没事啊小科快起来吧', '2025-11-27 18:15:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1255, '测试1', '34269561964', '给牢大学到国粹了', '2025-11-27 18:14:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1256, '测试1', '34269561964', '单鞭酒', '2025-11-27 18:13:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1257, '测试1', '34269561964', '这句是双关 有地位的意思', '2025-11-27 18:02:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1258, '测试1', '34269561964', '手机从鞋子里掏出来', '2025-11-27 18:01:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1259, '测试1', '34269561964', '神人', '2025-11-27 17:59:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1260, '测试1', '34269561964', '塔吊底下小饮料', '2025-11-27 17:54:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1261, '测试1', '34269561964', '超雄型', '2025-11-27 17:51:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1262, '测试1', '34269561964', '艹，太好笑了哈哈哈哈', '2025-11-27 17:46:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1263, '测试1', '34269561964', '还是东北口音', '2025-11-27 17:46:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1264, '测试1', '34269561964', '自己喝了', '2025-11-27 17:43:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1265, '测试1', '34269561964', '肘死一个就好了', '2025-11-27 17:31:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1266, '测试1', '34269561964', '哈哈哈哈哈哈哈哈哈哈', '2025-11-27 17:25:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1267, '测试1', '34269561964', '你这量的诗人啊', '2025-11-27 17:23:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1268, '测试1', '34269561964', '这个吊', '2025-11-27 17:20:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1269, '测试1', '34269561964', '山东？', '2025-11-27 17:19:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1270, '测试1', '34269561964', '瓦还有牢大狱卒', '2025-11-27 17:17:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1271, '测试1', '34269561964', '砍死一个，吓跑两个，独占两杯酒', '2025-11-27 17:15:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1272, '测试1', '34269561964', '惩罚是持矢', '2025-11-27 17:14:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1273, '测试1', '34269561964', '詹姆斯行为', '2025-11-27 17:11:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1274, '测试1', '34269561964', '脚：别看我了呗', '2025-11-27 17:05:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1275, '测试1', '34269561964', '这下够喝了', '2025-11-27 16:50:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1276, '测试1', '34269561964', '哈哈哈g', '2025-11-27 16:44:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1277, '测试1', '34269561964', '打一架，谁赢了谁喝', '2025-11-27 16:38:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1278, '测试1', '34269561964', '难办？干脆别办好了，掀桌子', '2025-11-27 16:35:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1279, '测试1', '34269561964', '衣服有格调', '2025-11-27 16:19:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1280, '测试1', '34269561964', '牢大专武', '2025-11-27 16:18:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1281, '测试1', '34269561964', '我全干了', '2025-11-27 16:15:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1282, '测试1', '34269561964', '我要笑死了', '2025-11-27 16:02:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1283, '测试1', '34269561964', '满墙忠烈', '2025-11-27 15:58:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1284, '测试1', '34269561964', '没有人类了', '2025-11-27 15:57:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1285, '测试1', '34269561964', '带派不？', '2025-11-27 15:55:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1286, '测试1', '34269561964', '我求你了求也没用我求你了', '2025-11-27 15:48:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1287, '测试1', '34269561964', '二桃杀三士这样量有啥意义', '2025-11-27 15:43:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1288, '测试1', '34269561964', '安卓水', '2025-11-27 15:43:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1289, '测试1', '34269561964', '笑死我了草', '2025-11-27 15:38:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1290, '测试1', '34269561964', '你踏马为啥为啥不能准备三杯', '2025-11-27 15:37:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1291, '测试1', '34269561964', '我不行了。', '2025-11-27 15:35:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1292, '测试1', '34269561964', '肘死一个', '2025-11-27 15:31:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1293, '测试1', '34269561964', '哈哈', '2025-11-27 15:18:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1294, '测试1', '34269561964', '让他们滚', '2025-11-27 15:17:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1295, '测试1', '34269561964', '大逃杀', '2025-11-27 15:09:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1296, '测试1', '34269561964', '从哪掏出来的', '2025-11-27 14:57:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1297, '测试1', '34269561964', '少跟脚趾诶，喂', '2025-11-27 14:53:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1298, '测试1', '34269561964', '大阪烤肉这一块', '2025-11-27 14:51:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1299, '测试1', '34269561964', '到这真绷不住了', '2025-11-27 14:49:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1300, '测试1', '34269561964', '？？', '2025-11-27 14:35:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1301, '测试1', '34269561964', '我是平局n型', '2025-11-27 14:35:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1302, '测试1', '34269561964', '肘死俩不就好了吗', '2025-11-27 14:30:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1303, '测试1', '34269561964', '尿酒', '2025-11-27 14:27:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1304, '测试1', '34269561964', '琉球', '2025-11-27 14:25:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1305, '测试1', '34269561964', '美式', '2025-11-27 14:24:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1306, '测试1', '34269561964', 'manba什么时候这么软弱了', '2025-11-27 14:23:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1307, '测试1', '34269561964', '肘击掉一个领导就行了', '2025-11-27 14:21:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1308, '测试1', '34269561964', '衣服上应该是强健或者兴清', '2025-11-27 14:18:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1309, '测试1', '34269561964', '嘿↓嘿↑', '2025-11-27 14:17:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1310, '测试1', '34269561964', '浮空杯', '2025-11-27 14:15:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1311, '测试1', '34269561964', '牛魔的', '2025-11-27 14:12:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1312, '测试1', '34269561964', '笑出鹅叫', '2025-11-27 14:11:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1313, '测试1', '34269561964', '大力王套装', '2025-11-27 13:48:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1314, '测试1', '34269561964', '富豪穿搭', '2025-11-27 13:43:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1315, '测试1', '34269561964', '超雄型科比', '2025-11-27 13:38:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1316, '测试1', '34269561964', '两杯杀三猪', '2025-11-27 13:35:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1317, '测试1', '34269561964', '哇，双马尾', '2025-11-27 13:28:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1318, '测试1', '34269561964', '末日铁拳空手道', '2025-11-27 13:24:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1319, '测试1', '34269561964', '像詹姆斯说的话', '2025-11-27 13:17:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1320, '测试1', '34269561964', '詹姆斯太牛了', '2025-11-27 13:17:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1321, '测试1', '34269561964', '勒布朗的处理方式', '2025-11-27 13:16:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1322, '测试1', '34269561964', '像是詹姆斯会说的话', '2025-11-27 13:16:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1323, '测试1', '34269561964', '什么惩罚', '2025-11-27 13:15:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1324, '测试1', '34269561964', '说妙的和这个真行的是人类吗？', '2025-11-27 13:14:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1325, '测试1', '34269561964', '焦！', '2025-11-27 13:14:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1326, '测试1', '34269561964', '我', '2025-11-27 13:14:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1327, '测试1', '34269561964', '你这个篮球里有多少弹簧', '2025-11-27 13:13:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1328, '测试1', '34269561964', '吸管', '2025-11-27 13:13:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1329, '测试1', '34269561964', '不准看脚', '2025-11-27 13:12:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1330, '测试1', '34269561964', '那很奖励了', '2025-11-27 13:10:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1331, '测试1', '34269561964', '肘击一个就可以了', '2025-11-27 13:07:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1332, '测试1', '34269561964', '绝命毒师型', '2025-11-27 13:04:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1333, '测试1', '34269561964', '干掉一个，剩下的自己会唱', '2025-11-27 12:59:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1334, '测试1', '34269561964', '巴斯特狂喜', '2025-11-27 12:59:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1335, '测试1', '34269561964', '堪比忌炎撤离战场', '2025-11-27 12:56:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1336, '测试1', '34269561964', '尼玛，笑出声了', '2025-11-27 12:50:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1337, '测试1', '34269561964', '够了够了', '2025-11-27 12:48:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1338, '测试1', '34269561964', '两杯纱三领导！', '2025-11-27 12:47:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1339, '测试1', '34269561964', 'bro，你才是来者', '2025-11-27 12:47:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1340, '测试1', '34269561964', '哈哈哈哈哈哈哈绷不住了', '2025-11-27 12:46:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1341, '测试1', '34269561964', '哈基米哈气了', '2025-11-27 12:46:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1342, '测试1', '34269561964', '过于超雄', '2025-11-27 12:46:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1343, '测试1', '34269561964', '该交窝囊费了', '2025-11-27 12:44:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1344, '测试1', '34269561964', '反客为主', '2025-11-27 12:39:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1345, '测试1', '34269561964', '这波植物人才能绷住', '2025-11-27 12:36:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1346, '测试1', '34269561964', '原来是你害的', '2025-11-27 12:34:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1347, '测试1', '34269561964', '杀一个当下酒菜', '2025-11-27 12:31:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1348, '测试1', '34269561964', '亲自制作一杯迎宾酒', '2025-11-27 12:25:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1349, '测试1', '34269561964', '肘四一个', '2025-11-27 12:24:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1350, '测试1', '34269561964', '惩罚 指肘击', '2025-11-27 12:15:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1351, '测试1', '34269561964', '《爱喝不喝》', '2025-11-27 12:11:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1352, '测试1', '34269561964', '难搞哦', '2025-11-27 12:08:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1353, '测试1', '34269561964', 'der包附体了', '2025-11-27 12:03:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1354, '测试1', '34269561964', '添彩', '2025-11-27 12:00:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1355, '测试1', '34269561964', '黑嘴嘴比比上', '2025-11-27 11:59:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1356, '测试1', '34269561964', '骗你的不是冰红茶，是老大的今夜', '2025-11-27 11:58:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1357, '测试1', '34269561964', '还是国乔哈哈', '2025-11-27 11:57:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1358, '测试1', '34269561964', 'man!', '2025-11-27 11:52:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1359, '测试1', '34269561964', '可以哟', '2025-11-27 11:48:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1360, '测试1', '34269561964', '不行了笑死我了', '2025-11-27 11:48:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1361, '测试1', '34269561964', '肘一个就行', '2025-11-27 11:47:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1362, '测试1', '34269561964', '这个真受不了，笑死我了。', '2025-11-27 11:44:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1363, '测试1', '34269561964', '真有毛病', '2025-11-27 11:42:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1364, '测试1', '34269561964', '骗吃骗喝', '2025-11-27 11:36:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1365, '测试1', '34269561964', '肘诗一个就好了', '2025-11-27 11:34:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1366, '测试1', '34269561964', '大虚空抓阄。', '2025-11-27 11:34:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1367, '测试1', '34269561964', '那不就是不想喝咯', '2025-11-27 11:32:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1368, '测试1', '34269561964', '晏子二桃杀三士，牢大二酒策三导', '2025-11-27 11:30:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1369, '测试1', '34269561964', '肘死一个剩两个。', '2025-11-27 11:28:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1370, '测试1', '34269561964', '让你指出来不就完蛋了', '2025-11-27 11:13:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1371, '测试1', '34269561964', '图里琛', '2025-11-27 11:13:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1372, '测试1', '34269561964', '谋曼巴', '2025-11-27 11:12:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1373, '测试1', '34269561964', '肘飞一个省两个', '2025-11-27 11:04:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1374, '测试1', '34269561964', '这个人才', '2025-11-27 11:04:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1375, '测试1', '34269561964', '巴斯特狗野', '2025-11-27 11:04:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1376, '测试1', '34269561964', '打篮球的手确实大，一只手抓两酒杯', '2025-11-27 10:56:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1377, '测试1', '34269561964', '细节无形的大手', '2025-11-27 10:53:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1378, '测试1', '34269561964', 'oh captain my captain', '2025-11-27 10:52:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1379, '测试1', '34269561964', '并非是水', '2025-11-27 10:50:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1380, '测试1', '34269561964', '这招不好，还要提前买王八', '2025-11-27 10:47:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1381, '测试1', '34269561964', '最支持的一集', '2025-11-27 10:43:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1382, '测试1', '34269561964', '一酒杀三登', '2025-11-27 10:35:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1383, '测试1', '34269561964', '玉竹', '2025-11-27 10:31:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1384, '测试1', '34269561964', '直接不办', '2025-11-27 10:31:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1385, '测试1', '34269561964', '难办，那就别办了！', '2025-11-27 10:28:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1386, '测试1', '34269561964', '飞舞牢大', '2025-11-27 10:27:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1387, '测试1', '34269561964', '桌上怎么还有四只king？？', '2025-11-27 10:25:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1388, '测试1', '34269561964', '经典弧海', '2025-11-27 10:24:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1389, '测试1', '34269561964', '连肘3个，自己喝两杯', '2025-11-27 10:20:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1390, '测试1', '34269561964', '随身这一块', '2025-11-27 10:19:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1391, '测试1', '34269561964', '洛杉矶口音太搞了', '2025-11-27 10:17:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1392, '测试1', '34269561964', '还有谋科比', '2025-11-27 10:16:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1393, '测试1', '34269561964', 'THIS IS MY', '2025-11-27 10:10:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1394, '测试1', '34269561964', '水浅王八多', '2025-11-27 10:02:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1395, '测试1', '34269561964', '砍死一个 剩下两个一人一杯', '2025-11-27 09:52:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1396, '测试1', '34269561964', '这是人？', '2025-11-27 09:42:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1397, '测试1', '34269561964', '睡着了', '2025-11-27 09:36:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1398, '测试1', '34269561964', '怎么还有三分钟啊', '2025-11-27 09:35:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1399, '测试1', '34269561964', '搞个鱼头朝向仪不就好了吗', '2025-11-27 09:33:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1400, '测试1', '34269561964', '西湖水我的泪', '2025-11-27 09:29:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1401, '测试1', '34269561964', '并非篮球', '2025-11-27 09:16:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1402, '测试1', '34269561964', '打死一个', '2025-11-27 09:16:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1403, '测试1', '34269561964', '我还以为是杀掉一个，就一人一杯了', '2025-11-27 09:09:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1404, '测试1', '34269561964', '绝逼高情商', '2025-11-27 09:07:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1405, '测试1', '34269561964', '这个还可以', '2025-11-27 09:05:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1406, '测试1', '34269561964', '难办就别办了？', '2025-11-27 09:03:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1407, '测试1', '34269561964', '好', '2025-11-27 09:01:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1408, '测试1', '34269561964', '玩高达者，我无不蔑视DOGE', '2025-11-27 09:00:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1409, '测试1', '34269561964', '科朝先？', '2025-11-27 08:47:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1410, '测试1', '34269561964', '符合人设 肘不开舱门的肺雾', '2025-11-27 08:37:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1411, '测试1', '34269561964', '老大被玩坏了', '2025-11-27 08:34:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1412, '测试1', '34269561964', '谋科比！', '2025-11-27 08:26:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1413, '测试1', '34269561964', '留着你还有用', '2025-11-27 08:23:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1414, '测试1', '34269561964', '在会议室还带头盔的牢大是屑', '2025-11-27 08:19:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1415, '测试1', '34269561964', '奖励说完了？惩罚呢？', '2025-11-27 08:04:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1416, '测试1', '34269561964', '沈腾', '2025-11-27 08:04:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1417, '测试1', '34269561964', '太简单了，肘死一个领导，剩下的就能平分了', '2025-11-27 07:50:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1418, '测试1', '34269561964', '先肘击一个', '2025-11-27 07:50:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1419, '测试1', '34269561964', '我就尖怎么了', '2025-11-27 07:50:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1420, '测试1', '34269561964', '我靠玉竹', '2025-11-27 07:40:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1421, '测试1', '34269561964', '随机肘倒一个就行了', '2025-11-27 07:36:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1422, '测试1', '34269561964', '自产自销', '2025-11-27 07:29:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1423, '测试1', '34269561964', '《三瓶冰红茶》', '2025-11-27 07:20:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1424, '测试1', '34269561964', '还有开白', '2025-11-27 07:14:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1425, '测试1', '34269561964', '每位领导分得2/3杯水', '2025-11-27 06:57:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1426, '测试1', '34269561964', '二水杀三导', '2025-11-27 06:53:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1427, '测试1', '34269561964', '《教学亡子》', '2025-11-27 06:51:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1428, '测试1', '34269561964', '细节门被肘烂了', '2025-11-27 06:37:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1429, '测试1', '34269561964', '第一个就绷不住了', '2025-11-27 06:36:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1430, '测试1', '34269561964', '黑人牙膏', '2025-11-27 06:32:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1431, '测试1', '34269561964', '跟个人机一样', '2025-11-27 06:29:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1432, '测试1', '34269561964', '赛博永生', '2025-11-27 06:15:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1433, '测试1', '34269561964', '超雄这块', '2025-11-27 06:14:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1434, '测试1', '34269561964', '23333333', '2025-11-27 06:04:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1435, '测试1', '34269561964', '肘击领导', '2025-11-27 06:01:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1436, '测试1', '34269561964', '这两杯还是料酒啊', '2025-11-27 05:58:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1437, '测试1', '34269561964', '好好好就这个', '2025-11-27 05:35:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1438, '测试1', '34269561964', '肘晕两个，然后跟剩下的干杯', '2025-11-27 05:11:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1439, '测试1', '34269561964', '大四一个', '2025-11-27 05:00:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1440, '测试1', '34269561964', '游标卡尺跟量杯怎么出现在一起的', '2025-11-27 04:52:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1441, '测试1', '34269561964', '绷', '2025-11-27 04:51:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1442, '测试1', '34269561964', '把一个打死就少准备一份了，全部打死就不用准备了', '2025-11-27 04:46:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1443, '测试1', '34269561964', '6666', '2025-11-27 04:38:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1444, '测试1', '34269561964', '哦对的对的', '2025-11-27 04:31:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1445, '测试1', '34269561964', '请他们坐直升机', '2025-11-27 04:30:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1446, '测试1', '34269561964', '只有强者可以饮酒', '2025-11-27 03:56:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1447, '测试1', '34269561964', '看完了没记捡', '2025-11-27 03:51:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1448, '测试1', '34269561964', '你这TM是海胆吧', '2025-11-27 03:48:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1449, '测试1', '34269561964', 'mad，大晚上笑得我肚子疼', '2025-11-27 03:47:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1450, '测试1', '34269561964', '你猜水是从哪流的', '2025-11-27 03:46:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1451, '测试1', '34269561964', '钟离假死', '2025-11-27 03:43:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1452, '测试1', '34269561964', 'Qu', '2025-11-27 03:39:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1453, '测试1', '34269561964', 'p', '2025-11-27 03:38:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1454, '测试1', '34269561964', '怎么没完没了了', '2025-11-27 03:37:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1455, '测试1', '34269561964', '一杯都不给', '2025-11-27 03:32:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1456, '测试1', '34269561964', '太难崩了', '2025-11-27 03:16:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1457, '测试1', '34269561964', '《肘门而入》', '2025-11-27 03:16:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1458, '测试1', '34269561964', '还有双马尾', '2025-11-27 03:06:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1459, '测试1', '34269561964', '我真笑了', '2025-11-27 03:02:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1460, '测试1', '34269561964', 'fw', '2025-11-27 03:00:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1461, '测试1', '34269561964', '细思在哪', '2025-11-27 02:50:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1462, '测试1', '34269561964', '狼人杀', '2025-11-27 02:48:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1463, '测试1', '34269561964', '肘死一个就够了', '2025-11-27 02:33:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1464, '测试1', '34269561964', '哈哈哈哈哈哈哈哈哈哈哈哈', '2025-11-27 02:31:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1465, '测试1', '34269561964', '12-277722722272。227272777722》27722727277272、7772777222727722.77', '2025-11-27 02:28:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1466, '测试1', '34269561964', '这是尿吗？', '2025-11-27 02:21:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1467, '测试1', '34269561964', '这个我会，把每个领导分成2份，一共6份，每3份一杯酒', '2025-11-27 02:10:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1468, '测试1', '34269561964', '这个笑死我了', '2025-11-27 01:53:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1469, '测试1', '34269561964', '这个不行，他是下属，没有资格发起游戏', '2025-11-27 01:47:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1470, '测试1', '34269561964', '杀一个领导', '2025-11-27 01:43:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1471, '测试1', '34269561964', 'j', '2025-11-27 01:40:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1472, '测试1', '34269561964', '你滚。', '2025-11-27 01:40:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1473, '测试1', '34269561964', '配点烧烤老鹰更好', '2025-11-27 01:32:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1474, '测试1', '34269561964', '焦炭布莱恩特', '2025-11-27 01:14:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1475, '测试1', '34269561964', '跑得没那么慢', '2025-11-27 01:13:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1476, '测试1', '34269561964', '这很诡异你知道吗。', '2025-11-27 01:09:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1477, '测试1', '34269561964', '何意味。', '2025-11-27 01:09:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1478, '测试1', '34269561964', '四根脚趾', '2025-11-27 01:07:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1479, '测试1', '34269561964', '我喝', '2025-11-27 00:55:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1480, '测试1', '34269561964', '这个草笑死我了', '2025-11-27 00:51:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1481, '测试1', '34269561964', '只有四根脚趾头', '2025-11-27 00:49:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1482, '测试1', '34269561964', '南京曼巴', '2025-11-27 00:46:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1483, '测试1', '34269561964', '水少王八多啊', '2025-11-27 00:37:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1484, '测试1', '34269561964', '这个也是老师', '2025-11-27 00:25:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1485, '测试1', '34269561964', 'MAN！', '2025-11-27 00:21:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1486, '测试1', '34269561964', '嘿，领导们看我表演一口两杯酒', '2025-11-27 00:19:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1487, '测试1', '34269561964', '路边了', '2025-11-27 00:14:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1488, '测试1', '34269561964', '做成标本是吧', '2025-11-27 00:10:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1489, '测试1', '34269561964', '666智斗番', '2025-11-27 00:09:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1490, '测试1', '34269561964', '笑傻了', '2025-11-27 00:09:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1491, '测试1', '34269561964', '空手道铁拳', '2025-11-27 00:09:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1492, '测试1', '34269561964', 'man！', '2025-11-27 00:09:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1493, '测试1', '34269561964', '肘倒一个', '2025-11-27 00:04:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1494, '测试1', '34269561964', '从鞋里拿手机', '2025-11-27 00:02:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1495, '测试1', '34269561964', 'sspa', '2025-11-26 23:59:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1496, '测试1', '34269561964', 'ft', '2025-11-26 23:58:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1497, '测试1', '34269561964', '门板OUT', '2025-11-26 23:57:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1498, '测试1', '34269561964', '这个真不行了', '2025-11-26 23:55:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1499, '测试1', '34269561964', '实在找不到杯子就毁灭全世界', '2025-11-26 23:53:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1500, '测试1', '34269561964', '下酒菜这一块', '2025-11-26 23:48:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1501, '测试1', '34269561964', '高', '2025-11-26 23:45:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1502, '测试1', '34269561964', 'byd还掺水了是吧', '2025-11-26 23:39:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1503, '测试1', '34269561964', '这是真牛逼', '2025-11-26 23:38:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1504, '测试1', '34269561964', '谋科比都来了', '2025-11-26 23:34:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1505, '测试1', '34269561964', '武将来了', '2025-11-26 23:33:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1506, '测试1', '34269561964', '你不会以为这是眼泪吧', '2025-11-26 23:22:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1507, '测试1', '34269561964', '还真的是多', '2025-11-26 23:20:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1508, '测试1', '34269561964', '你看，又跳', '2025-11-26 23:20:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1509, '测试1', '34269561964', '肘击他们（即答）', '2025-11-26 23:18:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1510, '测试1', '34269561964', '真踏马孙子', '2025-11-26 23:16:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1511, '测试1', '34269561964', '晕倒', '2025-11-26 23:15:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1512, '测试1', '34269561964', '大力王？', '2025-11-26 23:11:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1513, '测试1', '34269561964', '666黑曼巴蛇', '2025-11-26 23:07:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1514, '测试1', '34269561964', '脚滑的小子', '2025-11-26 23:06:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1515, '测试1', '34269561964', '肘跑一个就解决了', '2025-11-26 23:05:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1516, '测试1', '34269561964', '换我我也跑', '2025-11-26 23:00:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1517, '测试1', '34269561964', '这不是榴莲吗', '2025-11-26 22:57:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1518, '测试1', '34269561964', '你这飞舞不了一点', '2025-11-26 22:56:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1519, '测试1', '34269561964', '这居然有四分钟', '2025-11-26 22:42:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1520, '测试1', '34269561964', '不是容量瓶？', '2025-11-26 22:31:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1521, '测试1', '34269561964', '杀一个', '2025-11-26 22:29:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1522, '测试1', '34269561964', '怎么只有四根脚趾', '2025-11-26 22:24:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1523, '测试1', '34269561964', '肘飞一个就好了', '2025-11-26 22:23:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1524, '测试1', '34269561964', '妈妈', '2025-11-26 22:15:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1525, '测试1', '34269561964', '是我', '2025-11-26 22:00:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1526, '测试1', '34269561964', '最搞笑！', '2025-11-26 21:57:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1527, '测试1', '34269561964', '钟离假死就比这个强一点 可见水平之高', '2025-11-26 21:56:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1528, '测试1', '34269561964', 'hahah', '2025-11-26 21:53:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1529, '测试1', '34269561964', '两酒杀三导', '2025-11-26 21:52:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1530, '测试1', '34269561964', '数学亡子', '2025-11-26 21:52:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1531, '测试1', '34269561964', '四趾牢大', '2025-11-26 21:51:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1532, '测试1', '34269561964', '都tm别喝', '2025-11-26 21:35:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1533, '测试1', '34269561964', 'Man', '2025-11-26 21:25:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1534, '测试1', '34269561964', '弹幕乱酵的我曹斯腻m斯篝避棍屈斯斯避皖异曹腻m避棍屈斯棍屈斯斯篝避曹斯腻m棍屈斯棍屈斯斯篝避棍屈斯斯避棍屈斯屈斯屈斯棍屈斯屈斯屈斯屈斯', '2025-11-26 21:16:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1535, '测试1', '34269561964', '我勒个2042', '2025-11-26 21:14:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1536, '测试1', '34269561964', '过来刁难科比来了', '2025-11-26 21:14:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1537, '测试1', '34269561964', '宝宝们，表现要吃肘击哦', '2025-11-26 21:12:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1538, '测试1', '34269561964', '二酒杀三领导', '2025-11-26 21:08:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1539, '测试1', '34269561964', '都别喝了', '2025-11-26 21:01:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1540, '测试1', '34269561964', '美式在哪', '2025-11-26 21:00:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1541, '测试1', '34269561964', '肘飞一个不就正好了吗', '2025-11-26 20:58:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1542, '测试1', '34269561964', '我真求你了', '2025-11-26 20:56:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1543, '测试1', '34269561964', '小老板搞的不丑', '2025-11-26 20:42:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1544, '测试1', '34269561964', '猜到了', '2025-11-26 20:41:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1545, '测试1', '34269561964', '这我真没绷住', '2025-11-26 20:40:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1546, '测试1', '34269561964', '海胆', '2025-11-26 20:36:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1547, '测试1', '34269561964', '放中间', '2025-11-26 20:33:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1548, '测试1', '34269561964', '惩罚是肘击吗', '2025-11-26 20:32:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1549, '测试1', '34269561964', '爽朗的笑声', '2025-11-26 20:32:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1550, '测试1', '34269561964', '咚咚咚', '2025-11-26 20:31:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1551, '测试1', '34269561964', '肘死一个是吧', '2025-11-26 20:31:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1552, '测试1', '34269561964', '想学', '2025-11-26 20:31:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1553, '测试1', '34269561964', '曼巴out', '2025-11-26 20:29:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1554, '测试1', '34269561964', '再去拿杯冰红茶', '2025-11-26 20:27:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1555, '测试1', '34269561964', '榴莲', '2025-11-26 20:20:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1556, '测试1', '34269561964', '领导没这么缺酒喝，他们只会事后给你穿小鞋', '2025-11-26 20:18:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1557, '测试1', '34269561964', '遗照', '2025-11-26 20:17:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1558, '测试1', '34269561964', '不许上桌喝酒', '2025-11-26 20:17:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1559, '测试1', '34269561964', '怎么拿个河豚', '2025-11-26 20:17:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1560, '测试1', '34269561964', '好漫长', '2025-11-26 20:16:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1561, '测试1', '34269561964', '好剧本', '2025-11-26 20:16:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1562, '测试1', '34269561964', '？？？', '2025-11-26 20:15:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1563, '测试1', '34269561964', '让他们比功劳，功劳大的喝酒。然后他们就会自相残杀或者羞愧自杀。', '2025-11-26 20:15:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1564, '测试1', '34269561964', '加入汽油', '2025-11-26 20:15:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1565, '测试1', '34269561964', '还有威少', '2025-11-26 20:14:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1566, '测试1', '34269561964', 'hhh', '2025-11-26 20:06:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1567, '测试2', '34292041176', '直接喊“有头的都是曹操”！', '2025-11-27 12:14:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1568, '测试2', '34292041176', '《小伙子有鹰眼的眼睛》', '2025-11-27 12:49:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1569, '测试2', '34292041176', '懂了给神曹操再加个马术', '2025-11-27 12:10:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1570, '测试2', '34292041176', '下手没那么轻', '2025-11-27 13:25:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1571, '测试2', '34292041176', '《抓曹操，军旗蒙面的是曹操》', '2025-11-27 16:04:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1572, '测试2', '34292041176', 'infp一出来没绷住', '2025-11-27 12:05:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1573, '测试2', '34292041176', '《不管怎么伪装自己还是同样的暴露》', '2025-11-27 12:50:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1574, '测试2', '34292041176', '有脑袋的是曹操（', '2025-11-27 12:22:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1575, '测试2', '34292041176', '《我很在意别人的砍法的》', '2025-11-27 21:15:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1576, '测试2', '34292041176', '这也有INFP的事？', '2025-11-27 12:06:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1577, '测试2', '34292041176', '《追着你的马超》↓', '2025-11-27 12:08:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1578, '测试2', '34292041176', '抓住他，脖子上缠旗的是曹贼！', '2025-11-27 12:04:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1579, '测试2', '34292041176', '我不是在念着呢嘛', '2025-11-27 12:02:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1580, '测试2', '34292041176', '王不见王', '2025-11-27 12:16:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1581, '测试2', '34292041176', '那多麻烦啊这么多位数呢，那个嘴里叼着身份证的是曹操', '2025-11-27 12:05:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1582, '测试2', '34292041176', '那能不在意吗？不在意就没了', '2025-11-27 13:55:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1583, '测试2', '34292041176', '第一视力VS第一听力', '2025-11-27 19:25:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1584, '测试2', '34292041176', '曹操的听力也不简单', '2025-11-27 12:56:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1585, '测试2', '34292041176', '《全都是曹操》', '2025-11-27 12:08:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1586, '测试2', '34292041176', '《各有的神技巧》', '2025-11-27 12:51:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1587, '测试2', '34292041176', '视力和听力的较量', '2025-11-27 12:12:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1588, '测试2', '34292041176', '应该喊“有脑袋的是曹操！”', '2025-11-27 20:38:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1589, '测试2', '34292041176', '逃跑的是曹操', '2025-11-27 14:53:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1590, '测试2', '34292041176', '曹操变荷鲁斯了说是', '2025-11-27 15:55:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1591, '测试2', '34292041176', '三国最强视力遇上了三国最强听力', '2025-11-27 12:10:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1592, '测试2', '34292041176', '不，看情况应该是你自己扒下来的', '2025-11-27 21:33:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1593, '测试2', '34292041176', '刚改版时无限收枪的追着你打的马超', '2025-11-27 12:40:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1594, '测试2', '34292041176', '马岱:你真是我亲大哥', '2025-11-27 12:16:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1595, '测试2', '34292041176', '戴口罩的是曹操', '2025-11-27 12:03:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1596, '测试2', '34292041176', '曹操装备了：绝影', '2025-11-27 12:34:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1597, '测试2', '34292041176', '《他骑的是非常快的马》', '2025-11-27 12:52:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1598, '测试2', '34292041176', '甜菜！', '2025-11-27 12:05:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1599, '测试2', '34292041176', '还有高手？！', '2025-11-27 12:02:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1600, '测试2', '34292041176', '曹操:此命休矣！！！此命休矣！！！', '2025-11-27 21:09:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1601, '测试2', '34292041176', '曹操，收手吧，外面全是马超', '2025-11-27 13:09:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1602, '测试2', '34292041176', '活着逃跑的是曹操！', '2025-11-27 12:29:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1603, '测试2', '34292041176', '科目3 骑马刮胡子', '2025-11-27 12:25:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1604, '测试2', '34292041176', '千里眼和顺风耳真是一对苦命鸳鸯(流泪)', '2025-11-27 12:19:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1605, '测试2', '34292041176', '他是怎么在背后看到正面的胡须的', '2025-11-27 21:46:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1606, '测试2', '34292041176', '骑马的是曹操，然后曹操从马上跳下来。', '2025-11-27 21:13:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1607, '测试2', '34292041176', '抓曹贼！蒙面的是曹操！', '2025-11-27 15:41:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1608, '测试2', '34292041176', '曹操听力好 马超视力好 哈哈哈哈哈', '2025-11-27 22:03:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1609, '测试2', '34292041176', '呔…呀呀呀 那曹贼老儿 看你72变', '2025-11-27 12:53:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1610, '测试2', '34292041176', '懂了，给曹操加个锁定技马术', '2025-11-27 12:06:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1611, '测试2', '34292041176', '马术：你计算所有角色与你的距离始终-1', '2025-11-27 20:50:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1612, '测试2', '34292041176', '根本难不倒他！', '2025-11-27 16:40:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1613, '测试2', '34292041176', '宗族技：马术', '2025-11-27 14:36:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1614, '测试2', '34292041176', '讨好型人格', '2025-11-27 12:17:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1615, '测试2', '34292041176', '曹老板还是厉害，会双手撒把', '2025-11-27 12:15:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1616, '测试2', '34292041176', '脸上有白布的是曹操。', '2025-11-27 12:11:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1617, '测试2', '34292041176', '还有高手', '2025-11-27 12:05:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1618, '测试2', '34292041176', '这里要是说的“我爸都没你这么了解我”就是地狱笑话了（对两位都是）', '2025-11-27 18:38:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1619, '测试2', '34292041176', '我记得之后马超又说有旗帜的是曹贼', '2025-11-27 17:38:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1620, '测试2', '34292041176', '有头的是曹操（全剧终）', '2025-11-27 15:49:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1621, '测试2', '34292041176', '马谡：勿cue', '2025-11-27 14:19:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1622, '测试2', '34292041176', '这题我会！蒙面的是曹操！', '2025-11-27 13:47:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1623, '测试2', '34292041176', '省流：全都是曹操', '2025-11-27 13:07:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1624, '测试2', '34292041176', '是曹贼的那个是曹贼', '2025-11-27 12:05:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1625, '测试2', '34292041176', '鲍国安是曹操', '2025-11-27 21:13:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1626, '测试2', '34292041176', '抓曹操，那个有头的就是曹操。', '2025-11-27 19:25:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1627, '测试2', '34292041176', '还真是', '2025-11-27 19:03:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1628, '测试2', '34292041176', '跑最快的是曹操，第二是曹操…倒数第二是曹操……曹操怎么跑到我们队伍里了', '2025-11-27 18:34:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1629, '测试2', '34292041176', '神他妈INFP哈哈哈，笑死了', '2025-11-27 13:12:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1630, '测试2', '34292041176', '《线路的包围中》', '2025-11-27 12:50:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1631, '测试2', '34292041176', '不在意不行啊！会死人的！', '2025-11-27 12:34:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1632, '测试2', '34292041176', '蒙面的是曹操', '2025-11-27 12:27:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1633, '测试2', '34292041176', '曹操：不是，我真曹操了（）', '2025-11-27 12:18:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1634, '测试2', '34292041176', '你俩天选对家，没跑了', '2025-11-27 12:14:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1635, '测试2', '34292041176', '马术', '2025-11-27 12:04:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1636, '测试2', '34292041176', '还有高手？', '2025-11-27 12:02:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1637, '测试2', '34292041176', '《有脑袋的是曹操》', '2025-11-28 11:57:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1638, '测试2', '34292041176', '马术真乃神技也', '2025-11-27 20:34:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1639, '测试2', '34292041176', '后面疑似皇叔客串', '2025-11-27 20:09:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1640, '测试2', '34292041176', '有框你不打？', '2025-11-27 18:45:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1641, '测试2', '34292041176', '曹操马上自刎', '2025-11-27 18:36:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1642, '测试2', '34292041176', '蒙面的是曹贼！', '2025-11-27 13:09:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1643, '测试2', '34292041176', '活着的是曹操', '2025-11-27 12:35:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1644, '测试2', '34292041176', '叫曹操的是曹操', '2025-11-27 12:17:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1645, '测试2', '34292041176', '说活着的是曹操不就完事儿了吗', '2025-11-27 12:11:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1646, '测试2', '34292041176', '棋逢对手', '2025-11-27 12:05:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1647, '测试2', '34292041176', '那确实', '2025-11-27 12:02:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1648, '测试2', '34292041176', '短髯者是曹操', '2025-11-28 01:10:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1649, '测试2', '34292041176', '脖子上有头的是曹操！', '2025-11-27 23:51:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1650, '测试2', '34292041176', '脸上包布的，是曹操！抓脸上包布的曹操！', '2025-11-27 21:58:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1651, '测试2', '34292041176', '诸葛亮：马谡在哪？哪儿有马谡？', '2025-11-27 18:48:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1652, '测试2', '34292041176', '一个视力好，一个听力好', '2025-11-27 18:33:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1653, '测试2', '34292041176', '曹操都气笑了', '2025-11-27 18:06:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1654, '测试2', '34292041176', ' 曹操是不是在笑啊', '2025-11-27 17:54:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1655, '测试2', '34292041176', '被夺舍的是曹贼', '2025-11-27 17:48:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1656, '测试2', '34292041176', '有头的是曹操。。。', '2025-11-27 13:07:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1657, '测试2', '34292041176', '人家背对着你都能看到胡须？', '2025-11-27 12:59:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1658, '测试2', '34292041176', '甜菜', '2025-11-27 12:55:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1659, '测试2', '34292041176', '经  典  老  番', '2025-11-27 12:32:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1660, '测试2', '34292041176', '哈哈哈哈！！笑死我了', '2025-11-27 12:30:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1661, '测试2', '34292041176', '马谡？还有我的事呢？', '2025-11-27 12:21:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1662, '测试2', '34292041176', '双男主', '2025-11-27 12:10:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1663, '测试2', '34292041176', '割须弃袍', '2025-11-27 12:08:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1664, '测试2', '34292041176', '我是农夫，，这就是甜菜', '2025-11-27 12:07:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1665, '测试2', '34292041176', '天才！！！', '2025-11-27 12:06:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1666, '测试2', '34292041176', '二周目！！！', '2025-11-27 12:06:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1667, '测试2', '34292041176', 'Infp背刺事件', '2025-11-27 12:06:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1668, '测试2', '34292041176', '并非顺风', '2025-11-27 12:05:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1669, '测试2', '34292041176', '天才！', '2025-11-27 12:02:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1670, '测试2', '34292041176', '抓曹操，以军旗掩面的是曹操', '2025-11-28 12:45:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1671, '测试2', '34292041176', '马谡：兄弟你也不赖', '2025-11-28 02:44:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1672, '测试2', '34292041176', '穿衣服的是曹贼！骑马的是曹贼！', '2025-11-27 23:42:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1673, '测试2', '34292041176', '社恐的曹操', '2025-11-27 21:41:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1674, '测试2', '34292041176', '抓曹操！蒙着面的是曹操！抓曹贼！！', '2025-11-27 20:06:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1675, '测试2', '34292041176', '曹操听力也不错', '2025-11-27 20:03:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1676, '测试2', '34292041176', '说曹操曹操到啊~', '2025-11-27 19:10:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1677, '测试2', '34292041176', '你直接说长脑袋的是曹操，曹操可能就自刎了（doge）', '2025-11-27 18:43:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1678, '测试2', '34292041176', '这看背后也能看出来？', '2025-11-27 18:06:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1679, '测试2', '34292041176', '有口罩的是曹操！', '2025-11-27 16:34:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1680, '测试2', '34292041176', '我卢本伟没有开挂！', '2025-11-27 15:03:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1681, '测试2', '34292041176', '冷知识： 画面左下角有个美人侧脸', '2025-11-27 13:56:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1682, '测试2', '34292041176', '口音是大佐的是曹操', '2025-11-27 12:20:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1683, '测试2', '34292041176', '眼睛和嘴长出脸外面的是曹操', '2025-11-27 12:19:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1684, '测试2', '34292041176', '这段巨搞笑', '2025-11-27 12:19:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1685, '测试2', '34292041176', '南无本师释迦牟尼佛', '2025-11-27 12:17:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1686, '测试2', '34292041176', '长脑是曹操？三军听令，自刎归天！！', '2025-11-27 12:16:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1687, '测试2', '34292041176', '本小蝴蝶感觉受到了一点伤害', '2025-11-27 12:04:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1688, '测试2', '34292041176', '千里眼这一块', '2025-11-28 13:33:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1689, '测试2', '34292041176', '戴口罩的是曹操，抓戴口罩的曹贼', '2025-11-28 12:57:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1690, '测试2', '34292041176', '看到infp气笑了', '2025-11-28 11:51:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1691, '测试2', '34292041176', '马超：有头的是曹操!', '2025-11-28 08:58:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1692, '测试2', '34292041176', '《人的潜力是无限的》', '2025-11-28 06:59:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1693, '测试2', '34292041176', 'infp怒了', '2025-11-28 02:15:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1694, '测试2', '34292041176', '《就你掌嘴了是吧》', '2025-11-27 23:55:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1695, '测试2', '34292041176', '曹操的马术真好', '2025-11-27 22:29:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1696, '测试2', '34292041176', '新疆朦胧真相大白沉冤得雪真相大白沉冤得雪真相大白', '2025-11-27 22:14:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1697, '测试2', '34292041176', '懂了给魏曹操加个马术', '2025-11-27 22:09:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1698, '测试2', '34292041176', '曹操是曹操', '2025-11-27 22:03:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1699, '测试2', '34292041176', '双马尾的是曹操', '2025-11-27 21:46:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1700, '测试2', '34292041176', '再喊下去去，就该有头的是曹操了', '2025-11-27 21:17:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1701, '测试2', '34292041176', '《长着头的是曹操》', '2025-11-27 21:17:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1702, '测试2', '34292041176', '关键是曹操是后背对着马超，开透视了，我靠', '2025-11-27 21:15:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1703, '测试2', '34292041176', '化成灰都认识你', '2025-11-27 21:00:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1704, '测试2', '34292041176', '《长脖子的是曹操》', '2025-11-27 20:48:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1705, '测试2', '34292041176', '视力没那么模糊', '2025-11-27 20:38:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1706, '测试2', '34292041176', '咱先仔细看看哈，这曹操是不是在笑呀？', '2025-11-27 20:36:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1707, '测试2', '34292041176', '我求你了', '2025-11-27 19:41:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1708, '测试2', '34292041176', 'up 也是超天才？', '2025-11-27 19:33:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1709, '测试2', '34292041176', '男的是曹操!', '2025-11-27 18:57:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1710, '测试2', '34292041176', '有格调的是曹操', '2025-11-27 18:53:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1711, '测试2', '34292041176', '马上剃须也是牛', '2025-11-27 18:45:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1712, '测试2', '34292041176', '这曹操听力也是真的好', '2025-11-27 18:22:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1713, '测试2', '34292041176', '关小蝴蝶啥事', '2025-11-27 18:12:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1714, '测试2', '34292041176', '我看到水泥路了哈哈哈哈', '2025-11-27 17:57:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1715, '测试2', '34292041176', '旗鼓相当的对手', '2025-11-27 17:33:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1716, '测试2', '34292041176', '被夺舍的是曹操', '2025-11-27 17:20:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1717, '测试2', '34292041176', '骑马的是曹操', '2025-11-27 17:16:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1718, '测试2', '34292041176', '华容道要是马超守，诸葛亮就失算了', '2025-11-27 16:33:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1719, '测试2', '34292041176', '长了头的是曹操', '2025-11-27 16:28:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1720, '测试2', '34292041176', '没有释怀一笑，差评', '2025-11-27 16:06:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1721, '测试2', '34292041176', '省流：长脑袋的是曹操', '2025-11-27 14:58:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1722, '测试2', '34292041176', '抱歉长官，刚刚没认出您', '2025-11-27 14:05:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1723, '测试2', '34292041176', '哈哈哈 笑不活了', '2025-11-27 13:35:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1724, '测试2', '34292041176', '这可是逆风啊', '2025-11-27 13:05:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1725, '测试2', '34292041176', '逆风耳', '2025-11-27 12:51:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1726, '测试2', '34292041176', '那够呛，华容道那会儿马超还是青少年吧', '2025-11-27 12:42:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1727, '测试2', '34292041176', '骑马的是曹操，穿衣服的是曹操！', '2025-11-27 12:33:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1728, '测试2', '34292041176', '范爷:马上能干的事挺多的', '2025-11-27 12:32:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1729, '测试2', '34292041176', 'infp？', '2025-11-27 12:24:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1730, '测试2', '34292041176', '败走华容道？', '2025-11-27 12:23:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1731, '测试2', '34292041176', '蒙脸的是曹操 就要说', '2025-11-27 12:19:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1732, '测试2', '34292041176', '怎么不是等一下开局', '2025-11-27 12:17:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1733, '测试2', '34292041176', '南无阿弥陀佛', '2025-11-27 12:17:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1734, '测试2', '34292041176', '哈哈哈哈哈哈', '2025-11-27 12:13:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1735, '测试2', '34292041176', '没那么干净', '2025-11-27 12:05:01');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1736, '测试2', '34292041176', '赶尽杀绝', '2025-11-27 12:04:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1737, '测试2', '34292041176', '爸瞎莱嘛！', '2025-11-27 12:03:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1738, '测试2', '34292041176', '添柴！！！', '2025-11-27 12:02:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1739, '测试2', '34292041176', '哈哈哈', '2025-11-27 12:02:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1740, '测试2', '34292041176', '第10000', '2025-11-27 12:01:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1741, '测试2', '34292041176', '以为不火了，结果是真来早了', '2025-11-27 12:01:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1742, '测试2', '34292041176', '会呼吸的是曹贼活捉曹贼', '2025-11-28 14:59:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1743, '测试2', '34292041176', '有头者是曹贼', '2025-11-28 14:41:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1744, '测试2', '34292041176', '马超眼力好，曹操听力好', '2025-11-28 14:34:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1745, '测试2', '34292041176', '66', '2025-11-28 14:31:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1746, '测试2', '34292041176', '我在吃红糖，刷到这个，我差点没噎死', '2025-11-28 14:28:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1747, '测试2', '34292041176', 'infp怎么你了', '2025-11-28 14:24:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1748, '测试2', '34292041176', '围胡子巾的是曹操', '2025-11-28 14:22:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1749, '测试2', '34292041176', '马上还能震呢', '2025-11-28 14:20:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1750, '测试2', '34292041176', '行', '2025-11-28 14:20:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1751, '测试2', '34292041176', '好', '2025-11-28 14:19:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1752, '测试2', '34292041176', '有头的是曹操', '2025-11-28 14:12:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1753, '测试2', '34292041176', '把曹操当日本人整', '2025-11-28 13:59:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1754, '测试2', '34292041176', '小兵：我不是我没有QAQ', '2025-11-28 13:48:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1755, '测试2', '34292041176', '不止5.0', '2025-11-28 13:48:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1756, '测试2', '34292041176', '有飞影不用马术', '2025-11-28 13:31:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1757, '测试2', '34292041176', '哈哈', '2025-11-28 13:29:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1758, '测试2', '34292041176', '爱人妻的是曹操', '2025-11-28 13:15:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1759, '测试2', '34292041176', '马超真帅啊', '2025-11-28 13:01:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1760, '测试2', '34292041176', '毕竟是神威大将军，视力好很正常', '2025-11-28 12:55:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1761, '测试2', '34292041176', '此地无银三百两', '2025-11-28 12:55:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1762, '测试2', '34292041176', '尊老爱幼 不存在了', '2025-11-28 12:53:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1763, '测试2', '34292041176', '哈哈哈哈', '2025-11-28 12:52:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1764, '测试2', '34292041176', '飞行员了', '2025-11-28 12:51:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1765, '测试2', '34292041176', '论马术好，我只服范冰冰演的武则天和里面的李治，毕竟马震这东西国产的我只看过这一部其他的都是国外贵族打猎', '2025-11-28 12:47:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1766, '测试2', '34292041176', '有头的是曹贼，追杀曹贼！', '2025-11-28 12:46:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1767, '测试2', '34292041176', '有头的是曹贼', '2025-11-28 12:46:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1768, '测试2', '34292041176', '这甚至还会开白眼', '2025-11-28 12:42:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1769, '测试2', '34292041176', '幽默人格测试', '2025-11-28 12:36:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1770, '测试2', '34292041176', '带面巾的是曹操，抓曹操', '2025-11-28 12:34:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1771, '测试2', '34292041176', '开了', '2025-11-28 12:33:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1772, '测试2', '34292041176', '膀上有头者是曹操', '2025-11-28 12:32:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1773, '测试2', '34292041176', '这曹操也不简单，是个顺风耳', '2025-11-28 12:29:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1774, '测试2', '34292041176', '神特么infp', '2025-11-28 12:28:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1775, '测试2', '34292041176', '蒙面曹贼', '2025-11-28 12:22:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1776, '测试2', '34292041176', '有脑袋的是曹操', '2025-11-28 12:20:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1777, '测试2', '34292041176', '有脑袋的是曹贼', '2025-11-28 12:18:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1778, '测试2', '34292041176', '改名叫马操', '2025-11-28 12:18:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1779, '测试2', '34292041176', '马术：距离-1', '2025-11-28 11:44:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1780, '测试2', '34292041176', '有头的是曹贼。', '2025-11-28 10:31:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1781, '测试2', '34292041176', '八倍镜', '2025-11-28 10:20:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1782, '测试2', '34292041176', '这么颠，得割到人', '2025-11-28 10:02:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1783, '测试2', '34292041176', '长jj的是曹操', '2025-11-28 09:54:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1784, '测试2', '34292041176', '当时没有双马登，必须拿着一根手去牵绳，只有草原游牧或者个别中原人，可以短暂脱离缰绳解放双手搭弓设箭，这样一看曹操马术确实很牛逼', '2025-11-28 09:51:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1785, '测试2', '34292041176', '食汝肉寝汝皮属于是', '2025-11-28 09:46:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1786, '测试2', '34292041176', '二阶段', '2025-11-28 09:31:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1787, '测试2', '34292041176', '鲍国安演的是曹操，快抓住曹贼！', '2025-11-28 09:14:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1788, '测试2', '34292041176', '经典咏流传', '2025-11-28 08:22:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1789, '测试2', '34292041176', '夺舍早了，精华没了', '2025-11-28 08:01:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1790, '测试2', '34292041176', '男的是曹操', '2025-11-28 07:48:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1791, '测试2', '34292041176', '准确来说是逆风耳', '2025-11-28 07:34:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1792, '测试2', '34292041176', '黑怒了是吧', '2025-11-28 07:33:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1793, '测试2', '34292041176', '《雅马岱》', '2025-11-28 07:28:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1794, '测试2', '34292041176', '日本曹操大佐', '2025-11-28 07:08:46');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1795, '测试2', '34292041176', '天才', '2025-11-28 03:32:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1796, '测试2', '34292041176', '长脑袋的是曹操', '2025-11-28 03:03:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1797, '测试2', '34292041176', '我去，刘皇叔', '2025-11-28 03:02:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1798, '测试2', '34292041176', '带头盔的是曹操', '2025-11-28 01:58:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1799, '测试2', '34292041176', '给曹操加一个技能马术', '2025-11-28 01:56:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1800, '测试2', '34292041176', '有小坤坤的是曹操', '2025-11-28 01:50:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1801, '测试2', '34292041176', '谁让你弄死别人爹', '2025-11-28 01:40:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1802, '测试2', '34292041176', '你好意思说啊。', '2025-11-28 00:57:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1803, '测试2', '34292041176', '啊啊啊啊啊？？？俺不中嘞', '2025-11-28 00:44:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1804, '测试2', '34292041176', '国无道人民有权利起来反抗，所以他们不是叛军而是义军', '2025-11-28 00:42:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1805, '测试2', '34292041176', '有迪克的是曹操', '2025-11-28 00:31:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1806, '测试2', '34292041176', '杀父之仇认得清楚点怎么了？', '2025-11-28 00:19:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1807, '测试2', '34292041176', '前面有头的是曹操', '2025-11-28 00:05:50');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1808, '测试2', '34292041176', '姓曹的是曹贼', '2025-11-27 23:50:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1809, '测试2', '34292041176', '哈哈哈哈哈哈哈  笑死了人才', '2025-11-27 23:47:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1810, '测试2', '34292041176', '马超：华容道我来守，曹操的骨头我是要拿来煲高汤的', '2025-11-27 23:29:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1811, '测试2', '34292041176', '千里眼VS顺风耳', '2025-11-27 23:24:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1812, '测试2', '34292041176', '马超：老子id是s1mple', '2025-11-27 23:20:23');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1813, '测试2', '34292041176', '曹操好像是ENTP哈哈哈哈哈', '2025-11-27 23:19:26');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1814, '测试2', '34292041176', '有头的是曹操（doge）', '2025-11-27 23:10:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1815, '测试2', '34292041176', '开塞露', '2025-11-27 23:08:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1816, '测试2', '34292041176', '并不在乎', '2025-11-27 23:08:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1817, '测试2', '34292041176', '前摇最长的一集', '2025-11-27 23:07:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1818, '测试2', '34292041176', '艹艹啊', '2025-11-27 22:58:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1819, '测试2', '34292041176', '长着头的是曹操', '2025-11-27 22:52:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1820, '测试2', '34292041176', '曹操，那还得感谢我坐了三轮摩托车', '2025-11-27 22:41:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1821, '测试2', '34292041176', '又是经典双线程', '2025-11-27 22:40:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1822, '测试2', '34292041176', '曹操身份证，320830……', '2025-11-27 22:39:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1823, '测试2', '34292041176', '系围巾的是曹操！', '2025-11-27 22:28:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1824, '测试2', '34292041176', '被开盒了', '2025-11-27 22:19:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1825, '测试2', '34292041176', '新疆仔朦胧嗰單嘢，一定要水落石出，攞返应有嘅公道', '2025-11-27 22:15:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1826, '测试2', '34292041176', 'infp绷不住了', '2025-11-27 22:14:19');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1827, '测试2', '34292041176', '是小蝴蝶', '2025-11-27 22:12:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1828, '测试2', '34292041176', '谁缴获了曹操的红袍都是大功一件', '2025-11-27 21:57:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1829, '测试2', '34292041176', '虽然很糊，但马超后面的骑兵看着像刘皇叔客串的。', '2025-11-27 21:55:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1830, '测试2', '34292041176', '第一个是曹操', '2025-11-27 21:53:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1831, '测试2', '34292041176', '老的是曹操', '2025-11-27 21:53:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1832, '测试2', '34292041176', '卧槽，曹操不见了', '2025-11-27 21:50:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1833, '测试2', '34292041176', '有蛋是曹操！', '2025-11-27 21:46:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1834, '测试2', '34292041176', '666', '2025-11-27 21:39:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1835, '测试2', '34292041176', '年年考，年年错', '2025-11-27 21:36:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1836, '测试2', '34292041176', '哈哈哈哈哈哈哈哈哈哈哈哈，笑死我了', '2025-11-27 21:35:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1837, '测试2', '34292041176', '没招了', '2025-11-27 21:25:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1838, '测试2', '34292041176', '抓曹，蒙面的是曹操', '2025-11-27 21:14:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1839, '测试2', '34292041176', '哈哈哈哈哈哈哈', '2025-11-27 21:14:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1840, '测试2', '34292041176', '哈哈哈哈哈', '2025-11-27 21:12:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1841, '测试2', '34292041176', '不像刘备像马里奥。', '2025-11-27 21:07:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1842, '测试2', '34292041176', '有头上曹操', '2025-11-27 21:06:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1843, '测试2', '34292041176', '后面那个好像刘备啊。', '2025-11-27 21:06:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1844, '测试2', '34292041176', '蒙脸的是曹操', '2025-11-27 21:00:20');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1845, '测试2', '34292041176', '有头的遮住面的是曹操', '2025-11-27 20:52:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1846, '测试2', '34292041176', '就差给银行卡号报出来了', '2025-11-27 20:51:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1847, '测试2', '34292041176', '什么玩意infp 我真笑死了', '2025-11-27 20:48:44');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1848, '测试2', '34292041176', '有头的是曹操！', '2025-11-27 20:42:18');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1849, '测试2', '34292041176', '不是赵云，是马超', '2025-11-27 20:36:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1850, '测试2', '34292041176', '他人即地狱（doge）', '2025-11-27 20:30:04');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1851, '测试2', '34292041176', '没那么大块', '2025-11-27 20:29:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1852, '测试2', '34292041176', '抓曹操啊，长脑袋的是曹操！', '2025-11-27 20:25:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1853, '测试2', '34292041176', '大丈夫是曹操！', '2025-11-27 20:21:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1854, '测试2', '34292041176', '《坝夏莱麻》', '2025-11-27 20:05:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1855, '测试2', '34292041176', '长脑袋的那个是曹操', '2025-11-27 19:59:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1856, '测试2', '34292041176', '马术：S', '2025-11-27 19:58:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1857, '测试2', '34292041176', '喊有脑袋的是曹操不就要自刎归天了吗', '2025-11-27 19:51:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1858, '测试2', '34292041176', '有框你不打?', '2025-11-27 19:48:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1859, '测试2', '34292041176', '这不是5.0，是5.3', '2025-11-27 19:30:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1860, '测试2', '34292041176', '10.0吧', '2025-11-27 19:15:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1861, '测试2', '34292041176', '天才！！', '2025-11-27 19:09:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1862, '测试2', '34292041176', '抓曹操，有脑袋的是曹操!', '2025-11-27 19:00:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1863, '测试2', '34292041176', '应该是曹操：哦齁齁，别说了', '2025-11-27 18:58:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1864, '测试2', '34292041176', '三国第一喷子', '2025-11-27 18:58:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1865, '测试2', '34292041176', '还有我小蝴蝶的事？', '2025-11-27 18:44:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1866, '测试2', '34292041176', '黑怒说是', '2025-11-27 18:35:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1867, '测试2', '34292041176', '有jj的是曹操', '2025-11-27 18:23:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1868, '测试2', '34292041176', '马超右后那个是皇叔吗？', '2025-11-27 18:22:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1869, '测试2', '34292041176', '没那么善良', '2025-11-27 18:22:51');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1870, '测试2', '34292041176', '难他天', '2025-11-27 18:22:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1871, '测试2', '34292041176', '没那么温柔', '2025-11-27 18:14:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1872, '测试2', '34292041176', '曹操！', '2025-11-27 18:13:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1873, '测试2', '34292041176', '长丁丁者是曹贼，杀啊', '2025-11-27 18:13:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1874, '测试2', '34292041176', '有锁哇兄弟们', '2025-11-27 18:11:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1875, '测试2', '34292041176', '省流：没有释怀的笑', '2025-11-27 18:10:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1876, '测试2', '34292041176', 'C:\Users\Lenovo\AppData\Local\Temp/Kazumi_windows_1.9.0.msix', '2025-11-27 18:00:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1877, '测试2', '34292041176', 'cos忍者的是曹操', '2025-11-27 17:58:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1878, '测试2', '34292041176', '割須', '2025-11-27 17:53:21');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1879, '测试2', '34292041176', '哈哈哈哈哈啊哈', '2025-11-27 17:50:38');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1880, '测试2', '34292041176', '太阳香炉甘露海，原因结果烟雷云，无极星光耀众生，财神关羽画曲线，抖动震动旋转，一切运动皆抖转震。', '2025-11-27 17:46:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1881, '测试2', '34292041176', '6', '2025-11-27 17:45:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1882, '测试2', '34292041176', '割须弃袍于潼关', '2025-11-27 17:37:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1883, '测试2', '34292041176', '你这是逆风耳啊', '2025-11-27 17:20:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1884, '测试2', '34292041176', '你就没脱离我的视线，这点小动作一清二楚', '2025-11-27 17:12:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1885, '测试2', '34292041176', '？', '2025-11-27 17:03:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1886, '测试2', '34292041176', '戴口罩是曹操', '2025-11-27 17:02:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1887, '测试2', '34292041176', '哈哈!原著里真的是这样.', '2025-11-27 16:56:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1888, '测试2', '34292041176', '一开始就锁定你了，你除非混进城', '2025-11-27 16:46:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1889, '测试2', '34292041176', '忘关就是开了？', '2025-11-27 16:46:05');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1890, '测试2', '34292041176', '笑死', '2025-11-27 16:45:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1891, '测试2', '34292041176', '没这么仁慈', '2025-11-27 16:39:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1892, '测试2', '34292041176', '？小蝴蝶又被踢了一脚', '2025-11-27 16:32:36');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1893, '测试2', '34292041176', '三国神眼马孟起', '2025-11-27 16:28:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1894, '测试2', '34292041176', '这那里是5.0的马超啊，这不得500？doge', '2025-11-27 16:26:12');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1895, '测试2', '34292041176', '干这么多鼠哇', '2025-11-27 16:09:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1896, '测试2', '34292041176', '有脑袋那个是曹操！', '2025-11-27 15:41:06');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1897, '测试2', '34292041176', '我以为曹操会把红披风给手下披上……', '2025-11-27 15:40:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1898, '测试2', '34292041176', '厉兵秣马，只待近日！！！！', '2025-11-27 15:31:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1899, '测试2', '34292041176', '这路真不错', '2025-11-27 15:31:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1900, '测试2', '34292041176', '没关就是没开', '2025-11-27 15:26:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1901, '测试2', '34292041176', '下一句话直接带旗子的是曹操', '2025-11-27 15:22:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1902, '测试2', '34292041176', '有头是曹操', '2025-11-27 15:19:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1903, '测试2', '34292041176', '马操', '2025-11-27 15:09:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1904, '测试2', '34292041176', '那曹贼你的身份证号是？', '2025-11-27 14:57:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1905, '测试2', '34292041176', '马岱：不是，哥们！！！', '2025-11-27 14:41:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1906, '测试2', '34292041176', '没的说一个神速，一个马术，克制了', '2025-11-27 14:35:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1907, '测试2', '34292041176', '长老二的是曹操', '2025-11-27 14:34:58');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1908, '测试2', '34292041176', '?老六', '2025-11-27 14:34:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1909, '测试2', '34292041176', '抓曹操！有头的是曹操！', '2025-11-27 14:33:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1910, '测试2', '34292041176', '难不倒他！', '2025-11-27 14:25:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1911, '测试2', '34292041176', '信息位赵云', '2025-11-27 14:22:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1912, '测试2', '34292041176', '光速夺舍', '2025-11-27 14:20:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1913, '测试2', '34292041176', '曹操：“家人们有桂，一点没漏，给我秒了！”', '2025-11-27 14:05:55');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1914, '测试2', '34292041176', '4', '2025-11-27 14:02:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1915, '测试2', '34292041176', '马上还能马震呢', '2025-11-27 14:01:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1916, '测试2', '34292041176', '没关就是开了', '2025-11-27 14:00:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1917, '测试2', '34292041176', '每日八嘎鸭肉（2/2）', '2025-11-27 13:47:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1918, '测试2', '34292041176', '每日八嘎鸭肉（1/2）', '2025-11-27 13:47:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1919, '测试2', '34292041176', '没关也叫开？', '2025-11-27 13:36:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1920, '测试2', '34292041176', '笑死我了', '2025-11-27 13:29:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1921, '测试2', '34292041176', '《食汝肉，寝汝皮》', '2025-11-27 13:26:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1922, '测试2', '34292041176', '活人是曹操', '2025-11-27 13:16:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1923, '测试2', '34292041176', '曹操把马超他爸杀了马超肯定恨他', '2025-11-27 13:14:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1924, '测试2', '34292041176', '我真是曹了', '2025-11-27 13:10:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1925, '测试2', '34292041176', '嘻嘻 我一定要活下来', '2025-11-27 13:03:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1926, '测试2', '34292041176', '马岱:你礼貌吗？', '2025-11-27 13:02:33');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1927, '测试2', '34292041176', '233333', '2025-11-27 12:57:29');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1928, '测试2', '34292041176', '《全都是超超》', '2025-11-27 12:55:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1929, '测试2', '34292041176', '《疯狂的暴露她的信息》', '2025-11-27 12:52:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1930, '测试2', '34292041176', '纳尼', '2025-11-27 12:50:40');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1931, '测试2', '34292041176', '马超，收手吧，外面全是曹操', '2025-11-27 12:49:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1932, '测试2', '34292041176', '兄弟开了', '2025-11-27 12:49:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1933, '测试2', '34292041176', '别锁啦别锁啦', '2025-11-27 12:48:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1934, '测试2', '34292041176', '曹不是tj吗', '2025-11-27 12:47:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1935, '测试2', '34292041176', '因为曹操的是绝影，哈哈哈哈', '2025-11-27 12:44:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1936, '测试2', '34292041176', '没那么善待俘虏', '2025-11-27 12:43:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1937, '测试2', '34292041176', '美髯公', '2025-11-27 12:43:11');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1938, '测试2', '34292041176', '怎么还有我们老三', '2025-11-27 12:41:56');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1939, '测试2', '34292041176', '几头堵', '2025-11-27 12:36:31');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1940, '测试2', '34292041176', '超越马超', '2025-11-27 12:36:10');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1941, '测试2', '34292041176', '念身份证没这个好使啊，你身份证没印身上', '2025-11-27 12:35:37');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1942, '测试2', '34292041176', '距离+1', '2025-11-27 12:33:09');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1943, '测试2', '34292041176', '雅马岱？？？？', '2025-11-27 12:32:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1944, '测试2', '34292041176', '没这么轻', '2025-11-27 12:31:59');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1945, '测试2', '34292041176', '飞影跟你开玩笑的？', '2025-11-27 12:29:25');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1946, '测试2', '34292041176', '哈哈哈哈哈哈哈哈哈哈草！', '2025-11-27 12:29:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1947, '测试2', '34292041176', '这马超咋长得像《q版三国》走出来的', '2025-11-27 12:27:30');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1948, '测试2', '34292041176', '人话：一个不留', '2025-11-27 12:26:49');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1949, '测试2', '34292041176', '超级瞄准已部署', '2025-11-27 12:26:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1950, '测试2', '34292041176', '有头的是曹贼！追杀曹贼！', '2025-11-27 12:24:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1951, '测试2', '34292041176', '马 超', '2025-11-27 12:22:39');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1952, '测试2', '34292041176', '来啦', '2025-11-27 12:22:16');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1953, '测试2', '34292041176', '不是在念着吗doge', '2025-11-27 12:21:54');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1954, '测试2', '34292041176', '马术精湛', '2025-11-27 12:19:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1955, '测试2', '34292041176', '二周目', '2025-11-27 12:18:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1956, '测试2', '34292041176', '6666666', '2025-11-27 12:18:15');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1957, '测试2', '34292041176', '有丁丁的是曹操！！！', '2025-11-27 12:18:03');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1958, '测试2', '34292041176', '每日八个鸭肉（1/2）', '2025-11-27 12:17:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1959, '测试2', '34292041176', '16分钟前', '2025-11-27 12:17:13');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1960, '测试2', '34292041176', '16分钟前。', '2025-11-27 12:16:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1961, '测试2', '34292041176', '长脑袋的是曹操 ', '2025-11-27 12:15:28');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1962, '测试2', '34292041176', '马超意为马上超人', '2025-11-27 12:15:27');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1963, '测试2', '34292041176', '有头的的是曹贼', '2025-11-27 12:12:47');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1964, '测试2', '34292041176', '全都是焯焯呀', '2025-11-27 12:12:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1965, '测试2', '34292041176', '马岱:你他娘的是亲哥？', '2025-11-27 12:11:32');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1966, '测试2', '34292041176', '废话，你头上有箭头，不追你追谁', '2025-11-27 12:10:41');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1967, '测试2', '34292041176', '来一句有脑袋的是曹操', '2025-11-27 12:10:24');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1968, '测试2', '34292041176', '哈哈哈哈哈哈哈哈', '2025-11-27 12:09:08');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1969, '测试2', '34292041176', '8分钟', '2025-11-27 12:08:53');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1970, '测试2', '34292041176', '《每日八个鸭肉》', '2025-11-27 12:08:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1971, '测试2', '34292041176', '原来是我来早了', '2025-11-27 12:07:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1972, '测试2', '34292041176', '全都是炒炒', '2025-11-27 12:07:34');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1973, '测试2', '34292041176', '范冰冰:马上还有干其他的呢？', '2025-11-27 12:05:00');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1974, '测试2', '34292041176', '超超', '2025-11-27 12:04:43');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1975, '测试2', '34292041176', '亚马岱是人?', '2025-11-27 12:04:22');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1976, '测试2', '34292041176', '添柴！！', '2025-11-27 12:04:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1977, '测试2', '34292041176', '666666', '2025-11-27 12:03:57');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1978, '测试2', '34292041176', '马超捡抢了', '2025-11-27 12:03:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1979, '测试2', '34292041176', '2分钟前', '2025-11-27 12:03:02');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1980, '测试2', '34292041176', '天才！！！！', '2025-11-27 12:02:52');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1981, '测试2', '34292041176', '这么早', '2025-11-27 12:02:48');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1982, '测试2', '34292041176', '秒赤', '2025-11-27 12:02:42');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1983, '测试2', '34292041176', '2分钟', '2025-11-27 12:02:35');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1984, '测试2', '34292041176', '这不是念着呢吗', '2025-11-27 12:02:17');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1985, '测试2', '34292041176', '秒吃', '2025-11-27 12:02:14');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1986, '测试2', '34292041176', '曹操身份证号报一下', '2025-11-27 12:02:07');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1987, '测试2', '34292041176', '看到我你就不是第一了', '2025-11-27 12:01:45');
INSERT INTO "Text" ("id", "name", "cid", "text", "time") VALUES (1988, '测试2', '34292041176', '0分鐘前！', '2025-11-27 12:01:32');
COMMIT;

-- ----------------------------
-- Table structure for UserInfo
-- ----------------------------
DROP TABLE IF EXISTS "UserInfo";
CREATE TABLE "UserInfo" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "username" varchar(32) NOT NULL, "password" varchar(64) NOT NULL, "create_time" datetime NOT NULL);

-- ----------------------------
-- Records of UserInfo
-- ----------------------------
BEGIN;
INSERT INTO "UserInfo" ("id", "username", "password", "create_time") VALUES (1, '123', '123', '2025-11-28 01:33:41.589976');
COMMIT;

-- ----------------------------
-- Table structure for auth_group
-- ----------------------------
DROP TABLE IF EXISTS "auth_group";
CREATE TABLE "auth_group" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "name" varchar(150) NOT NULL UNIQUE);

-- ----------------------------
-- Records of auth_group
-- ----------------------------
BEGIN;
INSERT INTO "auth_group" ("id", "name") VALUES (1, '管理员');
COMMIT;

-- ----------------------------
-- Table structure for auth_group_permissions
-- ----------------------------
DROP TABLE IF EXISTS "auth_group_permissions";
CREATE TABLE "auth_group_permissions" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "group_id" integer NOT NULL REFERENCES "auth_group" ("id") DEFERRABLE INITIALLY DEFERRED, "permission_id" integer NOT NULL REFERENCES "auth_permission" ("id") DEFERRABLE INITIALLY DEFERRED);

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------
BEGIN;
INSERT INTO "auth_group_permissions" ("id", "group_id", "permission_id") VALUES (1, 1, 33);
INSERT INTO "auth_group_permissions" ("id", "group_id", "permission_id") VALUES (2, 1, 19);
INSERT INTO "auth_group_permissions" ("id", "group_id", "permission_id") VALUES (3, 1, 20);
COMMIT;

-- ----------------------------
-- Table structure for auth_permission
-- ----------------------------
DROP TABLE IF EXISTS "auth_permission";
CREATE TABLE "auth_permission" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "content_type_id" integer NOT NULL REFERENCES "django_content_type" ("id") DEFERRABLE INITIALLY DEFERRED, "codename" varchar(100) NOT NULL, "name" varchar(255) NOT NULL);

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
BEGIN;
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (1, 1, 'add_logentry', 'Can add log entry');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (2, 1, 'change_logentry', 'Can change log entry');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (3, 1, 'delete_logentry', 'Can delete log entry');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (4, 1, 'view_logentry', 'Can view log entry');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (5, 2, 'add_permission', 'Can add permission');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (6, 2, 'change_permission', 'Can change permission');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (7, 2, 'delete_permission', 'Can delete permission');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (8, 2, 'view_permission', 'Can view permission');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (9, 3, 'add_group', 'Can add group');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (10, 3, 'change_group', 'Can change group');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (11, 3, 'delete_group', 'Can delete group');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (12, 3, 'view_group', 'Can view group');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (13, 4, 'add_user', 'Can add user');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (14, 4, 'change_user', 'Can change user');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (15, 4, 'delete_user', 'Can delete user');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (16, 4, 'view_user', 'Can view user');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (17, 5, 'add_contenttype', 'Can add content type');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (18, 5, 'change_contenttype', 'Can change content type');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (19, 5, 'delete_contenttype', 'Can delete content type');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (20, 5, 'view_contenttype', 'Can view content type');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (21, 6, 'add_session', 'Can add session');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (22, 6, 'change_session', 'Can change session');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (23, 6, 'delete_session', 'Can delete session');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (24, 6, 'view_session', 'Can view session');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (25, 7, 'add_text', 'Can add 弹幕文本');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (26, 7, 'change_text', 'Can change 弹幕文本');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (27, 7, 'delete_text', 'Can delete 弹幕文本');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (28, 7, 'view_text', 'Can view 弹幕文本');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (29, 8, 'add_userinfo', 'Can add 用户信息');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (30, 8, 'change_userinfo', 'Can change 用户信息');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (31, 8, 'delete_userinfo', 'Can delete 用户信息');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (32, 8, 'view_userinfo', 'Can view 用户信息');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (33, 9, 'add_popularvideo', 'Can add 热门视频');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (34, 9, 'change_popularvideo', 'Can change 热门视频');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (35, 9, 'delete_popularvideo', 'Can delete 热门视频');
INSERT INTO "auth_permission" ("id", "content_type_id", "codename", "name") VALUES (36, 9, 'view_popularvideo', 'Can view 热门视频');
COMMIT;

-- ----------------------------
-- Table structure for auth_user
-- ----------------------------
DROP TABLE IF EXISTS "auth_user";
CREATE TABLE "auth_user" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "password" varchar(128) NOT NULL, "last_login" datetime NULL, "is_superuser" bool NOT NULL, "username" varchar(150) NOT NULL UNIQUE, "last_name" varchar(150) NOT NULL, "email" varchar(254) NOT NULL, "is_staff" bool NOT NULL, "is_active" bool NOT NULL, "date_joined" datetime NOT NULL, "first_name" varchar(150) NOT NULL);

-- ----------------------------
-- Records of auth_user
-- ----------------------------
BEGIN;
INSERT INTO "auth_user" ("id", "password", "last_login", "is_superuser", "username", "last_name", "email", "is_staff", "is_active", "date_joined", "first_name") VALUES (1, 'pbkdf2_sha256$216000$EIFUk9bgv00z$kgiVJLW/T2TXzzdkuFg0wGz0DlT1l+2/fFxFRUiWW5A=', '2025-11-28 07:36:23.305064', 1, 'admin', '', '', 1, 1, '2025-11-28 01:31:04.091483', '');
COMMIT;

-- ----------------------------
-- Table structure for auth_user_groups
-- ----------------------------
DROP TABLE IF EXISTS "auth_user_groups";
CREATE TABLE "auth_user_groups" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "user_id" integer NOT NULL REFERENCES "auth_user" ("id") DEFERRABLE INITIALLY DEFERRED, "group_id" integer NOT NULL REFERENCES "auth_group" ("id") DEFERRABLE INITIALLY DEFERRED);

-- ----------------------------
-- Records of auth_user_groups
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for auth_user_user_permissions
-- ----------------------------
DROP TABLE IF EXISTS "auth_user_user_permissions";
CREATE TABLE "auth_user_user_permissions" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "user_id" integer NOT NULL REFERENCES "auth_user" ("id") DEFERRABLE INITIALLY DEFERRED, "permission_id" integer NOT NULL REFERENCES "auth_permission" ("id") DEFERRABLE INITIALLY DEFERRED);

-- ----------------------------
-- Records of auth_user_user_permissions
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for django_admin_log
-- ----------------------------
DROP TABLE IF EXISTS "django_admin_log";
CREATE TABLE "django_admin_log" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "action_time" datetime NOT NULL, "object_id" text NULL, "object_repr" varchar(200) NOT NULL, "change_message" text NOT NULL, "content_type_id" integer NULL REFERENCES "django_content_type" ("id") DEFERRABLE INITIALLY DEFERRED, "user_id" integer NOT NULL REFERENCES "auth_user" ("id") DEFERRABLE INITIALLY DEFERRED, "action_flag" smallint unsigned NOT NULL CHECK ("action_flag" >= 0));

-- ----------------------------
-- Records of django_admin_log
-- ----------------------------
BEGIN;
INSERT INTO "django_admin_log" ("id", "action_time", "object_id", "object_repr", "change_message", "content_type_id", "user_id", "action_flag") VALUES (1, '2025-11-28 07:37:54.800869', '1', '管理员', '[{"added": {}}]', 3, 1, 1);
COMMIT;

-- ----------------------------
-- Table structure for django_content_type
-- ----------------------------
DROP TABLE IF EXISTS "django_content_type";
CREATE TABLE "django_content_type" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "app_label" varchar(100) NOT NULL, "model" varchar(100) NOT NULL);

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
BEGIN;
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (1, 'admin', 'logentry');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (2, 'auth', 'permission');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (3, 'auth', 'group');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (4, 'auth', 'user');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (5, 'contenttypes', 'contenttype');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (6, 'sessions', 'session');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (7, 'database', 'text');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (8, 'database', 'userinfo');
INSERT INTO "django_content_type" ("id", "app_label", "model") VALUES (9, 'database', 'popularvideo');
COMMIT;

-- ----------------------------
-- Table structure for django_migrations
-- ----------------------------
DROP TABLE IF EXISTS "django_migrations";
CREATE TABLE "django_migrations" ("id" integer NOT NULL PRIMARY KEY AUTOINCREMENT, "app" varchar(255) NOT NULL, "name" varchar(255) NOT NULL, "applied" datetime NOT NULL);

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
BEGIN;
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (1, 'contenttypes', '0001_initial', '2025-11-28 01:30:56.347955');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (2, 'auth', '0001_initial', '2025-11-28 01:30:56.353873');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (3, 'admin', '0001_initial', '2025-11-28 01:30:56.357344');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (4, 'admin', '0002_logentry_remove_auto_add', '2025-11-28 01:30:56.361073');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (5, 'admin', '0003_logentry_add_action_flag_choices', '2025-11-28 01:30:56.364145');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (6, 'contenttypes', '0002_remove_content_type_name', '2025-11-28 01:30:56.373271');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (7, 'auth', '0002_alter_permission_name_max_length', '2025-11-28 01:30:56.376387');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (8, 'auth', '0003_alter_user_email_max_length', '2025-11-28 01:30:56.379699');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (9, 'auth', '0004_alter_user_username_opts', '2025-11-28 01:30:56.383809');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (10, 'auth', '0005_alter_user_last_login_null', '2025-11-28 01:30:56.387183');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (11, 'auth', '0006_require_contenttypes_0002', '2025-11-28 01:30:56.387604');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (12, 'auth', '0007_alter_validators_add_error_messages', '2025-11-28 01:30:56.391152');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (13, 'auth', '0008_alter_user_username_max_length', '2025-11-28 01:30:56.394314');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (14, 'auth', '0009_alter_user_last_name_max_length', '2025-11-28 01:30:56.398423');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (15, 'auth', '0010_alter_group_name_max_length', '2025-11-28 01:30:56.401327');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (16, 'auth', '0011_update_proxy_permissions', '2025-11-28 01:30:56.404367');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (17, 'auth', '0012_alter_user_first_name_max_length', '2025-11-28 01:30:56.407375');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (18, 'database', '0001_initial', '2025-11-28 01:30:56.408730');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (19, 'database', '0002_auto_20251128_0930', '2025-11-28 01:30:56.411211');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (20, 'sessions', '0001_initial', '2025-11-28 01:30:56.412637');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (21, 'database', '0003_popularvideo', '2025-11-28 02:00:14.858849');
INSERT INTO "django_migrations" ("id", "app", "name", "applied") VALUES (22, 'database', '0004_auto_20251128_1142', '2025-11-28 03:42:58.602521');
COMMIT;

-- ----------------------------
-- Table structure for django_session
-- ----------------------------
DROP TABLE IF EXISTS "django_session";
CREATE TABLE "django_session" ("session_key" varchar(40) NOT NULL PRIMARY KEY, "session_data" text NOT NULL, "expire_date" datetime NOT NULL);

-- ----------------------------
-- Records of django_session
-- ----------------------------
BEGIN;
INSERT INTO "django_session" ("session_key", "session_data", "expire_date") VALUES ('ewsgn85tbqlzku4sk9p4f612nw346tvn', '.eJxVjEsOgzAMBe-SdRXFSS1Ml933DMiJnUI_QSKwqnr3NhIbtjPz3sdsVZfCbzUXAz6Ykxl4W8eh4WGSRo8scnpqaUIeXO6zTXNZlynaltjdVnubRV_XvT0cjFzH_xqlJ1aPXQrU-0CEgtBREqLccXYoEM9MkSEgacLsIAqojy7kHpya7w9TjTy9:1vOrMB:dAuYqjska1DjKy2uBy9-KDc8c3rNckM4_rRxhPkQdJw', '2025-12-12 05:49:23.249179');
COMMIT;

-- ----------------------------
-- Table structure for sqlite_sequence
-- ----------------------------
DROP TABLE IF EXISTS "sqlite_sequence";
CREATE TABLE sqlite_sequence(name,seq);

-- ----------------------------
-- Records of sqlite_sequence
-- ----------------------------
BEGIN;
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('django_migrations', 22);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('django_admin_log', 1);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('django_content_type', 9);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('auth_permission', 36);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('auth_group', 1);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('auth_user', 1);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('Text', 1988);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('UserInfo', 1);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('PopularVideo', 51);
INSERT INTO "sqlite_sequence" ("name", "seq") VALUES ('auth_group_permissions', 3);
COMMIT;

-- ----------------------------
-- Auto increment value for PopularVideo
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 51 WHERE name = 'PopularVideo';

-- ----------------------------
-- Auto increment value for Text
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 1988 WHERE name = 'Text';

-- ----------------------------
-- Auto increment value for UserInfo
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 1 WHERE name = 'UserInfo';

-- ----------------------------
-- Auto increment value for auth_group
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 1 WHERE name = 'auth_group';

-- ----------------------------
-- Auto increment value for auth_group_permissions
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 3 WHERE name = 'auth_group_permissions';

-- ----------------------------
-- Indexes structure for table auth_group_permissions
-- ----------------------------
CREATE INDEX "main"."auth_group_permissions_group_id_b120cbf9"
ON "auth_group_permissions" (
  "group_id" ASC
);
CREATE UNIQUE INDEX "main"."auth_group_permissions_group_id_permission_id_0cd325b0_uniq"
ON "auth_group_permissions" (
  "group_id" ASC,
  "permission_id" ASC
);
CREATE INDEX "main"."auth_group_permissions_permission_id_84c5c92e"
ON "auth_group_permissions" (
  "permission_id" ASC
);

-- ----------------------------
-- Auto increment value for auth_permission
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 36 WHERE name = 'auth_permission';

-- ----------------------------
-- Indexes structure for table auth_permission
-- ----------------------------
CREATE INDEX "main"."auth_permission_content_type_id_2f476e4b"
ON "auth_permission" (
  "content_type_id" ASC
);
CREATE UNIQUE INDEX "main"."auth_permission_content_type_id_codename_01ab375a_uniq"
ON "auth_permission" (
  "content_type_id" ASC,
  "codename" ASC
);

-- ----------------------------
-- Auto increment value for auth_user
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 1 WHERE name = 'auth_user';

-- ----------------------------
-- Indexes structure for table auth_user_groups
-- ----------------------------
CREATE INDEX "main"."auth_user_groups_group_id_97559544"
ON "auth_user_groups" (
  "group_id" ASC
);
CREATE INDEX "main"."auth_user_groups_user_id_6a12ed8b"
ON "auth_user_groups" (
  "user_id" ASC
);
CREATE UNIQUE INDEX "main"."auth_user_groups_user_id_group_id_94350c0c_uniq"
ON "auth_user_groups" (
  "user_id" ASC,
  "group_id" ASC
);

-- ----------------------------
-- Indexes structure for table auth_user_user_permissions
-- ----------------------------
CREATE INDEX "main"."auth_user_user_permissions_permission_id_1fbb5f2c"
ON "auth_user_user_permissions" (
  "permission_id" ASC
);
CREATE INDEX "main"."auth_user_user_permissions_user_id_a95ead1b"
ON "auth_user_user_permissions" (
  "user_id" ASC
);
CREATE UNIQUE INDEX "main"."auth_user_user_permissions_user_id_permission_id_14a6b632_uniq"
ON "auth_user_user_permissions" (
  "user_id" ASC,
  "permission_id" ASC
);

-- ----------------------------
-- Auto increment value for django_admin_log
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 1 WHERE name = 'django_admin_log';

-- ----------------------------
-- Indexes structure for table django_admin_log
-- ----------------------------
CREATE INDEX "main"."django_admin_log_content_type_id_c4bce8eb"
ON "django_admin_log" (
  "content_type_id" ASC
);
CREATE INDEX "main"."django_admin_log_user_id_c564eba6"
ON "django_admin_log" (
  "user_id" ASC
);

-- ----------------------------
-- Auto increment value for django_content_type
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 9 WHERE name = 'django_content_type';

-- ----------------------------
-- Indexes structure for table django_content_type
-- ----------------------------
CREATE UNIQUE INDEX "main"."django_content_type_app_label_model_76bd3d3b_uniq"
ON "django_content_type" (
  "app_label" ASC,
  "model" ASC
);

-- ----------------------------
-- Auto increment value for django_migrations
-- ----------------------------
UPDATE "main"."sqlite_sequence" SET seq = 22 WHERE name = 'django_migrations';

-- ----------------------------
-- Indexes structure for table django_session
-- ----------------------------
CREATE INDEX "main"."django_session_expire_date_a5c62663"
ON "django_session" (
  "expire_date" ASC
);

PRAGMA foreign_keys = true;
