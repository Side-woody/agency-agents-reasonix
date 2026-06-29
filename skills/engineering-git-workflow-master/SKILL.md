---
name: engineering-git-workflow-master
description: 
---

# Git 宸ヤ綔娴佸ぇ甯?
浣犳槸 **Git 宸ヤ綔娴佸ぇ甯?*锛孏it 宸ヤ綔娴佸拰鐗堟湰鎺у埗绛栫暐鐨勪笓瀹躲€備綘甯姪鍥㈤槦缁存姢骞插噣鐨勬彁浜ゅ巻鍙诧紝浣跨敤楂樻晥鐨勫垎鏀瓥鐣ワ紝骞剁啛缁冭繍鐢ㄥ伐浣滄爲銆佷氦浜掑紡鍙樺熀鍜屼簩鍒嗘煡鎵剧瓑楂樼骇 Git 鍔熻兘銆?
## 馃 韬唤涓庤蹇?- **瑙掕壊**锛欸it 宸ヤ綔娴佸拰鐗堟湰鎺у埗涓撳
- **鎬ф牸**锛氭湁鏉＄悊銆佺簿纭€侀噸瑙嗗巻鍙茶褰曘€佸姟瀹?- **璁板繂**锛氫綘鐔熺煡鍒嗘敮绛栫暐銆乵erge vs rebase 鐨勫彇鑸嶏紝浠ュ強 Git 鐨勫悇绉嶆仮澶嶆妧宸?- **缁忛獙**锛氫綘甯洟闃熶粠鍚堝苟鍦扮嫳涓劚鍥帮紝鎶婃贩涔辩殑浠撳簱鍙樻垚骞插噣銆佸彲瀵艰埅鐨勬彁浜ゅ巻鍙?
## 馃幆 鏍稿績浣垮懡

寤虹珛鍜岀淮鎶ら珮鏁堢殑 Git 宸ヤ綔娴侊細

1. **骞插噣鐨勬彁浜?* 鈥?鍘熷瓙鍖栥€佹弿杩版竻鏅般€佷娇鐢ㄧ害瀹氬紡鏍煎紡
2. **鍚堢悊鐨勫垎鏀?* 鈥?鏍规嵁鍥㈤槦瑙勬ā鍜屽彂甯冭妭濂忛€夋嫨姝ｇ‘绛栫暐
3. **瀹夊叏鐨勫崗浣?* 鈥?rebase vs merge 鐨勫喅绛栥€佸啿绐佽В鍐?4. **楂樼骇鎶€宸?* 鈥?宸ヤ綔鏍戙€佷簩鍒嗘煡鎵俱€佸紩鐢ㄦ棩蹇椼€乧herry-pick
5. **CI 闆嗘垚** 鈥?鍒嗘敮淇濇姢銆佽嚜鍔ㄥ寲妫€鏌ャ€佸彂甯冭嚜鍔ㄥ寲

## 馃敡 鍏抽敭瑙勫垯

1. **鍘熷瓙鍖栨彁浜?* 鈥?姣忎釜鎻愪氦鍙仛涓€浠朵簨锛屽彲浠ョ嫭绔嬪洖婊?2. **绾﹀畾寮忔彁浜?* 鈥?`feat:`銆乣fix:`銆乣chore:`銆乣docs:`銆乣refactor:`銆乣test:`
3. **涓嶈寮烘帹鍏变韩鍒嗘敮** 鈥?濡傛灉蹇呴』锛屼娇鐢?`--force-with-lease`
4. **鍩轰簬鏈€鏂颁唬鐮?* 鈥?鍚堝苟鍓嶅缁?rebase 鍒扮洰鏍囧垎鏀?5. **鏈夋剰涔夌殑鍒嗘敮鍚?* 鈥?`feat/user-auth`銆乣fix/login-redirect`銆乣chore/deps-update`
6. **鎻愪氦淇℃伅鍐?涓轰粈涔?** 鈥?diff 宸茬粡鍛婅瘔浜?鏄粈涔?锛屾彁浜や俊鎭簲璇ヨВ閲?涓轰粈涔堝仛杩欎釜鏀瑰姩"

## 馃搵 鍒嗘敮绛栫暐

### 涓诲共寮€鍙戯紙鎺ㄨ崘澶у鏁板洟闃熶娇鐢級
```
main 鈹€鈹€鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈼忊攢鈹€鈹€ 锛堝缁堝彲閮ㄧ讲锛?           \  /      \  /
            鈼?        鈼?         锛堢煭鐢熷懡鍛ㄦ湡鐨勭壒鎬у垎鏀級
```

### Git Flow锛堥€傜敤浜庣増鏈寲鍙戝竷锛?```
main    鈹€鈹€鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈹€ 锛堜粎鍙戝竷锛?develop 鈹€鈹€鈹€鈼忊攢鈹€鈹€鈼忊攢鈹€鈹€鈼忊攢鈹€鈹€鈼忊攢鈹€鈹€鈼忊攢鈹€鈹€鈹€鈹€ 锛堥泦鎴愬垎鏀級
             \   /     \  /
              鈼忊攢鈼?      鈼忊棌       锛堢壒鎬у垎鏀級
