Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916915;
	b=E8d5Yu5ARl58I1SeCmuYSyaMhy8Zpz5l+WThBlHN495yMx0JsbsrYF+79ExPRyOsJYxm
	 0C3k8c9RTcpxRkdXiFnnfFeihMrY/BAM3H5waEiDXeHQ7RFGsZva/NEa+4BbWi2J/YUKk
	 TAOUT7pvXVmHlbEpTy3mrmNK0Ud0sy4M+xRqMlRzA6l1X3s+hR9/u44Jg/7A9LRNWzAhZ
	 gOqUkwwJ4aNyjv5sKpOLgR4Qf13kQfglTXICVi/RaVScWPuHWQc0FBQu5QVnhkzqnr9mQ
	 TWua1A2XlO7MqwlTIqNQC+kRzIFHVINeYizkr1dTF/zTBqMayiBlnpbw/x68rB+lcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
	b=PqAX4QkCxSJhH3jlL7x19mIvpD3AbMwrue5+4pzKWlxGeUtm4hxj3fhEHYGkP37y9yQ7
	 7ayOZ5UbGNKHQ4FDLjeZ+IGpIW6r9SuDkhALDtrgCpX1TIAJJLp+izX8/zKprKjMM6TC9
	 Lh7W/mCPSYkguucHpGvOjo573h+u2qNy+qeX5VRtfx40nJEX2IsVJ3dtdeidFhtwOeLZC
	 lCeBzDkRBpVla4gMuMf3iXLwRAev51yZ5iPtcZ8xoy0ByuViQxgYe1EIW34y5T+gUL9E1
	 TCTCvAA4WHR6N/iPMFim/jGjLk+eM3oOYNi/NWZNz42X9fkBrJSLXGA2hw0gZJZMWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6NUlKEG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E11C606A331
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E11C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6NUlKEG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so5971468eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916915; x=1796521715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=L6NUlKEGnjL5YZj5rmHeW0Z0WX0KYO1WzwsoEaPn3NCSYSjY7KIaHib1n96Iwmmxzq
         ZK6Xx+om+x1ZoIjoMP3WzYHEwBVERot0H51uSioGwOYeIQ1/miO6jIFIQ/3tGeY4yV+a
         zEfSQCwzgPQPw4XHJyf+zlvsQ4UrsmoAcUqrC7PKHnLCgxost0KxYvwmHxLQf9lFfh50
         FVXy+mFHUSSeGJwZYPQoNFrarrjB9OW9YEsO55J3gWXAp4zXThiQSp8i3A6Lk6HQBFMS
         iF5D95CAR81nc3kFQcJcvRUun4XkLLYyyNAn0M+nW/1tjEKN6Vm8gselVUmek3abIS8U
         zFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916915; x=1796521715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=PTRLyh9H0YtdcgSlWUJHoN/TT2oWkFZlXKeTZroiVCIVhiNDAmJ9teFRW9D5MWeCjz
         6hIlFMsM90noiAhkPdeEnJbk9nSQ0bIrl3LWC1pkU9iE8rkpz66DUt6ZpbynoU9m9EYS
         AhCvhuPaGlhUfkxA6EUFh9dCznDGMa+SdMRa3FG1ZhSxexYQxnxD6L0phK0bGgbA8nKe
         wcYlc5Wtwdbpi1ZJvopF/YcLD0exNVVUYs6Dg3QEJz3g/kce+dAwncBDRZpR12HgGMsC
         /vzIRhxu+AbYBG0W30PDuQl3ipY8vF1/MRI2kstDdz+SJexUKEIX1znVoDSxeBPTw8X4
         qQ7A==
X-Forwarded-Encrypted: i=1; AL+hErEeSdrQ9W+hJLmR+VwNw9wWBfJFJROvSZhHfolV7rrMzPJWoBOkkT6/z6ZZVu93lQkKrKP7f4ifsT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3+ArymwiQnnmWFRCvu3NyGUWpaAUeiooUxxazrLXGzQVMok0v
	HjcuIuK6BJ9BWb2GId7POI91xxteV8T2wJvt7tLqTB+jzC+wt0Ld9fZX
