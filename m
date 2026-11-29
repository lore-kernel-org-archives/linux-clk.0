Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981030;
	b=dpeEIEgdzhtltCLoY9BJF6jSKevpm5y5uHT15meyX9EP//kYIOMfwsnVAbJm8Lo5uJzJ
	 gSIcisSyBXCULdhZE+4C/dHf7N1yOf8BE04lp8+LYDFrk9ySTVw6wQ8NQ9u5+Aqmmqs4w
	 LFi7IE+LfRCksrE3ptOYSRbYb4ORnFTBxQp+QRHql1C6z9/XSZuk6D+pe7l0bEeUNGPB2
	 hEd7zVWstCA2XIIvIiwE4pYmsL7MampnsyJkWaqW0ZcEe0F/P8FFIPTlqyzNvVYjg7OAo
	 Mbv+6vh5aDsMqVOZmzECjfsyd3smlWQza7YWY1NEkM1nL2QL5kB8TSyoJ5MqG+QcPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
	b=rrFEE85NTyzhX1Nro1fWy8BwBPlcY5W4TFH1BOYLYPseQ7KoR++HgbJPs5RHqVwygWTc
	 ld1SjesjNTq7iNNQnwhxMO+DUX9PojjuBInn6EEFpLhlxEjWb2ECnUn55+pzghewNRQ4F
	 /DgUvnjxSTRw+tIlwtbXQVPh7Amo9PeHSUz27pX53fU8Fn5BsDNMLpFdNM6KV6yVgljD7
	 BwGCLmXR4Fw58g26g+ObRdwL6kLAEO/FACFqBjLytGl32amQC5ZOAX6+sMFiqUCjYQxWb
	 ekQ+xrN1WSXaIMTVmIr4tqFAtocOugnB9ALM3EDclrgipeIGItJedWAfoKUt3YAWUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRbOZnBk;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A415606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A415606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRbOZnBk
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3acd239776cso83358771fa.0
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 11:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981028; x=1796585828; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
        b=PRbOZnBk7SqW3Kp5RpJjZdu/8Pv1PI0ew0vVlGFpdazbKdirNM9hxJ5//6uxk+HK52
         QEd76QALjAgOHRy2hlFaOVYdVBDdPw6DMQVyxnz4mPvItWzWsRwpkEpEuJ6BEJYD+9I2
         uXRdJSOsA2w+UnSHS1r6AJ41ccbtwUCEtS4YOjjL4NW68lAAPpz1tjhXWbDPpyyW17+k
         AaiBvY/swCE4SUFAzG4mihFRb70UnDTms8GeAEWU9G+0+9b91xuPgcWMP2Wk8uc9ps74
         FD0wdFOVHPkWoN41aNSTCCY7mOsV918jpr/6OIwai7kDQevApU4kT3wurSlq2UVVljM9
         7s6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981028; x=1796585828;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
        b=IJ4eEeSDhlclaVLJTOeVh25QeCzQxqLTj00OkhRXF5/WNVQtqMSxtqIDJOhCHe44Pd
         lCwLBfMnno/IsIQrsx/7waaVm6y9aI8jbMlGOSPq/p7PBl1Fe4sd1Ln6aO9sN79uyqHm
         ngJxJUo50OAqevzGlPKXTb1IG4K5z/uVYQAWcOsvNWC2evNcEerCHWgucRKaL3Wn3+ay
         vGiQSbZdFO6XF0O3DG6PQ1UtRh79CeHb7rHRMBIr3JDSehm32uJHaMQcuNK9V8Rhuyj1
         owMXRnME6v8ExTkjGi4/JD/xO67UuKlUmYeo4J+OhT2XFlE+4liDd/M8hh3jl0nhMwqK
         XNVg==
X-Forwarded-Encrypted: i=1; AL+hErHukISHLr/9x0KtgtwEd92qP7qp+T14PYJFUmvuGqf4OmBGGTwHBS7lB3qK0GgRNoGIv17Gi5PJnQE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IEjc4+uCqu1D71wMJW3UExkPBIE8MujU06mc6hVD6IkpdPLWt
	ctgY/q/na5d+ky0XAIiZdIp1GcjV02OPxkQOPFbuVxn1wZEnUdILejpN
X-Gm-Gg: AZFdTZdaHz+5PNobfgAwJX33qshfiRHF2Lv/MGvC0QjAgcmEpMlhoegNF7YfX403Fem
	U+t6jWcKYf752UlsANqVUUlEf9jocltUraNIRm9RbCwDDAPGcXe77lTdut6ZJRKGj5c24vrggcg
	OzuzCdrAl3RWX3odv359PX5DvVUvAF54Sris5NyKfybTb7rU23KFc/xYcApxgxQQvSFMOFIfkby
	YlKA0uoeh21h5g8iHp76pO1btVq11Kdh/m6B1g3JPQn42fhf934Q++Fd94sKi+6P+FRmUmkRNfn
	evW//C1bUNqRFtOfIbLKEK86609VfHccM9zp4JrL09JVBAYuYype4rBclOSeE5hT+tvJH3B+BFy
	xvmwEiJbk0o8TslQp/aJ7PwnqT/xMz/aWGnkcxT3+HFYxrZi0Umx7+gHwLv8CYkQEhmnmmnaT2y
	eIoPR8hJ0yzpAXNALYmOCjL6Z7so8jxdpA5SuwioqWfK3OmHOnQaP0Q8eWtsXjyzolP4DrYLFCT
	xuzR+xbY7k5ZVDqXfSRFSJCnupTPP5Nq93+yGbhHnWruDNoGPplocsHtxMcI1PfDvTgOWCL+n2J
	EKhcy/Poa1r/j5L7Z+F9LmR1O5Hgmg==
X-Received: by 2002:a05:6512:1081:b0:5c1:44ea:cfa6 with SMTP id 2adb3069b0e04-5c1bc7bcc56mr9345757e87.18.1795981027489;
        Sun, 29 Nov 2026 11:37:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:37:07 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: imx: Drop unnecessary i.MX50 IIM clock toggling
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

During early boot, mx50_clocks_init() prepares and enables the IIM gate
to print a fixed silicon revision. If IIM gate registration fails,
imx_check_clocks() logs the error and initialization continues.
clk_prepare() then dereferences the error pointer. If preparation of a
valid gate fails, clk_disable_unprepare() still runs and can warn about
missing enable and prepare references.

Drop both IIM clock calls. The revision helper only prints its
arguments, so it can log the fixed revision without the IIM clock.

Verified by source and diff review,
checkpatch, and an ARM imx_v6_v7_defconfig build of clk-imx5.o.
Runtime or hardware reproduction was not performed.

Fixes: 7a9cc1ad213d ("ARM: imx: add clocking support code for the IMX50 SoC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx5.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
index 9c5f489b3975d..a012971e6dee7 100644
--- a/drivers/clk/imx/clk-imx5.c
+++ b/drivers/clk/imx/clk-imx5.c
@@ -351,9 +351,7 @@ static void __init mx50_clocks_init(struct device_node *np)
 	clk_set_rate(clk[IMX5_CLK_ESDHC_A_PODF], 200000000);
 	clk_set_rate(clk[IMX5_CLK_ESDHC_B_PODF], 200000000);
 
-	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
 	imx_print_silicon_rev("i.MX50", IMX_CHIP_REVISION_1_1);
-	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
 
 	r = clk_round_rate(clk[IMX5_CLK_USBOH3_PER_GATE], 54000000);
 	clk_set_rate(clk[IMX5_CLK_USBOH3_PER_GATE], r);
-- 
2.34.1
