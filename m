Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916910;
	b=u1BdNgXyV+bB1VAm7QA/Zl7ExUlfNy96TWyEYbmj2/Lg0H40AZ+33z/GdPEEb5A7eB2f
	 a0GkMeEqE32yK7pe33hrbKiwSaVo0ospPrmonyofluNSo6mBl2R7ni9ncKUS+99YLDAZ3
	 lKnJxVGHxBAwrsYQwk8YZ1aOsygfux14vc3ftVH3pB5QUKOYJuNHDdWnLOLhMhiBkXaAK
	 9xmdPydhpVdMJYz7w2HCucQGBkNO0+9FPpqPngwmwU7yWvstR1TpvSQnaSj/Fx7J8JDpK
	 y1x7IiBtykviEsBkJBkWv9OpIanW52mG+4y1QIDNAuvkWNxXA8CCT4GDhkuV3TGqUDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
	b=DnGAlbvnuLog1RUJuCjY/nYeyZoVMeaQH9gija029T+736XzdI+YJGlg3IV19TTyEp3u
	 B/7aVE70bgwnDXekXA3o3EmoMEEN+R7zbyyJhXH/WRNd348Q1E0cL7a7uESMhjLxVmgN+
	 KwiLKKjVEqK63QFlEUHf94+uID8/JMPIQUQJBu8Tl+JxWpV3GXgf0cLO5I1DJss5gbImN
	 xiaDcvGvgVSH80QFNF0U/9dfoiXbsP1sTqgK/yOK+HdbmwD2FClzJJGGRuB0PrtwaVWFf
	 pVlJMlAw/3TiU8QRPrBWhVjSsF/bh9X329HEwEGHHgkzOfMbRst0LvCx30KQS4yKV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GM/YRUo4";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080AD606A330
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080AD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM/YRUo4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso8514936eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916909; x=1796521709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=GM/YRUo4IZIqNNoUOsGoq98aQoGgt+jTb6zP6tVqD+Y86u+Wz5J+pTvl7tqeES+Hk0
         DEMqv4KkipsDVApqGnQGPGRlE4po0H266vWn2bbdpP4d65/Aq5M9WHCqxYIeqzFmDQny
         i2VxF13u9UtwERY3c2/u86Ty8HHfWauBcYjtaHvqbbB0BzRlzfcNF30nigZ6YHUdKpqu
         qLH350gB13dD6DEEU1fgtbgd8EaXA6xd11TCoa9ME11bXyct7Lna+CWstk8G5wPTyh23
         /bV2Wi8aR/zDwUIsqt4UywYFJZdMnt/onM8lTx8vsbfnMD9KN4Uc2h5ivmlmKyVm5iWs
         jPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916909; x=1796521709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=NP6MMTL07wYVirUIHYff2cGcSOYBzJB9TNNv+jWT8G21RPsCeWuwhldlgU9rYBylzY
         DFKuuM9+Ml1fOsnqfKD6oJtCzWWmRWZvznHzvi4dwWOtTBwaXLk9/ebSwomRkGmTQKuE
         NdkCw6riHxL1OX4nX8BzM6HfDlU2A+AyAiaPi1rJKxcI+5ocQq/NTqkj5g/Ci7AJSw+N
         oVFZBegQSlagQttdGn9HUT0ZJawB3Ao0lMhmvTd+q0UVWHQVT+00ggEIwrmXQW4ONnAf
         QZWB1FMZVTNxhVHl/0ccelEMi1HZwKNogs+OgHp4zxu1F+uIqpC886jME22sqUjDBIUM
         VhWg==
X-Forwarded-Encrypted: i=1; AL+hErGgj9Coabn4E/fx9Jy7+keQ1QwFzjsIj15BTYnQ2QW1vVMKjqBwsEC3hzQyI5/+heCdhzUMKqNlsk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xBGODVgvhUyvLoA9gKJqicFac6NuuyUwguSMNpropsZ+oX8R3
	1s90Jn+buiMOVO+pDbK+PdK+HtZh9Mp/+2WNH/A+1zlVv9w6ckACdiIr
