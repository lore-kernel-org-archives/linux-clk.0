Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916860;
	b=1pfAE2uXZRtDOTwpxf9TQ0M1MRrh1YWywJ97J8kAT7O4Mje29U8/BTMti0phLxM5I3bF
	 Q8dVFS2qGyBLRBANuQcXD5H3W6EnBrsWJZUKbbO5E9vSefk9j0bVjMyfRdQffm5nbCARf
	 k+BBxiZd8/F3D+FT541G3KM/oUsxGdh/JQbnFWnIRynIG+WeM+Hpt2QCF6Q9ZYqfHlWwd
	 JPyToU3w1wFcYGs4iYO+AzA72EhbA9JIGTezgwTivuiJlx7MvAMyl7TykALg2gdh3MxgU
	 0C6hDWbGdNao35GaqFL5sMS5N0YttkG7qlcJ5O6MzWwaEvQtHMMR1OmJT34IcjHsAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X6k9q34rQTpKQhvBThO6fbLo21/CsQT62lUKkwyn2as=;
	b=LdoiBn7FynJgjb4cQlkXdR05NBVAKf1dBDqN71T9rJP09K8oNfz/xkPEDPyx+wUaQBeX
	 WY9rtAqqlbPI9pDtvYCL6VGIKmtpRdcMDveERzFgKG52naujbavfdczuD7JiaHh0zYXPN
	 LZgp24hUDzOmaOz770lYLL5dtP2Vu6rLFlfGIgfdWj5ocSOhSeLvbL7FFqhda1yPEujxu
	 tVkE3QtfdELmG9bT7giEcNRBLHqfU9K1KHtWBo/aterjEgMoBDIfw8AFTCC23DAZ94Csk
	 +yuGEq3eX/WF8lCTHDCKzk22nHERm48BWjLzTgsTIkYLxxIAaLIJ9SPqPTTY+XwevDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwV9cJ9+;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B88606A323
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B88606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwV9cJ9+
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so12311131eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916859; x=1796521659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6k9q34rQTpKQhvBThO6fbLo21/CsQT62lUKkwyn2as=;
        b=nwV9cJ9+e20GMdIlU+/oJJnl/twDkw0gVqtTF1SF96EE95SZFzVSlju74A23payfOi
         wrI7EUtKyB5UzQR02NX56/NerNpi31OpKKjUx/lxsB7e+R0VvsL8jxKggjZZQWf/bkO2
         HbfTjesx6daOb0RlLEVEVjTtsTlj4DLQdvDBK6CII7QwuLi/LN8seWTSeVL4IdvZ7QfX
         Yl0QpEXUQ3KleWPGKCneZMd6hryLfrLYwoTAVqTcZiYc1MzxRos0eyouCp+Jjb7wpVy8
         DhrHiJQHPTvr8zk1F8XYnBeUt05B/X4jLuuULzNH7m8+TURuSY/6xxuKmZRuA7u3Ea8J
         +nBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916859; x=1796521659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6k9q34rQTpKQhvBThO6fbLo21/CsQT62lUKkwyn2as=;
        b=AGh5E7I/q40P/J3QjA96A0+JBvfmX5Pk+qa39nhLzmFKEoDA9khsp+WqwN7O16kv+d
         ExUoANnSNfnEmAAnre1a7N3KuJan9TUSB3S+fTvHa5tHY/bBUVJqGjgLB6eso0HuaW9H
         kNHUkeue4GAvVp3SqZC9ON9hIRGrpPCwvibCILuuTMS871XFaa6a4yXU26WhZlleQ7z/
         cDHVyKeQXrv3eBAhpuYbQExWNyMnj+BZio+p3x/ix2RDCRKA4vFjPXp4NKHutjaz+HRY
         C4TCTQkmLmH8B2DAXqjP6CSpXCmTYduuRl3xcSOrKTod2kw3wK4nh8HOofhMucBVxs2Y
         r3cg==
X-Forwarded-Encrypted: i=1; AL+hErGobK+0aUTBy9lYqjvLwYGRBf+FNL5tfuuqQOj//GX3uvCxHGNHxQGzvudHzJ/6CSSjwQ2RjK+Xts4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xBnhRTKZHGaOEb1w6bYrLV1LuiHiC9Tf/r6HsPw+44mhZk44+
	fZWwzqjjl4PGrcmXZqd3pizZG1vA/NO0HkVIfc9eJOOGDjasjXtmGqkt
