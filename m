Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567002;
	b=wsNAIAcy/tlZVuCGzWL/jzar/ATjLcOCf1zTsP3yMwEvIlO0R+cKz4+UX3ViCBYHSrdC
	 agwv0o4I7j+TAUSx48ujTLCGskDdLZooMXDhjx/ligDNKgTMUIZ/sqz9oBZwJcWWRXMu2
	 S+Vmh9Sl4R05OXZJZ2vQPFGluD2PMMnVwg5yIwlJRb8kO2seX4MamdHfcMBd3BdcVtYI7
	 5SfVsNmAsmtPQrJkJj6e+5pIr8vZFv1+hfKA1Joe5R+yl67TuuA15kxHv8B2AZc3mxCsq
	 ozUuf//LoDtT+BKaGoAMJmpOs38Buw8mx9NA0kTvUVUxyJWjIO0/CCDolSoiLYQKhrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
	b=nnMocdPkZJD9z9E8vtu20wWuNmz/ZlesRcDDpk15dtiEkGKm0xUhOFGwgpq3MA/5dpdJ
	 8EzuFjPf+myjoztMrhrxIyKR2Ma6b1Gn1F8tPipc9wbWGv7QDMoyIXuLvMf2kiYISyiLW
	 JEVBt6h5rQYKwI61MxCGeGdodBa/P0roTOxkVXIaZ7ViQuwWpUtGSUNlnHTCPhAO0BA1r
	 d35FsIBYBVmGjlIxIXJJFas/esC1IgUmH3L+jvm7DYQ5KYC3p3bFkPJGnPCfp00RL7r1x
	 MRxvWVtf4RUxgynzu2E9NTvNAPETJ9Kq08nvY08DcJghF5LufXCDqxZDxm9sr7/TfYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daUqbc2O;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7ED1606A32C
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7ED1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daUqbc2O
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8479f46ecd8so612111a34.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567001; x=1798171801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
        b=daUqbc2OPFIk27ISfSGSfMgN5ZB0mgG6ysGEu+pXlMQDW0+OwwlavCA9W62EA9iC8Y
         DizedfGlOqVRhQpf5gS3wo2Nv3hvvSlbTZCUC1xRL86O7ZZr2YDuKC3XMriXUznoBph6
         VBaXJeAIzK14XrqZz+vxnyyf/KJR5err4+FiNH2gUciF+ie10B8Ojmo1D0voW2ZT4oPF
         cM+C4yZqMpAn7GyXaii+pWUsvKEf/Of7wmdiAteFisBtml/ROHupk74WQ+kqJHP3Hgxp
         626STqdl0snVwnSf+LZgVQutz6hDJgCzQdsk/MEgJyTlKzwrG2c57Y/dnKfIUdcH0wAt
         P2aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567001; x=1798171801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
        b=Oe/CqJGt3wMiPxY6k23t9T9dsZt4+Mskpf7Ggym/hcNjV3eHPIw9S5gcB8AgCAVR9k
         q92ZIO9WRObFjCD8d7sVglY6St2jTaw7R15jRuhbA8uM8SkL7k8ZNrwou6NC0t8uB4LU
         CbeJm3i15YDlBGcYrSYJ3NEwJwzASQiDdGp5C5TGzAgNQrFV2thxfX0eqXfqem/pwl7o
         jmBXDwVAP/i1stsm//5C8stVhkOxPoHeOwCbAerUfTZhDXuTfcZB2Z1E+8Iae4PZuXz+
         H7Yogj0PrJvZBKC1j/FBo9h2Ds2EfMcaVLRdPUWSJMR/wsVnmziX9dnk5tbREdJEs0Bz
         4T9Q==
X-Forwarded-Encrypted: i=1; AL+hErEmetoABISlOXSMP8nVJlZUxJADtYUqTiOkB6QxhR3nlwrw7dd9Qx/OFFo3e/P8UwyxNfGl5s7hVsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr9XuugntMHdMKzYgcYgne4JssnbRJaXqoHvPbIVOO4L9RFjRl
	tTQVNuuAyYc2zmMhHRoagMB1iaNcPqjkVSA2NtznZasItLb7oyqPGM2k
X-Gm-Gg: AZFdTZf04wUckheO1JrFXQOYOJVWp9aF794buzVuTM1Nb0V6GD3jMXA7Tn4nF6Rvu7U
	AfhsmQAfiFEIy0usxvYPQSoPALgNSJYniAsJq9lj9KMiX4+TZngiwHEqkhFwWR3s2e2Cu4K6mKU
	61QbZo8h0D8d6/C/J2+N1n5SfrlugcE79kb+HX+BcJ4CSI/7T1xya5+ecEBJY01mrOw6/n+975y
	MdoWBgSWxvFwatUIGfEbWY9NyJefkqSmXzkliqACiwuVreKiuinAi1W0DYEcfhFiwixPnAtOD+t
	rXgjMz6ar+jJVv/NRbjF8mBLrPrM8hPkj9j6cF0SHXsTHHIw6M2VNyYtXIaN59295toMx1Icdah
	g+KekTaeSlgKMHjYyUGdtphFW0JsVO9B0o/0Sfd9DcMRyuvTnGmJr3NehVjaA66h9udpLaBmKif
	1DVTBFqJWKt/BH6PuumXkPlw9KXKdJIpdMzwFIvFgqM92ig1eqdD5RbjyOZmu8ktWlz666mNmYr
	s6HSaz+4qtQhGHSerg/b7dxDuk1fJCYNym4q3djK+LCM67e92FhfLXA78/v9Zqu3nK3XDYigKGu
	Z7EPdLdzzqL1wnZJJULjQO+GRlh9bL2nNORhAfU5dox9OAAS2rLwhXMcBrobfh3pRgfF6ZgQKG+
	IqLLbd5vN0qrNHjzW8wvqlPpMgNO2rC47ltymDjn2Lq9hq9JJlD0JEWJLQxYAP1jP780viQWD7g
	i/AQG/jxv1rDfy
X-Received: by 2002:a05:6808:2385:b0:580:761b:dd85 with SMTP id 5614622812f47-5826f2a54b8mr3549033b6e.8.1797567000770;
        Thu, 17 Dec 2026 20:10:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 6/7] clk: ti: omap4: Put the clocks used for the DPLL setup
Date: Fri, 18 Dec 2026 04:09:24 +0000
Message-ID: <20261218040941.1617552-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

omap4xxx_dt_clk_init() looks up four clocks with clk_get_sys() to set
up the USB and ABE DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP4 boot leaves four of them behind.

Put each clock once it has been used. dpll_abe_ck is only used if the
reparenting before it worked, so a failed lookup is not caught there;
skip the put for an error pointer, which clk_put() would warn about.

Fixes: 21876ea566fe ("CLK: TI: add omap4 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-44xx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/ti/clk-44xx.c b/drivers/clk/ti/clk-44xx.c
index 9b2824ed785b..89f2efeaefb5 100644
--- a/drivers/clk/ti/clk-44xx.c
+++ b/drivers/clk/ti/clk-44xx.c
@@ -808,6 +808,7 @@ int __init omap4xxx_dt_clk_init(void)
 	 */
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_ck");
 	rc = clk_set_rate(usb_dpll, OMAP4_DPLL_USB_DEFFREQ);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to configure USB DPLL!\n", __func__);
 
@@ -820,9 +821,13 @@ int __init omap4xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_refclk_mux_ck");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(sys_32k_ck);
+	clk_put(abe_dpll_ref);
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP4_DPLL_ABE_DEFFREQ);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
-- 
2.56.1

