import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('zh'),
    Locale('zh', 'TW'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In zh, this message translates to:
  /// **'Webdav Media Manager'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get languageSystem;

  /// No description provided for @languageSimplifiedChinese.
  ///
  /// In zh, this message translates to:
  /// **'简体中文'**
  String get languageSimplifiedChinese;

  /// No description provided for @languageTraditionalChinese.
  ///
  /// In zh, this message translates to:
  /// **'繁体中文'**
  String get languageTraditionalChinese;

  /// No description provided for @languageEnglish.
  ///
  /// In zh, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @webdavServer.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 服务器'**
  String get webdavServer;

  /// No description provided for @download.
  ///
  /// In zh, this message translates to:
  /// **'下载'**
  String get download;

  /// No description provided for @homeAndNavigation.
  ///
  /// In zh, this message translates to:
  /// **'主页与浏览'**
  String get homeAndNavigation;

  /// No description provided for @videoPlayback.
  ///
  /// In zh, this message translates to:
  /// **'视频播放'**
  String get videoPlayback;

  /// No description provided for @fileTypes.
  ///
  /// In zh, this message translates to:
  /// **'文件类型'**
  String get fileTypes;

  /// No description provided for @mediaNotifications.
  ///
  /// In zh, this message translates to:
  /// **'媒体通知'**
  String get mediaNotifications;

  /// No description provided for @languageSettingSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'选择应用显示语言，重启后仍会保留'**
  String get languageSettingSubtitle;

  /// No description provided for @themeMode.
  ///
  /// In zh, this message translates to:
  /// **'主题'**
  String get themeMode;

  /// No description provided for @themeModeSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'浅色、深色，或跟随系统'**
  String get themeModeSubtitle;

  /// No description provided for @themeModeSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeModeDark;

  /// No description provided for @themeSeed.
  ///
  /// In zh, this message translates to:
  /// **'主题色'**
  String get themeSeed;

  /// No description provided for @themeSeedSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'浅色和深色都由这一个颜色生成'**
  String get themeSeedSubtitle;

  /// No description provided for @themeSeedReset.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认'**
  String get themeSeedReset;

  /// No description provided for @themeSeedHue.
  ///
  /// In zh, this message translates to:
  /// **'色相'**
  String get themeSeedHue;

  /// No description provided for @themeSeedSaturation.
  ///
  /// In zh, this message translates to:
  /// **'饱和度'**
  String get themeSeedSaturation;

  /// No description provided for @themeSeedValue.
  ///
  /// In zh, this message translates to:
  /// **'明度'**
  String get themeSeedValue;

  /// No description provided for @library.
  ///
  /// In zh, this message translates to:
  /// **'音乐库'**
  String get library;

  /// No description provided for @playlists.
  ///
  /// In zh, this message translates to:
  /// **'歌单'**
  String get playlists;

  /// No description provided for @networkLibrary.
  ///
  /// In zh, this message translates to:
  /// **'文件源'**
  String get networkLibrary;

  /// No description provided for @downloadQueue.
  ///
  /// In zh, this message translates to:
  /// **'任务队列'**
  String get downloadQueue;

  /// No description provided for @aboutAgpl.
  ///
  /// In zh, this message translates to:
  /// **'关于 / AGPL'**
  String get aboutAgpl;

  /// No description provided for @exitApp.
  ///
  /// In zh, this message translates to:
  /// **'退出应用'**
  String get exitApp;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @exit.
  ///
  /// In zh, this message translates to:
  /// **'退出'**
  String get exit;

  /// No description provided for @cacheOneDay.
  ///
  /// In zh, this message translates to:
  /// **'1 天'**
  String get cacheOneDay;

  /// No description provided for @cacheOneWeek.
  ///
  /// In zh, this message translates to:
  /// **'1 周'**
  String get cacheOneWeek;

  /// No description provided for @cacheCustom.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get cacheCustom;

  /// No description provided for @cacheNever.
  ///
  /// In zh, this message translates to:
  /// **'永不'**
  String get cacheNever;

  /// No description provided for @snackShort.
  ///
  /// In zh, this message translates to:
  /// **'很短'**
  String get snackShort;

  /// No description provided for @snackNormal.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get snackNormal;

  /// No description provided for @snackLong.
  ///
  /// In zh, this message translates to:
  /// **'较长'**
  String get snackLong;

  /// No description provided for @snackUntilDismissed.
  ///
  /// In zh, this message translates to:
  /// **'点击才消失'**
  String get snackUntilDismissed;

  /// No description provided for @snackOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get snackOff;

  /// No description provided for @syncOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭（仅手动）'**
  String get syncOff;

  /// No description provided for @syncEvery15m.
  ///
  /// In zh, this message translates to:
  /// **'每 15 分钟'**
  String get syncEvery15m;

  /// No description provided for @syncEvery30m.
  ///
  /// In zh, this message translates to:
  /// **'每 30 分钟'**
  String get syncEvery30m;

  /// No description provided for @syncHourly.
  ///
  /// In zh, this message translates to:
  /// **'每 1 小时'**
  String get syncHourly;

  /// No description provided for @syncEvery6h.
  ///
  /// In zh, this message translates to:
  /// **'每 6 小时'**
  String get syncEvery6h;

  /// No description provided for @syncDaily.
  ///
  /// In zh, this message translates to:
  /// **'每 24 小时'**
  String get syncDaily;

  /// No description provided for @actionCacheMusic.
  ///
  /// In zh, this message translates to:
  /// **'缓存音乐'**
  String get actionCacheMusic;

  /// No description provided for @actionDownload.
  ///
  /// In zh, this message translates to:
  /// **'下载'**
  String get actionDownload;

  /// No description provided for @actionStream.
  ///
  /// In zh, this message translates to:
  /// **'流式传输'**
  String get actionStream;

  /// No description provided for @actionReadCue.
  ///
  /// In zh, this message translates to:
  /// **'CUE 读取'**
  String get actionReadCue;

  /// No description provided for @actionStreamMusic.
  ///
  /// In zh, this message translates to:
  /// **'流式传输（音乐）'**
  String get actionStreamMusic;

  /// No description provided for @actionShortCache.
  ///
  /// In zh, this message translates to:
  /// **'缓存'**
  String get actionShortCache;

  /// No description provided for @actionShortDownload.
  ///
  /// In zh, this message translates to:
  /// **'下载'**
  String get actionShortDownload;

  /// No description provided for @actionShortStream.
  ///
  /// In zh, this message translates to:
  /// **'播放'**
  String get actionShortStream;

  /// No description provided for @actionShortCue.
  ///
  /// In zh, this message translates to:
  /// **'CUE'**
  String get actionShortCue;

  /// No description provided for @actionShortStreamMusic.
  ///
  /// In zh, this message translates to:
  /// **'流播'**
  String get actionShortStreamMusic;

  /// No description provided for @targetCache.
  ///
  /// In zh, this message translates to:
  /// **'应用缓存'**
  String get targetCache;

  /// No description provided for @targetGallery.
  ///
  /// In zh, this message translates to:
  /// **'系统相册'**
  String get targetGallery;

  /// No description provided for @targetDownloads.
  ///
  /// In zh, this message translates to:
  /// **'系统下载目录'**
  String get targetDownloads;

  /// No description provided for @musicModeSingle.
  ///
  /// In zh, this message translates to:
  /// **'单曲循环'**
  String get musicModeSingle;

  /// No description provided for @musicModeSequential.
  ///
  /// In zh, this message translates to:
  /// **'顺序播放'**
  String get musicModeSequential;

  /// No description provided for @musicModeLoop.
  ///
  /// In zh, this message translates to:
  /// **'列表循环'**
  String get musicModeLoop;

  /// No description provided for @playbackMode.
  ///
  /// In zh, this message translates to:
  /// **'播放模式'**
  String get playbackMode;

  /// No description provided for @unboundSource.
  ///
  /// In zh, this message translates to:
  /// **'未绑定源「{sourceName}」'**
  String unboundSource(Object sourceName);

  /// No description provided for @uncategorized.
  ///
  /// In zh, this message translates to:
  /// **'未分类'**
  String get uncategorized;

  /// No description provided for @unnamedPlaylist.
  ///
  /// In zh, this message translates to:
  /// **'未命名歌单'**
  String get unnamedPlaylist;

  /// No description provided for @defaultServer.
  ///
  /// In zh, this message translates to:
  /// **'默认服务器'**
  String get defaultServer;

  /// No description provided for @accountsTitle.
  ///
  /// In zh, this message translates to:
  /// **'源管理'**
  String get accountsTitle;

  /// No description provided for @noAccounts.
  ///
  /// In zh, this message translates to:
  /// **'尚未添加账号。点击右下角添加。'**
  String get noAccounts;

  /// No description provided for @setCurrent.
  ///
  /// In zh, this message translates to:
  /// **'设为当前'**
  String get setCurrent;

  /// No description provided for @edit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get edit;

  /// No description provided for @testConnection.
  ///
  /// In zh, this message translates to:
  /// **'测试连接'**
  String get testConnection;

  /// No description provided for @delete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get delete;

  /// No description provided for @connectionSuccess.
  ///
  /// In zh, this message translates to:
  /// **'连接成功'**
  String get connectionSuccess;

  /// No description provided for @connectionFailed.
  ///
  /// In zh, this message translates to:
  /// **'连接失败'**
  String get connectionFailed;

  /// No description provided for @deleteServer.
  ///
  /// In zh, this message translates to:
  /// **'删除服务器'**
  String get deleteServer;

  /// No description provided for @confirmDeleteServer.
  ///
  /// In zh, this message translates to:
  /// **'删除「{name}」？可把它的音乐库和漫画库条目迁移到其他文件源、一并删除，或保留为「未绑定源」（加回同名即可恢复）。'**
  String confirmDeleteServer(Object name);

  /// No description provided for @audioStreamingTitle.
  ///
  /// In zh, this message translates to:
  /// **'音频流式'**
  String get audioStreamingTitle;

  /// No description provided for @streamPlayback.
  ///
  /// In zh, this message translates to:
  /// **'流式播放'**
  String get streamPlayback;

  /// No description provided for @streamPlaybackHint.
  ///
  /// In zh, this message translates to:
  /// **'串流时用临时预载；有本地缓存则优先播缓存。'**
  String get streamPlaybackHint;

  /// No description provided for @streamMusic.
  ///
  /// In zh, this message translates to:
  /// **'流式传输音乐'**
  String get streamMusic;

  /// No description provided for @streamMusicHint.
  ///
  /// In zh, this message translates to:
  /// **'打开后音乐的文件动作里可以选「流式传输（音乐）」。关掉时该动作会被退回默认。'**
  String get streamMusicHint;

  /// No description provided for @scanList.
  ///
  /// In zh, this message translates to:
  /// **'列表扫描'**
  String get scanList;

  /// No description provided for @scanListHint.
  ///
  /// In zh, this message translates to:
  /// **'决定流式播放的「上一首 / 下一首」列表里都有什么。'**
  String get scanListHint;

  /// No description provided for @scanSubdirectories.
  ///
  /// In zh, this message translates to:
  /// **'搜索子目录'**
  String get scanSubdirectories;

  /// No description provided for @scanSubdirectoriesHint.
  ///
  /// In zh, this message translates to:
  /// **'打开后，从文件源打开音乐时的播放列表包含子目录（深度见下方）；关闭则只列当前层。与视频播列表、刮削设置独立。'**
  String get scanSubdirectoriesHint;

  /// No description provided for @streamSidecarCover.
  ///
  /// In zh, this message translates to:
  /// **'同目录封面'**
  String get streamSidecarCover;

  /// No description provided for @streamSidecarCoverHint.
  ///
  /// In zh, this message translates to:
  /// **'按文件名在同一目录找封面图。默认关闭。找不到时仍显示占位图。'**
  String get streamSidecarCoverHint;

  /// No description provided for @streamSidecarNames.
  ///
  /// In zh, this message translates to:
  /// **'封面文件名'**
  String get streamSidecarNames;

  /// No description provided for @streamSidecarNamesHint.
  ///
  /// In zh, this message translates to:
  /// **'用逗号或空格分隔。歌曲文件名（不含扩展名）总会再试一次。只认 jpg、jpeg、png、webp。同名只是扩展名不同时优先 jpg。斜杠会被去掉，不会进子目录。'**
  String get streamSidecarNamesHint;

  /// No description provided for @streamPrefetchBackward.
  ///
  /// In zh, this message translates to:
  /// **'向前预载'**
  String get streamPrefetchBackward;

  /// No description provided for @streamPrefetchForward.
  ///
  /// In zh, this message translates to:
  /// **'向后预载'**
  String get streamPrefetchForward;

  /// No description provided for @streamPrefetchHint.
  ///
  /// In zh, this message translates to:
  /// **'向前／向后各几首。串流播放时写入临时预载；缓存播放时按同一窗口后台缓存。0 表示该方向不预载。'**
  String get streamPrefetchHint;

  /// No description provided for @downloadPending.
  ///
  /// In zh, this message translates to:
  /// **'等待中'**
  String get downloadPending;

  /// No description provided for @downloadActive.
  ///
  /// In zh, this message translates to:
  /// **'同步中'**
  String get downloadActive;

  /// No description provided for @downloadCompleted.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get downloadCompleted;

  /// No description provided for @downloadFailed.
  ///
  /// In zh, this message translates to:
  /// **'失败'**
  String get downloadFailed;

  /// No description provided for @downloadCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已取消'**
  String get downloadCancelled;

  /// No description provided for @downloadAll.
  ///
  /// In zh, this message translates to:
  /// **'重试失败与已取消'**
  String get downloadAll;

  /// No description provided for @wakeWaiting.
  ///
  /// In zh, this message translates to:
  /// **'唤醒等待中任务'**
  String get wakeWaiting;

  /// No description provided for @cancelAll.
  ///
  /// In zh, this message translates to:
  /// **'全部取消'**
  String get cancelAll;

  /// No description provided for @clearCompleted.
  ///
  /// In zh, this message translates to:
  /// **'清除已完成'**
  String get clearCompleted;

  /// No description provided for @more.
  ///
  /// In zh, this message translates to:
  /// **'更多'**
  String get more;

  /// No description provided for @noDownloadTasks.
  ///
  /// In zh, this message translates to:
  /// **'暂无任务'**
  String get noDownloadTasks;

  /// No description provided for @queueCleared.
  ///
  /// In zh, this message translates to:
  /// **'任务队列已清空'**
  String get queueCleared;

  /// No description provided for @clearAllQueue.
  ///
  /// In zh, this message translates to:
  /// **'清除所有队列'**
  String get clearAllQueue;

  /// No description provided for @cueAlbum.
  ///
  /// In zh, this message translates to:
  /// **'CUE'**
  String get cueAlbum;

  /// No description provided for @songCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 首'**
  String songCount(Object count);

  /// No description provided for @inProgress.
  ///
  /// In zh, this message translates to:
  /// **'进行中'**
  String get inProgress;

  /// No description provided for @retrying.
  ///
  /// In zh, this message translates to:
  /// **'重试中（{current}/{max}）'**
  String retrying(Object current, Object max);

  /// No description provided for @retry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get retry;

  /// No description provided for @clearQueueConfirm.
  ///
  /// In zh, this message translates to:
  /// **'清除队列？'**
  String get clearQueueConfirm;

  /// No description provided for @clearQueueDetails.
  ///
  /// In zh, this message translates to:
  /// **'将移除 {count} 条队列记录{runningText}；已下载的文件保留。'**
  String clearQueueDetails(Object count, Object runningText);

  /// No description provided for @runningDownloads.
  ///
  /// In zh, this message translates to:
  /// **'，并取消 {count} 个进行中的同步'**
  String runningDownloads(Object count);

  /// No description provided for @clearAll.
  ///
  /// In zh, this message translates to:
  /// **'清除全部'**
  String get clearAll;

  /// No description provided for @accountAddServer.
  ///
  /// In zh, this message translates to:
  /// **'添加服务器'**
  String get accountAddServer;

  /// No description provided for @accountEditServer.
  ///
  /// In zh, this message translates to:
  /// **'编辑服务器'**
  String get accountEditServer;

  /// No description provided for @accountName.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get accountName;

  /// No description provided for @accountNameHint.
  ///
  /// In zh, this message translates to:
  /// **'曲库按此名称绑定，必须唯一；改名等同换盘'**
  String get accountNameHint;

  /// No description provided for @accountNameTaken.
  ///
  /// In zh, this message translates to:
  /// **'该名称已被占用，建议换一个'**
  String get accountNameTaken;

  /// No description provided for @accountNameCleanupTitle.
  ///
  /// In zh, this message translates to:
  /// **'清理同名账号'**
  String get accountNameCleanupTitle;

  /// No description provided for @accountNameCleanupHeading.
  ///
  /// In zh, this message translates to:
  /// **'存在同名账号'**
  String get accountNameCleanupHeading;

  /// No description provided for @accountNameCleanupBody.
  ///
  /// In zh, this message translates to:
  /// **'请删除多余的同名账号，只保留每个名称对应的一个。清理完成后即可继续使用。'**
  String get accountNameCleanupBody;

  /// No description provided for @accountNameCleanupGroup.
  ///
  /// In zh, this message translates to:
  /// **'名称「{name}」有多条'**
  String accountNameCleanupGroup(String name);

  /// No description provided for @accountNameCleanupActive.
  ///
  /// In zh, this message translates to:
  /// **'当前使用中'**
  String get accountNameCleanupActive;

  /// No description provided for @accountNameCleanupDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除此账号？'**
  String get accountNameCleanupDeleteTitle;

  /// No description provided for @accountNameCleanupDeleteContent.
  ///
  /// In zh, this message translates to:
  /// **'将删除「{name}」及其本地凭证。曲库里绑定该名称的条目会变为未绑定，直到你添加同名账号。'**
  String accountNameCleanupDeleteContent(String name);

  /// No description provided for @accountNameCleanupDetailTitle.
  ///
  /// In zh, this message translates to:
  /// **'账号详情'**
  String get accountNameCleanupDetailTitle;

  /// No description provided for @accountNameCleanupId.
  ///
  /// In zh, this message translates to:
  /// **'编号'**
  String get accountNameCleanupId;

  /// No description provided for @accountNameCleanupShowPassword.
  ///
  /// In zh, this message translates to:
  /// **'显示密码'**
  String get accountNameCleanupShowPassword;

  /// No description provided for @accountNameCleanupHidePassword.
  ///
  /// In zh, this message translates to:
  /// **'隐藏密码'**
  String get accountNameCleanupHidePassword;

  /// No description provided for @accountNameCleanupNoPassword.
  ///
  /// In zh, this message translates to:
  /// **'（未保存密码）'**
  String get accountNameCleanupNoPassword;

  /// No description provided for @accountType.
  ///
  /// In zh, this message translates to:
  /// **'类型'**
  String get accountType;

  /// No description provided for @accountRemotePath.
  ///
  /// In zh, this message translates to:
  /// **'远程路径'**
  String get accountRemotePath;

  /// No description provided for @accountRemotePathHint.
  ///
  /// In zh, this message translates to:
  /// **'浏览根，默认 /（空置也是 /）'**
  String get accountRemotePathHint;

  /// No description provided for @accountServerUrl.
  ///
  /// In zh, this message translates to:
  /// **'服务器 URL'**
  String get accountServerUrl;

  /// No description provided for @accountUsername.
  ///
  /// In zh, this message translates to:
  /// **'用户名'**
  String get accountUsername;

  /// No description provided for @accountPassword.
  ///
  /// In zh, this message translates to:
  /// **'密码'**
  String get accountPassword;

  /// No description provided for @accountPasswordKeep.
  ///
  /// In zh, this message translates to:
  /// **'密码（留空则不修改）'**
  String get accountPasswordKeep;

  /// No description provided for @accountPermissions.
  ///
  /// In zh, this message translates to:
  /// **'权限'**
  String get accountPermissions;

  /// No description provided for @permissionRead.
  ///
  /// In zh, this message translates to:
  /// **'读取'**
  String get permissionRead;

  /// No description provided for @permissionWrite.
  ///
  /// In zh, this message translates to:
  /// **'写入'**
  String get permissionWrite;

  /// No description provided for @permissionCreateFolder.
  ///
  /// In zh, this message translates to:
  /// **'创建文件夹'**
  String get permissionCreateFolder;

  /// No description provided for @permissionMove.
  ///
  /// In zh, this message translates to:
  /// **'移动'**
  String get permissionMove;

  /// No description provided for @permissionCopy.
  ///
  /// In zh, this message translates to:
  /// **'复制'**
  String get permissionCopy;

  /// No description provided for @permissionDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get permissionDelete;

  /// No description provided for @accountFillName.
  ///
  /// In zh, this message translates to:
  /// **'请填写名称'**
  String get accountFillName;

  /// No description provided for @accountUnknownProvider.
  ///
  /// In zh, this message translates to:
  /// **'未知云盘类型：{providerType}'**
  String accountUnknownProvider(Object providerType);

  /// No description provided for @accountFillField.
  ///
  /// In zh, this message translates to:
  /// **'请填写 {label}'**
  String accountFillField(Object label);

  /// No description provided for @accountSelectField.
  ///
  /// In zh, this message translates to:
  /// **'请选择 {label}'**
  String accountSelectField(Object label);

  /// No description provided for @accountValidationFailed.
  ///
  /// In zh, this message translates to:
  /// **'验证失败：{error}'**
  String accountValidationFailed(Object error);

  /// No description provided for @accountSave.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get accountSave;

  /// No description provided for @accountAdded.
  ///
  /// In zh, this message translates to:
  /// **'成功添加（{name}）'**
  String accountAdded(Object name);

  /// No description provided for @accountDuplicateTitle.
  ///
  /// In zh, this message translates to:
  /// **'名称已被占用'**
  String get accountDuplicateTitle;

  /// No description provided for @accountDuplicateContent.
  ///
  /// In zh, this message translates to:
  /// **'已有同名源「{name}」：\n{url}\n\n同名会被当成同一来源。'**
  String accountDuplicateContent(Object name, Object url);

  /// No description provided for @accountChangeName.
  ///
  /// In zh, this message translates to:
  /// **'改个名字'**
  String get accountChangeName;

  /// No description provided for @accountKeepName.
  ///
  /// In zh, this message translates to:
  /// **'仍然使用'**
  String get accountKeepName;

  /// No description provided for @accountRenameTitle.
  ///
  /// In zh, this message translates to:
  /// **'改名等同于换盘'**
  String get accountRenameTitle;

  /// No description provided for @accountRenameContent.
  ///
  /// In zh, this message translates to:
  /// **'「{name}」的音乐库和漫画库条目按名称绑定。可把它们迁移到新名称，或一并删除。\n仅改地址时请保持名称不变。'**
  String accountRenameContent(Object name);

  /// No description provided for @accountConfirmChange.
  ///
  /// In zh, this message translates to:
  /// **'确认修改'**
  String get accountConfirmChange;

  /// No description provided for @accountBindingHint.
  ///
  /// In zh, this message translates to:
  /// **'曲目按「名称 + 路径」绑定；改名等同于换盘。'**
  String get accountBindingHint;

  /// No description provided for @manageAccounts.
  ///
  /// In zh, this message translates to:
  /// **'管理多服务器账号'**
  String get manageAccounts;

  /// No description provided for @manageAccountsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'添加 / 编辑 / 删除 WebDAV 服务器'**
  String get manageAccountsSubtitle;

  /// No description provided for @downloadQueueSettings.
  ///
  /// In zh, this message translates to:
  /// **'任务队列'**
  String get downloadQueueSettings;

  /// No description provided for @downloadQueueSettingsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'断点续传的临时文件保留上限与清理'**
  String get downloadQueueSettingsSubtitle;

  /// No description provided for @customHome.
  ///
  /// In zh, this message translates to:
  /// **'自定义主页'**
  String get customHome;

  /// No description provided for @customHomeSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'在根页面按返回时回到这里'**
  String get customHomeSubtitle;

  /// No description provided for @rememberNetworkPath.
  ///
  /// In zh, this message translates to:
  /// **'文件源记住上次路径'**
  String get rememberNetworkPath;

  /// No description provided for @rememberNetworkPathSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'本次运行中记住上次浏览目录；重启后从根目录开始'**
  String get rememberNetworkPathSubtitle;

  /// No description provided for @videoSettings.
  ///
  /// In zh, this message translates to:
  /// **'视频播放设置'**
  String get videoSettings;

  /// No description provided for @videoSettingsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'流式参数 / 手势 / 后台播放 / 画中画'**
  String get videoSettingsSubtitle;

  /// No description provided for @audioSettings.
  ///
  /// In zh, this message translates to:
  /// **'音频流式设置'**
  String get audioSettings;

  /// No description provided for @audioSettingsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'流式传输开关 / 搜索子目录'**
  String get audioSettingsSubtitle;

  /// No description provided for @fileExtensionSettings.
  ///
  /// In zh, this message translates to:
  /// **'文件后缀管理'**
  String get fileExtensionSettings;

  /// No description provided for @fileExtensionSettingsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'音乐 / 视频 / 图片 / CUE 后缀与默认操作'**
  String get fileExtensionSettingsSubtitle;

  /// No description provided for @refreshLibraryTags.
  ///
  /// In zh, this message translates to:
  /// **'手动更新音乐库标签'**
  String get refreshLibraryTags;

  /// No description provided for @refreshLibraryTagsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'异步读取已缓存音乐文件的标签并更新曲库'**
  String get refreshLibraryTagsSubtitle;

  /// No description provided for @networkNewFolder.
  ///
  /// In zh, this message translates to:
  /// **'新建文件夹'**
  String get networkNewFolder;

  /// No description provided for @manageServers.
  ///
  /// In zh, this message translates to:
  /// **'管理服务器'**
  String get manageServers;

  /// No description provided for @currentServer.
  ///
  /// In zh, this message translates to:
  /// **'当前服务器'**
  String get currentServer;

  /// No description provided for @networkRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get networkRetry;

  /// No description provided for @emptyDirectory.
  ///
  /// In zh, this message translates to:
  /// **'空目录'**
  String get emptyDirectory;

  /// No description provided for @directory.
  ///
  /// In zh, this message translates to:
  /// **'目录'**
  String get directory;

  /// No description provided for @cueFile.
  ///
  /// In zh, this message translates to:
  /// **'CUE 文件'**
  String get cueFile;

  /// No description provided for @playVideo.
  ///
  /// In zh, this message translates to:
  /// **'播放视频'**
  String get playVideo;

  /// No description provided for @moreActions.
  ///
  /// In zh, this message translates to:
  /// **'更多操作'**
  String get moreActions;

  /// No description provided for @cancelSelection.
  ///
  /// In zh, this message translates to:
  /// **'取消全选'**
  String get cancelSelection;

  /// No description provided for @selectAll.
  ///
  /// In zh, this message translates to:
  /// **'全选'**
  String get selectAll;

  /// No description provided for @cacheMusic.
  ///
  /// In zh, this message translates to:
  /// **'缓存音乐'**
  String get cacheMusic;

  /// No description provided for @copyTo.
  ///
  /// In zh, this message translates to:
  /// **'复制到'**
  String get copyTo;

  /// No description provided for @moveTo.
  ///
  /// In zh, this message translates to:
  /// **'移动到'**
  String get moveTo;

  /// No description provided for @downloadAction.
  ///
  /// In zh, this message translates to:
  /// **'下载'**
  String get downloadAction;

  /// No description provided for @accountRequired.
  ///
  /// In zh, this message translates to:
  /// **'请先添加 WebDAV 服务器'**
  String get accountRequired;

  /// No description provided for @syncTitle.
  ///
  /// In zh, this message translates to:
  /// **'同步与备份'**
  String get syncTitle;

  /// No description provided for @syncIntro.
  ///
  /// In zh, this message translates to:
  /// **'凭证、歌单与音乐库共用一条远端路径：在下面选源、填路径即可。'**
  String get syncIntro;

  /// No description provided for @syncAll.
  ///
  /// In zh, this message translates to:
  /// **'全部同步'**
  String get syncAll;

  /// No description provided for @scheduledSync.
  ///
  /// In zh, this message translates to:
  /// **'定时同步'**
  String get scheduledSync;

  /// No description provided for @manualOnly.
  ///
  /// In zh, this message translates to:
  /// **'已关闭，仅手动同步'**
  String get manualOnly;

  /// No description provided for @autoSync.
  ///
  /// In zh, this message translates to:
  /// **'{interval} 自动同步'**
  String autoSync(Object interval);

  /// No description provided for @remotePath.
  ///
  /// In zh, this message translates to:
  /// **'远端路径'**
  String get remotePath;

  /// No description provided for @remotePathSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'凭证、音乐库、歌单与备份都放在这条路径下面'**
  String get remotePathSubtitle;

  /// No description provided for @selectServer.
  ///
  /// In zh, this message translates to:
  /// **'① 选择源'**
  String get selectServer;

  /// No description provided for @path.
  ///
  /// In zh, this message translates to:
  /// **'② 路径'**
  String get path;

  /// No description provided for @pathExample.
  ///
  /// In zh, this message translates to:
  /// **'例如填 /player，音乐库就在 /player/library/music/'**
  String get pathExample;

  /// No description provided for @apply.
  ///
  /// In zh, this message translates to:
  /// **'应用'**
  String get apply;

  /// No description provided for @encryptionKey.
  ///
  /// In zh, this message translates to:
  /// **'统一加密密钥（由你指定）'**
  String get encryptionKey;

  /// No description provided for @encryptionKeyHint.
  ///
  /// In zh, this message translates to:
  /// **'只保存在本机；留空则以明文存储。'**
  String get encryptionKeyHint;

  /// No description provided for @keyNotSet.
  ///
  /// In zh, this message translates to:
  /// **'当前：未设置（凭证与备份里的密码为明文）'**
  String get keyNotSet;

  /// No description provided for @keySet.
  ///
  /// In zh, this message translates to:
  /// **'当前：已设置（长度 {length}）'**
  String keySet(Object length);

  /// No description provided for @saveKey.
  ///
  /// In zh, this message translates to:
  /// **'保存密钥'**
  String get saveKey;

  /// No description provided for @keySaved.
  ///
  /// In zh, this message translates to:
  /// **'加密密钥已保存到本机'**
  String get keySaved;

  /// No description provided for @operationFailed.
  ///
  /// In zh, this message translates to:
  /// **'操作失败：{error}'**
  String operationFailed(Object error);

  /// No description provided for @rebuildThreshold.
  ///
  /// In zh, this message translates to:
  /// **'重建提示阈值'**
  String get rebuildThreshold;

  /// No description provided for @cloudFragmentCount.
  ///
  /// In zh, this message translates to:
  /// **'云端分片数'**
  String get cloudFragmentCount;

  /// No description provided for @rebuildThresholdHint.
  ///
  /// In zh, this message translates to:
  /// **'达到这个数量时提示重建（2–500）'**
  String get rebuildThresholdHint;

  /// No description provided for @confirm.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get confirm;

  /// No description provided for @exitConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定退出？播放将停止。'**
  String get exitConfirm;

  /// No description provided for @menu.
  ///
  /// In zh, this message translates to:
  /// **'菜单'**
  String get menu;

  /// No description provided for @aboutTitle.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get aboutTitle;

  /// No description provided for @aboutVersion.
  ///
  /// In zh, this message translates to:
  /// **'版本 {version}'**
  String aboutVersion(Object version);

  /// No description provided for @aboutCiVersion.
  ///
  /// In zh, this message translates to:
  /// **'CI 预发布写入 versionName（含短 hash）与递增 versionCode，可覆盖安装。'**
  String get aboutCiVersion;

  /// No description provided for @aboutDescription.
  ///
  /// In zh, this message translates to:
  /// **'一个云端多媒体查看与管理工具。'**
  String get aboutDescription;

  /// No description provided for @aboutCredits.
  ///
  /// In zh, this message translates to:
  /// **'作者与致谢'**
  String get aboutCredits;

  /// No description provided for @aboutImplementation.
  ///
  /// In zh, this message translates to:
  /// **'实现：Grok Bot、DeepSeek Harness'**
  String get aboutImplementation;

  /// No description provided for @aboutConcept.
  ///
  /// In zh, this message translates to:
  /// **'项目规划与需求：SenkjM'**
  String get aboutConcept;

  /// No description provided for @aboutLicense.
  ///
  /// In zh, this message translates to:
  /// **'许可证'**
  String get aboutLicense;

  /// No description provided for @aboutLicenseText.
  ///
  /// In zh, this message translates to:
  /// **'本项目采用 GNU Affero General Public License v3.0（AGPL-3.0）授权。\\n\\n你可以自由使用、修改与分发本软件，但若发布修改版，或通过网络提供基于本软件的服务，必须按 AGPL-3.0 公开对应完整源代码。完整文本见仓库 LICENSE 文件。'**
  String get aboutLicenseText;

  /// No description provided for @aboutOpenSourceLicenses.
  ///
  /// In zh, this message translates to:
  /// **'开源许可'**
  String get aboutOpenSourceLicenses;

  /// No description provided for @fileExtSaved.
  ///
  /// In zh, this message translates to:
  /// **'后缀配置已保存'**
  String get fileExtSaved;

  /// No description provided for @fileExtIntro.
  ///
  /// In zh, this message translates to:
  /// **'按后缀识别文件类型；多个后缀用空格或逗号分隔。返回文件源刷新后生效。下面每一类的「单击行为」就是文件源点按该文件时的动作，多选工具栏与「更多」菜单遵循同一套判定。'**
  String get fileExtIntro;

  /// No description provided for @fileCatMusic.
  ///
  /// In zh, this message translates to:
  /// **'音乐文件'**
  String get fileCatMusic;

  /// No description provided for @fileCatVideo.
  ///
  /// In zh, this message translates to:
  /// **'视频文件'**
  String get fileCatVideo;

  /// No description provided for @fileCatCue.
  ///
  /// In zh, this message translates to:
  /// **'CUE 文件'**
  String get fileCatCue;

  /// No description provided for @fileCatComic.
  ///
  /// In zh, this message translates to:
  /// **'漫画文件'**
  String get fileCatComic;

  /// No description provided for @fileCatOther.
  ///
  /// In zh, this message translates to:
  /// **'普通文件'**
  String get fileCatOther;

  /// No description provided for @comicDefaultInExtensionsHint.
  ///
  /// In zh, this message translates to:
  /// **'单击行为在漫画库设置里管理'**
  String get comicDefaultInExtensionsHint;

  /// No description provided for @mangaTapBehaviorHint.
  ///
  /// In zh, this message translates to:
  /// **'点按漫画单文件即加入漫画库；下载请用多选或「更多」'**
  String get mangaTapBehaviorHint;

  /// No description provided for @fileExtDefaultAction.
  ///
  /// In zh, this message translates to:
  /// **'点按默认动作：{action}'**
  String fileExtDefaultAction(Object action);

  /// No description provided for @fileExtCueNote.
  ///
  /// In zh, this message translates to:
  /// **'点按默认动作：{action}（CUE 读取会解析分片并整组下载）'**
  String fileExtCueNote(Object action);

  /// No description provided for @fileExtOtherNote.
  ///
  /// In zh, this message translates to:
  /// **'点按默认动作：{action}（不在上面三张列表里的后缀，下载到系统下载目录）'**
  String fileExtOtherNote(Object action);

  /// No description provided for @fileExtTapAction.
  ///
  /// In zh, this message translates to:
  /// **'点按行为'**
  String get fileExtTapAction;

  /// No description provided for @fileExtHintExample.
  ///
  /// In zh, this message translates to:
  /// **'例如：mp3 flac m4a'**
  String get fileExtHintExample;

  /// No description provided for @fileExtListLabel.
  ///
  /// In zh, this message translates to:
  /// **'后缀列表'**
  String get fileExtListLabel;

  /// No description provided for @restoreDefault.
  ///
  /// In zh, this message translates to:
  /// **'恢复默认'**
  String get restoreDefault;

  /// No description provided for @dlPartFilesTitle.
  ///
  /// In zh, this message translates to:
  /// **'断点续传的临时文件'**
  String get dlPartFilesTitle;

  /// No description provided for @dlPartFilesIntro.
  ///
  /// In zh, this message translates to:
  /// **'网络中断重试时会从半截文件接着下。文件留着才续得上，所以这里配的是上限：超过上限的部分会被自动清掉（没有对应下载任务的孤儿文件也会清）。'**
  String get dlPartFilesIntro;

  /// No description provided for @dlRetainDuration.
  ///
  /// In zh, this message translates to:
  /// **'保留时长'**
  String get dlRetainDuration;

  /// No description provided for @unitHours.
  ///
  /// In zh, this message translates to:
  /// **'小时'**
  String get unitHours;

  /// No description provided for @dlTotalSizeLimit.
  ///
  /// In zh, this message translates to:
  /// **'总体积上限'**
  String get dlTotalSizeLimit;

  /// No description provided for @dlCleanNow.
  ///
  /// In zh, this message translates to:
  /// **'立即清理'**
  String get dlCleanNow;

  /// No description provided for @dlCleanNowSub.
  ///
  /// In zh, this message translates to:
  /// **'按上面的上限删掉过期的半截文件'**
  String get dlCleanNowSub;

  /// No description provided for @dlNothingToClean.
  ///
  /// In zh, this message translates to:
  /// **'没有需要清理的半截文件'**
  String get dlNothingToClean;

  /// No description provided for @dlCleanedCount.
  ///
  /// In zh, this message translates to:
  /// **'已清理 {count} 个半截文件'**
  String dlCleanedCount(Object count);

  /// No description provided for @dlFieldNotNumber.
  ///
  /// In zh, this message translates to:
  /// **'{field}请填数字'**
  String dlFieldNotNumber(Object field);

  /// No description provided for @dlFieldClamped.
  ///
  /// In zh, this message translates to:
  /// **'{field}只能在 {min}~{max}{unit} 之间，已按 {value} 保存'**
  String dlFieldClamped(
    Object field,
    Object max,
    Object min,
    Object unit,
    Object value,
  );

  /// No description provided for @dlRangeHint.
  ///
  /// In zh, this message translates to:
  /// **'范围 {min} ~ {max} {unit}，超范围按边界保存'**
  String dlRangeHint(Object max, Object min, Object unit);

  /// No description provided for @playlistQueueEmpty.
  ///
  /// In zh, this message translates to:
  /// **'当前播放列表为空'**
  String get playlistQueueEmpty;

  /// No description provided for @playlistQueueDefaultName.
  ///
  /// In zh, this message translates to:
  /// **'播放列表 {month}/{day}'**
  String playlistQueueDefaultName(Object day, Object month);

  /// No description provided for @playlistCreateFromQueue.
  ///
  /// In zh, this message translates to:
  /// **'从当前播放列表创建'**
  String get playlistCreateFromQueue;

  /// No description provided for @playlistCreateFromQueueBody.
  ///
  /// In zh, this message translates to:
  /// **'复制当前队列 {count} 首到新歌单。'**
  String playlistCreateFromQueueBody(Object count);

  /// No description provided for @playlistAddQueueToExisting.
  ///
  /// In zh, this message translates to:
  /// **'添加到已有歌单'**
  String get playlistAddQueueToExisting;

  /// No description provided for @playlistAddQueueToExistingBody.
  ///
  /// In zh, this message translates to:
  /// **'把当前播放列表的 {count} 首加入已有歌单（已在歌单中的会跳过）。'**
  String playlistAddQueueToExistingBody(int count);

  /// No description provided for @playlistNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'歌单名称'**
  String get playlistNameLabel;

  /// No description provided for @create.
  ///
  /// In zh, this message translates to:
  /// **'创建'**
  String get create;

  /// No description provided for @playlistCreated.
  ///
  /// In zh, this message translates to:
  /// **'已创建歌单「{name}」'**
  String playlistCreated(Object name);

  /// No description provided for @playlistNew.
  ///
  /// In zh, this message translates to:
  /// **'新建歌单'**
  String get playlistNew;

  /// No description provided for @nameLabel.
  ///
  /// In zh, this message translates to:
  /// **'名称'**
  String get nameLabel;

  /// No description provided for @playlistsTitle.
  ///
  /// In zh, this message translates to:
  /// **'歌单'**
  String get playlistsTitle;

  /// No description provided for @playlistSyncTooltip.
  ///
  /// In zh, this message translates to:
  /// **'从 WebDAV 同步'**
  String get playlistSyncTooltip;

  /// No description provided for @playlistSynced.
  ///
  /// In zh, this message translates to:
  /// **'已同步歌单'**
  String get playlistSynced;

  /// No description provided for @playlistSyncFailed.
  ///
  /// In zh, this message translates to:
  /// **'同步失败：{error}'**
  String playlistSyncFailed(Object error);

  /// No description provided for @playlistsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无歌单：右上角「+」新建，或在音乐库长按曲目添加。'**
  String get playlistsEmpty;

  /// No description provided for @playlistTrackCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 首'**
  String playlistTrackCount(Object count);

  /// No description provided for @playlistRename.
  ///
  /// In zh, this message translates to:
  /// **'重命名歌单'**
  String get playlistRename;

  /// No description provided for @save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @playlistDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除歌单'**
  String get playlistDelete;

  /// No description provided for @playlistDeleteConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定删除「{name}」？本地与 WebDAV 上的对应文件都会删除。'**
  String playlistDeleteConfirm(Object name);

  /// No description provided for @rename.
  ///
  /// In zh, this message translates to:
  /// **'重命名'**
  String get rename;

  /// No description provided for @playlistNewEllipsis.
  ///
  /// In zh, this message translates to:
  /// **'新建歌单…'**
  String get playlistNewEllipsis;

  /// No description provided for @playlistAddTo.
  ///
  /// In zh, this message translates to:
  /// **'添加到歌单'**
  String get playlistAddTo;

  /// No description provided for @playlistAdded.
  ///
  /// In zh, this message translates to:
  /// **'已添加到歌单'**
  String get playlistAdded;

  /// No description provided for @playlistAddMany.
  ///
  /// In zh, this message translates to:
  /// **'添加 {count} 首到歌单'**
  String playlistAddMany(Object count);

  /// No description provided for @playlistAddedMany.
  ///
  /// In zh, this message translates to:
  /// **'已添加 {count} 首到歌单'**
  String playlistAddedMany(Object count);

  /// No description provided for @playlistNotFound.
  ///
  /// In zh, this message translates to:
  /// **'歌单不存在'**
  String get playlistNotFound;

  /// No description provided for @playlistAddFromLibrary.
  ///
  /// In zh, this message translates to:
  /// **'从音乐库添加'**
  String get playlistAddFromLibrary;

  /// No description provided for @playlistEmpty.
  ///
  /// In zh, this message translates to:
  /// **'歌单为空，可从音乐库添加。'**
  String get playlistEmpty;

  /// No description provided for @playlistMissingInLibrary.
  ///
  /// In zh, this message translates to:
  /// **'库中暂无 · {name}'**
  String playlistMissingInLibrary(Object name);

  /// No description provided for @libraryEmpty.
  ///
  /// In zh, this message translates to:
  /// **'音乐库中没有曲目'**
  String get libraryEmpty;

  /// No description provided for @notDownloaded.
  ///
  /// In zh, this message translates to:
  /// **'未下载'**
  String get notDownloaded;

  /// No description provided for @downloaded.
  ///
  /// In zh, this message translates to:
  /// **'已下载'**
  String get downloaded;

  /// No description provided for @tapToDownload.
  ///
  /// In zh, this message translates to:
  /// **'点按加入下载'**
  String get tapToDownload;

  /// No description provided for @streamNotConnected.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 未连接，无法流式播放'**
  String get streamNotConnected;

  /// No description provided for @playlistSheetTitle.
  ///
  /// In zh, this message translates to:
  /// **'播放列表'**
  String get playlistSheetTitle;

  /// No description provided for @searchList.
  ///
  /// In zh, this message translates to:
  /// **'搜索列表'**
  String get searchList;

  /// No description provided for @noMatchingTracks.
  ///
  /// In zh, this message translates to:
  /// **'没有匹配的曲目'**
  String get noMatchingTracks;

  /// No description provided for @streamUrlFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法建立流式地址，请检查源配置'**
  String get streamUrlFailed;

  /// No description provided for @loading.
  ///
  /// In zh, this message translates to:
  /// **'加载中…'**
  String get loading;

  /// No description provided for @back.
  ///
  /// In zh, this message translates to:
  /// **'返回'**
  String get back;

  /// No description provided for @seekSeconds.
  ///
  /// In zh, this message translates to:
  /// **'{seconds} 秒'**
  String seekSeconds(Object seconds);

  /// No description provided for @previousTrack.
  ///
  /// In zh, this message translates to:
  /// **'上一首'**
  String get previousTrack;

  /// No description provided for @pause.
  ///
  /// In zh, this message translates to:
  /// **'暂停'**
  String get pause;

  /// No description provided for @play.
  ///
  /// In zh, this message translates to:
  /// **'播放'**
  String get play;

  /// No description provided for @nextTrack.
  ///
  /// In zh, this message translates to:
  /// **'下一首'**
  String get nextTrack;

  /// No description provided for @playbackFailed.
  ///
  /// In zh, this message translates to:
  /// **'播放失败：{error}'**
  String playbackFailed(Object error);

  /// No description provided for @newFolder.
  ///
  /// In zh, this message translates to:
  /// **'新建文件夹'**
  String get newFolder;

  /// No description provided for @addAction.
  ///
  /// In zh, this message translates to:
  /// **'添加'**
  String get addAction;

  /// No description provided for @uploadAction.
  ///
  /// In zh, this message translates to:
  /// **'上传'**
  String get uploadAction;

  /// No description provided for @uploadFiles.
  ///
  /// In zh, this message translates to:
  /// **'上传文件'**
  String get uploadFiles;

  /// No description provided for @uploadFolder.
  ///
  /// In zh, this message translates to:
  /// **'上传文件夹'**
  String get uploadFolder;

  /// No description provided for @uploadFolderEmpty.
  ///
  /// In zh, this message translates to:
  /// **'所选文件夹里没有文件'**
  String get uploadFolderEmpty;

  /// No description provided for @uploadQueuedFiles.
  ///
  /// In zh, this message translates to:
  /// **'已加入 {count} 个上传任务'**
  String uploadQueuedFiles(int count);

  /// No description provided for @uploadFolderPreparing.
  ///
  /// In zh, this message translates to:
  /// **'正在读取所选文件夹…'**
  String get uploadFolderPreparing;

  /// No description provided for @uploadQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入上传任务'**
  String get uploadQueued;

  /// No description provided for @close.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get close;

  /// No description provided for @parentFolder.
  ///
  /// In zh, this message translates to:
  /// **'上一级'**
  String get parentFolder;

  /// No description provided for @pickThisFolder.
  ///
  /// In zh, this message translates to:
  /// **'到此文件夹'**
  String get pickThisFolder;

  /// No description provided for @noSubfolders.
  ///
  /// In zh, this message translates to:
  /// **'这个目录里没有子文件夹'**
  String get noSubfolders;

  /// No description provided for @movedItems.
  ///
  /// In zh, this message translates to:
  /// **'已移动 {count} 项'**
  String movedItems(Object count);

  /// No description provided for @copiedItems.
  ///
  /// In zh, this message translates to:
  /// **'已复制 {count} 项'**
  String copiedItems(Object count);

  /// No description provided for @failedWith.
  ///
  /// In zh, this message translates to:
  /// **'失败：{reason}'**
  String failedWith(Object reason);

  /// No description provided for @movePartialResult.
  ///
  /// In zh, this message translates to:
  /// **'成功 {done} 项，失败 {failed} 项：{reason}'**
  String movePartialResult(Object done, Object failed, Object reason);

  /// No description provided for @nowPlayingQueueTitle.
  ///
  /// In zh, this message translates to:
  /// **'当前播放列表'**
  String get nowPlayingQueueTitle;

  /// No description provided for @nowPlayingQueueCount.
  ///
  /// In zh, this message translates to:
  /// **'当前播放列表（{count}）'**
  String nowPlayingQueueCount(Object count);

  /// No description provided for @nowPlayingQueueEmpty.
  ///
  /// In zh, this message translates to:
  /// **'当前没有播放队列。\n从音乐库或文件源开始播放后会出现在此。'**
  String get nowPlayingQueueEmpty;

  /// No description provided for @queueAdd.
  ///
  /// In zh, this message translates to:
  /// **'添加'**
  String get queueAdd;

  /// No description provided for @queueAddPlayNow.
  ///
  /// In zh, this message translates to:
  /// **'立即播放（插播）'**
  String get queueAddPlayNow;

  /// No description provided for @queueAddToEnd.
  ///
  /// In zh, this message translates to:
  /// **'添加到末尾'**
  String get queueAddToEnd;

  /// No description provided for @playbackQueueClearConfirm.
  ///
  /// In zh, this message translates to:
  /// **'清空当前播放列表？'**
  String get playbackQueueClearConfirm;

  /// No description provided for @playbackQueueClearBody.
  ///
  /// In zh, this message translates to:
  /// **'将清空当前播放队列；不会删除歌单、用户文件夹或缓存。'**
  String get playbackQueueClearBody;

  /// No description provided for @playbackQueueCleared.
  ///
  /// In zh, this message translates to:
  /// **'播放列表已清空'**
  String get playbackQueueCleared;

  /// No description provided for @moveUp.
  ///
  /// In zh, this message translates to:
  /// **'上移'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In zh, this message translates to:
  /// **'下移'**
  String get moveDown;

  /// No description provided for @playerChipAlbumArtist.
  ///
  /// In zh, this message translates to:
  /// **'专辑艺人 · {artist}'**
  String playerChipAlbumArtist(Object artist);

  /// No description provided for @playerChipTrackNumber.
  ///
  /// In zh, this message translates to:
  /// **'曲目 {n}/{total}'**
  String playerChipTrackNumber(Object n, Object total);

  /// No description provided for @playerChipTrackNoTotal.
  ///
  /// In zh, this message translates to:
  /// **'曲目 {n}'**
  String playerChipTrackNoTotal(Object n);

  /// No description provided for @playerChipDiscNumber.
  ///
  /// In zh, this message translates to:
  /// **'碟 {n}/{total}'**
  String playerChipDiscNumber(Object n, Object total);

  /// No description provided for @playerChipDiscNoTotal.
  ///
  /// In zh, this message translates to:
  /// **'碟 {n}'**
  String playerChipDiscNoTotal(Object n);

  /// No description provided for @playerRowAccount.
  ///
  /// In zh, this message translates to:
  /// **'账号'**
  String get playerRowAccount;

  /// No description provided for @playerRowServer.
  ///
  /// In zh, this message translates to:
  /// **'服务器'**
  String get playerRowServer;

  /// No description provided for @playerRowRemotePath.
  ///
  /// In zh, this message translates to:
  /// **'远程路径'**
  String get playerRowRemotePath;

  /// No description provided for @playerRowFileName.
  ///
  /// In zh, this message translates to:
  /// **'文件名'**
  String get playerRowFileName;

  /// No description provided for @playerRowType.
  ///
  /// In zh, this message translates to:
  /// **'类型'**
  String get playerRowType;

  /// No description provided for @playerRowCueNoteKey.
  ///
  /// In zh, this message translates to:
  /// **'说明'**
  String get playerRowCueNoteKey;

  /// No description provided for @playerRowCueNote.
  ///
  /// In zh, this message translates to:
  /// **'来自 CUE 分片，播放与缓存共用源音频。'**
  String get playerRowCueNote;

  /// No description provided for @playerRowCueFile.
  ///
  /// In zh, this message translates to:
  /// **'CUE 文件'**
  String get playerRowCueFile;

  /// No description provided for @playerRowSourceAudio.
  ///
  /// In zh, this message translates to:
  /// **'源音频'**
  String get playerRowSourceAudio;

  /// No description provided for @playerRowCueTrackIndex.
  ///
  /// In zh, this message translates to:
  /// **'CUE 曲序'**
  String get playerRowCueTrackIndex;

  /// No description provided for @playerClipEnd.
  ///
  /// In zh, this message translates to:
  /// **'结尾'**
  String get playerClipEnd;

  /// No description provided for @playerRowClipRange.
  ///
  /// In zh, this message translates to:
  /// **'分片区间'**
  String get playerRowClipRange;

  /// No description provided for @playerRowLocalCache.
  ///
  /// In zh, this message translates to:
  /// **'本地缓存'**
  String get playerRowLocalCache;

  /// No description provided for @playerNotDownloaded.
  ///
  /// In zh, this message translates to:
  /// **'未下载'**
  String get playerNotDownloaded;

  /// No description provided for @playerRowFileSize.
  ///
  /// In zh, this message translates to:
  /// **'文件大小'**
  String get playerRowFileSize;

  /// No description provided for @playerFileDetails.
  ///
  /// In zh, this message translates to:
  /// **'文件详情'**
  String get playerFileDetails;

  /// No description provided for @copyAll.
  ///
  /// In zh, this message translates to:
  /// **'复制全部'**
  String get copyAll;

  /// No description provided for @copiedToClipboard.
  ///
  /// In zh, this message translates to:
  /// **'已复制到剪贴板'**
  String get copiedToClipboard;

  /// No description provided for @copiedKey.
  ///
  /// In zh, this message translates to:
  /// **'已复制：{key}'**
  String copiedKey(Object key);

  /// No description provided for @tagsUpdatedFromLocal.
  ///
  /// In zh, this message translates to:
  /// **'已从本地文件更新标签'**
  String get tagsUpdatedFromLocal;

  /// No description provided for @tagsNeedDownloadFirst.
  ///
  /// In zh, this message translates to:
  /// **'该曲目尚未缓存，请先下载后再更新标签'**
  String get tagsNeedDownloadFirst;

  /// No description provided for @updateThisTrackTags.
  ///
  /// In zh, this message translates to:
  /// **'更新此曲标签'**
  String get updateThisTrackTags;

  /// No description provided for @playerSourceCached.
  ///
  /// In zh, this message translates to:
  /// **'缓存'**
  String get playerSourceCached;

  /// No description provided for @playerSourceStreaming.
  ///
  /// In zh, this message translates to:
  /// **'流式'**
  String get playerSourceStreaming;

  /// No description provided for @nowPlaying.
  ///
  /// In zh, this message translates to:
  /// **'正在播放'**
  String get nowPlaying;

  /// No description provided for @noTrackSelected.
  ///
  /// In zh, this message translates to:
  /// **'未选择曲目'**
  String get noTrackSelected;

  /// No description provided for @dlSavedToGallery.
  ///
  /// In zh, this message translates to:
  /// **'已存入系统相册'**
  String get dlSavedToGallery;

  /// No description provided for @dlTargetGallery.
  ///
  /// In zh, this message translates to:
  /// **'目标：系统相册'**
  String get dlTargetGallery;

  /// No description provided for @dlSavedToDownloads.
  ///
  /// In zh, this message translates to:
  /// **'已存入下载目录'**
  String get dlSavedToDownloads;

  /// No description provided for @dlTargetDownloads.
  ///
  /// In zh, this message translates to:
  /// **'目标：下载目录'**
  String get dlTargetDownloads;

  /// No description provided for @rebuildHintThreshold.
  ///
  /// In zh, this message translates to:
  /// **'重建提示阈值'**
  String get rebuildHintThreshold;

  /// No description provided for @cloudFragmentCountLabel.
  ///
  /// In zh, this message translates to:
  /// **'云端分片数'**
  String get cloudFragmentCountLabel;

  /// No description provided for @cloudFragmentCountHelper.
  ///
  /// In zh, this message translates to:
  /// **'达到这个数量时提示重建（2–500）'**
  String get cloudFragmentCountHelper;

  /// No description provided for @unifiedEncryptionKey.
  ///
  /// In zh, this message translates to:
  /// **'统一加密密钥（由你指定）'**
  String get unifiedEncryptionKey;

  /// No description provided for @unifiedEncryptionKeyHint.
  ///
  /// In zh, this message translates to:
  /// **'只保存在本机；留空则以明文存储。'**
  String get unifiedEncryptionKeyHint;

  /// No description provided for @keyNotSetLong.
  ///
  /// In zh, this message translates to:
  /// **'当前：未设置（凭证与备份里的密码为明文）'**
  String get keyNotSetLong;

  /// No description provided for @keySetLong.
  ///
  /// In zh, this message translates to:
  /// **'当前：已设置（长度 {length}）'**
  String keySetLong(Object length);

  /// No description provided for @keySavedNotice.
  ///
  /// In zh, this message translates to:
  /// **'加密密钥已保存到本机'**
  String get keySavedNotice;

  /// No description provided for @overwriteLibraryTitle.
  ///
  /// In zh, this message translates to:
  /// **'从云端覆写音乐库'**
  String get overwriteLibraryTitle;

  /// No description provided for @overwriteLibraryBody.
  ///
  /// In zh, this message translates to:
  /// **'会从云端下载音乐库数据库并覆写本地。'**
  String get overwriteLibraryBody;

  /// No description provided for @overwriteLibraryNote.
  ///
  /// In zh, this message translates to:
  /// **'本地索引、标签与尚未同步的改动会被云端那份替换；已下载的音频、封面与缓存不会删除。'**
  String get overwriteLibraryNote;

  /// No description provided for @overwriteLibraryAction.
  ///
  /// In zh, this message translates to:
  /// **'覆写'**
  String get overwriteLibraryAction;

  /// No description provided for @overwriteLibraryPhrase.
  ///
  /// In zh, this message translates to:
  /// **'如果确认覆写请输入 YES'**
  String get overwriteLibraryPhrase;

  /// No description provided for @destroyLibraryTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除音乐库？'**
  String get destroyLibraryTitle;

  /// No description provided for @destroyLibraryBody.
  ///
  /// In zh, this message translates to:
  /// **'会逐条删除本地音乐库：每一首的缓存音频、封面与库记录都会被删除，并各留一条墓碑。'**
  String get destroyLibraryBody;

  /// No description provided for @destroyLibraryNote.
  ///
  /// In zh, this message translates to:
  /// **'删除记录会在下次同步时上传；云端重建无法恢复已删除内容。之后会关闭自动同步。'**
  String get destroyLibraryNote;

  /// No description provided for @destroyLibraryAction.
  ///
  /// In zh, this message translates to:
  /// **'删除音乐库'**
  String get destroyLibraryAction;

  /// No description provided for @destroyLibraryPhrase.
  ///
  /// In zh, this message translates to:
  /// **'输入 YES 确认删除'**
  String get destroyLibraryPhrase;

  /// No description provided for @destroyLibraryDone.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 首曲目；删除记录将在下次同步上传，定时同步已关闭'**
  String destroyLibraryDone(Object count);

  /// No description provided for @readCloudLibraryFailed.
  ///
  /// In zh, this message translates to:
  /// **'读取云端库失败：{error}'**
  String readCloudLibraryFailed(Object error);

  /// No description provided for @tidyCloudLibraryTitle.
  ///
  /// In zh, this message translates to:
  /// **'整理云端音乐库'**
  String get tidyCloudLibraryTitle;

  /// No description provided for @missingFragments.
  ///
  /// In zh, this message translates to:
  /// **'有分片缺失，只能重建。'**
  String get missingFragments;

  /// No description provided for @missingFragmentName.
  ///
  /// In zh, this message translates to:
  /// **'• 缺 {name}'**
  String missingFragmentName(Object name);

  /// No description provided for @orphanFiles.
  ///
  /// In zh, this message translates to:
  /// **'孤儿文件：清单没引用，可删除。'**
  String get orphanFiles;

  /// No description provided for @auditHealthy.
  ///
  /// In zh, this message translates to:
  /// **'一切一致，无需处理。'**
  String get auditHealthy;

  /// No description provided for @deleteOrphans.
  ///
  /// In zh, this message translates to:
  /// **'删除孤儿文件'**
  String get deleteOrphans;

  /// No description provided for @rebuildFromLocal.
  ///
  /// In zh, this message translates to:
  /// **'以本机为准重建'**
  String get rebuildFromLocal;

  /// No description provided for @orphansDeleted.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 个孤儿文件'**
  String orphansDeleted(Object count);

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认恢复'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmBody.
  ///
  /// In zh, this message translates to:
  /// **'将用备份覆盖本机账号凭证、音乐库、漫画库、文件夹与歌单，不可撤销。'**
  String get restoreConfirmBody;

  /// No description provided for @restorePassphraseMismatchTitle.
  ///
  /// In zh, this message translates to:
  /// **'备份口令可能不正确'**
  String get restorePassphraseMismatchTitle;

  /// No description provided for @restorePassphraseMismatchBody.
  ///
  /// In zh, this message translates to:
  /// **'输入的口令未通过校验。若继续恢复，可能出现预料之外的问题（例如密码等密文字段被解成空）。可取消后改正口令，或强制按现有逻辑继续。'**
  String get restorePassphraseMismatchBody;

  /// No description provided for @restoreContinue.
  ///
  /// In zh, this message translates to:
  /// **'继续'**
  String get restoreContinue;

  /// No description provided for @restoreForceContinue.
  ///
  /// In zh, this message translates to:
  /// **'强制继续'**
  String get restoreForceContinue;

  /// No description provided for @restoreCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已取消恢复'**
  String get restoreCancelled;

  /// No description provided for @restore.
  ///
  /// In zh, this message translates to:
  /// **'恢复'**
  String get restore;

  /// No description provided for @exportedTo.
  ///
  /// In zh, this message translates to:
  /// **'已导出到{location}：{fileName}'**
  String exportedTo(Object fileName, Object location);

  /// No description provided for @exportFailed.
  ///
  /// In zh, this message translates to:
  /// **'导出失败：{error}'**
  String exportFailed(Object error);

  /// No description provided for @pickFileFailed.
  ///
  /// In zh, this message translates to:
  /// **'选择文件失败：{error}'**
  String pickFileFailed(Object error);

  /// No description provided for @pasteBase64First.
  ///
  /// In zh, this message translates to:
  /// **'请先粘贴备份内容（Base64）'**
  String get pasteBase64First;

  /// No description provided for @remoteRootUpdated.
  ///
  /// In zh, this message translates to:
  /// **'远端路径已更新：{path}'**
  String remoteRootUpdated(Object path);

  /// No description provided for @remoteRootRequired.
  ///
  /// In zh, this message translates to:
  /// **'请先填写远端路径'**
  String get remoteRootRequired;

  /// No description provided for @derivedPathCredentials.
  ///
  /// In zh, this message translates to:
  /// **'账号凭证'**
  String get derivedPathCredentials;

  /// No description provided for @derivedPathPlaylists.
  ///
  /// In zh, this message translates to:
  /// **'歌单'**
  String get derivedPathPlaylists;

  /// No description provided for @derivedPathLibrary.
  ///
  /// In zh, this message translates to:
  /// **'音乐库'**
  String get derivedPathLibrary;

  /// No description provided for @derivedPathBackups.
  ///
  /// In zh, this message translates to:
  /// **'全部备份'**
  String get derivedPathBackups;

  /// No description provided for @syncAndBackup.
  ///
  /// In zh, this message translates to:
  /// **'备份与同步'**
  String get syncAndBackup;

  /// No description provided for @syncIntroLong.
  ///
  /// In zh, this message translates to:
  /// **'凭证、歌单与音乐库共用一条远端路径：在下面选源、填路径即可。'**
  String get syncIntroLong;

  /// No description provided for @scheduledSyncOff.
  ///
  /// In zh, this message translates to:
  /// **'已关闭，仅手动同步'**
  String get scheduledSyncOff;

  /// No description provided for @scheduledSyncAuto.
  ///
  /// In zh, this message translates to:
  /// **'{interval} 自动同步'**
  String scheduledSyncAuto(Object interval);

  /// No description provided for @remotePathSubtitleLong.
  ///
  /// In zh, this message translates to:
  /// **'凭证、歌单、音乐库与备份都放在这条路径下面'**
  String get remotePathSubtitleLong;

  /// No description provided for @needWebdavServer.
  ///
  /// In zh, this message translates to:
  /// **'请先添加 WebDAV 服务器。'**
  String get needWebdavServer;

  /// No description provided for @selectCloudDrive.
  ///
  /// In zh, this message translates to:
  /// **'① 选择源'**
  String get selectCloudDrive;

  /// No description provided for @pathStep.
  ///
  /// In zh, this message translates to:
  /// **'② 路径'**
  String get pathStep;

  /// No description provided for @pathExampleLong.
  ///
  /// In zh, this message translates to:
  /// **'例如填 /player，音乐库就在 /player/library/music/'**
  String get pathExampleLong;

  /// No description provided for @credentialsSection.
  ///
  /// In zh, this message translates to:
  /// **'账号凭证'**
  String get credentialsSection;

  /// No description provided for @credentialsSectionDesc.
  ///
  /// In zh, this message translates to:
  /// **'云端 {path}：全部源；密码类字段加密，不支持类型的账号恢复时自动跳过。'**
  String credentialsSectionDesc(Object path);

  /// No description provided for @encryptPasswordField.
  ///
  /// In zh, this message translates to:
  /// **'加密密码类字段'**
  String get encryptPasswordField;

  /// No description provided for @encryptPasswordOn.
  ///
  /// In zh, this message translates to:
  /// **'口令不匹配时密码留空'**
  String get encryptPasswordOn;

  /// No description provided for @encryptPasswordOff.
  ///
  /// In zh, this message translates to:
  /// **'明文保存密码'**
  String get encryptPasswordOff;

  /// No description provided for @lastAutoScan.
  ///
  /// In zh, this message translates to:
  /// **'上次自动扫描：{time}'**
  String lastAutoScan(Object time);

  /// No description provided for @uploadCredentials.
  ///
  /// In zh, this message translates to:
  /// **'上传凭证'**
  String get uploadCredentials;

  /// No description provided for @downloadCredentials.
  ///
  /// In zh, this message translates to:
  /// **'下载凭证'**
  String get downloadCredentials;

  /// No description provided for @playlistsSection.
  ///
  /// In zh, this message translates to:
  /// **'歌单'**
  String get playlistsSection;

  /// No description provided for @playlistsSectionDesc.
  ///
  /// In zh, this message translates to:
  /// **'双向同步。整份歌单按最后写入合并；每个歌单另有一份删除记录，避免其它设备把已删歌单或曲目重新传上来：{path}'**
  String playlistsSectionDesc(Object path);

  /// No description provided for @syncPlaylistsNow.
  ///
  /// In zh, this message translates to:
  /// **'立即同步歌单'**
  String get syncPlaylistsNow;

  /// No description provided for @compactPlaylistDeletions.
  ///
  /// In zh, this message translates to:
  /// **'清理删除记录'**
  String get compactPlaylistDeletions;

  /// No description provided for @compactPlaylistDeletionsHint.
  ///
  /// In zh, this message translates to:
  /// **'以当前歌单为快照，删掉各歌单的删除记录包。没有定时提醒。'**
  String get compactPlaylistDeletionsHint;

  /// No description provided for @librarySection.
  ///
  /// In zh, this message translates to:
  /// **'音乐库'**
  String get librarySection;

  /// No description provided for @librarySectionDesc.
  ///
  /// In zh, this message translates to:
  /// **'{path}index.json 清单 + lib/seg/del 分片；只传变化，删除在重建时落实。'**
  String librarySectionDesc(Object path);

  /// No description provided for @cloudFragmentsLine.
  ///
  /// In zh, this message translates to:
  /// **'云端分片：{count} 个（约 {size}）{hint}'**
  String cloudFragmentsLine(Object count, Object hint, Object size);

  /// No description provided for @cloudFragmentsHint.
  ///
  /// In zh, this message translates to:
  /// **' · 建议重建'**
  String get cloudFragmentsHint;

  /// No description provided for @syncAction.
  ///
  /// In zh, this message translates to:
  /// **'同步'**
  String get syncAction;

  /// No description provided for @rebuildAction.
  ///
  /// In zh, this message translates to:
  /// **'重建'**
  String get rebuildAction;

  /// No description provided for @tidyAction.
  ///
  /// In zh, this message translates to:
  /// **'整理'**
  String get tidyAction;

  /// No description provided for @rebuildHintNow.
  ///
  /// In zh, this message translates to:
  /// **'当前云端分片 {count} 个，达到 {target} 个时提示重建'**
  String rebuildHintNow(Object count, Object target);

  /// No description provided for @rebuildHintTarget.
  ///
  /// In zh, this message translates to:
  /// **'云端分片达到 {target} 个时提示重建'**
  String rebuildHintTarget(Object target);

  /// No description provided for @customThreshold.
  ///
  /// In zh, this message translates to:
  /// **'自定义…'**
  String get customThreshold;

  /// No description provided for @customThresholdValue.
  ///
  /// In zh, this message translates to:
  /// **'自定义（{count}）'**
  String customThresholdValue(Object count);

  /// No description provided for @allBackupsSection.
  ///
  /// In zh, this message translates to:
  /// **'全部备份'**
  String get allBackupsSection;

  /// No description provided for @allBackupsSectionDesc.
  ///
  /// In zh, this message translates to:
  /// **'把凭证 + 音乐库 + 漫画库 + 文件夹 + 歌单写成一个归档到 {path}。'**
  String allBackupsSectionDesc(Object path);

  /// No description provided for @startBackup.
  ///
  /// In zh, this message translates to:
  /// **'开始备份'**
  String get startBackup;

  /// No description provided for @readBackupsUnderPath.
  ///
  /// In zh, this message translates to:
  /// **'读取该路径下的备份'**
  String get readBackupsUnderPath;

  /// No description provided for @backupToRestore.
  ///
  /// In zh, this message translates to:
  /// **'要恢复的备份'**
  String get backupToRestore;

  /// No description provided for @restoreFromSelectedBackup.
  ///
  /// In zh, this message translates to:
  /// **'从所选备份恢复'**
  String get restoreFromSelectedBackup;

  /// No description provided for @localImportExportSection.
  ///
  /// In zh, this message translates to:
  /// **'本地导入导出'**
  String get localImportExportSection;

  /// No description provided for @localImportExportDesc.
  ///
  /// In zh, this message translates to:
  /// **'导出、导入同样使用上面那把密钥。'**
  String get localImportExportDesc;

  /// No description provided for @exportToDownloads.
  ///
  /// In zh, this message translates to:
  /// **'导出到系统下载目录'**
  String get exportToDownloads;

  /// No description provided for @exportReadableJson.
  ///
  /// In zh, this message translates to:
  /// **'导出可读 JSON（排障，不含封面）'**
  String get exportReadableJson;

  /// No description provided for @importFromLocalFile.
  ///
  /// In zh, this message translates to:
  /// **'从本地文件导入…'**
  String get importFromLocalFile;

  /// No description provided for @pasteBase64Label.
  ///
  /// In zh, this message translates to:
  /// **'或粘贴备份内容（Base64）'**
  String get pasteBase64Label;

  /// No description provided for @importFromPaste.
  ///
  /// In zh, this message translates to:
  /// **'从粘贴内容导入'**
  String get importFromPaste;

  /// No description provided for @processing.
  ///
  /// In zh, this message translates to:
  /// **'处理中…'**
  String get processing;

  /// No description provided for @rebuildCloudLibraryTitle.
  ///
  /// In zh, this message translates to:
  /// **'重建云端音乐库'**
  String get rebuildCloudLibraryTitle;

  /// No description provided for @rebuildCloudLibraryDesc.
  ///
  /// In zh, this message translates to:
  /// **'以本机为准重写全部分片，并落实删除。'**
  String get rebuildCloudLibraryDesc;

  /// No description provided for @tracksPerShard.
  ///
  /// In zh, this message translates to:
  /// **'每个分片包含歌曲数'**
  String get tracksPerShard;

  /// No description provided for @embedCoversInShards.
  ///
  /// In zh, this message translates to:
  /// **'把封面缩略图写进分片'**
  String get embedCoversInShards;

  /// No description provided for @embedCoversInShardsDesc.
  ///
  /// In zh, this message translates to:
  /// **'每首歌独立存一份，不去重；关闭则云端不含封面'**
  String get embedCoversInShardsDesc;

  /// No description provided for @estimating.
  ///
  /// In zh, this message translates to:
  /// **'正在估算…'**
  String get estimating;

  /// No description provided for @estimateUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'估算不可用'**
  String get estimateUnavailable;

  /// No description provided for @fileExtTapBehavior.
  ///
  /// In zh, this message translates to:
  /// **'点按行为'**
  String get fileExtTapBehavior;

  /// No description provided for @readBackupsListFailed.
  ///
  /// In zh, this message translates to:
  /// **'读取备份列表失败：{error}'**
  String readBackupsListFailed(Object error);

  /// No description provided for @trackStateQueued.
  ///
  /// In zh, this message translates to:
  /// **'排队'**
  String get trackStateQueued;

  /// No description provided for @trackStateDownloading.
  ///
  /// In zh, this message translates to:
  /// **'下载中'**
  String get trackStateDownloading;

  /// No description provided for @trackStateReady.
  ///
  /// In zh, this message translates to:
  /// **'就绪'**
  String get trackStateReady;

  /// No description provided for @trackStatePlaying.
  ///
  /// In zh, this message translates to:
  /// **'播放中'**
  String get trackStatePlaying;

  /// No description provided for @trackStateError.
  ///
  /// In zh, this message translates to:
  /// **'错误'**
  String get trackStateError;

  /// No description provided for @playQueueTitle.
  ///
  /// In zh, this message translates to:
  /// **'播放列表'**
  String get playQueueTitle;

  /// No description provided for @webdavErrorPerm.
  ///
  /// In zh, this message translates to:
  /// **'权限错误'**
  String get webdavErrorPerm;

  /// No description provided for @webdavErrorGeneric.
  ///
  /// In zh, this message translates to:
  /// **'操作失败'**
  String get webdavErrorGeneric;

  /// No description provided for @dialogOk.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get dialogOk;

  /// No description provided for @destroyInProgress.
  ///
  /// In zh, this message translates to:
  /// **'删除中…'**
  String get destroyInProgress;

  /// No description provided for @processedOfTotal.
  ///
  /// In zh, this message translates to:
  /// **'已处理 {processed} / {total} 首'**
  String processedOfTotal(Object processed, Object total);

  /// No description provided for @destroyStopHint.
  ///
  /// In zh, this message translates to:
  /// **'停止或返回会在当前曲目结束后生效；已删除的曲目不会恢复。'**
  String get destroyStopHint;

  /// No description provided for @actionStop.
  ///
  /// In zh, this message translates to:
  /// **'终止'**
  String get actionStop;

  /// No description provided for @tagRefreshInProgress.
  ///
  /// In zh, this message translates to:
  /// **'正在更新标签'**
  String get tagRefreshInProgress;

  /// No description provided for @tagRefreshStopHint.
  ///
  /// In zh, this message translates to:
  /// **'只读取本地缓存；终止后保留已更新的曲目。'**
  String get tagRefreshStopHint;

  /// No description provided for @tagRefreshPreparing.
  ///
  /// In zh, this message translates to:
  /// **'准备中'**
  String get tagRefreshPreparing;

  /// No description provided for @recoveryTitle.
  ///
  /// In zh, this message translates to:
  /// **'需要恢复本地数据'**
  String get recoveryTitle;

  /// No description provided for @recoveryHeading.
  ///
  /// In zh, this message translates to:
  /// **'数据库初始化失败'**
  String get recoveryHeading;

  /// No description provided for @recoveryBody.
  ///
  /// In zh, this message translates to:
  /// **'请先导出全部本地数据库，再清除并重新进入应用。'**
  String get recoveryBody;

  /// No description provided for @recoveryNothingToExport.
  ///
  /// In zh, this message translates to:
  /// **'未找到可导出的本地数据库'**
  String get recoveryNothingToExport;

  /// No description provided for @recoveryExportedCount.
  ///
  /// In zh, this message translates to:
  /// **'已导出 {ok} / {count} 个数据库文件到下载目录'**
  String recoveryExportedCount(Object count, Object ok);

  /// No description provided for @recoveryExportFailed.
  ///
  /// In zh, this message translates to:
  /// **'导出失败：{error}'**
  String recoveryExportFailed(Object error);

  /// No description provided for @recoveryClearTitle.
  ///
  /// In zh, this message translates to:
  /// **'清除本地数据库？'**
  String get recoveryClearTitle;

  /// No description provided for @recoveryClearContent.
  ///
  /// In zh, this message translates to:
  /// **'建议先导出数据库。清除后请重新打开应用，源和本地索引需要重新配置。'**
  String get recoveryClearContent;

  /// No description provided for @recoveryClearPartial.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {removed} 个文件；{names} 仍被占用，未能删除。'**
  String recoveryClearPartial(int removed, String names);

  /// No description provided for @recoveryClearedCount.
  ///
  /// In zh, this message translates to:
  /// **'已清除 {count} 个数据库文件，请重新打开应用'**
  String recoveryClearedCount(Object count);

  /// No description provided for @recoveryExportAll.
  ///
  /// In zh, this message translates to:
  /// **'导出全部本地数据库'**
  String get recoveryExportAll;

  /// No description provided for @recoveryClearAndExit.
  ///
  /// In zh, this message translates to:
  /// **'清除并退出'**
  String get recoveryClearAndExit;

  /// No description provided for @recoveryClearAndReenter.
  ///
  /// In zh, this message translates to:
  /// **'清除数据并重新进入'**
  String get recoveryClearAndReenter;

  /// No description provided for @dialogCancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get dialogCancel;

  /// No description provided for @fileActionIsFolder.
  ///
  /// In zh, this message translates to:
  /// **'这是文件夹，不能按文件动作处理'**
  String get fileActionIsFolder;

  /// No description provided for @fileActionNotApplicable.
  ///
  /// In zh, this message translates to:
  /// **'「{action}」不适用于{category}'**
  String fileActionNotApplicable(Object action, Object category);

  /// No description provided for @fileActionNotApplicableGeneric.
  ///
  /// In zh, this message translates to:
  /// **'该动作不适用于这个文件'**
  String get fileActionNotApplicableGeneric;

  /// No description provided for @catMusicFile.
  ///
  /// In zh, this message translates to:
  /// **'音乐文件'**
  String get catMusicFile;

  /// No description provided for @catVideoFile.
  ///
  /// In zh, this message translates to:
  /// **'视频文件'**
  String get catVideoFile;

  /// No description provided for @catCueFile.
  ///
  /// In zh, this message translates to:
  /// **'CUE 文件'**
  String get catCueFile;

  /// No description provided for @catComicFile.
  ///
  /// In zh, this message translates to:
  /// **'漫画文件'**
  String get catComicFile;

  /// No description provided for @catOtherFile.
  ///
  /// In zh, this message translates to:
  /// **'普通文件'**
  String get catOtherFile;

  /// No description provided for @videoGestureNone.
  ///
  /// In zh, this message translates to:
  /// **'无操作'**
  String get videoGestureNone;

  /// No description provided for @videoGestureBack10s.
  ///
  /// In zh, this message translates to:
  /// **'后退 10 秒'**
  String get videoGestureBack10s;

  /// No description provided for @videoGestureForward10s.
  ///
  /// In zh, this message translates to:
  /// **'前进 10 秒'**
  String get videoGestureForward10s;

  /// No description provided for @videoGestureBack30s.
  ///
  /// In zh, this message translates to:
  /// **'后退 30 秒'**
  String get videoGestureBack30s;

  /// No description provided for @videoGestureForward30s.
  ///
  /// In zh, this message translates to:
  /// **'前进 30 秒'**
  String get videoGestureForward30s;

  /// No description provided for @videoGestureHoldSpeedUp.
  ///
  /// In zh, this message translates to:
  /// **'长按临时加速（松手恢复）'**
  String get videoGestureHoldSpeedUp;

  /// No description provided for @videoGesturePlayPause.
  ///
  /// In zh, this message translates to:
  /// **'播放 / 暂停'**
  String get videoGesturePlayPause;

  /// No description provided for @videoSubtitleVisible.
  ///
  /// In zh, this message translates to:
  /// **'显示字幕'**
  String get videoSubtitleVisible;

  /// No description provided for @videoSubtitleHidden.
  ///
  /// In zh, this message translates to:
  /// **'不显示'**
  String get videoSubtitleHidden;

  /// No description provided for @videoTapOpen.
  ///
  /// In zh, this message translates to:
  /// **'打开视频'**
  String get videoTapOpen;

  /// No description provided for @videoTapDownload.
  ///
  /// In zh, this message translates to:
  /// **'下载'**
  String get videoTapDownload;

  /// No description provided for @musicTapDownload.
  ///
  /// In zh, this message translates to:
  /// **'下载音乐'**
  String get musicTapDownload;

  /// No description provided for @musicTapPlayCached.
  ///
  /// In zh, this message translates to:
  /// **'播放（已缓存则播放，否则下载）'**
  String get musicTapPlayCached;

  /// No description provided for @libSortByName.
  ///
  /// In zh, this message translates to:
  /// **'按名称'**
  String get libSortByName;

  /// No description provided for @libSortByAlbumTrack.
  ///
  /// In zh, this message translates to:
  /// **'按曲序'**
  String get libSortByAlbumTrack;

  /// No description provided for @cueMultiSliceLabel.
  ///
  /// In zh, this message translates to:
  /// **'多歌曲合并分片'**
  String get cueMultiSliceLabel;

  /// No description provided for @artistUnknown.
  ///
  /// In zh, this message translates to:
  /// **'未知艺术家'**
  String get artistUnknown;

  /// No description provided for @albumUnknown.
  ///
  /// In zh, this message translates to:
  /// **'未知专辑'**
  String get albumUnknown;

  /// No description provided for @snackGotIt.
  ///
  /// In zh, this message translates to:
  /// **'知道了'**
  String get snackGotIt;

  /// No description provided for @rootFolder.
  ///
  /// In zh, this message translates to:
  /// **'根目录'**
  String get rootFolder;

  /// No description provided for @folderPickerTitle.
  ///
  /// In zh, this message translates to:
  /// **'{purpose}：{folder}'**
  String folderPickerTitle(Object folder, Object purpose);

  /// No description provided for @webdavErrorPermDetail.
  ///
  /// In zh, this message translates to:
  /// **'权限不足或未授权（401/403）'**
  String get webdavErrorPermDetail;

  /// No description provided for @itemWithMessage.
  ///
  /// In zh, this message translates to:
  /// **'{name}：{message}'**
  String itemWithMessage(Object message, Object name);

  /// No description provided for @accountWithName.
  ///
  /// In zh, this message translates to:
  /// **'{name}（{user}）'**
  String accountWithName(Object name, Object user);

  /// No description provided for @labelValuePair.
  ///
  /// In zh, this message translates to:
  /// **'{label}：{value}'**
  String labelValuePair(Object label, Object value);

  /// No description provided for @syncOperationFailed.
  ///
  /// In zh, this message translates to:
  /// **'操作失败：{error}'**
  String syncOperationFailed(Object error);

  /// No description provided for @syncUnknownError.
  ///
  /// In zh, this message translates to:
  /// **'未知错误'**
  String get syncUnknownError;

  /// No description provided for @syncNoChanges.
  ///
  /// In zh, this message translates to:
  /// **'无变更'**
  String get syncNoChanges;

  /// No description provided for @syncListSep.
  ///
  /// In zh, this message translates to:
  /// **'；'**
  String get syncListSep;

  /// No description provided for @syncNotePrefix.
  ///
  /// In zh, this message translates to:
  /// **'注意：'**
  String get syncNotePrefix;

  /// No description provided for @nameJoiner.
  ///
  /// In zh, this message translates to:
  /// **'、'**
  String get nameJoiner;

  /// No description provided for @progressPreparing.
  ///
  /// In zh, this message translates to:
  /// **'准备中…'**
  String get progressPreparing;

  /// No description provided for @progressDone.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get progressDone;

  /// No description provided for @progressScanningCloudCredentials.
  ///
  /// In zh, this message translates to:
  /// **'扫描云端凭证…'**
  String get progressScanningCloudCredentials;

  /// No description provided for @progressScanningPlaylists.
  ///
  /// In zh, this message translates to:
  /// **'扫描歌单…'**
  String get progressScanningPlaylists;

  /// No description provided for @progressUploadingCredentials.
  ///
  /// In zh, this message translates to:
  /// **'上传凭证…'**
  String get progressUploadingCredentials;

  /// No description provided for @progressDownloadingCredentials.
  ///
  /// In zh, this message translates to:
  /// **'下载凭证…'**
  String get progressDownloadingCredentials;

  /// No description provided for @progressMergingPlaylists.
  ///
  /// In zh, this message translates to:
  /// **'合并歌单…'**
  String get progressMergingPlaylists;

  /// No description provided for @progressCompactingPlaylistDeletions.
  ///
  /// In zh, this message translates to:
  /// **'清理歌单删除记录…'**
  String get progressCompactingPlaylistDeletions;

  /// No description provided for @progressReadingCloudIndex.
  ///
  /// In zh, this message translates to:
  /// **'读取云端曲库索引…'**
  String get progressReadingCloudIndex;

  /// No description provided for @progressAdoptingCloudTracks.
  ///
  /// In zh, this message translates to:
  /// **'采纳云端 {count} 首…'**
  String progressAdoptingCloudTracks(Object count);

  /// No description provided for @progressUploadingTombstones.
  ///
  /// In zh, this message translates to:
  /// **'上传 {count} 条删除记录…'**
  String progressUploadingTombstones(Object count);

  /// No description provided for @progressAppendingSegments.
  ///
  /// In zh, this message translates to:
  /// **'追加 {count} 首到云端增量分片…'**
  String progressAppendingSegments(Object count);

  /// No description provided for @progressUploadingFullShards.
  ///
  /// In zh, this message translates to:
  /// **'上传完整曲库分片…'**
  String get progressUploadingFullShards;

  /// No description provided for @progressPackingBackup.
  ///
  /// In zh, this message translates to:
  /// **'打包凭证 / 音乐库 / 漫画库 / 文件夹 / 歌单…'**
  String get progressPackingBackup;

  /// No description provided for @progressDownloadingRestore.
  ///
  /// In zh, this message translates to:
  /// **'下载并恢复…'**
  String get progressDownloadingRestore;

  /// No description provided for @progressGeneratingBackup.
  ///
  /// In zh, this message translates to:
  /// **'生成备份…'**
  String get progressGeneratingBackup;

  /// No description provided for @progressWritingDownloads.
  ///
  /// In zh, this message translates to:
  /// **'写入下载目录…'**
  String get progressWritingDownloads;

  /// No description provided for @progressUnpackingRestore.
  ///
  /// In zh, this message translates to:
  /// **'解包并恢复…'**
  String get progressUnpackingRestore;

  /// No description provided for @warnCredentialsSkippedNoKey.
  ///
  /// In zh, this message translates to:
  /// **'凭证同步已跳过（未设置统一加密密钥）'**
  String get warnCredentialsSkippedNoKey;

  /// No description provided for @warnCredentialScanSkipped.
  ///
  /// In zh, this message translates to:
  /// **'凭证扫描跳过：{e}'**
  String warnCredentialScanSkipped(Object e);

  /// No description provided for @warnLeftoverTombstones.
  ///
  /// In zh, this message translates to:
  /// **'重建后仍残留 {count} 条墓碑（有活行与墓碑同时存在），建议检查数据'**
  String warnLeftoverTombstones(Object count);

  /// No description provided for @stepPlaylistsMerged.
  ///
  /// In zh, this message translates to:
  /// **'歌单已合并（{count} 个）'**
  String stepPlaylistsMerged(Object count);

  /// No description provided for @stepCredentialsUploaded.
  ///
  /// In zh, this message translates to:
  /// **'凭证已同步到云端（{count} 个服务器）'**
  String stepCredentialsUploaded(Object count);

  /// No description provided for @stepCloudNoCredentials.
  ///
  /// In zh, this message translates to:
  /// **'云端暂无凭证文件'**
  String get stepCloudNoCredentials;

  /// No description provided for @stepPlaylistsSynced.
  ///
  /// In zh, this message translates to:
  /// **'歌单已同步（{count} 个）'**
  String stepPlaylistsSynced(Object count);

  /// No description provided for @stepPlaylistDeletionsCompacted.
  ///
  /// In zh, this message translates to:
  /// **'歌单删除记录已清理'**
  String get stepPlaylistDeletionsCompacted;

  /// No description provided for @stepIncrementalNoChange.
  ///
  /// In zh, this message translates to:
  /// **'增量同步：无变化（未上传任何内容）'**
  String get stepIncrementalNoChange;

  /// No description provided for @stepIncrementalUploaded.
  ///
  /// In zh, this message translates to:
  /// **'增量同步：上传 {uploaded} 首，采纳 {adopted} 首，删除 {tombs} 条'**
  String stepIncrementalUploaded(Object adopted, Object tombs, Object uploaded);

  /// No description provided for @stepClearedDeadTombstones.
  ///
  /// In zh, this message translates to:
  /// **'清理了 {count} 条已失效的墓碑'**
  String stepClearedDeadTombstones(Object count);

  /// No description provided for @stepRebuildDone.
  ///
  /// In zh, this message translates to:
  /// **'重建完成：{shards} 个分片，base 覆盖到 rev {rev}（本机 {localCount} 首）'**
  String stepRebuildDone(Object localCount, Object rev, Object shards);

  /// No description provided for @stepBackupDone.
  ///
  /// In zh, this message translates to:
  /// **'备份完成'**
  String get stepBackupDone;

  /// No description provided for @stepRestoreDone.
  ///
  /// In zh, this message translates to:
  /// **'恢复完成'**
  String get stepRestoreDone;

  /// No description provided for @stepLocalBackupImported.
  ///
  /// In zh, this message translates to:
  /// **'本地备份已导入'**
  String get stepLocalBackupImported;

  /// No description provided for @errNoWebdavAccount.
  ///
  /// In zh, this message translates to:
  /// **'请先添加 WebDAV 账号'**
  String get errNoWebdavAccount;

  /// No description provided for @vaultSummaryAccounts.
  ///
  /// In zh, this message translates to:
  /// **'账号：新增 {imported}，更新 {updated}；'**
  String vaultSummaryAccounts(Object imported, Object updated);

  /// No description provided for @vaultSummaryPasswords.
  ///
  /// In zh, this message translates to:
  /// **'密码恢复 {passwordsRestored}，留空 {passwordsMissing}'**
  String vaultSummaryPasswords(
    Object passwordsMissing,
    Object passwordsRestored,
  );

  /// No description provided for @vaultSummaryMissingNote.
  ///
  /// In zh, this message translates to:
  /// **'（缺少统一解密密钥，可稍后手动填写）'**
  String get vaultSummaryMissingNote;

  /// No description provided for @vaultSummarySkipped.
  ///
  /// In zh, this message translates to:
  /// **'；跳过 {count} 个不支持的源类型'**
  String vaultSummarySkipped(Object count);

  /// No description provided for @vaultSyncedEncrypted.
  ///
  /// In zh, this message translates to:
  /// **'账号凭证已同步到云端（密码已加密）'**
  String get vaultSyncedEncrypted;

  /// No description provided for @vaultSyncedPlaintext.
  ///
  /// In zh, this message translates to:
  /// **'账号凭证已同步到云端（明文密码）'**
  String get vaultSyncedPlaintext;

  /// No description provided for @vaultCloudNoFile.
  ///
  /// In zh, this message translates to:
  /// **'云端暂无凭证文件（{remotePath}），已跳过'**
  String vaultCloudNoFile(Object remotePath);

  /// No description provided for @vaultRestoredFromCloud.
  ///
  /// In zh, this message translates to:
  /// **'已从云端恢复账号凭证：{summary}'**
  String vaultRestoredFromCloud(Object summary);

  /// No description provided for @errVaultDestNotConfigured.
  ///
  /// In zh, this message translates to:
  /// **'凭证同步目的地源未配置'**
  String get errVaultDestNotConfigured;

  /// No description provided for @errBackupDestNotConfigured.
  ///
  /// In zh, this message translates to:
  /// **'备份目的地源未配置'**
  String get errBackupDestNotConfigured;

  /// No description provided for @backupDoneLatest.
  ///
  /// In zh, this message translates to:
  /// **'已备份到 {remote}（{size}；并更新 latest）'**
  String backupDoneLatest(Object remote, Object size);

  /// No description provided for @errBackupEncryptedNeedPassphrase.
  ///
  /// In zh, this message translates to:
  /// **'此备份已加密，请输入口令'**
  String get errBackupEncryptedNeedPassphrase;

  /// No description provided for @errBackupUnrecognizedContent.
  ///
  /// In zh, this message translates to:
  /// **'无法识别的备份内容'**
  String get errBackupUnrecognizedContent;

  /// No description provided for @backupRestoredFull.
  ///
  /// In zh, this message translates to:
  /// **'备份已恢复：{count} 个服务器、音乐库与歌单已写回'**
  String backupRestoredFull(Object count);

  /// No description provided for @backupRestoredMissingPasswords.
  ///
  /// In zh, this message translates to:
  /// **'备份已恢复，但以下服务器的密码无法解密并已留空：{missing}。请在账号管理中补填。'**
  String backupRestoredMissingPasswords(Object missing);

  /// No description provided for @errNotBackupArchive.
  ///
  /// In zh, this message translates to:
  /// **'这是 {kind} 类文件，不是备份归档'**
  String errNotBackupArchive(Object kind);

  /// No description provided for @errPlaylistKindMismatch.
  ///
  /// In zh, this message translates to:
  /// **'这是 {kind} 类文件，不是歌单文档（期望 {expected}）'**
  String errPlaylistKindMismatch(Object expected, Object kind);

  /// No description provided for @errPlaylistMissingId.
  ///
  /// In zh, this message translates to:
  /// **'歌单文档缺少 playlistId，无法识别'**
  String get errPlaylistMissingId;

  /// No description provided for @errPlaylistDeletionKindMismatch.
  ///
  /// In zh, this message translates to:
  /// **'这是 {kind} 类文件，不是歌单删除记录（期望 {expected}）'**
  String errPlaylistDeletionKindMismatch(Object expected, Object kind);

  /// No description provided for @errPlaylistDeletionMissingId.
  ///
  /// In zh, this message translates to:
  /// **'歌单删除记录缺少 playlistId，无法识别'**
  String get errPlaylistDeletionMissingId;

  /// No description provided for @errVaultKindMismatch.
  ///
  /// In zh, this message translates to:
  /// **'这是 {kind} 类文件，不是凭证库（期望 {expected}）'**
  String errVaultKindMismatch(Object expected, Object kind);

  /// No description provided for @estimateLabelWithCovers.
  ///
  /// In zh, this message translates to:
  /// **'预计 {shards} 个分片 · 含封面约 {sizeLabel}'**
  String estimateLabelWithCovers(Object shards, Object sizeLabel);

  /// No description provided for @estimateLabelNoCovers.
  ///
  /// In zh, this message translates to:
  /// **'预计 {shards} 个分片 · 不含封面约 {sizeLabel}'**
  String estimateLabelNoCovers(Object shards, Object sizeLabel);

  /// No description provided for @auditBaseShards.
  ///
  /// In zh, this message translates to:
  /// **'基础分片 {count} 个'**
  String auditBaseShards(Object count);

  /// No description provided for @auditSegments.
  ///
  /// In zh, this message translates to:
  /// **'增量 {count} 个'**
  String auditSegments(Object count);

  /// No description provided for @auditTombstones.
  ///
  /// In zh, this message translates to:
  /// **'墓碑 {count} 个'**
  String auditTombstones(Object count);

  /// No description provided for @auditTotalBytes.
  ///
  /// In zh, this message translates to:
  /// **'合计 {size}'**
  String auditTotalBytes(Object size);

  /// No description provided for @auditOrphans.
  ///
  /// In zh, this message translates to:
  /// **'孤儿文件 {count} 个'**
  String auditOrphans(Object count);

  /// No description provided for @auditMissing.
  ///
  /// In zh, this message translates to:
  /// **'缺失文件 {count} 个'**
  String auditMissing(Object count);

  /// No description provided for @exportErrUnsupportedPlatform.
  ///
  /// In zh, this message translates to:
  /// **'当前平台不支持写入系统相册/下载目录'**
  String get exportErrUnsupportedPlatform;

  /// No description provided for @exportErrSourceMissing.
  ///
  /// In zh, this message translates to:
  /// **'源文件不存在：{detail}'**
  String exportErrSourceMissing(Object detail);

  /// No description provided for @exportErrBadNativeResponse.
  ///
  /// In zh, this message translates to:
  /// **'导出失败：原生返回 {detail}'**
  String exportErrBadNativeResponse(Object detail);

  /// No description provided for @exportErrFailed.
  ///
  /// In zh, this message translates to:
  /// **'导出失败'**
  String get exportErrFailed;

  /// No description provided for @exportErrFailedWith.
  ///
  /// In zh, this message translates to:
  /// **'导出失败：{detail}'**
  String exportErrFailedWith(Object detail);

  /// No description provided for @exportErrChannelUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'原生导出通道不可用（需完整 APK）'**
  String get exportErrChannelUnavailable;

  /// No description provided for @pickerErrUnsupportedPlatform.
  ///
  /// In zh, this message translates to:
  /// **'当前平台不支持系统文件选择器'**
  String get pickerErrUnsupportedPlatform;

  /// No description provided for @pickerErrBadResponse.
  ///
  /// In zh, this message translates to:
  /// **'文件选择返回异常'**
  String get pickerErrBadResponse;

  /// No description provided for @pickerErrFailed.
  ///
  /// In zh, this message translates to:
  /// **'文件选择失败'**
  String get pickerErrFailed;

  /// No description provided for @pickerErrChannelUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'原生文件选择器不可用（需完整 APK）'**
  String get pickerErrChannelUnavailable;

  /// No description provided for @locationSystemGallery.
  ///
  /// In zh, this message translates to:
  /// **'系统相册'**
  String get locationSystemGallery;

  /// No description provided for @locationDownloads.
  ///
  /// In zh, this message translates to:
  /// **'下载目录'**
  String get locationDownloads;

  /// No description provided for @locationDownloadsSubdir.
  ///
  /// In zh, this message translates to:
  /// **'下载目录/{dir}'**
  String locationDownloadsSubdir(Object dir);

  /// No description provided for @dlChannelProgressName.
  ///
  /// In zh, this message translates to:
  /// **'同步进度'**
  String get dlChannelProgressName;

  /// No description provided for @dlChannelProgressDesc.
  ///
  /// In zh, this message translates to:
  /// **'任务队列进行中的进度'**
  String get dlChannelProgressDesc;

  /// No description provided for @dlChannelDoneName.
  ///
  /// In zh, this message translates to:
  /// **'同步完成'**
  String get dlChannelDoneName;

  /// No description provided for @dlChannelDoneDesc.
  ///
  /// In zh, this message translates to:
  /// **'全部同步完成后的结果汇总'**
  String get dlChannelDoneDesc;

  /// No description provided for @dlDoneCancelledCount.
  ///
  /// In zh, this message translates to:
  /// **'取消 {count}'**
  String dlDoneCancelledCount(Object count);

  /// No description provided for @dlDoneFailedCount.
  ///
  /// In zh, this message translates to:
  /// **'失败 {count}'**
  String dlDoneFailedCount(Object count);

  /// No description provided for @dlDoneOkCount.
  ///
  /// In zh, this message translates to:
  /// **'成功 {count}'**
  String dlDoneOkCount(Object count);

  /// No description provided for @dlDoneSep.
  ///
  /// In zh, this message translates to:
  /// **' · '**
  String get dlDoneSep;

  /// No description provided for @dlDoneTitle.
  ///
  /// In zh, this message translates to:
  /// **'同步完成：{parts}'**
  String dlDoneTitle(Object parts);

  /// No description provided for @dlErrCueMalformed.
  ///
  /// In zh, this message translates to:
  /// **'无法解析的 CUE：需要标准 FILE + TRACK/INDEX'**
  String get dlErrCueMalformed;

  /// No description provided for @dlErrOffline.
  ///
  /// In zh, this message translates to:
  /// **'网络不可用'**
  String get dlErrOffline;

  /// No description provided for @dlErrQueueCleared.
  ///
  /// In zh, this message translates to:
  /// **'队列已清空'**
  String get dlErrQueueCleared;

  /// No description provided for @dlErrQueueSchemaDrift.
  ///
  /// In zh, this message translates to:
  /// **'任务队列数据库结构过旧（{raw}）。请重启应用以升级数据库。'**
  String dlErrQueueSchemaDrift(Object raw);

  /// No description provided for @dlErrSourceUnbound.
  ///
  /// In zh, this message translates to:
  /// **'来源未绑定（{source}）'**
  String dlErrSourceUnbound(Object source);

  /// No description provided for @dlErrWritePublicFailed.
  ///
  /// In zh, this message translates to:
  /// **'写入公共目录失败'**
  String get dlErrWritePublicFailed;

  /// No description provided for @dlNetworkInterruptedRetry.
  ///
  /// In zh, this message translates to:
  /// **'网络中断，正在重试 ({attempts}/{max})'**
  String dlNetworkInterruptedRetry(Object attempts, Object max);

  /// No description provided for @dlOfflineRetryWait.
  ///
  /// In zh, this message translates to:
  /// **'网络不可用，{seconds} 秒后重试 ({attempts}/{max})'**
  String dlOfflineRetryWait(Object attempts, Object max, Object seconds);

  /// No description provided for @dlRetryExhausted.
  ///
  /// In zh, this message translates to:
  /// **'重试 {max} 次仍失败：{reason}'**
  String dlRetryExhausted(Object max, Object reason);

  /// No description provided for @netLoadGiveUpFailed.
  ///
  /// In zh, this message translates to:
  /// **'{err}\n\n已自动重试 {failures} 次仍失败，等待手动重试。'**
  String netLoadGiveUpFailed(Object err, Object failures);

  /// No description provided for @netEnqueueFailed.
  ///
  /// In zh, this message translates to:
  /// **'加入下载失败：{err}'**
  String netEnqueueFailed(Object err);

  /// No description provided for @netStreamingExperimental.
  ///
  /// In zh, this message translates to:
  /// **'音乐流式传输未打开，请先在设置里打开'**
  String get netStreamingExperimental;

  /// No description provided for @netParsingCue.
  ///
  /// In zh, this message translates to:
  /// **'正在解析 CUE…'**
  String get netParsingCue;

  /// No description provided for @netCueReadFailed.
  ///
  /// In zh, this message translates to:
  /// **'读取 CUE 失败：{e}'**
  String netCueReadFailed(Object e);

  /// No description provided for @netCueGroupTitle.
  ///
  /// In zh, this message translates to:
  /// **'{tracks} 曲'**
  String netCueGroupTitle(Object tracks);

  /// No description provided for @netCueGroupTitleMulti.
  ///
  /// In zh, this message translates to:
  /// **'{tracks} 曲 · {files}'**
  String netCueGroupTitleMulti(Object files, Object tracks);

  /// No description provided for @netCueGroupSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'将整张专辑按分片导入音乐库。'**
  String get netCueGroupSubtitle;

  /// No description provided for @netCueDownloadFailed.
  ///
  /// In zh, this message translates to:
  /// **'CUE 下载失败：{e}'**
  String netCueDownloadFailed(Object e);

  /// No description provided for @netItemSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'{category} · 点按＝{action}'**
  String netItemSubtitle(Object action, Object category);

  /// No description provided for @netCacheFolderAudio.
  ///
  /// In zh, this message translates to:
  /// **'缓存文件夹中的音频'**
  String get netCacheFolderAudio;

  /// No description provided for @netCacheFolderAudioDesc.
  ///
  /// In zh, this message translates to:
  /// **'递归扫描，音频进缓存并进音乐库'**
  String get netCacheFolderAudioDesc;

  /// No description provided for @netDownloadWholeFolder.
  ///
  /// In zh, this message translates to:
  /// **'下载整个文件夹'**
  String get netDownloadWholeFolder;

  /// No description provided for @netDownloadWholeFolderDesc.
  ///
  /// In zh, this message translates to:
  /// **'递归下载目录树，不挑文件类型'**
  String get netDownloadWholeFolderDesc;

  /// No description provided for @netDefaultActionFromSettings.
  ///
  /// In zh, this message translates to:
  /// **'设置里的默认动作'**
  String get netDefaultActionFromSettings;

  /// No description provided for @netExperimentalNoDownload.
  ///
  /// In zh, this message translates to:
  /// **'不下载、不进音乐库'**
  String get netExperimentalNoDownload;

  /// No description provided for @netDownloadToGallery.
  ///
  /// In zh, this message translates to:
  /// **'下载到系统相册'**
  String get netDownloadToGallery;

  /// No description provided for @netDownloadToGalleryDesc.
  ///
  /// In zh, this message translates to:
  /// **'保存到 Movies/WebdavMediaManager'**
  String get netDownloadToGalleryDesc;

  /// No description provided for @netCopyTo.
  ///
  /// In zh, this message translates to:
  /// **'复制到…'**
  String get netCopyTo;

  /// No description provided for @netMoveTo.
  ///
  /// In zh, this message translates to:
  /// **'移动到…'**
  String get netMoveTo;

  /// No description provided for @netNewName.
  ///
  /// In zh, this message translates to:
  /// **'新名称'**
  String get netNewName;

  /// No description provided for @netTapDownload.
  ///
  /// In zh, this message translates to:
  /// **'点按下载'**
  String get netTapDownload;

  /// No description provided for @netSelectedCount.
  ///
  /// In zh, this message translates to:
  /// **'已选 {n} 项'**
  String netSelectedCount(Object n);

  /// No description provided for @netCachingMusic.
  ///
  /// In zh, this message translates to:
  /// **'正在缓存音乐…'**
  String get netCachingMusic;

  /// No description provided for @netNoNewAudio.
  ///
  /// In zh, this message translates to:
  /// **'这里没有新的音频'**
  String get netNoNewAudio;

  /// No description provided for @netEnqueueing.
  ///
  /// In zh, this message translates to:
  /// **'正在加入任务队列…'**
  String get netEnqueueing;

  /// No description provided for @netNothingDownloadable.
  ///
  /// In zh, this message translates to:
  /// **'所选内容里没有可下载的文件'**
  String get netNothingDownloadable;

  /// No description provided for @netEnqueuedCount.
  ///
  /// In zh, this message translates to:
  /// **'已加入 {n} 项'**
  String netEnqueuedCount(Object n);

  /// No description provided for @netEnqueueFailedFolders.
  ///
  /// In zh, this message translates to:
  /// **'失败 {n} 个文件夹'**
  String netEnqueueFailedFolders(Object n);

  /// No description provided for @netJoinSep.
  ///
  /// In zh, this message translates to:
  /// **'，'**
  String get netJoinSep;

  /// No description provided for @netFolder.
  ///
  /// In zh, this message translates to:
  /// **'文件夹'**
  String get netFolder;

  /// No description provided for @netVideo.
  ///
  /// In zh, this message translates to:
  /// **'视频'**
  String get netVideo;

  /// No description provided for @netAudio.
  ///
  /// In zh, this message translates to:
  /// **'音频'**
  String get netAudio;

  /// No description provided for @netFile.
  ///
  /// In zh, this message translates to:
  /// **'文件'**
  String get netFile;

  /// No description provided for @netConfirmDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认删除'**
  String get netConfirmDeleteTitle;

  /// No description provided for @netConfirmDeleteMsg.
  ///
  /// In zh, this message translates to:
  /// **'确定删除「{name}」？此操作不可撤销。'**
  String netConfirmDeleteMsg(Object name);

  /// No description provided for @ntfAllDone.
  ///
  /// In zh, this message translates to:
  /// **'全部同步完成'**
  String get ntfAllDone;

  /// No description provided for @ntfDoneCount.
  ///
  /// In zh, this message translates to:
  /// **'已完成 {done} / {total}'**
  String ntfDoneCount(Object done, Object total);

  /// No description provided for @ntfDoneCountPercent.
  ///
  /// In zh, this message translates to:
  /// **'总进度 {percent}% · 已完成 {done} / {total}'**
  String ntfDoneCountPercent(Object done, Object percent, Object total);

  /// No description provided for @ntfDoneWithFailures.
  ///
  /// In zh, this message translates to:
  /// **'同步结束（有失败）'**
  String get ntfDoneWithFailures;

  /// No description provided for @ntfDownloadingTitle.
  ///
  /// In zh, this message translates to:
  /// **'正在同步（第 {index} / {total} 个）'**
  String ntfDownloadingTitle(Object index, Object total);

  /// No description provided for @ntfImportanceOff.
  ///
  /// In zh, this message translates to:
  /// **'已关闭'**
  String get ntfImportanceOff;

  /// No description provided for @ntfImportanceMin.
  ///
  /// In zh, this message translates to:
  /// **'最低'**
  String get ntfImportanceMin;

  /// No description provided for @ntfImportanceLow.
  ///
  /// In zh, this message translates to:
  /// **'低'**
  String get ntfImportanceLow;

  /// No description provided for @ntfImportanceDefault.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get ntfImportanceDefault;

  /// No description provided for @ntfImportanceHigh.
  ///
  /// In zh, this message translates to:
  /// **'高'**
  String get ntfImportanceHigh;

  /// No description provided for @ntfImportanceMax.
  ///
  /// In zh, this message translates to:
  /// **'最高'**
  String get ntfImportanceMax;

  /// No description provided for @ntfMediaChannelName.
  ///
  /// In zh, this message translates to:
  /// **'音乐播放'**
  String get ntfMediaChannelName;

  /// No description provided for @ntfMediaChannelDesc.
  ///
  /// In zh, this message translates to:
  /// **'正在播放的音乐控制'**
  String get ntfMediaChannelDesc;

  /// No description provided for @ntfStatusBlocked.
  ///
  /// In zh, this message translates to:
  /// **'已关闭（请在系统通知设置中重新开启）'**
  String get ntfStatusBlocked;

  /// No description provided for @ntfStatusChecking.
  ///
  /// In zh, this message translates to:
  /// **'正在检查…'**
  String get ntfStatusChecking;

  /// No description provided for @ntfStatusCreated.
  ///
  /// In zh, this message translates to:
  /// **'已创建'**
  String get ntfStatusCreated;

  /// No description provided for @ntfStatusCreatedImportance.
  ///
  /// In zh, this message translates to:
  /// **'已创建 · 重要性 {importance}'**
  String ntfStatusCreatedImportance(Object importance);

  /// No description provided for @ntfStatusNoChannels.
  ///
  /// In zh, this message translates to:
  /// **'当前平台无通知通道'**
  String get ntfStatusNoChannels;

  /// No description provided for @ntfStatusNotCreated.
  ///
  /// In zh, this message translates to:
  /// **'未创建'**
  String get ntfStatusNotCreated;

  /// No description provided for @ntfSummaryCancelled.
  ///
  /// In zh, this message translates to:
  /// **'取消：{count} 个'**
  String ntfSummaryCancelled(Object count);

  /// No description provided for @ntfSummaryFailed.
  ///
  /// In zh, this message translates to:
  /// **'失败：{count} 个'**
  String ntfSummaryFailed(Object count);

  /// No description provided for @ntfSummaryOk.
  ///
  /// In zh, this message translates to:
  /// **'成功：{count} 个'**
  String ntfSummaryOk(Object count);

  /// No description provided for @ntfSelfTestAndroidOnly.
  ///
  /// In zh, this message translates to:
  /// **'仅 Android 支持'**
  String get ntfSelfTestAndroidOnly;

  /// No description provided for @ntfSelfTestBlocked.
  ///
  /// In zh, this message translates to:
  /// **'系统已关闭本应用的通知'**
  String get ntfSelfTestBlocked;

  /// No description provided for @ntfSelfTestBody.
  ///
  /// In zh, this message translates to:
  /// **'测试通知 · 50% · 已完成 0 / 1'**
  String get ntfSelfTestBody;

  /// No description provided for @ntfSelfTestSummary.
  ///
  /// In zh, this message translates to:
  /// **'成功：1 个（测试）'**
  String get ntfSelfTestSummary;

  /// No description provided for @libQueuedCount.
  ///
  /// In zh, this message translates to:
  /// **'已加入 {count} 项同步'**
  String libQueuedCount(Object count);

  /// No description provided for @libQueuedUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'{count} 项来源不可用'**
  String libQueuedUnavailable(Object count);

  /// No description provided for @libQueuedAdded.
  ///
  /// In zh, this message translates to:
  /// **'已加入同步'**
  String get libQueuedAdded;

  /// No description provided for @cueGroupDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除整个 CUE 缓存组？'**
  String get cueGroupDeleteTitle;

  /// No description provided for @cueGroupDeleteTitleMulti.
  ///
  /// In zh, this message translates to:
  /// **'删除多个 CUE 缓存组？'**
  String get cueGroupDeleteTitleMulti;

  /// No description provided for @cueGroupDeleteBodyIntro.
  ///
  /// In zh, this message translates to:
  /// **'将删除整组：'**
  String get cueGroupDeleteBodyIntro;

  /// No description provided for @cueGroupDeleteBodyIntroCount.
  ///
  /// In zh, this message translates to:
  /// **'将删除 {count} 个 CUE 组：'**
  String cueGroupDeleteBodyIntroCount(Object count);

  /// No description provided for @moreFilesCount.
  ///
  /// In zh, this message translates to:
  /// **'…共 {count} 个文件'**
  String moreFilesCount(Object count);

  /// No description provided for @cueGroupDeleteWhole.
  ///
  /// In zh, this message translates to:
  /// **'删除整组'**
  String get cueGroupDeleteWhole;

  /// No description provided for @cueGroupDeleted.
  ///
  /// In zh, this message translates to:
  /// **'已删除 CUE 缓存组（{count} 个文件）'**
  String cueGroupDeleted(Object count);

  /// No description provided for @cacheDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除本地音频缓存？'**
  String get cacheDeleteTitle;

  /// No description provided for @cacheDeleteBodyOne.
  ///
  /// In zh, this message translates to:
  /// **'将删除「{name}」的音频缓存，标签与封面保留。'**
  String cacheDeleteBodyOne(Object name);

  /// No description provided for @cacheDeleteBodyMany.
  ///
  /// In zh, this message translates to:
  /// **'将删除 {count} 个缓存文件，标签与封面保留。'**
  String cacheDeleteBodyMany(Object count);

  /// No description provided for @cacheDeletedCount.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 个本地音频缓存'**
  String cacheDeletedCount(Object count);

  /// No description provided for @destroyTracksTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除所选曲目？'**
  String get destroyTracksTitle;

  /// No description provided for @destroyTracksBody.
  ///
  /// In zh, this message translates to:
  /// **'将删除 {count} 首曲目（缓存、库记录、元数据与封面），不可恢复。'**
  String destroyTracksBody(Object count);

  /// No description provided for @destroyTracksCueNote.
  ///
  /// In zh, this message translates to:
  /// **'（CUE 分片整组删除）'**
  String get destroyTracksCueNote;

  /// No description provided for @destroyAction.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get destroyAction;

  /// No description provided for @destroyedTracksCount.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 首曲目'**
  String destroyedTracksCount(Object count);

  /// No description provided for @shareCueUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'CUE 音轨不支持分享'**
  String get shareCueUnsupported;

  /// No description provided for @shareCueUnsupportedAndNotLocal.
  ///
  /// In zh, this message translates to:
  /// **'CUE 音轨不支持分享；其余曲目尚未下载到本地'**
  String get shareCueUnsupportedAndNotLocal;

  /// No description provided for @shareNotLocalOne.
  ///
  /// In zh, this message translates to:
  /// **'该曲目尚未下载到本地，无法分享'**
  String get shareNotLocalOne;

  /// No description provided for @shareNotLocalAll.
  ///
  /// In zh, this message translates to:
  /// **'所选曲目均未下载到本地，无法分享'**
  String get shareNotLocalAll;

  /// No description provided for @shareCueSkipped.
  ///
  /// In zh, this message translates to:
  /// **'已跳过 {count} 首 CUE 音轨（不支持分享）'**
  String shareCueSkipped(Object count);

  /// No description provided for @shareNotLocalSkipped.
  ///
  /// In zh, this message translates to:
  /// **'已跳过 {count} 首未下载曲目'**
  String shareNotLocalSkipped(Object count);

  /// No description provided for @shareNothingToShare.
  ///
  /// In zh, this message translates to:
  /// **'没有可分享的文件'**
  String get shareNothingToShare;

  /// No description provided for @shareDoneCount.
  ///
  /// In zh, this message translates to:
  /// **'已分享 {count} 个文件'**
  String shareDoneCount(Object count);

  /// No description provided for @shareFailed.
  ///
  /// In zh, this message translates to:
  /// **'分享失败：{reason}'**
  String shareFailed(Object reason);

  /// No description provided for @shareNameTitle.
  ///
  /// In zh, this message translates to:
  /// **'分享文件名'**
  String get shareNameTitle;

  /// No description provided for @shareRenameTemplateHint.
  ///
  /// In zh, this message translates to:
  /// **'留空字段自动去掉多余分隔符，扩展名始终保留。'**
  String get shareRenameTemplateHint;

  /// No description provided for @fileNameLabel.
  ///
  /// In zh, this message translates to:
  /// **'文件名'**
  String get fileNameLabel;

  /// No description provided for @shareExtFixed.
  ///
  /// In zh, this message translates to:
  /// **'扩展名固定为 {ext}'**
  String shareExtFixed(Object ext);

  /// No description provided for @shareOriginalFile.
  ///
  /// In zh, this message translates to:
  /// **'原文件：{name}'**
  String shareOriginalFile(Object name);

  /// No description provided for @shareUseOriginalName.
  ///
  /// In zh, this message translates to:
  /// **'用原文件名'**
  String get shareUseOriginalName;

  /// No description provided for @shareAction.
  ///
  /// In zh, this message translates to:
  /// **'分享'**
  String get shareAction;

  /// No description provided for @searchPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'搜索标题 / 艺术家 / 专辑'**
  String get searchPlaceholder;

  /// No description provided for @searchAction.
  ///
  /// In zh, this message translates to:
  /// **'搜索'**
  String get searchAction;

  /// No description provided for @closeSearch.
  ///
  /// In zh, this message translates to:
  /// **'关闭搜索'**
  String get closeSearch;

  /// No description provided for @sortTooltip.
  ///
  /// In zh, this message translates to:
  /// **'排序'**
  String get sortTooltip;

  /// No description provided for @tabAlbums.
  ///
  /// In zh, this message translates to:
  /// **'专辑'**
  String get tabAlbums;

  /// No description provided for @tabArtists.
  ///
  /// In zh, this message translates to:
  /// **'作者'**
  String get tabArtists;

  /// No description provided for @tabTitles.
  ///
  /// In zh, this message translates to:
  /// **'音乐名'**
  String get tabTitles;

  /// No description provided for @tabGenres.
  ///
  /// In zh, this message translates to:
  /// **'流派'**
  String get tabGenres;

  /// No description provided for @libraryNoMatch.
  ///
  /// In zh, this message translates to:
  /// **'无匹配曲目'**
  String get libraryNoMatch;

  /// No description provided for @genreEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无流派：下载带流派元数据的曲目后出现。'**
  String get genreEmpty;

  /// No description provided for @noMatchResult.
  ///
  /// In zh, this message translates to:
  /// **'无匹配结果'**
  String get noMatchResult;

  /// No description provided for @updateCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已终止'**
  String get updateCancelled;

  /// No description provided for @updateDone.
  ///
  /// In zh, this message translates to:
  /// **'更新完成'**
  String get updateDone;

  /// No description provided for @updateSummary.
  ///
  /// In zh, this message translates to:
  /// **'{a}：更新 {b} 首，跳过 {c} 首，失败 {d} 首'**
  String updateSummary(Object a, Object b, Object c, Object d);

  /// No description provided for @deleteCacheKeepMeta.
  ///
  /// In zh, this message translates to:
  /// **'清理缓存（保留标签）'**
  String get deleteCacheKeepMeta;

  /// No description provided for @updateTags.
  ///
  /// In zh, this message translates to:
  /// **'更新标签'**
  String get updateTags;

  /// No description provided for @downloadUncachedTracks.
  ///
  /// In zh, this message translates to:
  /// **'下载未缓存曲目'**
  String get downloadUncachedTracks;

  /// No description provided for @libraryTracksEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无曲目'**
  String get libraryTracksEmpty;

  /// No description provided for @sourceUnbound.
  ///
  /// In zh, this message translates to:
  /// **'来源未绑定'**
  String get sourceUnbound;

  /// No description provided for @downloadingPercent.
  ///
  /// In zh, this message translates to:
  /// **'下载中 {p}%'**
  String downloadingPercent(Object p);

  /// No description provided for @libraryEmptyGuide.
  ///
  /// In zh, this message translates to:
  /// **'暂无曲目：可在文件源扫描入库，或下载后进入曲库。'**
  String get libraryEmptyGuide;

  /// No description provided for @libraryRefreshFailed.
  ///
  /// In zh, this message translates to:
  /// **'刷新音乐库失败'**
  String get libraryRefreshFailed;

  /// No description provided for @tagTitle.
  ///
  /// In zh, this message translates to:
  /// **'标题'**
  String get tagTitle;

  /// No description provided for @tagArtist.
  ///
  /// In zh, this message translates to:
  /// **'艺术家'**
  String get tagArtist;

  /// No description provided for @tagAlbumArtist.
  ///
  /// In zh, this message translates to:
  /// **'专辑艺术家'**
  String get tagAlbumArtist;

  /// No description provided for @tagAlbum.
  ///
  /// In zh, this message translates to:
  /// **'专辑'**
  String get tagAlbum;

  /// No description provided for @tagTrack.
  ///
  /// In zh, this message translates to:
  /// **'曲目'**
  String get tagTrack;

  /// No description provided for @tagDisc.
  ///
  /// In zh, this message translates to:
  /// **'碟片'**
  String get tagDisc;

  /// No description provided for @tagYear.
  ///
  /// In zh, this message translates to:
  /// **'年份'**
  String get tagYear;

  /// No description provided for @tagGenre.
  ///
  /// In zh, this message translates to:
  /// **'流派'**
  String get tagGenre;

  /// No description provided for @tagDuration.
  ///
  /// In zh, this message translates to:
  /// **'时长'**
  String get tagDuration;

  /// No description provided for @tagBitrate.
  ///
  /// In zh, this message translates to:
  /// **'比特率'**
  String get tagBitrate;

  /// No description provided for @tagSampleRate.
  ///
  /// In zh, this message translates to:
  /// **'采样率'**
  String get tagSampleRate;

  /// No description provided for @tagLanguage.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get tagLanguage;

  /// No description provided for @tagLyrics.
  ///
  /// In zh, this message translates to:
  /// **'歌词'**
  String get tagLyrics;

  /// No description provided for @errShardKindMismatch.
  ///
  /// In zh, this message translates to:
  /// **'分片类型不一致：文件头 {a}，META kind={b}'**
  String errShardKindMismatch(Object a, Object b);

  /// No description provided for @errNotWdmmFile.
  ///
  /// In zh, this message translates to:
  /// **'不是 Webdav Media Manager 文件（缺少 WDMM 标识）'**
  String get errNotWdmmFile;

  /// No description provided for @errAccountNotConnected.
  ///
  /// In zh, this message translates to:
  /// **'账号未连接：{a}'**
  String errAccountNotConnected(Object a);

  /// No description provided for @errBigintOverflow.
  ///
  /// In zh, this message translates to:
  /// **'大整数超出 {a} 字节'**
  String errBigintOverflow(Object a);

  /// No description provided for @errCloudAccountMissing.
  ///
  /// In zh, this message translates to:
  /// **'云盘账号不存在：{a}'**
  String errCloudAccountMissing(Object a);

  /// No description provided for @errCloudWriteDisabled.
  ///
  /// In zh, this message translates to:
  /// **'云盘账号不支持上传与云端写同步'**
  String get errCloudWriteDisabled;

  /// No description provided for @errEnsureDirectoryUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'该驱动不支持建目录'**
  String get errEnsureDirectoryUnsupported;

  /// No description provided for @errContentRangeUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'该驱动不支持区间读取'**
  String get errContentRangeUnsupported;

  /// No description provided for @errContentStreamUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'该驱动不支持内容流读取'**
  String get errContentStreamUnsupported;

  /// No description provided for @errUploadStreamUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'该驱动不支持上传'**
  String get errUploadStreamUnsupported;

  /// No description provided for @errDriverNotReady.
  ///
  /// In zh, this message translates to:
  /// **'云盘驱动尚未接入'**
  String get errDriverNotReady;

  /// No description provided for @errDriverNotReadyInfo.
  ///
  /// In zh, this message translates to:
  /// **'云盘驱动尚未接入：{a}'**
  String errDriverNotReadyInfo(Object a);

  /// No description provided for @errDownloadSizeUnknown.
  ///
  /// In zh, this message translates to:
  /// **'无法确定「{a}」的大小，下载已取消'**
  String errDownloadSizeUnknown(Object a);

  /// No description provided for @errNeteaseRsaKeyLength.
  ///
  /// In zh, this message translates to:
  /// **'网易 raw RSA 的密钥必须是 16 字节'**
  String get errNeteaseRsaKeyLength;

  /// No description provided for @errContentTooLarge.
  ///
  /// In zh, this message translates to:
  /// **'文件过大，无法一次性读入内存；请改用流式播放或下载。'**
  String get errContentTooLarge;

  /// No description provided for @errStreamSizeUnknown.
  ///
  /// In zh, this message translates to:
  /// **'无法确定「{a}」的大小，暂不支持流式播放'**
  String errStreamSizeUnknown(Object a);

  /// No description provided for @errWebdavNotConfigured.
  ///
  /// In zh, this message translates to:
  /// **'未配置 WebDAV'**
  String get errWebdavNotConfigured;

  /// No description provided for @errWebdavSourceNotConnected.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 未连接，无法取源内容'**
  String get errWebdavSourceNotConnected;

  /// No description provided for @errBaiduDirectLinkFailed.
  ///
  /// In zh, this message translates to:
  /// **'获取下载直链失败：{a}'**
  String errBaiduDirectLinkFailed(Object a);

  /// No description provided for @errBaiduRequestFailed.
  ///
  /// In zh, this message translates to:
  /// **'百度网盘请求失败：{a}'**
  String errBaiduRequestFailed(Object a);

  /// No description provided for @errBaiduRiskControl.
  ///
  /// In zh, this message translates to:
  /// **'{a} 百度网盘风控（触发安全策略，通常数分钟至数小时后自动解除）。refresh_token 无效或非官方渠道获取也可能触发；请确认通过 https://api.oplist.org/ 获取。'**
  String errBaiduRiskControl(Object a);

  /// No description provided for @errBaiduMissingRefreshToken.
  ///
  /// In zh, this message translates to:
  /// **'百度网盘缺少 refresh_token：请在账号表单填写 refresh_token（获取方法见 OpenList 官方文档 baidu_netdisk 驱动页）。'**
  String get errBaiduMissingRefreshToken;

  /// No description provided for @errDriver123FileNotFound.
  ///
  /// In zh, this message translates to:
  /// **'123 云盘文件不存在：{a}'**
  String errDriver123FileNotFound(Object a);

  /// No description provided for @errDriver123NetworkFailed.
  ///
  /// In zh, this message translates to:
  /// **'[123Open] 网络请求失败：{a}'**
  String errDriver123NetworkFailed(Object a);

  /// No description provided for @errDriver123RequestFailed.
  ///
  /// In zh, this message translates to:
  /// **'123 云盘请求失败：{a}'**
  String errDriver123RequestFailed(Object a);

  /// No description provided for @errMissingRefreshToken.
  ///
  /// In zh, this message translates to:
  /// **'123 云盘缺少 refresh_token：请填写 refresh_token（获取方法见 OpenList 官方文档 123_open 驱动页）'**
  String get errMissingRefreshToken;

  /// No description provided for @errMkdirRoot.
  ///
  /// In zh, this message translates to:
  /// **'不能创建根目录'**
  String get errMkdirRoot;

  /// No description provided for @errRefreshOnlineFailed.
  ///
  /// In zh, this message translates to:
  /// **'在线 API 刷新失败 (HTTP {a})：{b}。请确认 refresh_token 是通过 https://api.oplist.org/ 获取的有效令牌。'**
  String errRefreshOnlineFailed(Object a, Object b);

  /// No description provided for @errRefreshOnlineFailedNonJson.
  ///
  /// In zh, this message translates to:
  /// **'在线 API 刷新失败 (HTTP {a})：非 JSON 响应。请确认 refresh_token 是通过 https://api.oplist.org/ 获取的有效令牌。'**
  String errRefreshOnlineFailedNonJson(Object a);

  /// No description provided for @errRootOp.
  ///
  /// In zh, this message translates to:
  /// **'不能对根目录执行该操作'**
  String get errRootOp;

  /// No description provided for @errOpen115MissingRefreshToken.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘缺少 refresh_token（必填）'**
  String get errOpen115MissingRefreshToken;

  /// No description provided for @errOpen115RefreshFailed.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘 token 刷新失败（{a}）：请确认 refresh_token 有效。'**
  String errOpen115RefreshFailed(Object a);

  /// No description provided for @errOpen115ApiError.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘 API 错误（{a}）'**
  String errOpen115ApiError(Object a);

  /// No description provided for @errOpen115NetworkFailed.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘网络请求失败（{a}）'**
  String errOpen115NetworkFailed(Object a);

  /// No description provided for @errOpen115DownurlEmptyData.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘 downurl 未返回直链数据（data 为空）'**
  String get errOpen115DownurlEmptyData;

  /// No description provided for @errOpen115DownurlEmptyUrl.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘 downurl 未返回可用直链（url.url 为空）'**
  String get errOpen115DownurlEmptyUrl;

  /// No description provided for @errOpen115MissingPickCode.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘条目缺少 pick_code，无法获取直链：{a}'**
  String errOpen115MissingPickCode(Object a);

  /// No description provided for @errOpen115TokenVerifyFailed.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘 token 验证失败：{a}。请确认 access_token / refresh_token 有效。'**
  String errOpen115TokenVerifyFailed(Object a);

  /// No description provided for @errOpen115NetworkConnectFailed.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘网络连接失败（{a}）：proapi.115.com 可能无法从当前部署环境访问（数据中心 IP 可能被 115 拦截），请稍后重试或更换部署环境。'**
  String errOpen115NetworkConnectFailed(Object a);

  /// No description provided for @errOpen115DirectLinkFailed.
  ///
  /// In zh, this message translates to:
  /// **'获取 115 网盘直链失败：{a}'**
  String errOpen115DirectLinkFailed(Object a);

  /// No description provided for @errOpen115CopyRenameFailed.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘复制完成但未找到副本，无法改名为 {a}'**
  String errOpen115CopyRenameFailed(Object a);

  /// No description provided for @errOpen115FolderNotFound.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘目录不存在：{a}'**
  String errOpen115FolderNotFound(Object a);

  /// No description provided for @errOpen115FileNotFound.
  ///
  /// In zh, this message translates to:
  /// **'115 网盘文件不存在：{a}'**
  String errOpen115FileNotFound(Object a);

  /// No description provided for @errAliyunEntryOrLinkFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法获取条目或直链：{a}'**
  String errAliyunEntryOrLinkFailed(Object a);

  /// No description provided for @errAliyunMissingRefreshToken.
  ///
  /// In zh, this message translates to:
  /// **'阿里云盘缺少 refresh_token：请在账号表单填写 refresh_token（获取方法见 OpenList 官方文档 aliyundrive_open 驱动页）。'**
  String get errAliyunMissingRefreshToken;

  /// No description provided for @errAliyunNetworkFailed.
  ///
  /// In zh, this message translates to:
  /// **'[AliyundriveOpen] 网络请求失败 {a}'**
  String errAliyunNetworkFailed(Object a);

  /// No description provided for @errAliyunNoDirectLink.
  ///
  /// In zh, this message translates to:
  /// **'[AliyundriveOpen] getDownloadUrl 未返回直链（url / download_url 都为空）'**
  String get errAliyunNoDirectLink;

  /// No description provided for @errAliyunNoDriveId.
  ///
  /// In zh, this message translates to:
  /// **'[AliyundriveOpen] getDriveInfo 未返回任何 drive_id（resource / default / backup 都为空）：请确认账号已开通阿里云盘。'**
  String get errAliyunNoDriveId;

  /// No description provided for @errAliyunNonJson.
  ///
  /// In zh, this message translates to:
  /// **'非 JSON 响应：{a}'**
  String errAliyunNonJson(Object a);

  /// No description provided for @errAliyunRefreshAllFailed.
  ///
  /// In zh, this message translates to:
  /// **'[AliyundriveOpen] 刷新令牌的所有策略均失败。请依次检查：1) refresh_token 是否有效且未过期；2) api_url_address 是否可访问；3) 若使用直连 OAuth，client_id / client_secret 是否正确。尝试记录：{a}'**
  String errAliyunRefreshAllFailed(Object a);

  /// No description provided for @errTeraboxRedirectFailed.
  ///
  /// In zh, this message translates to:
  /// **'TeraBox 直链重定向失败（{a}）'**
  String errTeraboxRedirectFailed(Object a);

  /// No description provided for @errTeraboxRequestFailed.
  ///
  /// In zh, this message translates to:
  /// **'TeraBox 请求失败 {a}'**
  String errTeraboxRequestFailed(Object a);

  /// No description provided for @errTeraboxSignKeyEmpty.
  ///
  /// In zh, this message translates to:
  /// **'TeraBox 签名失败：sign3 密钥为空（上游 /api/home/info 未返回 sign3）'**
  String get errTeraboxSignKeyEmpty;

  /// No description provided for @errNeteaseApiError.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐接口报错（{a}）'**
  String errNeteaseApiError(Object a);

  /// No description provided for @errNeteaseCookieRequired.
  ///
  /// In zh, this message translates to:
  /// **'Cookie 必须同时包含 __csrf 与 MUSIC_U：请在网页版 music.163.com 登录后，从开发者工具复制完整 Cookie'**
  String get errNeteaseCookieRequired;

  /// No description provided for @errNeteaseCopyUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐云盘不支持复制（上游驱动未实现该操作）'**
  String get errNeteaseCopyUnsupported;

  /// No description provided for @errNeteaseFileNotFound.
  ///
  /// In zh, this message translates to:
  /// **'文件不存在：{a}'**
  String errNeteaseFileNotFound(Object a);

  /// No description provided for @errNeteaseLoginExpired.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐登录态已失效（{a}）。Cookie 可能已过期，请重新登录网页版并更新 Cookie'**
  String errNeteaseLoginExpired(Object a);

  /// No description provided for @errNeteaseMkdirUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐云盘不支持新建文件夹（上游驱动未实现该操作）'**
  String get errNeteaseMkdirUnsupported;

  /// No description provided for @errNeteaseMoveUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐云盘不支持移动（上游驱动未实现该操作）'**
  String get errNeteaseMoveUnsupported;

  /// No description provided for @errNeteaseNoSongLink.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐未返回播放链接（可能是 VIP / 版权受限 / 已下架的歌曲）'**
  String get errNeteaseNoSongLink;

  /// No description provided for @errNeteaseNonJson.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐返回了非 JSON 响应：{a}'**
  String errNeteaseNonJson(Object a);

  /// No description provided for @errNeteaseRenameUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐云盘不支持重命名（上游驱动未实现该操作）'**
  String get errNeteaseRenameUnsupported;

  /// No description provided for @errNeteaseRequestFailed.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐请求失败：{a}'**
  String errNeteaseRequestFailed(Object a);

  /// No description provided for @errNeteaseRootDelete.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐不支持删除根目录'**
  String get errNeteaseRootDelete;

  /// No description provided for @errNeteaseUnexpectedStructure.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐返回了非预期结构：{a}'**
  String errNeteaseUnexpectedStructure(Object a);

  /// No description provided for @errNeteaseUnknownCrypto.
  ///
  /// In zh, this message translates to:
  /// **'未知的加密方式：{a}'**
  String errNeteaseUnknownCrypto(Object a);

  /// No description provided for @errCryptBadCipherLength.
  ///
  /// In zh, this message translates to:
  /// **'crypt 密文长度不合法：{a}'**
  String errCryptBadCipherLength(Object a);

  /// No description provided for @errCryptBlockDecryptFailed.
  ///
  /// In zh, this message translates to:
  /// **'crypt 第 {a} 块解密失败（内容损坏或密钥不匹配）'**
  String errCryptBlockDecryptFailed(Object a);

  /// No description provided for @errCryptBlockRangeDecryptFailed.
  ///
  /// In zh, this message translates to:
  /// **'crypt 第 {a} 块起解密失败（内容损坏或密钥不匹配）'**
  String errCryptBlockRangeDecryptFailed(Object a);

  /// No description provided for @errCryptDecryptFailed.
  ///
  /// In zh, this message translates to:
  /// **'crypt 内容解密失败（内容损坏或密钥不匹配）'**
  String get errCryptDecryptFailed;

  /// No description provided for @errCryptEarlyEof.
  ///
  /// In zh, this message translates to:
  /// **'crypt 内容提前结束（第 {a} 块起，期望 {b} 字节，收到 {c} 字节）'**
  String errCryptEarlyEof(Object a, Object b, Object c);

  /// No description provided for @errCryptInvalidConfig.
  ///
  /// In zh, this message translates to:
  /// **'crypt 配置无效：{a}'**
  String errCryptInvalidConfig(Object a);

  /// No description provided for @errCryptLengthMismatch.
  ///
  /// In zh, this message translates to:
  /// **'crypt 内容长度不符（期望 {a}，收到 {b}）'**
  String errCryptLengthMismatch(Object a, Object b);

  /// No description provided for @errCryptNoDirectLinkAnymore.
  ///
  /// In zh, this message translates to:
  /// **'crypt 源不再提供直链，无法继续解密内容'**
  String get errCryptNoDirectLinkAnymore;

  /// No description provided for @errCryptNoDirectLinkDecrypt.
  ///
  /// In zh, this message translates to:
  /// **'crypt 源不提供直链，无法解密内容'**
  String get errCryptNoDirectLinkDecrypt;

  /// No description provided for @errCryptNoDirectLinkStream.
  ///
  /// In zh, this message translates to:
  /// **'crypt 源不提供直链，无法顺序下载'**
  String get errCryptNoDirectLinkStream;

  /// No description provided for @errCryptNoHeader.
  ///
  /// In zh, this message translates to:
  /// **'crypt 内容不完整（读不到文件头）'**
  String get errCryptNoHeader;

  /// No description provided for @errCryptNoResponseBody.
  ///
  /// In zh, this message translates to:
  /// **'crypt 顺序下载没有响应体'**
  String get errCryptNoResponseBody;

  /// No description provided for @errCryptNoSourceName.
  ///
  /// In zh, this message translates to:
  /// **'crypt 未保存源账号名称；请重新编辑并选择源账号'**
  String get errCryptNoSourceName;

  /// No description provided for @errCryptNotRcloneFile.
  ///
  /// In zh, this message translates to:
  /// **'不是有效的 rclone 加密文件：{a}'**
  String errCryptNotRcloneFile(Object a);

  /// No description provided for @errCryptSizeUnknown.
  ///
  /// In zh, this message translates to:
  /// **'无法确定加密内容的大小（源未提供长度且不支持 Range）'**
  String get errCryptSizeUnknown;

  /// No description provided for @errCryptSourceMissing.
  ///
  /// In zh, this message translates to:
  /// **'crypt 源账号不存在或已删除「{a}」；重新添加同名源账号即可恢复'**
  String errCryptSourceMissing(Object a);

  /// No description provided for @driverNameBaidu.
  ///
  /// In zh, this message translates to:
  /// **'百度网盘'**
  String get driverNameBaidu;

  /// No description provided for @driverName123Open.
  ///
  /// In zh, this message translates to:
  /// **'123 云盘开放平台'**
  String get driverName123Open;

  /// No description provided for @driverName115.
  ///
  /// In zh, this message translates to:
  /// **'115网盘'**
  String get driverName115;

  /// No description provided for @driverNameAliyunOpen.
  ///
  /// In zh, this message translates to:
  /// **'阿里云盘开放平台'**
  String get driverNameAliyunOpen;

  /// No description provided for @driverNameNetease.
  ///
  /// In zh, this message translates to:
  /// **'网易云音乐'**
  String get driverNameNetease;

  /// No description provided for @driverNameCrypt.
  ///
  /// In zh, this message translates to:
  /// **'Crypt 加密目录'**
  String get driverNameCrypt;

  /// No description provided for @errRefreshOnlineNon200.
  ///
  /// In zh, this message translates to:
  /// **'在线 API 返回 HTTP {a}'**
  String errRefreshOnlineNon200(Object a);

  /// No description provided for @formLabelRenewApi.
  ///
  /// In zh, this message translates to:
  /// **'在线续期地址'**
  String get formLabelRenewApi;

  /// No description provided for @formHintRenewApiDefault.
  ///
  /// In zh, this message translates to:
  /// **'默认用 OpenList 维护的公共服务'**
  String get formHintRenewApiDefault;

  /// No description provided for @formHintLocalRefreshDisabled.
  ///
  /// In zh, this message translates to:
  /// **'已开启本地刷新（在线续期停用），关闭开关后可编辑'**
  String get formHintLocalRefreshDisabled;

  /// No description provided for @formLabelLocalRefresh.
  ///
  /// In zh, this message translates to:
  /// **'在本地处理令牌刷新'**
  String get formLabelLocalRefresh;

  /// No description provided for @formSubLocalRefreshBaidu.
  ///
  /// In zh, this message translates to:
  /// **'关闭＝在线续期地址刷新；开启＝用自建百度应用刷新（需 Client ID / Secret），在线续期停用'**
  String get formSubLocalRefreshBaidu;

  /// No description provided for @formSubLocalRefresh123.
  ///
  /// In zh, this message translates to:
  /// **'关闭＝在线续期；开启＝用自建 123 应用刷新（需 Client ID / Secret），在线续期停用'**
  String get formSubLocalRefresh123;

  /// No description provided for @formSubLocalRefreshAliyun.
  ///
  /// In zh, this message translates to:
  /// **'关闭＝用在线续期地址轮询；开启＝用自建阿里云应用直接刷新（需 Client ID / Secret）'**
  String get formSubLocalRefreshAliyun;

  /// No description provided for @formHintOpenListDoc.
  ///
  /// In zh, this message translates to:
  /// **'必填；获取方法见 OpenList 官方文档（{a} 驱动页）'**
  String formHintOpenListDoc(Object a);

  /// No description provided for @formLabelRootId.
  ///
  /// In zh, this message translates to:
  /// **'根目录 ID'**
  String get formLabelRootId;

  /// No description provided for @formHintRootIdOpaque.
  ///
  /// In zh, this message translates to:
  /// **'不透明 id，默认 {a}（网盘根目录）；与账号的远程路径叠加生效'**
  String formHintRootIdOpaque(Object a);

  /// No description provided for @formHint115RefreshToken.
  ///
  /// In zh, this message translates to:
  /// **'必填；获取方法见 OpenList 官方文档（115 Open 驱动页）。115 每次刷新都会轮换它，轮换结果会自动保存'**
  String get formHint115RefreshToken;

  /// No description provided for @formHint115RootId.
  ///
  /// In zh, this message translates to:
  /// **'默认 0（整体根目录）；填非 0 的目录 ID 可把账号挂到该目录下'**
  String get formHint115RootId;

  /// No description provided for @formLabelPageSize.
  ///
  /// In zh, this message translates to:
  /// **'分页大小'**
  String get formLabelPageSize;

  /// No description provided for @formHintPageSize.
  ///
  /// In zh, this message translates to:
  /// **'范围 1~1150，默认 200（超出会被夹到边界；115 单次上限 1150）'**
  String get formHintPageSize;

  /// No description provided for @formLabelRateLimit.
  ///
  /// In zh, this message translates to:
  /// **'限速（次/秒）'**
  String get formLabelRateLimit;

  /// No description provided for @formHintRateLimit.
  ///
  /// In zh, this message translates to:
  /// **'默认 0 = 不限速；填正数则两次 API 请求之间至少间隔 1/该值 秒'**
  String get formHintRateLimit;

  /// No description provided for @formLabelDriveType.
  ///
  /// In zh, this message translates to:
  /// **'网盘类型'**
  String get formLabelDriveType;

  /// No description provided for @formHintDriveType.
  ///
  /// In zh, this message translates to:
  /// **'资源盘 / 默认盘 / 备份盘，对应同一个账号下的不同 drive_id'**
  String get formHintDriveType;

  /// No description provided for @optionDriveResource.
  ///
  /// In zh, this message translates to:
  /// **'资源盘'**
  String get optionDriveResource;

  /// No description provided for @optionDriveDefault.
  ///
  /// In zh, this message translates to:
  /// **'默认盘'**
  String get optionDriveDefault;

  /// No description provided for @optionDriveBackup.
  ///
  /// In zh, this message translates to:
  /// **'备份盘'**
  String get optionDriveBackup;

  /// No description provided for @formLabelDeleteMode.
  ///
  /// In zh, this message translates to:
  /// **'删除方式'**
  String get formLabelDeleteMode;

  /// No description provided for @formHintDeleteMode.
  ///
  /// In zh, this message translates to:
  /// **'移入回收站可在阿里云盘里找回；彻底删除不可恢复'**
  String get formHintDeleteMode;

  /// No description provided for @optionDeleteTrash.
  ///
  /// In zh, this message translates to:
  /// **'移入回收站'**
  String get optionDeleteTrash;

  /// No description provided for @optionDeletePermanent.
  ///
  /// In zh, this message translates to:
  /// **'彻底删除'**
  String get optionDeletePermanent;

  /// No description provided for @formHintTeraboxCookie.
  ///
  /// In zh, this message translates to:
  /// **'必填；从浏览器复制 TeraBox 的 Cookie；过期后需重新粘贴'**
  String get formHintTeraboxCookie;

  /// No description provided for @formLabelRootPath.
  ///
  /// In zh, this message translates to:
  /// **'根目录路径'**
  String get formLabelRootPath;

  /// No description provided for @formHintNeteaseCookie.
  ///
  /// In zh, this message translates to:
  /// **'必填；需含 __csrf 与 MUSIC_U。登录 music.163.com 后从开发者工具复制完整 Cookie（获取方法见 OpenList 官方文档 netease_music 驱动页）'**
  String get formHintNeteaseCookie;

  /// No description provided for @formLabelSongLimit.
  ///
  /// In zh, this message translates to:
  /// **'歌曲数量上限'**
  String get formLabelSongLimit;

  /// No description provided for @formHintSongLimit.
  ///
  /// In zh, this message translates to:
  /// **'默认 {a}；网易云盘接口按此上限一次列取'**
  String formHintSongLimit(Object a);

  /// No description provided for @formLabelSourceAccount.
  ///
  /// In zh, this message translates to:
  /// **'源账号'**
  String get formLabelSourceAccount;

  /// No description provided for @formHintSourceAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择现有 WebDAV 或源作为加密源'**
  String get formHintSourceAccount;

  /// No description provided for @formLabelSourceDir.
  ///
  /// In zh, this message translates to:
  /// **'源目录'**
  String get formLabelSourceDir;

  /// No description provided for @formHintSourceDir.
  ///
  /// In zh, this message translates to:
  /// **'源账号浏览根下的目录，默认 /（加密文件就存在这里）'**
  String get formHintSourceDir;

  /// No description provided for @formLabelFilenameEncoding.
  ///
  /// In zh, this message translates to:
  /// **'文件名编码'**
  String get formLabelFilenameEncoding;

  /// No description provided for @formHintFilenameEncoding.
  ///
  /// In zh, this message translates to:
  /// **'与 rclone 的 filename_encoding 对应（base32 / base64 / base32768）'**
  String get formHintFilenameEncoding;

  /// No description provided for @formLabelEncryptedSuffix.
  ///
  /// In zh, this message translates to:
  /// **'文件名后缀'**
  String get formLabelEncryptedSuffix;

  /// No description provided for @formHintEncryptedSuffix.
  ///
  /// In zh, this message translates to:
  /// **'仅文件名加密=关闭时生效（OpenList encrypted_suffix）'**
  String get formHintEncryptedSuffix;

  /// No description provided for @formLabelPassword.
  ///
  /// In zh, this message translates to:
  /// **'密码'**
  String get formLabelPassword;

  /// No description provided for @formLabelSalt.
  ///
  /// In zh, this message translates to:
  /// **'盐值（可选）'**
  String get formLabelSalt;

  /// No description provided for @formHintSalt.
  ///
  /// In zh, this message translates to:
  /// **'留空用 rclone 内置默认盐；密码 + 盐相同即可与 rclone / OpenList 互认'**
  String get formHintSalt;

  /// No description provided for @formLabelFilenameEncryption.
  ///
  /// In zh, this message translates to:
  /// **'文件名加密'**
  String get formLabelFilenameEncryption;

  /// No description provided for @optionCryptStandard.
  ///
  /// In zh, this message translates to:
  /// **'标准 (EME)'**
  String get optionCryptStandard;

  /// No description provided for @optionCryptObfuscate.
  ///
  /// In zh, this message translates to:
  /// **'混淆'**
  String get optionCryptObfuscate;

  /// No description provided for @optionCryptOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get optionCryptOff;

  /// No description provided for @formLabelDirNameEncryption.
  ///
  /// In zh, this message translates to:
  /// **'目录名加密'**
  String get formLabelDirNameEncryption;

  /// No description provided for @formSubDirNameEncryption.
  ///
  /// In zh, this message translates to:
  /// **'OpenList 默认关闭；开启后目录名同样加密'**
  String get formSubDirNameEncryption;

  /// No description provided for @svcNoLocalCache.
  ///
  /// In zh, this message translates to:
  /// **'本地无缓存，请先下载'**
  String get svcNoLocalCache;

  /// No description provided for @svcCacheNotInitialized.
  ///
  /// In zh, this message translates to:
  /// **'CacheService 未初始化'**
  String get svcCacheNotInitialized;

  /// No description provided for @svcBackupAccountMissingId.
  ///
  /// In zh, this message translates to:
  /// **'备份账号缺少 id，无法安全恢复'**
  String get svcBackupAccountMissingId;

  /// No description provided for @svcLocalFileUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'本地文件不可用'**
  String get svcLocalFileUnavailable;

  /// No description provided for @backupTooShort.
  ///
  /// In zh, this message translates to:
  /// **'备份文件过短或损坏'**
  String get backupTooShort;

  /// No description provided for @backupNotEncrypted.
  ///
  /// In zh, this message translates to:
  /// **'不是加密备份（缺少 {magic} 头）'**
  String backupNotEncrypted(Object magic);

  /// No description provided for @backupCiphertextDamaged.
  ///
  /// In zh, this message translates to:
  /// **'备份密文损坏'**
  String get backupCiphertextDamaged;

  /// No description provided for @vaultCiphertextDamaged.
  ///
  /// In zh, this message translates to:
  /// **'凭证密文损坏'**
  String get vaultCiphertextDamaged;

  /// No description provided for @vaultNoteEncrypted.
  ///
  /// In zh, this message translates to:
  /// **'密码类字段（含云盘驱动令牌）加密（AES-256-GCM），其余字段为明文。'**
  String get vaultNoteEncrypted;

  /// No description provided for @vaultNotePlain.
  ///
  /// In zh, this message translates to:
  /// **'密码类字段为明文存储。'**
  String get vaultNotePlain;

  /// No description provided for @mediaArtistWebdav.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 流媒体'**
  String get mediaArtistWebdav;

  /// No description provided for @ntfProbeHint.
  ///
  /// In zh, this message translates to:
  /// **' | 若仍无通知: 设置→应用→Webdav Media Manager→耗电管理=不限制;通知=允许(含锁屏/悬浮); 通道「{channel}」勿关闭'**
  String ntfProbeHint(Object channel);

  /// No description provided for @ntfProbeRunning.
  ///
  /// In zh, this message translates to:
  /// **'运行'**
  String get ntfProbeRunning;

  /// No description provided for @ntfProbeNone.
  ///
  /// In zh, this message translates to:
  /// **'无'**
  String get ntfProbeNone;

  /// No description provided for @ntfProbeActive.
  ///
  /// In zh, this message translates to:
  /// **'活跃'**
  String get ntfProbeActive;

  /// No description provided for @ntfProbeInactive.
  ///
  /// In zh, this message translates to:
  /// **'否'**
  String get ntfProbeInactive;

  /// No description provided for @ntfProbePosted.
  ///
  /// In zh, this message translates to:
  /// **'已发布'**
  String get ntfProbePosted;

  /// No description provided for @ntfProbeNotPosted.
  ///
  /// In zh, this message translates to:
  /// **'未发布'**
  String get ntfProbeNotPosted;

  /// No description provided for @ntfProbeChanMissing.
  ///
  /// In zh, this message translates to:
  /// **'(未创建)'**
  String get ntfProbeChanMissing;

  /// No description provided for @ntfProbeChanBlocked.
  ///
  /// In zh, this message translates to:
  /// **'(已关闭)'**
  String get ntfProbeChanBlocked;

  /// No description provided for @ntfProbeReport.
  ///
  /// In zh, this message translates to:
  /// **'服务={svc} 会话={session} 通知={posted} 系统通知开关={perm} 通道={channel}{chanState} 重要性={importance} 本包会话数={sessions} 设备={device}{hint}'**
  String ntfProbeReport(
    Object chanState,
    Object channel,
    Object device,
    Object hint,
    Object importance,
    Object perm,
    Object posted,
    Object session,
    Object sessions,
    Object svc,
  );

  /// No description provided for @ntfProbeReturn.
  ///
  /// In zh, this message translates to:
  /// **'探测返回: {raw}'**
  String ntfProbeReturn(Object raw);

  /// No description provided for @ntfProbeChannelUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'原生探测通道不可用（需完整 APK）'**
  String get ntfProbeChannelUnavailable;

  /// No description provided for @ntfProbeFailed.
  ///
  /// In zh, this message translates to:
  /// **'探测失败: {message}'**
  String ntfProbeFailed(Object message);

  /// No description provided for @ntfForceNoAudio.
  ///
  /// In zh, this message translates to:
  /// **'无可用本地音频。请先播放一首歌，再点测试。\n{probe}{error}'**
  String ntfForceNoAudio(Object error, Object probe);

  /// No description provided for @ntfForcePlayed.
  ///
  /// In zh, this message translates to:
  /// **'已强制播放「{title}」 playing={state}\n{probe}{error}\n请查看通知栏 / 媒体控制中心。'**
  String ntfForcePlayed(Object error, Object probe, Object state, Object title);

  /// No description provided for @ntfAsyncError.
  ///
  /// In zh, this message translates to:
  /// **'\n⚠ audio_service 桥接错误: {error}'**
  String ntfAsyncError(Object error);

  /// No description provided for @phArtist.
  ///
  /// In zh, this message translates to:
  /// **'作者'**
  String get phArtist;

  /// No description provided for @phTitle.
  ///
  /// In zh, this message translates to:
  /// **'标题'**
  String get phTitle;

  /// No description provided for @phAlbum.
  ///
  /// In zh, this message translates to:
  /// **'专辑'**
  String get phAlbum;

  /// No description provided for @phAlbumArtist.
  ///
  /// In zh, this message translates to:
  /// **'专辑作者'**
  String get phAlbumArtist;

  /// No description provided for @phTrack.
  ///
  /// In zh, this message translates to:
  /// **'音轨号'**
  String get phTrack;

  /// No description provided for @phYear.
  ///
  /// In zh, this message translates to:
  /// **'年份'**
  String get phYear;

  /// No description provided for @phGenre.
  ///
  /// In zh, this message translates to:
  /// **'流派'**
  String get phGenre;

  /// No description provided for @phFileName.
  ///
  /// In zh, this message translates to:
  /// **'原文件名'**
  String get phFileName;

  /// No description provided for @videoStreamingHint.
  ///
  /// In zh, this message translates to:
  /// **'视频直接流式播放，不下载到本地。'**
  String get videoStreamingHint;

  /// No description provided for @videoHardwareDecoding.
  ///
  /// In zh, this message translates to:
  /// **'硬件解码'**
  String get videoHardwareDecoding;

  /// No description provided for @videoHardwareDecodingHint.
  ///
  /// In zh, this message translates to:
  /// **'关闭后改用软件解码，个别设备更稳定'**
  String get videoHardwareDecodingHint;

  /// No description provided for @videoScanSubdirsHint.
  ///
  /// In zh, this message translates to:
  /// **'打开后，视频播放列表包含子目录（深度见下方）；关闭则只列当前层。与音乐播列表、刮削设置独立。'**
  String get videoScanSubdirsHint;

  /// No description provided for @videoBufferSize.
  ///
  /// In zh, this message translates to:
  /// **'缓冲大小'**
  String get videoBufferSize;

  /// No description provided for @videoBufferInput.
  ///
  /// In zh, this message translates to:
  /// **'缓冲 (MB)'**
  String get videoBufferInput;

  /// No description provided for @videoGestures.
  ///
  /// In zh, this message translates to:
  /// **'手势'**
  String get videoGestures;

  /// No description provided for @videoGestureLeftDoubleTap.
  ///
  /// In zh, this message translates to:
  /// **'左侧双击'**
  String get videoGestureLeftDoubleTap;

  /// No description provided for @videoGestureRightDoubleTap.
  ///
  /// In zh, this message translates to:
  /// **'右侧双击'**
  String get videoGestureRightDoubleTap;

  /// No description provided for @videoGestureLongPress.
  ///
  /// In zh, this message translates to:
  /// **'长按'**
  String get videoGestureLongPress;

  /// No description provided for @videoLongPressRate.
  ///
  /// In zh, this message translates to:
  /// **'长按临时倍速'**
  String get videoLongPressRate;

  /// No description provided for @videoDefaultRate.
  ///
  /// In zh, this message translates to:
  /// **'默认播放倍速'**
  String get videoDefaultRate;

  /// No description provided for @videoSubtitles.
  ///
  /// In zh, this message translates to:
  /// **'字幕'**
  String get videoSubtitles;

  /// No description provided for @videoSubtitleHint.
  ///
  /// In zh, this message translates to:
  /// **'控件显示时画在控件条上方，隐藏时贴窗口底部。'**
  String get videoSubtitleHint;

  /// No description provided for @videoSubtitleSize.
  ///
  /// In zh, this message translates to:
  /// **'字幕大小'**
  String get videoSubtitleSize;

  /// No description provided for @videoPlaybackBehavior.
  ///
  /// In zh, this message translates to:
  /// **'播放行为'**
  String get videoPlaybackBehavior;

  /// No description provided for @videoBackgroundPlayback.
  ///
  /// In zh, this message translates to:
  /// **'后台播放'**
  String get videoBackgroundPlayback;

  /// No description provided for @videoBackgroundPlaybackHint.
  ///
  /// In zh, this message translates to:
  /// **'离开播放器后继续播放声音'**
  String get videoBackgroundPlaybackHint;

  /// No description provided for @videoPip.
  ///
  /// In zh, this message translates to:
  /// **'画中画（小窗）'**
  String get videoPip;

  /// No description provided for @videoPipHint.
  ///
  /// In zh, this message translates to:
  /// **'播放控件中显示画中画按钮（Android 8+）'**
  String get videoPipHint;

  /// No description provided for @videoBufferSaved.
  ///
  /// In zh, this message translates to:
  /// **'缓冲大小已保存，下次播放生效'**
  String get videoBufferSaved;

  /// No description provided for @videoBufferCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前 {current} MB（范围 {min}–{max} MB）'**
  String videoBufferCurrent(Object current, Object max, Object min);

  /// No description provided for @videoLongPressCurrent.
  ///
  /// In zh, this message translates to:
  /// **'按住加速到 {rate}×，松手恢复'**
  String videoLongPressCurrent(Object rate);

  /// No description provided for @videoDefaultRateCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前 {rate}×（范围 {min}×–{max}×）'**
  String videoDefaultRateCurrent(Object max, Object min, Object rate);

  /// No description provided for @videoSubtitleSizeCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前 {size} sp（范围 {min}–{max} sp）'**
  String videoSubtitleSizeCurrent(Object max, Object min, Object size);

  /// No description provided for @accountsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'管理多服务器账号'**
  String get accountsSubtitle;

  /// No description provided for @localProxyTitle.
  ///
  /// In zh, this message translates to:
  /// **'本地代理'**
  String get localProxyTitle;

  /// No description provided for @localProxySubtitle.
  ///
  /// In zh, this message translates to:
  /// **'视频播放的内置字节缓存'**
  String get localProxySubtitle;

  /// No description provided for @localProxyDirectVideo.
  ///
  /// In zh, this message translates to:
  /// **'直链视频经本地代理播放'**
  String get localProxyDirectVideo;

  /// No description provided for @localProxyDirectVideoHint.
  ///
  /// In zh, this message translates to:
  /// **'开启后，直链网盘的视频也经本地代理读取（1 MiB 块 + 字节缓存），可缓解远端 seek 卡顿；默认关闭，直连更省 CPU 与内存。'**
  String get localProxyDirectVideoHint;

  /// No description provided for @localProxyCacheSize.
  ///
  /// In zh, this message translates to:
  /// **'缓存大小'**
  String get localProxyCacheSize;

  /// No description provided for @localProxyCacheHint.
  ///
  /// In zh, this message translates to:
  /// **'进程内所有账号/视频共用一个缓存，按 1 MiB 块 LRU 淘汰；调大能减少 seek 后的回源，调小可省内存。'**
  String get localProxyCacheHint;

  /// No description provided for @localProxyCacheCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前 {current} MB（范围 {min}–{max} MB）'**
  String localProxyCacheCurrent(Object current, Object max, Object min);

  /// No description provided for @localProxyUsage.
  ///
  /// In zh, this message translates to:
  /// **'当前占用：{used} / {budget}'**
  String localProxyUsage(Object budget, Object used);

  /// No description provided for @localProxyClear.
  ///
  /// In zh, this message translates to:
  /// **'清理缓存'**
  String get localProxyClear;

  /// No description provided for @localProxyCleared.
  ///
  /// In zh, this message translates to:
  /// **'本地代理缓存已清理'**
  String get localProxyCleared;

  /// No description provided for @localProxySaved.
  ///
  /// In zh, this message translates to:
  /// **'缓存大小已保存，立即生效'**
  String get localProxySaved;

  /// No description provided for @audioStreamingSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'预载窗口、同目录封面、搜索子目录'**
  String get audioStreamingSubtitle;

  /// No description provided for @fileTypesManage.
  ///
  /// In zh, this message translates to:
  /// **'文件后缀管理'**
  String get fileTypesManage;

  /// No description provided for @fileTypesManageSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'音乐 / 视频 / 图片 / CUE 后缀与默认操作'**
  String get fileTypesManageSubtitle;

  /// No description provided for @coverThumbSize.
  ///
  /// In zh, this message translates to:
  /// **'封面缩略图尺寸'**
  String get coverThumbSize;

  /// No description provided for @coverThumbHint.
  ///
  /// In zh, this message translates to:
  /// **'新封面按此边长生成；已有封面需重新生成。'**
  String get coverThumbHint;

  /// No description provided for @coverSize.
  ///
  /// In zh, this message translates to:
  /// **'边长 (px)'**
  String get coverSize;

  /// No description provided for @cacheCleanup.
  ///
  /// In zh, this message translates to:
  /// **'缓存清理'**
  String get cacheCleanup;

  /// No description provided for @cacheCleanupHint.
  ///
  /// In zh, this message translates to:
  /// **'仅清理音频缓存（播放/下载中的保留），标签与封面不受影响。'**
  String get cacheCleanupHint;

  /// No description provided for @currentCacheUsage.
  ///
  /// In zh, this message translates to:
  /// **'当前缓存占用'**
  String get currentCacheUsage;

  /// No description provided for @calculating.
  ///
  /// In zh, this message translates to:
  /// **'计算中…'**
  String get calculating;

  /// No description provided for @unknown.
  ///
  /// In zh, this message translates to:
  /// **'未知'**
  String get unknown;

  /// No description provided for @refresh.
  ///
  /// In zh, this message translates to:
  /// **'刷新'**
  String get refresh;

  /// No description provided for @customRetentionHint.
  ///
  /// In zh, this message translates to:
  /// **'自定义保留时长（至少 1 小时）'**
  String get customRetentionHint;

  /// No description provided for @days.
  ///
  /// In zh, this message translates to:
  /// **'天'**
  String get days;

  /// No description provided for @hours.
  ///
  /// In zh, this message translates to:
  /// **'小时'**
  String get hours;

  /// No description provided for @autoCleanupDisabled.
  ///
  /// In zh, this message translates to:
  /// **'已关闭自动清理，可用下方按钮手动清空。'**
  String get autoCleanupDisabled;

  /// No description provided for @clearAudioCache.
  ///
  /// In zh, this message translates to:
  /// **'清理音频缓存'**
  String get clearAudioCache;

  /// No description provided for @shareRenameHint.
  ///
  /// In zh, this message translates to:
  /// **'分享时按标签重命名文件名。'**
  String get shareRenameHint;

  /// No description provided for @shareRenameTitle.
  ///
  /// In zh, this message translates to:
  /// **'分享时按标签重命名'**
  String get shareRenameTitle;

  /// No description provided for @shareRenameSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'默认开启；分享单个文件时仍可再修改文件名'**
  String get shareRenameSubtitle;

  /// No description provided for @renameTemplate.
  ///
  /// In zh, this message translates to:
  /// **'重命名模板'**
  String get renameTemplate;

  /// No description provided for @syncSettings.
  ///
  /// In zh, this message translates to:
  /// **'同步与备份设置'**
  String get syncSettings;

  /// No description provided for @shareRenameTemplate.
  ///
  /// In zh, this message translates to:
  /// **'分享重命名模板'**
  String get shareRenameTemplate;

  /// No description provided for @videoPrevious.
  ///
  /// In zh, this message translates to:
  /// **'上一个视频'**
  String get videoPrevious;

  /// No description provided for @videoNext.
  ///
  /// In zh, this message translates to:
  /// **'下一个视频'**
  String get videoNext;

  /// No description provided for @videoLockScreen.
  ///
  /// In zh, this message translates to:
  /// **'锁定屏幕'**
  String get videoLockScreen;

  /// No description provided for @videoOrientation.
  ///
  /// In zh, this message translates to:
  /// **'切换横竖屏'**
  String get videoOrientation;

  /// No description provided for @videoLockHint.
  ///
  /// In zh, this message translates to:
  /// **'隐藏控件并禁用手势，长按解锁'**
  String get videoLockHint;

  /// No description provided for @videoOrientationLock.
  ///
  /// In zh, this message translates to:
  /// **'锁定旋转方向'**
  String get videoOrientationLock;

  /// No description provided for @videoOrientationLockHint.
  ///
  /// In zh, this message translates to:
  /// **'固定为当前横屏/竖屏'**
  String get videoOrientationLockHint;

  /// No description provided for @videoExitConfirm.
  ///
  /// In zh, this message translates to:
  /// **'退出时二次确认'**
  String get videoExitConfirm;

  /// No description provided for @videoExitConfirmHint.
  ///
  /// In zh, this message translates to:
  /// **'返回时二次确认'**
  String get videoExitConfirmHint;

  /// No description provided for @videoGestureSettingsHint.
  ///
  /// In zh, this message translates to:
  /// **'双击 / 长按动作与长按倍速'**
  String get videoGestureSettingsHint;

  /// No description provided for @cacheCleared.
  ///
  /// In zh, this message translates to:
  /// **'已清理 {count} 个缓存文件（{libraryCount} 首元数据保留）'**
  String cacheCleared(Object count, Object libraryCount);

  /// No description provided for @tagRefreshStarted.
  ///
  /// In zh, this message translates to:
  /// **'正在后台更新本地缓存曲目的标签'**
  String get tagRefreshStarted;

  /// No description provided for @tagRefreshCompleted.
  ///
  /// In zh, this message translates to:
  /// **'标签更新完成：更新 {updated} 首，跳过 {skipped} 首，失败 {failed} 首'**
  String tagRefreshCompleted(Object failed, Object skipped, Object updated);

  /// No description provided for @notificationEnabled.
  ///
  /// In zh, this message translates to:
  /// **'通知权限已开启，播放时会显示媒体通知'**
  String get notificationEnabled;

  /// No description provided for @notificationOpenSettings.
  ///
  /// In zh, this message translates to:
  /// **'请在系统设置中允许通知后返回应用'**
  String get notificationOpenSettings;

  /// No description provided for @notificationOpenSettingsFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法打开系统设置，请手动允许通知权限'**
  String get notificationOpenSettingsFailed;

  /// No description provided for @notificationGranted.
  ///
  /// In zh, this message translates to:
  /// **'已授予通知权限'**
  String get notificationGranted;

  /// No description provided for @notificationDenied.
  ///
  /// In zh, this message translates to:
  /// **'未授予通知权限，媒体通知可能无法显示'**
  String get notificationDenied;

  /// No description provided for @retentionDaysHours.
  ///
  /// In zh, this message translates to:
  /// **'当前：保留 {days} 天 {hours} 小时未访问的音频'**
  String retentionDaysHours(Object days, Object hours);

  /// No description provided for @retentionDays.
  ///
  /// In zh, this message translates to:
  /// **'当前：保留 {days} 天未访问的音频'**
  String retentionDays(Object days);

  /// No description provided for @retentionHours.
  ///
  /// In zh, this message translates to:
  /// **'当前：保留 {hours} 小时未访问的音频'**
  String retentionHours(Object hours);

  /// No description provided for @notificationChecking.
  ///
  /// In zh, this message translates to:
  /// **'正在检查…'**
  String get notificationChecking;

  /// No description provided for @notificationStatusAllowed.
  ///
  /// In zh, this message translates to:
  /// **'已允许，播放/暂停时显示媒体通知'**
  String get notificationStatusAllowed;

  /// No description provided for @notificationChannelBlocked.
  ///
  /// In zh, this message translates to:
  /// **'「音乐播放」通道被关闭，点此打开系统设置'**
  String get notificationChannelBlocked;

  /// No description provided for @notificationStatusDenied.
  ///
  /// In zh, this message translates to:
  /// **'已拒绝，点此打开系统设置'**
  String get notificationStatusDenied;

  /// No description provided for @notificationChannelMissing.
  ///
  /// In zh, this message translates to:
  /// **'「音乐播放」通道未创建，播放一次或点「刷新」重试'**
  String get notificationChannelMissing;

  /// No description provided for @notificationNotGranted.
  ///
  /// In zh, this message translates to:
  /// **'未授权，点此请求通知权限'**
  String get notificationNotGranted;

  /// No description provided for @hintsAndNotifications.
  ///
  /// In zh, this message translates to:
  /// **'提示与通知'**
  String get hintsAndNotifications;

  /// No description provided for @hintsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'屏幕底部提示同时只显示一条，点「知道了」立即关闭。'**
  String get hintsSubtitle;

  /// No description provided for @hintDuration.
  ///
  /// In zh, this message translates to:
  /// **'提示显示时长'**
  String get hintDuration;

  /// No description provided for @downloadNotifications.
  ///
  /// In zh, this message translates to:
  /// **'任务队列系统通知'**
  String get downloadNotifications;

  /// No description provided for @downloadNotificationsHint.
  ///
  /// In zh, this message translates to:
  /// **'同步进度与完成结果显示在通知栏'**
  String get downloadNotificationsHint;

  /// No description provided for @sendTestNotification.
  ///
  /// In zh, this message translates to:
  /// **'发送测试通知'**
  String get sendTestNotification;

  /// No description provided for @sendTestNotificationHint.
  ///
  /// In zh, this message translates to:
  /// **'立即发一条进度与一条完成通知，用来排查系统是否拦截'**
  String get sendTestNotificationHint;

  /// No description provided for @testNotificationSent.
  ///
  /// In zh, this message translates to:
  /// **'测试通知已发送（进度 + 完成各一条）'**
  String get testNotificationSent;

  /// No description provided for @testNotificationFailed.
  ///
  /// In zh, this message translates to:
  /// **'测试通知失败：{error}'**
  String testNotificationFailed(Object error);

  /// No description provided for @confirmCloseVideo.
  ///
  /// In zh, this message translates to:
  /// **'确认关闭视频吗？'**
  String get confirmCloseVideo;

  /// No description provided for @webdavNotConnectedPlay.
  ///
  /// In zh, this message translates to:
  /// **'WebDAV 未连接，无法播放'**
  String get webdavNotConnectedPlay;

  /// No description provided for @videoQueueEmpty.
  ///
  /// In zh, this message translates to:
  /// **'当前没有播放列表'**
  String get videoQueueEmpty;

  /// No description provided for @pipUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'当前设备/系统不支持画中画'**
  String get pipUnsupported;

  /// No description provided for @videoPlayFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法播放：{error}'**
  String videoPlayFailed(Object error);

  /// No description provided for @scanningFolder.
  ///
  /// In zh, this message translates to:
  /// **'扫描文件夹中…'**
  String get scanningFolder;

  /// No description provided for @buffering.
  ///
  /// In zh, this message translates to:
  /// **'缓冲中…'**
  String get buffering;

  /// No description provided for @opening.
  ///
  /// In zh, this message translates to:
  /// **'正在打开'**
  String get opening;

  /// No description provided for @downloadKeepAlive.
  ///
  /// In zh, this message translates to:
  /// **'后台下载保活'**
  String get downloadKeepAlive;

  /// No description provided for @downloadKeepAliveHint.
  ///
  /// In zh, this message translates to:
  /// **'开启后，下载期间通知栏会常驻一条下载通知（系统要求），关闭下载通知也会显示'**
  String get downloadKeepAliveHint;

  /// No description provided for @streamingSection.
  ///
  /// In zh, this message translates to:
  /// **'流式传输'**
  String get streamingSection;

  /// No description provided for @imageViewer.
  ///
  /// In zh, this message translates to:
  /// **'图片查看'**
  String get imageViewer;

  /// No description provided for @imageViewerSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'幻灯片、适应方式、预取数量'**
  String get imageViewerSubtitle;

  /// No description provided for @imageSlideshow.
  ///
  /// In zh, this message translates to:
  /// **'幻灯片播放'**
  String get imageSlideshow;

  /// No description provided for @imageTapDeadZone.
  ///
  /// In zh, this message translates to:
  /// **'上下死区'**
  String get imageTapDeadZone;

  /// No description provided for @imageTapDeadZoneHint.
  ///
  /// In zh, this message translates to:
  /// **'屏幕上下边缘区域内的点击不触发翻页，左右无死区。'**
  String get imageTapDeadZoneHint;

  /// No description provided for @imageTapHorizDead.
  ///
  /// In zh, this message translates to:
  /// **'左右死区'**
  String get imageTapHorizDead;

  /// No description provided for @imageTapHorizDeadHint.
  ///
  /// In zh, this message translates to:
  /// **'屏幕左右边缘区域内的点击不触发翻页。'**
  String get imageTapHorizDeadHint;

  /// No description provided for @imageTapCenterSize.
  ///
  /// In zh, this message translates to:
  /// **'中央区域宽度'**
  String get imageTapCenterSize;

  /// No description provided for @imageTapCenterSizeHint.
  ///
  /// In zh, this message translates to:
  /// **'点击弹出设置面板的中间区域宽度。'**
  String get imageTapCenterSizeHint;

  /// No description provided for @imageSlideshowHint.
  ///
  /// In zh, this message translates to:
  /// **'按间隔自动切换到下一张。手动翻页会重新计时，不会关闭这个开关。'**
  String get imageSlideshowHint;

  /// No description provided for @imageSlideshowInterval.
  ///
  /// In zh, this message translates to:
  /// **'间隔'**
  String get imageSlideshowInterval;

  /// No description provided for @imageSlideshowSeconds.
  ///
  /// In zh, this message translates to:
  /// **'{seconds} 秒'**
  String imageSlideshowSeconds(Object seconds);

  /// No description provided for @imageSlideshowLoop.
  ///
  /// In zh, this message translates to:
  /// **'循环'**
  String get imageSlideshowLoop;

  /// No description provided for @imageSlideshowLoopHint.
  ///
  /// In zh, this message translates to:
  /// **'播到最后一张后回到第一张'**
  String get imageSlideshowLoopHint;

  /// No description provided for @imageFit.
  ///
  /// In zh, this message translates to:
  /// **'适应方式'**
  String get imageFit;

  /// No description provided for @imageFitContain.
  ///
  /// In zh, this message translates to:
  /// **'完整显示'**
  String get imageFitContain;

  /// No description provided for @imageFitCover.
  ///
  /// In zh, this message translates to:
  /// **'铺满'**
  String get imageFitCover;

  /// No description provided for @imagePageTurn.
  ///
  /// In zh, this message translates to:
  /// **'翻页方向'**
  String get imagePageTurn;

  /// No description provided for @imagePageTurnHint.
  ///
  /// In zh, this message translates to:
  /// **'哪一侧边缘翻到下一页。图片查看器使用；没有单独覆盖的漫画也用此默认。'**
  String get imagePageTurnHint;

  /// No description provided for @imagePageTurnGlobal.
  ///
  /// In zh, this message translates to:
  /// **'全局翻页'**
  String get imagePageTurnGlobal;

  /// No description provided for @imagePageTurnManga.
  ///
  /// In zh, this message translates to:
  /// **'当前漫画'**
  String get imagePageTurnManga;

  /// No description provided for @imagePageTurnFollowGlobal.
  ///
  /// In zh, this message translates to:
  /// **'全局'**
  String get imagePageTurnFollowGlobal;

  /// No description provided for @imagePageTurnLtr.
  ///
  /// In zh, this message translates to:
  /// **'左→右'**
  String get imagePageTurnLtr;

  /// No description provided for @imagePageTurnRtl.
  ///
  /// In zh, this message translates to:
  /// **'右→左'**
  String get imagePageTurnRtl;

  /// No description provided for @imagePrefetchCount.
  ///
  /// In zh, this message translates to:
  /// **'预取数量'**
  String get imagePrefetchCount;

  /// No description provided for @imagePrefetchHint.
  ///
  /// In zh, this message translates to:
  /// **'向前、向后各预取这么多张（1–20），不会一次载入整本。默认每侧 1 张。'**
  String get imagePrefetchHint;

  /// No description provided for @imageScanSubdirs.
  ///
  /// In zh, this message translates to:
  /// **'搜索子目录'**
  String get imageScanSubdirs;

  /// No description provided for @imageScanMaxDepth.
  ///
  /// In zh, this message translates to:
  /// **'扫描深度'**
  String get imageScanMaxDepth;

  /// No description provided for @imageScanMaxDepthHint.
  ///
  /// In zh, this message translates to:
  /// **'默认 1。0 表示只在当前目录找图片。'**
  String get imageScanMaxDepthHint;

  /// No description provided for @imageScanSubdirsHint.
  ///
  /// In zh, this message translates to:
  /// **'默认关闭。打开后相册会包含子目录中的图片，扫描可能较慢。'**
  String get imageScanSubdirsHint;

  /// No description provided for @actionViewImage.
  ///
  /// In zh, this message translates to:
  /// **'查看图片'**
  String get actionViewImage;

  /// No description provided for @actionShortViewImage.
  ///
  /// In zh, this message translates to:
  /// **'查看'**
  String get actionShortViewImage;

  /// No description provided for @fileCatImage.
  ///
  /// In zh, this message translates to:
  /// **'图片文件'**
  String get fileCatImage;

  /// No description provided for @catImageFile.
  ///
  /// In zh, this message translates to:
  /// **'图片文件'**
  String get catImageFile;

  /// No description provided for @netImage.
  ///
  /// In zh, this message translates to:
  /// **'图片'**
  String get netImage;

  /// No description provided for @imageViewerEmpty.
  ///
  /// In zh, this message translates to:
  /// **'这个目录里没有可查看的图片'**
  String get imageViewerEmpty;

  /// No description provided for @imageLoadFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法加载这张图片：{error}'**
  String imageLoadFailed(Object error);

  /// No description provided for @imageViewerRetry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get imageViewerRetry;

  /// No description provided for @imageViewerGestureHint.
  ///
  /// In zh, this message translates to:
  /// **'轻点左右翻页，中间打开选项；也可左右滑动'**
  String get imageViewerGestureHint;

  /// No description provided for @imageViewerCount.
  ///
  /// In zh, this message translates to:
  /// **'{index} / {total}'**
  String imageViewerCount(Object index, Object total);

  /// No description provided for @imageViewerPrevious.
  ///
  /// In zh, this message translates to:
  /// **'上一张'**
  String get imageViewerPrevious;

  /// No description provided for @imageViewerNext.
  ///
  /// In zh, this message translates to:
  /// **'下一张'**
  String get imageViewerNext;

  /// No description provided for @imageViewerOpenSettings.
  ///
  /// In zh, this message translates to:
  /// **'图片设置'**
  String get imageViewerOpenSettings;

  /// No description provided for @imageScanningSubdirs.
  ///
  /// In zh, this message translates to:
  /// **'正在搜索子目录…'**
  String get imageScanningSubdirs;

  /// No description provided for @settingsMisc.
  ///
  /// In zh, this message translates to:
  /// **'杂项'**
  String get settingsMisc;

  /// No description provided for @settingsThumbnails.
  ///
  /// In zh, this message translates to:
  /// **'缩略图'**
  String get settingsThumbnails;

  /// No description provided for @settingsThumbnailsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'封面缩略图边长，只影响之后新写入的图'**
  String get settingsThumbnailsSubtitle;

  /// No description provided for @settingsShareSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'分享时按标签重命名'**
  String get settingsShareSubtitle;

  /// No description provided for @downloadNomedia.
  ///
  /// In zh, this message translates to:
  /// **'排除媒体扫描'**
  String get downloadNomedia;

  /// No description provided for @downloadNomediaSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'打开后在下载目录写入 .nomedia，系统扫描会跳过该文件夹；关闭后删除该文件'**
  String get downloadNomediaSubtitle;

  /// No description provided for @downloadNomediaAlreadyPresent.
  ///
  /// In zh, this message translates to:
  /// **'下载目录里已经有 .nomedia，已按外部操作完成'**
  String get downloadNomediaAlreadyPresent;

  /// No description provided for @downloadNomediaAlreadyAbsent.
  ///
  /// In zh, this message translates to:
  /// **'下载目录里已经没有 .nomedia，已按外部操作完成'**
  String get downloadNomediaAlreadyAbsent;

  /// No description provided for @actionShortGallery.
  ///
  /// In zh, this message translates to:
  /// **'相册'**
  String get actionShortGallery;

  /// No description provided for @netDownloadToGalleryPictures.
  ///
  /// In zh, this message translates to:
  /// **'保存到 Pictures/WebdavMediaManager'**
  String get netDownloadToGalleryPictures;

  /// No description provided for @videoAutoSidecar.
  ///
  /// In zh, this message translates to:
  /// **'自动加载同目录外挂字幕'**
  String get videoAutoSidecar;

  /// No description provided for @videoAutoSidecarHint.
  ///
  /// In zh, this message translates to:
  /// **'播放时在视频自己的目录里匹配同名字幕。这一集的手动导入优先。'**
  String get videoAutoSidecarHint;

  /// No description provided for @videoSubtitleSubdir.
  ///
  /// In zh, this message translates to:
  /// **'同时搜索指定子目录'**
  String get videoSubtitleSubdir;

  /// No description provided for @videoSubtitleSubdirHint.
  ///
  /// In zh, this message translates to:
  /// **'开启后，额外只列视频所在目录下这一层子目录。默认关闭。'**
  String get videoSubtitleSubdirHint;

  /// No description provided for @videoSubtitleSubdirEmpty.
  ///
  /// In zh, this message translates to:
  /// **'留空等于不搜索。只填一个文件夹名，例如 sub。'**
  String get videoSubtitleSubdirEmpty;

  /// No description provided for @videoSubtitleSubdirName.
  ///
  /// In zh, this message translates to:
  /// **'子目录名'**
  String get videoSubtitleSubdirName;

  /// No description provided for @videoSubtitleSubdirInvalid.
  ///
  /// In zh, this message translates to:
  /// **'子目录只能是一层文件夹名'**
  String get videoSubtitleSubdirInvalid;

  /// No description provided for @videoSubtitlePick.
  ///
  /// In zh, this message translates to:
  /// **'选择字幕'**
  String get videoSubtitlePick;

  /// No description provided for @videoSubtitleOff.
  ///
  /// In zh, this message translates to:
  /// **'关闭字幕'**
  String get videoSubtitleOff;

  /// No description provided for @videoSubtitleNone.
  ///
  /// In zh, this message translates to:
  /// **'没有可用字幕'**
  String get videoSubtitleNone;

  /// No description provided for @videoSubtitleExternal.
  ///
  /// In zh, this message translates to:
  /// **'外挂字幕'**
  String get videoSubtitleExternal;

  /// No description provided for @videoSubtitleEncoding.
  ///
  /// In zh, this message translates to:
  /// **'字幕编码'**
  String get videoSubtitleEncoding;

  /// No description provided for @videoSubtitleEncodingHint.
  ///
  /// In zh, this message translates to:
  /// **'手动指定编码只影响这一次播放的外挂和导入字幕，用来兜底。'**
  String get videoSubtitleEncodingHint;

  /// No description provided for @videoSubtitleEncodingAuto.
  ///
  /// In zh, this message translates to:
  /// **'自动检测'**
  String get videoSubtitleEncodingAuto;

  /// No description provided for @videoSubtitleImportRemote.
  ///
  /// In zh, this message translates to:
  /// **'从当前网盘导入'**
  String get videoSubtitleImportRemote;

  /// No description provided for @videoSubtitleImportLocal.
  ///
  /// In zh, this message translates to:
  /// **'从本地文件导入'**
  String get videoSubtitleImportLocal;

  /// No description provided for @videoSubtitleBinarySkipped.
  ///
  /// In zh, this message translates to:
  /// **'这个字幕不是文本，已跳过'**
  String get videoSubtitleBinarySkipped;

  /// No description provided for @videoSubtitleUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'只支持 srt、ass、ssa、vtt、sub'**
  String get videoSubtitleUnsupported;

  /// No description provided for @videoSubtitleLoadFailed.
  ///
  /// In zh, this message translates to:
  /// **'字幕加载失败'**
  String get videoSubtitleLoadFailed;

  /// No description provided for @notificationDiagnosticAllowed.
  ///
  /// In zh, this message translates to:
  /// **'通知权限：已允许｜通道「{channel}」：{status}'**
  String notificationDiagnosticAllowed(Object channel, Object status);

  /// No description provided for @notificationDiagnosticDenied.
  ///
  /// In zh, this message translates to:
  /// **'通知权限：未允许｜通道「{channel}」：{status}'**
  String notificationDiagnosticDenied(Object channel, Object status);

  /// No description provided for @openSystemSettings.
  ///
  /// In zh, this message translates to:
  /// **'打开系统设置'**
  String get openSystemSettings;

  /// No description provided for @requestNotificationPermission.
  ///
  /// In zh, this message translates to:
  /// **'请求通知权限'**
  String get requestNotificationPermission;

  /// No description provided for @settingsSyncSharedPath.
  ///
  /// In zh, this message translates to:
  /// **'凭证 / 歌单 / 音乐库 / 备份共用一条远端路径：'**
  String get settingsSyncSharedPath;

  /// No description provided for @settingsPlaybackFooter.
  ///
  /// In zh, this message translates to:
  /// **'音乐先下载再本地播放；视频直接流式播放并按文件夹连播。'**
  String get settingsPlaybackFooter;

  /// No description provided for @shareRenamePlaceholderList.
  ///
  /// In zh, this message translates to:
  /// **'占位符：\'{artist} {title} {album} {albumArtist} {track} {year} {genre} {fileName}\''**
  String get shareRenamePlaceholderList;

  /// No description provided for @coverThumbSizeCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前：{px}×{px}'**
  String coverThumbSizeCurrent(Object px);

  /// No description provided for @videoPlaybackError.
  ///
  /// In zh, this message translates to:
  /// **'播放错误：{error}'**
  String videoPlaybackError(Object error);

  /// No description provided for @videoSwitchFailed.
  ///
  /// In zh, this message translates to:
  /// **'切换视频失败：{error}'**
  String videoSwitchFailed(Object error);

  /// No description provided for @videoEndStillScanning.
  ///
  /// In zh, this message translates to:
  /// **'已到列表末尾（仍在扫描文件夹…）'**
  String get videoEndStillScanning;

  /// No description provided for @videoAlreadyLast.
  ///
  /// In zh, this message translates to:
  /// **'已是最后一个视频'**
  String get videoAlreadyLast;

  /// No description provided for @videoPlayFromStart.
  ///
  /// In zh, this message translates to:
  /// **'从头播放'**
  String get videoPlayFromStart;

  /// No description provided for @videoAtFirstStillScanning.
  ///
  /// In zh, this message translates to:
  /// **'已是第一个视频（仍在扫描文件夹…）'**
  String get videoAtFirstStillScanning;

  /// No description provided for @videoAlreadyFirst.
  ///
  /// In zh, this message translates to:
  /// **'已是第一个视频'**
  String get videoAlreadyFirst;

  /// No description provided for @videoLongPressToUnlock.
  ///
  /// In zh, this message translates to:
  /// **'长按解锁'**
  String get videoLongPressToUnlock;

  /// No description provided for @videoQueueScanning.
  ///
  /// In zh, this message translates to:
  /// **'扫描中…'**
  String get videoQueueScanning;

  /// No description provided for @videoPlaybackSpeed.
  ///
  /// In zh, this message translates to:
  /// **'播放倍速'**
  String get videoPlaybackSpeed;

  /// No description provided for @videoLongPressPictureHint.
  ///
  /// In zh, this message translates to:
  /// **'长按画面可临时加速（当前 {rate}×，可在「视频播放设置」中调整）。'**
  String videoLongPressPictureHint(Object rate);

  /// No description provided for @videoGestureSettingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'手势设置'**
  String get videoGestureSettingsTitle;

  /// No description provided for @videoGestureBasicHint.
  ///
  /// In zh, this message translates to:
  /// **'单击显示/隐藏控件，双击中间播放/暂停。'**
  String get videoGestureBasicHint;

  /// No description provided for @videoHoldReleaseHint.
  ///
  /// In zh, this message translates to:
  /// **'按住加速，松手恢复。'**
  String get videoHoldReleaseHint;

  /// No description provided for @subtitleDefault.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get subtitleDefault;

  /// No description provided for @subtitleEmbedded.
  ///
  /// In zh, this message translates to:
  /// **'[内嵌] {language}'**
  String subtitleEmbedded(Object language);

  /// No description provided for @taskErrNetDns.
  ///
  /// In zh, this message translates to:
  /// **'网络错误：DNS'**
  String get taskErrNetDns;

  /// No description provided for @taskErrNetTimeout.
  ///
  /// In zh, this message translates to:
  /// **'网络错误：超时'**
  String get taskErrNetTimeout;

  /// No description provided for @taskErrNetUnreachable.
  ///
  /// In zh, this message translates to:
  /// **'网络错误：不可达'**
  String get taskErrNetUnreachable;

  /// No description provided for @taskErrNetConnection.
  ///
  /// In zh, this message translates to:
  /// **'网络错误：连接失败'**
  String get taskErrNetConnection;

  /// No description provided for @taskErrCloudUnauthorized.
  ///
  /// In zh, this message translates to:
  /// **'云端未授权'**
  String get taskErrCloudUnauthorized;

  /// No description provided for @taskErrCloudForbidden.
  ///
  /// In zh, this message translates to:
  /// **'云端权限不足'**
  String get taskErrCloudForbidden;

  /// No description provided for @taskErrCloudNotFound.
  ///
  /// In zh, this message translates to:
  /// **'云端文件不存在'**
  String get taskErrCloudNotFound;

  /// No description provided for @taskErrCloudServer.
  ///
  /// In zh, this message translates to:
  /// **'云端服务器错误'**
  String get taskErrCloudServer;

  /// No description provided for @taskErrCloudHttp.
  ///
  /// In zh, this message translates to:
  /// **'云端请求失败'**
  String get taskErrCloudHttp;

  /// No description provided for @taskErrUnknown.
  ///
  /// In zh, this message translates to:
  /// **'其它错误'**
  String get taskErrUnknown;

  /// No description provided for @taskErrRetryExhausted.
  ///
  /// In zh, this message translates to:
  /// **'重试已尽 · {reason}'**
  String taskErrRetryExhausted(String reason);

  /// No description provided for @taskErrSourceUnbound.
  ///
  /// In zh, this message translates to:
  /// **'来源未绑定'**
  String get taskErrSourceUnbound;

  /// No description provided for @taskErrQueueSchemaDrift.
  ///
  /// In zh, this message translates to:
  /// **'队列数据库需升级'**
  String get taskErrQueueSchemaDrift;

  /// No description provided for @taskErrDetailTitle.
  ///
  /// In zh, this message translates to:
  /// **'错误详情'**
  String get taskErrDetailTitle;

  /// No description provided for @taskErrViewDetail.
  ///
  /// In zh, this message translates to:
  /// **'详情'**
  String get taskErrViewDetail;

  /// No description provided for @taskErrLongPressHint.
  ///
  /// In zh, this message translates to:
  /// **'长按查看完整错误'**
  String get taskErrLongPressHint;

  /// No description provided for @taskQueue.
  ///
  /// In zh, this message translates to:
  /// **'任务队列'**
  String get taskQueue;

  /// No description provided for @noTaskQueueItems.
  ///
  /// In zh, this message translates to:
  /// **'暂无任务'**
  String get noTaskQueueItems;

  /// No description provided for @taskKindDownload.
  ///
  /// In zh, this message translates to:
  /// **'下载'**
  String get taskKindDownload;

  /// No description provided for @taskKindScan.
  ///
  /// In zh, this message translates to:
  /// **'刮削'**
  String get taskKindScan;

  /// No description provided for @taskKindRetagCloud.
  ///
  /// In zh, this message translates to:
  /// **'更新标签（云端）'**
  String get taskKindRetagCloud;

  /// No description provided for @taskKindRetagLocal.
  ///
  /// In zh, this message translates to:
  /// **'更新标签（本地）'**
  String get taskKindRetagLocal;

  /// No description provided for @taskProgressUnits.
  ///
  /// In zh, this message translates to:
  /// **'{done} / {total}'**
  String taskProgressUnits(int done, int total);

  /// No description provided for @playlistMaxDepth.
  ///
  /// In zh, this message translates to:
  /// **'最大子目录深度'**
  String get playlistMaxDepth;

  /// No description provided for @playlistMaxDepthHint.
  ///
  /// In zh, this message translates to:
  /// **'0 = 仅当前目录；1 = 当前目录再下一层（默认）。范围 0–20。'**
  String get playlistMaxDepthHint;

  /// No description provided for @playlistMaxDepthInput.
  ///
  /// In zh, this message translates to:
  /// **'深度'**
  String get playlistMaxDepthInput;

  /// No description provided for @mediaScanSection.
  ///
  /// In zh, this message translates to:
  /// **'刮削'**
  String get mediaScanSection;

  /// No description provided for @mediaScanSectionHint.
  ///
  /// In zh, this message translates to:
  /// **'递归与最大深度'**
  String get mediaScanSectionHint;

  /// No description provided for @mediaScanRecursive.
  ///
  /// In zh, this message translates to:
  /// **'刮削时搜索子目录'**
  String get mediaScanRecursive;

  /// No description provided for @mediaScanRecursiveHint.
  ///
  /// In zh, this message translates to:
  /// **'默认开。关闭则刮削只处理选中的当前层。'**
  String get mediaScanRecursiveHint;

  /// No description provided for @mediaScanMaxDepth.
  ///
  /// In zh, this message translates to:
  /// **'刮削最大深度'**
  String get mediaScanMaxDepth;

  /// No description provided for @mediaScanMaxDepthHint.
  ///
  /// In zh, this message translates to:
  /// **'默认 1。与播放列表深度相互独立。'**
  String get mediaScanMaxDepthHint;

  /// Label above embedded lyrics on the music stream screen
  ///
  /// In zh, this message translates to:
  /// **'内嵌歌词'**
  String get lyricsSourceEmbedded;

  /// Library row with no local cache but streamable
  ///
  /// In zh, this message translates to:
  /// **'可串流'**
  String get trackStateStreamable;

  /// No description provided for @trackStateRemoteMissing.
  ///
  /// In zh, this message translates to:
  /// **'云端不存在'**
  String get trackStateRemoteMissing;

  /// No description provided for @remoteMissingRetrying.
  ///
  /// In zh, this message translates to:
  /// **'正在重试远端…'**
  String get remoteMissingRetrying;

  /// No description provided for @remoteMissingTitle.
  ///
  /// In zh, this message translates to:
  /// **'云端文件不存在'**
  String get remoteMissingTitle;

  /// No description provided for @remoteMissingBody.
  ///
  /// In zh, this message translates to:
  /// **'再试仍找不到。删除库内条目，或重定向到新的远端路径？'**
  String get remoteMissingBody;

  /// No description provided for @remoteMissingRedirect.
  ///
  /// In zh, this message translates to:
  /// **'重定向'**
  String get remoteMissingRedirect;

  /// No description provided for @actionStreamMusicOnce.
  ///
  /// In zh, this message translates to:
  /// **'流式播放'**
  String get actionStreamMusicOnce;

  /// No description provided for @select.
  ///
  /// In zh, this message translates to:
  /// **'多选'**
  String get select;

  /// No description provided for @mediaScanAction.
  ///
  /// In zh, this message translates to:
  /// **'扫描入库'**
  String get mediaScanAction;

  /// No description provided for @mediaScanCounting.
  ///
  /// In zh, this message translates to:
  /// **'列出路径…'**
  String get mediaScanCounting;

  /// No description provided for @mediaScanConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认刮削'**
  String get mediaScanConfirmTitle;

  /// mediaScanConfirmBody
  ///
  /// In zh, this message translates to:
  /// **'将刮削 {count} 项，开始？'**
  String mediaScanConfirmBody(int count);

  /// No description provided for @mediaScanStart.
  ///
  /// In zh, this message translates to:
  /// **'开始刮削'**
  String get mediaScanStart;

  /// No description provided for @mediaScanNothingNew.
  ///
  /// In zh, this message translates to:
  /// **'没有需要入库的新路径'**
  String get mediaScanNothingNew;

  /// mediaScanQueued
  ///
  /// In zh, this message translates to:
  /// **'已加入 {count} 个刮削任务'**
  String mediaScanQueued(int count);

  /// No description provided for @mediaLibrarySettings.
  ///
  /// In zh, this message translates to:
  /// **'音乐库'**
  String get mediaLibrarySettings;

  /// No description provided for @mediaLibrarySettingsHint.
  ///
  /// In zh, this message translates to:
  /// **'默认打开、预载、缓存、标签'**
  String get mediaLibrarySettingsHint;

  /// No description provided for @musicDefaultOpen.
  ///
  /// In zh, this message translates to:
  /// **'默认打开'**
  String get musicDefaultOpen;

  /// No description provided for @musicDefaultOpenHint.
  ///
  /// In zh, this message translates to:
  /// **'文件源、媒体库、歌单点按音乐时：缓存播放或串流播放'**
  String get musicDefaultOpenHint;

  /// No description provided for @musicDefaultCache.
  ///
  /// In zh, this message translates to:
  /// **'缓存播放'**
  String get musicDefaultCache;

  /// No description provided for @musicDefaultStream.
  ///
  /// In zh, this message translates to:
  /// **'串流播放'**
  String get musicDefaultStream;

  /// No description provided for @musicDefaultInExtensionsHint.
  ///
  /// In zh, this message translates to:
  /// **'已移至「设置 → 媒体库 → 音乐库」。'**
  String get musicDefaultInExtensionsHint;

  /// No description provided for @refreshTagsFromLocal.
  ///
  /// In zh, this message translates to:
  /// **'从本地更新标签'**
  String get refreshTagsFromLocal;

  /// No description provided for @refreshTagsFromLocalHint.
  ///
  /// In zh, this message translates to:
  /// **'读取已缓存音频的标签'**
  String get refreshTagsFromLocalHint;

  /// No description provided for @refreshTagsFromCloud.
  ///
  /// In zh, this message translates to:
  /// **'从云端更新所有音乐元数据'**
  String get refreshTagsFromCloud;

  /// No description provided for @refreshTagsFromCloudHint.
  ///
  /// In zh, this message translates to:
  /// **'一次任务重读全部曲目的标签与封面'**
  String get refreshTagsFromCloudHint;

  /// No description provided for @taskKindCoverRefresh.
  ///
  /// In zh, this message translates to:
  /// **'恢复封面（云端）'**
  String get taskKindCoverRefresh;

  /// No description provided for @refreshCoversFromCloud.
  ///
  /// In zh, this message translates to:
  /// **'从云端恢复封面'**
  String get refreshCoversFromCloud;

  /// No description provided for @refreshCoversFromCloudHint.
  ///
  /// In zh, this message translates to:
  /// **'更新缺失封面的音乐元数据'**
  String get refreshCoversFromCloudHint;

  /// No description provided for @coverRefreshQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入封面恢复队列'**
  String get coverRefreshQueued;

  /// No description provided for @retagAllQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入队列：更新所有音乐元数据'**
  String get retagAllQueued;

  /// No description provided for @destroyTracksAction.
  ///
  /// In zh, this message translates to:
  /// **'删除所选曲目'**
  String get destroyTracksAction;

  /// Task queue kind for optional full remote existence match
  ///
  /// In zh, this message translates to:
  /// **'全量匹配'**
  String get taskKindMatchRemote;

  /// Settings entry title for full remote match
  ///
  /// In zh, this message translates to:
  /// **'全量匹配'**
  String get matchRemoteTitle;

  /// Settings subtitle for full remote match
  ///
  /// In zh, this message translates to:
  /// **'探测云端是否仍存在，缺失标红点'**
  String get matchRemoteHint;

  /// Snack after enqueueing match remote task
  ///
  /// In zh, this message translates to:
  /// **'已加入全量匹配任务'**
  String get matchRemoteQueued;

  /// No description provided for @destroyLibraryConfirm.
  ///
  /// In zh, this message translates to:
  /// **'删除整个音乐库'**
  String get destroyLibraryConfirm;

  /// netScanMusic
  ///
  /// In zh, this message translates to:
  /// **'扫描音乐'**
  String get netScanMusic;

  /// netScanMusicDesc
  ///
  /// In zh, this message translates to:
  /// **'刮削本文件夹中的音乐与 CUE'**
  String get netScanMusicDesc;

  /// Settings section title only (not drawer)
  ///
  /// In zh, this message translates to:
  /// **'媒体库'**
  String get mediaLibrarySection;

  /// No description provided for @libMenuStream.
  ///
  /// In zh, this message translates to:
  /// **'流式播放'**
  String get libMenuStream;

  /// No description provided for @libMenuCache.
  ///
  /// In zh, this message translates to:
  /// **'缓存'**
  String get libMenuCache;

  /// No description provided for @libMenuClear.
  ///
  /// In zh, this message translates to:
  /// **'清理'**
  String get libMenuClear;

  /// No description provided for @updateTagsFromCache.
  ///
  /// In zh, this message translates to:
  /// **'从缓存更新标签'**
  String get updateTagsFromCache;

  /// No description provided for @updateTagsFromCloud.
  ///
  /// In zh, this message translates to:
  /// **'从云端更新标签'**
  String get updateTagsFromCloud;

  /// No description provided for @musicCacheMaxCapacity.
  ///
  /// In zh, this message translates to:
  /// **'缓存容量上限'**
  String get musicCacheMaxCapacity;

  /// No description provided for @musicCacheMaxCapacityHint.
  ///
  /// In zh, this message translates to:
  /// **'超过后按最久未用清理；正在播放的不删。0 表示不限制。'**
  String get musicCacheMaxCapacityHint;

  /// No description provided for @musicCacheMaxMb.
  ///
  /// In zh, this message translates to:
  /// **'上限（MB）'**
  String get musicCacheMaxMb;

  /// No description provided for @musicCacheUnlimited.
  ///
  /// In zh, this message translates to:
  /// **'不限制'**
  String get musicCacheUnlimited;

  /// No description provided for @taskGroupCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 项'**
  String taskGroupCount(int count);

  /// No description provided for @taskGroupMembers.
  ///
  /// In zh, this message translates to:
  /// **'任务明细'**
  String get taskGroupMembers;

  /// No description provided for @prefetchSection.
  ///
  /// In zh, this message translates to:
  /// **'预载与封面'**
  String get prefetchSection;

  /// No description provided for @prefetchSectionHint.
  ///
  /// In zh, this message translates to:
  /// **'串流写入临时预载；缓存播放按同一窗口后台缓存。'**
  String get prefetchSectionHint;

  /// No description provided for @audioPlaylistSection.
  ///
  /// In zh, this message translates to:
  /// **'文件源连播列表'**
  String get audioPlaylistSection;

  /// No description provided for @waitingForCache.
  ///
  /// In zh, this message translates to:
  /// **'正在缓存…'**
  String get waitingForCache;

  /// No description provided for @libraryManageMode.
  ///
  /// In zh, this message translates to:
  /// **'曲库管理'**
  String get libraryManageMode;

  /// No description provided for @libraryManageModeHint.
  ///
  /// In zh, this message translates to:
  /// **'手动管理时仅由你主动操作改库；自动补齐可从已绑定的网络根路径增量刮削。'**
  String get libraryManageModeHint;

  /// No description provided for @libraryModeManual.
  ///
  /// In zh, this message translates to:
  /// **'手动管理'**
  String get libraryModeManual;

  /// No description provided for @libraryModeManualHint.
  ///
  /// In zh, this message translates to:
  /// **'默认。库只因你的操作变化，不会在打开时自动刮削。'**
  String get libraryModeManualHint;

  /// No description provided for @libraryModeAuto.
  ///
  /// In zh, this message translates to:
  /// **'自动补齐'**
  String get libraryModeAuto;

  /// No description provided for @libraryModeAutoHint.
  ///
  /// In zh, this message translates to:
  /// **'起播时自动浅层刮削当前曲所在目录并入库缺失项；可选按绑定根过滤。下载仍只走播放模式。'**
  String get libraryModeAutoHint;

  /// No description provided for @libraryBackfillBindRoots.
  ///
  /// In zh, this message translates to:
  /// **'绑定路径'**
  String get libraryBackfillBindRoots;

  /// No description provided for @libraryBackfillBindRootsHint.
  ///
  /// In zh, this message translates to:
  /// **'关闭：始终刮削正在播放曲目的父目录。开启：仅当曲目远端路径命中下方绑定根前缀时才刮削。'**
  String get libraryBackfillBindRootsHint;

  /// No description provided for @libraryBackfillRoots.
  ///
  /// In zh, this message translates to:
  /// **'绑定的网络根路径'**
  String get libraryBackfillRoots;

  /// No description provided for @libraryBackfillRootsHint.
  ///
  /// In zh, this message translates to:
  /// **'开启「绑定路径」后，仅这些根的前缀命中才会触发播放时刮削；文件源「扫描音乐」仍可手动使用。'**
  String get libraryBackfillRootsHint;

  /// No description provided for @libraryBackfillAddRoot.
  ///
  /// In zh, this message translates to:
  /// **'添加根路径'**
  String get libraryBackfillAddRoot;

  /// No description provided for @libraryBackfillNeedAccount.
  ///
  /// In zh, this message translates to:
  /// **'请先添加源'**
  String get libraryBackfillNeedAccount;

  /// No description provided for @libraryBackfillPickAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择源'**
  String get libraryBackfillPickAccount;

  /// No description provided for @libraryBackfillPickFolder.
  ///
  /// In zh, this message translates to:
  /// **'选择根文件夹'**
  String get libraryBackfillPickFolder;

  /// No description provided for @tabFolders.
  ///
  /// In zh, this message translates to:
  /// **'文件夹'**
  String get tabFolders;

  /// No description provided for @myFolders.
  ///
  /// In zh, this message translates to:
  /// **'我的文件夹'**
  String get myFolders;

  /// No description provided for @newFolderDefaultName.
  ///
  /// In zh, this message translates to:
  /// **'新文件夹'**
  String get newFolderDefaultName;

  /// No description provided for @folderEmptyHint.
  ///
  /// In zh, this message translates to:
  /// **'此文件夹为空。可新建子文件夹，或添加专辑、艺人、曲目。'**
  String get folderEmptyHint;

  /// No description provided for @folderAddAlbums.
  ///
  /// In zh, this message translates to:
  /// **'音乐/专辑'**
  String get folderAddAlbums;

  /// No description provided for @folderAddArtists.
  ///
  /// In zh, this message translates to:
  /// **'音乐/艺人'**
  String get folderAddArtists;

  /// No description provided for @folderAddTracks.
  ///
  /// In zh, this message translates to:
  /// **'音乐/曲目'**
  String get folderAddTracks;

  /// No description provided for @folderAddGenres.
  ///
  /// In zh, this message translates to:
  /// **'音乐/流派'**
  String get folderAddGenres;

  /// No description provided for @folderItemsAdded.
  ///
  /// In zh, this message translates to:
  /// **'已添加 {count} 项'**
  String folderItemsAdded(int count);

  /// No description provided for @folderRefMissing.
  ///
  /// In zh, this message translates to:
  /// **'库中暂无对应内容'**
  String get folderRefMissing;

  /// No description provided for @folderDeleteConfirm.
  ///
  /// In zh, this message translates to:
  /// **'删除文件夹「{name}」及其全部内容？'**
  String folderDeleteConfirm(String name);

  /// No description provided for @folderPickerExcluded.
  ///
  /// In zh, this message translates to:
  /// **'不能选择此位置'**
  String get folderPickerExcluded;

  /// No description provided for @folderViewMode.
  ///
  /// In zh, this message translates to:
  /// **'视图'**
  String get folderViewMode;

  /// No description provided for @folderViewList.
  ///
  /// In zh, this message translates to:
  /// **'列表'**
  String get folderViewList;

  /// No description provided for @folderViewGridColumns.
  ///
  /// In zh, this message translates to:
  /// **'{count} 列'**
  String folderViewGridColumns(int count);

  /// No description provided for @folderAddMenu.
  ///
  /// In zh, this message translates to:
  /// **'添加'**
  String get folderAddMenu;

  /// No description provided for @folderTrackNumber.
  ///
  /// In zh, this message translates to:
  /// **'{number}'**
  String folderTrackNumber(int number);

  /// No description provided for @folderTrackNumberUnknown.
  ///
  /// In zh, this message translates to:
  /// **''**
  String get folderTrackNumberUnknown;

  /// No description provided for @folderDiscNumber.
  ///
  /// In zh, this message translates to:
  /// **'{number}'**
  String folderDiscNumber(int number);

  /// No description provided for @folderTypeAlbum.
  ///
  /// In zh, this message translates to:
  /// **'音乐/专辑'**
  String get folderTypeAlbum;

  /// No description provided for @folderTypeArtist.
  ///
  /// In zh, this message translates to:
  /// **'音乐/艺人'**
  String get folderTypeArtist;

  /// No description provided for @folderTypeGenre.
  ///
  /// In zh, this message translates to:
  /// **'流派'**
  String get folderTypeGenre;

  /// No description provided for @folderTypeTrack.
  ///
  /// In zh, this message translates to:
  /// **'音乐/曲目'**
  String get folderTypeTrack;

  /// No description provided for @folderDeleteSelected.
  ///
  /// In zh, this message translates to:
  /// **'删除所选'**
  String get folderDeleteSelected;

  /// No description provided for @folderSelectMore.
  ///
  /// In zh, this message translates to:
  /// **'更多'**
  String get folderSelectMore;

  /// No description provided for @taskGroupDeleteAll.
  ///
  /// In zh, this message translates to:
  /// **'全部删除'**
  String get taskGroupDeleteAll;

  /// No description provided for @librarySectionMusic.
  ///
  /// In zh, this message translates to:
  /// **'音乐'**
  String get librarySectionMusic;

  /// No description provided for @librarySectionFolders.
  ///
  /// In zh, this message translates to:
  /// **'文件夹'**
  String get librarySectionFolders;

  /// No description provided for @mangaLibrary.
  ///
  /// In zh, this message translates to:
  /// **'漫画库'**
  String get mangaLibrary;

  /// No description provided for @mangaTabSeries.
  ///
  /// In zh, this message translates to:
  /// **'系列'**
  String get mangaTabSeries;

  /// No description provided for @mangaTabManga.
  ///
  /// In zh, this message translates to:
  /// **'单本'**
  String get mangaTabManga;

  /// No description provided for @mangaTabAuthor.
  ///
  /// In zh, this message translates to:
  /// **'作者'**
  String get mangaTabAuthor;

  /// No description provided for @mangaLibraryEmptyGuide.
  ///
  /// In zh, this message translates to:
  /// **'从文件源扫描文件夹或漫画文件，即可在这里浏览。'**
  String get mangaLibraryEmptyGuide;

  /// No description provided for @mangaSeriesCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 本'**
  String mangaSeriesCount(int count);

  /// No description provided for @mangaReadProgress.
  ///
  /// In zh, this message translates to:
  /// **'{current}/{total}'**
  String mangaReadProgress(Object current, Object total);

  /// No description provided for @mangaPageCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 页'**
  String mangaPageCount(int count);

  /// No description provided for @mangaPagesNotReady.
  ///
  /// In zh, this message translates to:
  /// **'还没有页列表。散图目录扫描后会出现；压缩包等格式会在后续版本补齐。'**
  String get mangaPagesNotReady;

  /// No description provided for @mangaAddComic.
  ///
  /// In zh, this message translates to:
  /// **'加入漫画库'**
  String get mangaAddComic;

  /// No description provided for @mangaConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认漫画信息'**
  String get mangaConfirmTitle;

  /// No description provided for @mangaFieldTitle.
  ///
  /// In zh, this message translates to:
  /// **'标题'**
  String get mangaFieldTitle;

  /// No description provided for @mangaFieldAuthor.
  ///
  /// In zh, this message translates to:
  /// **'作者'**
  String get mangaFieldAuthor;

  /// No description provided for @mangaFieldSeries.
  ///
  /// In zh, this message translates to:
  /// **'系列（可选）'**
  String get mangaFieldSeries;

  /// No description provided for @mangaIngestDone.
  ///
  /// In zh, this message translates to:
  /// **'已加入漫画库'**
  String get mangaIngestDone;

  /// No description provided for @mangaNoImagesInFolder.
  ///
  /// In zh, this message translates to:
  /// **'这个文件夹里没有可识别的图片'**
  String get mangaNoImagesInFolder;

  /// No description provided for @mangaConfirmSave.
  ///
  /// In zh, this message translates to:
  /// **'建立'**
  String get mangaConfirmSave;

  /// No description provided for @mangaScanComics.
  ///
  /// In zh, this message translates to:
  /// **'扫描漫画文件'**
  String get mangaScanComics;

  /// No description provided for @mangaScanComicsDesc.
  ///
  /// In zh, this message translates to:
  /// **'递归查找本目录及子目录中的漫画文件并批量加入（不下载）'**
  String get mangaScanComicsDesc;

  /// No description provided for @mangaCreateMerged.
  ///
  /// In zh, this message translates to:
  /// **'合并建立漫画'**
  String get mangaCreateMerged;

  /// No description provided for @mangaCreateMergedDesc.
  ///
  /// In zh, this message translates to:
  /// **'将本文件夹（含子目录）中的图片建立为一部漫画（不下载）'**
  String get mangaCreateMergedDesc;

  /// No description provided for @mangaCreatePerDir.
  ///
  /// In zh, this message translates to:
  /// **'按目录批量建立'**
  String get mangaCreatePerDir;

  /// No description provided for @mangaCreatePerDirDesc.
  ///
  /// In zh, this message translates to:
  /// **'每个含图目录各自建立一部漫画，标题为目录名（不下载）'**
  String get mangaCreatePerDirDesc;

  /// No description provided for @mangaBatchIngestDone.
  ///
  /// In zh, this message translates to:
  /// **'已加入 {count} 部漫画'**
  String mangaBatchIngestDone(int count);

  /// No description provided for @mangaNoComicsInFolder.
  ///
  /// In zh, this message translates to:
  /// **'这个文件夹里没有可识别的漫画文件'**
  String get mangaNoComicsInFolder;

  /// No description provided for @mangaBatchSetSeries.
  ///
  /// In zh, this message translates to:
  /// **'批量修改系列'**
  String get mangaBatchSetSeries;

  /// No description provided for @mangaBatchSetSeriesTitle.
  ///
  /// In zh, this message translates to:
  /// **'指定系列'**
  String get mangaBatchSetSeriesTitle;

  /// No description provided for @mangaBatchSetSeriesHint.
  ///
  /// In zh, this message translates to:
  /// **'输入系列名；已有同名系列会直接使用'**
  String get mangaBatchSetSeriesHint;

  /// No description provided for @mangaPickSeries.
  ///
  /// In zh, this message translates to:
  /// **'选择已有系列'**
  String get mangaPickSeries;

  /// No description provided for @mangaBatchSetSeriesDone.
  ///
  /// In zh, this message translates to:
  /// **'已更新 {count} 部漫画的系列'**
  String mangaBatchSetSeriesDone(int count);

  /// No description provided for @mangaSelectNone.
  ///
  /// In zh, this message translates to:
  /// **'请先选择漫画'**
  String get mangaSelectNone;

  /// No description provided for @mangaClearSeries.
  ///
  /// In zh, this message translates to:
  /// **'清除系列'**
  String get mangaClearSeries;

  /// No description provided for @mangaLibrarySettingsSection.
  ///
  /// In zh, this message translates to:
  /// **'漫画库'**
  String get mangaLibrarySettingsSection;

  /// No description provided for @mangaLibrarySettingsHint.
  ///
  /// In zh, this message translates to:
  /// **'扫描、建立与阅读设置'**
  String get mangaLibrarySettingsHint;

  /// No description provided for @mangaScanSubdirs.
  ///
  /// In zh, this message translates to:
  /// **'扫描时搜索子目录'**
  String get mangaScanSubdirs;

  /// No description provided for @mangaScanSubdirsHint.
  ///
  /// In zh, this message translates to:
  /// **'默认开。关闭则只扫描当前文件夹里的漫画文件'**
  String get mangaScanSubdirsHint;

  /// No description provided for @mangaScanMaxDepth.
  ///
  /// In zh, this message translates to:
  /// **'扫描最大深度'**
  String get mangaScanMaxDepth;

  /// No description provided for @mangaScanMaxDepthHint.
  ///
  /// In zh, this message translates to:
  /// **'默认 1'**
  String get mangaScanMaxDepthHint;

  /// No description provided for @mangaCreateSubdirs.
  ///
  /// In zh, this message translates to:
  /// **'建立时搜索子目录'**
  String get mangaCreateSubdirs;

  /// No description provided for @mangaCreateSubdirsHint.
  ///
  /// In zh, this message translates to:
  /// **'默认开。关闭则合并/按目录建立都只看当前层图片'**
  String get mangaCreateSubdirsHint;

  /// No description provided for @mangaCreateMaxDepth.
  ///
  /// In zh, this message translates to:
  /// **'建立最大深度'**
  String get mangaCreateMaxDepth;

  /// No description provided for @mangaCreateMaxDepthHint.
  ///
  /// In zh, this message translates to:
  /// **'默认 1'**
  String get mangaCreateMaxDepthHint;

  /// No description provided for @mangaCoverThumbSizeSection.
  ///
  /// In zh, this message translates to:
  /// **'封面缩略图尺寸'**
  String get mangaCoverThumbSizeSection;

  /// No description provided for @mangaCoverThumbSizeHint.
  ///
  /// In zh, this message translates to:
  /// **'保存封面时的采样尺寸。仅影响新封面；已有封面需重新生成。'**
  String get mangaCoverThumbSizeHint;

  /// No description provided for @mangaCoverThumb500.
  ///
  /// In zh, this message translates to:
  /// **'500×500'**
  String get mangaCoverThumb500;

  /// No description provided for @mangaCoverThumbCustom.
  ///
  /// In zh, this message translates to:
  /// **'自定义'**
  String get mangaCoverThumbCustom;

  /// No description provided for @mangaCoverThumbKeepOriginal.
  ///
  /// In zh, this message translates to:
  /// **'保持原图'**
  String get mangaCoverThumbKeepOriginal;

  /// No description provided for @mangaCoverThumbSizeCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前：\${px} px'**
  String mangaCoverThumbSizeCurrent(Object px);

  /// No description provided for @imageViewerControls.
  ///
  /// In zh, this message translates to:
  /// **'查看选项'**
  String get imageViewerControls;

  /// No description provided for @imageViewerMoreSettings.
  ///
  /// In zh, this message translates to:
  /// **'更多设置'**
  String get imageViewerMoreSettings;

  /// No description provided for @mangaSetPageAsCover.
  ///
  /// In zh, this message translates to:
  /// **'设当前页为封面'**
  String get mangaSetPageAsCover;

  /// No description provided for @mangaSetPageAsCoverTitle.
  ///
  /// In zh, this message translates to:
  /// **'设为封面？'**
  String get mangaSetPageAsCoverTitle;

  /// No description provided for @mangaSetPageAsCoverBody.
  ///
  /// In zh, this message translates to:
  /// **'将把当前页设为这本漫画的封面，并替换已有封面。'**
  String get mangaSetPageAsCoverBody;

  /// No description provided for @mangaSetPageAsCoverConfirm.
  ///
  /// In zh, this message translates to:
  /// **'设为封面'**
  String get mangaSetPageAsCoverConfirm;

  /// No description provided for @mangaSetPageAsCoverWorking.
  ///
  /// In zh, this message translates to:
  /// **'正在设置封面'**
  String get mangaSetPageAsCoverWorking;

  /// No description provided for @mangaSetPageAsCoverWorkingBody.
  ///
  /// In zh, this message translates to:
  /// **'正在读取当前页并生成封面。可以取消。'**
  String get mangaSetPageAsCoverWorkingBody;

  /// No description provided for @mangaSetPageAsCoverDone.
  ///
  /// In zh, this message translates to:
  /// **'已把当前页设为封面'**
  String get mangaSetPageAsCoverDone;

  /// No description provided for @mangaSetPageAsCoverFailed.
  ///
  /// In zh, this message translates to:
  /// **'封面设置失败'**
  String get mangaSetPageAsCoverFailed;

  /// No description provided for @mangaReaderUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'这种格式暂时不能在应用内阅读'**
  String get mangaReaderUnsupported;

  /// No description provided for @mangaReaderPreparing.
  ///
  /// In zh, this message translates to:
  /// **'正在准备页…'**
  String get mangaReaderPreparing;

  /// No description provided for @mangaReaderUnboundSource.
  ///
  /// In zh, this message translates to:
  /// **'来源未绑定，无法打开'**
  String get mangaReaderUnboundSource;

  /// No description provided for @mangaUnspecifiedSeries.
  ///
  /// In zh, this message translates to:
  /// **'未指定系列'**
  String get mangaUnspecifiedSeries;

  /// No description provided for @mangaEditMetadata.
  ///
  /// In zh, this message translates to:
  /// **'编辑元数据'**
  String get mangaEditMetadata;

  /// No description provided for @mangaEditSeries.
  ///
  /// In zh, this message translates to:
  /// **'编辑系列'**
  String get mangaEditSeries;

  /// No description provided for @mangaRenameAuthor.
  ///
  /// In zh, this message translates to:
  /// **'重命名作者'**
  String get mangaRenameAuthor;

  /// No description provided for @mangaRenameAuthorHint.
  ///
  /// In zh, this message translates to:
  /// **'将修改所有使用该作者名的漫画'**
  String get mangaRenameAuthorHint;

  /// No description provided for @mangaCacheAction.
  ///
  /// In zh, this message translates to:
  /// **'缓存整包'**
  String get mangaCacheAction;

  /// No description provided for @mangaClearCache.
  ///
  /// In zh, this message translates to:
  /// **'清除缓存'**
  String get mangaClearCache;

  /// No description provided for @mangaCached.
  ///
  /// In zh, this message translates to:
  /// **'已缓存'**
  String get mangaCached;

  /// No description provided for @mangaRangeUnsupportedTitle.
  ///
  /// In zh, this message translates to:
  /// **'无法流式阅读'**
  String get mangaRangeUnsupportedTitle;

  /// No description provided for @mangaRangeUnsupportedBody.
  ///
  /// In zh, this message translates to:
  /// **'此网盘不支持分段读取。需要先整包缓存到本地后再阅读。'**
  String get mangaRangeUnsupportedBody;

  /// No description provided for @mangaRangeUnsupportedCache.
  ///
  /// In zh, this message translates to:
  /// **'整包缓存并阅读'**
  String get mangaRangeUnsupportedCache;

  /// No description provided for @mangaViewMode.
  ///
  /// In zh, this message translates to:
  /// **'视图'**
  String get mangaViewMode;

  /// No description provided for @taskKindMangaScrape.
  ///
  /// In zh, this message translates to:
  /// **'漫画刮削'**
  String get taskKindMangaScrape;

  /// No description provided for @taskKindMangaCache.
  ///
  /// In zh, this message translates to:
  /// **'漫画缓存'**
  String get taskKindMangaCache;

  /// No description provided for @mangaScrapeQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入漫画刮削任务'**
  String get mangaScrapeQueued;

  /// No description provided for @mangaCacheQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入漫画缓存任务'**
  String get mangaCacheQueued;

  /// No description provided for @taskKindMangaBuild.
  ///
  /// In zh, this message translates to:
  /// **'建立漫画'**
  String get taskKindMangaBuild;

  /// No description provided for @taskKindUpload.
  ///
  /// In zh, this message translates to:
  /// **'上传'**
  String get taskKindUpload;

  /// No description provided for @taskKindMangaPack.
  ///
  /// In zh, this message translates to:
  /// **'打包 CBZ'**
  String get taskKindMangaPack;

  /// No description provided for @mangaPackAction.
  ///
  /// In zh, this message translates to:
  /// **'物化为 CBZ'**
  String get mangaPackAction;

  /// No description provided for @mangaPackQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入打包任务'**
  String get mangaPackQueued;

  /// No description provided for @mangaPackHint.
  ///
  /// In zh, this message translates to:
  /// **'打包成 CBZ 并上传到所选账号；上传完成后再刮削，刮削成功后才删除原来的散页'**
  String get mangaPackHint;

  /// No description provided for @mangaPackPickAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择上传账号'**
  String get mangaPackPickAccount;

  /// No description provided for @mangaPackNoUploadAccount.
  ///
  /// In zh, this message translates to:
  /// **'没有可上传的账号'**
  String get mangaPackNoUploadAccount;

  /// No description provided for @mangaBuildQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入建立任务'**
  String get mangaBuildQueued;

  /// No description provided for @mangaBuildPerDirTitle.
  ///
  /// In zh, this message translates to:
  /// **'每目录一本'**
  String get mangaBuildPerDirTitle;

  /// mangaBuildPerDirBody
  ///
  /// In zh, this message translates to:
  /// **'将为该目录下每个含图片的子目录建立一本漫画（最多 {depth} 层）。执行期间可以继续使用其它页面。'**
  String mangaBuildPerDirBody(int depth);

  /// No description provided for @mediaScanConfirmBodyFolder.
  ///
  /// In zh, this message translates to:
  /// **'将对选中的位置递归扫描并刮削其中的曲目。执行期间可以继续使用其它页面。'**
  String get mediaScanConfirmBodyFolder;

  /// No description provided for @mangaScrapeAction.
  ///
  /// In zh, this message translates to:
  /// **'刮削元数据'**
  String get mangaScrapeAction;

  /// No description provided for @mangaDirectRead.
  ///
  /// In zh, this message translates to:
  /// **'直接阅读'**
  String get mangaDirectRead;

  /// No description provided for @mangaDownloadThenScrape.
  ///
  /// In zh, this message translates to:
  /// **'下载后刮削'**
  String get mangaDownloadThenScrape;

  /// No description provided for @mangaComicPreviewParsing.
  ///
  /// In zh, this message translates to:
  /// **'正在解析封面与信息…'**
  String get mangaComicPreviewParsing;

  /// No description provided for @mangaComicPreviewFailed.
  ///
  /// In zh, this message translates to:
  /// **'解析失败：{e}'**
  String mangaComicPreviewFailed(String e);

  /// No description provided for @mangaFieldVolume.
  ///
  /// In zh, this message translates to:
  /// **'卷'**
  String get mangaFieldVolume;

  /// No description provided for @mangaFieldNumber.
  ///
  /// In zh, this message translates to:
  /// **'话'**
  String get mangaFieldNumber;

  /// No description provided for @mangaPreviewPageCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 页'**
  String mangaPreviewPageCount(int count);

  /// No description provided for @folderMove.
  ///
  /// In zh, this message translates to:
  /// **'移动到…'**
  String get folderMove;

  /// No description provided for @folderCopy.
  ///
  /// In zh, this message translates to:
  /// **'复制到…'**
  String get folderCopy;

  /// No description provided for @folderMoveDone.
  ///
  /// In zh, this message translates to:
  /// **'已移动'**
  String get folderMoveDone;

  /// No description provided for @folderCopyDone.
  ///
  /// In zh, this message translates to:
  /// **'已复制'**
  String get folderCopyDone;

  /// No description provided for @folderCopySuffix.
  ///
  /// In zh, this message translates to:
  /// **'副本'**
  String get folderCopySuffix;

  /// No description provided for @folderAddManga.
  ///
  /// In zh, this message translates to:
  /// **'漫画/单本'**
  String get folderAddManga;

  /// No description provided for @folderAddMangaSeries.
  ///
  /// In zh, this message translates to:
  /// **'漫画/系列'**
  String get folderAddMangaSeries;

  /// No description provided for @folderTypeManga.
  ///
  /// In zh, this message translates to:
  /// **'漫画/单本'**
  String get folderTypeManga;

  /// No description provided for @folderTypeMangaSeries.
  ///
  /// In zh, this message translates to:
  /// **'漫画/系列'**
  String get folderTypeMangaSeries;

  /// No description provided for @mangaCacheSection.
  ///
  /// In zh, this message translates to:
  /// **'漫画缓存'**
  String get mangaCacheSection;

  /// No description provided for @mangaCacheMaxMb.
  ///
  /// In zh, this message translates to:
  /// **'漫画缓存上限（MB，0=不限）'**
  String get mangaCacheMaxMb;

  /// No description provided for @mangaCacheSizeLabel.
  ///
  /// In zh, this message translates to:
  /// **'漫画缓存占用'**
  String get mangaCacheSizeLabel;

  /// No description provided for @clearMangaCache.
  ///
  /// In zh, this message translates to:
  /// **'清除漫画缓存'**
  String get clearMangaCache;

  /// No description provided for @clearMangaCacheConfirm.
  ///
  /// In zh, this message translates to:
  /// **'将删除 manga_cache 中的整包与封面缓存，不影响漫画库元数据。'**
  String get clearMangaCacheConfirm;

  /// No description provided for @musicViewMode.
  ///
  /// In zh, this message translates to:
  /// **'视图'**
  String get musicViewMode;

  /// No description provided for @taskPartialFailed.
  ///
  /// In zh, this message translates to:
  /// **'部分失败'**
  String get taskPartialFailed;

  /// No description provided for @taskAwaitingPlatform.
  ///
  /// In zh, this message translates to:
  /// **'等待系统处理'**
  String get taskAwaitingPlatform;

  /// No description provided for @progressReadingCloudMangaIndex.
  ///
  /// In zh, this message translates to:
  /// **'读取云端漫画库清单…'**
  String get progressReadingCloudMangaIndex;

  /// No description provided for @progressAdoptingCloudMangas.
  ///
  /// In zh, this message translates to:
  /// **'采纳云端 {count} 部漫画…'**
  String progressAdoptingCloudMangas(Object count);

  /// No description provided for @progressAppendingMangaSegments.
  ///
  /// In zh, this message translates to:
  /// **'追加 {count} 部漫画到云端增量分片…'**
  String progressAppendingMangaSegments(Object count);

  /// No description provided for @progressSyncingMangaProgress.
  ///
  /// In zh, this message translates to:
  /// **'同步阅读进度…'**
  String get progressSyncingMangaProgress;

  /// No description provided for @progressUploadingFullMangaShards.
  ///
  /// In zh, this message translates to:
  /// **'上传完整漫画库分片…'**
  String get progressUploadingFullMangaShards;

  /// No description provided for @stepMangaIncremental.
  ///
  /// In zh, this message translates to:
  /// **'漫画库：上传 {uploaded} 部，采纳 {adopted} 部，删除 {tombs} 条，进度变更 {progress} 处'**
  String stepMangaIncremental(
    Object adopted,
    Object progress,
    Object tombs,
    Object uploaded,
  );

  /// No description provided for @stepSyncConflicts.
  ///
  /// In zh, this message translates to:
  /// **'同步冲突 {count} 处（已保留较新的版本）'**
  String stepSyncConflicts(Object count);

  /// No description provided for @stepMangaRebuildDone.
  ///
  /// In zh, this message translates to:
  /// **'漫画库重建完成：{shards} 个分片（本机 {count} 部）'**
  String stepMangaRebuildDone(Object count, Object shards);

  /// No description provided for @progressSyncingFolders.
  ///
  /// In zh, this message translates to:
  /// **'同步文件夹…'**
  String get progressSyncingFolders;

  /// No description provided for @stepFoldersUnchanged.
  ///
  /// In zh, this message translates to:
  /// **'文件夹：无变化'**
  String get stepFoldersUnchanged;

  /// No description provided for @stepFoldersPulled.
  ///
  /// In zh, this message translates to:
  /// **'文件夹：已采用云端版本'**
  String get stepFoldersPulled;

  /// No description provided for @stepFoldersPushed.
  ///
  /// In zh, this message translates to:
  /// **'文件夹：已上传本机版本'**
  String get stepFoldersPushed;

  /// No description provided for @mangaSyncSection.
  ///
  /// In zh, this message translates to:
  /// **'漫画库'**
  String get mangaSyncSection;

  /// No description provided for @mangaSyncSectionDesc.
  ///
  /// In zh, this message translates to:
  /// **'{path} 下保存漫画库与阅读进度；只传变化，删除在重建时落实。'**
  String mangaSyncSectionDesc(Object path);

  /// No description provided for @overwriteMangaTitle.
  ///
  /// In zh, this message translates to:
  /// **'从云端覆写漫画库'**
  String get overwriteMangaTitle;

  /// No description provided for @overwriteMangaBody.
  ///
  /// In zh, this message translates to:
  /// **'会从云端下载漫画库并覆写本地。'**
  String get overwriteMangaBody;

  /// No description provided for @overwriteMangaNote.
  ///
  /// In zh, this message translates to:
  /// **'本地漫画索引与尚未同步的改动会被云端那份替换；阅读进度、已缓存的漫画与封面不会删除。'**
  String get overwriteMangaNote;

  /// No description provided for @destroyMangaTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除漫画库？'**
  String get destroyMangaTitle;

  /// No description provided for @destroyMangaBody.
  ///
  /// In zh, this message translates to:
  /// **'会逐部删除本地漫画库：每部的缓存、封面与库记录都会被删除，并各留一条删除记录。'**
  String get destroyMangaBody;

  /// No description provided for @destroyMangaAction.
  ///
  /// In zh, this message translates to:
  /// **'删除漫画库'**
  String get destroyMangaAction;

  /// No description provided for @destroyMangaDone.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 部漫画；删除记录将在下次同步上传，定时同步已关闭'**
  String destroyMangaDone(Object count);

  /// No description provided for @rebuildCloudMangaTitle.
  ///
  /// In zh, this message translates to:
  /// **'重建云端漫画库'**
  String get rebuildCloudMangaTitle;

  /// No description provided for @mangasPerShard.
  ///
  /// In zh, this message translates to:
  /// **'每个分片包含漫画数'**
  String get mangasPerShard;

  /// No description provided for @embedCoversInMangaShardsDesc.
  ///
  /// In zh, this message translates to:
  /// **'每部漫画独立存一份；关闭则重建后的云端不含封面'**
  String get embedCoversInMangaShardsDesc;

  /// No description provided for @tidyCloudMangaTitle.
  ///
  /// In zh, this message translates to:
  /// **'整理云端漫画库'**
  String get tidyCloudMangaTitle;

  /// No description provided for @foldersSyncSection.
  ///
  /// In zh, this message translates to:
  /// **'文件夹'**
  String get foldersSyncSection;

  /// No description provided for @foldersSyncSectionDesc.
  ///
  /// In zh, this message translates to:
  /// **'文件夹整份保存在 {path}；两边都改过时，较新的一方整体胜出。'**
  String foldersSyncSectionDesc(Object path);

  /// No description provided for @syncFoldersNow.
  ///
  /// In zh, this message translates to:
  /// **'立即同步文件夹'**
  String get syncFoldersNow;

  /// No description provided for @derivedPathManga.
  ///
  /// In zh, this message translates to:
  /// **'漫画库'**
  String get derivedPathManga;

  /// No description provided for @derivedPathFolders.
  ///
  /// In zh, this message translates to:
  /// **'文件夹'**
  String get derivedPathFolders;

  /// No description provided for @cacheRetentionSection.
  ///
  /// In zh, this message translates to:
  /// **'过期清理'**
  String get cacheRetentionSection;

  /// No description provided for @cacheRetentionHint.
  ///
  /// In zh, this message translates to:
  /// **'按最后访问时间自动清理'**
  String get cacheRetentionHint;

  /// No description provided for @cacheSizeCapSection.
  ///
  /// In zh, this message translates to:
  /// **'容量上限'**
  String get cacheSizeCapSection;

  /// No description provided for @cacheSizeCapHint.
  ///
  /// In zh, this message translates to:
  /// **'超出后先删最久未访问的；0 表示不限制'**
  String get cacheSizeCapHint;

  /// No description provided for @cacheClearAll.
  ///
  /// In zh, this message translates to:
  /// **'全部清理'**
  String get cacheClearAll;

  /// No description provided for @cacheClearAllConfirm.
  ///
  /// In zh, this message translates to:
  /// **'只删除本地缓存，库中的元数据与封面保留'**
  String get cacheClearAllConfirm;

  /// No description provided for @cacheClearedFiles.
  ///
  /// In zh, this message translates to:
  /// **'已清理 {count} 个缓存文件'**
  String cacheClearedFiles(Object count);

  /// No description provided for @folderSearchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜索文件夹'**
  String get folderSearchHint;

  /// No description provided for @mangaDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除所选漫画？'**
  String get mangaDeleteTitle;

  /// No description provided for @mangaDeleteBody.
  ///
  /// In zh, this message translates to:
  /// **'将删除 {count} 部漫画及其缓存与封面，不可恢复'**
  String mangaDeleteBody(Object count);

  /// No description provided for @mangaBatchDeleteDone.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 部漫画'**
  String mangaBatchDeleteDone(Object count);

  /// No description provided for @mangaReadModeSection.
  ///
  /// In zh, this message translates to:
  /// **'阅读方式'**
  String get mangaReadModeSection;

  /// No description provided for @mangaReadModeHint.
  ///
  /// In zh, this message translates to:
  /// **'流式读取边看边取；整包缓存先下载整本'**
  String get mangaReadModeHint;

  /// No description provided for @mangaReadModeStream.
  ///
  /// In zh, this message translates to:
  /// **'流式读取'**
  String get mangaReadModeStream;

  /// No description provided for @mangaReadModeCache.
  ///
  /// In zh, this message translates to:
  /// **'整包缓存'**
  String get mangaReadModeCache;

  /// No description provided for @mangaRangeUnsupportedRemember.
  ///
  /// In zh, this message translates to:
  /// **'以后都用整包缓存'**
  String get mangaRangeUnsupportedRemember;

  /// No description provided for @imageViewerClose.
  ///
  /// In zh, this message translates to:
  /// **'退出浏览'**
  String get imageViewerClose;

  /// No description provided for @mangaRescanAction.
  ///
  /// In zh, this message translates to:
  /// **'重新扫描此本'**
  String get mangaRescanAction;

  /// No description provided for @mangaRescanHint.
  ///
  /// In zh, this message translates to:
  /// **'选择来源文件夹，页表会重新收集；进度与元数据保留。'**
  String get mangaRescanHint;

  /// No description provided for @settingsAppSection.
  ///
  /// In zh, this message translates to:
  /// **'应用与更新'**
  String get settingsAppSection;

  /// No description provided for @settingsUpdate.
  ///
  /// In zh, this message translates to:
  /// **'检查应用更新'**
  String get settingsUpdate;

  /// No description provided for @settingsUpdateSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'仅在你点按时检查 GitHub 正式版，不会自动联网'**
  String get settingsUpdateSubtitle;

  /// No description provided for @updateChecking.
  ///
  /// In zh, this message translates to:
  /// **'正在检查更新…'**
  String get updateChecking;

  /// No description provided for @updateUpToDate.
  ///
  /// In zh, this message translates to:
  /// **'当前已是最新版本（{version}）'**
  String updateUpToDate(Object version);

  /// No description provided for @updateAvailableTitle.
  ///
  /// In zh, this message translates to:
  /// **'发现新版本 {version}'**
  String updateAvailableTitle(Object version);

  /// No description provided for @updateAvailableBody.
  ///
  /// In zh, this message translates to:
  /// **'将下载适配本机架构的安装包，校验 SHA-256 后交给系统安装器。'**
  String get updateAvailableBody;

  /// No description provided for @updateDownloadInstall.
  ///
  /// In zh, this message translates to:
  /// **'下载并安装'**
  String get updateDownloadInstall;

  /// No description provided for @updateDownloading.
  ///
  /// In zh, this message translates to:
  /// **'正在下载更新：{percent}%'**
  String updateDownloading(Object percent);

  /// No description provided for @updateInstallPermission.
  ///
  /// In zh, this message translates to:
  /// **'请允许此应用安装未知来源应用，然后返回重试安装。'**
  String get updateInstallPermission;

  /// No description provided for @updateOpenPermission.
  ///
  /// In zh, this message translates to:
  /// **'打开安装权限'**
  String get updateOpenPermission;

  /// No description provided for @updateInstallerStarted.
  ///
  /// In zh, this message translates to:
  /// **'已打开系统安装器，请确认安装。'**
  String get updateInstallerStarted;

  /// No description provided for @updateNoCompatibleApk.
  ///
  /// In zh, this message translates to:
  /// **'此版本没有适用于当前设备架构的安装包。'**
  String get updateNoCompatibleApk;

  /// No description provided for @updateUnsupported.
  ///
  /// In zh, this message translates to:
  /// **'仅正式版 Android 应用支持应用内更新。'**
  String get updateUnsupported;

  /// No description provided for @updateCheckFailed.
  ///
  /// In zh, this message translates to:
  /// **'检查更新失败：无法连接更新服务器或网络解析异常，请检查网络后重试。'**
  String get updateCheckFailed;

  /// No description provided for @updateDownloadFailed.
  ///
  /// In zh, this message translates to:
  /// **'下载更新包失败：无法连接下载服务器或网络解析异常，请检查网络后重试。'**
  String get updateDownloadFailed;

  /// No description provided for @updateFailed.
  ///
  /// In zh, this message translates to:
  /// **'更新失败：{error}'**
  String updateFailed(Object error);

  /// No description provided for @aboutUpdateChannelStable.
  ///
  /// In zh, this message translates to:
  /// **'正式版'**
  String get aboutUpdateChannelStable;

  /// No description provided for @aboutUpdateChannelPreview.
  ///
  /// In zh, this message translates to:
  /// **'预览版'**
  String get aboutUpdateChannelPreview;

  /// No description provided for @aboutUpdateCheck.
  ///
  /// In zh, this message translates to:
  /// **'检查更新'**
  String get aboutUpdateCheck;

  /// No description provided for @aboutUpdateChecking.
  ///
  /// In zh, this message translates to:
  /// **'正在检查更新'**
  String get aboutUpdateChecking;

  /// No description provided for @aboutUpdateCheckingBody.
  ///
  /// In zh, this message translates to:
  /// **'正在读取正式版信息。'**
  String get aboutUpdateCheckingBody;

  /// No description provided for @aboutUpdateCheckingBodyPreview.
  ///
  /// In zh, this message translates to:
  /// **'正在读取预览版信息。'**
  String get aboutUpdateCheckingBodyPreview;

  /// No description provided for @aboutUpdateFallbackTitle.
  ///
  /// In zh, this message translates to:
  /// **'更新服务不可用'**
  String get aboutUpdateFallbackTitle;

  /// No description provided for @aboutUpdateFallbackBody.
  ///
  /// In zh, this message translates to:
  /// **'已改为读取 GitHub 最新发布（{name}）。这不是按频道筛选的结果。'**
  String aboutUpdateFallbackBody(Object name);

  /// No description provided for @aboutUpdateOpenReleases.
  ///
  /// In zh, this message translates to:
  /// **'打开发布页'**
  String get aboutUpdateOpenReleases;

  /// No description provided for @aboutUpdateChannelMismatch.
  ///
  /// In zh, this message translates to:
  /// **'返回的发布与所选频道不一致，不能当成已是最新。'**
  String get aboutUpdateChannelMismatch;

  /// No description provided for @aboutUpdateDownloadedTitle.
  ///
  /// In zh, this message translates to:
  /// **'更新已下载'**
  String get aboutUpdateDownloadedTitle;

  /// No description provided for @aboutUpdateDownloadedBody.
  ///
  /// In zh, this message translates to:
  /// **'安装包已校验完成，可以交给系统安装器安装。'**
  String get aboutUpdateDownloadedBody;

  /// No description provided for @aboutUpdateInstall.
  ///
  /// In zh, this message translates to:
  /// **'立即安装'**
  String get aboutUpdateInstall;

  /// No description provided for @aboutUpdateErrorTitle.
  ///
  /// In zh, this message translates to:
  /// **'更新失败'**
  String get aboutUpdateErrorTitle;

  /// No description provided for @aboutCopyError.
  ///
  /// In zh, this message translates to:
  /// **'复制完整错误'**
  String get aboutCopyError;

  /// No description provided for @aboutErrorCopied.
  ///
  /// In zh, this message translates to:
  /// **'完整错误已复制'**
  String get aboutErrorCopied;

  /// No description provided for @aboutCreditsHarness.
  ///
  /// In zh, this message translates to:
  /// **'DeepSeek Harness：协作开发与工程辅助。'**
  String get aboutCreditsHarness;

  /// No description provided for @aboutCreditsOpenList.
  ///
  /// In zh, this message translates to:
  /// **'OpenList Teams：提供网盘兼容思路。'**
  String get aboutCreditsOpenList;

  /// No description provided for @aboutCreditsRclone.
  ///
  /// In zh, this message translates to:
  /// **'rclone crypt：加密文件格式与实现思路。'**
  String get aboutCreditsRclone;

  /// No description provided for @aboutCreditsPackages.
  ///
  /// In zh, this message translates to:
  /// **'其他第三方包及其许可证列在下方。'**
  String get aboutCreditsPackages;

  /// No description provided for @aboutAllLicenses.
  ///
  /// In zh, this message translates to:
  /// **'查看全部第三方包和许可证'**
  String get aboutAllLicenses;

  /// No description provided for @mangaLocalCbzBuild.
  ///
  /// In zh, this message translates to:
  /// **'从设备添加'**
  String get mangaLocalCbzBuild;

  /// No description provided for @mangaLocalCbzPickAccount.
  ///
  /// In zh, this message translates to:
  /// **'选择上传账号'**
  String get mangaLocalCbzPickAccount;

  /// No description provided for @mangaLocalCbzQueued.
  ///
  /// In zh, this message translates to:
  /// **'已加入任务，请在任务列表中查看进度'**
  String get mangaLocalCbzQueued;

  /// No description provided for @mangaLocalCbzPickFolder.
  ///
  /// In zh, this message translates to:
  /// **'选择目标文件夹'**
  String get mangaLocalCbzPickFolder;

  /// No description provided for @mangaLocalCbzFolderHint.
  ///
  /// In zh, this message translates to:
  /// **'选择上传到云盘的目录：'**
  String get mangaLocalCbzFolderHint;

  /// No description provided for @mangaLocalCbzBrowse.
  ///
  /// In zh, this message translates to:
  /// **'浏览'**
  String get mangaLocalCbzBrowse;

  /// No description provided for @mangaLocalCbzScanning.
  ///
  /// In zh, this message translates to:
  /// **'正在扫描文件夹…'**
  String get mangaLocalCbzScanning;

  /// No description provided for @errNoWriteAccount.
  ///
  /// In zh, this message translates to:
  /// **'没有可写入的账号'**
  String get errNoWriteAccount;

  /// No description provided for @dlnaCast.
  ///
  /// In zh, this message translates to:
  /// **'投屏'**
  String get dlnaCast;

  /// No description provided for @dlnaCastDesc.
  ///
  /// In zh, this message translates to:
  /// **'投屏到局域网 DLNA/UPnP 渲染器'**
  String get dlnaCastDesc;

  /// No description provided for @dlnaDeviceSearch.
  ///
  /// In zh, this message translates to:
  /// **'正在搜索设备…'**
  String get dlnaDeviceSearch;

  /// No description provided for @dlnaNoDeviceFound.
  ///
  /// In zh, this message translates to:
  /// **'未找到设备'**
  String get dlnaNoDeviceFound;

  /// No description provided for @dlnaRetrySearch.
  ///
  /// In zh, this message translates to:
  /// **'重新搜索'**
  String get dlnaRetrySearch;

  /// No description provided for @dlnaConnecting.
  ///
  /// In zh, this message translates to:
  /// **'正在连接…'**
  String get dlnaConnecting;

  /// No description provided for @dlnaDisconnect.
  ///
  /// In zh, this message translates to:
  /// **'断开'**
  String get dlnaDisconnect;

  /// No description provided for @dlnaCompatMode.
  ///
  /// In zh, this message translates to:
  /// **'兼容模式'**
  String get dlnaCompatMode;

  /// No description provided for @dlnaRemuxContainer.
  ///
  /// In zh, this message translates to:
  /// **'重封装容器'**
  String get dlnaRemuxContainer;

  /// No description provided for @dlnaRemuxContainerDesc.
  ///
  /// In zh, this message translates to:
  /// **'重封装为 MP4（不重新编码，速度快）'**
  String get dlnaRemuxContainerDesc;

  /// No description provided for @dlnaTranscodeVideo.
  ///
  /// In zh, this message translates to:
  /// **'视频转码'**
  String get dlnaTranscodeVideo;

  /// No description provided for @dlnaTranscodeVideoDesc.
  ///
  /// In zh, this message translates to:
  /// **'将视频转码为 H.264（CPU 占用高）'**
  String get dlnaTranscodeVideoDesc;

  /// No description provided for @dlnaTranscodeAudio.
  ///
  /// In zh, this message translates to:
  /// **'音频转码'**
  String get dlnaTranscodeAudio;

  /// No description provided for @dlnaTranscodeAudioDesc.
  ///
  /// In zh, this message translates to:
  /// **'将音频转码为 AAC'**
  String get dlnaTranscodeAudioDesc;

  /// No description provided for @dlnaCastQueue.
  ///
  /// In zh, this message translates to:
  /// **'投屏队列'**
  String get dlnaCastQueue;

  /// No description provided for @dlnaRenderer.
  ///
  /// In zh, this message translates to:
  /// **'渲染器'**
  String get dlnaRenderer;

  /// No description provided for @customDownloadDir.
  ///
  /// In zh, this message translates to:
  /// **'自定义下载目录'**
  String get customDownloadDir;

  /// No description provided for @customDownloadDirSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'下载的文件保存到你选择的文件夹'**
  String get customDownloadDirSubtitle;

  /// No description provided for @customDownloadDirCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前目录：{name}'**
  String customDownloadDirCurrent(String name);

  /// No description provided for @customDownloadDirDefault.
  ///
  /// In zh, this message translates to:
  /// **'系统下载目录'**
  String get customDownloadDirDefault;

  /// No description provided for @customDownloadDirRepick.
  ///
  /// In zh, this message translates to:
  /// **'重新选择目录'**
  String get customDownloadDirRepick;

  /// No description provided for @customDownloadDirAndroid11Note.
  ///
  /// In zh, this message translates to:
  /// **'Android 11 及以上不能直接选择「下载」根目录，请选择或新建其中的子文件夹'**
  String get customDownloadDirAndroid11Note;

  /// No description provided for @customDownloadDirSafNote.
  ///
  /// In zh, this message translates to:
  /// **'自定义目录通过系统文件访问授权（SAF）写入，可绕过部分厂商对系统下载目录的限制'**
  String get customDownloadDirSafNote;

  /// No description provided for @customDownloadDirPickCancelled.
  ///
  /// In zh, this message translates to:
  /// **'未选择目录，仍使用系统下载目录'**
  String get customDownloadDirPickCancelled;

  /// No description provided for @customDownloadDirFallback.
  ///
  /// In zh, this message translates to:
  /// **'自定义下载目录已失效，已切回系统下载目录'**
  String get customDownloadDirFallback;

  /// No description provided for @errCustomDirInvalid.
  ///
  /// In zh, this message translates to:
  /// **'自定义下载目录已失效，已切回系统下载目录，可重试此任务'**
  String get errCustomDirInvalid;

  /// No description provided for @locationCustomDownloadDir.
  ///
  /// In zh, this message translates to:
  /// **'{name}'**
  String locationCustomDownloadDir(String name);

  /// No description provided for @exportErrStoragePermissionDenied.
  ///
  /// In zh, this message translates to:
  /// **'没有存储权限，无法写入公共目录'**
  String get exportErrStoragePermissionDenied;

  /// No description provided for @exportFellBackNotice.
  ///
  /// In zh, this message translates to:
  /// **'自定义下载目录已失效，已改存到系统下载目录'**
  String get exportFellBackNotice;

  /// No description provided for @dupTaskTitle.
  ///
  /// In zh, this message translates to:
  /// **'已有重复任务'**
  String get dupTaskTitle;

  /// No description provided for @dupTaskBody.
  ///
  /// In zh, this message translates to:
  /// **'已有重复任务，是否重新进行？'**
  String get dupTaskBody;

  /// No description provided for @dupTaskBatchBody.
  ///
  /// In zh, this message translates to:
  /// **'有 {count} 个重复任务，是否全部重新进行？'**
  String dupTaskBatchBody(int count);

  /// No description provided for @dupTaskRestart.
  ///
  /// In zh, this message translates to:
  /// **'重新进行'**
  String get dupTaskRestart;

  /// No description provided for @dupTaskRestartAll.
  ///
  /// In zh, this message translates to:
  /// **'全部重新进行'**
  String get dupTaskRestartAll;

  /// No description provided for @dupTaskSkip.
  ///
  /// In zh, this message translates to:
  /// **'跳过'**
  String get dupTaskSkip;

  /// No description provided for @dlSavedGeneric.
  ///
  /// In zh, this message translates to:
  /// **'已下载'**
  String get dlSavedGeneric;

  /// No description provided for @driverNameCtFile.
  ///
  /// In zh, this message translates to:
  /// **'城通网盘'**
  String get driverNameCtFile;

  /// No description provided for @formHintCtFileSession.
  ///
  /// In zh, this message translates to:
  /// **'必填；从城通网盘管理后台「开放接口登录密钥管理」生成。获取方法见 OpenList 官方文档（ctfile 驱动页）'**
  String get formHintCtFileSession;

  /// No description provided for @formLabelCloudType.
  ///
  /// In zh, this message translates to:
  /// **'云盘类型'**
  String get formLabelCloudType;

  /// No description provided for @tagVip.
  ///
  /// In zh, this message translates to:
  /// **'会员'**
  String get tagVip;

  /// No description provided for @tagSuperVip.
  ///
  /// In zh, this message translates to:
  /// **'超级会员'**
  String get tagSuperVip;

  /// No description provided for @tagBwRemaining.
  ///
  /// In zh, this message translates to:
  /// **'剩 {amount}'**
  String tagBwRemaining(String amount);

  /// No description provided for @formOptionCtFilePublic.
  ///
  /// In zh, this message translates to:
  /// **'公有云'**
  String get formOptionCtFilePublic;

  /// No description provided for @formOptionCtFilePrivate.
  ///
  /// In zh, this message translates to:
  /// **'私有云'**
  String get formOptionCtFilePrivate;

  /// No description provided for @formLabelCtFileListCacheSec.
  ///
  /// In zh, this message translates to:
  /// **'目录缓存（秒）'**
  String get formLabelCtFileListCacheSec;

  /// No description provided for @formHintCtFileListCacheSec.
  ///
  /// In zh, this message translates to:
  /// **'同一文件夹 list 结果缓存多久；默认 60，填 0 关闭'**
  String get formHintCtFileListCacheSec;

  /// No description provided for @formLabelCtFileRequestIntervalMs.
  ///
  /// In zh, this message translates to:
  /// **'请求间隔（毫秒）'**
  String get formLabelCtFileRequestIntervalMs;

  /// No description provided for @formHintCtFileRequestIntervalMs.
  ///
  /// In zh, this message translates to:
  /// **'两次 API 调用之间的最小间隔；默认 400，填 0 不节流'**
  String get formHintCtFileRequestIntervalMs;

  /// No description provided for @fileQueuedOrSaved.
  ///
  /// In zh, this message translates to:
  /// **'该文件已在任务队列或已下载'**
  String get fileQueuedOrSaved;

  /// No description provided for @fileQueuedOrSavedShort.
  ///
  /// In zh, this message translates to:
  /// **'该文件已在队列或已保存'**
  String get fileQueuedOrSavedShort;

  /// No description provided for @dlnaHitCopy.
  ///
  /// In zh, this message translates to:
  /// **'复制'**
  String get dlnaHitCopy;

  /// No description provided for @dlnaHitHw.
  ///
  /// In zh, this message translates to:
  /// **'硬编'**
  String get dlnaHitHw;

  /// No description provided for @dlnaHitSw.
  ///
  /// In zh, this message translates to:
  /// **'软编'**
  String get dlnaHitSw;

  /// No description provided for @dlnaHitVideo.
  ///
  /// In zh, this message translates to:
  /// **'视频'**
  String get dlnaHitVideo;

  /// No description provided for @dlnaHitAudio.
  ///
  /// In zh, this message translates to:
  /// **'音频'**
  String get dlnaHitAudio;

  /// No description provided for @settingsDlnaSection.
  ///
  /// In zh, this message translates to:
  /// **'DLNA 投屏'**
  String get settingsDlnaSection;

  /// No description provided for @settingsTranscodePreset.
  ///
  /// In zh, this message translates to:
  /// **'转码预设'**
  String get settingsTranscodePreset;

  /// No description provided for @settingsManagePresets.
  ///
  /// In zh, this message translates to:
  /// **'管理转码预设'**
  String get settingsManagePresets;

  /// No description provided for @settingsDefaultDirect.
  ///
  /// In zh, this message translates to:
  /// **'默认直通'**
  String get settingsDefaultDirect;

  /// No description provided for @settingsDefaultDirectSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'投屏时默认不转码，直接播放原文件'**
  String get settingsDefaultDirectSubtitle;

  /// No description provided for @settingsMkvPassthrough.
  ///
  /// In zh, this message translates to:
  /// **'MKV 直通（不转码）'**
  String get settingsMkvPassthrough;

  /// No description provided for @settingsTranscodeCache.
  ///
  /// In zh, this message translates to:
  /// **'转码缓存'**
  String get settingsTranscodeCache;

  /// No description provided for @settingsCacheBudget.
  ///
  /// In zh, this message translates to:
  /// **'缓存预算'**
  String get settingsCacheBudget;

  /// No description provided for @settingsCacheBudgetTitle.
  ///
  /// In zh, this message translates to:
  /// **'转码缓存预算'**
  String get settingsCacheBudgetTitle;

  /// No description provided for @settingsClearTranscodeCache.
  ///
  /// In zh, this message translates to:
  /// **'清理缓存'**
  String get settingsClearTranscodeCache;

  /// No description provided for @cacheBudgetMustBePositive.
  ///
  /// In zh, this message translates to:
  /// **'缓存预算必须大于 0 MB'**
  String get cacheBudgetMustBePositive;

  /// No description provided for @openApiSettingsTitle.
  ///
  /// In zh, this message translates to:
  /// **'OpenAPI 设置'**
  String get openApiSettingsTitle;

  /// No description provided for @openApiSettingsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'配置外部 API 访问与鉴权'**
  String get openApiSettingsSubtitle;

  /// No description provided for @codecCapsSectionTitle.
  ///
  /// In zh, this message translates to:
  /// **'设备编码能力'**
  String get codecCapsSectionTitle;

  /// No description provided for @codecCapsLoading.
  ///
  /// In zh, this message translates to:
  /// **'正在查询本机编码能力…'**
  String get codecCapsLoading;

  /// No description provided for @codecCapsUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'无法查询本机编码能力（不影响投屏与转码）'**
  String get codecCapsUnavailable;

  /// No description provided for @codecCapsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'本机未报告可用的硬件编码器'**
  String get codecCapsEmpty;

  /// No description provided for @codecCapsRetry.
  ///
  /// In zh, this message translates to:
  /// **'重新探测'**
  String get codecCapsRetry;

  /// No description provided for @codecCapsHardware.
  ///
  /// In zh, this message translates to:
  /// **'硬件编码'**
  String get codecCapsHardware;

  /// No description provided for @codecCapsSoftware.
  ///
  /// In zh, this message translates to:
  /// **'软件编码'**
  String get codecCapsSoftware;

  /// No description provided for @codecCapsRateControl.
  ///
  /// In zh, this message translates to:
  /// **'码率控制'**
  String get codecCapsRateControl;

  /// No description provided for @codecCapsBitrateRange.
  ///
  /// In zh, this message translates to:
  /// **'码率范围'**
  String get codecCapsBitrateRange;

  /// No description provided for @codecCapsResolutionRange.
  ///
  /// In zh, this message translates to:
  /// **'分辨率范围'**
  String get codecCapsResolutionRange;

  /// No description provided for @codecCapsAlignment.
  ///
  /// In zh, this message translates to:
  /// **'宽高对齐'**
  String get codecCapsAlignment;

  /// No description provided for @codecCapsFpsRange.
  ///
  /// In zh, this message translates to:
  /// **'帧率范围'**
  String get codecCapsFpsRange;

  /// No description provided for @codecCapsProfileLevels.
  ///
  /// In zh, this message translates to:
  /// **'Profile / Level'**
  String get codecCapsProfileLevels;

  /// No description provided for @codecCapsNotReported.
  ///
  /// In zh, this message translates to:
  /// **'未报告'**
  String get codecCapsNotReported;

  /// No description provided for @codecCapsCodecH264.
  ///
  /// In zh, this message translates to:
  /// **'H.264'**
  String get codecCapsCodecH264;

  /// No description provided for @codecCapsCodecHevc.
  ///
  /// In zh, this message translates to:
  /// **'H.265（HEVC）'**
  String get codecCapsCodecHevc;

  /// No description provided for @codecCapsCodecMpeg4.
  ///
  /// In zh, this message translates to:
  /// **'MPEG-4'**
  String get codecCapsCodecMpeg4;

  /// No description provided for @cacheBudgetUpdated.
  ///
  /// In zh, this message translates to:
  /// **'缓存预算已设为 {mb} MB，新投屏会话生效'**
  String cacheBudgetUpdated(Object mb);

  /// No description provided for @restoreCovers.
  ///
  /// In zh, this message translates to:
  /// **'恢复封面'**
  String get restoreCovers;

  /// No description provided for @sourceEntriesMigrate.
  ///
  /// In zh, this message translates to:
  /// **'迁移音乐库和漫画库相关条目'**
  String get sourceEntriesMigrate;

  /// No description provided for @sourceEntriesDelete.
  ///
  /// In zh, this message translates to:
  /// **'删除相关条目'**
  String get sourceEntriesDelete;

  /// No description provided for @sourceEntriesKeep.
  ///
  /// In zh, this message translates to:
  /// **'仅删除文件源，保留条目'**
  String get sourceEntriesKeep;

  /// No description provided for @sourceEntriesPickTarget.
  ///
  /// In zh, this message translates to:
  /// **'迁移到哪个文件源'**
  String get sourceEntriesPickTarget;

  /// No description provided for @sourceEntriesMigrated.
  ///
  /// In zh, this message translates to:
  /// **'已迁移 {count} 个条目'**
  String sourceEntriesMigrated(int count);

  /// No description provided for @sourceEntriesDeleted.
  ///
  /// In zh, this message translates to:
  /// **'已删除 {count} 个条目'**
  String sourceEntriesDeleted(int count);

  /// No description provided for @sourceEntriesFailed.
  ///
  /// In zh, this message translates to:
  /// **'处理相关条目失败：{error}'**
  String sourceEntriesFailed(String error);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
