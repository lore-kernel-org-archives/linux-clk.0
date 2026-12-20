Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807538;
	b=fonmU0nBV3JcAx6m6c/vm9KaMJBXGUJc8AmhuEQYC0EmT5ciG/qBWN3GtiTQPhXCR1ng
	 L93lVSdYC95CC3VT6+SaZrbnBL3j3O43CuaOc+ivdknKkIaUBjdEufySQDvmjDMEDKNIn
	 YhERNrOIT/7vlOMMpoEfkEPA6WJiZIe5S1rOYa7vDdgaBo3SxNy6Sn0RoBrmh81rgnQmk
	 w3lRsTA69XMWEgmthheyRq8J3fAVjGg05/bjKx3Rhlw7zWblPEmPv1y59pu7y9I2fO49F
	 +0aGASapjvH4chi151PrRRwmlMRGhMn8Sr4JitF3aWcyzIOWh/AdIT1RqNWel7UCKfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nkOxLzvPpJ/XXo3AvupI6bSG2EmPRllhkUdmJTCPFUo=;
	b=gBYs3kUaTSbJvmrVw495NXFDRPRHiiUEnsQr00K8p+c2Uco8QULzBN5eDfQaie4X3nkb
	 6SUBj+tOpzhN7TQWXEEYY2fNqeFg7ko6Zw5R8+AesvM5F/Y8ThjzrBu8IZ7nlRDEcvASM
	 SIWq9dpLBGsKo0NaVd0Pw3EGExjvgc+sLUQbC9swIfVpp3OWDrc56obPwTl2wq4v69jsE
	 Bg1xaIsHuMiXK43jLIP83i/ayCyo83QdTE7XCHzbUbgjdPWrKu7Qb+it35VFm8W4uDP1G
	 E6OX9TMMaH4XOzmgorQ9WOnr2y8ixJergYlCVxgU6IAzyQBXm6y1/1L5rqyj4+bN/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXJu37gw;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9919F606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9919F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXJu37gw
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1500741a91.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807537; x=1798412337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nkOxLzvPpJ/XXo3AvupI6bSG2EmPRllhkUdmJTCPFUo=;
        b=vXJu37gwBGAp5DWwMbS/N4O/IAGKHG2VDqiw0xoIgsnZkK6bjUMWeC6UEOCIut8k80
         hy83flYQtqykVVRUKq8doK08xgywsu28njswJCDD38hJrWpiYn7+/JNvxaw9DYI6Tcc8
         Msx79FwVgkih3vJfqRwKvzqMEVOaO3D2uC+3yq0w1oipC4KI9VwSMD9zH3nhHMd0UNBm
         BxmZ0DNMEFXxCgnTREVPpgkMf7f1fvMGg6eFqbx+H02EBIbpYMlHoPwo9Kwhc18nvpw+
         1/Rr4ENZmzC0mt6Ze988zq9+Z0oaQm2zrRGgixhxExxdYUiYOjNUtMpvzTHGFVWVoioN
         gbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807537; x=1798412337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nkOxLzvPpJ/XXo3AvupI6bSG2EmPRllhkUdmJTCPFUo=;
        b=XwEkVQtjWH4s3zgSKjafTpJ0+eT9EbnXJjbaogWFsZFa+y5/8iN/2EhEoQ+tB06eW1
         ny018KR+bLk9OZI7kAGmfztKmv054JwlDUSxP4PkH0/9rLkKb9k3qiA7wi8P3xud+F1x
         mqZv4xMUkOze24u+SNswAImslLLzvHZcg3rrYrDOUKnGru4rxdy0ihdZfto9pui5C+Dw
         ff7vX6zYPLnyd24CZgpDxP8Vkrn7R67euEhjOxd0HJEd6a3oct1N7rdtJX42WA7hdKny
         KmrjGLRGpT30RbGJxc04+fTjsToPvpvBb9c27yjXPFztu4jHvOE9EQEFYO24yl7pOH6W
         5RQg==
X-Forwarded-Encrypted: i=1; AL+hErGyAiWaLoCTs/NNgRSq+cymQliB8n8YfSFYyDbmCMGNMFE51pxQ3guWyrdS2PaB4wqoLz5LsqSZDWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/0DtBthMcG8D/2XqD94mPQvXOfoihMXpS1zjSTlxAdPj1TcTF
	un/xQ2NJc32bPIk4v4kLQBKDS87g5MjSskv1S0E42/9sUzsfKwA4bZ73
