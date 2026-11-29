Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916896;
	b=hvibfKkQXepcugjXrbhFtLmfc4y8tKX0PRcnqeePzjBuj4FEWyp2/G0+643To0Sc0NDJ
	 yBn25rOEC1JJNlPLqhRtdZ+jqEQdB0rb3oZ4ccf8c65aVrH0cjB+iu3oadrYakOdomUUD
	 sTsYCJ5/PsYd/YFBjkCTeljV4ETYuU24Jpk4tusGcixP6LRkoXSEbAH+xF4yTBVXCUhYM
	 gWUTbN92OMNEO4Hng9dfQrHCZ+LhUCkytDKDOOTg1HxE3UMN0mie2y1UMWQIjb0PWgofv
	 6fgH2urpPbvg1mNenmd/5+Vl5ap/6mwG54upK3zxKX9LvHBWufrVSyEK2bZ3J8KDSPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
	b=qdKWcOU5sGd6eVZ+Womx+fPNZepStISK09g++0Xx4Fm6sS0u7qHZDqJ9Xp5Hsj+agfQO
	 Rxv1b5WOz8os2GslSbmJ3R1CqVSy/A1eG4vLcC7M3I+qDlq4f20O4a8EK+vydPX+Ic6+A
	 fJ6dDqucNs/5ISSMl0Yx4bpiKkfSmdBWjJf/3sl4mwrnCDF+NEZNr8Y8vgYwEK8eYlLZS
	 NO4F3jW6OVvlIJFO45pyI3fZiwo+05R/bgvDMC09kXGTOXFxBOIO/5ifhm4I8tiMmzShb
	 b73YL3F1I1fu3HEsVoSslEcP4bdh80O1W56PNe4A+UUIhJTUBz7EBnzgEcX9yM53qxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YxEiZrt/";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075DC606A330
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxEiZrt/
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso3492641eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916895; x=1796521695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=YxEiZrt/dk02dhGh8dXHyQgGC6LHd9/nCNQOu2qpme1PzLmdYUqVgR7qy4y6hGWWqi
         SxgcdfJ3+w1MhF/Fzir2WOOmL2Enl5TzePIMl6VZUriVe48hfsmkKHAcyFjhBYfD8l+R
         3JtbmB2kzxjA4QVPCUjGqsOwLMzPNHddYK485j2XWsnUnzUEBCsh8OneVN6TY7iw42zU
         w6b1YcDdDCqf26zBrdCOu51AVpc2wJr3el4+x006vA/g2y/tM8S88kVd6Oobdn5+ct3a
         HGu7P9Z+7RT24OMlBusyxmFWK0uLY9C2KV6h2d5hZ+yZx0jPJM/YxDZDHbBivqGeP9xG
         Pu1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916895; x=1796521695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=Aj5pDV7+X6BxMhAdijx41qdzshfmpp+3rs2WO78NhCNSfJMynu8qI/Y9qYPuAfL6K3
         bM0HebqnWpzZegW+eWHbLu8a1Ti9wbJaB6MCebU0xw0qCDTK2zWNCKoLKC0IfLeztGg9
         1n/SxIb6qFeGGm6DRCglqqxzRB69ADAsSlCUe0Rum/X9AUaOjk93B7UXa/5Hs7STbkjf
         oiPMdeH+LqlNl9d1L6BWxFZtrGpkSAL0rgkCsOWC+g1zQWz4gQyaP2PhYlan9XJC2ShS
         Nr9WPh4xv1lQIgcYKXyRcCpvn6zBrsKOqPbWCYR2wGIK5NDy4v7C/DQhsAKDc2T5rMDe
         juhQ==
X-Forwarded-Encrypted: i=1; AL+hErEsa6J/2IEU8HfQt4RTLVeerok9l6lHrGCAVyHG+oItE1iOyaS+KiRkGZZCpWYlmmxCk/JuiYJJOHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TtSxqXznJYDCKTzUWe8jLSwKUs/noC8L8tZc1r+9Y054LPu6t
	VbI1LeSjOnw8qzUgWKfmXkxT2XiLiyTIawA8Tn76uqg8NMsny8pM2/e3
X-Gm-Gg: AZFdTZclgXDmsIJ2c/beXGUGGtkUvmiZfQo3h+JSHOKZhnRzgTkMuS9J1o3igzVo7ai
	XoXISJr4wA0/bJxgsv68+V7VYPnhW6r5D9L3l9jb7KVyjdjgsiBNPUmVpOihkEye+AQhtXcnCpp
	T1qaH+xbabk8uak1tgrSN8i3P0wKC9Z6P/MOtqSOrvaDWg99MXoIR/wkkC3pgc4x2FlBFm79t8W
	yLQsAHBpeIpgfSFuzL0SFs0Nb/j5gJu/nUmE2dOwAKxkOr96GeZY1fapJ7Qx9F4e4jXLVkEST/v
	BC9pCNdndiP75Rf8Ix6qM5QZZI7zpRQBPs2RH2CtW91UIIAWMl5XVcmvWPxPHtvQd4IiHvyneGr
	4TiGfViim0nw/V1OsEE3SDU/KjVYd7z2SGtfdR3kM6he/tqrs8DLoLmjVp23rqAJ4GI3Rp+mtaK
	Uakgz/Jwa62oVDSfRSu/ovwSk+eNtldJmAP0eMwCZeEP2Os/l5cY7KNAgcUfEKGLCuYuPvQ6QpW
	f3L3sdWY0hZek3x1b7qmUuGqIIZXeUj1ytwYNyON3oz2aCjz0RzybWUVJRADKaH6J7I0jI0qUou
	sPgmwcvpJiRV7WlWsj/uwxt3vecZY2Qa+SwTDX9k6Q==
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr21212141eec.15.1795916895248;
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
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
Subject: [PATCH linux-next 13/33] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:25 +0900
Message-ID: <20261129014745.3375923-14-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.0

