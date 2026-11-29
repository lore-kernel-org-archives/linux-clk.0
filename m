Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916907;
	b=vlFY7p3ekwVJFUHUr+a5Kbf4GH10jg3c84o4RiVakuV3hQmvz6ACABJgQBH/DN64uDNr
	 9SxuMoG3jAaphmQcQB4xiXQl7NZLJd6qZc278Rlkf+WlqKr857WaZUr8AjqiBzNdtk2m5
	 +f8ewao0JkI5NDJR9osNuKKVpnuREJpTTrtyrR2odMfWg77DI5Wv4LDHjiu36PBUAnsZv
	 blszR8gJMARfpOiiWKZg9Xs7axgp7wV7feAi7XaP/PLf2ca6XvYKHPpIUaL3+g8EpTZkA
	 Mkx0RQTAEoDftLtTvFLVfhPgHvm60jIM+P0zhGe6rXb8IcD2IVUqCTkdxk+fef1pWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
	b=grZ86uejef+ss0w7urUlRjjZNLtd/MRZJCIGzFETrAuAzhzatsMPOE0ru5Ra+xNR1lQe
	 fFNuMWUgZBng+WAzy5csv2hdk3RAzGYmAnBbwbsElGuTUkaa89vcweTEfOyrI+KTRR5iW
	 VxFlMaZvfmg4EpTtxnbixuppHsEh/kMnb1flGoZieiY63H+Y97iPFMiXwk9SGLUBgyJd5
	 IgOd+h73iAxMcF86uaLbPnKng5bN1Q7sfZ5pyNfRxymPlaMB8pL5lXahxztCRnVy8BOEL
	 WXzMmMnsmka4/UDtxgTzrZPLwbGQMmSr1UbSpmZui6LJvt/jgTt6acUC+rRIysaLAlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVYtpNqF;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2890E606A324
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2890E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVYtpNqF
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385d8a00598so15294380eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916906; x=1796521706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=mVYtpNqFvAMPEdZoqkETXtdvvLaY1tG/TJfwBgBWXBDMy+hhOdDUmOvRqJ1F7R2F4U
         If3M6TCD1VY3DKwkDj4YbbFUGGhbn2XiYygyZmPFjKSRS2BwOKzXm1bOCk43kEBBN6PO
         fWsvr7stlTMInjjMwcPTH7VZdGk2dEX/qaRhHS88eyakffUxP1+IB6MJLj0FnLCuMrG1
         yqvV4SpGHIcoHicXax5pMb8Q+qF939J6d0dNuSt3TnNXrsH1JpAPalA7IEbH09LhK4nk
         quS8DDViVSmHhjH4X/22JnMzKTIYMebzC/zKE/yrWitlvSygnLnMrJnlu+Db5fY8OZVk
         fufA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916906; x=1796521706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=Wf0qE6aFbySo8ya9YS62GGHy24hH+y4wWB8R3mbs1QwGPOe5rSnyGeH0fAfulrJ9zt
         Av72enRkbPK94kK17IqYB/DSMA8AoZVpeEQj0G6NWvpiRj5RXb5wa7pFPZqhwS0YkNXp
         usYrU5tTycDeDbZbMOUGrWmNWGAAkGuuKglGVYVS3iCY89hbshIRpxTHK/fSX4AmXHv7
         bsGT5LT+DXjSX+zYXtclrt0j8a5EXyLUVcY1/OPdDSmHNU0Ac5rUDcJXxMCVJ3aOG9AW
         pCN0my20/hvAiTaHX+PpFOZYcCEAW2n5bOHMs70SOa/IPtP7VQhYnga+TSao3TRIV34G
         ReVA==
