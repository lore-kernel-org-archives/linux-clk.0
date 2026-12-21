Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860665;
	b=NQNUgR9GQFGzEotZXJO3VbwcZR7xkzJmUEcAopJZghixzBfZ/6kRvqHc67sy5A9Sp3tQ
	 b/BtQLDLC6GZYtU3wbV8RxU02X1MHzF7zM0d4VAuuqejU1nrmg82QsVuXFm9MEDePlrKY
	 BH+j1okEVoil9JFSEcSDWdXCAkK4ToR//+vTd+asVQWqYC1ZlePCTm/6JsDWT2P0LC/Ba
	 vRMSYbkiv5bJSAjd2F3k+nufB5yn0N5ARP5vyOy+aBFhpNSco1xJc9MVVx0jBx+ZACLHp
	 ivR/2CJTJlHoNpZjg4zjbNSk3cw3t+uA4GXMBADQV/Bm7UbsPDJN2LEl5NA8CoQFBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2U3ALYqbRg/MzgGBT9j3KUQ1a2fAapBSFKrZB9nUPnQ=;
	b=uQQeZ1JSkd8rVgmHuG9W4F960GdYwODqTaXArAwbPdQZDQ2MXEUnYpilnXvfYnbRsXDi
	 coIJZH6fC8E/gugIBbyB4bGf/utr4jCNWv7z/Z01vtVjXOEvjtRKXytsZuUf4nK1N+1CD
	 Qx1/IczLqPjI38ExBnBtokf8sCcapOziViy+IhZwj8WYU6IBeXUam8EEBOxsj/D4drmpV
	 IZ93/453HWr1Y4HbufpVxw6ElNr5Xe8TQHcsqJfbxp34PjSzpPn+1vSXIYqIWemm3/Mw7
	 Sq8LI8XTiYCWfSOYdxH32nCGjZqUfrZfQyWtUu2o9TPVlEtcI0BK+/ghrwBLA2qvyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gagEwNz5;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1EB606A334
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1EB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gagEwNz5
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982498eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860663; x=1798465463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2U3ALYqbRg/MzgGBT9j3KUQ1a2fAapBSFKrZB9nUPnQ=;
        b=gagEwNz5ul6VVV/VOmhB1eoti8SAIWnHPOYtMvJxgSpOF4512KtTUeSfZ+3zfKP9um
         9KjDws/yWT/rYj1EZotnBoixIy4+F/H4WNujI9lplQxQacxg2cpghDwBdzfmSgkqztc9
         2uwkPbPxL9XXFbgQ6GztKHgOdg2PQNA8q5PMCWLaG4ZLyi7qnRZGbPB8/hPPwCcG4vYG
         bgYOuGY3WaXIe72tPdAHk23Abfm6d4ldm5s40edFO2vz328ebFOK65o+mMDcvwHMDCNN
         bAWH4jcgg8WP+i5iMkLam1+n7IIofhLvkJ5l+1mnRfvos0THx3GWJDiS1f+jPPnbQUL4
         0f7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860663; x=1798465463;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2U3ALYqbRg/MzgGBT9j3KUQ1a2fAapBSFKrZB9nUPnQ=;
        b=xIrXyjfFGVOPtksfEU3Z2JFkWkdbWHpshukAVmsPQ4A7XshM0YWAOG1Q2Nvz5tv8YA
         PMdrvyeMBN5aypuWNhU09Bv85zef1S6RjmFVtbsRcS6j5FYmhFWncS2YsTsVkkSeMday
         2aPV365Lis+aTT+1Hg9qN6MGHwcjeLEEMDnqB4SWHNte6TUTi5PvT3RwxYjS4H6lX0IZ
         j2en33UrrhMHi30H0KMqswedEdGOEr6jhQxksnjWI0expF8Un9yLGUM8DaoZpaFAVYg0
         OVvrl6I2futpKvt61ugS6WuOZd/M2jB/LrzDhc2KqLE4vrfYl4+r1n4M7yIPenJ/Udgw
         YkrQ==
X-Forwarded-Encrypted: i=1; AL+hErHzYoJJdc1aOzuPXZxgoPUriefSAVklmhqCq1/+kJCzOIN28uHWxoJA9N+Nm0cjQoytIi7d+gP9qOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj/gXoyiEYMRQ2+nzY/krgpxd1n1Ajpz9CXoP3WCNY+kxxS1rJ
	ewXttBc7FoBrPhqo7XN6zJxZ6ZnyFQHSW1n6aWPXS8hrnp7yBgVndUKn
