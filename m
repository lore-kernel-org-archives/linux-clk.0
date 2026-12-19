Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712358;
	b=rb023RaBElwUyeIQACCH/4Q3gM7w2PFW/vJYUe9IEgPOLJh+0fLuP6J2+jODDupuTVFu
	 sU6t30k7y1mWjYtY4bsPNW+5NjfuBHS8FDxqN6JWKDSRYnixSlf22oLy8E5uZi/Ows3lz
	 DfVF10pyU5InbJ7+iKWMx+kaYekWDkDx2yJ4aoRq0EYuqIx6ANy2chn4HykjCesDlQA0L
	 FUEJgiiDtmUoXJkIawIJzBAQwy/Bz1vc61lP51muynaqBtyo35YpGS6Qon2+We7Sc+y3+
	 HGefabWnioOsL2n7ymlSTuD3gv0a2okKT2jTCAdvG0MPMZHQHH04915cAZHbQcpVIkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
	b=NHwOH46Dk3O0nn56/PdyMrD91IzWVmAZhIAmoIQGNi5N/yY9baYXklQJa2jO367Frn7e
	 QPNH5v+JYoPHCIA8EJ3oFevStwLXam1kkCdqTKBqGl++A7UXsqZ+9zQ4o8WSX/Uq9yJ1U
	 8TeO9lR3EwtulrTQyT6izrGiWkVwFiwk5Ut7JqsGN8lTA4rp+yb+VndDzMGAjiHPh33Z+
	 wZPnV2MLWawUnOBQeg0f/8BX21SvP0YlWt6tBQ262acccur82bCJYbSnmZ+TU0xzpYd6m
	 x1rP1wlqNABQ7aRJp/a/SvtZPUyddPCh+3LV2MNv6yKsL4SQNUHhfvPWUZEJ/wqqqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dLZWb/Mr";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52334606A687
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 20:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52334606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLZWb/Mr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso29439385e9.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 12:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712357; x=1798317157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=dLZWb/MrQbaeoK86OxjukH9jNRpjr49ZUK14WSUYLfTGKujq8AQHjo5O+fdisMWrGm
         3l4eeUHY5kcZPqirAQErrda3u8XeVTNWQ+0ob5RiFvgzRp0zTMaLf/4zhGspIBiYga00
         rZOLMPlzfCCYKlTwJv97L3Q71CW6OO6RGX44t4XgRC8uRd2x+RYkXi5ep1ous5tg0azt
         HW23VA7GLD+pkoan7C+6Niio5dzr+Hw8DOJzvM3edHPeXd7TPnIa0WqvroNPMxfj2D0q
         oZ4nVH6T0XQBEB37eSZc8Qt3Kk35dc3ZY+ZsfsMvX5rxH3Kbj4cZbFOhP9XbgJpxXoQY
         X1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712357; x=1798317157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7Egy2HP4qPv4UtxGtVsi35Sbg5YCDoX54BFiIFUi4I=;
        b=GosWsZSqoxi4mq4AF8La8CqXFomXXjsOUn7MkDl5XQSx12i9n3Nvl5XqtQAqlvK4Cq
         ZB4aYXMP4WwpM3r6txmVnAre1i0FeSvel5rhDeM3Pj8w/dLtn06zOOMeresLaLA7cvM2
         N57Xno8BcKbBu/Fsk/o7RoHCFF+UfWROoMkyB6t9YUKA3M8N6iAkqMQY/UZsXgTcpc8Q
         lOGqu+pNI/91wYQkUBUvN38gA3RjYVleptKyJbktG6WMtO6OABrAUD+DJgpLSIuzJVar
         E+Q6XK9A/EeyiQSedvxvjOWHB/wuv/u+htblNl/6+/scCWGLupXRjLIKb2nk2Tdev3XA
         Ucqw==
X-Forwarded-Encrypted: i=1; AL+hErEwDawGu91HIlT4cg8pL2Boj/5NcIpEPj2Wnfvl/NzX1dkEUTsgZEIT+hZCiz5xGaQDorGlpBqdjEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC1i4U48+52t+pjvMcDa7C+uhDvo5lC5cq2Uaqn95c8qbmJkjd
	egb/HqiEPfZMh1+4o2OhzPZCq8FiJkVZfJYAtMZGUfz+ltdVighCO08N
X-Gm-Gg: AZFdTZd3iDpGfIGZFN0ohK8Lb+mey/PIKwQiYp4nydpOYjIn9y3MhIx3zRqn9l5XIpW
	VguidHu5xAhGVnR7e5C5dFHFDzB9Tg2lFz7C8CI8ZXIcjeDgv1u7rQX2jworRHEHTO9VP5/VzAj
	QySCOA5n9UeGve9H6wiBBbKOpEyePhpuZCmIUEpaZlqZulHTyoK0nWFsVf2OEHKmRQIxeYO4HyV
	BBfqWSL8OXc0DrYA+niDG07j5UmlvAua8ow5vE3ka4RmB9FuyJmgOWklsvioRpHL+GlRTwoouWI
	2IdPqCxCdcCSlcDQ52m8ahBixEY+M7DOOY3Q9tWx2GtudTd2flMNSEi7NJjlOdPgr+/S5RP9Xtt
	XV5FYbJf24Cvrirer/GSdLiDLncRtqBKrH1P1QVdhA6sGHBmSVNkVjq7BubvnmBCsuhhdj4CDTv
	Ng36pwMhdNsIdLBB1xd8K1o5Io++wocc02W/j79k5YlzhTYFxBS0b5GtxvxdVplKMUPYLHFv6kF
	GYWL0718WjYfKVFAWX0eL+4OGm0msFx471q42frbMgeM7dRkOZikr3ymlS08A70slW+yBn+RWug
	Z26dwLpmFkLaoel9MH2VH8uu3dZZQC4WSk6igwh8F00dYwZdndnm4fleoqnDPsr44ZkZvwO4oAr
	5BkrF3F0d0ubL3IObhO4I6e0jB0zD5VZ+za3vbB0udB0=
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr35274105e9.27.1797712356634;
        Sat, 19 Dec 2026 12:32:36 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:35 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
Date: Sat, 19 Dec 2026 21:32:05 +0100
Message-ID: <20261219203215.343285-3-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec needs 24.576 MHz on its DAC and ADC module clocks for the
48 kHz family of sample rates and 22.5792 MHz for the 44.1 kHz family.

Set CLK_SET_RATE_PARENT on both clocks, as already done for the I2S module
clocks of this SoC.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
index 1f81c7ac41af4..1883b2508d65b 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
@@ -616,14 +616,14 @@ static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-dac",
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-adc",
 				 audio_parents, 0xa54,
 				 0, 4,		/* M */
 				 24, 2,		/* mux */
 				 BIT(31),	/* gate */
-				 0);
+				 CLK_SET_RATE_PARENT);
 
 static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_4x_clk, "audio-codec-4x",
 				 audio_parents, 0xa58,
-- 
2.56.1

