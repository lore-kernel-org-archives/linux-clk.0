Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383565;
	b=DybUBshhwrvkcxHwzTsN3ZXCbhXHZf9okVwP6+nWQpfqyG0616MG4kR5SBPZA/zs6wBz
	 pdKPwp1CTZHESucGWk+OXY3ayihWFFy8xw7h48xhaJULgqAuwowteKlNPtB4qaxpRramT
	 5lLSI3LHTjcLi01KjCDzJG4wO02D8FDjoABm8pbPV8eHTgSNrNJS732vXR/klCT7msCHD
	 aQh2q32GSNZVOGfNZeiWVf6iWd3mNudNltjhAqHUz/mouefTi+lwD69FJq/QMXLJ5iDhe
	 58pt393MAOys90aQjPY/3ylcJgNzNnOqTkD8oesapZrHXxregEOO6C8n+u1e2dUh/bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
	b=4VlPNZWCvmYwegIvdm8rD0ziQG9otuRdclGLRkdO5Jfw20NmutziK6/4E/E2Hob85vmF
	 CcQOZGFjhdLPbj+W0mgSfMsOkSm/WI9ROqaJd0RLlJ2JChptxfP/XF9lW6jcLiFNfWgCv
	 Wf2BK+BgjhdBPaFUm2Yccszk4MJbK1+/yPm+ZV2OPJDzkAm3nQAxdkSHAI/8eGIAMuiKb
	 oQ0x2PtgZShQiSweeWvRCyOfF+8PVLgnTmNJY4rnL7vCFcSHmkpKHLeQ1ZPBE2f/rfCaz
	 Xq6bE2tZvWsbC4h9VpyKXzvjfl6ZQABOsYbryHbDe/oRI6fb9oqwqqdzPRA3w+Ptn1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AkpSOL;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54DB606A680
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54DB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AkpSOL
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so598659fac.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383564; x=1797988364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=k7AkpSOL/kfyilZ/tVS9UbuVQpyukZop7iqnMttLEMYtwBHPUQf3onDK3gS1GSqPce
         vj2Wfca4pe/aEi+YMFEtXgJzgV4FJsNydWHYgcNwWt6s2y74xe2FjTh3m35KJJ/bb+oI
         iOYzFaccJPQRof3qS5NvGUmNmaHU+oYk8tf3oEEjokZ3cWlZ3h1OQ1klHeWCLYXmRcyJ
         HEF1eSEVOmnS6t5eUa0FjsxpvesCYcvwhTIB0c/UZKKphmNppQreFITuKt83P9tWyvcW
         7jE03l4mbqc6Zkz7Cmjn1YdTswmfFmB8gqa3nwLLr/wPZILRfKnzFw39gv0paZMZm0fc
         RQOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383564; x=1797988364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=EfyNhYS7AqwNBoziWgruk6Udk+IRQoLRvYah28bdTYclOlnsxdCDitOyph5X0FJXF9
         l7izsfr4uKSXC5Q3iBBtTrhZ+VzdHEMdxSm72YP1FSlIUyDf1+6UoQFZg0EBRw8wh8lg
         SFEbY/11F2nxS1RNoW2mn0lalhop7EPtmp2GU1zVJMGbSb9poiDUjaQHKyWxB76gfDlw
         pmpyyAKuR//7NSjEBaPG2gZmS28w1+wZQjoTF9XBLMMfs/53LdD3pXuuJJO5rx5f5gZG
         PrvSp61hd2Ix2VxnmPiaJeYCGeLi65t5o2j6NpzRL495MmqJrRQOAeTxM1mxLYyjKe5s
         NvxA==
X-Gm-Message-State: AB4q+uHdTmD/Ldrkla2JihnXl06jTvnGjfHYJDE/k7N/i8l51ldrOq6G
	3iPL1t+PukfApAF80YPXcpixOoOccx7yqdbOt7Hl7z0nexw122VknTry
X-Gm-Gg: AZFdTZdQusCDzdzMA0UnC+ZYWaPOrboYWKHW999khki4msqiXCq1rCYBkVQ1qRIRRWv
	19Rpx4EWPdXRk8aUHvD9bITtl0lCBOFVHzhrO6ryjp2NhcuuemFmzqCPiL8mEamgo9llOEZIDz7
	sf/hW6Y2zac9AgNH7eAMIf50S4Ocrhtz2ZCvfxmtdE3fZJgGwbYJTUWOrHEESsZuw7+0POfO/nM
	mlRUXQSdajGzo6ezeKEMaCFAOyIytZTsQXYA/5LaHHalUihch2ZeS7WMihkpS2HnuqqVODPumht
	eGj/sJV+GSuh4+0TnWWZKiVVeDTIL55WVHgY4037ir4GzJ2NRsYeMxomjdkgtk95zWvfSSTKaa+
	VMuL11wHSmkl/0wPWRB0YdOpSaluOiGjVvHhc+JLiktZGDlmYsfsgyNjc5gqv6/b7IwTaBPYU2y
	0QNfG5xF9Sf1Vb+Bhar1EXj+hqqh792W4MpYTG/7xjWdrn21PiPjKUx320mjnW1YFLtH3056wki
	OoeCFtH1D4zt86vfpakWA/DsDCuhjq2d5La+PnUnzRP3Nl/buAba9u4viKjYCBqAq3Tcavggaef
	NVcnzPhtuGRhTIQYIzGFV8gQxNZcbytbqBmCbrS/mojopP10cxf+/KoID1W+r36zqtXGhudQJbp
	qYtAMCxHVW6nS8gU84bZhwTx5G5Ju9aaC2UPzYdmo39c+BkGZiR0SPBEhR8aEgGO8tcQ/jZ1gqE
	VWfON06ZpGXADDiDhACcUsYi3LK9crIfmQf51UHXWwUBQvMcNiOUdP1XNgmR9AM/Hux7u9cjW4U
	Uo=
X-Received: by 2002:a05:6870:1f14:b0:4db:9ac0:f2bd with SMTP id 586e51a60fabf-50921098807mr919534fac.4.1797383563858;
        Tue, 15 Dec 2026 17:12:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:20 -0700
Subject: [PATCH v4 09/20] HSI: omap-ssi: Resume only ports quiesced for a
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-9-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

