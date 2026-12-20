------------------------------------------------
section "tome-possessors/data/achievements/possessors.lua"

t("Bill Kill!", "比尔反杀！", "achievement name")
t("Kill your own Doomed Shade in the body of Bill.", "附身于比尔时，杀死你自己的末日使者之影。", "_t")
t("Unneshasshhary Kryl'ty", "相爱相杀", "achievement name")
t("Kill Kryl'Feijan with the body of Shasshhiy'Kaish, or vice-versa.", "使用卡洛·斐济的身体杀死莎西·凯希，或者使用莎西·凯希的身体杀死卡洛·斐济。", "_t")
t("Unneshasshhary Kryl'ty (Redux)", "相爱相杀（重复）", "achievement name")
t("Kill High Paladin Aeryn with the body of Sun Paladin John.", "使用太阳骑士约翰的身体杀死高阶太阳骑士艾琳。", "_t")

------------------------------------------------
section "tome-possessors/data/birth/psionic.lua"

t("Possessor", "支配者", "birth descriptor name")
t("#CRIMSON#BEWARE: This class is very #{italic}#strange#{normal}# and may be confusing to play for beginners.#LAST#", "#CRIMSON#注意：该职业机制相当#{italic}#独特#{normal}#，可能不适合新手上手。#LAST#", "_t")
t("Possessors are a rare breed of psionics. Some call them body snatchers. Some call them nightmarish.", "支配者是一类极其稀有的灵能者。有人称他们为夺躯者，也有人视他们为噩梦。", "_t")
t("They are adept at stealing their foes corpses for their own use. Discarding their own bodies for a while to use other's.", "他们擅长窃取敌人的尸体为己所用，能够暂时舍弃本体，转而驾驭其他躯体。", "_t")
t("Their most important stats are: Willpower and Cunning", "他们最重要的属性是：意志和灵巧。", "_t")
t("#GOLD#Stat modifiers:", "#GOLD#属性修正：", "_t")
t("#LIGHT_BLUE# * +2 Strength, +2 Dexterity, +0 Constitution", "#LIGHT_BLUE# * +2 力量，+2 敏捷，+0 体质", "_t")
t("#LIGHT_BLUE# * +0 Magic, +3 Willpower, +2 Cunning", "#LIGHT_BLUE# * +0 魔法，+3 意志，+2 灵巧", "_t")
t("#GOLD#Life per level:#LIGHT_BLUE# -4", "#GOLD#每等级生命加值：#LIGHT_BLUE# -4", "_t")

------------------------------------------------
section "tome-possessors/data/talents/psionic/battle-psionics.lua"

t("You are disarmed.", "你被缴械了。", "logPlayer")
t("You require a mainhand weapon and an offhand mindstar to use this talent.", "你需要装备主手武器和副手灵晶才能使用此技能。", "logPlayer")
t("Psionic Disruption", "灵能瓦解", "talent name")
t([[You imbue your offhand mindstar with wild psionic forces.
		While active you gain %d%% more of your mindstar's mindpower and mind critical chance.
		Each time you make a melee attack you also add a stack of Psionic Disruption to your target.
		Each stack lasts for %d turns and deals %0.2f mind damage over the duration (max %d stacks).
		If you do not have a one handed weapon and a mindstar equiped, but have them in your off set, you instantly automatically switch. The wild psionic powers are incompatible with the focused nature of psiblades.]], [[将狂暴的灵能灌注至副手灵晶。
		生效期间，副手灵晶提供的精神强度和精神暴击几率提高 %d%%。
		每次近战攻击命中并造成伤害时，给目标叠加 1 层灵能瓦解（每回合最多触发一次）。
		每层持续 %d 回合，期间共造成 %0.2f 点精神伤害（最多叠加 %d 层）。
		若你未装备单手武器和灵晶，但备用武器组中配有二者，将立刻自动切换。此技能与心灵利刃不兼容。]], "tformat")
t("Shockstar", "震撼之星", "talent name")
t([[You make a first attack with your mainhand for %d%% weapon damage.
		If the attack hits the target is distracted and you use that to violently slam your mindstar into it, dealing %d%% damage.
		The shock is so powerful the target is stunned for %d turns and all creatures around in radius %d are dazed for the same time.
		The stun and daze duration is dependant on the number of psionic disruption charges on the target, the given number is for 4 charges.
		If you do not have a one handed weapon and a mindstar equiped, but have them in your off set, you instantly automatically switch. The wild psionic powers are incompatible with the focused nature of psiblades.]], [[先以主手武器攻击，造成 %d%% 武器伤害。
		若命中，趁目标分神之际猛烈挥砸灵晶，再造成 %d%% 伤害。
		猛烈的冲击会使目标震慑 %d 回合，并使周围半径 %d 格内的所有生物眩晕同样回合数。
		震慑与眩晕的持续时间取决于目标身上的灵能瓦解层数（当前显示的数值按 4 层计算）。
		若你未装备单手武器和灵晶，但备用武器组中配有二者，将立刻自动切换。此技能与心灵利刃不兼容。]], "tformat")
t("Dazzling Lights", "炫目之光", "talent name")
t([[Raising your mindstar in the air you channel a bright flash of light through it. Any creatures in radius %d is blinded for %d turns.
		If any foe in melee range is blinded by the effect you quickly use that to your advantage by striking them with a blow of your main hand weapon doing %d%% damage.
		If you do not have a one handed weapon and a mindstar equiped, but have them in your off set, you instantly automatically switch. The wild psionic powers are incompatible with the focused nature of psiblades.]], [[高举灵晶释放耀眼闪光，致盲半径 %d 格内的所有生物，持续 %d 回合。
		近战范围内的敌人若因此致盲，你会趁势以主手武器追击，造成 %d%% 伤害。
		若你未装备单手武器和灵晶，但备用武器组中配有二者，将立刻自动切换。此技能与心灵利刃不兼容。]], "tformat")
