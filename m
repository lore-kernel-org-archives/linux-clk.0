Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156268;
	b=aIGUKNDRuYfvhYN1bw0a84JHh61XzzjUK9RZWxa0Bdb93o24wBOLgvDfY6RQ3dEyiZ2C
	 1ACuA2TlcscUOjtPH7RUjMXnn1PenEBrbtGZm/6jM7GJO8X1cPL4TE2UO1weBEpEEsmus
	 X7FTTA9tE+NZbRbtvKMWHdsOFghuLfLYh9GN8D1C4ntbDwdYsOmsKRT8UVdse8FK/dhtu
	 culUcr54PdidLmFP3SLYIgBqZA6xMnK53nvJW1VC12a5KBFUlb1lWk1JrHcOjVgOldZ5C
	 64vEV32LJebyhDRHuMnZVdesZTDvEKpnR0T9VwEVdNEXcRfblkzAxBVJYJ1I3ZgtHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156268;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
	b=ztOUea5/BC0To+gdb4RkxAtJuQlYF4qQe74SWu3vhOEVeuAY20SJUYLow4i+HkUJDN8r
	 p/SFL6EJdW9/wGtcyVFFzeldsEEP7cW/o2RMrjQETKYEAzX9J7ILjuz0G7+KCIwvDjcJP
	 N7G8bEpB4sqCZ4TkUSeucp3k4T+QhlvYZChpQEb1LYBX6AM4tlfU3X+TM4ZW/ZiVEfGkD
	 rIjzQSFLSg2DiCHsVSi3zinrt7Ydi1SZkLqx9HGNJTPYqGuiCWj8y5mGBb+xPSK70dO8D
	 5YVnOOMJLGWl+symugG9+uuSc7IAUQpFKPJa9b+zkEm2Fp+OsQNSPGSrnmaUM9Zt9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF8A606A680
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF8A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so12253925e9.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=FSFWaTGZkmZozCS9T/CPG3xWK9aJQ7Ciws5bTu4k89g5x2jE1LVWwRpH19zA1dN342
         TDgFN9WI7JV9oQ7y6hVkb7mPOF0mbeoP4ty2pdCUVlAyzmTKx5hEOR3bMOpjIlrm01CR
         v4N/EM7MePtBFOcrCbhuwJ/x92/uLCx++R0whdZPUoS/BSI/E6tdmtARl/WFIBxa7Ch6
         c8TOlsTYo1i0s0uD/Sk32z53mifHZbexOgLxlRzD0i6kJq468tAf7MyESO7PtU5aOEi6
         bBhndTzhV/HOhPyh6olCkj+9hD/Cwd08H+QDBIGWJC6X8pmkXxi7gqnns8zwYPzjU/5p
         0JCg==
X-Forwarded-Encrypted: i=1; AL+hErEPoaSpzzP10+AI1MlGgs6m6rmBMNkRRW7nhjB+K124S6CjaSFqCIyPxOXLu9oVtPzQcoUwjJE2JPo=@vger.kernel.org
X-Gm-Message-State: APuU4Z92hdR1LM+1UDL4BFZnIMogKhMn0A7hV6BFz1T6WZlt/ypxzsAg
	DiP/rI2RaWtDFNf8WgPqJwb0ikbYdCt6Jb7xd3nZBkdAz199BXgKF0dz
X-Gm-Gg: AZFdTZetGa+vznOLM6dhqNGC6Kj61ZlDxoBS22aIg3F25VoqRAlg2ADpg/3F0vIvYQe
	Wm1PhaKgRCtnjbCHUhT1JxpsT7dZ6VJVfY4kUPwqOHUI1y3zGVWV+nhSLHLM+KNc/qeH72dyZlX
	q9IqOa2eS7dbzHyNCDLLPjlrRt8Ee5y682lpDKK6JbyRX/phaNLTVLzWXd5woQzH2uM0R2dXeaW
	OXyYmu7vBYSpZunwanEh3m4T+cuO4Y8FWN0eO+ADYhYRC4ANd8XikMsgRL2j3LcNhbFkXMgu7mR
	Oh0+Y8iKCpcaLfFmH7yJNVN9Q8Wi/Lmho/GbeTdzht6v+AOb3brYHwblJ8A8TIk1dU83eJ4Vn66
	yJ4IJp/1vhK8CyoYq+ttavMSV3IA44X/KDAqoycVlqDQJsAqrWX6YvKvO3ndWoc+Tm2/AmBvFDe
	+pzx0LsTRMPB6P0zaIxqLPqaTt+LxHVqe0K273jHBht26XXkTAgFvmYW2tV0Im5z2roekuNgkOy
	9Vg3id/eYrkslBGm9IJgO900IUjR1fu6ynNhlrPvAdbWH/eQ70peB9m2zs6zLcBqFpFDDeElciX
	XPsidYUL+DV06+7kHB7gshzx+oJNK3Wjgv8rNabMJAR4CCiSepuOfZmC8Pwe/q8ZY6rJIOmtmme
	AyTlEodIJyHF9F5Yjsu1eJwPa
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1

