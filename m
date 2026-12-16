Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405154;
	b=VJOPnVGktNqeaOR7+7OJOuUHvo+cxloQJxfe666jOKCjO2YUXIJseOw+S8kPWJk/OgVY
	 J1HrI336TcvF6moE6jrRr7V6NMZuHF1IEcjiEvrAqyltCqfX0uimRACGuT6gBj3MRcN/7
	 v8XHqk6ggJ2Kn+fd7y/q4+CFjafBdomlWXmokEzESarNGW9Wnbx7NAkOdg75WHkluIAql
	 YZYiuYCVPLthK1M64OYiIWVhbEGIPk5Hrr03xn0ArAX75Gxr/ROvBl0ylFB1zefFO6AYu
	 8dnqdvD9U0zebPeIZojzgfATSEOTw0H/TBdqNuEjTEPGeXQx2g8BJvAdFmY0FkSMLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
	b=ya7XxYiRajqTB0Tmv6776aQwmCbB7FWqB25Gb44l7g1rWMw8rDPj90C8+V1rZccvNyLN
	 y74tp5/00EFgk0slbvdApTRKByUPECmXsQ2FCj54+ZyW4PauUzG2PCyXDCVYtO5JJdWFH
	 tTASlvICvnRcuv3auWOJ+RqcN9xw/4PhWjQQyH8JMUXn/Yt+ZVJBkWSoMr+yHzO9EXOMz
	 15tvA+Qo6RkU0jRxeq5LralrjIS+D7RCSH5RHRD9fACI9W+0VEl9+TGXHl+VUFlB0VxLK
	 yvotYaGrdXH66nn8ohDfE+EdKxSLOJsaqVlBuvcO2/CfYKub9exVb16dpH9MQvm136g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VhAj+KT/";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47908606A31F
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 07:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47908606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VhAj+KT/
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so4339675eec.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405153; x=1798009953; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
        b=VhAj+KT/fST/KLgqUDVeqdONkgZvbmRt+bNt8402mw/i5k20xmOFj0mXoIB6hVUR11
         Fir59znoHpnP0HMF9tY+9h9CX5gpq3/XaHWw2lSZ8agzDQXZWWyJXbPnTpluJhmu4+dF
         0FsBlld6s+IXJogrV78dtVwQTpuZN2rVXv8nCwJbe9KVz1e5ad2IFyFjmWBZMdmgylk5
         fkzU8G5iGQwEw0Vp1TZ6pDXponc2BixXdGUVWcX2pW5Z4MdJxex1T9xElOQdI0NN8hgk
         rFW0lS9TOj2Q1JzGqh7rhHIAX9h8BCY38qGVAQSYag1ZibeB2RArMMl/YuKcvGSq/lSG
         pnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405153; x=1798009953;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
        b=fouQaknI2B16IffOoGPPQSBTRjxj8/5LEmP55QB82DRpUuBsxtN4voP7OWwpzSdEL0
         L466xc7f4pH56AmPQ7XY+YynwdggVwmsOcfizbfyDTYiN430zaNgip9dG4TUinBIV7yQ
         5UW4O61ps8EIMJe6o7FLmcrU5jdLlgF12p3zbTB1Vrn8GSKdwsOWezo7eIOP5vKKeSc2
         5Wg4XFV6mQeeOPIPa1SomjAkGmz9VCk+71X6QaFyuRxD1cGnhPe+BvFJt/+mAiooggEC
         5afHuQoeG6bGFMH9fcBFtOYJK01YkFGI4ddDYREctuqTdy09MZP29++BHAULPPZbAlzu
         FkCQ==
X-Gm-Message-State: AB4q+uHuq7HbuT4eKX52DXAbWi4nqGgowXUnIsr0iPifDR7oMcZGt3LC
	151CqYY0xamCtPeg+sbltiBSf1Da9VeZ3QgWgj2VLjEtHZRmx38aVnA+uPJox+OuKAY=
