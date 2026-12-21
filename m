Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860714;
	b=dE9JwH+mM/CokqEXVUcZciBOTgdwy5geijvI80V0AVjozL6IWZBid9N78f+fDJASVjw3
	 Me/jst3J+KAsRy6HJkTddo1xrFyNDBbGQiLRCKMmLv2JHlcNJP0LRkXxTHltdA/ny3hRA
	 iPLEJfS9K9UYsBnmTLGeTp2/8DNpxIssa9ZnNLMsO4GIYndbyXlGLYrBcsrhK9EvpXX4P
	 Y1irt68z1agpd8UnD8GNXdCXamevgCv9Te0Q0IK5O5bAk5mL/JibTTbpuE3szmawCZq5l
	 BDPNF3Ir3qAu4vKXvAFSPxbgk9Bo9unk1bclOsbbLeK79vw5rGSkMP6o83vxmGSCtJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
	b=FbdabvGpAQItM+NVPgAnnsSVtgexnSf7TvsfDfP0bcQTn9ECz2HnZd84Z5Y4twcN7Wk+
	 yW2BJPaOqZlf19DZlK4Fww7xo7c4TvgabCXhsyuJ+WrMrmfHzTE44txH3ZfLJtox+BfyA
	 MaQFYHMHNIx1KxS3/32lBAtTVTb8h6xBukOVUgEq6QjgSy9MkLiY3kjak0UgL46GQomzK
	 TvogOqk1eHC1y2Ds5VLg1MZI7cGA9sU+7D+kyj0Ja9p7G9GPhISMDypGDwG51H1ocz9XE
	 cqmErjqdojMas3jSZBIpKhPHHg1/GC2TF492YgA8WvOFHVqZMbWOa0oB4tPrzRe39GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDzT5AKZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A34606A691
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A34606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDzT5AKZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso159766eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860713; x=1798465513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
        b=aDzT5AKZCaw6KGzNx9G6QyBEJSw/jsmzXe2gRbhX6gNRPDavvsHMkRSGiv7oM56+XT
         PQft1tMiP7MH7BMbyjKig4GwAWKM4n+68edzymCHM9Cr4aBai4MLPdEriQB7fF0W+T7U
         Iq84zJ9RjKyVaRzrsEDLALMIggwUbH2JJLAKAj5aaYM76pXjodNXjZsJXK/CX0/H4lEi
         +GuxrOU3ONAzy06rnyqMhlaAcoWNFtLfDghUqqUglVgWlGW3dWVVloCyGsFUBVqPHtkd
         6W4z7XUcxam62dFHgcs716JTDqS0FmJ3T5l1to14TgRtQ83FQ+O1LkYMebuP0QVH6kc1
         TmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860713; x=1798465513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
        b=IB6ADGD8813QzIJZWXewlxKjELA5wTAtPhx/JLeH4VobKQyMmgP/JP5HP1Ar1YLGja
         pdbMFN8qTMg+kgh9xOksve6HkJ8lHhj3PSBPm5rTn9h/9cztn/9y8ICUaGfH98qrmybH
         I8XXd2UoWyeIRKSQbew9TLkhcLsDslO/dC3nxWEXf5+fzBIb1DWdf+HvpypxsqBS9xAm
         +kDUWlMVZqDdI6joNAJMncNP+5z61Ont1vVxn8fLi3H6cCS6WOgknq6IzZt8keSo4SU0
         ZROR0wedgxYh/jcilrbm5UrQ8m4Bw6hkFUmPICUAydNgMl31n5XyGBWfIV7upI7yzm3l
         hVuQ==
X-Forwarded-Encrypted: i=1; AL+hErFFWsbAb515Pc2svUmeVzKlk6mv1GLAPV9PTLm0pmvMTb54njU8tWLGBhAUa/8htErwjpOU7SWrFqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqOr4LmfZlm0PY+FRCEpTEZTOOoe40XSUYonGQY/vJEaqtAUO9
	BoZkmtMHofmogS91dXMUIxvIK5ytqzbZ4VFILtgnGT1KoS0QOjuMdEN1
X-Gm-Gg: AZFdTZeygLkhYpRswna9dVoCEfb7hC1ZyBlyOi/KbDBOwExnArXVpvaH6ZkjoNHjC3n
	cM5Inx/KoaMvJYiP0+q9gXX5iGIcmYSBB6bU/VBuNjpPMdSwHIHaOo1e74o7qt71zPZLkSHX+AK
	6Md8qgfE51do4/P6lKUkH0yvrAOquna7U4Pjsfyxg2Kq83sdQXhAzsqlHAjqYIIZyLtLGfgZcVb
	1FwAiD17KxCROlRQ99sRS8dZO5CRkpPRXxSix/1D7p7PqFa/0X8+fVi9FWOqkZqvjlO4t224TDu
	G2RUH/ncJv/f6zUsDGdyAB5PXy8DHpT2NqwZJoZ89rz7D8jtZcrtZYvNxS6/ulCKPwCrzTMk5ja
	tyirChZsnPH88z/ks3sV9rg/bCti4aJyR0p3F8S0WMUKPOIuV1VKtQnChfe48LN53jjX0lK09Pc
	D7RBbSCsVwZhyFh2ATG6bVoYvkX7dcpa6OiXAXd1u3MdNgriHbKjNh3yzGZ/lMm1LWGoqIo+yza
	iD4OIkXOWtjejgBTafvcSoGoenrFK5cTgYdsZZrx4WVj4r9naA9d7zW1UmuwP0mI0IknsWUosVS
	lIo6A9VChfskQX/QeUChIQ5fQt2DeV7oKbRXHgPb2YBgr0eaWVjGXsAr3m06u+I=
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr31151eec.6.1797860712845;
        Mon, 21 Dec 2026 05:45:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:12 -0800 (PST)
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
Subject: [PATCH v2 13/18] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:57 +0900
Message-ID: <20261221134402.3672780-14-akkun11.open@gmail.com>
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
2.56.1