t("Psionic Block", "灵能格挡", "talent name")
t([[You concentrate to create a psionic block field all around you for 5 turns.
		While the effect holds all damage against you have a %d%% chance to be fully ignored.
		When damage is cancelled you instinctively make a retaliation mind strike against the source, dealing %0.2f mind damage. (The retaliation may only happen 2 times per turn.)
		]], [[凝神在周身形成持续 5 回合的灵能格挡力场。
		生效期间，你受到的所有伤害都有 %d%% 几率被完全无视。
		每次成功无视伤害时，你会本能地向伤害来源反击，造成 %0.2f 点精神伤害（每回合最多触发 2 次）。
		]], "tformat")

------------------------------------------------
section "tome-possessors/data/talents/psionic/body-snatcher.lua"

t("Bodies Reserve", "躯体储备", "talent name")
t([[Your mind is so powerful it can bend reality, providing you with an extra-natural #{italic}#storage#{normal}# for bodies you snatch.
		You can store up to %d bodies.]], [[你强大的心智足以扭曲现实，为你开辟一处超自然的#{italic}#空间#{normal}#来存放夺来的躯体。
		最多可存放 %d 具躯体。]], "tformat")
t("Psionic Minion", "灵能仆从", "talent name")
t("Not enough space to invoke your minion!", "没有足够空间召唤仆从！", "logPlayer")
t("%s (Psionic Minion)", "%s（灵能仆从）", "tformat")
t([[You imbue a part of your own mind into a body without actually taking its form.
		The body will work as your minion for %d turns.
		Psionic minions can not heal in any way.
		When the effect ends the body is permanently lost.]], [[将你的一缕意识注入备用躯体，无需亲自附身。
		该躯体会化作你的仆从作战 %d 回合。
		灵能仆从无法通过任何方式治疗。
		效果结束时，这具躯体将永久消失。]], "tformat")
t("Psionic Duplication", "灵能复制", "talent name")
t([[When you store a body you also store %d more identical copies of it that you can use later.
		When you store a rare/unique/boss or higher rank creature you only get a third of the uses (but never less than one).]], [[每存放一具躯体，即可获得共 %d 具相同的躯体以备后用。
		稀有、史诗、Boss 或更高阶级的生物，可用数量减至正常数量的三分之一（向上取整）。]], "tformat")
t("Cannibalize", "吞噬", "talent name")
t("You require need to assume a form first.", "你需要先附身于一具躯体。", "logPlayer")
t("Rank of body too low.", "这具躯体的阶级太低。", "logPlayer")
t([[When you assume a form you may cannibalize a body in your reserve to replenish your current body.
		You can only use bodies that are of same or higher rank for the effect to work and each time you heal a body the effect will be reduced by 33%% for that body.
		Your current body will heal for %d%% of the max life of the cannibalized one and you will also regenerate 50%% of this value as psi.
		The healing effect is more psionic in nature than a real heal. As such may things that prevent healing will not prevent cannibalize from working.
		Cannibalize is the only possible way to heal a body.
		]], [[附身期间，你可以吞噬储备库中的一具躯体来修复当前躯体。
		只能吞噬同阶级或更高阶级的躯体；同一具躯体每被吞噬治疗一次，后续治疗效果就会衰减 34%%。
		当前躯体将恢复被吞噬躯体最大生命值 %d%% 的生命，同时回复相当于该数值 50%% 的灵能。
		该效果本质上更偏向灵能修复而非普通治疗，因此大多数禁疗效果都无法阻止吞噬生效。吞噬是治疗附身躯体的唯一途径。
		]], "tformat")

------------------------------------------------
section "tome-possessors/data/talents/psionic/deep-horror.lua"

t("Mind Steal", "精神窃取", "talent name")
t("%s resists the mind steal!", "%s抵抗了精神窃取！", "logSeen")
t("%s has no stealable talents.", "%s没有可以窃取的技能。", "logPlayer")
t("Mind Steal", "精神窃取", "_t")
t("Choose a talent to steal:", "选择要窃取的技能：", "_t")
t([[Your mere presence is a blight in your foes minds. Using this link you are able to reach out and steal a talent from a target.
		For %d turns you will be able to use a random active (not passive, not sustained) talent from your target, and they will loose it.
		You may not steal a talent which you already know.
		The stolen talent will not use any resources to activate.
		At level 5 you are able to choose which talent to steal.
		The talent stolen will be limited to at most level %d.]], [[你的存在本身便如梦魇般侵蚀敌人心智。借由此链接，你可以窥探并窃取目标的一项技能。
		持续 %d 回合，你将获得目标的一项随机主动技能（不含被动与持续技能），目标则暂时失去该技能。
		你无法窃取自己已经学会的技能。
		窃取来的技能施放时不消耗任何资源。
		技能达到 5 级时，可自行选择要窃取的技能。
		窃取技能的等级上限为 %d 级。]], "tformat")
t("Spectral Dash", "幽灵冲锋", "talent name")
t([[For a brief moment your whole body becomes etheral and you dash into a nearby creature and all those in straight line behind it (in range %d).
		You reappear on the other side, with %d more psi and having dealt %0.2f mind damage to your targets.
		]], [[你的身躯在刹那间化作虚影，贯穿附近一名生物及其身后直线上的所有目标（范围 %d 格）。
		你在另一侧现身，恢复 %d 点灵能，并对沿途目标造成 %0.2f 点精神伤害。
		]], "tformat")
t("Writhing Psionic Mass", "灵能畸体", "talent name")
t([[Your physical form is but a mere extension of your mind, you can bend it at will for %d turns.
		While under the effect you gain %d%% all resistances and have %d%% chance to ignore all critical hits.
		On activation you also remove up to %d physical or mental effects.
		]], [[肉身不过是你心智的延伸，你可以随心扭曲自身形态，持续 %d 回合。
		生效期间，你的全部抗性提高 %d%%， 受到的直接暴击额外伤害降低 %d%%。
		激活时，最多可移除 %d 个物理负面效果。
		]], "tformat")
