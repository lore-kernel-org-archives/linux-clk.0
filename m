Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156276;
	b=raghGCJNIJe5nBlP2vyUiEDOb41UONhAz6jLl/9PUP+JWPYTzjBc0c8IeRWfbAwzQaO6
	 iDrvAUMo62xHdQTzTkivU6KNlqdQOm5k2FO1bkcm7MemUp4oX6GxUogUdtKib8lIlV3Qb
	 Z7XHZv0gv7X/2ClV2zFos5Bny8zJBvSsGVKOTzfKcrsv7oxPMrwrJgDs5OFMvTktEtq5s
	 Zmy6H7PU/vJh489sHUnaHi9wBmPgc1SfFKCdFyjptgfYoZc+V0tsEU152GNkCNUTMLNjZ
	 tE0koA/ci/vkOz8g8rdonFaOsC38eno/yQmmu0/GIefygmcXiNbgKEp7hyikhX3Mqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156276;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
	b=42q0HpnG1G/KRkA5eItFB0/ejvSAgtByPgw75mTvOQhbODolrLJ6iS4i5iu2MYCPWJ0d
	 jnNKluxq9NASe8x+2kHqlhDtgqjB8KjGbN9n4TciLjl/Sd5Q/9qJY9jb4r9exmA4c62SA
	 wPAzrYnz0lPd9/osdHrfzdeXHLXXeY2nNEWidR4HyRNvIsjKZH251vICCHvs+H5FVksRa
	 fQYRZ5KG4YozGH8TEFDQaoIQqZIow6C8SV5wAl2BAw6qwlw8qtULe4YpVHOXcc8In07Nn
	 omhw0cL7XwxEzfq8+UpCIb2BMDWwCJD1SkkYcCvFFxNMOtG0xEZhFJAUO9V2YoJ+obA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D72606A696
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D72606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so13595455e9.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=DrUpn1f8iKtQWZ7aea6PP/dRD6uFHwZRmzyFBxQrUsNQ/NA24XlQRd16GP4tGqo3hu
         NBqehsj+Oj97JP3jJLlIfPheHNXPYs1yCClxXC9QmPVFAa4MIVjiMDHWrVFr3o3Nw9Ox
         3EdXmCvoJbLAjOlq9Id7jZpq8I3FRhzfBQHDCELxpMd1ur6KJIY2eCoacHIpIPo6Entz
         1Se+OUnS9GhD3jXsw0K1z/HIogk/mv9IQXHD+vM80gmiAjorbIzCLwHdPTlM9CDgz4qa
         PpCUSrGXehIRNl8KCIRDSakas6/Er9mXqy9S/06vdi3ePSHmySJVKvvztPTccm7ud62N
         PjcA==
X-Forwarded-Encrypted: i=1; AL+hErG6Tyc1Nd7dZ4hX6fA02tEyjvbpgKi2b9y2Yei+F/F8EKXTM1tieb1Ak8MZFZze6s8DLYZ7qtB7v4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mp7HZj6YvOHXH25qyJHTR0wxLYnJWvbhNdMvyRJvup0ZfLYlR
	Ytj565l7Ncpfxc+94LyCpdIxaGXKyiyOGXyX8G5pQ2UmfaFNteagl7d6
X-Gm-Gg: AZFdTZdXrK1ctd0X2CR8UYTIB6i0nYE30hTfKhsNg4raG2ifngbsy4AiMDm+OrjthnQ
	L6Cao6OQIrsrJwfuy7n7lEy3YDyggjPObBPR0ow0EcMhO60ESyTrGY/pZ/Yjb70WSEEnStD+cmt
	z8A+FVbG+wflHX+XzidgQwWrWqFmbO8J/gieJa7ywEi6FQN5bqMGMeM3/ePc1gCs2nR8Y68klb3
	AoogGPhMNbP2n/b21r9AaeiCdDOKONzRfSFuX+K9e3pJ54LGkV5NrhmdErw/mrI3FVuiUItth5V
	S/IWgDgnAQTXcCzEuXjOnc7khGTskp5c0/q4PenIie5I/rHtUitrEd0hYzDQcqJnEYb7vqoK4cB
	MyEbQEKyjfsorTmY2R7rqRujBF4qo5cmOqFVeSiUykBxWqG1x4I5pO0/HQ0qJhL9XvrBdthzFUK
	w/4Q+YAWamYlq7MU88a4vlvwhxWSSw9ewHwpKX1/Szq5pfFcnoYX1984LZMXdDJfvCQeTF0YEtZ
	t+BALFArpNdkGfiVIP+O+EldYvC8UszLXhRvzvBfH7crTO/p+/FVlwVhO/hitt2Rl16UDdEuKAV
	X7Afc9PGR0wZlnaN6v86eQQbjDyPN8ySXp1BCrhuM5xyIz4s/XHzSAS3BXZTQvGLk/1mtCQiQp1
	wXAnRNM93aMgfEW8W4DEUIFw0
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1

