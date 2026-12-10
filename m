Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886745;
	b=e30abOcjDG3bbKe59ckjsj5adZgoqxzyoj3deDCzjt7jPlNmO0KXqiDmX9rnTdsaqRe+
	 hf0YshpFu6iZGhE6NhLGu7xxeW8m6f29Nudc9d7k1LArhxOpqOwwlWG8ACB7fMdIl8Y+2
	 UYelkXTSWPD+oNgl0g5aHGceP538oBUVx+tw/jxx0BMXEOsEW4kPeBv5cdmDr8B7usDRQ
	 p6U+tZNPBgbfaDtyikep4i94qqAgnN9lSKVq/8Dq1JJf+3QWdJ+qOJLq+G6Qz3d6yaizs
	 grPbeISAMuF34pvlNOmCif0blmHBdWwR+qc1o1J6To1UA/0ovFxuYCYFnLM0+ST04TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=yTnwYNt3Iv8rFtD8RCsZnu56J7dNBRcShFGisgbiJjA=;
	b=THxB0tc2tuLNSWbq1A2Wh8evlz0kcQQBAFdkBCcLculSRrZK9A30I+FqnwPRH/U8IM33
	 q2VaxfA7SgYWtvwQIbbXWi8TV3drUbY6ZAV14eZFoextKAIe9mha9KmGscP9lyK2l0MPH
	 fr0FLZMyh3eUg89KI8eQLI8u5POOLt4o38qg8ynCd/RrvpILl9BFZOqOhzH5jKLrP4x74
	 d+RXxmz/kAp9xBh1eXWF5uTb2pK6rzvVGjFhOIROHmr+nrMN7cMbXN57qtGeFdFJtmeye
	 +kXYG/+u/FXAJz3EmMaorfq8yW578z0SmB+768jqttOydgdw0smvnPX4r9qqM8mJXpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXaNiWNj;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BF9606A334
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 07:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BF9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXaNiWNj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so1693445e9.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 23:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886744; x=1797491544; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTnwYNt3Iv8rFtD8RCsZnu56J7dNBRcShFGisgbiJjA=;
        b=xXaNiWNjvuSOSikb6DKS2DpEFpyv1sVAxatu9VDSNmKpExdG59gFC7QOeKSiZkxrsg
         0nIRHCYyNOutixVQoFtY7B9RmWaxAq/9cbw+8p3ChJM7i6IU+UermNUrlAkxB9LgySCC
         4w9DLoVvqTm+2EC2UJ2jDfWIvY36ku2QQibfcoXxPjcWxubtScfJYBQkqGo94vBYgQE/
         W8KORew2RMx2g9PaoMq/XCRC3RN4cfU+ZsAQGaVBZYBgdO5Jrs+E2jY3e1vQ1yk2uCeP
         /AOYBMFBQEdZzdB+kDMRfXkqp2bAogQGcsFv3HmniUg+RdifKy92unBiZk3F/xmx4Bsf
         EN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886744; x=1797491544;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTnwYNt3Iv8rFtD8RCsZnu56J7dNBRcShFGisgbiJjA=;
        b=CAit2QKJ/MDQUkkuAMbZgn77K2ed6Lpv9K4b9uAtCR+6D/ZJAqz+Tmqz4EOIp1s0fE
         iHyHjbXXSXwDt/zPHngQNWCrA1TicMdMGC+Yr1PLGLeijKWAbq71TgvZYL0MWN4lpNDw
         gE7LXWrWMJ1PZJHtSFfnHDCrJjWVFGFfXHIvh/uS8NOLD12hCkRU8hoyzEkY6iRd6jLF
         xl16Z990I9PYlJbUWUxd8mXUVv43zJH+kognVtda00K/WMy+tSsIhXs++B9Q6IW9zNBU
         ELME7Un+w2eMefQR7caU7KSVr1Oh8sHxNDZV0LO32iB587w0//SNujo/9kpgaYBe3uan
         lHmw==
