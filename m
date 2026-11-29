Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916929;
	b=cmTDcTPzFH3ZNV09d/p4qSFEOpyLI1jQApvXE5ZQoxCEnLixOXm09UJSX98Ottn9cOfP
	 xbrUbAHPTvM1LRBTRFdXaBPn7i9tUCUg50BUV0RWps0kkCrbnGMmEiNqX+fWdnvgTA7qM
	 59CI9jekYpJnprCC8jY/Z3a9CIJGeHMdaPDrgy9kqIEzsB9E8Ev3rNKOSeoaxaJKByEfc
	 WuKX39jQlOnqbcCbyZ1GrHgXjIpwyhhZazXNgqKSvXO7I39TztyFI85rN59qmUB2H7/l9
	 jwkd+dfAnH1olRy+/dVqqTEy8vWZmiFetcya0QK1H4cGVMaL9CTy1tuPS0c6lMqXTvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
	b=yutMKVa0Mg4w+AjbEFrkYbb31GdFRlmqMp9q2OlqPMLo/J3Xe6eTDbRs2UkjO/VS28iV
	 QOQn769xnRSFI9igAO1bo5MaP4NCcYVn5tRsonP+auXcOr/Dt2yL4vdesZa2mDYM3iX9y
	 7R1qv0BZv9gRcS66314dpVDtPEgfRMBkX8siJ6jsPYTaSEF/z7IIqTHv7d1j/nq+dOMbV
	 7uBLgoKaOgbYB9nDSf5YipbevXHB1kTeR5/QLkY3l8FIJMbAuPH3/GulQzz/OvYsdyPOd
	 9MpMXpgfymyV0e6NHiiIUsYQgPSkgWlqjzzKE5ltWOqYd5c+WFZ7du49x9uG04Yh+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT6zikMX;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3696C606A332
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3696C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT6zikMX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so13295055eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916928; x=1796521728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=RT6zikMXfVVljN/S+CqsK6JTzKWW9skeMXK8Xcubg7XYRJWFXqdqNNH4PQhkIzoIPX
         Vd17Wm3tspa4JrmkZaK3m7TaNHr7P4lidluBAjf4C6lpRTIBjuMTCSVpakyn+wvqpmHa
         wCdf3CcJyqV/rIXFdsCEtMK9RLi8H5/D1SsGyswecI1NvOmLrg/cPVb4JFhQJnx8vy9S
         gdSE+XiLslq9w+9BHzhLgRb7S255/YpG2Sg5ETkgJV8qdKKv6eMw5xzgdt67PwLUpP4R
         BrST+K0hq+kt1q+eXr/ksygc8e7LJ0m+/MBQMyJQRxf/9QgLFpMEIs0OSEYn/sJYnzHu
         YwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916928; x=1796521728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=RGQ1FymR3sMygO83b7HbL3OJTHEMZDb3ilJOf5J2/l05MlXxEx7nNGfH2xyBCsZ01X
         VxDx3f6E/J8sIeZAzDY5e6pSPKGqoIYviyx1ZUJSy4p5dj/VlXF3Ih1g68E/s4pw0Bve
         iiulEl8g47XUkR3bgOuH+TvVmztJ/MWamMHmrw4t6F45UOueHPwR+SiOkKDy52wmL9MI
         pDwnAMeAp1F/eMBHOZ1MWcWUWFDI/jr2idBVDyWQ0MfCzzdcMq1T7wDjTX4T3SefJolQ
         7bGdI9O5dseTizACrXzmhJJ3/Rx9ykF3C2LdD4RIgys3KGyO37xGkW+dG152eZRPuGKk
         AV4w==
X-Forwarded-Encrypted: i=1; AL+hErEsnhOqAStDiCLMxBfUJyYl8PQ07jZDUUWUPv1rDBC2mziMyUPUDSffA5nyYyaMO00ZvMGgIiU7zWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/toHbxYNTqVxW6FG84pzy6fFhR0gz1sAHN6VV5eTqbrzGKW61M
	usQs1i8/BjjUXro31zkGP/25d8HcA2eEAeMI3iVlFMnlPODA5nZej6Pn
