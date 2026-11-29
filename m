Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916932;
	b=WSxMcEb7eMZjJOd3kqSXSzGGo8b6X0fgvCNudo3zHZOd6P1XPFdB31WzTXTmHkpY8DbP
	 kE12h0hZr1l/HAiXd1zTzPBnlV1jbkGNcmoy1ndev+TcBpoRv5eohLl86xfKoe2a83g9Z
	 3pTxHTtSVXDPPIOoWFY8hy3Q1bYBZcZWwkQchJI1CwJGwI27Nf93pnGi9uIqkgn2aDfnu
	 NoJ4umP5HMj4/qY66+USgZj6Q3M0Np+kupimo4eix968baM8Q/09cA8nqE0qAgawd0CCh
	 kkp4v8B9WdEMbxcSbAl3WAoXOFSGW0X0q7y4wW7RunkOivteGn1bQ/Ln3jE0GVgUNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
	b=F9Y8Lzl0IZEpYh8qjnAAbnFFPcKz0W8waqmGbwjOiaV3VF7KW5nUkYxtt8+QEI5d8mUx
	 wbves7r1uy5qBcbuT+trQ4uSumOJrVUQV1yOFybrgNhOe95BxfNkqllqlPM2A+Qfnwzs0
	 xymAWVxkLvIkZoG6s5KE1O+Ovek/UFxQVI+zcxkK5nRE+xlCGm3RdByaeGzfOqkEYTHZR
	 LPNeTPVh4cmjAMPDi73c+LrykK4lGhJOHVIBia9dLoys6jgtpi0gPI7J5H0z7hsKZEb9U
	 5J6TYJKf4S58I5bwggA8IPhxjlZ3vfuRyl/TbBKisbzu54kzp1YYiOoE0trNfEl8C2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raYgktrY;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101ED606A32D
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raYgktrY
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3863db981d4so13184915eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916931; x=1796521731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
        b=raYgktrYKKbTuqMMZBS1w/sOdyRVpfKxNSFZ87cV1W20E+CJFxdpWCZ/GmTVPOXbUo
         Dm8QE8YrZi+F5hucZKphla9ZJHTnFWS4HkVrltRt9+utrzMQIHKW79dXP08gsd5XL/+z
         m2EkzkzmMnF9FntBGdT0gon7zANNp1Npwb9VvNPdsHbIG8sWvLyxRdSacRhtXlY9u7x9
         xyLvJbZ3IWwBMGnBlDMO6wfGgYmqucJ0pCeVCoo1RuFbplvtl+Wd/8o+wrzBlQ1mRfGb
         oJqxBbFJAxQb2InbTdHa/EACPAP2FUmdrz+MthQH+REzi8Pg9nftn64i46wD6CC57VnI
         gAYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916931; x=1796521731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
        b=XiqV6zn9g5NuxrXCCwzROxLlAf4bPkIrMDJqaFhlHagTJt5UeeoAiIPKUbs8d/+nD7
         FkSt7IUOXUEjKMmj6NBO3ktKK0OMNh87e8NCYAHY/vlVvYH9g3cU7thBkmr4swG8XctJ
         jGJIeRSwn4Yv5sLWX5pc27OxRXahxkzbCurVNI9AicA/yuZDY99itjY9kxQeIgvB7oC0
         S2HZe0ogSZu0OYVfktOvkIZvntHl5AZbCsMVqBPpFKJtdo8DUJkz1umG+Pw0yE9ffWbN
         isbrN2q37pOTRakq3zaRdHcVD+T8D+RfAJE7RciuFUIDsjP15bNiTjE0XrSycltthQtL
         +FUQ==
X-Forwarded-Encrypted: i=1; AL+hErHK6PqAW6dOlKNoZPpTJALJmfCK70oBVMtl7hLmwho2hJFT236qEPRHTox2UXbdYcvCTw2jf2XSOKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GxXgFLtaNwxrx0YjwtbxL0k/RihW7UEep6GBIOZQD7zkXd9G4
	aJOgYWzFqF2hshKYR6NSxrpioVLQLAhk2FpNVlJo7va12DU5ZdzTg9En
