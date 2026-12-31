Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678454;
	b=QXB4bw5oE9ChcfJDylOff26+9naHVJpaHCu+eFZG9WzJlBN7zGr705p1DhIaxSH312Za
	 4tcOn4WYKhFFiiyAPQVNX23kdptPTZqLQDz1XNwKtcrIX/Xk6Dv+PrDk4+2hKiLNLNGLM
	 fgJ+pPcCgHEUgqncKTgmDcJu4DKZn7qJigUkxiS/8yhLnmNDnjj46X2zB7dbCyfet4hBN
	 96HKVyFgYYvqAMPdm4A2kW8Tqrns7DCq04LShsivGXXqOBUFvca6U06kZ8vcgvCjSAdHI
	 ujxFb6op+7ojWX1EdWLKz6QU6V+RTSnZTV39LprZ6yWKHEJRoBBME1YCrc+pxOdXP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
	b=TLq2YdTsL95ifCc1EmaY7LZva0OLFtoCnhqo7foxXIUH7UFy9MiFSRxVY8kC17uTf9BK
	 SXHlq9V+RcapKe69Y6M3HfLY4+Qucmqg1uGWpLjqo5i3/EQEcm5EesYyLt78IIM5AemH+
	 pOepOkjx962fljb2Eh4OZ40Rr4iSL83Icr/yskS+Siuc13rtDCl2pUoJpkmY7A6Y2wcKl
	 qFv+88REXSRhBl4R/8wuvxl+xhZfa5Axxgu5yd7J8BVh2j56rXJjPoYjb3hgvrqRUfWND
	 0c975nNrGKne0GpZZCZLcYqZTpqgKb4fYM6ERyGwpoEipg25tdHSYNuB8wI+lEpRFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2F6kuVU;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF7D606A6B9
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF7D606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2F6kuVU
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57ed36fe509so4031285b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678453; x=1799283253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=W2F6kuVUhTCk254vte3ugHgLqIxm5CHMqw/spbvVkh7pMp7mi9M1JwCf62bxm/zwXS
         gjaaEGp33VBGRi9pM+OOSx2dbD2UU2lV4ayMu+DsJRt/6sWVnE5NVGXa3QfejzN1z60L
         5WB8f7GCMcJECqPR44HTtXcuslLGCNrSgkX+F8BDpEKFap1SHmBavsiuMFmaCHAKIfhb
         e2yvA6mq08BTXAm6O8iDDUbebqFPLwse4YrMeq+enblWNLQ3DBNU4uhaUXidGmoeh6uw
         csjbkGbedpDZCAxI85OE5Rnhdm02/Udzo+p9EWjT/nhy7NikeDsVqegLsON3oVY/1Dg5
         VsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678453; x=1799283253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=o+vl0cuXGJqbonl6EjtVyxhlc+N+zHeLTlpM1pmu0XaJtEK4m5/2gtoYsOjVEp2Ts4
         SIPVnHKFBkSXLftdbmN61Z+RliaPI8Ya7bskGaxs2OGcuJ7Aikyl/VbDNpjN/kq5qQSK
         Dcv50IOWjDKiJ60DC1GLT8ZPjMm/QUqkry8UKEH7fLIl28kZf1B4l8xYImz7J85tYWgR
         aZJ06hKAOhh/zKGl810qWWtm6dQOIQuVYihbmJRcab4662NWZ2aiYKBq8PSEv1rmwwUd
         VCv8rzy6tsd3o3CbpKe9MLnpVWcsH9Z0+VeBcfIUkdL4HiMAv/E0Dltd3nZWGjWdmY7S
         K38w==
X-Gm-Message-State: AB4q+uEqyVlUJZEhH3qlkm/GXYi9TFIIOD9u48BE8OoTLfdBtxZToCL8
	wO5SyXtfgJ1UBA8WSnrY3JeEjOP4oWryY7Cnmn/4we1+65+EAkpknDW4
X-Gm-Gg: AZFdTZfc2+uZ7rvBmssmzrRv+Rmy3fZ8cTZPv85G4OflzyqVHjOZdeW+aDhnR20h7c8
	NilW3PN6E7gr2iFaZ6aUYtBYrSIKfUSYaerI++/tr2IY5r5w6PiC+RRLkXzT18taN+a7WQrpcIu
	pAV2LVk9mwIUbMKtn1bRiuBLUylwBlakmlYEeHBXbg2KXSgdPqLm+P5efzSSTFltHJ+dqL0aRFU
	1ZpyKKZuNiaoeDXPcxFYX+sZNwugEkvZ66VTaOsBVQpT+0BGV7dvdjNN0f0rlYyrj+LlVY+j+EE
	b4VyjbPyr5YXzdTyccFiJz6va7jnyF8TKyDVUx5cam2XMFHudifyP33injU1/1ClLI+PrzUDBQL
	DJfckvsWYiVREPvp75DX5wLvb8O74YE8o4jIoMH3yyVjWs88ndJ30f2aoLj7eLeYXQkK7O9kKOj
	5Ko0s2YF6CQ9z5MLMUZ9X1YfAe3cb7wBh0EtXl1Cmz+77u50X3GFfGY8FQggemqNYOezxv/ys0r
	3uSB8IDC7l4OzJ0RGtH6q1njtbo2qHY2Szw4LhQ0qjKU5Aam8+PzLNqR4HlLb33A3IraVIs//yu
	cf7ljFGJ/7sknGndzR1WjMp4WHfxheEH7nSBpM8/D9R9aPhjHpwtVVCWgHrUfaDeqKJG4o7Wzfw
	DgZc0eJ+yayaOJeZB1hk7u2FPkNhaMYK6r/QDU4Zf655Jwtzk2Ur2ZxH3G7S6mJrPjrrylav4ra
	I5gsmMFWqI7a1ZhxUlTDaFpXeTAHKTDPl7UiNbqK55e/7jXzGMAEQOgrEZV5VvCk8nil2VaQLtb
	D8=
X-Received: by 2002:a05:6808:1486:b0:573:52b1:bb00 with SMTP id 5614622812f47-5899e5aed63mr24266202b6e.39.1798678452677;
        Wed, 30 Dec 2026 16:54:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:35 -0700
Subject: [PATCH v7 08/25] clk: tegra: Restore the power domain only after a
 prepared increase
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-8-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If PRE was skipped or failed to raise the performance state, ABORT can
still change it. In particular a nested abort can lower the state
reserved for an outstanding rate increase.

Reserve the change in PRE and track the rate covered by the power
domain. Undo an increase only for the matching abort. If another
notifier compensates for a faster parent, POST can report the old
rate. Update the vote whenever the actual rate differs from the one
covered by PRE, even if the clock did not slow down.

Continue to handle a provider-reported decrease without PRE unless
an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
---
 drivers/clk/tegra/clk-device.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..af218b54e0be 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long pstate_rate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,17 +72,33 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->pstate_rate = max(cnd->old_rate, cnd->new_rate);
+		if (cnd->new_rate > cnd->old_rate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) &&
+		    clk_dev->pstate_rate > cnd->old_rate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
-		if (cnd->new_rate < cnd->old_rate)
-			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd)) {
+			if (cnd->new_rate == clk_dev->pstate_rate)
+				break;
+		} else if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd) ||
+			   cnd->new_rate >= cnd->old_rate) {
+			break;
+		}
+		err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;
 
 	default:

-- 
2.53.0

