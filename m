Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772197;
	b=u1FKrrFMGaRFsNDpJtI/cf4N7ai1hhufjmEHCs/9z9fDpwEm0rMAaDu/ikjj8UM2x6cF
	 KFYR/twWM4Gx6zJhA21m49DUYuKjQjtTsddrhiWoU/5e2G9Qu6D1sC+Ld0x4f368fxtXp
	 gEZHIfhBPnMGmDgBNrHwpfcKmuVO0iqIJs1x5OPZpWvnSEHifppcq1pkWxEmtRnNMT6mc
	 2rK8VfwVnAWqxDNndLNjeqXRV15V40baYlI7bjVzxy+cExogZkoCFf6wdQTHXlXT7YEbz
	 oUaSvFVWhr/B9fuKJ+kWLbXIhFkZ5rNU69zOnV6/foWHQk4yuJ1ATTujNoQK3U1ALtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=yC3WrIO5JqminPav5B+DOutugVmAcOre3suYCASOl0wuGGe0Irx7azohVY0MRL94F6r7
	 BYEotUaj/JTqvZnz+IejrYNWqT8oyOKN5cMP3+FuJsq9/F89/b2bmOHF1JVa9UiMoAipU
	 YKd6/3XoJOoB/kucO5Ci36rzIu+qKD5JEDLqBSnApruKCZXWKcN0tKtRRvC1NHvcXFNua
	 Tyvl7Xgt+3cyhQ7jlh5aNvCZynDINMrQDJ9l28Ws9p7gYinQzanRQX/BvnxAUgIzGULJS
	 +bwNtxcTeFz7ZjMO7LAYCWmbU0M9/To5lEUfHw9s+STeCXzlV6/+7gBpMaO5+DMQIbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18BD606A33E
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 23:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18BD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfe501002eso233610b3a.0
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 15:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772195; x=1797376995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=rWQjxVaD4IB4EJ4k/wYzPq5cQHyW2BMN4anxnEeqM4Q+k42wNSql569g7piccaa3a2
         d1lAtyVzu9hgS5cvCLU9uKb7mFSwZ4Jeqfk/O3Qap1pSNqzInr7sHKrw9sfrcnWH8EK2
         wDEOQ7B/uS7YVVwBNieH7MMRPGwCi1l1Y8zInQq9zN6DQ8nLB6u4KCxh1+9HjLO18w6e
         ZgvJE+djMRjMiV16zr7wab2flNzT3MceeHMRr3yp+vKqwowWmCA19FLvXuZUIbJdnfy/
         h2xATlGctOV4S/tWKY/ba9llPWR1aqpLqeGpv1dpMD1DVxf3pAsazJx9Osve8kjYJM5/
         VdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772195; x=1797376995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=CvCiogVu/VE2va1xb9VODiDuaasjptqliG8W7wXDRzC+s10M+qRLxtQ7C9EOpfUSO8
         QH5/4p2RaIiycqCMh8rduBJDyBZY4gjGmOQ8FbXys42iXM56BXrUTs0Vp1SQSzZe9+By
         IDI6kDoltQ1MABHNcl4WP0QikD0HP9isgd+iARqzMnNBiLNU0Bds9qIvwzo6NGvzvz3s
         VsV4wPSB9k7ibHbMccpX45A384Ed9KkwktXh8fQqdvwOqBnJkonJzcsLMyqoMWJltQJE
         eX0+Z1haa/RZTvtY1nIqcJvXCQ8q2BIFyziUrUr11/VAhiJ4yMSLQiSBVvAdCfPHjFkI
         l5gw==
X-Forwarded-Encrypted: i=1; AL+hErFX7IMy4csniUSbx1n+wwxzmmVmdC3HVu0xivz6Lz8UK462r8gMtu5vQtMHvGQA/hcAtB2VkKm7vj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDf5hTb7sSvMfdYR+qIBlpyNeBjtY9JBVuFTS/vHL2+nEIQ0Nk
	SDATNmOqpayr6wf4M82S69Es2+2ssidz/428WvggG/VX4OMtDJKZtPJU
X-Gm-Gg: AZFdTZfsPtEDHQOnPlvt6Pf32dyVqPuRpEjuxF9T1yfe79HDSGxe3KocUiiJdng52AA
	/r9dQFSW7V3uAdRQMIdZOPHdMeX0bUZPjZ6hsexD7wLS/xC2OMrkcwDB3eGlqc2TjmY3UAvgsvu
	bjTrNL2apMRpX+0C9+anGB4AkvFrwS6FJYsMFTA9c48u/Q4bgYHXVTw7MxgcqhXQ+DtyIVq4oHK
	L0FJuOREBilBt3dsrak6sAkQ/WkrbFD+e0sSK3yWK8kjr/Ug5JMlPu/hy4WDkWCJCe1jiCDh6MM
	OkM4aXgLtJCqhPQKF56Dq6+KZ34mot4e3CDuqRXH13Le5RaHxir/VsG7gkC4kJZSP2smrEz5B2n
	sO3wYxUhS971djYsGjj7Bl/xKnf1O7ElZ7JgJDbVYfcdwXto/GED7rrsDsdLXTZa0+zkv8Kf6IV
	LW5HnVSjymlN/EwwZlAWSSEy9k+ZDNtrU/QgIv00En0r4geIAvYfSiMdU0xHSILoz8GieZ+7Tj4
	oqm1HZmgFThb27scIonXek1AeEfqRXUYcUwAATDCje0cdayPfExaHOByFwNmLX/dSifyE+0N6Fb
	lWDyrKTKtwDEHQQOpu/+LXuQa0aKt3E8FCIx+S481aTBbBZexLaWT2Ko8xzDsNy5cloDlQ1aTqR
	sBTOlaP4p89Ieb2noG8Ql8dwMZ/BCtfb2TrPPZB0oSjeU5bXDzGUkC3YkcM+lOskdWmb7vkqA0h
	slWQ==
X-Received: by 2002:a05:6a00:4006:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8e4fce7fd80mr1287561b3a.17.1796772195234;
        Tue, 08 Dec 2026 15:23:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v6 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Tue,  8 Dec 2026 15:23:03 -0800
Message-ID: <20261208232309.156415-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

qca956x_clocks_init() enables the MIPS timer interrupt in the misc
interrupt controller, which QCA956x needs before the clocks are set
up, or there are no jiffies. That has nothing to do with the clocks,
and it ties the clock code to ath79_reset_base.

Do it in plat_time_init() right before of_clk_init() instead, which
runs the clock setup. The order is the same. TP9343 boards use the
QCA956x PLL and took this path too, so check for both.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 10 ----------
 arch/mips/ath79/setup.c | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index 1ae8b21ef04d..dfea050bfa6a 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -538,16 +538,6 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	u32 cpu_pll, ddr_pll;
 	u32 bootstrap;
 
-	/*
-	 * QCA956x timer init workaround has to be applied right before setting
-	 * up the clock. Else, there will be no jiffies
-	 */
-	u32 misc;
-
-	misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
-	misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
-	ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
-
 	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
 	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
 		ref_rate = 40 * 1000 * 1000;
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index 4e18cdcf65a0..d9e1cc77ad04 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -241,6 +241,19 @@ void __init plat_time_init(void)
 	struct clk *clk;
 	unsigned long cpu_clk_rate;
 
+	/*
+	 * QCA956x needs the MIPS timer interrupt enabled in the misc
+	 * interrupt controller before the clocks are set up, or there are
+	 * no jiffies.
+	 */
+	if (soc_is_qca956x() || soc_is_tp9343()) {
+		u32 misc;
+
+		misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
+		misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
+		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
+	}
+
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

