Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807535;
	b=aiStQ1X3cIYF8vzo4oxuDpxj0008N5pTpLPKYXkaEQcNpb6ePxuWtpFBWAcmh5FuENEk
	 SvTz50b1z+mdw5Z1ippYQA/hLArZFahtrBHs/99AzhdRtIY9GOi4PCXnHsahSRAsHQCbf
	 8SEwUgfDs7xNCL5hooRr67jqmq9NGz/2OwIKjEB20s38z31V/ORpJYoGduQ9hFCnSJtu7
	 68F2lMjAephSXXxz7YsMfFNmpmyMvMIHZMg3vLWe8ueaRlv+OKzpvHAAOQXV7X1BUyE3e
	 w/L8qavhu8ST2FFPtPqaI4G/gEti4OwOxabtNrthQIFAQDY8QyxQXb/tw8CefnM4zlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OL9n/DAq8zC0qRyuGHtMMpKQetgSjgQLli3zPcUj/n8=;
	b=jM8TLSRr2RDSrtOAXJYK8UpNEa8S48/NkbYdMh4G0sdHxfhoRQOoJY7Atu8dj9iW7W2q
	 U8DFd9AtbwRwWN7JfTcHWlsmUUYx6evxe1X3zUuNTFlKxgn2na85MTLae9oA1A09hWMhd
	 uQIsYVASh2kiovqALcKIDDmukMV9hvKajJPX/8cf+J4eEk8tCrBniRA4qlILs/5kvg8Og
	 UZ/PwHlW6i61/Xzt8F9+myGVvEpXewt6EbI2zUBbSKxGZZETQvVl/elKcK1+SNDhg/mwf
	 5qsuoY6kPCYsxaENsFLH6Ieb9cEQ1KB1LksAspucgoEhHZpr54WVu7QZtcL9dkCXc8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbcYNVps;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20576606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20576606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbcYNVps
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1842801a12.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807534; x=1798412334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OL9n/DAq8zC0qRyuGHtMMpKQetgSjgQLli3zPcUj/n8=;
        b=TbcYNVps3H1fGqJyixHq+B3EXUKTIuTDFK3mZpBmj1d+vbTaOuF0b5ZNqiBksbMXkV
         YCK9NnKnObDXdkRWfjx1CPsvYCe6kprbpmUXl/Abm+W2gRZqyi+LxjP8Y9WAZCEuwaU8
         tRRYqGbSP7eJmxbHS3X3cBV1Jo5StsUwfg2NlVeuSvoeC6w6F+qvTGotPFyvtrGh+bAO
         jWninNSoF0kFXjSUqDlVkAgaIJ14hfr0Zx9yOQffh0pBKv+uSaAGOYMvEzq+KOPUSHG+
         YFO9p7KCAPxS5CVOnVkE9QIqQ3D25M/YNUuu8DJMbej1qL4PP61QVodpkrmFglYniekE
         lDIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807534; x=1798412334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OL9n/DAq8zC0qRyuGHtMMpKQetgSjgQLli3zPcUj/n8=;
        b=tzqgNy98+UcHi66fD+VNqxSJF1unaqtoTvPR2SvDB94r2PgL+6rT9PdeekYwJ3HlkR
         Je+9ScU1x462YjBfNMzhhUbesCVHgQC8KSlRk/ZuuA4WWRjatDyUUhgj1DTuYuNAOQ3/
         ZfRreqOTJRPbfUFuxr8TU/510C3AWUOGKEdxA6YiXvs5tcD0tf10jRgzDTmRF+v07OVF
         CCPTLrynsKDvlrvC4qd5B/SKookzQGAV2I6exQWydYuFRBnP7v6XaRLMfK+gztARezGy
         HY5AmnV40C7G2YwnoB/dC/6i6g4Cw+Y50ylbXdolMZc1a8dZ+p3dHpZMNPtyuGPdOGaq
         vK6g==
