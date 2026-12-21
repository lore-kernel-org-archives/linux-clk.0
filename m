Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860718;
	b=aLoeBqKf4kWg++nUS5GCTm1a+3Gy7k4Grl0U0oMmM6gx8R5J/sY/eoFDnj8arQ/LnqiT
	 jvVOdWLVlTkdLq1zPj2N81vavS9lh9nv17Fg5eUGPJ35HVyA3PMT1eaWUlDtn8e5HQw8D
	 fm4G/ums6Oru9oIsxKLXb26C+DnfmsCa+1zkGAuJPZlOdSoTQWdNtUXyxH/FjKE+TA+gb
	 RTjGoIaCZjlqhOdzfCVPLZwi9rYekvrih4od2g9iWaBZE0vR1txUIzxmWJFKhc51YZ/A7
	 B7fBLISkgDE8gcepOrA3PAtva+MVHfYI+RrkcYo1dWiz+fhsIhlmrGJcdSXyGFO5LNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
	b=Rr4eJ97xlo01wro/kAvjVrJeobzr93VK7HUcA4BxOcFO362qY3fHIJgqMWCM+dG4cuog
	 dkIx5DFsmqETY0giA+QWH89b6qbhAfljeByniqxVBeLhGP5LGJLLpDPoibtus+w9B0rmy
	 wruEDYh1NPjDH/v876gQkV4ECco549Zc0+gSjGDhQGPi5BmGRhPLIa2e+M3sR0W86IdOS
	 Vi56oc+cES5CRNIPmTqCqc8RgjsK6JX0wc4bgbhQ4Gz3U5sEMkrm5Yi0e4UlMNY38xCaO
	 5SyeUiE1LEpEETx5GnyO6eTetU1dvKMM/UhbRpmfP3dJUWWfdnhWVqCUzsMXoSFDcmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gi2SMJLn;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6800C606A68D
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6800C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gi2SMJLn
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab5b0184aso3051673eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860717; x=1798465517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
        b=gi2SMJLnEsPLvgfyhvpooLumUmnUrTqgO6ySV/bwvOlH9qoODbzxhv1FwyeIDEFpX5
         M5PoNtMkeEpVi4fDaHN5C9qq8BXjU5uwvhCNZTQG+qx1ZsbHvBCQoJb7l+Hw+Refmins
         CCrgku4IbhpC4QT4VIEexl/lCowd9zRDlY32e4Vo8SdTo6pLsUXh/ET+ARdiwRrpzwLd
         tZKmetzWHt7T5h0e7z16R+2Ipo1okP+2FnXiNe2lSSUOVHqZ44vGur523M8BPB9qDQ/c
         x8+ziWw5m7aV5IFVf8UK1ui3xo47o53wNLnnpdWDl4cmxTBDkP8+k8emGunKp8bQpF2V
         IfdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860717; x=1798465517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
        b=FtdTzdztgnsGa9nCyvsgt+ZvNZiCkV8vSp1EzUYEjPgCug34yffjP/3ZCgmjffgVCv
         4u6asHn03gJT9ozSL4D/VHWSExbDGD6T8od/PwSrp4UX56f+I3hNemRkRto87KsoviPA
         JDtVKcscqL7FUQdnT22g323Q1dBKRLbQFY+EXD22pTIoSYNHgiZ1NkhUUXGSVv4Lz/nD
         MKXgviIFdfAXGcBPRkx2sIFo/Y1KII3HQZSmWg6se1SoVSaVxN1QDpqhEI3Q61g+mX5D
         xlorf2b8HaCn/A48xJPR+LcdSk+LiXtCCVIZnQOeRT3vty5zKzjkR/rU6LR5vEr5ySu1
         oL2w==
X-Forwarded-Encrypted: i=1; AL+hErHyL2QoV5fOSMKoqyMmwBBSwxXanhkp27Bz1hnojKTUEbcstVLDfBRRnvmWUmzRoT6Bv47If4bzHtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/RrtRHVeB/KWknQ8vGz9/8XOntTMihqBpaak9pG/wFq56uE3F
	fyAyE8EVZ3Cy5k81/5ojyLKYQ3nMa2clvLsS74j6EDRQoaycId/+OYK7
X-Gm-Gg: AZFdTZdMJuh6s59Z6jWylVL7cWDUxdYWDku5Xgd2wkS8Vhz2QmrOxnrd6+alxw38Lwq
	PguW9ExedaxZi6qaAIYu8iUFOfQ6rFkbdCzyUKKSM+7VVeQmnr4mey4iaunynb1U+7SWafnr0eY
	2G9CB9HPX0GB1ZINpmnUze6EtdWSncxJHBuTSAaAg8qx6qnGHDQkribp7uIDOce31547b6/ahP/
	/6rFtCSpxcuK0aTDXgu2Bt8ejucZjHUE09VBGulE/IA01hP2D5gp1ZRtquyQ6uwPV6eTV7r8dcF
	kGJQOeiL6qlaw13f7owvS5HQsQlXWfXRDiLik3bSKCNTWtzN8s6XA5gqoowIH3E4ZJe8enW9wm6
	LTZwvaB075v7Z2bp6nYyG1qUwB7h7JnZrA5ijMxarW0SbmCp9G8hdzTxjstXuTg/ym5JTvnsiPG
	YKQQGgPs5WdxiW7lVyVuQp/IYOP8skBC+jc8e3O9XCrpaaP1I/sAXQixfG8Ruouzk3qGSakTvFV
	f0P8zs2ETMY9V4d8GYKrOOBXzocTLQh1KGFw3/e8OOhEvK22WYna37Dee+oN0RLiy/VEz7KO2oX
	3t9vtODeHbYRZlBvr0T/PKrnrwZ8A+HemgngQ4SPW1SrX8TWMZH1oOTvlIWUY6gjBw7SH79oeiY
	aIYL4xKUV
X-Received: by 2002:a05:7300:72c5:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a9a0b670dmr11183354eec.30.1797860717342;
        Mon, 21 Dec 2026 05:45:17 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:17 -0800 (PST)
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
Subject: [PATCH v2 14/18] clk: mediatek: Fix MT6779 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:58 +0900
Message-ID: <20261221134402.3672780-15-akkun11.open@gmail.com>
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
2.56.1

