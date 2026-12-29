Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506106;
	b=rP7OXDU/7+YS3gAP4aNFd6oJI2veXduchR1DNKEJjtg57Tj441Ap/CRo0T4k2Ghz75QV
	 umUtaBl2NGRvGxcNBmc2wIpjhRyjlYy/g0y+Yu87M3HFCAlYX3thvSlzZr7yuKmqq07RJ
	 EYNtim/3dXVaKIog37tKHTtuT8DGQxoYW9dANRDsE1fJ/2L/fnrBj/tkzkOWvfOZleL/Y
	 BiadTL58QVh4zjBfifqMOMxsWZNQ9ksLF8LVI1mBfbnwSilIoIw/NoevcHkh/B7bqCd/I
	 XJIz/Vq+Od9nhvvtBWrGNHZ8fyP4uya68qTbncJH6xhQD0wilOVf/GoaQSEnwR7hbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
	b=yhb9IVeVdchq112uDlgRiUrogGOn5u/a0JRE26N554k3BOw7hjgIz6I73euG3sedIuj3
	 DhmL0B/fRGjesEQduFsajiPjD5rYQFkANg7JYl4vJ0nlmBFCdcmlTFw6E5JfJFBy076pU
	 DfvOfGXZ06lWmhyu+EGEDUxffSB6pprZsw36N2RoRO2u642tbUXkza92iAE4lMWg5dIX1
	 J++kqCCU0Se5zW5paJgwhSPN3ymLtCKxjob9MzwB9x5IDnUMJ/Y1EBgZdjqR+9i2GUtHM
	 AsaJQJdshOyNLkNQhhhWrfpdU6mmt16PNf5holjV9pU4brKhfijZpVLckP8RAO923wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBF627k9;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF857606A6B0
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF857606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBF627k9
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6df5e315bd1so6961634eaf.2
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506105; x=1799110905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=YBF627k9YLVwA9HjALebZkUS6sqbbDE+BUMZ6qhQUt4D0wwJenS+oa8Zs6ZnIS3Jl2
         kekHZu1eE3BJdFHjYaH3yQt6QbvCHBjNb7i34BgErk38mvWrwijnVD3R8wnRWaJ/sd/q
         vc6QeJwu177DelGg7drQjaCYHtmf1wCth5CvD5fAda7gqBOwLJtQnI9NBB7FwK3y5DFk
         R8apThJD769SI7J4PZloX8TG317qKMKpEjue08p4aZzf3ABYNshNtdc1Sq9GRqPoDhHH
         Yp+K6vLoirI8GI6VjwQhoAPrUfLAbIKXqjE86SqYIjDKcx1pO/vRcfQdjBXWscurVo3u
         lEcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506105; x=1799110905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=Dtp1Zk0Izu0gEcYU3kLSy69gi/Z5/D63YZ6WXVDBp3IGtyD4aQP6Nk6a87w4e++DHn
         brZSoKpr5uBWdicWsjdlr/jQIiLxfFJDkcMmCz3ln/6edcRCOgcgOFiVo1xQajPLESKa
         TI+Pwoi2feOUKISn7zza6JBM0rv8zbrTnDEb8t705rlPZKubPEt6vG3N2yNKMSfvK2Eb
         DZAsze1Fb77LALrcsr6+bMpf39xtF7laACpbDKMWnMHE7ookJfmuLPjRBMl/ahku17MT
         jhLV9ldEBW5Z46v5NinyALCGVQLUcVfcuK3DtJuYOZ30oobkeqymnWSIqSUf9TjcD+KX
         ONyQ==
X-Gm-Message-State: AB4q+uGt6y8Pop9d7u3txN/UIS8MRviHU8T90lPhgNUidtEYpkL8NJQo
	GhYdJBypxCYMsvg4Uc4qePb1PUgHRlEz5MMbK1LF8IW+kT086mRxJ16J
X-Gm-Gg: AZFdTZcesAtM1It9aKGb4yRj1o8MX6kDLQtdVLQtRC6yTUbBDqurNnIkqE8LIypE4sa
	HFiAwtPmlSmgthsQtGvPXYaMwJmODxRihf28eADXYhgaYvfvjjgXLH/ZGzpNSlftApO4ZEcrtl7
	1gRoiqixo3ucEy81+7j4dP1faGJ0VVJ8/NzXHtxQjQBOhaXY6QmmLKAVv61W0VvOq3WwFnYEHHT
	40VF2AHI8Hs0B52OokWkM1kl5Jany/rOLIYZawkHqVLsH4p2E/an7ljdeXxff4iXxakmjCW/vv/
	9YbdWIx/1174sFdfjGCPhm/xpvTYL7oS6A4ets51s0wiRN4svphqyYrWDjSCePnLJlZBTl53yFP
	jQ68vmarQVCWbnjCHifjnGvcQlLpMp0HSNawW3c8ex3GDrramqC4SEZ0D4i8CiEugzQq7OR5wV8
	p7iueHphTBL5EdO9ek/MUKFJiM0JOSaRquuzOUWyMY4USoB877clPI4Pb5OPMEocu5iQvbZ/9LT
	i2zlTm+GSoTqiuT/JsCghHIDyWorINsx0DjhR/+oqlrItFWVXsAW2n57lJm3zVOzYALCqvep0If
	4ieZxtKI1zjSBK4xSktXCDsdj/8ry3yCT/A8O6pgctWc6dyHCMWg/FAV7Fwi4MCBp/sViI7ZGCt
	vbo52WDdoHwPxT2zA25OvacMFGM01HB/S5NGYH6pX/rY4omv4dohpzma45E19+L/cOZXqwYbzdn
	rIXJHiKZJ4DKcyw6xLJ1HkU/6c5OgC605qjAVuVRhRc+1SF5nMXfVqis55JRMSY6zeMtjE3wlHL
	ktseTslQD/XLWa2iCbXFutzEg==
X-Received: by 2002:a05:6820:198b:b0:72a:6c2f:e525 with SMTP id 006d021491bc7-73ac8a166eemr15761965eaf.80.1798506104706;
        Mon, 28 Dec 2026 17:01:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:15 -0700
Subject: [PATCH v6 08/25] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-8-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