X-Gm-Gg: AZFdTZe2mHGNDTc6zBnntGZdF8K9ngorAmjgT9iIfUo6VElwo00+Ll72v/ruYNi+T3w
	3Akv9UYIhdb7dcb4NeD7FbGFdb/EXM2M0Vx9cOzXGFdKNHThFlpsI1ZBtCwM8hh+AdK0htFoz9q
	0wwd3LjDD9GukG78VpZnksXA2AUOLwuu53NxnOnVPzPj+n0R4vfi/fXpxIabXLkv7US1YwUlEfV
	TIDdcalXxHJYR1iIuCen8qXLCtFZNZLbs4aRi+ZUBEQKD0EvV8mpTNHzOk2tU6ROSP0wQriS1CF
	QUllKhaZWNd4s1NQqs+LZerElH3pDVNtbN18A/tk5W+nXED9a7cfAgIac5pmg5BJABzDzplAGDH
	2cwqiUfzmWPF3biUgRxEz18WH4IW00WXy8718MCSo5OEG4SSSxRYR4L3x5xltLH8OrLEwTKAq4Y
	c56nm8jiPkcv62JYrsBxoSLQR1k7/cJ/putaWigPDX45H9oNdzOy4bLJ3fHG+VGSCWZIZ9flYW5
	8KHfGl95TBoU4zdmDGh3KK5s1Lc6LSQ95AF+3MJTy5VV7kAz6dYMPEhs/EEhPadRMs9NB2VtxYk
	pBDd7G2ihUZ7nsUx9R/o+DzTQiFOuO5KSphR+V40H25xdNmj3/kSvGW+mi+K2RA6pqs=
X-Received: by 2002:a05:7301:7c0b:b0:387:51d9:4b39 with SMTP id 5a478bee46e88-38a543b5e8fmr2911540eec.3.1797405153305;
        Tue, 15 Dec 2026 23:12:33 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm11476785eec.9.2026.12.15.23.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:33 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:26 +0800
Subject: [PATCH] clk: sophgo: cv1800: fix gate bit for clk_sdma_aud2 and
 clk_sdma_aud3
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-sophgo-clk-sdma-aud-gates-v1-1-a369e481aed5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtoO1HoVcSPaGMNblaabQzEu
 w98B3gnmlQVwwgnVvmqadkxgm8A55X3LKQJI2BwofPBd2TlWHOh+bmRpRcTfxJlfouRTLy4kFw
 /PVpsAI8qi/7uexiv6w8U+ZtzawAAAA==
X-Change-ID: 20261216-sophgo-clk-sdma-aud-gates-ebaf02d07b34
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: linux-clk@vger.kernel.org, sophgo@lists.linux.dev, 
 stable@vger.kernel.org, Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

In REG_CLK_EN_1, the clock gate bits for clk_sdma_aud0..3 are bits 2, 3,
4, and 5 respectively. Due to a copy-paste error, clk_sdma_aud2 and
clk_sdma_aud3 both used bit 3 (the gate bit of clk_sdma_aud1), leaving
the audio clocks for I2S2 and I2S3 unclocked while toggling I2S1's gate
instead.

Fix the gate bit indices for clk_sdma_aud2 (bit 4) and clk_sdma_aud3
(bit 5).

Fixes: 80fd61ec4612 ("clk: sophgo: Add clock support for CV1800 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 drivers/clk/sophgo/clk-cv1800.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sophgo/clk-cv1800.c b/drivers/clk/sophgo/clk-cv1800.c
index c1cf9e042d22..966b3ef6cb5c 100644
--- a/drivers/clk/sophgo/clk-cv1800.c
+++ b/drivers/clk/sophgo/clk-cv1800.c
@@ -484,13 +484,13 @@ static CV1800_BYPASS_MUX(clk_sdma_aud1, clk_aud_parents,
 			 REG_CLK_BYP_0, 12,
 			 0);
 static CV1800_BYPASS_MUX(clk_sdma_aud2, clk_aud_parents,
-			 REG_CLK_EN_1, 3,
+			 REG_CLK_EN_1, 4,
 			 REG_DIV_CLK_SDMA_AUD2, 16, 8, 18, CV1800_DIV_FLAG,
 			 REG_DIV_CLK_SDMA_AUD2, 8, 2,
 			 REG_CLK_BYP_0, 13,
 			 0);
 static CV1800_BYPASS_MUX(clk_sdma_aud3, clk_aud_parents,
-			 REG_CLK_EN_1, 3,
+			 REG_CLK_EN_1, 5,
 			 REG_DIV_CLK_SDMA_AUD3, 16, 8, 18, CV1800_DIV_FLAG,
 			 REG_DIV_CLK_SDMA_AUD3, 8, 2,
 			 REG_CLK_BYP_0, 14,

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sophgo-clk-sdma-aud-gates-ebaf02d07b34

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