X-Gm-Message-State: APuU4Z9PXB3y4zRvoElghDB+MLRYS4y6MPIC4iTOc6LCOXQgle9crWqo
	v1NsDttu16inzMXfvHg/ExI3f+x7llf2f5ipepowA/v0tWCkyIbO2/ab
X-Gm-Gg: AZFdTZfdO1R3QUalszHy7GEK35UxhKKwOwjVzBOqge9/Dadvqr9yJTpaxWrguqzKfk0
	Zd1qnpAiMXM10AG5Qk+a4Xhr/aIQQoJs/SB8tIS/dMi62RFhJaqaGk/OsCrd3z7swnzd9DPwvQk
	m9TB8rZNvJYeoxXmUUrppJshAqECz4EGGvfILPpCzd3UTqJRynOcRFRO+GzLOI/V2l0cQwdphFp
	bt2i1zZtf2lCQzfEmBn6sBeqiTgg50R7XQ1WWk+PEVRxFcpTy1RiMOGNDYDBOp8fVV+37fk3G7e
	mnRQ40nMgbfzFHW4Xzay7GCnRZLTfv4Fr0PV0esfEj7oDxd1mRcqT6RS7QmJ4TaRvAhpxpbIIUd
	NqNHF2ypUF37+jmusT6rbs5Oc0Pr34SFQ/w/8PQ7n4IWjG3m/IJaoZZv8PYdrQDiCpuHglVonIC
	yhB+RkpK9NibfIMRKy0xTPEjN91MMJ0UpermtZuwmorCPiiG110o8ZSvv9tVPBrcyv+G7LhFpF3
	cZSMXm0y2L2EhU/lT0ofJEMUf8w9E9siYHiVPYFLezg1hBz7PZLjADNLMADZdw/xNim422vY2GT
	EwFgX4uYaar8duLRsOXGguIjCpKaDVFuHIjGkOoOVg/eicJ8UHDUv7mZzyCMUqkh
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr92857295e9.34.1796886743742;
        Wed, 09 Dec 2026 23:12:23 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:23 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:21 +0000
Subject: [PATCH 2/4] clk: renesas: r9a07g076: Add GMAC1 core and module
 clocks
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
Message-Id: <20261210-eth_t2n-v1-2-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=1490;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=dCEBglHpmJMjhHXAhGDRgycmE1CaT47hu9SjTNw7Jfs=;
 b=ZXNEDp+14N2u6AuuCmiAw6t755Xoq0CG+Bbhd4JqK2hdNqNr3kkmhPlL4odbqpUZe4Q+oi5fM
 hrlYtSyLfuKDdEMhHTonBZdQVRI6FmnyT1xI8CAEqfglTDzfpM7bny3
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the ETCLKB core clock and the GMAC1 module clock (MSTP 416) used by
the Ethernet MAC (GMAC1) on the RZ/T2N (R9A07G076) SoC. ETCLKB is derived
from PLL3 divided by 8.

Extend LAST_DT_CORE_CLK to R9A07G076_ETCLKE so that the newly exported
Ethernet core clock IDs are covered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/r9a07g076-cgc-clma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renesas/r9a07g076-cgc-clma.c
index 5ca732b19903..13ee6925fcf7 100644
--- a/drivers/clk/renesas/r9a07g076-cgc-clma.c
+++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
@@ -28,7 +28,7 @@
 
 enum clk_ids {
 	/* Core Clock Outputs exported to DT */
-	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
+	LAST_DT_CORE_CLK = R9A07G076_ETCLKE,
 
 	/* External Input Clocks */
 	CLK_EXTAL,
@@ -109,10 +109,13 @@ static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
 	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
 	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
 	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
+
+	DEF_FIXED("ETCLKB", R9A07G076_ETCLKB, CLK_SEL_CLK_PLL3, 8, 1),
 };
 
 static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
 	DEF_MOD("sci1fck", 9, CLK_SCI1ASYNC),
+	DEF_MOD("gmac1", 416, R9A07G076_CLK_PCLKAM),
 };
 
 static struct clk * __init

-- 
2.43.0