X-Gm-Gg: AZFdTZeMqVDZ3aUkoFxQgbR9AedpG6PeJFpvkhTBIzrfYFohWMNkZEty3EUcscDzEKz
	9paEmdLx9O7slmqm5Gvi/WZUG/aFFBEGeayIQ8j1GQyht9hBCuieQJ6m4xHKw4q2JEAP+8npm7d
	xqO5CMF3EzBhV/LLGYE8FeMUEZMuQEZlihqbYdo1uk17v6BiuHczLS0x26wTd+wG7J45m7OFnbJ
	Bz8iB8lB1VFsV5p+dg7Yr3yRO8zbS9fGMvTS8zejrUBzVPMfMabhk0eWt2mO2Af2WZFKUGFBWW+
	HBnjQ10ALu8/q1y+Oz7oGrOSLDyvS8PLqY2XoP6nWk6frJc8o4tTT73GUsbfkjbRgmx3/NUAKDd
	mOAWAqXVLGR/vECZ8zypEG3opi4J36tIAfH61b8xraHKNcsN1vYSdEuJcHeThkF+DdLNUv/eQau
	oEC4ntJ4e8Vg89Vqp3beKYwEhNkhEjhUN99gvCeqjDAh/++klzMi8KV1KtVsztEB8e+RtUsW7NH
	yT1ZOH4YGlSP7wXSUoaQ45TrwdSLgnsMHcJ3xa5ZWEtbRU/MM+mCtmdtg5qDL2LXIbXJ9Ys4wSJ
	2PMR3X0E55kcYvYW0pJsJZJQgpOOjT3nKz7+kLUc8g==
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr27906814eec.28.1795916859150;
        Sat, 28 Nov 2026 17:47:39 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:38 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 00/33] clk: mediatek: Fix regressions and pre-existing bugs
Date: Sun, 29 Nov 2026 10:47:12 +0900
Message-ID: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Thank you for merging my previous series migrating MediaTek clock
drivers to the common probe/remove helpers [1].

When converting from _NR macros to ARRAY_SIZE(), my oversight caused
clock ID mismatches (similar to [2]) and premature descriptor frees in
several drivers. In addition, sashiko-bot reported pre-existing bugs in
the common helpers and SoC drivers. This series fixes both.

This series splits the work into bug fixes (PATCH 1-14) and cleanup of
now-unused _NR definitions (PATCH 15-33):

PATCH 1,4: Fix my mistakes in common helpers
PATCH 2,3,5: Fix pre-existing bugs in common helpers
PATCH 6-14: Fix clock ID and descriptor lifetime bugs in SoC drivers
PATCH 15-33: Drop unused _NR macros from dt-bindings

PATCH 9 and PATCH 10 are separated to ease backporting:
PATCH 9 fixes pre-existing missing MT2701 audsys clock IDs,
and PATCH 10 fixes the new regressions introduced by the migration.

Based on linux-next 20261127.

Part of this series was assisted by LLM.

PS: The unmerged pllfh support in common helpers and per-SoC migration
from [1] will be improved and sent in a separated series,
including fixes for several bugs found in the drivers.

[1] [PATCH v2 00/35] clk: mediatek: Migrate to common probe/remove helpers and fix memory leaks
https://lore.kernel.org/all/20261013151734.3177690-1-akkun11.open@gmail.com/T/
[2] [PATCH 0/6] clk: mediatek: Fix descriptor clock ID allocation
https://lore.kernel.org/all/20260921102522.1640072-1-akkun11.open@gmail.com/T/