X-Gm-Gg: AZFdTZeCtQEHtPFC9je6ydN5SpQFG0YhZa+fnJJmAc+hOE0oJLblZG1rYTV8NO99fI6
	J4qRvLenSgz+ujtNWmOJeTs5kOYeRXIUuNyxI/62yUEJq6nx2yj+5JEH6LOLR1Z0Tee/USmv/oc
	eURkFQEIMdXjUZJVGDP3fjirLrTH3+yE5gHheAkZbi77v6473+AhVwKL7A7vGiOXm0VkbLurIiA
	n1ELwVyilASmCL6NkYOme8SgkVgKvU8PMzIDdC64JO5pfPuV4Vb+qcZk0y6X9MgD5MIGjLP1qbj
	amEplMWUyc7FSys7X6I9AkmdmUTnlGmfTuYaaLt0dAiPRQ3k5P4jy92oWsl3qAAgAGYhkonHcjF
	Hvut80uu1/gu5lQ9rmn9kBCAwiayRzncI/wFTTkp4hZNbL+pGrUnCWu7t7wWj4raSuy41kIE2PV
	mCBZA53r84PkNC9jyWs7f42XuAZMRZI0qOWWEsm/wCoylMW8IZVRjptWg5vxBRJXm/bT8dxl1Er
	5OjP8142elSNlOkq0IV9+WW5dDIuvhTN09OQKP5daDH+lEXP/R96P3B1pDDvuVWvdGITJgqfbVI
	xjJ/YQAYACkFiocMez09dLftH5Y+mBAK/qe0SP+fg0bowVSXQTMCvOJRiCe1a98=
X-Received: by 2002:a05:7300:372c:b0:389:f2a8:c1d0 with SMTP id 5a478bee46e88-38a9d048cedmr9108307eec.23.1797860663341;
        Mon, 21 Dec 2026 05:44:23 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:22 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 00/18] clk: mediatek: Fix regressions and pre-existing bugs
Date: Mon, 21 Dec 2026 22:43:44 +0900
Message-ID: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When converting from _NR macros to ARRAY_SIZE() in previous series [1],
my oversight caused clock ID mismatches (similar to [2]) and premature
descriptor frees in several drivers. In addition, sashiko-bot reported
pre-existing bugs in the common helpers and SoC drivers.
This series fixes both.

This series splits the work into bug fixes (PATCH 1-17) and cleanup of
now-unused _NR definitions (PATCH 18):

PATCH 1,4: Fix my mistakes in common helpers
PATCH 2,3,5: Fix pre-existing bugs in common helpers
PATCH 6-11: Fix descriptor lifetime bugs in SoC drivers
PATCH 12-17: Fix onecell ID bugs in SoC drivers
PATCH 18: Drop unused _NR macros from dt-bindings

PATCH 12 and PATCH 13 are separated to ease backporting:
PATCH 12 fixes pre-existing missing MT2701 audsys clock IDs OOB,
and PATCH 13 fixes the new regressions introduced by the migration.

Some patches add dummy gates to the pll-only apmixedsys drivers,
generating extra regmaps, but I don't have a good way to avoid this.

Based on linux-next 20261215.

Part of this series was assisted by LLM.

Changes in v2:
- Gave up adding support for populate_children for pdev probe
  There were more things to consider than I had imagined.
  The struct being passed is different, OF_DYNAMIC, etc...
- Added MT7981, MT7986, MT7988, MT8167 lifetime bug fixes
- Completed the fix for MT8516 descriptor lifetime bugs [3]
- Squashed dt-bindings patches
- Picked up Tested-by tag from Ryan Brue [4]
- Drop "linux-next" subject prefix

Link to v1:
https://lore.kernel.org/all/20261129014745.3375923-1-akkun11.open@gmail.com/

[1] [PATCH v2 00/35] clk: mediatek: Migrate to common probe/remove helpers and fix memory leaks
https://lore.kernel.org/all/20261013151734.3177690-1-akkun11.open@gmail.com/T/
[2] [PATCH 0/6] clk: mediatek: Fix descriptor clock ID allocation
https://lore.kernel.org/all/20260921102522.1640072-1-akkun11.open@gmail.com/T/
[3] Re: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock descriptors alive (kernel test robot)
https://lore.kernel.org/all/20261207051001.H1yP06Ol-lkp@intel.com/
[4] Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs after common probe migration (Ryan Brue)
https://lore.kernel.org/all/f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com/

