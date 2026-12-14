Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214660;
	b=atmu+lq0794Q7r7kn607RqnHgQtG19JIFcoGl4qBuPFtVHI/1JNQXwzZfOGiviVZ1ur1
	 1uKrW1Ip3AAEI158UMXedOJPwFJ+mHoZ9BbhZFLvwA/1ZWeceqY8MTz2IaJU9roog12fg
	 7N0T47dDp9KAnoNOABF9MCV3gSVyJ3iWTyZ9u2dly7oA3Gt/NdvbECCrz9ycVyu4Qi0jc
	 3+aGyetI0AhV7qzq/XJkm8YoQoEYFmhk1k3h2Ood5Ykd2zdcm6owPz+imdOcAhZHDZMFA
	 0WrP6hVYQV7AvTsKnjPaQT5hQAg5+TDF5sD/YCCqTnd7KkRbpTv03LHsiI+602Ljbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
	b=g4GLXl9q90u6FiGvMVEfE6kIJm3CVIT0n6Gl6aERr1NtdmV5OWZQR06k/aStkcxlWdi4
	 goSCL4qaEzUG0fK+gEG4Ht0s0tydaAR1XKk+aA/J0HbJ/RqPszK7ZKb6XdoudE+OTZ6pB
	 NqLxNxvejY2n5qAJwxmiJ/oggP31h+o577LrNI18FrtC8x9Wyyr5GaUFcnKFBXsdTyrEG
	 2xNyG/6dwZ9j+VonpGoitZhZhskU7cixfjMMQUUrg7+2poH2mp3QYKJ7L453knLIoZQou
	 FXPllwTwpVoqFx7wouQCKtnn3KHC3rttxTw7qkjxPlIgkbLr2jrmCe5Ug8adqzawZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm3rdU1b;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B6C60A263D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B6C60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm3rdU1b
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d7c729fso1755749b6e.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214659; x=1797819459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=Hm3rdU1bzSW7wchHLFtD+7NizMVqZPKH/COvD9DUhdi59SlpCtQB1fK3NKVAGA74KE
         XztbjqpwaaWr1U7UPKnJfB/mLsF7J+HDy6IEscySjqKF0qVOWbci0vrc5G4V+0F3D8bD
         lWIQK899xRTssawZhawpjaVs0YhBD0jQq70thU0hrjCPv70mbIKcGCzCumxHGCT64UFO
         tTzih1yRYC4R4aZWAwHIkyDnSZp1b7NG7pnRZqBUxvjcsYw3nAGjKj/LtSA78bG80ybp
         ONpNn33EbbI/iNvjjytN4UX3b3vRbjQ48UOodwLPRD/afM4RqXBcsNfM8/vhL+2DwxLH
         GWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214659; x=1797819459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=VPguwk+6jhTTfzwcwIaC0CLSb98LwRxGLsaqiIw8psdPRVPILvUQKCrbRUxNoFZeQw
         x7BzozJZUa/CaDHhovbxsBGjP5cre+zQw8izZ2CwsA2Jc1OxkGsBKX8jSkWTIGrU4UCi
         8TS77NH+SveskVfc4OSE/Ro0lpbRsJKaPGAxwxx41dr0QZEU21PbMoebdcuW4G/2F3O3
         wQxdB9XGj2qNfNm9I1b8vUFjjKUaHi+dFcniyoDEw6N/Pa3xPCGQi+VD2WzFrpnslKhn
         jQt7H3wBpwQUg2INOr4GN3LS4caCtnpx2TJUFpAQHCVi8WnTZ5pDN5M4gs6fKlB4ExYB
         dPhg==
X-Gm-Message-State: APuU4Z9RwZQ7idcFrZnMHz5mNAJ79RdBMVBPu04F2Z2BVVgzJlgDkdPG
	vqiRXqKi9VeIoIL+BmR0XoBjU9oRpwyhCdzM7LNywF9elWWZA+MQ+YfvlDQaHsCc
X-Gm-Gg: AZFdTZd/D93tzu8IBRzcveIcSkR9BkG211s7bHK+kazF8FxK142Kk7V5WW+p5Fla8cj
	UP9sfqKMoXGs7KwGg5TSsR3s6skoAOMHy47mHX8Z84pQgBgpJlTzrokpiPGMyt850acjVmJLtgn
	CRtXJjfC/CvTVpLVkFzHtASuF4mpybCj/WjG6UDPNYxz9uNDW72X31Za7SWKfB5kcFLL1+g80Yt
	CrHel8Ek9NIArb3+BXia9dKG2loZYjM4vdDefxwSt3+NaCO9tYImS8S4SS422XZ1uEpG8w8k6ad
	qba3bL+oDi1IeK0cel9ihuNgrSGzcwaMOpaSKSzPF0GrA6W7AqT9Yl8YJW8wSdldNY4jsYQo/Yk
	CjlzKk8lm3u8qb7juCereO0bQ5VPjSkOCUrfjcPwBJrMZu2N+5oIpEtCf9J8wYaMkQZZ4fBNX24
	VCnbQnSI5H5szkDYjv+xyaynnit496qpBz47WBu5gCZYUdNekIHQwy8rgzYR5GwIgQ/1PdjVOpE
	7V6IFSqDaiwa3Sm8k1maJOObOffJaLhLqqsiquucT/NV7turop0xFF44X1wLLI36tomY6BuJl9J
	V1AsQnwHdhJRJlfB9b6ffIfvyBbsnQMXaCNGDUoEKgTAIXcfBzx679MjZLp4agzkwUlRe4h71RD
	BTjWwKXuSbkKABIwK6Z7FswwAIfCb3cj70bZZBU3ZcXostPcBS7cZGoN8Q3yFyeXLVYHGNxyMty
	vGmvXa5HysXkbO+SFWZUw/6bf5n6cRhY4OL547Gk5ZgHfYYBJAHqaYLh4eWtVOyUsExTIhanZcu
	DE=