X-Gm-Gg: AZFdTZdRNesjhRpE4ykIkLKwhT546TKwvNTFS3qo6M+9+Hq0H/58I/vm6YtYxZPAp2O
	fRmN10IIlbuqGQeucPdXl2sPTL89y0nOyr4YwCj5s2+R1c36eA4X9WHlkGfk6GTKYLiVyJM9gol
	G9mCx6VSNtGYW4QKV3S3n3Bnu4dgdr1jfOIlsHa4MOEO79oSLi/nfNfOMLppvBrbkgXQgqgSsC6
	CmAz30Uxegn76ERPf0Zs63Wk/3vJ0HCt+5usiu8LJJ9XMqyqqHVGpzaKHziaMMO6Z+EXDORGCHl
	3TMMbcNJBT/noJ07cRBFwQBCzj1/E6Tsd6J8pSDFcCu5f1Ui3wfDkkJi9zE+O8MJCc+Yr8FQLQ2
	bWdHneMcjVkaPvVhJj2SB1rQzl1aaAJxDXJKF9CVnT+oaL1nrZN2hdE8F5Bk7L+aIKHt+wL41Dd
	NHXIQhvkt3DfrlDidbUzy7+9ObO9L1BC8o8g2EJUIyR1BE5BaQfUakBCv6/o+yOLs65n2GzqaNv
	F+K5MafHG6hm6IKtetCzjerN9SlpDHYXNeE9FJ+G+yNxCqEB+zpVHZYboo0wT7kIH0jK1m+k3C3
	gJxdarJduM+fEDDmi8D0mhnvcQn8ij1kNQP5WvSyOvSyi83GYCfU7C2to+rxV44=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr32141325eec.35.1795916928419;
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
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
Subject: [PATCH linux-next 25/33] dt-bindings: clock: mt8167: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:37 +0900
Message-ID: <20261129014745.3375923-26-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- MT8167_CLK_APMIXED_NR_CLK
- MT8167_CLK_TOP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8167-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt8167-clk.h b/include/dt-bindings/clock/mt8167-clk.h
index a96158edd817..527186fc592b 100644
--- a/include/dt-bindings/clock/mt8167-clk.h
+++ b/include/dt-bindings/clock/mt8167-clk.h
@@ -17,7 +17,6 @@
 #define CLK_APMIXED_TVDPLL		(CLK_APMIXED_NR_CLK + 0)
 #define CLK_APMIXED_LVDSPLL		(CLK_APMIXED_NR_CLK + 1)
 #define CLK_APMIXED_HDMI_REF		(CLK_APMIXED_NR_CLK + 2)
-#define MT8167_CLK_APMIXED_NR_CLK	(CLK_APMIXED_NR_CLK + 3)
 
 /* TOPCKGEN */
 
@@ -64,7 +63,6 @@
 #define CLK_TOP_DPI1_MM_SEL		(CLK_TOP_NR_CLK + 40)
 #define CLK_TOP_AXI_MFG_IN_SEL		(CLK_TOP_NR_CLK + 41)
 #define CLK_TOP_SLOW_MFG_SEL		(CLK_TOP_NR_CLK + 42)
-#define MT8167_CLK_TOP_NR_CLK		(CLK_TOP_NR_CLK + 43)
 
 /* MFGCFG */
 
@@ -72,7 +70,6 @@
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MMSYS */
 
@@ -110,7 +107,6 @@
 #define CLK_MM_HDMI_SPDIF		31
 #define CLK_MM_HDMI_ADSP_BCK		32
 #define CLK_MM_HDMI_PLL			33
-#define CLK_MM_NR_CLK			34
 
 /* IMGSYS */
 
@@ -120,12 +116,10 @@
 #define CLK_IMG_SEN_TG			3
 #define CLK_IMG_SEN_CAM			4
 #define CLK_IMG_VENC			5
-#define CLK_IMG_NR_CLK			6
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 #endif /* _DT_BINDINGS_CLK_MT8167_H */
-- 
2.56.0

