Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720125;
	b=id49V+6RgJUKmKsVZB0rWEznl8+uOnHxkP9Y8zGCsmiWVh52R0gyoXmGo2zeoGgMaSOO
	 YFA7Yuz91dJ8yLhIwJeZZ96aZ8ZCT8ZQYwCBxyf6GRgg5njvV08wUcqMc2hbJPquFBh27
	 gr3jJq8Mj+1mlwsbZmdHb50SONSOEniGV5NwhrzCQ+nQ/SZ2yrWNRIBz+4KyT1RqAyMwM
	 3WpualCmDfwpLY6BcxKZYVtOSStBv+fe4aEAfjTOtkFQfPJPEC1AOSTqTFLJdpvZgLQY+
	 XWIdsL32w6bBpBL/vMisiUdv+w9ZLIdTz7TdPAAdl6TTB+nXHnLQbb40s0HOIpQUCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=RFGKs17cuIP8twErIGD+ch3snifS9Ef2UoOqzmKrEzv/E4Q6+zgjiJffllwovD+BgTng
	 syRsF55VfpUrhk9eiscChnqryXcnWGBtFG3Q5lSFd27I9aJpBw4zcKygLGOlSgVonEDnI
	 qqFz+LLam+jr+cYcqrSoYZayKw4YYuqMQorXXNyBsj5j62/eI+wdEZRWjS80A/flqKsib
	 E9aTurCdH8IA0LQb7789XTmqZeDZlepDplJUnOY2yadsKlrVPU+cvziHLwRDkYJM53UuO
	 Sz9XaJhjQIrajfUsamwXwAN0JMrOOCoA9Ja0zxNBZWOaaEdpHGdcOVPE3peDKSPVeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZxJhNAB;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B20C606A69A
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B20C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZxJhNAB
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-483a66818edso1883721fac.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720124; x=1798324924; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=ZZxJhNABZ9XfFWK6wewLbGjLpXT7W0Fu5FpDtOFkMt0tk534h+LaQegGQKMzkZuLVL
         e6CN0NfHaTWSEU0SklCXchmPe6/fypSia5Hvs+9+5RSQUC6NQcTgH5cAnA2ZInb9squd
         Q7QqmZv2UXQ3mjSXDyiQuhtv0oJS01N1XQIgcqdYh/zG7/mue/1j40Y+CJEdQi9GdHgj
         jwv5tuFkwaO46rcD8PaVMMCHVIhaRJiZwedr1ofknnIzos4AA0y3ufyEcVhjNC0/JO3l
         zg+qhpJRzTpW1yKJ5/xzrnjijy+PDBeKXjdWEQJnuRZ0Y+qc/Lu6Yefk/v8UX/vG38w6
         Awcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720124; x=1798324924;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=j9adt5Lcq0Ehq0z5tuTxNqOtCPs83UM4SQTXYNMw0cLXo5Jauv2ite8qXdFetBqhAU
         E+yOzjA+TNGh/LOIIEmmu+cs3inupB7WLaKUxgP5laYT8EsaU5ShNEHzu5cGdcXLb3Kv
         84nAoLEv4yW8mdLZlUc93A7Pw2dujEMl+rhDX51294HD21CLiMLQXaYYETotIx14OKsJ
         yTqK1ORhg65lK8bI+duFp8wJmsAx/mzrxJk0dQaDgloInz7g69/G+YJYfhGByo7b0rjQ
         /NNQCqy5hvZ982+Z3q+iWTLfm86NUhL75B4rMAp2+ZzM+bBBJFiEQDBhnCuRrZneQxXu
         zEkw==
X-Gm-Message-State: AB4q+uHFLl8ldeSf7YOxvmH3y61rzEmtXHmImXD+UcjCgCNL2QcL5f+B
	tapqekNtl37jOb/FObAePHsqbUsoRbAKI4M86RThOXvZ2oOhfxln43XW
