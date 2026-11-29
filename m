Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916888;
	b=Vfr/8MgSb8PjeQ44PHdIza/C4jZ30iY/U9Rh2xUy9RTmnDlkQeFzpVPfYxeRWrnRZ22I
	 1Zj9Euea5gtTMEcBHo3EFUfMgnfBwLOd1ZA1T1S55nF60rwdN03kRGBr2sS+F01MVl25U
	 qVGWjnYtf+T0KHA5oNQxJG8L+710RuTt7c8NtZWimljMsRXeOM8CRgdBmTV9QOBFNzH4G
	 BuRdZ5cCl6kY+5NF23fCTQo/rWEK1fPX010x7g1AvTt+neoPUdM3OnW3mEZYSDgZw5Kwq
	 vmNQVv/qdv6ezkW2PryRIk9yEsYWCCioFA5n0kS3Wuh/gGFE+mAUjfGAK0O6GSLUHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
	b=Ln8/rCglpcXx66mjl1KGJNCdIljRFhUIr2XWOt5pI5VBVVFfhMdjQIDI+bpEk6Ja9CpR
	 iZrmrqW9y2tqW7SkXpV0wfE+vVjb8y3FwsGwtg1UFRYZja078mOQXdQpYlrtqPGY0sCbV
	 a9FSJyBNGy6fTewdcqPaHr1r5zmnKNMa8nzubvAaAgzf1bI4QnggLDpdGVA2hCbBzhMHk
	 J3vcyyFGZeyLI9vCnJt1/1U64Y4wYIob1MP6kRP4qQkO+91SRubMYts5HydE783HC2bW8
	 H37jJeEkn+ceRWgYhLgrj18l3wWz/P6bk30sbVrJLHb4fA/S4AxZuZ7EkZOoWweA9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEXHZuih;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD913606A323
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD913606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEXHZuih
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so8727488eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916887; x=1796521687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=aEXHZuihUgEGA0RiOYFLAMd/kgJAq4YYp7g3kSKRbGmVm4JgMhviQMEx9LMKkoXV0C
         5YAqbhaT1fIU9+ofG1/ZWOLzyXhxrf4wcZ/W2aarBP2AV1IJYZQdti9FYOyLajrUA0EB
         sr14jZqj06vFhytehcpUReV+h+wdtM6PO/HIy/gcLdlYwHq/DlK+Zqq7tJkzBje89FKC
         QlI7Xu3LYe1ix2bMMr6zLlpcIUMgQrQ5ZN93W8FV16/B35Ra/4YD4Upjhx1pJzTybY/c
         4I+N/QJRXCbPTDNlvAeL7b7c2HGM4rgCFiNDQ0bPXFxR6hfF3AZtdaUgfYq2VZG6C15w
         IPlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916887; x=1796521687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=uiK15qkY0TRob6XdEBifGUpsL2HYhhB23fAsJQyNJKlIkp4MSbb0BduLYB+tB9OKbe
         w13+wKMKPxeeFr7ObrpquqdbabRGwuCRHX+52NMb/vjuVgyCdkApModfaLvIqE3i9A8t
         e9anSfrrg7sV3DZ8oo5TynNGe+PaeJbbRfc26zDU6HE2mGd18iTvJW1U7vb/EvogoJrP
         CMPCJfS4w8vByGRIFd9ZkwODKT6uWUlkrQuv7VPzsPZm8x6TmOPUsjQK2xYc0BbD7mkQ
         CkRoTeQ97/jGP84NvT2Cmm+J7Y4NxLSN+6w6MfXTIQfg1W8/hs7XtvHdZ1z9ffSbmj2a
         3YuQ==
X-Forwarded-Encrypted: i=1; AL+hErE+rjFSdBDHKYanoFrqsIaW7bxEvSiJnw4PDHVhojfbnkCv5OcpKmk12pIzdLzIM6LS2WN651Ehjxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7iH5tnGOotogKiVRzEzIUTsnXeu6KFX2Wuny7YthIB+bfuU3k
	yF5nHnolLm6ST6MeoB4Q0twpVuVFDodtStTw8yVkBspTzhiQjJD+mSJ8
