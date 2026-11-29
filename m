Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916924;
	b=UsF4CYnznoCBVRgtX8noT11SJnZNPr91gd/iFY+DulOyj5ONz0YFED6EieQTDpPhb+A+
	 AWnsyi/FTHkDbSOOUYjw4D4mEjvreJwB361W5wj7JPq8DDaUQJVAoFH+hgcQCvSxwCt/9
	 UneqGZa4GGSF1PzfTaHMyn2cJAfjKMyJy9iOia0lTLtUoTLbTXq6+SZf6Zm4oKiZKCZbR
	 lJBHM4MpYVCPUyBhp96pOee1ZdG8D9jdpfe4XMGur/jmhNDe8MpzXpk0KR4nFMZ/LdcHv
	 +pBA/2dgs6xY97QsY++w+qAjTNc/+zZ0wG20Y2bzR2n2ct0HfSiphKL+Lqmc7VdFBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
	b=weKdsgGp/ZavniO1xw/ozhyqU//cZm6qLn/W92pmn/s7O6sCcEuATGHrHU122/G40i0p
	 UxqA6dmtv2zOwAO2Gj9BZUPHNOrZqrsulXhwHUXj+dw3vF+eS20Fso7VaSNfI0xjfdpkh
	 jHM3iP7BV77h3nsHIIfwI0b5b9iyhyq60K3czipNULqJdKPhEIbEfwuH2apbFOGPlUcJ0
	 j88ql99DvMFlk12x8QDvNr5pJsFV8Tl/NHqFYctXhBuNX92yzbu2h88JP4caaq31rPwYI
	 E0z5u8PJJKKOnUy/TKCW2ZU3OU8yRTNYA3SAb7XqEeZN/sSzTQCzN603LHpyxSKI6Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Fia1LU;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A5E606A335
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A5E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Fia1LU
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so10914659eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916923; x=1796521723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=E9Fia1LUXKi0lF8MuuRR6nuCsvc2UQ3bXrdQ26TlG3RkPa6win9rNghP2KnorrTASD
         2xcW3hspiQHlUbyex5ZOrk7v79j8cLG6Ibebckr6rQEuNAaN9YyyPx4NIBYvyejRr0Za
         fgCvZ9iX+owBUzaYmwG2ls9AD8bBhXPA0qbdBaVy+fGlgX8Q/FldHxqbpw1tW8vMFIC0
         Xg5qRl+r1Glxfus3luF90Oml7JeKQrruDkkCuN4KEhYA4Lub7mQjYfXsvmYTy8fuCuBL
         3vZm9MM0BebMNq/Xq2kDfy3xAGWveWayM68IpEVIpxs8dfEHMQqj6oWSf7WZvxW18UJC
         Qwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916923; x=1796521723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=OAjH3haQEB3Dpu96VzXfpkTXs9vPDrGjFs28kJeuLCacuDXyDqZmma27uMYcM//FjH
         blErsdz9nUczVYbpbHFyHZKJezJSY1ZB4w/ASDdfZVfg3J6SpgtNgHH80OaUzLuDVgCi
         ntjIr09XwhVJtdxaf1oYhk3WRGRXEfKALi7otTkojmm6QPZBOllA3/gSEQd2JitAPUlS
         w2rWXRkwb/7195nM3T1YKkYVSkx9H+xh1qE4X+/T+rMYHw62hEGqWV5NwnRT1zAGjAy9
         6c+V7wdqYRrIs1KLNEGsbaSXJc7kD2FUNZ8aUimSyfCPlXNayAQMAQ1+dMkly7nsrZV7
         uZtA==
X-Forwarded-Encrypted: i=1; AL+hErEyWXuolKOEX6J1suHAFlfqCUF+N2vAT+mTgQX2V0W9pCqAGKTy5xvtrONoRNln5E1XRYEJklKTaVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+y0eQBiKoNuMPETQgZ059rS6ICiUMUf8WhlIQnExed6syJ5FF2
	LJOpRnfHCs2jCOGOGVsji0nWZp+ieSPh+k57vmEfcDBtYCZnKNxZ174a
X-Gm-Gg: AZFdTZeZPO6CImZFdy6mv+cQrQDl9nya/8mVWnDjjSkbIOu0g6+eWTzTNEOvjJdBn62
	L+Iy8FS9IRqICGnEOYjNG/4Dtu2uyvQMtBHvdBMS0yL4xxBS5Tz9l5Stk28zP7MuRerjZHt4881
	cQ31fo07L5VxHk+dXze8/JFdGZqay9XLNxCBBpjpa3lD0pEKMHISqbA20F1qcB/uimgiv52WVS1
	6kFleUFyfMyYNOsZqYuKCOiQfYYwSiCc0hr2OD6KCbQYMsfuINEjUf7JQpsnVUzaQYN9joiMFib
	kAqYCa7kUDujsSxXk6m+/TBgbXCt5onFuJnQ02QqQAlPZJohkpYvLlXvzOJc2pXuJ10fvNkacqk
	3woUsmQ3niLj+42W/qaFF/iaJeVkOmtWSc8Wv0PngDDBZKETfOfRsX7Ow08UYFga5tqsgoswmO+
	9I9yvdvZsijQ1B5qwhsRDMoUB9PenlYiiIZ8QDzSLPlQBEyrgCSHDZ67lZ3oWXQcd9GYyCHRV1h
	T6eK4n7N8UJpdv2rHEPC3hUHXquwVg2DPUim8vj6/IK7MY8vrij1aTpTXJ+/se40od1GbmPg653
	yvm++A3IexVUVYhERa27x3CzUlWEnvU9Q1jdeGcNX5/bM505SUpY/dMgcVCcQgA=
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27288083eec.26.1795916922979;
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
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
Subject: [PATCH linux-next 23/33] dt-bindings: clock: mt7988: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:35 +0900
Message-ID: <20261129014745.3375923-24-akkun11.open@gmail.com>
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
- CLK_ETHDMA_NR_CLK
- CLK_SGMII0_NR_CLK
- CLK_SGMII1_NR_CLK
- CLK_ETHWARP_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mediatek,mt7988-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt7988-clk.h b/include/dt-bindings/clock/mediatek,mt7988-clk.h
index 63376e40f14d..5016070a39ba 100644
--- a/include/dt-bindings/clock/mediatek,mt7988-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt7988-clk.h
@@ -252,26 +252,22 @@
 #define CLK_ETHDMA_GP3_EN			6
 #define CLK_ETHDMA_ESW_EN			7
 #define CLK_ETHDMA_CRYPT0_EN			8
-#define CLK_ETHDMA_NR_CLK			9
 
 /* SGMIISYS_0 */
 
 #define CLK_SGM0_TX_EN				0
 #define CLK_SGM0_RX_EN				1
-#define CLK_SGMII0_NR_CLK			2
 
 /* SGMIISYS_1 */
 
 #define CLK_SGM1_TX_EN				0
 #define CLK_SGM1_RX_EN				1
-#define CLK_SGMII1_NR_CLK			2
 
 /* ETHWARP */
 
 #define CLK_ETHWARP_WOCPU2_EN			0
 #define CLK_ETHWARP_WOCPU1_EN			1
 #define CLK_ETHWARP_WOCPU0_EN			2
-#define CLK_ETHWARP_NR_CLK			3
 
 /* XFIPLL */
 #define CLK_XFIPLL_PLL				0
-- 
2.56.0

