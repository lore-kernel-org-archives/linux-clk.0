Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916891;
	b=uzgOXPe6q2hp/w6q5bg+AkFd+qpXg3gusyWQQBLH+88ObeNUpX68AQICOIz8PX6A59m7
	 65WzPAcgQHUxiXl3pEdJg8j1FcSpwllk0wflOo2/iz4VYlD0lQWj/nWLO3SD6IEgnTBAW
	 mPEQV/K0z3aDocHSuIliWtwlFCXJ9WzYH4YppZeoI4o0+n0Ko8eSDdJMwX9IKHLGMVVUX
	 o8V47Gfw1tB1qQr/DBeXfhQVUdF607Eg7HoN8sOstSunX/yudAtoGqjUK80/iwurOQm+h
	 Gai24be2GGhSkCE5HD4REFIT4eoBmBUFPOES5Di91P5UWECO+THw+FlE2HWwYk910mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
	b=zcBNuW/atPtcOuR33WvfjpMKSdEORWcniiS8e4rh+OTAeCcjhCB2ers82hpK7UV7hRHo
	 DxuMvlU9hdppNuZnNtsu9ly/P6Y40f3jDdewd9wLL0wU3Jkjge+SVcjPZ25F6macOAB5H
	 CQ1EY57hX3rs4fX/ewVZ88gXSQslzGAR2C1VGBBv3Et4fOXh0wkMxkI2zq21ogMycs01M
	 htqdhO6utpCRVAqYLzErC/RJYvs13BLw/XarowfKyxixq8mDYLsAGVHtjmWBUQmUpDgvc
	 C02YidLP3LnU39Rv9wgFI22iyxsMty4PQuCSL47XeRH973ZPhkHZa03agTL+z/jHktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrXvoNzo;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B365E606A330
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B365E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrXvoNzo
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-380c28f9e35so10179744eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916890; x=1796521690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=jrXvoNzowVucd24r5R4OPUXlyL+FOitcq0q3dEoZBT/lfT+hCsNOklpmuZyOFqSH2e
         Rnwlhs4/oAYibK5DegZmdeJ+6BO+h4xiogrUbjKKw6197nHpyDZiaxqzaCpsLSL+yqKC
         GJiD3BecVLBPZpoRIa7O5C0sKo7HuTzb9yuYsfp978u41DmoYW9EF7qzHLjfsBCwxAYq
         U8X6SOcvyoFSeiooeQYs6cHocLZ8i1gKhQ4twy7zsXQHOtrPS8tjzMsUviZqCJ7S3JWu
         s/TSjbglRW8Swc/Rlo8kl70gcl4WOZSO2NMNc2AawuIZMyc3PYYqMZKRssz7k54lqdch
         68sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916890; x=1796521690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=zxnLT+IAoxB4z+ZHAwyMEGC1QVcxHq46vWw/+9Lb3doVWRYJwycagpWrSjmKNN1m2i
         Xr6GATfOWxY78k2pLsiOAv5nn1kLSKym57on1MP3rjUCmIfRUR/ESAxBNPjGD9E/kxbG
         YIQllaiix4uWPxYPxdeKqq8rVT1kM6Ha//jyNjVaELfrpfbYRcRv1M0vk6iAbtXffy3K
         CFSft5lqWNJzCE8MJI0TLAGfRcNWkjPlr8VJQy9oYfNQsyt38O1uoS9KqImiXdfdcZNS
         wpy1sB5TVZvpl9qMjl1X7OvX2kE+gnBEQs1X0C+qzcdBE9E3oDq6jVR1Z7ZyDpOkvBaP
         SxXQ==
X-Forwarded-Encrypted: i=1; AL+hErFP0BsdCcEN8gJmPxihTZX/eRClujDke3eoov5Mq6j4//MfD2yrPaAM5mzv/HNxJsf5wa63AiyvStI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CfyTAIwL88/bvtTijwTSbU/F1QjoiKZ9ni36Uf9+9f3z5eKtl
	BUGZxx0FVXqTJ5s5nsf45i9mohUGAo/IKg4b2zQ7R5E3eXvVGDh5KN1k
