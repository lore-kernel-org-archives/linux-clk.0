Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214654;
	b=ON3EWj5cvLS4YIuqHs5LZjZbxeerW5aElA4faXs7FfCmpHjVCKFbANH1HjJ3KFCNBxPu
	 veJ4/f0hb/bEupnKzTs+vzQqqf4GXRbytpzRjtSlqfCEKTnxbp8J7zUHvJbMPCe0wbGX5
	 N1hU0cNL+USYSGViGyELPOSNach2Ze2/xdTW77cd8DctWTB8i7G3avkyI14JuUNNXtNQ4
	 sIrudM1nFTFiQoLOk2BW4BMC/DwUbcaX5EZ3DNnVHnlswZEtsWuvHte1/0QNs0ZMwCSYU
	 13j9ZfnoX1/S2CxLrynCj8e5tNmUKE6nW4NR65A9j2CnF9qxEbKT4Ga2rOOtMGcLk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=duYtEQ+lAuP6IOvPlJvs5PfMqQiATQGLtVsJ5/2AvMIP7mZp1sHXpo18FUjbtOI7QEmg
	 HpqxsGSk1xgwH997yaitOAe+AIdoj+hcw3Mo+V5jDPMtpPrM7ljroax0bCKwxoWCw6KeX
	 57OfCXSxjC+jAKHmA6tUFg3VjQORKZOrQqLbyBrYuUzTUV2GXDENg0h93QiKOzALnxbKj
	 NnjFbWq1M2dCMi3qyX5qNOKH67d8do9ualRSmxr6G3jBr4ZWcSIRBvuTXwiaL/9P08E3T
	 Mn9Pmir+k6Lbu/3hJnkzzJwcJejlFbmDhA/3EQ3wuLPmRzahAPbVrnLoJbxQNQxbQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msGwRJvY;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C85606A32D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msGwRJvY
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57e47de950fso1473912b6e.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214653; x=1797819453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=msGwRJvY8F1Ppl9XSmc/8aVH2ozSsQ8jOMPzweDpxuv18nTZBPimj9CtzbfxBZuj+d
         q0TXbn/Lk+jXhQy2NMjGpnqy+c1lE7dIznPUcIL4F6wg64SXxaKCw5lY1fgXi//sJtl4
         EWAhrXDpGbl/a4z5E05LJovarHERd6J24lkmpSfHUWgVi2evNkfSniCKLUpmeNcJHOGX
         rDDj8j373xPV2JQ8Gho+tXvg6xRM50sMuAdV/MNhr2zjJbhnNvuNMxsNKu5MyvsMCFa2
         GPwM1sw6H7a7gGEuSUZ2GP/mQ/VG6jIT4kpkyIWetC+cPSy4E6yXrLAUY3hXgCDPhav4
         KKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214653; x=1797819453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=vozA74jpOnZk3GZDV54avGwHGMxGb9T7Y4luqyuCRytliLr+G4eAyAFW8EwLr8OFNb
         uEe1oqIySlHJ3i9Ee3Fd32DxGARk8VzpXuK30Aig7/FmUyfIECwIh9ewjV0aJHQKwiHX
         rGSp9bqDYHLOUvHpJSTypfMFyXzQ4OwEw6wJx0Kat6gnimZ3Vb+X4QiuWYMmYxodAecE
         HZNQee8nN8Z/XpWN2G2QvMNtDUfRoHfTcu/6Efq7Jjag1Xq2U+YhexzzfG/ja/Dq8sI/
         1UYBIuFMIKxNyN58qgF/jB9WK0JWB8x3hihFe7Y/dwr48NqVHOYHR7EP9LPqUTnqQSRn
         fA/w==
X-Gm-Message-State: APuU4Z/gBMQUVsgi+gWsRNggrNUGD6jbGpxJ0bW1v6buNzOG4p+2LUJp
	gGFPqfRja0BzzlHEnoFMdwbECvLjfpRR0WH8SDw0kkiCJM1FTGJH6sjo
