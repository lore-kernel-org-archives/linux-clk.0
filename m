Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383560;
	b=Ii1u9fyhOMd6hn/qUtC/7Hp/WATJQ00Gt7VD9yhKRk84jGZlEvqk+gmTQ0L2+tbU7VjC
	 2J97TohVmy5r/e/LMJpcIYhLZZYBV5YA/6RfiJQhDM93KsPWdcNAg3K5jVR/4f2tGtJHl
	 0/gL9A5PtMYy5e1sZPBwoeN2+4JAx0XemCG3GfymqHhMS/6nhdQhP2uuIUY5EO/scefgZ
	 k/CR/yKletYgaY8iWGaf0LQsgvNmh7bYhCKngqrQ5Tx3GkRhar+AW9JlEUIJBXkRJO+LD
	 xs3lw41yMBmXswXPLu16ys5g/e7bUb229RsnbumtHCICPgTKLrl/1IcUYdLZqZh4zXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=mEZfmN5vaEpA4gRf2cHb9uMEuYUik02R2jaMynLa+qVRPJCX8iGxTfU1TfPZbaIGYn1b
	 L3DAOu4WGAJXR9SP1RbSmXtokjnZaIaQZ+vE51PbX7eL6tZ8/fdKNiicilGNC51UD4DFg
	 MYnSfKjY1gY0yPqLxeb7wsuFvy/8d+eGjxO9KzeOogcDwCFtTqr3vbfPi1ziRBmGy8gpM
	 jbFDatY5GhpHgh8ScmLRwVTmFQGGfq0WyyE8SOGSUjjhC1HVDYg8/F2eAz1kEGR2/w5yS
	 gAogotdGldZZufjRIBQxueDzIQsv8arss5kTR6t63ZIlKKyBjnR7Es/6ol/YQgrkgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmwudKIv;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AA8606A681
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AA8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmwudKIv
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48ed188ee81so742582fac.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383559; x=1797988359; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=kmwudKIvXZu6BCX21sAvRv/JkaCU12L7CZh370ghDe7l41RugUNCbCR7+ej6Odpv4/
         IuRARFblSQtOP90J+pq4GcbXKXjl449ZfadVo8gpdObm9ilt1KbXwc63RWQAtrv1ILlU
         w4EwdRj3zmEWYFoMzeyRO2jfwlv4NtfIfDXGCSGnmOVMoUzAYUrrVyD0nM6bjsUifv38
         qqLRlqAktjy7zMxRNFXbQ1kEwMcguYOv91ymXWPoeLaXV+DuEPofxTX7HjYNY61CL1gg
         hlM062OtoT2K6GQXRa4BO2nJb39Ri2EancNZRA+noM7ZBbZsZ0DZKjjyUh+GJssjIAIy
         918g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383559; x=1797988359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=bEIuQIX9cflQK3gMVLXRVvbenhOHYuZM0k5hAio8pyJNTCsQUDoB56pWyZeYmOs7Q5
         +QtriW2MqyVMAf+zcHsHXndtjQuHhv0Uvg93lDDa3jAU7/Jcpt9ww1r7zh6vEx5evjCV
         g1Bk9h0Njj9GaXfLktxaaWpIeYhoI8V3hDT/6kHQ8EacJnWq7HO9mdrdxU07hy4fQbbb
         j6rYOI8Cx1zZpy1tDBCL7Aof2qvsIxNNKHzuZKp6/LZ5r22dV/yA9/g+BlMEdO39Fuj0
         nXqbehKInx+xScfR8YckEKE1s6uZwEuRU+sRyZ6ejquOJnz7TjmxJ9cbBeIA3pwByTsF
         qM7Q==
X-Gm-Message-State: AB4q+uE6EXPSpUaFu3WmIKEbRAwGizYxOsrwzjcH5WT//mtgBdhmj6dE
	AeYVTRGWAmi5FXkeQhzEXumHw/tkAAbTuWCBMZKlvfGysfmFucxUwnbp