X-Forwarded-Encrypted: i=1; AL+hErEnGDa+/rQ06aHTC/h5nJy3QbDl1olY+iQWYy9aXPxZFDkzKGKKx4JixgzCRIJVJn4MrjXgfH2DOrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIUVZtB+iCoJsv63KHPOFwIZkjzHDyCDPvvUPi7DLTMgJPCSD1
	nYY1T7JzJUR8R9V7urTu/ZJH/iwz/ljtCylu38rmCsPH5TsYqpiKBwRPSNxdRg==
X-Gm-Gg: AZFdTZePg0LQdBCMLJEhgR6E06ZgnB0RdMZIKx/3PfmemTEti5nmuy/a92caARAhNXd
	8tasO5iwKAtV+Y62P8qbb7RrjXIMIa8SIf8c1ZK6ze1FdzcH/cIDjzS7zFC+n5ga4fl3r0INDcA
	q/0nZr7D436azCsHNXMYoKnRUjK3SWY2kTg90L2Xki5p+pSF+9SFVDfZugp8ZqSHre5kJxy9C1r
	jJcxGlZA1qgInGyypIa1LBAhpR7qBLYaZUmiqHjkLG0rMJfjvAmQS3nnBAFYCE1WRti/XXGU3ue
	ja+g1W0VYSl6FVHBRJ6PUbAwEo1OSOTfDyZzvq72baBnNDwfgNcqdi43VxA7bEiuflzYRy2Ws/7
	UOGzPzvnLLo8ezkPkWXpy9IIohzRAl+a8SPKnDtzvnJ5ZVB5oayPKNARNE3QDjoekrd4CQtvrVA
	3+r8uci0bBWKfX9JtWfA2u4wfMymsRaMfFhrYhKGtHCdg/1tCaoQCl+AjSnQRzkYG6/2pQfDUGQ
	Q4rNFOAFIxWH03u/Cm3iLZcG5h/C7jJsGnEGjQlVNCtXKHL++n7p5CTK49m6xpfkLYWRZ+KF9wY
	A1vWOw1o+bRS88YR+p2wjTvyoiw9V923v/lFecZXO3TAj8647f0e9yQF5TelNddNpYa1gO17lRN
	uQ0FBuZdQooTXm1Y/k8tOIG7VXz9R2MJd40Jjn3IOgR4KLvLuJ7x3CuWKBgRxd3Kxz2h8JUtYDg
	tLnLCDfpVnovS+GimR3S4xG+m6lWTK974X5b88YCWtNEq1zp8mqy3n8Wy3UEDv
X-Received: by 2002:a17:90b:4fcd:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b9b69002e9mr3977226a91.13.1797807534380;
        Sun, 20 Dec 2026 14:58:54 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 3/4] clk: mvebu: unregister the CPU clocks before freeing them on error
Date: Sun, 20 Dec 2026 14:58:38 -0800
Message-ID: <20261220225839.275525-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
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

When allocating a name or registering a CPU clock fails,
of_cpu_clk_setup() frees the cpuclk[] array and the names of the clocks
it has already registered, but leaves those clocks registered. The
clock framework keeps pointing to the freed clk_hw and names.

Unregister the clocks registered so far before freeing their memory.
clk_unregister() ignores the NULL entries of clocks that were never
registered.

Fixes: ab8ba01b3fe5 ("clk: mvebu: add armada-370-xp CPU specific clocks")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/clk-cpu.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/mvebu/clk-cpu.c b/drivers/clk/mvebu/clk-cpu.c
index 57e3768053d6..0565a7a419ba 100644
--- a/drivers/clk/mvebu/clk-cpu.c
+++ b/drivers/clk/mvebu/clk-cpu.c
@@ -226,9 +226,11 @@ static void __init of_cpu_clk_setup(struct device_node *node)
 
 	return;
 bail_out:
-	kfree(clks);
-	while(ncpus--)
+	while (ncpus--) {
+		clk_unregister(clks[ncpus]);
 		kfree(cpuclk[ncpus].clk_name);
+	}
+	kfree(clks);
 clks_out:
 	kfree(cpuclk);
 cpuclk_out:
-- 
2.56.1

