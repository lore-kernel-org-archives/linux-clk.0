Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860722;
	b=rxidPoTHBnRzulmlB7mtrthkeXqeS4uO1GP94FZqE4ROGB4CpIRVPkAoNryCrE+FgnNl
	 eWnyJ8IUQ4ywjFs1SEonbDPZNnypnITV6wJJxRrO0BqqxPDKRRn06m0D2NudQ8fQmt8ZC
	 pm6OzMmkbiuqLu0Vqlv+LxZge0wA7JujwqlsWmwHBcumv3zDypu96fdEbuT/ybYgN+1Lo
	 LfuTzKUf+kW9kovuB1MIBHGQTdRQpjDtJX9W5yM0S30SI2YVcxB6t/gukNpsYPdwRlRX4
	 3a9goKA6g2Qj4NxyKCkqXy1+p639PIpWK1zDBPVcrcgtS9G677cWvbwe2igp0NP21lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
	b=OTaRMaSUvUYTIj+DshFeCI+XfQuL+oRZhUsP3/hVCFi39SzCJpvX8t1etKN7G+PeJlNN
	 f1X4oHIoUq+YS8IlR6fIKhc3g3mRx+eUGqrmk5pffNvuoqAW1iTt683l6mECDtEQWlIvw
	 RqVvKNVGiZtAXq3bLmIkD+FZj3mg9XIqbAGd3H2yAfQ5fGFYajfsZsFP4YsemklNINR8h
	 noCgsbs1/MOovo+6E1Js4lGOIYpmxbb84MEnVJK07DhyawpEXX4n74cohtSnWJpgvvMJH
	 d1syt16UKts35f7NfnP0LzGLbBqQUzz+QnCxcDDakYB2SuqM/He3XHbI9R1BnRPfWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bM3IxnTC;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF43C606A69F
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF43C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bM3IxnTC
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so8966225eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860721; x=1798465521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=bM3IxnTCOa7wkN6LG3mLcVmLKZd2jbOdnxBJ7TQYS/N7NbikbDtlOLyXEEFLuSJoR6
         AfcToneF5r76pcuBq58Jm7EeEm2Ts5eknVLBYkYAYCWWIDh6kesJnwc4OmawU2wSfE+1
         puvlG03mSPPBwDHbU6SAVWC8QQ3jQ2AjvN817oyh2pSrarqgrjhAzz+g1iTI7dvaraFq
         mLY6bMYwYO7nc80JaeTMpt3r+hUgpHSuWdezQ8nsxK9UXjV38b+AXjl4OixVsA9uy6b0
         0xAagDKd1v++niOkkHdEQ28MajwVvra9Oouy76PMn7SNb2BjQrwGiXowgJS2yQ0jNwfW
         LEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860721; x=1798465521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=OZ9xPyVDtkv9LlYtrrsMvMQD3NNhOC47GviOiF/pGxHWbCl7eDpzDbWQEwbRHZmqSw
         SMcKgGI3Rshn6xcWDCG+aZzlgI7l1cwBRNwdg54uC6+pClmOimq/jhqTw8rorbjTFHsT
         hZMtTap0e8TzYIJ3oV7HB76xOv3g7TsQ3ZXmwU8cL3xHVkrVHUY/hsEJDG2pgzUlrCjC
         Gww8Mgefq40XqvqA50wm+RzurQpJEB9G2GZjialVYlwlVeI5cRAsDnPePpOhwtXo/gky
         spcEplHWH59Z4bl2Pi3NFxDnntInR2TS38zd+XRpvZ7+5JDsJsS2yAcnnEYMWpZESTh5
         L9Kg==
X-Forwarded-Encrypted: i=1; AL+hErHsdy3BR6p0nn7Bl2LPQmkpec0D2pd/xpbR7af0gBhJVQlwuAWcoEOfes/MP78wGEEPxMjnOzrDfpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo3aE/XQdlNc5rvSRiQu5Ov/8bTuWajLKqXNKcf1LswtKz8IPT
	lGh/GR9M9UdQzSahJ4l0fsgh/K2t7PliTWeSfLiUuFz34EikLKjppryj
