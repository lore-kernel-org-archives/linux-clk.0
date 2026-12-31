Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678455;
	b=B5hkLb0YCgwFwU8/By/zNKyZesiBhZgKtbUEbtUoUjeCHVVpZZS7dfgWoQwzcUGJdxpE
	 2vwcDRqlzle1k2EBhyZDM2is7TA+SSEXTd/7Zefq9KW+aKnbv6FdfygV+CyfWKRWLxMQP
	 m8ymM8zZ8w6RAY2zW6FpfzWxFjaybjCIBPH9N9aTzx2WF6ZwnNWCbATMUorQClyX9QjfZ
	 AguMxSAA3W1yRAqn1NiLPt+/JsIdS6IZK0EX/MMxUFak6YtewL7VxAsoeaKhEScZReEW9
	 r/9X19ELXvInpBjZXo/DhxuXNFM2nnc1sM3+OXkLiBIVCY7gaUtslCWReA0BhDQ0bLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
	b=iR6DJQ1H2HQ6gIUCfG4i2Wh2egrBSpG2PJhS7UGpUlqSkJxteAUNlPlwy42fLDi1n0MX
	 ORBCp6FWf4B8XlxgwX+sFne6fNTv8Fo7sXj+WhNWcHhs5hisXyh98fpDL5wJjVyWNrZYI
	 uhEl+GvmzkYAeLg+X1MoL3ZxvpaZBB72ONNc7YP33US8/xSMkAq34mYwk8nipYZ5LGgEV
	 D8W1Sjkc/6PDDodddE15WouQ/H02VW8x6S5VcT88lTgtSM1FDGS8f39g3khH2P5A1jvxh
	 Hsy1Rms6zpKol79+0SB3es72Bwfiq9rzyuovh0POkBkr3byYJO4Wt88P79vfUcc3k/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkD0Y4B5;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E00460A2602
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E00460A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkD0Y4B5
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-5883d42c34bso4154931b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678453; x=1799283253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
        b=OkD0Y4B5ktFwPlQmTfVls35ngiDsXwKGIH0PiDrq7WLDYlQFlcLJ88x+fnUmCSaaRI
         FEaWLs9cl215H5chNXRTa9iYsImBElbBLaYLHHwmvD3aMEzJSn6z86sOXbKI4yP9oJQP
         SwqgzJ+euap3kXQPe/L+CntTUtvYlcpYiKGWZOfxgAk1H9QYCAS+bTZt6I3Q6UHq/Hng
         naAh6cLGy6n9U0PWjNfsw3ktxA8jalgCINou773NTm96XBjJGBRkR874f/rqymManceo
         exwHNb8TcUUwyyav7xAwJHXBPFk1C6blmTr7PlUTiREjhle3xhBhe1vd1cbihCY7Lvf0
         G++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678453; x=1799283253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
        b=WRYrBHSprUutTM37mJMNZeucb6cp4mg841xXD531+8H8BES3FQi+dDUN395TcX1h0i
         k6P0XvuDbNHXyPrTGzy78m8KGJ1mP8K7dIj3m7ParZBPdH7GHlOXUYd4fbKx3p5mhqZX
         grPlidvJQA3yw3uq/jqnJoMdLT8xuXS8Adge1LUi0XXRdVX7NLW2OnxL/mWFKv+ReFPo
         0hPuePVCTkg9NJL4+q9CXqKQQg9w53CvZzwU5nmNAPKLRnHTDCcaP7SXk6m2PQHl5kzc
         deBU15/6CqM40ijGaa2AxpfIIcOChcP0S4j/J8ltt7LQFzvNQqYH7hQEAIunOAGyj1j0
         IpEA==
X-Gm-Message-State: AB4q+uF9dXEj6jWXzlWlZZjUoAaqoE75cq9jwO0Vosy4lFHAr1mlKyNw
	k01a36reROGy7Q+PUn0YdOeXD42e6m3eAsg4P4+XX85BEdmpvlwX439SSnsxyQ==
X-Gm-Gg: AZFdTZfqYuz9MXCLr3OxC/nAZ5Hof4EFAC/Up1vRSELCeJTt2cTX4grOM41k3KuW2Hl
	GpCC87Di6UBOze2lwPMM8LJimQf+51y5qNWr+olviMEYZYfb4ARoIc+YyjO4IQDIuNkMw/4VHAW
	2fS1t/1VsP7uzGsAZK0/W2fXt1ihzl1JUrAt+IF6NdFVIpHCiQ9p+YyL8jryVivMoXbyqHJvo+m
	PNPUAk06VFv1KVgrAXyJlsGA5V7ITQ/TJJLs+bpwxV5dRtfwKX7W6/p9e4D8HVj4VQMHd1UrF5J
	gHsdTDdWBRtz0/Kni22SZdyERkTgQJ3f+RnIpwLTfqh0jAGoYnObGIVOoKQ496KImrZzCt8IJl0
	lZ2HfOi61kMdzVuYpLID5my/Zd0PAUw+K5nWV1RTp1YVPOs6fQNaPMvFJypPnpsBS2PUM/FpjFM
	OYmiJIT+QKrMUbSn5Odmzu0IUlOVOCDNtlm7qGdzR+WfLZwXiCKkm3LIWz80xmgA3vfkFEOo6B1
	CH1lTuI7fC84qKqk2dJ2Yvyua0/eyMpd4zplM6t9rPmKVorkjQcngrdeNJnooTNMpOE2ax0A4rc
	Yfk0xBK0FVOzuu3YbPJJnPGVuHU5dVimWcXN4qFPsVhOmnxAvVaVxiqJLX0i96VqD0B5dDA+8II
	TGssW2RbVWUocUYZm2AnqP4n678MklIXyug9cI9wIlsrTo+4xs48ozWE+MxS7srKzcHg+T1Kc43
	L3UxYXseUo3uC7M/+sAD7TUDUeZthjL2p/jdjPge7MQkCSpBkS0ul/vzdSnXHQEuSZme7s12cvS
	0RRs7uXUZknLeckrLe417cYvw==
X-Received: by 2002:a05:6808:4f06:b0:572:c276:47c1 with SMTP id 5614622812f47-589a3eab236mr24909497b6e.62.1798678453575;
        Wed, 30 Dec 2026 16:54:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:36 -0700
Subject: [PATCH v7 09/25] HSI: omap-ssi: Resume only ports quiesced for a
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-9-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Pavel Machek <pavel@ucw.cz>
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

