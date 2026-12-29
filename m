Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506101;
	b=r5dvXiaDPbqndk2e3ekbJWF+W3bOtXLoCfUPFHez7g2LKJRB5ECMusvV70+4bRsdN8Ym
	 0HjvMUeDtJXOHWBNAYKC4bSKak71p4h9q1SAi0Ukvvs/Bne0LSZaSM5KEFcnTL01Tvy7u
	 T0wm3MnlNFdCPr1BBgBQBhP1AnR9Hp1TjUeEyBjduGr4Xb6SNlq4RS73E70mJ/TSZYGGY
	 0D3whCGqNZBrbjTMPvotOOV+xwV4Xn2uPZqA6oJbZQHvi6BzjzO/tzH7VDrzWhV4RX7m5
	 4EgqH6y/yGnVmjQ5145tJrAbK9yEiIa0guILKk2laorNSCTPBmwMzQHwhBi/ZJO+Hcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
	b=2gdvSPaKv4IkFOT/o0dGRanysxdKBTTXJnv2PZ2UpvRFaW/UPiVBID6/fF+SGXgSmbcn
	 oVcBEmv++TWeKyc9Y24WGkrMLqYqK1MsZ+gMwP9WnLAI0lJOIFggE6Crh8tz/pw8WnhPf
	 ShohJ0K1e2E4Qf47zvmEg27H9+8IufMC2Nwa183g9d5ccHSxZQgp16oiwLNgptCbiXrHV
	 TfI3ZENfr6F9RE7HtBiglgfM2GTAce4bS2SltB2aqWuEa0kwX83WMSoodvewXBT+/PSMl
	 yPBCzo2drpcfSXur8oSr8tJ/Z7B/DZF6Pa0+oHo9bwofgZ9I6Cqq1sNmPHpKhJ3uUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1jaRlYX;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC448606A6AB
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC448606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1jaRlYX
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6df5e315bd1so6961571eaf.2
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506100; x=1799110900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=e1jaRlYXRFyHseVCZmWy9FSVwlN0lt2PKqG1xqu63Ydh9HnWhndXV/MKyQgdx4dPxh
         cb3x4cnxpn22en195XVFTk/YgSzkWqEGFSgMtp3aIEq6Syy41c6/JX3a5jLFzAo4CkTw
         Spoye/OEJdMYISi46E56cTi+UltmynkS4OOMxbzu3djqgyoXFyaZy/p0XoWvUswodiKK
         en8u29EBRAYyyA9Q1HW/PncMjxDYWP5EcNzCVd2lJgZFktqn3oqLIhHESLxldN5Lwa7F
         zofqqzfUbYsosXBAwJux4Akak49k6XcOhhTPoZ8uJPRo4/OhxN0ce4npz5fhYz+F5SHS
         buNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506100; x=1799110900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=WVCPHAEvlWT17/V1eYNA/RsVaBOofjurDXOwYO1Vlr+QvcclpaKaUpfODuNe51WYtm
         yleDi84YECEHtxKQ6wzhN/LnAOxHvfpUrmdiPsL/xjiVQf5XfpkxhkfX+5WB4Qekas2w
         9YCm1WbabDWnblSHq1kTIpFewTBbXOtiw5HlYm/QsRy9SPxNCFtIPzJYdcuuDpszXXiZ
         7B5qBfnK7/vOcZzYwGfUUOfbT+uxIz+Pn39EmVd0PowTNSZwD2Zi+9+LzkuHWuSSvGG/
         ALKm3y8lEMmsYbKL6CPVPcRJTkd9Flj/mcwdBdH5ePHKDSgfVR6dllLyKdNvynNKF5Xm
         riZw==
X-Gm-Message-State: AB4q+uH/6gMLLSN8rw0lfWqE8m9TuoGcbS9vA0CHAetI4k8yybVVmNhP
	8kJlIE6gN1SspUPE7G8222DdNPqtoPTm9fwgjzz8m94Adoh/2U9Dmb5W
X-Gm-Gg: AZFdTZfOv8ALbB01PVO2Knsx1wLTBmgjbh/JHgCFBv3RGoSQE1LuaCqfzP7O4mW8MuQ
	OLDeEjsEpVEltrNc++QJ5dIXiOJvl7hsuSIwPorYQFFqYkrLqXkVTMZTR8trjnTGxdzsssDBgba
	POLdQ/Rc5O6SJZSuv4Abxi9JhtGr8yOv3OvjWjavpMTuLmABFeBFNlKjxNC5in1HrsB6D9v27a2
	9kQ3DAh5UoRVcKR80LRX1uTrJzBd+NaHWsKE+Pw0xXKRPCINFucp9iRC89MBwkU0Ca5zeedKIp3
	6+Da4rg7BDvaez7JdjlVGYLiF3XF1hIctS0gSaXToB1SYYRtK0hSaeYOj4N5LjrKG0wNs6xnmvt
	4cH9SkDPD+AahVOhWcytnS7sjZXTvB/br3F41rjs130JKWkkTphYWdz7XpiJC0ZiOzDmXV+Bo4j
	3451wxG7M9V0B8970NYokZRp/OYL1B1BfZIuRcxKYYfSTczQlP3yxCo0BwBYIpzhkCx2qovhIuT
	yIbD+5WBTd/THJBh1TEwHiovgj0NK2XsskMMqUMybnVVuoaE3vA7rxoTAULZmn3CNcRpBysjcvM
	d9lXaOrMZzzYvBzm8gUAaHd840XEd1a1yCSND7qQmNw6gmiERDU6c1v9Z9tmcZicCV4rMTSuUIV
	aoR9YFdz9dMZB2XK4Yb1xgf5zCD3ku3u7acbrpJwy+ogZDNWPIe+a3yFqWK42Tot90M5oy8C04B
	a9q42qbmeD3r1W/aQJgrzDXmdMZS6vvj3gsXzSIwNcFn9oGHxVwvZM7IU2cDarSynKG8RpijKB2
	XMm
X-Received: by 2002:a05:6820:60c:b0:71e:270:f45c with SMTP id 006d021491bc7-73ac49a25f4mr17185651eaf.31.1798506099894;
        Mon, 28 Dec 2026 17:01:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:11 -0700
Subject: [PATCH v6 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-4-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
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