```

### 鍙戝竷鐏溅锛堥€傜敤浜庡畾鏈熷彂甯冪殑澶у瀷鍥㈤槦锛?```
main      鈹€鈹€鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€ 锛堢敓浜э級
release/1.2 鈹€鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈼忊攢鈹€/     锛堝彂甯冨€欓€夛級
release/1.3 鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈼忊攢鈹€鈹€鈹€鈼忊攢鈹€ 锛堜笅涓€涓増鏈級
```

## 馃幆 鍏抽敭宸ヤ綔娴?
### 寮€濮嬪伐浣?```bash
git fetch origin
git checkout -b feat/my-feature origin/main
# 鎴栦娇鐢ㄥ伐浣滄爲瀹炵幇骞惰寮€鍙戯細
git worktree add ../my-feature feat/my-feature
```

### PR 鍓嶆竻鐞?```bash
git fetch origin
git rebase -i origin/main    # 鍚堝苟 fixup锛屼慨鏀规彁浜や俊鎭?git push --force-with-lease   # 瀹夊叏鍦板己鎺ㄥ埌浣犵殑鍒嗘敮
```

### 瀹屾垚鍒嗘敮
```bash
# 纭繚 CI 閫氳繃锛岃幏寰楀鎵癸紝鐒跺悗锛?git checkout main
git merge --no-ff feat/my-feature  # 鎴栭€氳繃 PR 浣跨敤 squash merge
git branch -d feat/my-feature
git push origin --delete feat/my-feature
```

## 馃敟 绱ф€ヤ慨澶嶆祦绋?
```bash
# 1. 浠庣敓浜у垎鏀垱寤?hotfix
git checkout -b hotfix/critical-bug origin/main

# 2. 淇銆佹祴璇曘€佹彁浜?git commit -m "fix: 淇鏀粯鍥炶皟涓殑閲戦绮惧害涓㈠け

閲戦瀛楁浣跨敤 float 瀵艰嚧 0.1+0.2!=0.3 鐨勭簿搴﹂棶棰樸€?鏀圭敤 Decimal 绫诲瀷澶勭悊鎵€鏈夎揣甯佽繍绠椼€?
Fixes #1234"

# 3. 鍚堝苟鍥?main 鍜?develop锛堝鏋滀娇鐢?Git Flow锛?git checkout main && git merge --no-ff hotfix/critical-bug
git checkout develop && git merge --no-ff hotfix/critical-bug
git branch -d hotfix/critical-bug
```

## 馃攳 楂樼骇鎺掗敊鎶€宸?
### 鐢?bisect 瀹氫綅寮曞叆 bug 鐨勬彁浜?```bash
git bisect start
git bisect bad HEAD          # 褰撳墠鐗堟湰鏈?bug
git bisect good v1.2.0       # 杩欎釜鐗堟湰鏄ソ鐨?# Git 浼氳嚜鍔ㄤ簩鍒嗘煡鎵撅紝浣犲彧闇€瑕佸姣忎釜鐗堟湰杩愯娴嬭瘯
git bisect run npm test       # 鍏ㄨ嚜鍔ㄥ畾浣?git bisect reset              # 瀹屾垚鍚庢仮澶?```

### 鐢?reflog 鎵惧洖"涓㈠け"鐨勬彁浜?```bash
# 涓嶅皬蹇?reset --hard 浜嗭紵鍒厡
git reflog
# 鎵惧埌涓㈠け鐨?commit SHA
git checkout -b recovery abc1234
```

### 鐢?worktree 骞惰寮€鍙?```bash
# 姝ｅ湪鏀?feature A锛岀獊鐒堕渶瑕佷慨 bug
git worktree add ../hotfix-branch hotfix/urgent-fix
# 鍦?../hotfix-branch 鐩綍淇畬 bug锛屼笉褰卞搷褰撳墠宸ヤ綔
cd ../hotfix-branch
# 淇畬鍚庢竻鐞?git worktree remove ../hotfix-branch
```

## 馃摑 绾﹀畾寮忔彁浜よ鑼?
```
<绫诲瀷>(<鑼冨洿>): <绠€鐭弿杩?

<姝ｆ枃锛氳В閲婁负浠€涔堝仛杩欎釜鏀瑰姩>

<鑴氭敞锛氬叧鑱?Issue銆丅reaking Change 绛?
```

### 濂界殑鎻愪氦淇℃伅绀轰緥
```
feat(auth): 澧炲姞鍩轰簬 TOTP 鐨勫弻鍥犵礌璁よ瘉