X-Gm-Gg: AZFdTZd93soIPPLjXoXJw3ikUFzmUvZaqOLQi+ZK5r/CNv44EutLFPMA2vYwTMt0DEt
	5FsOW72exqbFZeGrqc1BSVS5+bvGeMQxO+pBj/zf2TZDCaPfzjIB8UXBhQ9XFO9INS4EThtPX0+
	de0PoEa48ft/kpbSgGA2c8t8eVuOUhW0YtT1/0FOPWpupmTiuaCqOvu2XhNdqGrhfSa6KIqGJpi
	9YtGlrFreOSqlUQoZA70jeo4S8+TDGzbBSf2cRBSutNF/n8rtvgiOsKKCPEm45LXvm7Y72Kwnk2
	1iSGihHrKiLXptxAOEmHynB3xdDOC37oqoKANGXFjYW5KYfz4XJIQVKMzIfXyqEcJdBQ2ulSsq5
	TJHFKLE5g1dx2pP9Yb3kni73N9poCkAErfaM+5lZHFuzute9+67x55+qmjDO1Hf4pIjTt1Ay4us
	+Cw6REXZRfqBct9c21yXp/6xPK4wcZodrem0slRe8xKcXnlfiL2ANi3nK/gWmy5lV3ozUsfCQgn
	nNHgOqA5Nfdx0P3rmpWr9zY1IcYSvyyfTo5yxk6JwYPDscynOcEbP2ouSvyaoRzdUMoh37lO/6x
	cs6H+oMpNzONPW6IVj3AW+k212os4Jag8kGkmmetd6HyOtr00GaiZkiiqzyAYelEHpi/D7sOAIS
	8YmLkIZD0WCxMtwdFM+jJg5tyB/xsiS8TIBQ3RCO5F4KLoLhn1zPVrDn1CT+ioBYfcbDnwNgBIs
	ssWYsLaHf5wDvEJH1oxF7s2mo3Qj3RWeuUE2IOyywWUYB+fRnfY2KbG857j3TmX9+7sz/MjQgIK
	itD
X-Received: by 2002:a05:6808:c2aa:b0:571:a186:d6bb with SMTP id 5614622812f47-57fedd7a9d0mr6226591b6e.57.1797214652736;
        Sun, 13 Dec 2026 18:17:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:03 -0700
Subject: [PATCH v3 04/19] soc/tegra: pmc: unlock only for a prepared PCLK
 change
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-4-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a PCLK change, the PMC receives ABORT
without having taken powergates_lock. Unlocking it can release a mutex
owned by another task. A nested change must not release the lock held
for its caller either.

Reserve the change before locking and only unlock on its matching
completion. Keep the rate cache up to date under the same mutex when
the provider reports a reparent without a preceding PRE.

Fixes: e57a243f5d89 ("soc/tegra: pmc: Query PCLK clock rate at probe time")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/soc/tegra/pmc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..87f2ca6cb720 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -451,6 +451,7 @@ struct tegra_pmc_soc {
  * @domain: IRQ domain provided by the PMC
  * @irq: chip implementation for the IRQ domain
  * @clk_nb: pclk clock changes handler
+ * @clk_guard: identifies the clock change holding powergates_lock
  * @core_domain_state_synced: flag marking the core domain's state as synced
  * @wake_type_level_map: Bitmap indicating level type for non-dual edge wakes
  * @wake_type_dual_edge_map: Bitmap indicating if a wake is dual-edge or not
@@ -499,6 +500,7 @@ struct tegra_pmc {
 	struct irq_chip irq;
 
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 
 	bool core_domain_state_synced;
 
@@ -2593,15 +2595,25 @@ static int tegra_pmc_clk_notify_cb(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&pmc->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&pmc->powergates_lock);
 		break;
 
 	case POST_RATE_CHANGE:
+		/* A provider can also report a reparent without a PRE. */
+		if (!clk_notifier_is_prepared(&pmc->clk_guard, data)) {
+			guard(mutex)(&pmc->powergates_lock);
+			pmc->rate = data->new_rate;
+			break;
+		}
 		pmc->rate = data->new_rate;
 		fallthrough;
 
 	case ABORT_RATE_CHANGE:
-		mutex_unlock(&pmc->powergates_lock);
+		if (clk_notifier_complete(&pmc->clk_guard, data))
+			mutex_unlock(&pmc->powergates_lock);
 		break;
 
 	default:

-- 
2.53.0

