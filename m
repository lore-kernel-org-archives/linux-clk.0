Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980996;
	b=DHU/xrzM58ZYHYHb/BUzig8NsHpwBkeaU9fEaXSrBJN68SsUBBKNJnUKKEZXBtKYfZms
	 absSQKBfPhHjelG9AvyNs0SrumWr7HaaXpSjKIttx8MerF/xSHHFZfEtDn52NzTCch5Iq
	 DPM678k5Rpvj+pWQLSaZWRUKrGlTIoUdHB74oDa1SywosgwNN99cERS8G+EZnJ9exTbDh
	 tfOjT4YumdxyuhFGV1QNgSW2DwMq+6NNAi/GgvZeGPyPblBVnZJURIF29DoOvnLVdX49U
	 ziyoZ2+WAHp3q5/reynrRG1cvfk6JtHX2baVN7M0l2Eentk0h+e08JolDLHMiVHBSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
	b=iSgjD3B4GE0Xsc9jOmH0e7oGYmR90i3WoU241RhQ3CKnofhlISDeutTHp2mdeGOeyD4K
	 hQN9UyW+ssbKScS6EiOipdTOYds2ODKs+lstTW48vec7Ji5OpZH6WhxXWdgKkgxrk+esQ
	 4wlpJuaFjTztyzZ6Fesy8lAkNCf/AB2zADDUGPsTUSlLodHwswywPBa/7rcSHpnto+8oE
	 DKQi6J7VOwVAx8g3b8eo4Dnd0j+iTj1RQsm/TOq+1YIrxNiaPlx2aezL2st3gBlOvOlCM
	 83nmikqyPVpuithX90aItHy9UJL61/Wft4HHO+DRNPhZrAs65RfSrJH2iYHlDC0lqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BudOl5+0;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA2F606A323
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA2F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BudOl5+0
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c14470729eso8704327e87.2
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 11:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980995; x=1796585795; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
        b=BudOl5+0NRj5r2MoJY+U2T5JerwAAybKQYBykPQA4QgR6ddfdiG2v4XnHjpfsLXweV
         /XfuV7FO2vEX+Ol9ddIIUwyp/ZrY16VGeWCz82YY7gD+gJcvkpcM0MpWB9vybRqqVISZ
         bjeaLx7QnfkvqZRYuxXVt647qGDuncY58z+Z6iufw1OiQPTxafCHDkXX4J2q1NPuGMdP
         uQN5333MRL8plQzjZQDRbLue5z51eZTp59kYvk2Hh+8L4uyXYM0/UVKmI2EiAhhvFdhU
         hHqOs88+9YrtOtE/HSXc4GS0CNP/3KPYM6VrnhVDYQVrkA2LDJrr4BRo4HT8F5I3i0k2
         pSmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980995; x=1796585795;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
        b=f6oh6MN87JDHz079bHvFuk0qny+qMUNzbQm93/GT++NjpOZT+7Gc1JVVMtC/0IP3Z4
         JSBEniOaI9pXf0UKNLyfkktNhdK0Qo0KD8AOmebs5PsU5/CqkWm/7Rrg5RXmgE2HKfe+
         jSTrLg7rfu48VlE6AjAgBzur8sbJ0rgFhXf2cosrPM0RMkxVBWR0tFxi5uUXeMIA0gy/
         FPJcwKJrP6wVOMk8w+2IlxPTw1vWgETR70eNET0UuIEBbdtD0zdxggbw4wbBdIGLdSdB
         AdhlyEM3qGVS7VE7aHaSDzXvSqUJYVj47YwjAHUE2Ryhy4YqUtJczjezjLiNwOkeAraW
         55ag==