Akari Tsuyukusa (33):
  clk: mediatek: Skip common MMIO mapping for PLL-only controllers
  clk: mediatek: Fix NULL pointer dereference in pdev remove
  clk: mediatek: Drop unused shared_io flag
  clk: mediatek: Pass node to of_platform_populate() in common probe
  clk: mediatek: Fix MFG mux notifier use-after-free
  clk: mediatek: mt2701: Keep CPU mux descriptors alive
  clk: mediatek: mt8167: Keep muxes descriptors alive
  clk: mediatek: mt8516: Keep clock descriptors alive
  clk: mediatek: Reserve missing MT2701 audsys clock IDs
  clk: mediatek: Fix MT2701 onecell IDs after common probe migration
  clk: mediatek: Fix MT6779 onecell IDs after common probe migration
  clk: mediatek: Fix MT6797 onecell IDs after common probe migration
  clk: mediatek: Fix MT8135 onecell IDs after common probe migration
  clk: mediatek: Fix MT8173 onecell IDs after common probe migration
  dt-bindings: clock: mt2701: Drop unused _NR macros
  dt-bindings: clock: mt2712: Drop unused _NR macros
  dt-bindings: clock: mt6765: Drop unused _NR macros
  dt-bindings: clock: mt6779: Drop unused _NR macros
  dt-bindings: clock: mt6795: Drop unused _NR macros
  dt-bindings: clock: mt6797: Drop unused _NR macros
  dt-bindings: clock: mt7622: Drop unused _NR macros
  dt-bindings: clock: mt7629: Drop unused _NR macros
  dt-bindings: clock: mt7988: Drop unused _NR macros
  dt-bindings: clock: mt8135: Drop unused _NR macros
  dt-bindings: clock: mt8167: Drop unused _NR macros
  dt-bindings: clock: mt8173: Drop unused _NR macros
  dt-bindings: clock: mt8183: Drop unused _NR macros
  dt-bindings: clock: mt8186: Drop unused _NR macros
  dt-bindings: clock: mt8188: Drop unused _NR macros
  dt-bindings: clock: mt8192: Drop unused _NR macros
  dt-bindings: clock: mt8195: Drop unused _NR macros
  dt-bindings: clock: mt8365: Drop unused _NR macros
  dt-bindings: clock: mt8516: Drop unused _NR macros

 drivers/clk/mediatek/clk-mt2701-aud.c         |  2 +
 drivers/clk/mediatek/clk-mt2701.c             | 11 ++-
 drivers/clk/mediatek/clk-mt6779.c             | 10 +++
 drivers/clk/mediatek/clk-mt6797.c             | 14 ++++
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c  |  7 ++
 drivers/clk/mediatek/clk-mt8167.c             |  2 +-
 drivers/clk/mediatek/clk-mt8173-infracfg.c    |  1 +
 drivers/clk/mediatek/clk-mt8516.c             |  8 +-
 drivers/clk/mediatek/clk-mtk.c                | 76 +++++++++++--------
 drivers/clk/mediatek/clk-mtk.h                |  1 -
 .../dt-bindings/clock/mediatek,mt6795-clk.h   |  7 --
 .../dt-bindings/clock/mediatek,mt7988-clk.h   |  4 -
 .../dt-bindings/clock/mediatek,mt8188-clk.h   | 29 -------
 .../dt-bindings/clock/mediatek,mt8365-clk.h   | 18 -----
 include/dt-bindings/clock/mt2701-clk.h        | 13 ----
 include/dt-bindings/clock/mt2712-clk.h        | 12 ---
 include/dt-bindings/clock/mt6765-clk.h        |  6 --
 include/dt-bindings/clock/mt6779-clk.h        | 11 ---
 include/dt-bindings/clock/mt6797-clk.h        |  7 --
 include/dt-bindings/clock/mt7622-clk.h        |  8 --
 include/dt-bindings/clock/mt7629-clk.h        |  2 -
 include/dt-bindings/clock/mt8135-clk.h        |  4 -
 include/dt-bindings/clock/mt8167-clk.h        |  6 --
 include/dt-bindings/clock/mt8173-clk.h        |  8 --
 include/dt-bindings/clock/mt8183-clk.h        | 16 ----
 include/dt-bindings/clock/mt8186-clk.h        | 16 ----
 include/dt-bindings/clock/mt8192-clk.h        | 26 -------
 include/dt-bindings/clock/mt8195-clk.h        | 30 --------
 include/dt-bindings/clock/mt8516-clk.h        |  2 -
 29 files changed, 94 insertions(+), 263 deletions(-)

-- 
2.56.0