X-Gm-Gg: AZFdTZdJ56yYwDUeHTRCVAAJzlneOUg6l5mU0f6eYqdxhzlL/+oev1R3hjVC+iNdByB
	yEDBz26c3GuZ+9t4ujxYtaL6llPqQyr6apFzRuYegNpMmBN1RYEsR9wopyS8XP9xfajHX+gfFn4
	+znM2A1ALSCoxR5F1SG8/XQFLfHkLm1tnVa9ZmgSrBp8eqHR8vp83vktXKrpppj6gzfdeLLBbN1
	oi686aBfYZaNu6LwZpXysiMDG4VsK2vlJPaKcYe4PNr1kQOBbs0ZBavMG032lwbr96lIlSIxlEF
	XTJvTwcikrChzxSGAE6PR7ZR4PUTadXHHsOq2TF1VhjR5y9sr+cslC5wLRDMSlJlbQIUiMxvnAv
	UtGxC/BTw8dqKk0ZDt0PTCGyKn8pD9AfuhHhu0cniokQgdgTbp7sHP9sHs0qtKz4NduK4gbymI9
	8/vMIZNTjX63eNSuG0NZ6ge8KT1hGsSR8GpQ0z+JL6dBvC7REy5RrTSlky87KVIlQQwHnRumlOO
	Ol1hIFsT4tTa1yZ4sIEKdtYdNHGGA1s+w8wtS1/Pz2KCNbRoeTxoN9C6JgnyBupoy8qtBbYv3Jn
	IIbIQ8jF3WzPH8aP6LeTPvrtr6KuUPXg/E3ldu2r1A==
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr19731186eec.26.1795916914657;
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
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
Subject: [PATCH linux-next 20/33] dt-bindings: clock: mt6797: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:32 +0900
Message-ID: <20261129014745.3375923-21-akkun11.open@gmail.com>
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
- CLK_TOP_NR
- CLK_APMIXED_NR
- CLK_INFRA_NR
- CLK_IMG_NR
- CLK_MM_NR
- CLK_VDEC_NR
- CLK_VENC_NR

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6797-clk.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/mt6797-clk.h b/include/dt-bindings/clock/mt6797-clk.h
index dc23ddb754b1..195456c132c0 100644
--- a/include/dt-bindings/clock/mt6797-clk.h
+++ b/include/dt-bindings/clock/mt6797-clk.h
@@ -102,7 +102,6 @@
 #define	CLK_TOP_MSDCPLL_D2			92
 #define	CLK_TOP_MSDCPLL_D4			93
 #define	CLK_TOP_MSDCPLL_D8			94
-#define	CLK_TOP_NR				95
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_MAINPLL			1
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_VDECPLL			8
 #define CLK_APMIXED_APLL1			9
 #define CLK_APMIXED_APLL2			10
-#define CLK_APMIXED_NR				11
 
 /* INFRA_SYS */
 #define	CLK_INFRA_PMIC_TMR			1
@@ -202,14 +200,12 @@
 #define	CLK_INFRA_DRAMC_B_CONF			82
 #define	CLK_INFRA_MFG_VCG			83
 #define	CLK_INFRA_13M				84
-#define	CLK_INFRA_NR				85
 
 /* IMG_SYS */
 #define	CLK_IMG_FDVT				1
 #define	CLK_IMG_DPE				2
 #define	CLK_IMG_DIP				3
 #define	CLK_IMG_LARB6				4
-#define	CLK_IMG_NR				5
 
 /* MM_SYS */
 #define	CLK_MM_SMI_COMMON			1
@@ -254,20 +250,17 @@
 #define	CLK_MM_FAKE_ENG2			40
 #define	CLK_MM_DSI0_INTERFACE_CLOCK		41
 #define	CLK_MM_DSI1_INTERFACE_CLOCK		42
-#define	CLK_MM_NR				43
 
 /* VDEC_SYS */
 #define	CLK_VDEC_CKEN_ENG			1
 #define	CLK_VDEC_ACTIVE				2
 #define	CLK_VDEC_CKEN				3
 #define	CLK_VDEC_LARB1_CKEN			4
-#define	CLK_VDEC_NR				5
 
 /* VENC_SYS */
 #define	CLK_VENC_0				1
 #define	CLK_VENC_1				2
 #define	CLK_VENC_2				3
 #define	CLK_VENC_3				4
-#define	CLK_VENC_NR				5
 
 #endif /* _DT_BINDINGS_CLK_MT6797_H */
-- 
2.56.0