X-Gm-Gg: AZFdTZeY+9stQ5eevbxvke3P+QT2BKVLjP0QKhKD+ILWROKJYFq1lnWizhjU9j4e/bY
	VAGUb4HpfuGi+AVSk3mf9GfpGaLiZOywvzQm0HePR6EZrziYUzW9Kou2tanqFRjuqbWWv+L7MmE
	p977PNNG5ws/xrAkwSptt242Dvx1/DVrjezvmvvwSOgPkBgDee0fOitdSFVS+HAG1GPNs/jumuq
	xtBQrwkJmhMoUUOQaCJaQaix47e1N+3E0s5PYVJ2QEMG7W8/uV4XJUeQs1PR8LcrraM6+xiY32R
	+SwJikWNEAbHRAXi8CrNpRtcpGwUX+wy6D513L/0kYjOjazr2PIpGc3Pjumietqw6ODlbxgvu5e
	GQnkmVh2km1r5hFxWcf2P7PSo+ZhBqis1Nw0zW9HfyUn0KjsTxigWMgTnhy/geQs7QnXqZnYgZy
	/AmKGZk3lM6y0a+FJHTn+ryHRJ4H1bvNvgLNG2GbQTJLtx7+ucK7H33PIieaF0GeMaDP7/zNVR7
	UBPb79MXPIJGvkFN0uXlok+IlpPCQzGos4GjA4suvl4Aow67qjgY/Q+9kXd7PvRVMdDfvvpTDu3
	TAeZuky8dSSaA+MYKrN9ZH2cGC5XQFDH88olLTIMOx2uIhO6+aCGRKKRjNFVWX07zAHEQiBseT4
	KzJ/mBK/23qv+is7JWVEYH7SKCvNfaSjdnmI3FFAtES81mSCmc0vxl9bgzFxVSoeIkf2psUxQ/E
	WVm4OtVMrU2nCOi9xlbTwUEW31adQQ3JzgdKH4GhgZIoE0WdJJxat/t6HamYxEZ3Ufx1ZkKcu0Z
	jA=
X-Received: by 2002:a05:6871:c301:b0:475:e2e9:4f4b with SMTP id 586e51a60fabf-5092264dfb0mr848783fac.25.1797383558931;
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:18 -0700
Subject: [PATCH v4 07/20] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-7-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev

A veto before the UART disables TX and RX still delivers ABORT to its
notifier. Resetting the FIFOs then can discard queued characters even
though neither the port nor its clock changed.

Record the change after checking the baud rate, and only reset for an
abort that matches it. A provider reparent still updates the divisors,
but does not restart I/O disabled for an enclosing clock change.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/xilinx_uartps.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xilinx_uartps.c
index e8c4b1fa7658..723f38d2e6ce 100644
--- a/drivers/tty/serial/xilinx_uartps.c
+++ b/drivers/tty/serial/xilinx_uartps.c
@@ -191,6 +191,7 @@ MODULE_PARM_DESC(rx_timeout, "Rx timeout, 1-255");
  * @pclk:		APB clock
  * @baud:		Current baud rate
  * @clk_rate_change_nb:	Notifier block for clock changes
+ * @clk_guard:		Clock change for which TX and RX were disabled
  * @quirks:		Flags for RXBS support.
  * @cts_override:	Modem control state override
  * @gpiod_rts:		Pointer to the gpio descriptor
@@ -204,6 +205,7 @@ struct cdns_uart {
 	struct clk		*pclk;
 	unsigned int		baud;
 	struct notifier_block	clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
 	u32			quirks;
 	bool cts_override;
 	struct gpio_desc	*gpiod_rts;
@@ -608,6 +610,12 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 	struct cdns_uart *cdns_uart = to_cdns_uart(nb);
 	unsigned long flags;
 
+	if (event == ABORT_RATE_CHANGE &&
+	    !clk_notifier_complete(&cdns_uart->clk_guard, ndata))
+		return NOTIFY_DONE;
+	if (event == POST_RATE_CHANGE)
+		clk_notifier_complete(&cdns_uart->clk_guard, ndata);
+
 	port = cdns_uart->port;
 	if (port->suspended)
 		return NOTIFY_OK;
@@ -628,6 +636,9 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 			return NOTIFY_BAD;
 		}
 
+		if (!clk_notifier_prepare(&cdns_uart->clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		uart_port_lock_irqsave(cdns_uart->port, &flags);
 
 		/* Disable the TX and RX to set baud rate */
@@ -652,6 +663,11 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 
 		cdns_uart->baud = cdns_uart_set_baud_rate(cdns_uart->port,
 				cdns_uart->baud);
+		/* A provider reparent must not restart an enclosing change's I/O. */
+		if (clk_notifier_is_prepared(&cdns_uart->clk_guard, ndata)) {
+			uart_port_unlock_irqrestore(cdns_uart->port, flags);
+			return NOTIFY_OK;
+		}
 		fallthrough;
 	case ABORT_RATE_CHANGE:
 		if (!locked)

-- 
2.53.0

