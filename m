Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720112;
	b=HQiIqZdfZFHr5KRA7632ALm8AEDT3OT5in4jEkIvx84CEqDPzYX6jFBJSmDiCJh8xVYf
	 Ura9vTTF1izASQWNVT1kPk80djEPkBfALYjg/ocRVC+MI1XAh2uCqjG+48D2XzNDiBWTd
	 zrBiujVoptl8xR2TmNMLIa6Jy2kuP2DeIxPPHUBQaK/8h2wfpC/BfzeoqxtsqilfRzGbu
	 x+jGK4o5uyx1upmXDI13UZN5G5kFEixoFJV+jbEUetcRpToq/jxdiK4yzV/6zs8GPj9Wk
	 VrPEkuOdHcUp0MtyXpGfh3VvkeO5aep71uFJyYHw/l/8QwBPjY3rXUwIwveA4zHQWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=0/zlZYOTUJsm/0XNkLGv/CgmRk88RxcHq6ofxxKe8zm9MwxVBzY4el4gbgxFRkoaSlgT
	 dmmXRhOL8quJ+4UnvDJakh2WhmuLF5aQT8LwSTfI1AuGISWdDPJpdmbRYw8UeTUxFqbpD
	 UAUSnVr5/RMFZgWxhBzoYdxAll7X1sMAMs/RM/+U6xZa2ZEr1mhF/rAz14oRESyYcQEkH
	 Yr2+Tk08NYQnc4TxUK/1Rd53YFD4A9xV5WZctH66GEcbqEyGI814C78XHxuUF6qzc3CUj
	 PAdWXlTUf4FLqnicxvRtENjBs3AHn9pd+fCPZz0UoxTaHYYSIzqc8cAp+sPwLbMk6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnehm5D;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EDF606A691
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EDF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnehm5D
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-483a66818edso1883606fac.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720111; x=1798324911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=KQnehm5DQTrTqdG/O6OS/9UML4O4Bg6vuRDzsXwUyjH3MjJdp1F8ZdR8tfh1+onyF+
         /sZcVKgAksuSBl6lFwgoWNVnnrGr0rg+QiU19Qphawnx3qpVH7cLYQ+WcTa3CT5RLARr
         tICo1Ko6vkC3UdvMwK4DcRbD0PpW+sL7fZHG32TYnyN1RZTP13FupfPGT4EQvs3FVQCd
         QDBIQ34r6b3y50CVa+dESGQINlarnPGgwR3tVB4ZrAfQmr7g3DHMxw75+ZrM6oonttZw
         655wxQdJRLoi+jIkFhH5ysbeO/+5dbc0j0jr7suGFIl/6qrMzC3av/LWgAzVFpq1G2QA
         zrTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720111; x=1798324911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=LAoVogjA92o3dWmhk4kC1aB1y/CoZKxKQ6UdyDRXYqPOSjwdFKJfvqtSMG1slMrGC2
         OBx2/tadvwonNmT2W/WEy/0schMmmKthMPX7MxlK+55sgrjksbqGFPZzTC/jP8jS6DK1
         jH7H5En5SC6tNqDYTIIgU8xao8rf+Id1N6Ia7k2wf13NTEAcYPOi+iEvuCzSTjqNXR4M
         imgnS0Mkr3oumHcsEf0Dkr3TSM+drGU7eE3KV6wITadulH7Uie/SCjuNL6vzRLFGQP9W
         DjGK3s6cEkyBs9aArvzK6TsECHRwukN0jGY616v4M415XolmTprtIfR1QkmYG+89EQ/v
         zFsA==
X-Gm-Message-State: AB4q+uGNUT8RloET3TYK7X26zMCrSZsPRacWszY/IrjCiBRZ5hmTU1iH
	P7Lfm3M6Df4YbpPpfacUXssbPVLkiz4Hpuoaf83ykIcbcBGTLtU9sDEp5gRHqmn4+Tk=
X-Gm-Gg: AZFdTZfcHc6O+XYYzR8Ot5e/GoxsrraKBvB7u1tC6vgd7hJers0fZZfQC65vxKRDOn1
	Be939Z9HChFZ94r1SxSmzdRBtt/MlPNCI8OAKGcBcPW5NvV0ZOiPWPFZKK8cwdV0aqK5hL8+GMG
	Uoz/JaKADJcUHzHSvm3eqfBhe5H8LwVkqZPhkkvKQNcnIcmkHasXcx1DUuCh3TznixZsOH23Rnp
	JkVSnESetarUEh03MnYGipbxqS6wEcxCklScR8L/desVTSjQupyTB/3hoieFhDscSHIubFrurOs
	F8XdohQNkuVKNTjqzKDuApGZhEISU/22R5YmA5D532UcwGtmQtTMn4nog++0YWy9lVAVbQ+KoSH
	Xb842/+escVaqYOch+eIkXQkZNqCxvbMY2uoKsLGiCj00hcX1068GkBSPEb5pk9Kv6h7zMwUzme
	udmLo8ZLo3pizrE5ycqeLhik4u+yW8z/JG1ff1GDlxiibC6ICvkMnKXPmid33dNzjMReGAtkWyt
	dVi1jLPfigx2OnrwYDJE1hfKYczL9F460gWt2ysA+ULYuZIHyszOxmc8b0nroJe8+z5DGnoeCAU
	IY+UH+A4QFs6ZhMrHMygChe5t05NPy6CgVGqpZYl29QVdJKtTecekJWm9N+0gkvZR9lDCIqgojO
	WXrsQHa0LcfbhHdCjXoMkL3BLTx1w4NQpwQlpOp6TQ3dfQ5MlgsKb8SE/dWIjAPCZKdw9ugGm++
	REqq3WApNRtTOhC55wtIbq9ZcZkZ8m4V7kfDQLuBdjkFAHWqILux5ZkxcpjfpQ/zitNKl6fKT5H
	Wit
X-Received: by 2002:a05:6870:1d0b:b0:4dc:120c:c82e with SMTP id 586e51a60fabf-5121eb0e9bamr2296850fac.13.1797720111167;
        Sat, 19 Dec 2026 14:41:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:35 -0700
Subject: [PATCH v5 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-4-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