X-Gm-Gg: AZFdTZfIxw/yAju6FzzX0g5cz8gsru4TXemD5r4izy12FzGTJ4KjqMpjv6LCDtNmKh5
	q9jXVW5Q8MP+OGHxwjUqx13Zm0Ts7qoG4NViOA6a4rPoBJDQBw483IO2WjA7aiVssDwCOgniX1z
	wsvhzWWKytVO5LxBzzBIbwxEyWS7k6+uDjV3rQU/zuCjiLlxWH8ma8XeoH/RdCCeKt0xG7VRQWy
	8pTM94RwQeuHv1mkOLmfYf33IkjGjnmHou8zqPiUP0j7VR66m9iMjqhyJDGnxyYS//GCyovrDfS
	KH5Qv6BFesAmd2FilVfzu2rSE3U1Rifd3+8frD5B61rvJjAFg9/j/dfLpA9c8yDINSGIRQ9g+Dy
	TKsgUQhphayEHwDJKM4XsuTBbY1VRDOA/6u3g10sXysXTHuZBwkTI2013uH8OuJShU5qrXR7/3U
	d0X0b+VWGR/03cAenXFCwlSBropPoFmcEmnmxHstAVz2EqM5s8XvA/xt1svKd2QhOzunVEI9HGM
	U4/6w6SHII/iHvm2knVaNfs4n3ZuPbUtobcO1GTjhM0KTnxDF7glBsofwArOfrELCGzqsZpF9SI
	mcPrX53TNjdl0Q3kkvexVAoeofuNhH6HzafJG2EG9g==
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr19889077eec.35.1795916931181;
        Sat, 28 Nov 2026 17:48:51 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:50 -0800 (PST)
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
Subject: [PATCH linux-next 26/33] dt-bindings: clock: mt8173: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:38 +0900
Message-ID: <20261129014745.3375923-27-akkun11.open@gmail.com>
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
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_IMG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_VENCLT_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8173-clk.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/include/dt-bindings/clock/mt8173-clk.h b/include/dt-bindings/clock/mt8173-clk.h
index 89e982f771db..4fd3181122dc 100644
--- a/include/dt-bindings/clock/mt8173-clk.h
+++ b/include/dt-bindings/clock/mt8173-clk.h
@@ -149,7 +149,6 @@
 #define CLK_TOP_DSI1_DIG		139
 #define CLK_TOP_LVDS_PXL		140
 #define CLK_TOP_LVDS_CTS		141
-#define CLK_TOP_NR_CLK			142
 
 /* APMIXED_SYS */
 
@@ -187,7 +186,6 @@
 #define CLK_INFRA_CLK_13M		12
 #define CLK_INFRA_CA53SEL               13
 #define CLK_INFRA_CA72SEL               14
-#define CLK_INFRA_NR_CLK                15
 
 /* PERI_SYS */
 
@@ -230,7 +228,6 @@
 #define CLK_PERI_UART1_SEL		37
 #define CLK_PERI_UART2_SEL		38
 #define CLK_PERI_UART3_SEL		39
-#define CLK_PERI_NR_CLK			40
 
 /* IMG_SYS */
 
@@ -241,7 +238,6 @@
 #define CLK_IMG_SEN_CAM			5
 #define CLK_IMG_CAM_SV			6
 #define CLK_IMG_FD			7
-#define CLK_IMG_NR_CLK			8
 
 /* MFG_SYS */
 
@@ -304,13 +300,11 @@
 #define CLK_MM_SMI_LARB4		50
 #define CLK_MM_HDMI_HDCP		51
 #define CLK_MM_HDMI_HDCP24M		52
-#define CLK_MM_NR_CLK			53
 
 /* VDEC_SYS */
 
 #define CLK_VDEC_CKEN			1
 #define CLK_VDEC_LARB_CKEN		2
-#define CLK_VDEC_NR_CLK			3
 
 /* VENC_SYS */
 
@@ -318,12 +312,10 @@
 #define CLK_VENC_CKE1			2
 #define CLK_VENC_CKE2			3
 #define CLK_VENC_CKE3			4
-#define CLK_VENC_NR_CLK			5
 
 /* VENCLT_SYS */
 
 #define CLK_VENCLT_CKE0			1
 #define CLK_VENCLT_CKE1			2
-#define CLK_VENCLT_NR_CLK		3
 
 #endif /* _DT_BINDINGS_CLK_MT8173_H */
-- 
2.56.0

