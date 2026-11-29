Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916913;
	b=EsPt/XQc5LgELzgVbBNYZLLOMyzyPOGfy/890wXYJdC7LU42/3Y21+oN1bWFhGhnrXfd
	 F3HvMUOKAWzoZdVD9ZVznL6m+h0Y4YfT3XO2V8zWK05fQLbzxzl38Tamd3u/N++sdpY/+
	 79JqpdcswiHZSdqaxODKDVSTpXIUt8sRHOpuAVtXa5kpMroQoWxhazOuw6lOgYg9p72yc
	 1mfBl3H4NDfASJVHyyk54OzJcRfFkDfRdD2o5UC3snZn0fLLucjaTVtsERhGxWeJan5rt
	 k9HBrVFY9XUp1kfV7VR4Lh3TZx+RgjBP8bkUy4YGLLaGBl8ghoJoEybJNZJG7NiI/JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
	b=sZyqdYS3WhXFUlQqtDy+sc38KcmEWnHq38QhIOnefgy/7xiUDjmobWni4eNmc7C1t2XA
	 M6YNZIHoCL24WZ+T7zwSFKn7IR/LytZiA0J3GNOs2iEj/fxQ63GfOG4YAqVXP3KqZe0px
	 Et26t3QOfH3cL3J9QQN9RWKQCb3BnSRaHVWrP8JMYbc4YnctdjSj45GSCLEOX8sZG+9PQ
	 80zVpwHqrdG+TWZLQ/zDfBjKgafeK0lVW4tRgozyaXx0g2JBkkPdWsDWbYC+ZejKPWGFY
	 vQrzH2+jP2+ZnMnvU7HR1iJCLLKg8H62el7I8QavK5sW7lTuw9eCpaTqjaAt8lr7Ilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlTCEYbA;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7EE606A32A
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB7EE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlTCEYbA
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so13393427eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916912; x=1796521712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
        b=VlTCEYbAsLuVvZTLJwavcMDHe6/dE7tN9it7/MK6zpTIzd7KCuj8M1gFYDvk7RjYeR
         9QGu1NLrb63wrMp0A+92Fkh2W4O4YlpbmvDocIzBkcsCGeIA9wjr2K0e5R23nYzNSV7/
         OvtfpgS7oakoiXK6Vq5hk4iqca5yW6reTDh33g0AAaYe48x7xYZ2vT9DvmREJpPCNQa/
         OLBnbZEoPAKNJUog5YnJTxUKEEGeGeWAIYf67P18Ad7IzMrBKxWq2by+d+PIU0lqCJoC
         xsMua0qQArnuvM7DLW6Dzrp/dyVjLT89me6aqnsn7HcOYG56QpVJxhID8TKwwpOe5q0A
         r7sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916912; x=1796521712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=825DXXIFHgT0UVAd0VrTbCxcNkQxkqJ/JV0Zq3Vcm7Y=;
        b=K3mpy8/lhs6Rvx0G96Opx2px2Gmrwm0iXgNW5iUqsPCk6HHolm4OnE/HB5uXYinAUb
         0tBXYE2lAIBO1KuejGiJaZqONNPRDTwnXuT0J3hyig0SsLj3xKMyG2PgCAV3STQK+JoB
         /VfHQijWZpH7ZmKtH6tifA3NrhxujfILcYhW6hoagjGGcbL8fDJlDh65mwDhvQh3x/yx
         xbQ+OraR0oxbJYrTZ57DQG7dcA8tmWtr2+x9Bep2mAvPjvRiGXwGTcBueYmf73zDwO4x
         asExrl5zBJY8NAtE6KSR4KoRkqyu9R7ABnahCU2xinB/1Ing2+MRlNabVSG/PpA69u1J
         HanA==
X-Forwarded-Encrypted: i=1; AL+hErGw18KQF/u/vP8P2lo6sdYnRB83QVL1/PIj5KvF8G/8kRIMWIu9IgWMIiPlHkBsEyVV0f6BX22xPvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8JZLi+Qr9a3DgD9ts1AkEsXOcKUGG1SMyVIajdrBpiTFWdbKk
	6TInjOawybmjeFzTorVLiFMmqkw5W30EzHHH2ffEhpTX/4blp5pMFhsi
