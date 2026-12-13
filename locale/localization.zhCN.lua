local _, PER = ...

if PER.State and PER.State.libraryIncompatible then return end

if GetLocale() ~= "zhCN" then return end

local L = PER.Localization

-- Help

L["help.overview"] = "打开或关闭所有竞速的总览。"

L["help.faq.personal-best.question"] = "为什么选择个人最佳成绩倒计时后，竞速计时器仍然正向计时？"
L["help.faq.personal-best.answer"] = "如果这条赛道在当前模式下还没有个人最佳成绩，计时器会显示本次竞速已用的时间。有了个人最佳成绩后，计时器就会以该成绩为目标倒计时。"
L["help.faq.all-races.question"] = "在哪里可以查看其他区域的竞速成绩？"
L["help.faq.all-races.answer"] = "竞速总览按大陆和区域列出支持的赛道。通过“所有竞速”或聊天命令 /per overview 即可打开总览。"
L["help.faq.medal-countdown.question"] = "为什么超过金牌时间后，奖牌倒计时会重新开始？"
L["help.faq.medal-countdown.answer"] = "超过金牌时间后，竞速追踪器会显示距离银牌时间还剩多久。"
L["help.faq.speed-countdown.question"] = "为什么起跑倒计时期间不显示速度？"
L["help.faq.speed-countdown.answer"] = "为竞速启用速度表后，速度表会在驭空术竞速的起跑倒计时结束时出现，并一直显示到比赛结束。"
L["help.faq.outside-races.question"] = "在竞速之外也能显示速度吗？"
L["help.faq.outside-races.answer"] = "可以。在“显示速度表”中选择“驭空术”时，只在竞速之外使用驭空术飞行时显示速度。选择“竞速与驭空术”可在两种情况下都显示速度。"

-- Options

L["options.general"] = "常规选项"
L["options.general.minimap-button.name"] = "小地图按钮"
L["options.general.minimap-button.tooltip"] = "在小地图上显示插件按钮。"
L["options.general.debug-mode.name"] = "调试模式"
L["options.general.debug-mode.tooltip"] = "在聊天框中显示所选级别的调试信息。"
L["options.general.debug-mode.level.name"] = "调试级别"
L["options.general.debug-mode.level.tooltip"] = "基础级别显示重要信息，高级级别还会显示技术细节。"
L["options.general.debug-mode.level.value.basic"] = "基础"
L["options.general.debug-mode.level.value.advanced"] = "高级"

L["options.race-time-overview"] = "竞速时间总览"
L["options.race-time-overview.active.name"] = "启用竞速时间总览"
L["options.race-time-overview.active.tooltip"] = "在任务窗口旁显示竞速时间总览。"

L["options.race-tracker"] = "竞速追踪器"
L["options.race-tracker.active.name"] = "启用竞速追踪器"
L["options.race-tracker.active.tooltip"] = "在竞速过程中显示竞速追踪器。"
L["options.race-tracker.mode.name"] = "模式"
L["options.race-tracker.mode.tooltip"] = "设置竞速期间的时间显示方式。\n\n|cnHIGHLIGHT_FONT_COLOR:正计时：|r 从零开始计算竞速时间。\n\n|cnHIGHLIGHT_FONT_COLOR:倒计时 - 奖牌时间：|r 倒数至金牌时间，之后倒数至银牌时间。\n\n|cnHIGHLIGHT_FONT_COLOR:倒计时 - 个人最佳时间：|r 倒数至个人最佳时间。没有个人最佳时间时，从零开始计时。"
L["options.race-tracker.mode.value.0"] = "正计时"
L["options.race-tracker.mode.value.1"] = "倒计时 - 奖牌时间"
L["options.race-tracker.mode.value.2"] = "倒计时 - 个人最佳时间"
L["options.race-tracker.background-type.name"] = "背景"
L["options.race-tracker.background-type.tooltip"] = "选择竞速追踪器使用的背景样式。"
L["options.race-tracker.background-type.value.0"] = "无"
L["options.race-tracker.background-type.value.1"] = "Percursus（经典）"
L["options.race-tracker.background-type.value.2"] = "联盟"
L["options.race-tracker.background-type.value.3"] = "部落"
L["options.race-tracker.background-type.value.4"] = "Evergreen"
L["options.race-tracker.background-type.value.5"] = "巨龙时代"
L["options.race-tracker.background-type.value.6"] = "地心之战"
L["options.race-tracker.background-type.value.7"] = "军团再临"
L["options.race-tracker.background-type.value.8"] = "恩佐斯"
L["options.race-tracker.background-type.value.9"] = "至暗之夜"
L["options.race-tracker.horizontal-shift.name"] = "水平偏移"
L["options.race-tracker.horizontal-shift.tooltip"] = "设置竞速追踪器相对于屏幕中心的水平位置。"
L["options.race-tracker.vertical-shift.name"] = "垂直偏移"
L["options.race-tracker.vertical-shift.tooltip"] = "设置竞速追踪器相对于屏幕中心的垂直位置。"
L["options.race-tracker.result-display.name"] = "显示竞速结果"
L["options.race-tracker.result-display.tooltip"] = "竞速结束后继续显示追踪器，以展示最终结果。"
L["options.race-tracker.fadeout-delay.name"] = "淡出延迟"
L["options.race-tracker.fadeout-delay.tooltip"] = "设置竞速结束后，追踪器消失前的等待时间。"
L["options.race-tracker.hide-area-names.name"] = "隐藏区域名称"
L["options.race-tracker.hide-area-names.tooltip"] = "竞速期间隐藏区域名称。"

