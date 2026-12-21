Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860710;
	b=kovPT89stTBg41ac3TaOarDi9fP8FrR60x6S8S0KrlXhmIGo6mC0Ben7sYCaQVKZcfi1
	 SImteBvgN/toWKkLao6VPgSev+Yxap4xF3skbGaclCgj/KjtcgvXxVSXVJvROPkjPzraY
	 TXMzaHyFTullue5X0gSiARfDL6HWRkRhj/HHD3wLMYmKmJuuX2ORms3xY/kKwOiXbJJJ1
	 Aw/ZAseQ9UFxq+n/lTuxwIPyUlz/m/WPsc40pKSzljj75i7c5RVVtJTUbpVL4BgeW+WoX
	 +DjVLfaeQiF1xuYmUD6rN2wz046Mtb2Oq2KZhiAm1KyatZLhGclsVDJsfi4JGN8Sl4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
	b=OZd1wsmz7r4SaxRoGEFYNvIvQ5XIlyKl69b8/GRXQaijOdpvPehrIKBvPiH3H85zoDh8
	 N7Zv9oyrc/CuMjQcSXHj7ze5CTUSb2xoGMfi/kFtzZWpy9J94wwtItE1BtneArtGmOrQd
	 ph2R4CQ/KC8wAB1QyDZyOjgY60MSI2P2oHfIpePPRUNNkWT0q6YlVTKFakrmOOG0MxE5h
	 ho+tBD6mSVNi2f6p9+7xpFFIeYGfN0LwJgmBHvf3gurCO10Sq7ME0pW53+vvjzdwtnnV4
	 xyYjACntEfiaWen+xor5ync3tlIUnTF1TUTK3zUISCSSU4vauDNKBBe5/GCbnXPw3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX1KZAAU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E20B606A69D
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E20B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX1KZAAU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so10559651eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860709; x=1798465509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=oX1KZAAUoXTVxWMfenkCHUPKp2r1aKb+ldcosdXha98qew+zrXWMKJxoOQxBguGxnh
         7fwbEZKEKi3Uq+dUR7xmTU7kimVwW5vEjslVRIEQgE8f9p4/InEr/sbsLs5DLidW+5cS
         Be8z/beX7KHcN/cXk7eQM/WUgr4akbuw4hgkWx8+TkIL4HUbZHcKlOCqISrHa9Q1VcPI
         JwIAeok6/5OD//jrt2F81Z8RT5n5FfBDZulwzs+qjdyerNQ9BTaveP7gXh9l6w3Rz8aw
         OhuZt6yZcKiq+h1X4i7+csg9WSLX4VfO7/Rin690R8Mdfcrbk10c26X0QMVg4czE15um
         Hm+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860709; x=1798465509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=iBh0qKJ9pRmCMAhlAN63ZOIHZmHZJiUWXg4f9csHRQYqWR1TqzTy3AUs+6lk3UyMLP
         HXkxG9aS7WwI1X9K/0t6/ebF1fq31K1+8pt72PonNIG0UQgzpDNLQuLg3/+vK+O4Vepx
         H/Ie/ryb7As7M4dJZnW27lgwQgVs1p/cfWU4v1hhdpu3Vbj19qMSrBES2O5PLFk5KVDU
         48fimUPYiWUQDdpbyYs2aC5KcRYfSWdW2b/puqSAwX7xh/jXAqXQW76MBcvbTs63JWik
         2Vvfe0m1KrCh8dFw14sPSuj3LeE0t3j9G2TmHft7VuaEssAhFOF4J6h3HGwcQpBJhmxt
         K3rw==
X-Forwarded-Encrypted: i=1; AL+hErHmq2H8Qgz/sg6hfQj8vQSOI+1OzwpYfWW30+DDnlLXG9IIkbh9wfrVl2Mr2Yl4t61UXOb1PNU9Szc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQkfrTdFgZfoMi2Y49qag/0cPr10m+8NG9bes+wx8Xj6IJhALI
	/IofaI7lJP9tRGlrlzH0jKtuFrEhMaf7NNbDcHgNLIWkCGT+2JpApnlp
X-Gm-Gg: AZFdTZeuvZUthSF5Xx8jiA+TUp4e18zRXsDg+fAfmYAQwh+2nzZ28MsHQuWTeKJ8xyB
	E9Tl7aqLe6+efQUe2zF3vZKjt7IJ3GF3of8hYdz/1puJ9mxAh1REZZX3J2N26sCzGdx+oKQkYPC
	6hVkvhb8uXiDGXDOWWDHmDBlCWlUTGbJkWD4IeBb+hwd6WE9Ug9ghvwhC13RodPzmmXuBV35IfC
	QFlGfwDaH5CK19BwnnXwgfU/tyvn92KO6uHpFSUP0WuIT7S8afVloCqTy0ovWlM+Iojwcebdftl
	qwiIZs11tt8YocXyFTXKESm1c0yjeR10mS8TZx23wcopKu7yE91Bb3Lfa6iAq4WNv5fA6+jEixa
	WF2/0QvXSwYdUMgaeWC/Txd1JJMiNUs7dR5uhEmqcMDHOFEC2M5pQSR+GM2ID2FvQBIOMTevcIS
	5QLkPBIch/ZG5+v1tC3wtbu4BOtPHHl9ucuckvOzHYyFrq1ZWo8Ayg4QKCEPDTg5xdqrYk/iggq
	2XiFi/MWb3+38LxhvCdJKaPVUPkaKlPN7T4y0FaJTJMoptlFx5+IO1a8JWyvCq8TLpp2r8dOPCH
	ANJQICM9kOG854YvEXLc6zmVjAC5g2XipS11t3/6XqHAH7AXm4M9ueIXvYWGv5g=
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr4861904eec.20.1797860708652;
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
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
Subject: [PATCH v2 12/18] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Mon, 21 Dec 2026 22:43:56 +0900
Message-ID: <20261221134402.3672780-13-akkun11.open@gmail.com>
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

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.1