t("Ominous Form", "不祥躯体", "talent name")
t("You are already assuming a form.", "你已经附身于一具躯体。", "logPlayer")
t("%s resists your attack!", "%s抵抗了你的攻击！", "logPlayer")
t([[Your psionic powers have no limits. You are now able to assault a target and clone its body without killing it.
		The form is only temporary, lasting %d turns and subject to the same restrictions as your normal powers.
		While using a stolen form your health is bound to your target. (Your life%% will always be identical to your target's life%%)
		]], [[你的灵能深不可测，如今无需杀死目标即可直接克隆并附身其躯体。
		该形态持续 %d 回合，各项限制与普通附身相同。
		使用窃取形态期间，你的剩余生命值百分比会随目标同步变化。
		]], "tformat")

------------------------------------------------
section "tome-possessors/data/talents/psionic/possession.lua"

t("Possession Talent %d", "支配技能 %d", "tformat")
t("You must assume a form to use that form's talents.", "必须先附身才能使用该躯体的技能。", "logPlayer")
t([[When you assume a form, this talent will be replaced with one of the body's talents.
			The only use for this talent is to pre-organize your hotkeys bar.]], [[附身时，此技能栏位会替换为所附身躯体的某项技能。
			该占位技能仅用于提前排列快捷键栏。]], "tformat")
t("none", "没有", "_t")
t("\
%s%s%d)%s#LAST# (#LIGHT_BLUE#lv %d#LAST#, #LIGHT_RED#HP:%d/%d#LAST#)", "\
%s%s%d)%s#LAST#（#LIGHT_BLUE#等级 %d#LAST#，#LIGHT_RED#生命值： %d/ %d#LAST#）", "tformat")
t("Destroy Body", "摧毁身体", "talent name")
t("You have no stored bodies to delete.", "储备库中没有可摧毁的躯体。", "logPlayer")
t([[Discard a body from your psionic reserve.
		Bodies possessed:
		%s]], [[丢弃灵能储备库中的一具躯体。
		已拥有的躯体：
		%s]], "tformat")
t("Assume Form", "附身", "talent name")
t("You have no stored bodies to use.", "储备库中没有可用于附身的躯体。", "logPlayer")
t("#CRIMSON#A strange feeling comes over you as two words imprint themselves on your mind: '#{italic}#Not yet.#{normal}#'", "#CRIMSON#一种异样的感觉骤然袭来，四个字烙印在你脑海之中：“#{italic}#时候未到。#{normal}#”", "logPlayer")
t([[You call upon one of your reserve bodies, assuming its form.
		A body used this way may not be healed in any way.
		You can choose to exit the body at any moment by using this talent again, returning it to your reserve as it is.
		When you reach 0 life you are forced out of it and the shock deals %d%% of the maximum life of your normal body to you while reducing your movement speed by 50%% and your damage by 60%% for 6 turns.
		The cooldown only starts when you resume your normal form.
		While in another body all experience you gain still goes to you but will not be applied until you revert back.
		While in another body your currently equiped objects are #{italic}#merged#{normal}# in you, you can not take them of or wear new ones.
		Bodies possessed:
		%s]], [[附身于你储备的一具躯体。
		附身期间，该躯体无法接受常规治疗。
		你可以随时再次使用此技能退出附身，该躯体会按当前状态放回储备库。
		若生命值降至 0，你会被迫脱离躯体；脱离的冲击会令你损失 %d%% 本体最大生命值，并使移动速度降低 50%%、造成的伤害降低 50%%，持续 6 回合。
		此技能仅在你恢复原状后开始冷却。
		附身期间获得的经验值会暂存，待回归本体后统一结算。
		附身期间，你当前的装备会#{italic}#融合#{normal}#进体内，无法脱下或穿戴新装备。
		已拥有的躯体：
		%s]], "tformat")
t("Possess", "夺躯", "talent name")
t("You do not have enough room in your bodies storage.", "你的躯体储备空间不足。", "logPlayer")
t("This creature is immune to possession.", "该生物免疫夺躯。", "logPlayer")
t("You may not possess a creature which you summoned.", "你无法对自己召唤的生物使用夺躯。", "logPlayer")
t("You may not possess a creature which has an expiration time or a master.", "你无法对有时限或有主人的生物使用夺躯。", "logPlayer")
t("You may not possess a creature of this rank (%s%s#LAST#).", "你无法对该阶级的生物使用夺躯（%s%s#LAST#）。", "logPlayer")
t("Possess", "夺躯", "_t")
t("Permanently learn to possess creatures of type #LIGHT_BLUE#%s#LAST# (you may only do that a few times, based on talent level) ?", "是否永久学会对#LIGHT_BLUE#%s#LAST#类生物使用夺躯（学习次数有限，取决于技能等级）？", "tformat")
t("No", "否", "_t")
t("Yes", "是", "_t")
t("You may not possess this kind of creature.", "你无法对这类生物使用夺躯。", "logPlayer")
t("You have no more room available to store a new body.", "储备空间已满，无法存放新躯体。", "logPlayer")
t("Your target is dead!", "目标已经死亡！", "logPlayer")
t([[You cast a psionic web at a target that lasts for %d turns. Each turn it deals %0.2f mind damage.
		If the target dies with the web in place you will capture its body and store it in a hidden psionic reserve.
		At any further time you can use the Assume Form talent to temporarily shed your own body and assume your new form, strengths and weaknesses both.
		You may only use this power if you have room for a new body in your storage.

		You may only steal the body of creatures of the following rank %s%s#LAST# or lower.
		At level 3 up to rank %s%s#LAST#.
		At level 5 up to rank %s%s#LAST#.
		At level 7 up to rank %s%s#LAST#.

		You may only steal the body of creatures of the following types: #LIGHT_BLUE#%s#LAST#
		When you try to possess a creature of a different type you may learn this type permanently, you can do that %d more times.]], [[向目标投射持续 %d 回合的灵能网，每回合造成 %0.2f 点精神伤害。
		若目标在灵能网存续期间死亡，你将捕获其躯体并存入隐藏的灵能储备库。
		之后可随时使用“附身”技能暂时舍弃本体，化作新躯体，并继承其优势与弱点。
		只有储备空间尚有空位时才能使用此技能。

		初始仅能窃取阶级不高于 %s%s#LAST# 的生物躯体。
		3 级时最高可窃取：%s%s#LAST#。
		5 级时最高可窃取：%s%s#LAST#。
		7 级时最高可窃取：%s%s#LAST#。

		目前仅能窃取以下类型的生物躯体：#LIGHT_BLUE#%s#LAST#
		尝试对其他类型的生物使用夺躯时，可选择永久学会该类型，你还可以学习 %d 次。]], "tformat")
t("Self Persistence", "自我坚持", "talent name")
t("When you assume the form of an other body you can still keep %d%% of the values (defences, crits, powers, save, ...) of your own body.", "附身于其他躯体时，仍可保留本体 %d%% 的属性（闪避、暴击、强度、豁免……）。", "tformat")
t("Improved Form", "身体改进", "talent name")
t([[When you assume the form of another body you gain %d%% of the values (defences, crits, powers, save, ...) of the body.
		In addition talents gained from bodies are limited to level %0.1f.]], [[附身于其他躯体时，可获得该躯体 %d%% 的属性（闪避、暴击、强度、豁免……）。
		此外，来自附身躯体的技能等级上限为 %0.1f 级。]], "tformat")
t("Full Control", "完全控制", "talent name")
t([[When you assume the form of an other body you gain more control over the body:
		- at level 1 you gain one more talent slot
		- at level 2 you gain one more talent slot
		- at level 3 you gain resistances and flat resistances
		- at level 4 you gain one more talent slot
		- at level 5 you gain all speeds (only if they are superior to yours)
		- at level 6+ you gain one more talent slot
		]], [[附身期间，可更自如地掌控躯体：
		- 1 级：额外获得 1 个技能位
		- 2 级：额外获得 1 个技能位
		- 3 级：获得该躯体的抗性与固定减伤
		- 4 级：额外获得 1 个技能位
		- 5 级：获得该躯体的各类速度（仅在高于自身时生效）
		- 6 级及以上：额外获得 1 个技能位
		]], "tformat")

------------------------------------------------
section "tome-possessors/data/talents/psionic/psionic-menace.lua"

t("You are disarmed.", "你被缴械了。", "logPlayer")
t("You require two mindstars to use this talent.", "你需要双持灵晶才能使用此技能。", "logPlayer")
t("Mind Whip", "心灵鞭打", "talent name")
t([[You lash out your psionic fury at a distant creature, doing %0.2f mind damage.
		The whip can cleave to one nearby foe.
		If you do not have two mindstars equiped, but have them in your off set, you instantly automatically switch. The wild psionic powers are incompatible with the focused nature of psiblades.]], [[向远处的敌人甩出灵能之鞭，造成 %0.2f 点精神伤害。
		此击还会波及目标身旁的另一名敌人。
		若你未双持灵晶，但备用武器组中双持了灵晶，将立刻自动切换。此技能与心灵利刃不兼容。]], "tformat")
t("Psychic Wipe", "精神抹除", "talent name")
t([[You project ethereal fingers inside the target's brain.
		Over %d turns it will take %0.2f total mind damage and have its mental save reduced by %d.
		This powerful effect uses 130%% of your Mindpower to try to overcome your target's initial mental save.
		If you do not have two mindstars equiped, but have them in your off set, you instantly automatically switch. The wild psionic powers are incompatible with the focused nature of psiblades.]], [[你将无形的手指探入目标脑海。
		在 %d 回合内共造成 %0.2f 点精神伤害，并使其精神豁免降低 %d 点。
		此技能的初始精神豁免判定采用你 130%% 的精神强度。
		若你未双持灵晶，但备用武器组中双持了灵晶，将立刻自动切换。此技能与心灵利刃不兼容。]], "tformat")
t("Ghastly Wail", "恐怖嚎叫", "talent name")
t([[You let your mental forces go unchecked for an instant. All foes in a radius %d are knocked 3 grids away from you.
		Creatures that fail a mental save are also dazed for %d turns and take %0.2f mind damage.
		If you do not have two mindstars equiped, but have them in your off set, you instantly automatically switch. The wild psionic powers are incompatible with the focused nature of psiblades.]], [[刹那间肆意释放精神之力，将半径 %d 格内的所有敌人击退 3 格。
		未通过精神豁免的敌人还会眩晕 %d 回合。所有受影响的敌人均受到 %0.2f 点精神伤害。
		若你未双持灵晶，但备用武器组中双持了灵晶，将立刻自动切换。此技能与心灵利刃不兼容。]], "tformat")
t("Finger of Death", "死亡一指", "talent name")
t("#PURPLE##Source# shatters #Target#'s mind, utterly destroying it.", "#PURPLE##Source#粉碎了#Target#的精神，完全摧毁了它。", "logCombat")
t("#PURPLE##Source# shatters #Target#'s mind, utterly destroying it but has no room to store the body.", "#PURPLE##Source#粉碎了#Target#的精神，完全摧毁了它，但储备空间已满，无法存放其躯体。", "logCombat")
t("#CRIMSON#Target is not affected by ghastly wail!", "#CRIMSON#目标未受到恐怖嚎叫影响！", "logPlayer")
t([[You point your ghastly finger at a foe affected by Ghastly Wail and send a psionic impulse to tell it to simply die.
		The target will take %d%% of the life it already lost as mind damage.
		On targets of rank boss or higher the damage is limited to %d.
		If the target dies from the Finger and is of a type you can already absorb it is directly absorbed into your bodies reserve.
		If you do not have two mindstars equiped, but have them in your off set, you instantly automatically switch. The wild psionic powers are incompatible with the focused nature of psiblades.]], [[以骇人的一指指向受恐怖嚎叫影响的敌人，射出令其当场毙命的灵能脉冲。
		目标将受到相当于其已损失生命值 %d%% 的精神伤害。
		对精英或更高阶级的目标，伤害上限为 %d 点。
		若目标死于死亡一指，且符合你的夺躯条件，则会直接将其躯体收入储备库。
		若你未双持灵晶，但备用武器组中双持了灵晶，将立刻自动切换。此技能与心灵利刃不兼容。]], "tformat")

------------------------------------------------
section "tome-possessors/data/talents/psionic/psionic.lua"

t("psionic", "灵能", "talent category")
t("possession", "支配", "talent type")
t("Learn to possess the bodies of your foes!", "学会夺取敌人的躯体！", "_t")
t("body snatcher", "躯体夺取", "talent type")
t("Manipulate your dead foes bodies for power and success!", "操纵敌人的尸体，获取力量与胜利！", "_t")
t("psionic menace", "灵能威吓", "talent type")
t("Laught terrible mind attacks to wear down your foes from afar with your double mindstars!", "使用双持灵晶发动可怕的精神攻击，从远处削弱敌人！", "_t")
t("psychic blows", "灵能打击", "talent type")
t("Wield a two handed weapon to channel your psionics into your foes' faces!", "用灵能操控双手武器攻击对手！", "_t")
t("battle psionics", "灵能战斗", "talent type")
t("Dual wield a one handed weapon and a mindstar to assail your enemies's minds and bodies!", "使用单手武器和灵晶攻击敌人的身体和精神！", "_t")
t("deep horror", "深邃恐惧", "talent type")
t("Through your psionic powers you become a nightmare for your foes.", "凭借灵能之力，你成为了敌人的梦魇！", "_t")
t("ravenous mind", "极度饥渴", "talent type")
t("Your mind hungers for pain and suffering! Feed it!", "你的精神渴望痛苦！满足它吧！", "_t")

------------------------------------------------
section "tome-possessors/data/talents/psionic/psychic-blows.lua"

t("You are disarmed.", "你被缴械了。", "logPlayer")
t("You require a two handed weapon to use this talent.", "你需要装备一把双手武器来施展这个技能。", "logPlayer")
t("Psychic Crush", "精神粉碎", "talent name")
t("%s's Psychic Image", "%s的精神影像", "tformat")
t("A temporary psionic imprint.", "一个临时的心灵印记。", "_t")
t("#ROYAL_BLUE#%s's psychic imprint appears!", "#ROYAL_BLUE#%s的心灵印记浮现了！", "logSeen")
t("%s resists the psychic blow!", "%s抵抗了精神打击！", "logSeen")
t([[Using both your mind and your arms you propel your two handed weapon to deal a huge strike doing %d%% weapon mind damage.
		If the blow connects and the target fails a mental save there is %d%% chance that the blow was so powerful it ripped a psychic imprint off the target.
		It will appear nearby and serve you for %d turns.
		If you do not have a two handed weapon equiped, but have it in your off set, you instantly automatically switch.]], [[以念力与臂力合力挥动双手武器重击目标，造成 %d%% 武器伤害（精神属性）。
		若命中且目标未通过精神豁免，有 %d%% 几率因冲击过猛而从目标身上撕扯出一道心灵印记。
		该印记会出现在附近，为你作战 %d 回合。
		若你未装备双手武器，但备用武器组中有双手武器，将立刻自动切换。]], "tformat")
t("Force Shield", "力场盾", "talent name")
t([[You create a psionic shield from your weapon that prevents you from ever taking blows that deal more than %d%% of your maximum life and gives you %d%% evasion.
		In addition, each time you take a melee hit the attacker automatically takes revenge strike that deals %d%% weapon damage as mind damage. (This effect can only happen once per turn)
		If you do not have a two handed weapon equiped, but have it in your off set, you instantly automatically switch.]], [[借由武器凝成灵能力场盾，使单次受到的伤害不超过最大生命值的 %d%%， 并获得 %d%% 躲闪率。
		此外，每次受到近战命中时，攻击者会自动遭到反击，承受 %d%% 武器伤害（精神属性）（每回合最多触发一次）。
		若你未装备双手武器，但备用武器组中有双手武器，将立刻自动切换。]], "tformat")
t("Unleashed Mind", "心灵释放", "talent name")
t([[You concentrate your powerful psionic powers on your weapon and briefly unleash your fury.
		All foes in radius %d will take a melee attack dealing %d%% weapon damage as mind damage.
		Any psionic clones in the radius will have its remaining time extended by %d turns.
		If you do not have a two handed weapon equiped, but have it in your off set, you instantly automatically switch.]], [[将强大的灵能凝聚于武器之上，刹那间尽数宣泄怒火。
		半径 %d 格内的所有敌人会受到一次近战攻击，造成 %d%% 武器伤害（精神属性）。
		范围内的所有灵能克隆体，剩余持续时间延长 %d 回合。
		若你未装备双手武器，但备用武器组中有双手武器，将立刻自动切换。]], "tformat")
t("Seismic Mind", "心灵地震", "talent name")
t([[You shatter your weapon in the ground, projecting a psionic shockwave in a cone of radius %d.
		Any foes in the area will take %d%% weapon damage as mind damage.
		Any psionic clones hit will instantly shatter, exploding for %0.2f physical damage in radius 1.
		If you do not have a two handed weapon equiped, but have it in your off set, you instantly automatically switch.]], [[你将武器猛砸向地面，向前方半径 %d 格的锥形范围释放一道心灵冲击波。
		范围内的所有敌人受到 %d%% 武器伤害（精神属性）。
		被击中的灵能克隆体会立即破碎，在半径 1 格范围内爆炸，造成 %0.2f 物理伤害。
		若你未装备双手武器，但备用武器组中有双手武器，将立刻自动切换。]], "tformat")

------------------------------------------------
section "tome-possessors/data/talents/psionic/ravenous-mind.lua"

t("Sadist", "虐待狂", "talent name")
t([[You feed on the pain of all foes in sight. For each one of them with life under 80%% you gain a stack of Sadist effect that increases your raw mindpower by %d.
		]], [[你以视野内所有敌人的痛苦为食。视野内每有一名生命值不高于 80%% 的敌人，便获得 1 层“虐待狂”效果（最多 5 层），每层使你的基础精神强度提高 %d 点。
		]], "tformat")
t("Channel Pain", "痛苦连接", "talent name")
t("#ORANGE#%s channels pain to %s!", "#ORANGE#%s将痛苦传导给%s！", "logSeen")
t("#ORANGE#%s channels pain!", "#ORANGE#%s连接痛苦！", "logSeen")
t([[As long as you have at least a stack of Sadist whenever you take damage you use %d psi to harness your stacks of Sadist to divide the damage by your stacks + 1.
		Each time this happens a random foe in sight with 80%% or less life left will take a backlash of %d%% of the absorbed damage as mind damage.
		This effect can only happen once per turn and only triggers for hits over 10%% of your max life.]], [[至少拥有 1 层“虐待狂”时，每当你受到伤害，会消耗 %d 点灵能，借助虐待狂层数将伤害除以（层数 + 1）。
		每次触发时，视野内一名生命值不高于 80%% 的随机敌人会遭到反噬，受到相当于本次减伤后剩余伤害 %d%% 的精神伤害。
		此效果每回合最多触发一次，且仅在单次伤害达到最大生命值的 10%% 时触发。]], "tformat")
t("Radiate Agony", "痛苦辐射", "talent name")
t("You need a Sadist stack to use this talent.", "需要至少 1 层“虐待狂”效果才能使用此技能。", "logPlayer")
t([[As long as you have at least a stack of Sadist you can radiate agony to all those you see in radius %d with 80%% or lower life left.
		For 5 turns their mind will be so focused on their own pain that they will deal %d%% less damage to you.]], [[至少拥有 1 层“虐待狂”时，向半径 %d 格内所有生命值不高于 80%% 的可见敌人散播痛苦。
		持续 5 回合，敌人会被自身剧痛牵制，造成的所有伤害降低 %d%%。]], "tformat")
t("Torture Mind", "精神拷打", "talent name")
t([[As long as you have at least a stack of Sadist you can mentally lash out at a target, sending horrible images to its mind.
		The target will reel from the effect for %d turns, rendering %d random talents unusable for the duration.]], [[至少拥有 1 层“虐待狂”时，向目标发动精神鞭挞，将骇人的幻象强行灌入其脑海。
		持续 %d 回合，随机封锁目标至多（ %d - 1 ）项主动技能。]], "tformat")

------------------------------------------------
section "tome-possessors/data/timed_effects.lua"

t("psionic", "灵能", "effect subtype")
t("possession", "支配", "effect subtype")
t("Ominous Form", "不祥躯体", "_t")
t("You stole your current form and share damage and healing with it.", "你偷取了当前躯体，并和它共享伤害与治疗。", "_t")
t("Assume Form", "附身", "_t")
t("You use the body of one of your fallen victims. You can not heal in this form.", "你正驾驭一具死去猎物的躯体。此形态下无法接受常规治疗。", "_t")
t("#CRIMSON#While you assume a form you may not levelup. All exp gains are delayed and will be granted when you reintegrate your own body.", "#CRIMSON#附身期间无法升级。所有经验值都会暂存，待回归本体时统一结算。", "_t")
t("#CRIMSON#Your body died! You quickly return to your normal one but the shock is terrible!", "#CRIMSON#附身的躯体已毁！你仓促退回本体，但剧烈的冲击席卷全身！", "say")
t("was killed by possession aftershock", "死于支配余震", "_t")
t("Kryl-Feijan", "卡洛·斐济", "_t")
t("Your possessed body's eyelids briefly flutter, and a tear rolls down its cheek. You didn't tell it to do that.", "你控制的身躯眼睑微微颤动，眼泪顺着脸颊滚落。你没有让它这么做。", "_t")
t("Shasshhiy'Kaish", "莎西·凯希", "_t")
t("The flames surrounding Shasshhiy'Kaish slowly die as she falls to her knees.  \"Fiend...  and I thought #{italic}#I#{normal}# could cause suffering.  It's the one thing Eyalites always did best,\" she spits.  \"I heard what had happened to him, and my followers have given more than enough of their life to restore me after this.  All you've accomplished here - [cough] - is giving us a worthwhile new goal...  and target.  All will be repaid tenfold, Eyalite.\"  Her coughing grows weaker, until she abruptly bursts into flame; her ashes scatter into the wind.", "莎西·凯希跪倒在地，周身火焰缓缓熄灭。“恶徒……我原以为#{italic}#我#{normal}#已是折磨之道的大师，看来你们埃亚尔人才更胜一筹。”她啐了一口，“他的遭遇我已听说，而我的信徒们献出了远超所需的生命，足以让我在这一劫后重塑身躯。你在此所做的一切——【咳嗽】——不过是给了我们一个新的目标……和一个复仇的对象。你们施加的一切都将十倍奉还，埃亚尔人。”她的咳嗽声渐渐微弱，随即骤然化作一团烈焰，骨灰随风散去。", "_t")
t("High Sun Paladin Aeryn", "高阶太阳骑士艾琳", "_t")
t("Aeryn's bewildered and terrified cries grow quiet, but...  your ears don't ring or hurt as screams of horror and rage surround you, louder than should be deafening.  When they shift to accusations, an unfamiliar guilt dominates your thoughts; you are forced to abandon your body before it can compel you to punish yourself.", "艾琳困惑而惊恐的哭喊渐渐低了下去，但……恐惧与愤怒的尖叫声将你包围，明明足以震耳欲聋，双耳却既不嗡鸣也不疼痛。当这些尖叫化作一声声控诉，陌生的罪恶感瞬间吞没了你的思绪；在它逼你惩罚自己之前，你被迫弃离了这具躯体。", "_t")
t("stun", "震慑", "effect subtype")
t("Possession Aftershock", "支配余震", "_t")
t("The target is reeling from the aftershock of a destroyed possessed body, reducing damage by 60%%, reducing movement speed by 50%%.", "目标正承受附身躯体被毁后的余震，造成的伤害降低 50%%，移动速度降低 50%%。", "tformat")
t("#Target# is stunned!", "#Target#被震慑！", "_t")
t("+Stunned", "+震慑", "_t")
t("#Target# is not stunned anymore.", "#Target#不再被震慑。", "_t")
t("-Stunned", "-震慑", "_t")
t("possess", "夺躯", "effect subtype")
t("mind", "精神", "effect subtype")
t("Possess", "夺躯", "_t")
t("The victim is snared in a psionic web that is destroying its mind and preparing its body for possession.  It takes %0.2f Mind damage per turn.", "目标被困在灵能网中，其心智正被摧毁，躯体正为夺躯做准备。每回合受到 %0.2f 精神伤害。", "tformat")
t("#Target#'s mind is convulsing.", "#Target#的精神在抽搐。", "_t")
t("#Target#'s mind is not convulsing anymore.", "#Target#的精神不再抽搐。", "_t")
t("#PURPLE##Source# shatters #Target#'s mind and takes possession of its body.", "#PURPLE##Source#粉碎了#Target#的精神，夺取了它的躯体。", "logCombat")
t("#PURPLE##Source# shatters #Target#'s mind, utterly destroying it.", "#PURPLE##Source#粉碎了#Target#的精神，完全摧毁了它。", "logCombat")
t("Psychic Wipe", "精神抹除", "_t")
t("Ethereal fingers destroy the brain dealing %0.2f mind damage per turn and reducing mental save by %d.", "空灵手指摧毁目标大脑，每回合造成 %0.2f 精神伤害，并减少 %d 精神豁免。", "tformat")
t("#Target# suddently feels strange in the brain.", "#Target#突然觉得脑袋里很奇怪。", "_t")
t("#Target# feels less strange.", "#Target#不再觉得奇怪。", "_t")
t("Ghastly Wail", "恐怖嚎叫", "_t")
t("The target is dazed, rendering it unable to move, halving all damage done, defense, saves, accuracy, spell, mind and physical power. Any damage will remove the daze.", "目标被眩晕，无法移动，造成的所有伤害减半，闪避、豁免、命中以及法术、精神和物理强度也均减半。任何伤害均会打断眩晕效果。", "_t")
t("#Target# is dazed!", "#Target#被眩晕！", "_t")
t("+Dazed", "+眩晕", "_t")
t("#Target# is not dazed anymore.", "#Target#从眩晕中恢复。", "_t")
t("-Dazed", "-眩晕", "_t")
t("Mind Steal", "精神窃取", "_t")
t("Stolen talent: %s", "已窃取技能：%s", "tformat")
t("#Target# stole a talent!", "#Target#偷取了一个技能！", "_t")
t("#Target# forgot a talent.", "#Target#忘掉了一个技能。", "_t")
t("%s can not use %s because it was stolen!", "%s无法使用%s，因为它被偷走了！", "_t")
t("Writhing Psionic Mass", "灵能畸体", "_t")
t("All resists increased by %d%%, chance to be crit reduced by %d%%.", "全部抗性提高 %d%%，受到的直接暴击额外伤害降低 %d%%。", "tformat")
t("#Target#'s body writhe in psionic energies!", "#Target#的身体在灵能中扭曲！", "_t")
t("#Target#'s body looks more at rest.", "#Target#的身体恢复了原状。", "_t")
t("damage", "伤害", "effect subtype")
t("Psionic Disruption", "灵能瓦解", "_t")
t("%d stacks. Each stack deals %0.2f mind damage per turn.", "%d 层。每层效果每回合造成 %0.2f 精神伤害。", "tformat")
t("#Target# is disprupted by psionic energies!", "#Target#被灵能力量干扰！", "_t")
t("#Target# no longer tormented by psionic energies.", "#Target#不再被灵能力量折磨。", "_t")
t("Psionic Block", "灵能格挡", "_t")
t("%d%% chances to ignore damage and to retaliate with %0.2f mind damage.", "%d%% 几率无视伤害并反击 %0.2f 精神伤害。", "tformat")
t("#Target# is protected by a psionic block!", "#Target#受到灵能格挡保护！", "_t")
t("#Target# no longer protected by the psionic block.", "#Target#不再受灵能格挡保护。", "_t")
t("#ROYAL_BLUE#The attack against %s is cancelled by a psionic block!", "#ROYAL_BLUE#针对%s的攻击被灵能格挡化解！", "logSeen")
t("Sadist", "虐待狂", "_t")
t("Mindpower (raw) increased by %d.", "基础精神强度提高 %d 点。", "tformat")
t("#Target# is empowered by the suffering of others!", "#Target#因他人的痛苦而变得更加强大！", "_t")
t("#Target# is no longer empowered.", "#Target#不再受强化。", "_t")
t("Radiate Agony", "痛苦辐射", "_t")
t("All damage reduced by %d%%.", "所有伤害降低 %d%%。", "tformat")
t("#Target# focuses on pain!", "#Target#专注于痛苦！", "_t")
t("#Target# is no longer focusing on pain.", "#Target#不再专注于痛苦。", "_t")
t("lock", "封锁", "effect subtype")
t("Tortured Mind", "精神拷打", "_t")
t("%d talents unusable.", "至多（ %d - 1 ）项主动技能无法使用。", "tformat")
t("#Target# is tormented!", "#Target#饱受折磨！", "_t")
t("#Target# is less tormented.", "#Target#的折磨减轻了。", "_t")
t("%s can not use %s because of Tortured Mind!", "受精神拷打影响，%s无法使用%s！", "_t")

------------------------------------------------
section "tome-possessors/init.lua"

t("Possessor Bonus Class", "支配者职业包", "init.lua long_name")
t("Possessor class.", "支配者职业。", "init.lua description")

------------------------------------------------
section "tome-possessors/overload/mod/dialogs/AssumeForm.lua"

t("Assume Form", "附身", "_t")
t("Possess Body", "附身", "_t")
t("#SLATE##{italic}#Choose which body to assume. Bodies can never be healed and once they reach 0 life they are permanently destroyed.", "#SLATE##{italic}#选择要附身的躯体。躯体无法接受常规治疗，生命值归零后将永久摧毁。", "_t")
t("Create Minion", "制造仆从", "_t")
t("Summon", "召唤", "_t")
t("#SLATE##{italic}#Choose which body to summon. Once the effect ends the body will be lost.", "#SLATE##{italic}#选择要召唤的躯体。效果结束后，该躯体将永久消失。", "_t")
t("Cannibalize Body", "吞噬躯体", "_t")
t("Cannibalize", "吞噬", "_t")
t("#SLATE##{italic}#Choose which body to cannibalize. The whole stack of clones will be destroyed.", "#SLATE##{italic}#选择要吞噬的躯体。每次吞噬仅消耗该组中的一具躯体。", "_t")
t("Destroy Body", "摧毁身体", "_t")
t("#SLATE##{italic}#Choose which body to destroy.", "#SLATE##{italic}#选择要摧毁的躯体。", "_t")
t("You have no bodies to use.", "你没有可用的躯体。", "logPlayer")
t("Discard Body", "丢弃躯体", "_t")
t("Destroy: %s", "摧毁：%s", "tformat")
t("Destroy the most damage copy or all?", "摧毁受伤最重的那具副本，还是全部摧毁？", "_t")
t("Most damaged", "受伤最重的", "_t")
t("All", "所有", "_t")
t("Cancel", "取消", "_t")
t("Destroy it?", "确定摧毁吗？", "_t")
t("Destroy", "摧毁", "_t")
t("#AQUAMARINE#You cannot destroy a body you are currently possessing.", "#AQUAMARINE#无法摧毁当前正在附身的躯体。", "log")
t("#AQUAMARINE#You are already using that body!", "#AQUAMARINE#你正在使用这具躯体！", "log")
t("%s%s (level %d) [Uses: %s]", "%s%s（等级 %d）[使用次数：%s]", "tformat")
t(" **ACTIVE**", " **使用中**", "_t")
t("Life: ", "生命值：", "_t")
t("#FFD700#Accuracy#FFFFFF#: ", "#FFD700#命中值#FFFFFF#：", "_t")
t("#0080FF#Defense#FFFFFF#:  ", "#0080FF#闪避值#FFFFFF#：", "_t")
t("#FFD700#P. power#FFFFFF#: ", "#FFD700#物理强度#FFFFFF#：", "_t")
t("#0080FF#P. save#FFFFFF#:  ", "#0080FF#物理豁免#FFFFFF#：", "_t")
t("#FFD700#S. power#FFFFFF#: ", "#FFD700#法术强度#FFFFFF#：", "_t")
t("#0080FF#S. save#FFFFFF#:  ", "#0080FF#法术豁免#FFFFFF#：", "_t")
t("#FFD700#M. power#FFFFFF#: ", "#FFD700#精神强度#FFFFFF#：", "_t")
t("#0080FF#M. save#FFFFFF#:  ", "#0080FF#精神豁免#FFFFFF#：", "_t")
t("#00FF80#Str/Dex/Con#FFFFFF#:  ", "#00FF80#力/敏/体#FFFFFF#：", "_t")
t("#00FF80#Mag/Wil/Cun#FFFFFF#:  ", "#00FF80#魔/意/灵#FFFFFF#：", "_t")
t("Cannibalize penalty: %d%%", "吞噬衰减：%d%%", "tformat")
t("Resists: ", "抗性：", "_t")
t("Hardiness/Armour: ", "护甲强度/护甲值：", "_t")
t("Size: ", "体型：", "_t")
t("Critical Mult: ", "暴击伤害：", "_t")
t("Melee Retaliation: ", "近战反伤：", "_t")
t("Passive Talents: ", "被动技能：", "_t")
t("Active Talents: ", "主动技能：", "_t")

------------------------------------------------
section "tome-possessors/overload/mod/dialogs/AssumeFormSelectTalents.lua"

t("Assume Form: Select Talents (max talent level %0.1f)", "附身：选择技能（最大技能等级 %0.1f）", "tformat")
t("Possess Body", "附身", "_t")
t("Cancel", "取消", "_t")
t("#SLATE##{italic}#Your level of #LIGHT_BLUE#Full Control talent#LAST# is not high enough to use all the talents of this body. Select which to keep, your choice will be permanent for this body and its clones.", "#SLATE##{italic}#你的#LIGHT_BLUE#完全控制#LAST#技能等级不足，无法使用该躯体的全部技能。请选择需要保留的技能，此选择对该躯体及其所有克隆副本永久生效。", "_t")