X-Gm-Gg: AZFdTZe/5v3g/WIpXSSByofezAXPxkU+RtFLEI28AwOwFBQl1/KEGaRals+OHOyEXSJ
	fF/CRZRVPqiOGrdLQVWOKQ9Jc+3FlJNBsIK2nquv5JmQ3qn5jvBWsOrboCGrZ5QolTZD0wGqqtu
	qNRA2WpRch2+e6PUC9CHi6n5j7LNdhpMPLjEgTO0vIxsoNw7YPMMcReQC0ifRG4iqQKu370CH/o
	Wmn6TgILVYkXYVOZFRND46V1XMuIZUnIV3TUBgiZYX4xRhbSalw7QLmHLbf7goIwOk9PODtqlDI
	PuhVbVG5prvWBYKmGAg8vWEnTY7tgp/I4DgPimoSsYbyLGR5GRdnCCLTYhTzm9cVi2iFljVJPWi
	d1CwPRMmhMaYDuziAPczUZUJFf3kueLSi7+1FBOPhYNR0WWhs76FROMF7803+EU63WCKmCdcf99
	EQsUSmriLhwr7jrvBbu8FxZSibId27Dqq+q//Irzo/5FcI+C82b+tdlqCrRzBiZkoMRzY7RlbwF
	mjxNk9yu2RZFUdQj3M9TjwPe+GuNbiVooIHztw9HbKK1qlOGLjLaeHkc3LcqU5wS4WtHty+Y9//
	bDxQp8eElS9djn09TmoF2O0LCGEz13QLdDAOebDHPQ==
X-Received: by 2002:a05:7301:182e:b0:386:1901:d994 with SMTP id 5a478bee46e88-3861901db11mr26572854eec.5.1795916889751;
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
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
Subject: [PATCH linux-next 11/33] clk: mediatek: Fix MT6779 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:23 +0900
Message-ID: <20261129014745.3375923-12-akkun11.open@gmail.com>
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

Migrating the MT6779 topckgen and apmixedsys clock drivers to the
common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: fea303572802 ("clk: mediatek: mt6779: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6779.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6779.c b/drivers/clk/mediatek/clk-mt6779.c
index 45a9e5693658..61c23e1148b7 100644
--- a/drivers/clk/mediatek/clk-mt6779.c
+++ b/drivers/clk/mediatek/clk-mt6779.c
@@ -17,6 +17,12 @@
 
 static DEFINE_SPINLOCK(mt6779_clk_lock);
 
+static const struct mtk_gate topck_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MSDC30_2, "topck_msdc30_2_dummy"),
+	GATE_DUMMY(CLK_TOP_PMICSPI, "topck_pmicspi_dummy"),
+};
+
 static const struct mtk_fixed_clk top_fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK26M, "f_f26m_ck", "clk26m", 26000000),
 };
@@ -1114,6 +1120,8 @@ static const struct mtk_gate_regs apmixed_cg_regs = {
  * apmixed_appll26m is the toppest clock gate of all PLLs.
  */
 static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+	GATE_DUMMY(CLK_APMIXED_ARMPLL_BB, "apmixed_armpll_bb_dummy"),
 	GATE_APMIXED(CLK_APMIXED_SSUSB26M, "apmixed_ssusb26m",
 		     "f_f26m_ck", 4),
 	GATE_APMIXED_FLAGS(CLK_APMIXED_APPLL26M, "apmixed_appll26m",
@@ -1218,6 +1226,8 @@ static const struct mtk_clk_desc apmixed_desc = {
 };
 
 static const struct mtk_clk_desc topck_desc = {
+	.clks = topck_clks,
+	.num_clks = ARRAY_SIZE(topck_clks),
 	.fixed_clks = top_fixed_clks,
 	.num_fixed_clks = ARRAY_SIZE(top_fixed_clks),
 	.factor_clks = top_divs,
-- 
2.56.0