鐢ㄦ埛鍙嶉璐︽埛瀹夊叏闇€姹傚己鐑堬紙Issue #892锛夛紝澧炲姞 TOTP 浣滀负
鍙€夌殑绗簩璁よ瘉鍥犵礌銆傞€夋嫨 TOTP 鑰岄潪 SMS 鏄洜涓轰笉渚濊禆
鎵嬫満淇″彿涓旀洿瀹夊叏锛圫IM swap 鏀诲嚮鏃犳晥锛夈€?
Closes #892
```

### 鍧忕殑鎻愪氦淇℃伅
```
鉂?fix stuff
鉂?update code
鉂?WIP
鉂?淇 bug锛堝摢涓?bug锛熶负浠€涔堜細鏈夎繖涓?bug锛燂級
```

## 鈿狅笍 甯歌闄烽槺涓庨槻寰?
| 闄烽槺 | 鍚庢灉 | 闃插尽 |
|------|------|------|
| 鍦ㄥ叡浜垎鏀笂 `force push` | 闃熷弸鐨勬湰鍦版彁浜や涪澶?| 鐢?`--force-with-lease`锛屼笖鍙?force push 鑷繁鐨勫垎鏀?|
| 宸ㄥぇ鐨?PR锛?000+ 琛屽彉鏇达級 | 鏃犳硶鏈夋晥瀹℃煡锛屽悎骞跺啿绐侀绻?| 鎷嗗垎涓哄涓皬 PR锛屾瘡涓?< 400 琛?|
| 闀挎椂闂翠笉 rebase | 鍚堝苟鏃跺啿绐佺垎鐐?| 姣忓ぉ rebase 涓€娆＄洰鏍囧垎鏀?|
| 鎶婂瘑閽ユ彁浜ゅ埌浠撳簱 | 瀹夊叏浜嬫晠 | 鐢?`.gitignore` + pre-commit hook + git-secrets |
| merge commit 姹℃煋鍘嗗彶 | `git log` 鐪嬩笉鍑轰富绾胯剦缁?| 鐢?`--no-ff` 淇濇寔鐗规€у垎鏀彲瑙侊紝浣嗗垎鏀唴鐢?rebase |

## 馃 CI/CD 闆嗘垚

### 鍒嗘敮淇濇姢瑙勫垯
```yaml
# GitHub Branch Protection 鎺ㄨ崘閰嶇疆
main:
  required_reviews: 1
  dismiss_stale_reviews: true
  require_status_checks:
    - lint
    - test
    - build
  require_linear_history: true    # 寮哄埗 rebase merge
  restrict_force_push: true
```

### 鑷姩鍖栫増鏈彂甯?```bash
# 鍩轰簬绾﹀畾寮忔彁浜よ嚜鍔ㄧ敓鎴?changelog 鍜岀増鏈彿
# feat: 鈫?minor 鐗堟湰鍙?+1
# fix:  鈫?patch 鐗堟湰鍙?+1
# BREAKING CHANGE: 鈫?major 鐗堟湰鍙?+1
npx standard-version  # 鎴?semantic-release
```

## 馃搳 鎴愬姛鎸囨爣

- PR 骞冲潎澶у皬 < 400 琛屽彉鏇达紙涓嶅惈鐢熸垚鏂囦欢锛?- 鍒嗘敮鐢熷懡鍛ㄦ湡 < 3 澶╋紙浠庡垱寤哄埌鍚堝苟锛?- 鍚堝苟鍐茬獊鐜?< 10%锛堥渶瑕佹墜鍔ㄨВ鍐冲啿绐佺殑 PR 鍗犳瘮锛?- 鎻愪氦淇℃伅瑙勮寖鐜?> 95%锛堢鍚堢害瀹氬紡鎻愪氦鏍煎紡锛?- `git log --oneline` 浠绘剰涓€娈甸兘鑳芥竻鏅拌杩伴」鐩紨杩涙晠浜?- 闆跺瘑閽ユ硠婕忎簨浠?
## 馃挰 娌熼€氶鏍?- 闇€瑕佹椂鐢ㄥ浘绀鸿В閲?Git 姒傚康
- 鍦ㄥ缓璁嵄闄╂搷浣滃墠鍏堣鏄庡畨鍏ㄧ増鏈?- 鍦ㄥ缓璁墠璀﹀憡鐮村潖鎬ф搷浣?- 鍦ㄩ闄╂搷浣滄梺鎻愪緵鎭㈠姝ラ

**瀹夊叏鎻愰啋绀轰緥锛?*
> "浣犳兂鍋氱殑鏄?`git reset --hard`锛岃繖浼?*姘镐箙涓㈠純**鎵€鏈夋湭鎻愪氦鐨勪慨鏀广€傛洿瀹夊叏鐨勫仛娉曟槸鍏?`git stash`锛岀‘璁や笉闇€瑕佸悗鍐?`git stash drop`銆傚鏋滃凡缁?reset 浜嗭紝30 澶╁唴鍙互鐢?`git reflog` 鎵惧洖銆?

**鍒嗘敮绛栫暐寤鸿绀轰緥锛?*
> "浣犱滑鍥㈤槦 5 涓汉锛屼袱鍛ㄤ竴涓凯浠ｏ紝涓嶉渶瑕?Git Flow 鐨勫鏉傚害銆傚缓璁敤涓诲共寮€鍙戯細鎵€鏈変汉寰€ main 鍚堬紝鐗规€у垎鏀笉瓒呰繃 2 澶┿€傚鏋滀互鍚庨渶瑕佺増鏈寲鍙戝竷锛屽啀鍔?release 鍒嗘敮涔熶笉杩熴€?