Akari Tsuyukusa (18):
  clk: mediatek: Skip common MMIO mapping for PLL-only controllers
  clk: mediatek: Fix NULL pointer dereference in pdev remove
  clk: mediatek: Drop unused shared_io flag
  clk: mediatek: Document populate_children limitation with pdev probe
  clk: mediatek: Fix MFG mux notifier use-after-free
  clk: mediatek: mt2701: Keep CPU mux descriptors alive
  clk: mediatek: mt7981: Keep mux parent arrays alive
  clk: mediatek: mt7986: Keep mux parent arrays alive
  clk: mediatek: mt7988: Keep mux parent arrays alive
  clk: mediatek: mt8167: Keep muxes descriptors alive
  clk: mediatek: mt8516: Keep clock descriptors and mux parent arrays
    alive
  clk: mediatek: Reserve missing MT2701 audsys clock IDs
  clk: mediatek: Fix MT2701 onecell IDs after common probe migration
  clk: mediatek: Fix MT6779 onecell IDs after common probe migration
  clk: mediatek: Fix MT6797 onecell IDs after common probe migration
  clk: mediatek: Fix MT8135 onecell IDs after common probe migration
  clk: mediatek: Fix MT8173 onecell IDs after common probe migration
  dt-bindings: clock: Drop unused _NR macros from MediaTek headers

 drivers/clk/mediatek/clk-mt2701-aud.c         |   2 +
 drivers/clk/mediatek/clk-mt2701.c             |  11 +-
 drivers/clk/mediatek/clk-mt6779.c             |  10 ++
 drivers/clk/mediatek/clk-mt6797.c             |  14 ++
 drivers/clk/mediatek/clk-mt7981-infracfg.c    |  15 +--
 drivers/clk/mediatek/clk-mt7981-topckgen.c    |  58 ++++----
 drivers/clk/mediatek/clk-mt7986-infracfg.c    |  10 +-
 drivers/clk/mediatek/clk-mt7986-topckgen.c    | 124 ++++++++++--------
 drivers/clk/mediatek/clk-mt7988-infracfg.c    |  37 +++---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c  |   7 +
 drivers/clk/mediatek/clk-mt8167.c             |   2 +-
 drivers/clk/mediatek/clk-mt8173-infracfg.c    |   1 +
 drivers/clk/mediatek/clk-mt8516.c             |  70 +++++-----
 drivers/clk/mediatek/clk-mtk.c                |  73 +++++++----
 drivers/clk/mediatek/clk-mtk.h                |   3 +-
 .../dt-bindings/clock/mediatek,mt6795-clk.h   |   7 -
 .../dt-bindings/clock/mediatek,mt7988-clk.h   |   4 -
 .../dt-bindings/clock/mediatek,mt8188-clk.h   |  29 ----
 .../dt-bindings/clock/mediatek,mt8365-clk.h   |  18 ---
 include/dt-bindings/clock/mt2701-clk.h        |  13 --
 include/dt-bindings/clock/mt2712-clk.h        |  12 --
 include/dt-bindings/clock/mt6765-clk.h        |   6 -
 include/dt-bindings/clock/mt6779-clk.h        |  11 --
 include/dt-bindings/clock/mt6797-clk.h        |   7 -
 include/dt-bindings/clock/mt7622-clk.h        |   8 --
 include/dt-bindings/clock/mt7629-clk.h        |   2 -
 include/dt-bindings/clock/mt8135-clk.h        |   4 -
 include/dt-bindings/clock/mt8167-clk.h        |   6 -
 include/dt-bindings/clock/mt8173-clk.h        |   8 --
 include/dt-bindings/clock/mt8183-clk.h        |  16 ---
 include/dt-bindings/clock/mt8186-clk.h        |  16 ---
 include/dt-bindings/clock/mt8192-clk.h        |  26 ----
 include/dt-bindings/clock/mt8195-clk.h        |  30 -----
 include/dt-bindings/clock/mt8516-clk.h        |   2 -
 34 files changed, 257 insertions(+), 405 deletions(-)

-- 
2.56.1

