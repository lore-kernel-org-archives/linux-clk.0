Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720115;
	b=lB0wy4S8tFs5fZCh/koLXPZZogvnmU8LKMkkY90sMXDew4X11it01j12cI+n1UH0lByp
	 B+R/ISrm7sRdcNJyD512hnGYqeq2puAkvOjkADrxWyg1Z3DbsQMRV2fPZcfpyw6qyZPNR
	 8ohGXdQQ7Aj7/myBepoE52aFb8xBM50JTYOdHQ6TmHlN0QYYx3KXphYeDbbfBXYq9slIW
	 zD67BvtoAIXPm1qpkUE9f2jrLSQlXvoG14wRKayyZ5Ts1gdlBgkgf8R/pq6N/TS9fM2Nq
	 BOYyqk9era8PhOtQLSWk73+ViY+NqUFyfZcLTTuCf8YmWdSlhKQK6s47I+TqR1tG0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=fUaulOOI7gmHQ4rUNEIiAfghyD5LCgxxTQOUKXwLFpIqX3FJ7Q/d04e2gUwl5eAhpXRI
	 2N8GcXvnbFZSdlAWk+p46Y4I0RrlwuoUPwL/PXjAGhk+GhzylqN42nVqAGhUW2gXXeUq7
	 SK9tBTtwbzwvRUxj78tbRBzRJyAn54kqssNyn2x5ea5NP/YIWAH1tCdKVrIrQE3VWWbYx
	 hEy+WnStL+8lvwzOT9DPMqLSXHSAr5tJZ3TB/pm1ijNXaZz1trxEqAYBb6ialXd1VsfOp
	 i+O9dvYpaodxgNfXFTlK+FzktaO9zU1pUzewrOlQKaTotssRO0EVkmIuPdtshpCpyng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OeE7+Yf;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73415606A696
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73415606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OeE7+Yf
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866146dc791so1193499a34.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720114; x=1798324914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=0OeE7+YfRGwy9dzSOEi+PQ/tYUfuIq8CWewIU9Y3AAxcxwIdv6mXvcG1r07W6/hKqJ
         etOPQWVLUJQgHsI7Efji3i6D/fHb47RdNrPnhfF/BLGDQRikhxCE2DpuDxXrfY4HZDBw
         XjgCnT5PgtR2nWz3Wf1+d8CsCx+KubCbpxs0vFgpzmB3Dg1QuZ3JVnupMGM2/6xCEbj3
         hEMoJoPrdKKi/XIhE1cUd/UtrruFc6R/esVM9pqUAiuTK+nvnEAq9Xcmt3yovrO8JVDO
         sMKa1a/L/OMdt2S6J4XZx6+j0Uh+20pzZaJLy/WVxoIVjpDHc0JN4FX7cGX4JoUZFqE2
         y3zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720114; x=1798324914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=uI+yVjAw2RY1Eq6/fgAmROj8w4FCOSChnnZ2zna4T7lXXoyqLJ6W6JQlH83/IArB3U
         L1tKPnq81y/K3k2EOtmcFqFEWN7R3aSmJ0gw8CZhSrknCJ65Lptx6kEd6zxMeLoQqt+4
         L6VLTgpq7B0vh2Mbab/jlowaFc4suxsxxk36qAx1F/HIMVlN7b46duja4cA3+jtY/Q88
         cnu7ZdgUSnZU/1MyaOaB5iQierMwusHTCvkbV6Lsvmru62WFNye9KtXmUmh1V9fT9D64
         ryEmiZZdharfQp1lz/Njxfp1lTRTHCetcNt4rUWVzS9h0FPImES2kYj/+7519NwZHhDb
         W0tQ==
X-Gm-Message-State: AB4q+uHIlOgzHA1lj59dLyvAr9jeSt5Ue1EfLAxoxe+rtEmTDpi4lmz2
	U+Rmp9vKqpvpxBascoCEMjqkuxMKPgs8moMp+2KnHd16P0k9VOMtcbpB
X-Gm-Gg: AZFdTZf3GZ3VwI+gyAdaUv0HopN7uzquStTTrU58PJgQ10K9tcUvY5QJqjfn88nKonv
	WH/uJgn3AZ3bhuiJUDZFZvE98npkmJhuZtP84yXhGpAffwukI1XMa+AtfkW23dJsgcMJRcBneGX
	7tH0+XMBoJ8K9WvPJHFg56+KYo4TjljY+y9fh1ORUeB+KGzrWHufBHvCM0mXNfV6AF0o/uwr8kT
	PhEyMUwNpVcJM0mCBha0Yf63c8TnXlbLshMwrGuuuP9gdA/lhKdMS9Uuh1TEhfYvynl4Iuke9ur
	YC5arlJXYrrrgl38LXmuQD4phP49aF9WwGJnuO/YubHnNSVghQXcYmayQ7tx5HX8dZXaveyQAMj
	KYy9dsBnnFdkcKVKTe+Mi35ZY5qoa6lL9PWJTTEFp1VnlFTEPJtOn/BF+WVHOTnTZv7ro6IVA6s
	lsw4vq5eGLmmoKqpK2SJECCbaMcTq/pnM1GJQ/R+HnR4y5vyFi/vm++cZcsmf7JvTOEY9Ul1aF+
	IgWt4ogKHzmezlW4Kq8TNPdDPBeOr7ZXG39UUp72FLpo+k1laQKDwAx/OIs5q8SOr2JAPljMtBo
	0K50tPQQSOnbNIOfmzoZ7jl7Zsx6P+q66HfbJrgxIRIotCYcW/ilA/PrPOGCFq2pdy1/QzrDGCO
	7t0c4Nm+dtOKFRz7+gaL2CLtVzvzHPH4oft+28q66Ks/dSi6T9yUjRgRa2Rj9DdEoU1twrbr8mP
	1PI6APvr9FMQvJ4GnXTSl1uj1lBrjSdHj8EbFmKSaNW/2G4XZN3UV4GZtyCXANzYfKEuntGWWar
	Ppo
X-Received: by 2002:a05:6808:c12c:b0:4ea:935e:43d6 with SMTP id 5614622812f47-584cda88588mr3130273b6e.45.1797720114501;
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:38 -0700
Subject: [PATCH v5 07/25] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-7-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

