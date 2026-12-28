Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432722;
	b=SbQfjKXsj9HNkdQYuS6L8z24Geu8hNl3lAglGJn3iXCUET3Kvk0RYlcFUE8P6mU07ARg
	 BpVU2EHKW0qB8mqWpSxkRoIVNj5g1N3nl9meUtBBTqB93ORcd+RWPUh/RP3bRGSHxV+Ip
	 C5hFgF4Worp0f6T6GtaBhqJgvo26sbw5YrmhJDUTpRlvX8yny2dLJ5hJCAmh/prXrrOBu
	 2yIhPlOrAX+x1+sniun3ExFTmCRZoIQcl6hdiAzoethlX5jcTLwWSnbCZFdeGhBme+AzB
	 FHWYODRc/1eKNug1NuguS0iUexUS4Mfr5WhaNCwTB0m35iavbvWJ/u/PwAkOmCp/k8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432722;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNByFt+r7/lXLbhcUA0kvLqJDJ3UzQQJPiuJ8EtoUjo=;
	b=FXGh0Hr9MyVk8hfa1Tp2Q+D7fEwZQ3UbIwYOxot1H9bmIVqR0ZI0h/4REI9pICsv0Emx
	 Dc8Gcq8gOYsiW55zQnbqEQU6Dyu3rjZthmhLPALtglMoEzAekuH1NVeb9oIAP5eGZIn7B
	 HZx8k5PkeX+vBeyZ8pTdiPeTPsF/RDOdEJxcnMHrIrpb9aB114wiQdPEYT8Fj5HfjLr4h
	 3I6ZFxCE4zNvl+ALkEq7TDaX4YIfLyr+hH7MHRU/ySWOPiYIdBaSiH5gOaATTIIkG+ZEy
	 q12sbEABZD/t4v6ipd+vW9wrh0VloSK2s63tuSfj8gkSTh9W/Gwh6u5aYuCu6JazaEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/Pen51w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED09E606A6A8;
	Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/Pen51w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432721;
	b=j4JyFj/7cWZM/qL4lacBjZ6+2h9A/vZ6DEO8C9SQmhgMbcq814s3iA21T6bT160uuODC
	 AA53jxjcH80AuC8pu5yt7shFChUa7nafWOiC2MlO/mIyumuOHDovrmTBjAmpAQVwtoh+R
	 zo6NTIO4b/A1AWq/NfRL3AlPnVeCgmOapaVKw2BydjldAbEMA8GPGhB8w9sG8F8nuvlwR
	 srVlxyWCgg6qooBNOkcJR+WXAfBctx7MBGOYpPtwnrQZe7nv1SKR4R7d2P3LAkrrtMPJj
	 zAuqdJ9mCmNDHQqOWcpvDbJnTALSrqBTqLqhP/F2nci9WO9BYferC1WNOb1qUGtP+Bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNByFt+r7/lXLbhcUA0kvLqJDJ3UzQQJPiuJ8EtoUjo=;
	b=XsnfqG3/UYWSiqdl6tgIXIuEheGfAaLVuVIg3saJy3iFz0zFbkXx1p2QlX63zUXrvUXN
	 YrGaHU8fvF4RnonLcxJdAmoUKDcbFQz3/Sl9LMis4gA+VxlQQYKzQtp11Bp2NDZxeFAwS
	 TB+VGHycrnBl9zUIy3qDksUccHFk9B8DLmK0ZKnOjHzG1KB2IqnKQjG104n1SxcctsoWR
	 tWzh1zuxKLFE4mUfKA1Q2l8vV4GjR0W7Y4O2hLwsxzD/lRbSTcHbNfmHoBxwL2jx/Ddi4
	 FWZ6TdHW/Tn7m1Bzx8+EgQhr0VtqjrR0OqMhN193cdmpqcTlr+lKcuvabzAPKWFJBqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3616D1F008B3;
	Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432721;
	bh=wNByFt+r7/lXLbhcUA0kvLqJDJ3UzQQJPiuJ8EtoUjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b/Pen51wkhX3Ow61xj8yk9tLdQc0qGmO/SGGTUj8R/SNQUZZrviSnU9ZimTuUbowI
	 61mtuVtiPJ4CYd9id6/Wi5sffrYr9Y3JYRivebiftCpURox+b9pCqwnysiQqjcQa6Z
	 AYzrqC2qZTtoF5TvyORbge9ZBvJnvHgqIs4W+tpVNxbLI0O2j19pijctNoNC2pF9g1
	 1niZDebnhkyGUwzrLfZdYMDSm3fzxD1u+BW8a9uJHUcJyGMCO6kP/TVkvAGVWGQv6M
	 74U7EcB4kBqa9TvSJmvwV2EvVUMk8aWWgwS0ZCSWFDI8AOXxVwXUqnow5NZH/Da++5
	 pFyW9SR5dUOLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5D815829D;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:43 -0500
