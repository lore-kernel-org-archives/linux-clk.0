Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214658;
	b=rArQAJs6CH1+CsTUEiDt6k5SPqpjNkADdYG3GvhGG2sqCOijttAtBQYJ3cxXHIIxrvep
	 9fgq8VwTrUe0UPPv3RkIM7atqY+8qDXThP9mLy2113A7MBrP5dKLFseZ8d4ZOmO+Mq1XA
	 qYopT4/+RX7l81PYrDN35Y102XBd9L5HLvbC5XbzBlOedemv3MorVBCRy/ZJ/sCcGaQpQ
	 vcYkS0I0miebFSH+IepgZE6nJbXq6xWKZ4Baq9veqTsXrD/xYabjIjnBytBp/VVwJOAk3
	 wnMZsAFP49K/2oWyvY8NUcy2wgKLHL19tNnqsGDjg5cQx7YEkyxZPiIQBiDhU5SoRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=EKvCYdan62j1SKy3DLDJkOCZl2YB/HZnq0PL6a1zcsp5KCnS1R1ywKxzUFCPGFlskp8q
	 xNNydRLNRlA5B8T6RDj+6BDWRrf/g0sxT4EgOVPyPaODkNGsYpelZC62dWlzQG7Zdctym
	 xgHilJqZIRkT2/JNPp5thILkXz645YxrHC2RKQd+f6inI99iaUKRxvSd3pRxD/ziQrLXg
	 cR0UDlsdzHpgNHzhwksIxXnRHeFd3+MD/61MX69QijqkICW7/fGbmi7UEriRH3mGc2euu
	 ZH9rgbqwv5M8PIH+waNIeDxSdDrsL3Oab2l9lnrNyxa1pVaoeknCisuG8ubRVymcKFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ra/smbTR";
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E98606A691
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E98606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra/smbTR
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-53dbe9b8d6eso1981336b6e.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214657; x=1797819457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=Ra/smbTRVSdwuH5wzqLOunLbaN16bldE8CmbDUFohebbZWEOzDYZHUcC9c5dTc32l0
         cycWLw4y00mzz6+83I7a7GLf3pWJfw7yc1in8VS0X1aSh/nG+BPwzB5rxkfJ1QjaHtXx
         byxmopOsv0xxOPUqVCLLK7N3/9D0SdJpnRML+TiZ1Qi3MFk99KkAObwiHTAkSCMrUkn8
         a0chcJ6q6pVwE3eP9sGGipvFce+oE3S31VbEw/b+D6RmGUmkD9U53HZRY5jUwmi93MBm
         YgzM0ASp3l8Gjs3pPKInm06/A/7FyN72hsUdlEAxkZ3Lh2AzI7e+rGEb3RMzO5T/Eg6S
         tuoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214657; x=1797819457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=bJ921/eHUiWfGtiuTOcjBe+5ZMA9hVRPKrN0RWXTuMjlxE93hSiTLrZZfYcpb7Njxu
         vGkYgS+dNBpfZuMOAqJi9o4jrOZXo6Ccx5PMa0nIM7gB47zm8FTmN2FhRZKj0tZBKMaj
         SBFxarxjmD1yFDahzFEEQ6eQrIBrpu9qJaxgCR/qgAOEIeyxOehxTQ3N4YVMIHudJPPW
         T4WTrPJrMuseo6TjPrHIxT94iqcYp3gsMM0UiAl1t+9BNNR9zjPwwffmDXm1Gp1GNrrG
         JphppC6e1AgRaazrzV5pYeF+kgGXd5GW+sfqrBpdHUTTaDLEVeRUYt/s93wnZkULL1Wp
         bCBw==
X-Gm-Message-State: APuU4Z9bMdk1ETQs5F+TsoS1fo71sdPjRPrhCOgYBBVttp+neKGYuWNw
	ZH8hPgCXtbMqBGbNXp5w5dxFDZOl0aJFhArdMAcVz9b4bDRknsgANuQC
X-Gm-Gg: AZFdTZdTcDk9gPwtupp38s6dyadzGAGxV148cge/yd2yxFj9zOg9FD3tWPEp3eGO7dN
	oQ0ZfhVm+YFHfR/q20bLNCPmiU9+MO4ownmroSrfBcmUwl/0bi/U2q/E8dennjRRBRoQzyrEVtK
	XuxaRH16cUHKi6nR2ATsVQgWC6yZkgqae5Wk9loRR/qY3k96iDU9FPwwSXl35Gqfe8NSf7V45lE
	3tQxhEzhR31tdXR+lYNdiQF9OScb35yskqdURHzydYGN6xzpRRQUQ4BLAFYua2jIutjfdcYrZmU
	af3hgDEVvUA8WB0nxrG6rF8XBoJdyJCG9elTDwc40oiSKlPnA6HEsK6W6FYeoO2D3iKrIbxCq0u
	0CgGSxRQzIEHK/rujTVt+ZsUQ5UWO1tYkCoHJQUCcJH2oGKqB609lg3h4pLtC8hGfLgaSyZCVyR
	AmLjWOlOTyQgZH/noC7P4De1XrzaQyn2n02vWxEacS3wIl9F1/2U9+dz4Gxx80o7cRQep5S1Kdh
	pMjFgWpaxojKxBS1PIMwTcbtPXiGDcsigUHtUfDqVb/HILR4lIgwe2D9/whSm7sixYZvPSHYZvs
	v1WUzCPvHQVRGjBhARgCJ5d5mxfwKhDF9YSHJjNg25EUPLBrtUerqNlPU71wvUU+sozXUOL1pKj
	BN9IZhNNRZwgIqVmoOKmh6qGrkMfH+ScELU3Hd+RxnB8WTbVN7wmMNKKxVQh5A+GzyJpm4E3n4P
	PlO2ro/zwGzIJqqnwGiBQnM7e4hnJPZIvzn6CW9J0c4+qC+hnJrG7rRs7lrpvHRpegiWA5kOWT+
	/0=
X-Received: by 2002:a05:6808:660e:b0:56a:dc07:f21a with SMTP id 5614622812f47-57fe1d85469mr6550155b6e.30.1797214656733;
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:06 -0700
Subject: [PATCH v3 07/19] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-7-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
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