L["options.speedometer"] = "速度表"
L["options.speedometer.visibility.name"] = "显示速度表"
L["options.speedometer.visibility.tooltip"] = "设置使用驭空术时显示速度的时机。\n\n|cnHIGHLIGHT_FONT_COLOR:不显示：|r 始终隐藏速度表。\n\n|cnHIGHLIGHT_FONT_COLOR:竞速：|r 从起跑倒计时结束到竞速结束期间显示速度。\n\n|cnHIGHLIGHT_FONT_COLOR:驭空术：|r 仅在竞速之外飞行时显示速度。\n\n|cnHIGHLIGHT_FONT_COLOR:竞速与驭空术：|r 在竞速中和竞速之外飞行时均显示速度。"
L["options.speedometer.visibility.value.off"] = "不显示"
L["options.speedometer.visibility.value.race"] = "竞速"
L["options.speedometer.visibility.value.flight"] = "驭空术"
L["options.speedometer.visibility.value.both"] = "竞速与驭空术"
L["options.speedometer.show-value.name"] = "显示数值"
L["options.speedometer.show-value.tooltip"] = "在速度条中央以 0 到 100 的数值显示速度。"
L["options.speedometer.horizontal-shift.name"] = "水平偏移"
L["options.speedometer.horizontal-shift.tooltip"] = "设置速度表相对于屏幕中心的水平位置。"
L["options.speedometer.vertical-shift.name"] = "垂直偏移"
L["options.speedometer.vertical-shift.tooltip"] = "设置速度表相对于屏幕中心的垂直位置。"

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:左键点击|r打开全部竞速概览。\n|cnLINK_FONT_COLOR:右键点击|r打开选项。"

L["race.seconds-short"] = "秒"
L["race.decimal-separator"] = "."

-- Race Tracker

L["race.time"] = "时间：%.1f 秒"
L["race.gold-time"] = "|T616373:0|t 金牌时间：%s 秒"
L["race.silver-time"] = "|T616375:0|t 银牌时间：%s 秒"
L["race.bronze-time"] = "|T616372:0|t 铜牌时间"
L["race.no-time"] = "无可用奖牌时间"


L["race.personal-best-time"] = "个人最佳时间：%s 秒"
L["race.personal-best-time-no-race"] = "尚未完成任何竞速"
L["race.personal-best-time-not-available"] = "个人最佳时间不可用"
L["race.personal-best-time-failed"] = "已超过个人最佳时间"

-- Race Time Overview

L["race.title.all-overview"] = "艾泽拉斯"

L["race.tab.race"] = "当前竞速"
L["race.tab.zone"] = "区域"

L["race.button.close"] = "关闭"
L["race.button.all-overview"] = "所有竞速"

L["race.menu.more"] = "更多"
L["race.menu.show-separators"] = "显示分隔线"
L["race.expand-all"] = "全部展开"
L["race.collapse-all"] = "全部折叠"

L["race.filter.all"] = "显示全部"
L["race.filter.no-gold"] = "未达到金牌时间"
L["race.filter.no-time"] = "无竞速记录"

L["race.name-unavailable"] = "竞速 %s"
L["race.zone-unavailable"] = "区域 %s"
L["race.other-regions"] = "其他区域"

L["race.column.race-mode"] = "竞速 / 模式"
L["race.column.best-time"] = "最佳时间"
L["race.column.gold"] = "金牌"
L["race.column.silver"] = "银牌"

L["race.type-normal"] = "普通"
L["race.type-advanced"] = "高级"
L["race.type-reverse"] = "反向"
L["race.type-challenge"] = "挑战"
L["race.type-challenge-reverse"] = "反向挑战"
L["race.type-storm-gryphon"] = "风暴狮鹫"