X-Gm-Gg: AZFdTZfvvN7AU4ZDab7B/U2clg/QSqsQADh4Wld459JAYRn8z2fpugz1Ji4SrNkaxrV
	CD1t1RD5wTgg3MDT+zQ95AUc7IX1OQ4qZeHZvpwzaOoeCYepZ531CSmFs5Z/FSLN4e63Bk6IMu8
	lXpXB+xDkmlQ1QvEmMmim1St8gSdU2etsX09pFpurieBzUWZRGpGdeTEDBtj4IRUJDu5cCq0NGa
	o2VdVjN12yzxqCuyVMNmGiEmdvQetdH+SxXD7iLeutjFLesB9FV8IqcKI4vV/gqqJKTh1byVSUH
	iHWcIcBe11eO2N6Rd7m843wTBqVAVuzbOT48JF1TEHJMLZN7fSjTtRGWi4/ayCXWhgLM2Jb/k4M
	xyYSo/u+Zk/a0RbbNt06Rp6sdZ7vHv0z6ed4+uYOvoJEUyMJw7xhGgVYpUMpykCzGL71vi9n/HJ
	e2fiB3TxoQBlX5hb5VhdmMrNbidS22OhAQdhTkKsrgnL+i8aNlMGcW2upU7mHaOfQvy/zQXUiq+
	QmMl/0b2nOWS0tzeEKAjkP/MIiJvBYjXvROmWk6cHDRwDJHigm/hK2KOTZEwyTiWQz3/MA+ZZCu
	cdfB89RaLtxH9aLsqAoV/sLorvdeJx5/bvWgjI8+NX5Y43ZQVArZ7Y0bEFDbqK6h4STP+CVXEnA
	PVdDABUSxz69gYmPD+iv1R1ACt1RUVo/Nx9nZ1Emyfg1sLQFrnS8f9OK8sbOgnBYqIEKQvYZEP7
	GIZpGJbjBjSq2E76gXnlgrBNTJPUePCopIBCKNmPOqbwTq0akQ2h97f6R/10z6Lf/tL1gfioLrj
	wLv
X-Received: by 2002:a05:6870:2895:b0:4a2:47f6:3cbf with SMTP id 586e51a60fabf-51219dd7867mr2339717fac.8.1797720123363;
        Sat, 19 Dec 2026 14:42:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:45 -0700
Subject: [PATCH v5 14/25] memory: tegra: Restore Tegra20 EMC timings only
 after preparation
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-14-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier clock notifier vetoes a rate change, or if the EMC has
no timing for the proposed rate, the Tegra20 EMC can rewrite its shadow
registers and force a timing update even though it staged nothing.

ABORT starts at the head of the notifier chain. Reserve the guard
before programming the shadow registers and release it on a failed
lookup. Restore the old timings only for a matching preparation.

Keep waiting for the EMC handshake on POST. The timing helpers already
log failures, so let other notifiers finish even on a lookup error
during rollback or a handshake timeout.

Fixes: 96e5da7c8424 ("memory: tegra: Introduce Tegra20 EMC driver")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter De Schrijver <pdeschrijver@nvidia.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra20-emc.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/memory/tegra/tegra20-emc.c b/drivers/memory/tegra/tegra20-emc.c
index 5a6af74d5384..39e395150e43 100644
--- a/drivers/memory/tegra/tegra20-emc.c
+++ b/drivers/memory/tegra/tegra20-emc.c
@@ -188,6 +188,7 @@ struct tegra_emc {
 	struct tegra_mc *mc;
 	struct icc_provider provider;
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 	struct clk *clk;
 	void __iomem *regs;
 	unsigned int dram_bus_width;
@@ -312,26 +313,32 @@ static int tegra20_emc_clk_change_notify(struct notifier_block *nb,
 
 	switch (msg) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&emc->clk_guard, cnd))
+			return NOTIFY_BAD;
+
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
-		break;
+		if (err)
+			clk_notifier_complete(&emc->clk_guard, cnd);
+		return notifier_from_errno(err);
 
 	case ABORT_RATE_CHANGE:
-		err = emc_prepare_timing_change(emc, cnd->old_rate);
-		if (err)
-			break;
+		if (!clk_notifier_complete(&emc->clk_guard, cnd))
+			return NOTIFY_DONE;
 
-		err = emc_complete_timing_change(emc, true);
+		if (!emc_prepare_timing_change(emc, cnd->old_rate))
+			emc_complete_timing_change(emc, true);
 		break;
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, false);
+		clk_notifier_complete(&emc->clk_guard, cnd);
+		emc_complete_timing_change(emc, false);
 		break;
 
 	default:
 		return NOTIFY_DONE;
 	}
 
-	return notifier_from_errno(err);
+	return NOTIFY_OK;
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

