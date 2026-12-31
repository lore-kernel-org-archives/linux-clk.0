Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678453;
	b=XB1GLMi1DdkRMkO2Dk8TRnZyryRQv6jaQOIgsLRNqkeWuF7D2Hk4LdOkmAYRVJXI8IHA
	 pZHoUIGTu/MwEyIPAE/GuX9kUN2YqBU6JAFAus0gR9Q3FyqEcszbhRSQd428Iu4iV2vpe
	 7yZW4sdkzqIuM6bWSGmfsEiARbEYRAeYo/TVGilX1NeEGZ5a7VD1ERZ+LxCDFIsMpGvky
	 oElV13tvBpDXcKXPHvb6NX11dV74dm+oe7yYjFs45mDN/YILxAYWHD4KxNUkyB87gygOh
	 IqdPBQowNsGyq5EIoodNPEQ3Tw/02qPMCzN9cq8I/hhMMwADJuqUs+z28b4fEE/qQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
	b=1zI75oSYzBICvKmHZ2xwQ2rnMHOQ8QXZlI8YUnMN26YqBk5GPrqB9D0Pro5yAgslpB7l
	 6xuJs0ZK806dxNEpyXeje5d4wVMlHmZqbQDbRnooItwRbNBO7rbU+GV8bm7OMVIScz3g3
	 9uEr84B9MsAPrVZrQ8WDjaB3NHhsUEW8L97/0038RsX53uf/v0E4f4v37wwXywLMyfTOf
	 YoUQjgxImy5waFpqWDaU1FqSHx1uhLmNeGo7pYGE+4AFHNpbtAcH8/x42323V7Fuh4n+e
	 umXU9b/Cp/4bCl5KW7EL6CjErriLcYKD6Gn1ZO1LIkw8OK/odti2KI3OOgszMhKh8Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSGqnSt6;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F39606A6B0
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F39606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSGqnSt6
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57ed36fe509so4031279b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678451; x=1799283251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=WSGqnSt65N4TxB/maE26lsqRTpi3++gFQcU05TPEovj/43N7R7iE0Oyx5dUilf2rlh
         oIHOCW0yE1FEMVlTijJCa5yuY+QzVSmsfZotEfj84cC7vt4XM7N2PPogbM2u5nceaFgD
         /p5cazpilr9G8Ew1B8xm+hJeARHc9SbE9yMXggpmKAEDcu5IdvYYOmYnly6V9Xu6fyKw
         Q+15y/rRCuraiUzp2j32F1iTgU1EPJaWYwbPXthgidytnZfHu59lOEqcV9GOLzQ7JeFt
         cThNvqQTGL343QM+uQ98X7Q7at88UTqkAFF50kSdYFw663+enmZGwyaUa41ATCpuyBiY
         Hi8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678451; x=1799283251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=A2QORXHs/kLycdiDyuCT3GNcaxH4DFMcx+RtYDo+e9rRWshQwCwJxTQgg6rthNbZGg
         wmqyHsxpN+3SaIeMUfrxg7oRRcCf5IfxumwCzm7HPoRmYPXhPS1dqsprK+Napv1Yy9ah
         5/SBMLj1QT2efaUVU4tCBTuVxju5rue619RK6PkHdEJ9XTNxxwPhgZBjmVkIay17eWmx
         X+CRZOqbkCc33Yt36h0j3OwNNKrsxinnRup/QQyPZIclqMg2+F7JayswrQR4Mizp6yRt
         NJ/DHgbhavvW9wdxAGH3bJGU4ZbcFbj7H7SGAmAcqTRE5bI2BuHPjvY9UMsUiTsscwTS
         5mqw==
X-Gm-Message-State: AB4q+uGLLMFqnt50+Ad62XL/cEGqz+lpU2V9v9uOOyAlNC8CBYae/wAD
	eBsk96TZ33ZOsHaAAnUo+9dzQ+V69GwOsb0yg80lY8ec5PdQTGAtTg+H
X-Gm-Gg: AZFdTZfulEIB22C7rgfQbn130yIvFKXCLFsXPUbCYh/ux6Kc3fJPsPPJICyJY+dPOuE
	mq58ATz3IZfOaN02rZxUGabFiN0PxTqhha0gwFMsuc2W3cVZ5liT60kttqTQZFo+KK2XjqTv/6G
	+LONMokLgmA8HCX9GWou6tpqW4mdudrRK4uTFy8DmZCsgME8bV9qYHEBSk7h7F0DtifjQhgk4uB
	KEG/Q+3F+mPmPJmlAhnkQvKH3Ah58HWANFenSfq06iTCtdeFiaXlJgn5UCBG3BaZuBVZnswtQKv
	F5JIlVozDokByrRJG2iVbyE+b2wQsDEFWbhey8hA8JqGiH7LpsHgK4n7QTolMbehQSJqzE93Lsz
	Xl0EloOOe7m0FG2I6Pj9jIOoW2wTGvi4huMLnxUj1KgdNTkj4Rx0X+H37fF5POqgjGa7QLUqybc
	2BhsZc9rACk9knHnvvrgC544Q+wbeE+9Rcheb/WU4f19KNrZMgL35b5Vwzx3bw3/Cc2jx+FN46E
	17DHCX8n09LdzfHXTpjhgrZiJbspOTmGVSqlFCXkIXepellK606+h0T4H/+9n/K252tLZhSj2OU
	TZ58uxoBLZXg3y33BTtdbgxoIFfT4c828C3uAQYqp+XAmo0l8Rat42A5MJ/h+GBTlWBrZMj/MtT
	OzDY862TUt7Zt5wsnv1OLYRi26WNkVLXPjjbfd3XCfX1Ml8xGSAwxsJ+Q7aqtsWPQ3FZfvBRKet
	OS9muy/iriMWSWoQ4g8mwfXA9bJFdxc5TmpUhjlvgbr7PO+sFSNSfCpQBzhpd4GQ0r/krBE50/R
	tc=
X-Received: by 2002:a05:6808:1902:b0:573:fc:19af with SMTP id 5614622812f47-5899d7b2705mr25101201b6e.14.1798678451584;
        Wed, 30 Dec 2026 16:54:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:34 -0700
Subject: [PATCH v7 07/25] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-7-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

