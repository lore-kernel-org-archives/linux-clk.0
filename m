Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506104;
	b=phXNBpGEef2IaetCydrNOSPBTH2YSGKYp59w34ZjqQz50WEldSaxJDsJnogRx/oADSFU
	 ShWscksaPXVm6rjMeTp76Kbgnqf2i1X8iIGoba/XMC+AoZa97U45dMsemidN6EOQUeruk
	 XPBs1TkDzW/x1o9QMGRpaJsRzz1WSqKn/HOKOOmtzgKCAN/VzkTHxjBX+qZr9YPNIt0Xt
	 e9mrqzGXM+6Cspurj/JYTr7F6JxLzAnsU1OFhHq9yETkDgNnIrlrBBmBpTkHAE4b1PkK8
	 nxSVttk2LtGO1LcYFfngUpyrQP1OIu3vzk8gtQwYyKFKe0HBS4dz6wIqOelYkkExjWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
	b=sjNxC01e4xINjY+4/ufR62qmZPC5WdvknJ6Z/2hX+hz/PCYcZ/igiHUvdX4N/Be5z1rD
	 0JJ1jK8xzo+7y5Gn/6KRbO+OePAU5eUG/1qlxemwcOdz1JTa0ERwA11W+8+0ofbX/ZoOO
	 H6wGyeg+E2JymRB9DrO+TWcOW9i45CAmd2yVH0EdI6034xlOmaMg1tD19bphtIU2BuLmt
	 cVQCN1uTQc9BUNN5DzPWgyVARLZDhweBmU9mktv9XymRUhd+9yK3yYsZkDdM6IK1Cyty6
	 URoCRfE3LeqwypwbmjiT/CIuMB4t+BI/FeJPc0PdrrxD1ATt7SnPBIyC4G24xmPXHwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzcFLxyI;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628D4606A697
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628D4606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzcFLxyI
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-7576cea030fso412105eaf.1
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506103; x=1799110903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=WzcFLxyICQmOMADEP8y6E1wQo4YkdBQ8w13zb5oyQLsUbBr1v5Rql1XSca6oFr8iQS
         HkbRI5h3pcoaxwpbMgB5NCOX0qI1nsGWiqUfvg8p3lRXw7SMogqVVigKfJ3YZRXMFHit
         OAilAKwLkV8r99pkDUKxO5PW8wt3M6L6AhFNRh6n4+yIrrJ0bxNtfIH9dIuRv7FekOol
         HHKgkQCBorD413ZHuMunTRvepqlHViRNtvdJFvycBFAXnKtrI5+k16jr2AYKJca+aYAw
         qEy+mq3Ephpj90rEMFq2hDCkFyBYcgBLTjDUB5kdNjS7sd7qI3ZDTV7n9l3yZdzWiU0Q
         Xuyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506103; x=1799110903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=S6nkSEfB0tYyh9qsrZDFGQtthViX7ujMK31xpBuMRXwsux76HbQfYiK8PrhYsJ3gIa
         R/+M71ZMxowdUFrRFy+lUgdGSLX44SWzP2slyIOSd1FsTKL+G5BcTAFHtYcYLRuv0Lvg
         c+DEq5u51iJET6A0R9Q0yeVWjyuEkeikIuijOsI/yYU9WbK3LSyTUvge5R+Bz8iCQy9t
         55NZw5q7SJGDze43A0xVpAtO0UQNCphSKGYvIa3wbEZPWqvHMg52s+mOxAqgCzDr/Ncs
         /4dv1no2qC4WqzaWQvEXAB3Nvv9BPdiuD9xtBd3lBRyIky1bQqCHEaA56k+BvbYXj2PJ
         4K/A==
X-Gm-Message-State: AB4q+uEA0JRzSSgvar4F0WZ2xcYocFBjSY5eB5qe+yp4EkCZ4leUAPj2
	0wKgi2U5Z8nigHfn/o8twMa56dLX6gh96sTRldJKSgS4tkNhH4QkMTHZ
X-Gm-Gg: AZFdTZemRR8CWnEGbsNUy1k1LzBCbmItk/fbDY+iyk/BEf52O3uL3bF4EyGzL9dBJKU
	f9S0ODbSN2yFlNyjC+QNMAMytkxF6ad2IaKPODPyKCe/gCSmK6dppX1nQWKhc+T/kynezEP0gpR
	kbQZXdXSvin1nctXYEN40kbDjHA51wI6IW1MviejMKkSoXDyj/0WhrDvPiGam+HQFeB76xtp6uA
	wNHi7/JOA9W61yZukJGfZF6aze9NhovGgMq2oOEHfD5IAtO7RFELd1bXZc7M1p740cUZ+5y2FJf
	+CQmiUMWC9tve8RK4MRGwrzidNec7+0upsrRmI9FUJbM1srpNB2y0qFGkNeaTaBCOg+ThBef+Xj
	3q3uEaenW3b/J8cYPmQwr6YbrrM43P0Bkr3LUhEV/uYFxRIP8T6KRhg46QysTv+AG3u/Mj2hiNK
	3zp4GcxT8CZ9rad9wvZlIk+YO4V9oQYCIKjr0pqf6LSPhxE3njAZl/EBmvJD/9LaSsq8cON9uqE
	Y1N9TipuG7aVbln05nsog7OvT9hG63C3A7frJh9HKjSQpO1deIZy314776f/gaemVrovmBp9St7
	QNRpw6P8f84HUacChIhbsEiy/a8MnN1GueVzynfB2Md5pN4sjAXwIz+7MH6Ur8BKUPyioD/Tpui
	S0/HPeq+V2gwKBi+8lY9JhtpghXMr+krBQucliuEU/935bOdCsCM7fd0yVCsvcylpWsrt0CM8wy
	NMBjNmvSUA82vlpf40EzkRR3/iJGDzSN7Q1yjA/U/hc+EKcUxKSFAOfo0ulGqQpt8O2/FgYfP4c
	jtB
X-Received: by 2002:a4a:e914:0:b0:723:7b11:8f87 with SMTP id 006d021491bc7-73ac3e0ed9bmr17857497eaf.19.1798506103445;
        Mon, 28 Dec 2026 17:01:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:14 -0700
Subject: [PATCH v6 07/25] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-7-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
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