X-Gm-Gg: AZFdTZdJYS/aO9FLlIHI2iuOjx0jPtBkdeODyE+9OsmODxT0efEHcQLf8eMu/8wjuhA
	IPkklcuKMWl7psYHB9RwNS6qNwdmeXVFbAO9SD46mdPvNzAH9BBRygNjV1D4k7qY/9i+K/cLxE9
	DI/A+u2b/fN/Hx2F1pafewQCek+CZI+bxI0jaAn18t/eqGTExc5Lfjzsetf51w3wDyVV04hf/LO
	bOkyJF4QoJDYV4A/orYFG0GdgfPVp2qGf53skRX/QGsJ6f5WVaDRNcnkD6a6Zs83ygA+oVYRSvb
	pn6fkG6rqxOGgYqCcK0L8MhDK2Y6i9tBMEqvOueHaLGwgiWbQe3miNWbFeMTJ/p4p5KGOGe1K/G
	dhV5njzT822Ng71eYSPsn7+dSBMfcdzGHHct5Pi2+TZ/1T/s7bsLJrQ7WidZonx7uExOAMSmnki
	hK/EQ9M6n0MbCr5cv2h8gUbXpM27Do/v2uzRRzEClD9MYGyBEps+9tlCrVjnfQ21hwSZdvJ6I00
	B0jVutFiB2HnmO1FwFgPWBlJxYC6fAFxo6zMg95Tws81Ua4YXrzvUA9N81+Qg0Mwux5FYyfc5mO
	DkdeseAvYNENAFfYklAc7oQ52cwsazXdCnRSPdaEBw==
X-Received: by 2002:a05:7301:240a:b0:386:cd71:b714 with SMTP id 5a478bee46e88-386cd71ce89mr13741108eec.35.1795916886856;
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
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
Subject: [PATCH linux-next 10/33] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:22 +0900
Message-ID: <20261129014745.3375923-11-akkun11.open@gmail.com>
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

Migrating the MT2701 topckgen, infracfg, pericfg and apmixedsys clock
drivers to the common probe/remove helpers stopped using CLK_*_NR for
onecell data allocation, causing out-of-bounds registrations due to
missing dummy slots for ID 0.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 73df452e1cfb..0db3af1a478d 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -638,6 +638,7 @@ static const struct mtk_gate_regs top_aud_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &top_aud_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
 
 static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
 	GATE_TOP_AUD(CLK_TOP_AUD_48K_TIMING, "a1sys_hp_ck", "aud_mux1_div",
 		21),
 	GATE_TOP_AUD(CLK_TOP_AUD_44K_TIMING, "a2sys_hp_ck", "aud_mux2_div",
@@ -680,6 +681,7 @@ static const struct mtk_gate_regs infra_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &infra_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBG, "dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "smi_ck", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_QAXI_CM4, "cm4_ck", "axi_sel", 2),
@@ -742,6 +744,7 @@ static const struct mtk_gate_regs peri1_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &peri1_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate peri_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "peri_dummy"),
 	GATE_PERI0(CLK_PERI_USB0_MCU, "usb0_mcu_ck", "axi_sel", 31),
 	GATE_PERI0(CLK_PERI_ETH, "eth_ck", "clk26m", 30),
 	GATE_PERI0(CLK_PERI_SPI0, "spi0_ck", "spi0_sel", 29),
@@ -874,7 +877,13 @@ static const struct mtk_fixed_factor apmixed_fixed_divs[] = {
 	FACTOR(CLK_APMIXED_HDMI_REF, "hdmi_ref", "tvdpll", 1, 1),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = apmixed_plls,
 	.num_plls = ARRAY_SIZE(apmixed_plls),
 	.factor_clks = apmixed_fixed_divs,
-- 
2.56.0