X-Gm-Gg: AZFdTZeP59VWEQ4VQ0zWOiAsnH0iurP++Jn+YJxh3n9NHw7FvudZUWaPZF2Doc7BN3/
	4nVQswoQx6l+zOSe/G789AQeJ8b5mDElT2jxK3/WBWlrVHO95yl3/x5jziHETITbNO9myz/s6vN
	+twqDKC+aeJe+sKqJa0D0wMnmS5QgEOD+ALxZUzApOX3pnU3+H1K1V5mQhJwfo59GfBH14fovG2
	zeuyM8Hf1IfLYHTG0/3W5EXp0q1ER39Q2gYNY97qsuaJ4zIlBBp3sMdH3s2h5TXsYLWJ6GUJHZD
	AQEGA7XKxZOAOklDGiTsuv1wKMMK3PPISy8iVqy/Qu0igkfXsPskO0fTDDFvEw3CSE30ep5Q993
	q+BN4r2yoyp5lKoPcMjm885WHuzu/tgRtXQ8s1a9NqOXInFHYDx/04judq+2EbAk/nyp2gO80EU
	fuTsvNd99QW0i0Myu/BgtEdn+hYY2kuiPuxlHBNuUr9aOfP6XJMUVbi7bomLI506PGXH++lY1sd
	lUD8+SHQjMafGggqg0FnWvdtZ5XfTi3Dp6b/qnGJtTrEdfq3EO0kfWyW9OlirbuV70stTKWMagR
	j91mpzMpq6dkux0K7nmdp93wpfqO3yG6XoVkT3zcjA==
X-Received: by 2002:a05:693c:884d:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-386d9ab6c21mr8890374eec.3.1795916909176;
        Sat, 28 Nov 2026 17:48:29 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:28 -0800 (PST)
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
Subject: [PATCH linux-next 18/33] dt-bindings: clock: mt6779: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:30 +0900
Message-ID: <20261129014745.3375923-19-akkun11.open@gmail.com>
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
- CLK_APMIXED_NR_CLK
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_MFGCFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_GCON_NR_CLK
- CLK_VENC_GCON_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6779-clk.h | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/include/dt-bindings/clock/mt6779-clk.h b/include/dt-bindings/clock/mt6779-clk.h
index b083139afbd2..f8a4475fbc1b 100644
--- a/include/dt-bindings/clock/mt6779-clk.h
+++ b/include/dt-bindings/clock/mt6779-clk.h
@@ -160,7 +160,6 @@
 #define CLK_TOP_ADSPPLL_D6		150
 #define CLK_TOP_OSC_D10			151
 #define CLK_TOP_UNIVPLL_D3_D16		152
-#define CLK_TOP_NR_CLK			153
 
 /* APMIXED */
 #define CLK_APMIXED_ARMPLL_LL		1
@@ -187,7 +186,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	22
 #define CLK_APMIXED_MIPID0_26M		23
 #define CLK_APMIXED_MIPID1_26M		24
-#define CLK_APMIXED_NR_CLK		25
 
 /* CAMSYS */
 #define CLK_CAM_LARB10			1
@@ -203,7 +201,6 @@
 #define CLK_CAM_CAMSV3			11
 #define CLK_CAM_CCU			12
 #define CLK_CAM_FAKE_ENG		13
-#define CLK_CAM_NR_CLK			14
 
 /* INFRA */
 #define CLK_INFRA_PMIC_TMR		1
@@ -313,11 +310,9 @@
 #define CLK_INFRA_SSUSB_XHCI		105
 #define CLK_INFRA_SPI6			106
 #define CLK_INFRA_SPI7			107
-#define CLK_INFRA_NR_CLK		108
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D			1
-#define CLK_MFGCFG_NR_CLK		2
 
 /* IMG */
 #define CLK_IMG_WPE_A			1
@@ -325,7 +320,6 @@
 #define CLK_IMG_DIP			3
 #define CLK_IMG_LARB6			4
 #define CLK_IMG_LARB5			5
-#define CLK_IMG_NR_CLK			6
 
 /* IPE */
 #define CLK_IPE_LARB7			1
@@ -335,7 +329,6 @@
 #define CLK_IPE_FE			5
 #define CLK_IPE_RSC			6
 #define CLK_IPE_DPE			7
-#define CLK_IPE_NR_CLK			8
 
 /* MM_CONFIG */
 #define CLK_MM_SMI_COMMON		1
@@ -388,19 +381,16 @@
 #define CLK_MM_DISP_POSTMASK0		48
 #define CLK_MM_DISP_HRT_BW		49
 #define CLK_MM_DISP_OVL_FBDC		50
-#define CLK_MM_NR_CLK			51
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			1
 #define CLK_VDEC_LARB1			2
-#define CLK_VDEC_GCON_NR_CLK		3
 
 /* VENC_GCON */
 #define CLK_VENC_GCON_LARB		1
 #define CLK_VENC_GCON_VENC		2
 #define CLK_VENC_GCON_JPGENC		3
 #define CLK_VENC_GCON_GALS		4
-#define CLK_VENC_GCON_NR_CLK		5
 
 /* AUD */
 #define CLK_AUD_AFE			1
@@ -431,6 +421,5 @@
 #define CLK_AUD_3RD_DAC_PREDIS		26
 #define CLK_AUD_3RD_DAC_TML		27
 #define CLK_AUD_3RD_DAC_HIRES		28
-#define CLK_AUD_NR_CLK			29
 
 #endif /* _DT_BINDINGS_CLK_MT6779_H */
-- 
2.56.0