X-Gm-Gg: AZFdTZf8MD0YsIuu8FV8CdOScPai5lrBJlU8R2ZLf9IeLEjYAjB8kn+mmilq2LLQMHo
	r41b+yQqKoS7YjQnT2/h7rl9qQHzYvIv5No0CrXmw/Dwdi8VYc2JsJxkYXWx/Xh86f8ilWt/1jo
	SJtGOOGLWVzmuxsI65lDTHDOJBMTvW75c4z0sc3xTEfDraDXDlUd79yPb1Nxi+39/tp4EvF8P3Z
	CfuFMLlK+8hJhd2/qdx13hbKDqFvdtmp8ogRphOT/NtatXEt1quWankUd954hiIPAEBsHMOCZkq
	Wb1Oo34i88K6N3oYcmqkRoPxHXrAY7vWogbnMVTvRmleMciTk5Hj3nRKOJ9fYZdRAQDQ0vtcsdo
	IHFSaozRStvZbE7kyK9/KrJjx7trAWuDndMcLTTsEON17mgUHDIenMQJL5m7Aj9oynpdIeNpRf/
	eur539/shhwJepKBTNl777anVgonF5bugUdv3tCuehIi8VkN/IqgzYDC2uBTY7fpDI6mpxRQUSg
	hi2Olu63G/OUky9yF3S9xLBgtAsrbzOqSmcQlRuOpmoQJ8wGbOQmrQR4EvS2CsPuEV+ThOp3RTe
	+UOt8rwkMvs9OArU2bXODD1UoN3sV4LwtKgKixyxuUeBkLu1Jjh95YgWIPSwxXr3zzpiUoFjGCr
	2PuuGymEXgSlqaHCGNMXD2uPFCAimRZphHHL9x9H0KlyhPEBZsZ71nZoAs1pwizo+60FRokU+6U
	Mz5DpaVAKTEMKh0Wu09MBnHC7mDswgrFn6BxqKJXbhBtoyVLDANem3g/S+vUE=
X-Received: by 2002:a17:90b:180a:b0:3b9:c166:5ca4 with SMTP id 98e67ed59e1d1-3b9c1666316mr3480802a91.44.1797807536849;
        Sun, 20 Dec 2026 14:58:56 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:55 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 4/4] clk: mvebu: don't divide by a zero ratio in recalc_rate
Date: Sun, 20 Dec 2026 14:58:39 -0800
Message-ID: <20261220225839.275525-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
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

The core divider and CPU clock .recalc_rate() callbacks divide the
parent rate by a ratio field read straight from the hardware. A zero
field, which is not a valid ratio, would oops on a division by zero.

Report the parent rate instead. Returning 0 would only move the
problem: the NAND controller driver divides by the rate of its core
divider clock, and a rate that is too high errs on the side of slower
NAND timings.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/clk-corediv.c | 5 +++++
 drivers/clk/mvebu/clk-cpu.c     | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/clk/mvebu/clk-corediv.c b/drivers/clk/mvebu/clk-corediv.c
index e26ada3c29ae..7d66498a25ce 100644
--- a/drivers/clk/mvebu/clk-corediv.c
+++ b/drivers/clk/mvebu/clk-corediv.c
@@ -132,6 +132,11 @@ static unsigned long clk_corediv_recalc_rate(struct clk_hw *hwclk,
 
 	reg = readl(corediv->reg + soc_desc->ratio_offset);
 	div = (reg >> desc->offset) & desc->mask;
+
+	/* 0 is not a valid ratio: report the undivided rate, don't divide */
+	if (!div)
+		return parent_rate;
+
 	return parent_rate / div;
 }
 
diff --git a/drivers/clk/mvebu/clk-cpu.c b/drivers/clk/mvebu/clk-cpu.c
index 0565a7a419ba..660b85878e6a 100644
--- a/drivers/clk/mvebu/clk-cpu.c
+++ b/drivers/clk/mvebu/clk-cpu.c
@@ -53,6 +53,11 @@ static unsigned long clk_cpu_recalc_rate(struct clk_hw *hwclk,
 
 	reg = readl(cpuclk->reg_base + SYS_CTRL_CLK_DIVIDER_VALUE_OFFSET);
 	div = (reg >> (cpuclk->cpu * 8)) & SYS_CTRL_CLK_DIVIDER_MASK;
+
+	/* 0 is not a valid ratio: report the undivided rate, don't divide */
+	if (!div)
+		return parent_rate;
+
 	return parent_rate / div;
 }
 
-- 
2.56.1

