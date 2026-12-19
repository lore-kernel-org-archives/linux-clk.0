Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720118;
	b=AeAu4oR6Fa6RET+El/nj5Tv5Hp/oCZygkw336PtLGsMQMvIC1jVphjgSSErCM4JSA1uK
	 XS2GiBaQRaHJ5lD3qYwuKT1JJractKfHiLR/pziJQKDlTnIPsbmqIo48jEgNBEg+qlfoE
	 yj5MpiaQ2zQc4ozyd4oRkYYpt/LS3SxAzMBmDKxO2zwW2tntIdHcU4N5KVy76tQNgNkSq
	 bmVvyqcDkoG51mkpwoUTtqKm2xNNxtlBLBFIQe1X3s495CW3vOHYNbeORB0+9viQEkE//
	 YYuXNxQVGiUnZwL2UPI02DfHI56yVkJpmpdzT/YLVo5raPsL5bh/0fScUhq8I+h1fLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=D1trnhOJhU1XQ+W4y0PVnpOjJMm7HYFUZg+nUExEhO0=;
	b=Xkjv+D/1C1WLfUWJqPSXJM0FmP/C0KN99s8KvF6GUd51PqUhP1ajEIqdH/uRRMgtDh6P
	 LRG2+HF3VrOnceNJJi1jffs5cA9Q0DMVYxXQcQIgZ47QssCsIEkExxopna1yvFMmkH98N
	 NItudVbVI7YxQI9jBakoo677ZK9BzBFuBp66nLAvO6OHNOF47Al/daswIiS5FokDr9X9f
	 VlZ2CaImfDQ+/ZI2u2tAgvFZspUKSr3LGqYb33jeIkagdEXIQgovmTT3FDEc1xAMR9lqs
	 kLjBWPCZhgFJ/e7LXmifq2PtvRJFgsPMBZh9S/2/XTOynG5jx83gArE5HaPNFWAJeag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU3bjOaD;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70E1606A697
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70E1606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU3bjOaD
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-510e2404096so835050fac.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720116; x=1798324916; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1trnhOJhU1XQ+W4y0PVnpOjJMm7HYFUZg+nUExEhO0=;
        b=UU3bjOaDyYLuk1WgEjYHzqry9v3ayetAwPq7RRZI2nj9STx73l+Ci/2KbuvkRZTaOM
         j8Kl55Vp0ZvotL2I3y7zmNu3NMHCpIvGpO0snX/WidzAm5vXK3e6D9IP/fX1KLnfDX1L
         DsCyxetV99JPbefUL5YpwWD81wc4Pxswa1C+Lm3bLJ0ESK1KmvH2721Nas0HZS0qDPPD
         WjMLKhnpkEQ35WV5+nxM8wL8jwEUUa03nZQlkIc4GdKatlvArEFzF3OkbGopqtr6KVLp
         4jHHPKEeXs/TC1VvutUvzsLeoIAIgz6NPVQGvJ+OKMT7uvWhVvjV8jHBp4iG8e0SL345
         UDHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720116; x=1798324916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1trnhOJhU1XQ+W4y0PVnpOjJMm7HYFUZg+nUExEhO0=;
        b=wBZe2C28to0PtrEW037XKaZuwF5MW+/NL6PAvesDRSlnI+EOKU1rKXWLOXZ0NTdLyv
         Gy/wbUuzmxfERdMwbHhDaqRNES5Xsy3IxXz/hMouSncZ3oWprJj7ZuVNMfuh5CND7j2j
         XkJaEZx37CO4/eEqYvtdRs/qX8e48AWcE0DL0WukQA/77fvt8fZQ96WxoWInX/2A8Esu
         lPhKZjIp9d5UaICEGSEiYOqbRBAH1TrSgwXupcriOwIjV9Mm9ZhEmnJFGmDXPFrNhCln
         DjXU+4aXYeIf/unXLCE2C5atWujAeCYspgpvntf9LChkkxiuzhXMpVzKmPJcwcyMHcT0
         q+Rg==
X-Gm-Message-State: AB4q+uHqA4Xk/heWMH6s1TfTHx6dXABxLCHi/o3f8bHLGvZlvLWUSQ/H
	xmGwok6Z7jZWThwGKwD6+TdSZyPH5JP9tl//fSwQ0lHQZNY3E3ybWInx
X-Gm-Gg: AZFdTZfrn6X2xhYhfb8XqKcyjaaf5NVsqMgjr16PR/7f57AuTmVWr82Dij5aG/Mai/N
	NGN5Xsu0f65ya0vLRb03h51d6T5cVwuMc0NzIkl1mVvKU79V296VjsojB+/BrfsagK21DuyD+R4
	gORHRF8IsN4CIlBSkjeT3gvjS2pBrb5YRZtjMOKOoT+lws7RW0PI4TnWIt5ENXTVZ9xLsmp0NZ/
	PCO7GoZ9npIl8MqBxYBc9Fy3ys4sdny1xvWbq3QSt/sGRc/7GrkjQcv5Talh15/mL7qK8KPdZZu
	1eXzWePaThLkJvxdbHO2S/t7BCM7QYIUCdVEdSdZtRhmXNfEQr7SG5wzUp8pGBTv3BcOtEv0GWo
	z0F7rVbFxcXhYOvRDgnLtDNkKeFfhye4bzLpUv7GhjvZrrBQY1dDCs3OAsthNIuKLiE0xG/k6Wk
	54Ol3TLyli4gWq8mwabw/a2p5CPCFcNWM3JAwGDKfpuDWVhzxkyIYuImpp1tkJsOtMo+s2UOEoT
	QIIjSqJhcMYeG97W0vAn6hUGT+1hA7GY6mqq8opMJ3LRhbZusfdp+uHeJwA0QOkH9icY01sEFnE
	5iBnDP2Xi2u7lgSVV57ySzR3o2exWiJFyGhohdd3Mk4AzRrMK6+Csc661rfvSNWZa0yOXlHWC7U
	XSijTZLdRG0Hl3PLPZPbqffLl17oN1Z/tK8ovYR5CxWakHJkmTGu21cHm/xWw3C2imkFqPb3Sjz
	j3MWi3XQr/cs4HG4I53rO3IuiTfzLOoBnRw/+1TaFwCEWUb8sKmkvaQxTspAd0icPIn5R1vGggh
	AIh
X-Received: by 2002:a05:6870:9113:b0:491:6c73:817e with SMTP id 586e51a60fabf-512154df395mr2145385fac.5.1797720115845;
        Sat, 19 Dec 2026 14:41:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:39 -0700
Subject: [PATCH v5 08/25] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-8-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

