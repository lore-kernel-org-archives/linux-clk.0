Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916882;
	b=sRBeZWT+u2xDqFivCT98mIW0gZsNwcJJwgoh2JkedLS8wv5eZTqVr5Ag4JV2iAnV/Bjh
	 mjzvLhtuJZZiTeThqKJLv/TGTq7pvoeeLtlrIWRQZWGoO1cSDUJk3j6So0cu/ImQnLQJN
	 0wwNUxGRHq42bTvZu5IAQvkFDyHQWT7zvej8suz4B/SgA5Rm3KuKDqPFC77usg9P3J+jt
	 eCMUffZ3i7WerPIQltMWjNwgGPjyIBwNVl7D9swHt7LImcEiwtQrJZQz2ibkjp820yVU8
	 7NTTzSd231Tqvlyt3BapL+yOmjL855mWjRt7CUbSFPP0SXfUDbt+yHj2qnC24y9MBnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
	b=grU+6OL8vtHFtdNSOVmRHpVOEu2rSqCdWypZAT4TGuuBasz+kQcXu102mM8nKNdn7Mld
	 JwyDji8dtpkRH+b00DGJJQ8Odxx7ZIgXNuV5mg3VKDIdSRrQE0rEuZRg1ET6JWvG0WXMi
	 RHonRc5FuaRKnccJcvGpMVepTNoGcTbj90jhF//17N+0b9zxrv10we8Y4685UIPZzqwRX
	 SJ8k9YJc7Qt4Gk/jzFtgtIgIZpSZGyKJxRZ03bON2o6L1e52/LB2OowzJImPSBm7zuF7B
	 qEzzFRGUJ3DAm49AznVDGCoPuBClJrhC2m37XPZj+SKUH27R2FdggpdOCAQSJPc/VRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1p1Sq7x;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443C1606A330
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443C1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1p1Sq7x
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so13393079eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916881; x=1796521681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=y1p1Sq7xt62CmQVs4C7UxQdb6GGFzztE0i96ly92xzeRmMvy5HPk6I/5IdyvzO8kkp
         xUnku2tN28sxwdQWVNnvmeh6CVLzVWG+lgr2zlJqObS4aeI/cl/ai85d4GS/2Y5dhs+W
         wFWwcAAS+JRT6btyfcouxWN4gubiqikGATSNlCB6SpIciHjmLNN9saiPtWlQhuS749cw
         CF0FoDiiRwHVbewmK0+XGJs+wqR9WcTIFW8HQ+PGWPOYCQYn+oYihs9Q1xB+XA/zOBq6
         o4UJ6kcoWYVnFq35exRhVsfumXVswnGOVwETFz20oFSi+FqIprEAt8u9jADpXaCipTKM
         56tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916881; x=1796521681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=rjXeKcnQIDJUCRS8wiaTdw8S1Eh+bQOfq/DMTe1X2Ifc9jxLqwSuEzM4BgF4yrO9ij
         tWHJRqKA10CJTihdCWHwk3k3dHi2KSbg+t0Rbke0wOqQfKZ2VRAM5qmR9sMXBXhI0fCC
         PqPyRGLnQYyAtDcG64JXMqxZjkk3C2I6Lb5U4WpXVukZoW/T2UJOp+CGIzz2uttgHXrN
         dyHiO2V8nddhtAGg5Z/qph3Y4JKLNsCaNgF80h3K5uZBc90+Wi1sNFQE5CtQm3N/6aDz
         wp/5Q/dsWtSR6bqWa4FbSTRGB0IRh0QXZCTS2HAR8T29CcdvuWHQYhbLvI8heoc8ybjH
         b6sg==
X-Forwarded-Encrypted: i=1; AL+hErHLKjuRCDHh8U9oYTsV7/cawa2RdkWQnhgdO6o+EAeUjjqgLU9njFlQxdZLIGgw1RYi6Kjq/TS7INM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hqcqLoWEdofjyCP2EUNO+xeMlvDf52TlplGKvmJjumVGxR+Dj
	knkBDA+jmDuMu8Nbh9J3Iq3B+7M06+w+Ry0nxAYV21BblbxirkelSe4C
