Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506098;
	b=1Cs/OJBCbEQE/o9GKcAYkFPCqk/dx+88D5DAm01yZO8cWFV4ZaL3uasZRplMKV/cZBsm
	 i6m7iGcU/4GDoRqzD0YlvOEl2EtNrfmBvEMKDKd90ZcOM2ikXUQaa1AB7LZ907a5cXyhQ
	 SB0RH807DfLTz5HboBVaakWTJaJmGthlRIprlnAuZhsyRQCuEGGrGeFMYhc0kR6/C5/S2
	 AtSdb+fKwbWPpiiEG5ZlmjhfCoYl3m2jbjKaH5cVbJivGpjoP26nTNB+qzBQRPd3AX3wH
	 BbTXI7U0dsmmEzgUe8gOotqZyFCQWgMohE40f8VX2S9+b49XUqTQhjN6VMcHth4IzxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
	b=xwzYr9tQ9IFNF+WvcqSZZcQEc0aLjVab/e5hzVZO+vrE4mJ1K5YdAgmsaZ/q3+i5AhzK
	 /5R9CKqzQe3wuZ8+6uirnQzZmVKl8URjx7Db7lEdWz8fezI3IkNuKSNBz+++w25RjTAdy
	 KeIaYOdH9Y8Gp21kzlaYGcsO2Ag6Kmw9UzfCzth+kyQ/RbGi1fPm0GYAS4KRB68eFaQO8
	 5EGVTD+6G/DUNI1Nv+1GKNHTcq8fG8RtT4S4Cvhi0MqMlFXQI/kfWTGinSY2w24k29CAb
	 ZFAPLKUvQE2LcaUY8d0DM7mSKrPegrR0hLannnFx8Dq00BZ+MQptPuM7ghPqtHTPX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5f3btPT;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA5C606A68E
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA5C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5f3btPT
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-732d3364b75so3238429eaf.3
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506096; x=1799110896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=J5f3btPT/gAOjnLw/EQiTgCPkAIqmMgO2LSkj2LMbM2WUt8zgrecOpREhbzHI2xQHx
         qf30Gf6Jd1cpvv2gwjQliV3rIOD4pzUS5rogqQeVfSRlmWHYm6FXtOGJzBCzlAmhJogS
         6w1nChRoL1sEfRUCBicvgXmKg+/XMA3l+YUqmD8/rYwAq9KALEhzW23pJ6THlGuHaQD5
         CC+s2gblZ2ieW9mKt1sxekLgE9B6hLVp9mqi4ygBS8zYkTIskp40HSPUkIk+tMQnhBhx
         gebHBdZPg3DbFUfeN8NZK5AYz2TRFrAmEN0ZIoeG4sYx8LXZzDq6ZKConUldD5KoCbtF
         B1FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506096; x=1799110896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=iNGh7C5pwHkm1gTFfYO682nZlXe+GLbMh0I78bmOcOn+kLjEbaEVRIr8Bq/ZeCGZ0B
         5toB0gvkpMTLwRTEz3PoC8BeeT2WVr13iwg85619XOB4CftTLcoD/xQX27UXfmSi6M4V
         gZo9B0VEegTHwBr6aZ/ZvjlpnBkapUDKswxHiHcn/IqKDTvMxqZUI7mr7QteZTvmEer1
         /k4Rvi2EoUxZZuFDJDVtIGc9rAywa1QwskMyVtYUi4w3hHNRfmoLDS6sRHgyl6E0wFtH
         xdwUGL4sVy1ZkSjUG6dMM6YcmAvCHw2X8NF3GsBJNrojLutIjZ3mp9+cpfdRrc1Osck9
         BJzw==
X-Gm-Message-State: AB4q+uGcC4K5QoSp5LOlREqfSpi1CP4f/NRvMO+WODzQXFOf0KsllSOf
	UitgcVI6Lye3ADifuBCppvj9c0DprWWY5Wh6IRpXFS0FOZIEKIEPf3PO
X-Gm-Gg: AZFdTZfs9NXB6S0BmnwL+2Jbi7NY5Lcc2UfkCitpXJDT3NVc+BNr4BnBW+OnbPPJ8r7
	kmWAT3R/nS5p0j50XNwCrvBpg00lHjFF3Owe6qA0bpKlzOCiyx2kpy0xBQ98b2nbXjf+QuMIPfk
	XU1BJeVbE4HtmyNtUvrkKLce6Av6a9kyK26S0XAeZtjOHBCbB3ebmoZc3kKLnYKAugMKJpW7VWM
	MEbYLzRqyETCmvZbDmUEdNZels0RwkPKWWGkhdr2TrRG2xDd7CsA5mqT/6Y0z1lCYt0RCFcP4jq
	iglpGQ8nGB4QeFJh+fAuxmH4Z06uQEncc8Bb79iYoVZzQ7NPX25P/p5JlIptsCJ6W7Dio2/R4jy
	8gCgZxuW5AiYUbvqvTv0wGQq5ygXzmFfPixEUgk/yEfgeMO42BRIn9vbo9TgsCemhoc2ycZI/p+
	kw7hGuv2ur8J8zuF4G/hbXj4FI4ztkVBZ4OuIUgtjNNLX/LvudHed3zkCX6pKNwsSMCAlIC47li
	UlV03RKzaaaGKu+C8nFht2+A++ewJQk4l8uTXGTl1MXnFwmkGBk/mOjTMsHUCXKB++APsbv4yOX
	6Qd0PE7trf7yELfI4kKCgeA4spW1WQcJsQEf2gQlScfmT79XuLJHJskwrCuA9Wp9QYCzHvTlq+8
	7Wrco8LXh+8dCnnEho9WyIjQdcX091saiX5oXt/3OZFysh/6/CmBHUGxyfkZJOi31OZcZ3+Kbgh
	aZ87cMhkVxNNtbRZsQsf8KkmMH8QtBpi+WyFr9k2B55AYJBDm/DooBfhJUW9l9MqRGxpWwiyStB
	6FX
X-Received: by 2002:a05:6820:8949:20b0:71c:5dc6:e36b with SMTP id 006d021491bc7-73ac45c64admr11417380eaf.26.1798506096556;
        Mon, 28 Dec 2026 17:01:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:08 -0700
Subject: [PATCH v6 01/25] clk: tegra: do not stop clock change completion
 notifications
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-1-711ca1c55cfa@gmail.com>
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

If setting the power domain performance state fails after a clock
change is committed or aborted, later notifiers on the same clock
can miss their completion event. In particular, a consumer that
prepared for a rate increase can be left waiting for its abort.

Only PRE_RATE_CHANGE can veto a change. Keep returning the OPP error
there. Report a failed POST or ABORT update on the clock device and
let the notifier chain continue.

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
 drivers/clk/tegra/clk-device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index 0183b1547f13..cef0361aaedd 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -88,7 +88,15 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	}
 	mutex_unlock(&clk_dev->lock);
 
-	return notifier_from_errno(err);
+	if (msg == PRE_RATE_CHANGE)
+		return notifier_from_errno(err);
+
+	if (err)
+		dev_err_ratelimited(clk_dev->dev,
+				    "failed to set performance state after clock change: %d\n",
+				    err);
+
+	return NOTIFY_OK;
 }
 
 static int tegra_clock_sync_pd_state(struct tegra_clk_device *clk_dev)

-- 
2.53.0

