Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349278;
	b=E8gRwOBK7I9sjGAI0ngcq5Hz8pthP0A3wPAdFv/bDORSPfgjn6yxn9845kOIZYONiP9l
	 UMyyQqBF9Era7OSbPrMEUfqge1f1bLJHniS+bp9p4XzgPcumiVvZH7Q/psS5TrgyYTpKH
	 botVUagIdcSdtK8Ah6h2Bh4GC8KOuMKf9pKfZaklg/dQbf6B2UD7/1jz2ifu404nBKSxA
	 DjhrkRbJnWoQ81przKBz/oPZj/Sjw3y6+bXNvnTRxXIUhHd+AtLbi7FW2NdPjrTWVXLOp
	 ajk8hmXeBFk6SFXZOn10t6HNFv6U2rv3oaxGkCOtnzzpqd0l+Q0HHc8XA9B0M8HcP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
	b=TPmQIfr1NE7H3Tg7lfIPqqoPNFWR2BANdlV4EooZMeKEP4+xfEf+4mAWZ6dGqkhhKAHm
	 lLLOtxTyj0stSS/UySOSzxxjbJLA/faWOCrenZKe0hhJZfgjhpSYHqyYBFoEiKAeQFBqY
	 jpCtkQwcepW25EP+fVVsEwhGnCPrDsP+E3ozuCbezTuvLEQtitU+IC9O1sUZwe9gLuryj
	 V6tf4tV9QkaJTb0FYeciBRUR43FrvXxrAb4s6GJRTPC+z49TiC6kJLGxa2qsUcaqFZYQQ
	 C1TjAjybwS9z1F8Dcd5LkS9LoKyZ+JN3cn4yC3lfYtfJjMW9CONcZQVJOhzMy1nVgmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6ZqSQWu;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FF8606A31F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6ZqSQWu
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86588998470so585266a34.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349277; x=1797954077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
        b=P6ZqSQWu+UYYZFxac1ycEDQqkIPq2RQWgsHiqf/n61U0Cg04D2fHNWyAOdf8OHWj85
         NYFr703VyaJlwP1eGaooPPfOgtIZEBemtR2L3h5CFhKZFOsKWYEcFCqNf/1fE5mlSXJ1
         uvbMinR5tZu3VE3TpXTPkTh/57ebS0xJcT7e9D73hdYmAMZg7/QtLb5yp1CP4kP2YpB1
         RLHSj6J1KjsV31rhRzor4SMAKZnm/N/5C/L4MZU+tqYF0De1AEneTruaAYlMdIlWrhNj
         mlb7L3Fu49ZFz74LppnxXMqtKVJiJ74pAnA0oI6rQhwwH8G93aLKrqx2p7CA/FF+Z3NH
         pcrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349277; x=1797954077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
        b=Lu/qnScTg0zm/OXRi4skcCJNwrR6iNO3ShHJg1vAVnwoqOlA7afQqQhMIfKXq7TlrV
         2auj/XTvuSFe15ns0ZREjfvWRIsF/qgAp2r9GXjkWr6lnNHMJtaNrVKliJIb078PjUH1
         HvKN4FmY0rOToejVfDJJ6gDMVZaOWRapa7WsDIbNH9zkokFobEkV3KrKdPM/TXgbCwgi
         T+ajKRtZ7yPkynTPLBYGMh+PMFZkneFjckAj8rxHpwjJtLjaJt+mgElmn51BYIRgpNVO
         go4HvPfy0ZAK459+Tvx2PKsru1Phl/sUOsn3e/d0jn7VQK1lLlwI7pwVD8i0Idviha32
         l29g==
X-Forwarded-Encrypted: i=1; AL+hErFHP0jB44B401Mm4YJDNGx0LCNcHICv+lE+mAFwUHgqbpS6882PZCXmbYLUvPRPuR7Tkn4V/MYuxks=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhv98GAMwy0kCZd5CSIs0qt3X1MQJOSti/4dMJvMR1JDOA122C
	ugnFZVVldbEc5y+zfG6pXLC109sBAqFhDBK2UouZCXCij5vgJWspMveC