X-Gm-Gg: AZFdTZeOOIy1pv3e4SVCqdeDFtE2zxhRejHIXSkjooPsGAIjGPC4jfopjkQk0Z5fePk
	Z+q8i+7rwOFPEOzWDNtzIJE0LthVljPczKcQXKCDsD7NfB1kRvVwsWiSoPV2jlTTCZiY8S5/+P1
	m37ugQ3IeeMdN2TWnqMfWWtY0wRMI5Mgy3iy5X+UFQcBcuxzxqYcvIvYG6ZIJu7ola6pZAZof/1
	hApH3fAsGiebkGWBeVdbUT4MZci9qWT3UFgD9ZZnobyepjP9JAWXkcCjwX+Ftmw82Mlp49d6dtc
	UnXq9CrYEXPd5djypdtJyWXD892X/Qnlg7PO1oUYIFOok7Ml91D41oT2oeLFhJp8Phio1Ieg2Pt
	PTJy9aXDscCwAAbXr6ZUkaqnDBdOvAeiE7U731ZFIm3+2SeuN2Wmq79wDdmEjKPzBdTMe6Kc7Qw
	jf6AJ5Ki6Ja/4nZIKvUGXfdIEifr6BP/ngAK9NnOq42xghRc5F8p67H3w5OXwZBo7v+Hi5ErLVI
	0vihTAMQ59LEcNRHP56Ejq4CYi8NuSxf8G0zHe658U7pqzSYOVcdpJj4yw6OG8L1FStloE7Ay1i
	0fQUK+IDsfOdZljr85Dt75B8f96ovRGKKayLRll/kA==
X-Received: by 2002:a05:693c:6010:b0:385:849b:7899 with SMTP id 5a478bee46e88-385849b7adamr33590617eec.4.1795916881308;
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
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
Subject: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock descriptors alive
Date: Sun, 29 Nov 2026 10:47:20 +0900
Message-ID: <20261129014745.3375923-9-akkun11.open@gmail.com>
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

The MT8516 clock provider uses the common probe/remove helpers.
Its remove path walks the clock descriptor arrays to unregister the
clocks, so these arrays must remain available after init memory has
been freed.

Fixes: b8390192f275 ("clk: mediatek: mt8516: Convert to platform driver and simple probe")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8516.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt8516.c b/drivers/clk/mediatek/clk-mt8516.c
index b64674559878..7933a0ad5140 100644
--- a/drivers/clk/mediatek/clk-mt8516.c
+++ b/drivers/clk/mediatek/clk-mt8516.c
@@ -20,13 +20,13 @@
 
 static DEFINE_SPINLOCK(mt8516_clk_lock);
 
-static const struct mtk_fixed_clk fixed_clks[] __initconst = {
+static const struct mtk_fixed_clk fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK_NULL, "clk_null", NULL, 0),
 	FIXED_CLK(CLK_TOP_I2S_INFRA_BCK, "i2s_infra_bck", "clk_null", 26000000),
 	FIXED_CLK(CLK_TOP_MEMPLL, "mempll", "clk26m", 800000000),
 };
 
-static const struct mtk_fixed_factor top_divs[] __initconst = {
+static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_DMPLL, "dmpll_ck", "mempll", 1, 1),
 	FACTOR(CLK_TOP_MAINPLL_D2, "mainpll_d2", "mainpll", 1, 2),
 	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
@@ -360,7 +360,7 @@ static const char * const nfiecc_parents[] __initconst = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
@@ -453,7 +453,7 @@ static const char * const ifr_i2c0_parents[] __initconst = {
 	"rg_i2c"
 };
 
-static const struct mtk_composite ifr_muxes[] __initconst = {
+static const struct mtk_composite ifr_muxes[] = {
 	MUX(CLK_IFR_MUX1_SEL, "ifr_mux1_sel", ifr_mux1_parents, 0x000,
 		2, 2),
 	MUX(CLK_IFR_ETH_25M_SEL, "ifr_eth_25m_sel", ifr_eth_25m_parents, 0x080,
-- 
2.56.0