X-Received: by 2002:a05:6808:6c8c:b0:57f:8780:9cf6 with SMTP id 5614622812f47-57fedb9d0d2mr6207034b6e.21.1797214659010;
        Sun, 13 Dec 2026 18:17:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:08 -0700
Subject: [PATCH v3 09/19] HSI: omap-ssi: Resume only ports quiesced for a
 clock change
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-9-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>
X-Mailer: b4 0.17-dev

When a functional clock change is vetoed, SSI programs the transmit
divisor for the proposed rate even though the clock kept its old rate.
If a preceding notifier stopped PRE, SSI also enables wake IRQs it
never disabled and takes ports out of their idle pin state.

Update the cached rate and port divisors on POST only. Track which
clock change put each port into its idle state, so only its completion
restores the pins and wake IRQ. A standalone POST still updates the
divisors to reflect the actual rate.

Fixes: 4bcf7414528a ("HSI: omap-ssi: add clk change support")
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Pavel Machek <pavel@ucw.cz>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/hsi/controllers/omap_ssi.h      |  3 +++
 drivers/hsi/controllers/omap_ssi_core.c | 32 ++++++++++++++++++--------------
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi.h b/drivers/hsi/controllers/omap_ssi.h
index c72f74b5bb42..f851becdbf86 100644
--- a/drivers/hsi/controllers/omap_ssi.h
+++ b/drivers/hsi/controllers/omap_ssi.h
@@ -10,6 +10,7 @@
 #ifndef __LINUX_HSI_OMAP_SSI_H__
 #define __LINUX_HSI_OMAP_SSI_H__
 
+#include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -64,6 +65,7 @@ struct omap_ssm_ctx {
  * @errqueue_work: Delayed Work for failed messages
  * @irq: IRQ number
  * @wake_irq: IRQ number for incoming wake line (-1 if none)
+ * @fck_guard: functional clock change that quiesced this port
  * @wake_gpio: GPIO number for incoming wake line (-1 if none)
  * @flags: flags to keep track of states
  * @wk_refcount: Reference count for output wake line
@@ -89,6 +91,7 @@ struct omap_ssi_port {
 	struct delayed_work	errqueue_work;
 	unsigned int		irq;
 	int			wake_irq;
+	struct clk_notifier_guard fck_guard;
 	struct gpio_desc	*wake_gpio;
 	bool			wktest:1; /* FIXME: HACK to be removed */
 	unsigned long		flags;
diff --git a/drivers/hsi/controllers/omap_ssi_core.c b/drivers/hsi/controllers/omap_ssi_core.c
index d0269793d262..3ec1cef2e874 100644
--- a/drivers/hsi/controllers/omap_ssi_core.c
+++ b/drivers/hsi/controllers/omap_ssi_core.c
@@ -278,6 +278,9 @@ static int ssi_clk_event(struct notifier_block *nb, unsigned long event,
 			if (!omap_port)
 				continue;
 
+			if (!clk_notifier_prepare(&omap_port->fck_guard, clk_data))
+				return NOTIFY_BAD;
+
 			/* Workaround for SWBREAK + CAwake down race in CMT */
 			disable_irq(omap_port->wake_irq);
 
@@ -286,31 +289,32 @@ static int ssi_clk_event(struct notifier_block *nb, unsigned long event,
 			udelay(1); /* wait for racing frames */
 		}
 
-		break;
+		return NOTIFY_DONE;
 	case ABORT_RATE_CHANGE:
 		dev_dbg(&ssi->device, "abort rate change\n");
-		fallthrough;
+		break;
 	case POST_RATE_CHANGE:
 		dev_dbg(&ssi->device, "post rate change (%lu -> %lu)\n",
 			clk_data->old_rate, clk_data->new_rate);
 		omap_ssi->fck_rate = DIV_ROUND_CLOSEST(clk_data->new_rate, 1000); /* kHz */
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
 
-		for (i = 0; i < ssi->num_ports; i++) {
-			omap_port = omap_ssi->port[i];
-
-			if (!omap_port)
-				continue;
+	for (i = 0; i < ssi->num_ports; i++) {
+		omap_port = omap_ssi->port[i];
+		if (!omap_port)
+			continue;
 
+		if (event == POST_RATE_CHANGE)
 			omap_ssi_port_update_fclk(ssi, omap_port);
 
-			/* resume ssi communication */
-			pinctrl_pm_select_default_state(omap_port->pdev);
-			enable_irq(omap_port->wake_irq);
-		}
+		if (!clk_notifier_complete(&omap_port->fck_guard, clk_data))
+			continue;
 
-		break;
-	default:
-		break;
+		pinctrl_pm_select_default_state(omap_port->pdev);
+		enable_irq(omap_port->wake_irq);
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0