X-Gm-Gg: AZFdTZeFnLUVzYOPoRoqecXtsgnNERkXGS8anNCfJVe3JJySaBE56PqpoLPCyv1ifBO
	L/mL7e+0f6Z3mOYDeziKmq68ygvOX8HQ1nnZ6Rs8S0SPpDS+2NFG7YtY2NjJBg6FsbkNI1v3Mrt
	Rq6AQDqLInMrXD1usvZ4MYAEK65BvP1KE4nZxNIAu14KwA1yLFc3GcUpMCqPcGYuE9ki5U+V7wM
	jWVcRAKKdoEMgAevVxRxPZZtn39ShzdU7OLZ7P58G2Xq6jHz5HX4joneAVxlPMbj7mfBB/Qpt2n
	iLLBVT1LKfPqhw158NLAWES0hrQqBE58s6POn0XqmgKk5fbU23ToOz5URyUswD66l/GEt1lOxzQ
	S2RR/n7mG1yH7H6hVXd8YNUT62lb4LNpuYiiCk8d9UERiPU8bKKArIaODyvAvKidvZk2iZyNMsJ
	eyrp8SeOHre4PU/hFmf34RSP4rjLR55fXTjjhNymgfrMRPY8QmtBpOTrqlAGHRp8DmIysH06ePL
	sVwYJiVNNJRNApeB88PKSyNbIjej8lBejkkhb6eYhSr5HfrkBaVjNRgNQ6GFDWjjJ5c3w2pCpA5
	pXRaagObuDNNGlOMDiZvUySQy8TVZdB1/ZQuPczg/b1FZUbGWQseS4ECU0T6j/heMiYVYvYyaAP
	gX+ZOYduhPt6ImQ7g8Rj5SaubOTsWmabtt+Z4uZIYjLZswmmH+d7XrYLk2ihg36tgoGX2cWxgzm
	djBaC1pVHnRtzR
X-Received: by 2002:a05:6830:2305:b0:863:f069:4b86 with SMTP id 46e09a7af769-8657990d49fmr2271039a34.16.1797349276857;
        Tue, 15 Dec 2026 07:41:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614673bsm2272961a34.6.2026.12.15.07.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:41:16 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Tero Kristo <kristo@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] clk: ti: dra7-atl: Disable runtime PM when probe fails
Date: Tue, 15 Dec 2026 15:41:01 +0000
Message-ID: <20261215154113.2974085-1-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

of_dra7_atl_clk_probe() enables runtime PM, but its error path only
drops the usage count, so runtime PM stays enabled after a failed probe.
When the probe is retried after -EPROBE_DEFER from
of_clk_get_from_provider(), pm_runtime_enable() then warns about an
unbalanced enable.

Disable runtime PM on the error path.

Fixes: 9ac33b0ce81f ("CLK: TI: Driver for DRA7 ATL (Audio Tracking Logic)")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on clk-fixes 65cf6d500df2 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). Two test "ti,dra7-atl" nodes were added to
the DT, with their registers in an unused MMIO area: one whose ATL clock
has no provider, so the probe is deferred and retried, and one that
lists only one of the four clocks (-EINVAL). Before the patch, each
retry printed

  dra7-atl a003a00.atl: Unbalanced pm_runtime_enable!

(three times in one boot), and both devices still read
power/runtime_enabled = "enabled" after the failed probes. With the
patch there is no warning and both read "disabled". A W=1 build of the
file shows no warnings.

 drivers/clk/ti/clk-dra7-atl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/ti/clk-dra7-atl.c b/drivers/clk/ti/clk-dra7-atl.c
index fb41f55d44e7..9762c128958f 100644
--- a/drivers/clk/ti/clk-dra7-atl.c
+++ b/drivers/clk/ti/clk-dra7-atl.c
@@ -283,6 +283,8 @@ static int of_dra7_atl_clk_probe(struct platform_device *pdev)
 
 pm_put:
 	pm_runtime_put_sync(cinfo->dev);
+	if (ret)
+		pm_runtime_disable(cinfo->dev);
 	return ret;
 }
 

base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
-- 
2.56.1