X-Gm-Gg: AZFdTZdurdKy/r3Vui4mbgrNm3XmnBSWhXTUGw+OMkO+VymQo3DRSpLUNOml254bQmg
	OV8t4283TeDzX/v3hSKrqVkDX6TbtAU9AvLcaqZv0NmOIDXDRoRMznxR1qAtg9+aLYxhky+Kcw4
	fEYEpsgrC7S6Aonyok0qeSnI+lE8fAQHuJQBa9JfWs6mJLurTlrvGf0VYYhsbEZGK3PC4htQm61
	6fVrY/NDZIP4COEDZZpUZlgevgf97xJFKiWGW3YEv9mmeGaMeqU/htBq01B4zT57sUiWi8IGX/n
	hV4DTUboy1SYoRUVG6emavGkuG41Vgc+FbP2isoAOy9t03bnEUhI/bzfmWxPQoxyDWlmawA6N0L
	5i+wCoyGuO0r95EdvpbV9D+xzOHOXb+l4sO1jgCR99+W/62AKJdwDn3yNRsNjkX/c38bIuppP8P
	Aj8lx8Sp80oKTCMjMp8sjD9yBRXpjpS3H8SRG7dgLtjPS1sgnepjkHml1CJRsTwJqPOuACR+PDt
	JDajtkMLPBGFtETCjAZsrDEVVAOzJ3L6hh0CxugZBCU0aKL/YIEJSqCmqr7mHHhDrFsFWmSzcD+
	f4rLjqoykohnpWhqqJfNuuWqWMl+ntxAa8EIxVW69Q==
X-Received: by 2002:a05:693c:88d0:10b0:386:b894:f6dc with SMTP id 5a478bee46e88-386b894f8c8mr17926877eec.2.1795916911922;
        Sat, 28 Nov 2026 17:48:31 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:31 -0800 (PST)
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
Subject: [PATCH linux-next 19/33] dt-bindings: clock: mt6795: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:31 +0900
Message-ID: <20261129014745.3375923-20-akkun11.open@gmail.com>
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
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mediatek,mt6795-clk.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt6795-clk.h b/include/dt-bindings/clock/mediatek,mt6795-clk.h
index 9902906ac902..b35ae3c27d61 100644
--- a/include/dt-bindings/clock/mediatek,mt6795-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt6795-clk.h
@@ -135,7 +135,6 @@
 #define CLK_TOP_APLL2_DIV3		124
 #define CLK_TOP_APLL2_DIV4		125
 #define CLK_TOP_APLL2_DIV5		126
-#define CLK_TOP_NR_CLK			127
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_ARMCA53PLL		0
@@ -169,7 +168,6 @@
 #define CLK_INFRA_KP			13
 #define CLK_INFRA_CA53_C0_SEL		14
 #define CLK_INFRA_CA53_C1_SEL		15
-#define CLK_INFRA_NR_CLK		16
 
 /* PERI_SYS */
 #define CLK_PERI_NFI			0
@@ -206,14 +204,12 @@
 #define CLK_PERI_UART1_SEL		31
 #define CLK_PERI_UART2_SEL		32
 #define CLK_PERI_UART3_SEL		33
-#define CLK_PERI_NR_CLK			34
 
 /* MFG */
 #define CLK_MFG_BAXI			0
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MM_SYS */
 #define CLK_MM_SMI_COMMON		0
@@ -258,18 +254,15 @@
 #define CLK_MM_DSI1_DIGITAL		39
 #define CLK_MM_DPI_PIXEL		40
 #define CLK_MM_DPI_ENGINE		41
-#define CLK_MM_NR_CLK			42
 
 /* VDEC_SYS */
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_SYS */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
 #define CLK_VENC_JPGDEC			3
-#define CLK_VENC_NR_CLK			4
 
 #endif /* _DT_BINDINGS_CLK_MT6795_H */
-- 
2.56.0

