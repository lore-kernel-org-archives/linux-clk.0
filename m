Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506107;
	b=iXSXeoN9gm/FLb0GaxarciBgAPVckmpUmUWfo5Cwcqz9IzpDOc8l3za1i5HDY4Pf96Ex
	 OEM5OG7LeMUCuej8zqDah04VoY9LPdDsXNOvP6pxBBtDRc5nHgkue02YAEpyQ6eSJ3h1C
	 Eb2HUrYvCQ+za9ia4ntdTR95+1ejxiF8V5uB1lYE7mvuWxOH+6rJ9lh3lLStj4nMZceOI
	 9DWQl5zk6TDrdyX4nLzCzfzOupe5Y4iJDHdm5BW3L4La+SCe28CUNC/Ao2OeQXzzOuaHV
	 9C8pQJgkMb0dBWy07ab+gzGZ9/3ZD76TBx+h45alUMuH8OC2qnUnzdW8lmBwL826b/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
	b=nZyOUYBXrNqSIRmGanDmgD4c+bSFhamAAogcI7jQN6L+qiNqzL+TsmTeGOshTDkW2lQY
	 HHkHXuelSOPddx4G4ldrZ7II1iMfq1ZGBS+gcyxYGoSf6xNB83psd22rrswfIFqrl45CL
	 1RyCIciz7/yw5nrvHaqPJrcwy0veLanadibu2ybiy8WdW5ZbXekrMaxbKXA31OmWAmd8l
	 q4/ofAe4zbrpLPm3ZFzYw7zhRKAdMQOCKl47IZga28svKacEhMv/GFoXSMf5ZtqGZHY1m
	 fxmTDIrNPtJDJxOk983GalRCRwvAU2l5YZRVrAzyc0SWgCBjAq9209lzxTMlrINitrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbScHgJd;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16A3606A691
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16A3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbScHgJd
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7255d0d41ccso2996088eaf.0
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506106; x=1799110906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
        b=hbScHgJdtbYw50lbL/tyF77p9YR5tfzZ0c9w4XxNkRBAvhroePCIXfTuExhtD3g5v+
         7ePrrfgwKA1KqPkkq4M2jPRyWsWfBkJsAd2Zj9/wLq7/Z+U+Zob+KSTcgMzVrzx1cTW9
         0YU2chYiOfEEcaFmuIvsLgA/0AxM48d0DtL5ZLR7Bi9H8AM+KvFdkszHXk651TrKkNEq
         0nWXaidwF+k2vPtZO/mVXM9vE/rgppETyuyyL3qIiGKFnyc963gsBu9NSfStpY22jLtZ
         YRTQokrl2s4ESCu6C2HuZhzuNj0nGLzugfmvpvjFWh3scorFC+Bs3+ygHCGPSUHlgEfT
         eUMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506106; x=1799110906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyN84GnZ998ICz3I84TxqPIwwhfx0RkdVlQrBOBxvTE=;
        b=EkytPg0tY0gAbMzw5epwyeR+IzjhHg/Jp7jESIZP3uPeZIZqjEnlYp8kAsyCD/rxET
         8ZrpXn3mcJbq2l+C3qeijosTM5l0Ze4CeIQ/0hrGtEJmHi4LHiF3I2qMbGV7s9Ssn/75
         1bpEBG16hrDlqHaNoplkgSPnyy6O+i8DnsOrjjO6Fti2+G4gEL+CN5vTmqiBiBM5dXON
         /28lhG0Al8NKPgvokcTN4o5lvcFm4q0ZBOrFO6qBZhZMwvX1BAhZVaIpm7M8uUMPS8+D
         j2sYWl5007hkaFqSpLnbEt1a13aYek2m3ttGS9HNbKKx2RIKP4ka9kuPPTxuBIMy6/CV
         Bv/g==
X-Gm-Message-State: AB4q+uE6hvRl76HbMbGCviLUnxyOxcX0Ku72ZVe24HzBQqIbZlxAwVDR
	9rRJ1O3eG2hF+FRe6U1A7sGzM8/dhiE0Wu/g1ItHqK1KneiYVRgPB1HL
X-Gm-Gg: AZFdTZe/qtZfxvMvTdEKXzIfwpWPFCiAU3OhKQm+dAU44HiSMauvtysCD7BEIlclBbd
	8w32BDZPkIsoSS7c7nSBy4Bg/o2OZsBcyC32HMsscf70b7siROJ54JOc62erOEhE6JkcyfPYf36
	JOsUF6JQu69sMVqLWqmXhsUnU5aX2/EvU42+faRyybcBEBwX6KGPwEsRtLcZzSfsivmYqMLIuau
	r+KUYLbj2NeoCfdH8XCpu7lr7NOMPh2OMXl6Hohq9ZzvRz3xXq35lHDiMQry6MnvUizXMFrtmzf
	upaMtIR55tAyr19bnnhgVjo+RsPIg/N5FvEQ0nxN5EafQUIQAal7Y8C7SQt5bNkMlt/RtJHol3h
	vhszvuM1qZ1oVjsKVExs+DCFfzthcc5BuXMRcuNgvdl+5AB8Tb7Np35Jmg6jpAIhX49hXOS3tKa
	CXC1twG8yhOCeg46EQ6Tuc+UG4jS4VxdZuSrT6ft2Q0lv9OQyddEZUXStFezOPps8VNj2R7+nuO
	fVijDM+13hRR7vJobKjcqINgh8mUdJiqvfm3lZ09Zb6jZEZA9cBH7lpn+JmEZ/PXbsrU/vyAluN
	c+aJZ203hoIV334O7x23g9Ba46w4isayBI3jlCIlAI/QM4GVZaJLv2jqF7HmLXZ/BVQBQH8rVmE
	CTR0fRO6YLCqOeuAOzt/SjyS6RftjGxTt0u3itd+8lnVzfKGoxglP0ude+VugnoUT4TbQCCEQh6
	9FXM+zlN9Ug/VjQyF0KwnkAz1RLHf/yH8qTFVo/ooTvfJ8jPB2xmVsWRSNyo4xF3S1/Xw/VMv0J
	WSm
X-Received: by 2002:a05:6820:55da:10b0:71d:fa62:6ed with SMTP id 006d021491bc7-73ac3c21d41mr13332286eaf.19.1798506105478;
        Mon, 28 Dec 2026 17:01:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:16 -0700
Subject: [PATCH v6 09/25] HSI: omap-ssi: Resume only ports quiesced for a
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-9-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