X-Forwarded-Encrypted: i=1; AL+hErHK1VNpbuVbZMXXUyuID7fL1TSWvoiKYex4UvnxpRHD4gh6bpmJdmMCb1Vs8OIqeWZNMaMcVCpHCTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z962hRhkSOLKFJx6lRdSUENovbET0u5h49N3jWX3rzdIq2XZy+D
	tPkkJzUvKs8lbaKM3tOPJ3eb0kfCzDanCJN+gxxbJ9Pq3KaiIWj4V9sG
X-Gm-Gg: AZFdTZeW7QpXIfHXeP/nQy+RhG8CBgmXu9kRAm+ACZj8H0IphbEIMI0Evf1Fbmnvv39
	7d2MtsaeP7ZDWt6FrU6xC9mkDuIkwDJwISgdfi2Ic91BNLJfC7ZJFzTq1moPEkN3I4r+UbUrPMp
	Z0BxFVyH+0fraJOfwRpdYVV5AR7jk3RxA7cAduhR6GJnNM6RVl906lJQgHnOmS0Xy0UVOea3IyM
	Z1d/PWMoEGP/hRpFtdGJTUS5pwe+iTSVrbpSCom/8jlpRUAz5On26euNDFKWOsEHkPoFWBGWtoN
	HSD5Ld1HA2Z/cyboDUVEq/w+V/LijhSApJGSgzNlTTJ72e5voNgT+REDTUOxhiZPltOUYP8sJTs
	ZzVhIpYeKIK4M8yecvAnUbprqQSqsOO0MrrUjOCDc63wCzLdpMjP9tPDRS3vEWlNQssjhRGoy/a
	yOcFzhHzD3v1eCfhgPrtiET61m6Az5i30HV8sCgVN3NXwQzugvUDwoeEwbWuuZQmL0DMxejn4K/
	CpHAFuoyBnfj3HOh0IpP3tZAxZr+qLxWMlDOT2SCxP5bl6shYkJUFzQs/Y42/k8OAV5Nwapo9TP
	yFNPh4SEwWQ0yO+oo7AC8mMAIzGZ+a+lRc2O0kc8ON8=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417506eec.4.1795916906369;
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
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
Subject: [PATCH linux-next 17/33] dt-bindings: clock: mt6765: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:29 +0900
Message-ID: <20261129014745.3375923-18-akkun11.open@gmail.com>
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
- CLK_AUDIO_NR_CLK
- CLK_MIPI0A_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6765-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt6765-clk.h b/include/dt-bindings/clock/mt6765-clk.h
index eb97e568518e..22b46efb4000 100644
--- a/include/dt-bindings/clock/mt6765-clk.h
+++ b/include/dt-bindings/clock/mt6765-clk.h
@@ -239,12 +239,10 @@
 #define CLK_AUDIO_I2S2_BCLK		8
 #define CLK_AUDIO_I2S3_BCLK		9
 #define CLK_AUDIO_I2S4_BCLK		10
-#define CLK_AUDIO_NR_CLK		11
 
 /* MIPI_RX_ANA_CSI0A */
 
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI0A_NR_CLK		1
 
 /* MMSYS_CONFIG */
 
@@ -278,7 +276,6 @@
 #define CLK_MM_IMG_DL_ASYNC_TOP		27
 #define CLK_MM_DIG_DSI			28
 #define CLK_MM_F26M_HRTWT		29
-#define CLK_MM_NR_CLK			30
 
 /* IMGSYS */
 
@@ -287,7 +284,6 @@
 #define CLK_IMG_FDVT			2
 #define CLK_IMG_DPE			3
 #define CLK_IMG_RSC			4
-#define CLK_IMG_NR_CLK			5
 
 /* VENCSYS */
 
@@ -295,7 +291,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET3_VDEC		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -308,6 +303,5 @@
 #define CLK_CAMSV1			6
 #define CLK_CAMSV2			7
 #define CLK_CAM_CCU			8
-#define CLK_CAM_NR_CLK			9
 
 #endif /* _DT_BINDINGS_CLK_MT6765_H */
-- 
2.56.0

