Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217844;
	b=1t7OcxK6P7Kz6bNHTnmlCZqFKGiU+tj0z+GU8moZXRBsWWExffca1XBw5bcxnkPdcbbN
	 6gdaBfU5HUD//w7oDAlxQHpTRTyU0Hb6BgWGRi07Xgm2Shu3y4sc4ktgmvAZY6RqTO6ZP
	 ylHuQsyR1DyiWk8P/J6qJXQYnWU+cxeygoQHznZ5LgNX7rW/DUO53X9452i8DqVpe+Xro
	 Y+pZ6PSxggfQbU6hpwiZbkwJ1EQeJyurRqCC0guHnVyricA+S3pPeD9PSROj0DfsEhS9y
	 PqqW9OosAvI+noNW+PLlge5h2U1/0tcqmgnSGRU6hUJQv89T0Y38Y/pzJG7LHiO6WuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lsowGkxk5kgagF6M63mJC5cPDh39oJBE5lFEVoDB+tM=;
	b=1LfSGXNVdsAEv2RqvbX/oIObN8zBlQPYrq3i/TuR8ZoaENqlFtU3av/X+wmSu/wSUbkS
	 UANu/QkJFfRRBhtSTTrmp2IcH3sIlMO1jkOJaEaTIEcLbgyK+R/qpsyz/wsPSdPk/eqDM
	 vqHwtDxWvwGVzEem0v2FHjsgJGr3q0Q9xaFJZm+JhyesIP5SOuzko5muwIypo33t+ekii
	 ZRlzUJ4SFJ+6KTz5Jd6zNw9wXDA4Lb7KTlM+xbZ8FY8qJiPUpD4EGHPyRltT9KWDOdnIA
	 VXszHcL/o7mxL7ckeux8va+4nlUQpZLiWeJ2nnmG4ItlFfT3u52rUAXxwiuBNAyBRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJWdhPrJ;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEFF606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 03:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJWdhPrJ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1920244a91.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 19:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217843; x=1797822643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lsowGkxk5kgagF6M63mJC5cPDh39oJBE5lFEVoDB+tM=;
        b=VJWdhPrJCJMgvvUBzUrBCi4VRScTAMXLCYUgjxhFoIkQ7KPrZsh8i4/CmhgNgLUFad
         SgOHulTPf8+HH6OR35mCg2zrdSYTe7qJKb896X6dfmc3RncvWzyYGPRKYpeXdgzbm8ql
         Am8aIG/K0AAIU0gbg8H7crn7+gpgPANucI1LnjGn4rQ/7TrKL+PoI+j0grdjBsmpSLa0
         Tyu0YPSCc7Fb5Q8ZZV4h0Ti6ycxxHsV06FujIG8gpQBWqhpmTU33KyZ0SRYswHulZoD5
         j9mEvy0DKTQKsKTXv8LWBcJ6rrsa3mueY4Eavw0bmI3SVrU0xgZKr9025UyJ8XfcFUPV
         W79Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217843; x=1797822643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsowGkxk5kgagF6M63mJC5cPDh39oJBE5lFEVoDB+tM=;
        b=L+XiESESF8Q9FR66h9SaF5rcA/xSIJIubmUNpqKZlKxuPQe4yjeDkjQnDlRWh2KTQv
         zhTRP7sjMqQWdWG4lot4zdG+GylysMRpAb0Id38oFXJIF4FK02Ql7160yYs1hOQ5/jTO
         0rskD1007zSaxKLE5MbcWYfnUmE5PQi8cLIJDiAyyA6gyZSkMrlNjIxQdVBBn8wg5joU
         nMbOmnyf65EVlDgujhCZxRAVYmc6JMBxhMDVQt7BOsDG5RaOTVVEfGoMNkezh2DH9qbe
         AW2WAcdDR7LGzT0K1CoD2APDrQ2GTrD2sKl8s+LPIfUcv5rYb2OVvxAeuSruSJJqLCa4
         /UXg==
X-Gm-Message-State: AB4q+uF3e9+6wLfx2AtrbXiuSrpq/pMnl7iPlOLctfg5vB0i5ATFcvqD
	qbLa9SoP8oUGi0o+DRboq3GESEaTYQ7x7S84n4uHzNKysWUBgTXaEWj9