X-Gm-Gg: AZFdTZfNRMwX4jlYJhSSl3A//Kz0bUY5jmy/DfV537kVVY4a4GB3+YxVR67lv+Oc4ng
	a9J3JWXn4vEr8nWNuYk3qPcE77x3PUpDkJrnI2Z9UYDkzBhAuoxG6MRetCAEVI2vZmLddiz3iWT
	r1bqfbzsvy55QwcezhCA+yQRgAEkWGPv4GvhGghUm6nN1x1fuLN6wNuwwMCsauZ1/WqRpb4CvCd
	LCuTg826dQ/s7WwsSKo996mSlbl+eLPCWekvgaV+55iVq4NnS6FJalw1ZMViINiaqMCIggOLvZS
	Lyyct3JRKiAm3L6aOMWT3zjAjpsro0mVmGVXY7SvHBYahWL/nSwPaQMmhQjmoMZrs8OtqVHM1Wy
	xxrRGo8p8IQ7x1fYoEsmsj2P/SB3c5sdldMyQXVateiW831oTUGWfnvirwXZQPbUUJwYP5gkNTi
	UVByajZEXR/x4jP5qCoLwhKv/Q6Se1nEs5fIBB52cCDBKm+8vJHM8e0nvm5eD+AiM302ACTHCJ0
	61ZSPGUXwPkqLTQH+7LBUL0oRqFU18NlyM/EdfFhIpM3SfeNEp+LTXIhoEPk0qjEdK6N1ROth1/
	awM0YQWRLIJ0g8ikZeMbH1/0XcZvww/xS+WnohlUb5Tye8Emirm1iadMEZLoDo4=
X-Received: by 2002:a05:7300:72cf:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38ab4f325b4mr5380990eec.2.1797860720909;
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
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
Subject: [PATCH v2 15/18] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:59 +0900
Message-ID: <20261221134402.3672780-16-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Migrating the MT6797 topckgen, infracfg and apmixedsys clock drivers to
the common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: 2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6797.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6797.c b/drivers/clk/mediatek/clk-mt6797.c
index 1934420375e8..feffb90e1026 100644
--- a/drivers/clk/mediatek/clk-mt6797.c
+++ b/drivers/clk/mediatek/clk-mt6797.c
@@ -21,6 +21,11 @@
 
 static DEFINE_SPINLOCK(mt6797_clk_lock);
 
+static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MUX_MEM, "topck_mux_mem_dummy"),
+};
+
 static const struct mtk_fixed_factor top_fixed_divs[] = {
 	FACTOR(CLK_TOP_SYSPLL_CK, "syspll_ck", "mainpll", 1, 1),
 	FACTOR(CLK_TOP_SYSPLL_D2, "syspll_d2", "mainpll", 1, 2),
@@ -380,6 +385,8 @@ static const struct mtk_composite top_muxes[] = {
 };
 
 static const struct mtk_clk_desc topckgen_desc = {
+	.clks = top_clks,
+	.num_clks = ARRAY_SIZE(top_clks),
 	.factor_clks = top_fixed_divs,
 	.num_factor_clks = ARRAY_SIZE(top_fixed_divs),
 	.composite_clks = top_muxes,
@@ -427,6 +434,7 @@ static const struct mtk_gate_regs infra2_cg_regs = {
  * We mark them as critical as otherwise the system will hang after boot.
  */
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG0(CLK_INFRA_PMIC_TMR, "infra_pmic_tmr", "ulposc", 0),
 	GATE_ICG0(CLK_INFRA_PMIC_AP, "infra_pmic_ap", "pmicspi_sel", 1),
 	GATE_ICG0(CLK_INFRA_PMIC_MD, "infra_pmic_md", "pmicspi_sel", 2),
@@ -584,7 +592,13 @@ static const struct mtk_pll_data plls[] = {
 	    0x2B4, 4, 0x2BC, 0x2B8, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1