X-Forwarded-Encrypted: i=1; AL+hErFUC0xbTQ/3FGhGllPFF0dMQtpI7wtoJsOwAdi4JBFi7d81NbFg/G/pbmVYmj/GVCMlKyq4MjDcTBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sgGCiVlgVlrcpw31YrBBbwN1dnLBjYnAvYc0eASQFw7956kXZ
	PVMxriFpVoI0Z/yzToVeP4KLVwVGQzth2NqEEcXm0rbfvFMUPtKdkhmO
X-Gm-Gg: AZFdTZewIb995MHGvjs72fNk+QIF7nOvQlv8JR7giHLwrabKYXWZ6D/R/NAR1pVK1lX
	sy5xYzkHqQuaIkXJbJuDml5WGnW79KmLxG3PQ12XH1a61cenGWVsBboAiJMEZk25PcSWPpkvcoB
	TVLOG6jliDvkglKPzd87unJ5qfqUUMM1517zoHD9h8vn0GGg1bsbaKiphnAiNMS+QbV/JoGZXlR
	jSNoy065aC6hefERJBAaoRURFJTQHtCohwuoAPn9kHWAIvSWPZin7SaKEjPUTS7FIgQQsvYIeLG
	+ZQGPriAdioZjSBciXRqdrR7MbzyvYyaQvE46bw/JdN0MXum+9sPy/ecXgvYWu6eqvghP+toOnK
	Ub0MqgKPyomD9Mio63WUqNJwqTQlbUp52I3xTK4e4UMOKdlww512fZAfRvcdwmDZQ9ed/c2uZtH
	NtAU5pA9a7fYP34RY9CXg8rR7R3uE4YCN6NLWr492jSOlnynO00T25blVClUwsYAia4Z92oRoGx
	ldY9c47SFo/NSsEz/FupKHN+n7S/0eqm8C+BxnVt836miEbybasXduS3zVkB/siE0kScQR1pnmq
	3cF519RvvUr/fAngM3aSsgexLMN1wXxt85rG9AQTzISdH/jOahk=
X-Received: by 2002:a05:6512:2304:b0:5c1:ac60:c69 with SMTP id 2adb3069b0e04-5c1bc80a3f1mr9316800e87.34.1795980994518;
        Sun, 29 Nov 2026 11:36:34 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:36:34 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: imx31: Skip EMI enable if clock registration fails
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034123.2.11447790855133926836.pattern-ext-122.19@gmail.com>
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

EMI gate registration can return an error pointer during early i.MX31
device-tree clock initialization. imx_check_clocks() logs the failure,
then _mx31_clocks_init() passes the error pointer to clk_prepare_enable().
clk_prepare() dereferences the pointer, which can fault before the
clock provider is published.

Check the EMI slot with IS_ERR() before enabling it. Keep the
registration error in the onecell table for provider lookups and retain
the boot-time enable reference when registration succeeds.

Statically traced both registration
paths and built clk-imx31.o with LLVM 19 using ARM imx_v6_v7_defconfig
with SMP disabled and i.MX31 enabled. git diff --check and checkpatch
passed. No runtime or hardware reproduction was performed.

Fixes: 95878cbed895 ("ARM i.MX31: implement clocks using common clock framework")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx31.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/imx/clk-imx31.c b/drivers/clk/imx/clk-imx31.c
index 962eccac63cea..4511abc2bf7d8 100644
--- a/drivers/clk/imx/clk-imx31.c
+++ b/drivers/clk/imx/clk-imx31.c
@@ -115,7 +115,8 @@ static void __init _mx31_clocks_init(void __iomem *base, unsigned long fref)
 	imx_check_clocks(clk, ARRAY_SIZE(clk));
 
 	clk_set_parent(clk[csi], clk[upll]);
-	clk_prepare_enable(clk[emi_gate]);
+	if (!IS_ERR(clk[emi_gate]))
+		clk_prepare_enable(clk[emi_gate]);
 	clk_prepare_enable(clk[iim_gate]);
 	mx31_revision();
 	clk_disable_unprepare(clk[iim_gate]);
-- 
2.34.1