X-Gm-Gg: AZFdTZf7xuzqWLdi6FlsZLIyYnq20XoDgcrF/8q2h+q7DCB55kbGEc815KwyT5MRy23
	Z4UP0lo/v4s6mfRvlQSO29T/81bh6zYZH62pMCTB2j9UphUlV/2oJRVzdwNI31VdvERoVhO5NuA
	LSA52K/HdDe/tqJ+UkEaNCC3E93PfgrG82NQkmZKfsP6RHy+/8D5wzUREeLRMK/OfCGbtrSKnpt
	e/rtrBSujtU7sKoqwekhuJ4SU/pPAzgRxjSurmXfbhfYFmrOMWRf1oM2m/3alavAOHoS1RMuHo1
	q/9ebjd8/PpKmZzMFMyE+u+PLjPldEv1TvmqW4A1hfNTi7abrQCubakpMrvY2CjkHqmm+VzROjX
	eaPO1oZn9T3GxBSPFuf0QGirCBMvBy7HCftyRECQgpS+h/k9gpLIdj/teiOjHQOiySZK6noDF52
	G9ARRjgoudDYq4cl3ZhUdize/efuMZc/Lnjnzvkr1AChBLBvMvNMLIrBs1JSoMX/qTUqKq1XQIY
	MvV/PKD4RHrKy45tRpaMba+vBBjh0wltov1+XONE7o8mMeE9u+rIhEPeGv5I9JzJnkN6easiA+w
	5uwyeMfsvpbcZTIx5Jg2K2bHnYSSOMpf/fepv4qbGVi7XXSZMmPZfmI8WgxyN/kpXd1S9yXzPDc
	iUvqQGW3qnCAoAy3H7c03OWFvfKpArtNJt6T6YhuNT9OwDRT1URXmMq/e9NznFS1R7cvq95OpWt
	iGi7HaXCFkEt4InxLV+nK7OB8xlGJgxs4Ot8nDvI/ytm+aO+3uDNRu2v7ZBKQ=
X-Received: by 2002:a17:90a:d888:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b8ea026cadmr3439923a91.51.1797217843522;
        Sun, 13 Dec 2026 19:10:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm14199587a91.2.2026.12.13.19.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:10:42 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	Etienne Carriere <etienne.carriere@foss.st.com>
Cc: linux-clk@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: stm32mp1: use devm_clk_get_optional() for clock dependencies
Date: Sun, 13 Dec 2026 19:10:35 -0800
Message-ID: <20261214031035.956233-1-rosenp@gmail.com>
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

get_clock_deps() looks each dependency up with of_clk_get_by_name(),
then takes a managed reference with devm_clk_get(dev,
__clk_get_name(clk)) and drops the first one. That second lookup uses
the provider's clock name as the con_id instead of the clock-names
entry.

On boards using the secure RCC, the parents come from SCMI and must be
named "ck_hse", "ck_hsi", ... for the RCC parent lookup to work, while
clock-names are "hse", "hsi", ... The second lookup therefore always
fails, the error pointer is silently stored, and the device ends up
holding no reference at all. Nothing then stops the SCMI clock provider
module from being unloaded while RCC clocks are parented to its clocks.

devm_clk_get_optional() does the lookup by clock-names, returns NULL
for an absent clock, and keeps a managed reference, so use it instead.
EPROBE_DEFER and real errors are still propagated. The devres entry
holds the reference, so the clk_deps array that nothing ever read is
dropped as well.

Fixes: 21e743300dd0 ("clk: stm32mp1: new compatible for secure RCC support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/stm32/clk-stm32mp1.c | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/stm32/clk-stm32mp1.c b/drivers/clk/stm32/clk-stm32mp1.c
index 8c36f54a0e2b..2cfb1000e21f 100644
--- a/drivers/clk/stm32/clk-stm32mp1.c
+++ b/drivers/clk/stm32/clk-stm32mp1.c
@@ -2311,26 +2311,14 @@ static int get_clock_deps(struct device *dev)
 	static const char * const clock_deps_name[] = {
 		"hsi", "hse", "csi", "lsi", "lse",
 	};
-	size_t deps_size = sizeof(struct clk *) * ARRAY_SIZE(clock_deps_name);
-	struct clk **clk_deps;
 	int i;
 
-	clk_deps = devm_kzalloc(dev, deps_size, GFP_KERNEL);
-	if (!clk_deps)
-		return -ENOMEM;
-
 	for (i = 0; i < ARRAY_SIZE(clock_deps_name); i++) {
-		struct clk *clk = of_clk_get_by_name(dev_of_node(dev),
-						     clock_deps_name[i]);
-
-		if (IS_ERR(clk)) {
-			if (PTR_ERR(clk) != -EINVAL && PTR_ERR(clk) != -ENOENT)
-				return PTR_ERR(clk);
-		} else {
-			/* Device gets a reference count on the clock */
-			clk_deps[i] = devm_clk_get(dev, __clk_get_name(clk));
-			clk_put(clk);
-		}
+		struct clk *clk;
+
+		clk = devm_clk_get_optional(dev, clock_deps_name[i]);
+		if (IS_ERR(clk))
+			return PTR_ERR(clk);
 	}
 
 	return 0;
-- 
2.56.1

