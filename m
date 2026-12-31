Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678449;
	b=lsOANk5KjoetLuM+6UfFTXY9Z/L6U81szAX/4lCdp3eVTW3xdWkDDZ+zK5Ka31BrLvfH
	 pi2TR2eZnkAN7eP1A9f6q+cMsPXLV9z3vEu2Mne/zWENyBXoTJmE2xad6xOoMFgsOJ4kt
	 8xyswWT61M7gkigykX1zC6n2WqcZBVIwL1NaRJaBymsIkbd9EFiGEh0S58khpVQut4qia
	 zMUPgBANH1K2SygNC6ywQN/9U44GcneggAnfUyK29r69wkywmtbEJPJt/XuAvkuBHSCgA
	 lJs6ABNOSKLpSWcz8fhNTxFRK+GPzdDhc7Hn1KSeWg5EvyEojMeZsBOUPdvip80ggFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
	b=jIF9eL0x9bN2uV6lz9l+uAIG3XwDNp9I0eohPnkxteDhCxKMPjKarE7FGZB7F4c5Z+L5
	 sai4EmSRgj0yZuUEW+HwrszO+PVrHIztIHXMVbJECWk3lyPICaq2fBT67iWFfxRm66YlQ
	 /xJhI4kY6QI9qVpgHgoTyy8wOiUNacv4mLpGlWoIEsyO19A5lw5bOKPSVqlpQbj9f4gJW
	 rUam3Bj40zS12STe4MX/Mi41zMwBDIlzJ9HnCgJan9q5iRlQYDwhAnWIfdAvF3ljckipe
	 d7sF4VEbFSX2ABNZO7UvjZXxEih7cjEfWP15iGfoYCBmyb9wkVc/5msM8I31y0vVjZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOaYcpAz;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F60606A68F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F60606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOaYcpAz
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-528ce8fbad4so2767509fac.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678448; x=1799283248; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=gOaYcpAzLWFohfXub5o4lQ9Vl8k6x4Nl64UBhlh6TvfzfktUfhCZtfwGny6TBl8LOs
         zcRWZjiqf8+AxVTRW0G0v9iK6wNESdTbtd6MCF5Mg/l1GtHI7UCwJDXIBQm9Yjh+XkdD
         AYODcamTBkr1SjWR0Ee6jt30gS7G4oJdhcqURAH5jFRF95vL9zEmqCMDR4577v3QMXMI
         OqjlIvvMMSWNX+vqqT30tSY88it1nAoSmpvTDY8F1VRxeOcoQM6pF7RhR8qNHvr6pyty
         yXUUZedGmK5kiV+4JiGxsWhOR2fulCXqQKiB6CFLsiC6Q1EYeN4DLOMhNmXacqITozoJ
         a2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678448; x=1799283248;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=OpJ+btsDlm6bOlbESBiOIQkKu02H9eIbvSsVyMkHDsMa1CFdTkGXc92YzXXVphDp1d
         Jtk5aXZCt4MKk0XOBEP5JeXVQ6PeTBL+/9v1MVZJcQZCCGnrE11DsXuIbomkXNd8Fmvg
         5HTMBQsvoifvoj6GUKT2P4JKoPE/tKUlvqRbpp2c8NMHR35S1HEwvCXqXJKltbRnYy2N
         +n32H8j+H2y+PZca2xBlYOMVnqLCsrgv7m9SE/zalXq37V56CDnB3Dt4YJfc9fzaxDHN
         LKtZntyUY3tDOAejtW9cV3Cj1zQh68WbEdgIEGLBYlCdq+D30HzuMzf8vhJ5Xtib79tH
         T0jA==
X-Gm-Message-State: AB4q+uH8L9Ts6lg1hx/zfAZtt7tl0GCrWvttPKH6BpRU8WCcBpPqETDC
	9QSRjJ5Vd4JQUO23VhCQS6ThhlcXcPO0VUA6CfJJZBvjUvvr1BXtq+Rd
X-Gm-Gg: AZFdTZcM3eP8eADrWCn/wOKt8QqwPX3+vnVp0ItotciDb0uZyq34KSyDlnhCgIN7PkM
	hLELEfVDqF2JBqEP1ZeoAa/QtTC3R+14huEXRlk37aQ3BVuHL71w3dNSFK1o0EWOZ19tsjMVCxI
	cQMEGInwZu+v6fP81WuxO0G4qgREnwc47VmZJi1/cIxFUjpo2gWXjHk7PGxAbbUS6Dq5SzkRWXR
	uSXjoa6XKqX7JcCKI9GCJ5WB2aRIp5yTkfAE3Mo+kAN8q9hM8fe2tQ8cirdw9jLrAcSWm2TyM48
	YKweMQBAaKZ163bByJh/cTbD5T1dEeMwPCdheRgc7fTpGvN1z+PV8578IwUoX0QmRcB6CgZUhVu
	ZgycRb1ZuXhFpUgEgwQx7+c4b0eggDbzjQzQ6hn6NFueBmLbTykQizE0z2O1ykegpskdSQOpXfS
	KhjzdZv3KxsrQ5rR66aKp8U9Mq5qLplxZirPewqaSFZKhTUr02hm1nAK+PVKFcafqaIsC8i+eAz
	qx0+52UdLFEXgtwINrjEEvoEnT1Q+HxH8IAiXcU8q/1/WpG2fvWcbtQoHJMssHGrA5cmgNwYH0t
	OUggYhANSHCKkPKKzdjGxhPCD5F7REeqUGt5ZGQYFACbl3/eazmqxugMoCI+eHE0hJ35xPaglMB
	1UrFBRZFSv/tzMR+8scLPpI33Q+rdOFn7VVs3GS35OmDsyixVNo2CDcxmEbZlk0I2pNtR7An6bw
	12IjZ1UtNYGf1WF6Yj9fRow9HF+neEYcUEQxisUhguFz8GBio8qP37ewJQMoemIbp93UbixQnHE
	+Tu9EvXn5DytX2HLdFsaG/j
X-Received: by 2002:a05:6808:15a4:b0:579:f58e:bf8d with SMTP id 5614622812f47-589a2728f5dmr22346711b6e.20.1798678448590;
        Wed, 30 Dec 2026 16:54:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:31 -0700
Subject: [PATCH v7 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-4-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