Subject: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every CPU
 frequency change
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
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=2293;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=JAGU4GYlXLsp5edOE+YkpxXZskwGCgdEMi9vBVizmYw=;
 b=RmNdj4eztQ5tH0sv3wvu/DLCPEDtUa1PDi2Nvg4Zgvui1vlCsoOP/w9WRpIWepxxcr/EkJcvu
 hmEXM31pa40AfKDSyLd7o/eGwot1lqFaAlyc2RNwQRLTYtaAB+uKiQJ
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

pxa2xx_pcmcia_frequency_change() currently updates socket timings on
CPUFREQ_PRECHANGE when speeding up and on CPUFREQ_POSTCHANGE when
slowing down.

However, pxa2xx_pcmcia_set_timing() obtains the bus clock by calling
clk_get_rate(skt->clk). During CPUFREQ_PRECHANGE, the clock transition
has not happened yet, so clk_get_rate() still returns the old, slower
frequency. That leaves the socket programmed with wait states calculated
for the old clock, making the strobes too short once the faster clock
takes effect.

Update the socket timings on CPUFREQ_POSTCHANGE for all frequency
transitions so clk_get_rate() always reports the actual post-change
memory clock rate.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 drivers/pcmcia/pxa2xx_base.c | 29 +++++++++--------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/drivers/pcmcia/pxa2xx_base.c b/drivers/pcmcia/pxa2xx_base.c
index 370a8e16d..eb879461e 100644
--- a/drivers/pcmcia/pxa2xx_base.c
+++ b/drivers/pcmcia/pxa2xx_base.c
@@ -179,26 +179,15 @@ pxa2xx_pcmcia_frequency_change(struct soc_pcmcia_socket *skt,
 			       unsigned long val,
 			       struct cpufreq_freqs *freqs)
 {
-	switch (val) {
-	case CPUFREQ_PRECHANGE:
-		if (freqs->new > freqs->old) {
-			debug(skt, 2, "new frequency %u.%uMHz > %u.%uMHz, "
-			       "pre-updating\n",
-			       freqs->new / 1000, (freqs->new / 100) % 10,
-			       freqs->old / 1000, (freqs->old / 100) % 10);
-			pxa2xx_pcmcia_set_timing(skt);
-		}
-		break;
-
-	case CPUFREQ_POSTCHANGE:
-		if (freqs->new < freqs->old) {
-			debug(skt, 2, "new frequency %u.%uMHz < %u.%uMHz, "
-			       "post-updating\n",
-			       freqs->new / 1000, (freqs->new / 100) % 10,
-			       freqs->old / 1000, (freqs->old / 100) % 10);
-			pxa2xx_pcmcia_set_timing(skt);
-		}
-		break;
+	/*
+	 * clk_get_rate() reports the updated memory clock only after the
+	 * transition completes; refresh PCMCIA wait states on POSTCHANGE.
+	 */
+	if (val == CPUFREQ_POSTCHANGE) {
+		debug(skt, 2, "frequency %u.%uMHz -> %u.%uMHz, updating\n",
+		      freqs->old / 1000, (freqs->old / 100) % 10,
+		      freqs->new / 1000, (freqs->new / 100) % 10);
+		pxa2xx_pcmcia_set_timing(skt);
 	}
 	return 0;
 }

-- 
2.98.0


