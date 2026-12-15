Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353752;
	b=aL9Rd9gCwqOE0QLajvjqtcOOMNZAjf2fsHva4eaqu2tq2gNZJMwF7d743EWbBbEoI4x6
	 Fab3d1SScFYH79zJjHcryxb4YDVaFcBTC3kvOs/8279+mppcChbI/5IjDvPfuCVc2tuA/
	 B+Iu2WQCcsKXuKnHaGuzrhhL+9Mda+ZzC6HAop3K9NgyhQnzfyf5Xl9jDpQeocMphROPj
	 0Vv4OyNn8AwDJ3TOn4VzExwbgeu02Wr2eDqFD2wIi/DFv/PqWotUWXBqH9ePxkxrNYKCv
	 vJlO3sbGX3ig1h3aGq/Kw07dLdyoDS95koL4vkmD6rerh2OWBjtGkMd1uMd85LxUawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
	b=a7qfjZULdBjqMguLLwcB6CqGhV/w28lzYKMSyCnB1SWAM/DQ1APJECnPXPRW3gpxu+SS
	 0WiG3p5Q2W5ECBDq2Sc9tq8tGafUCx2JU+iyfum1QxivMk0lUHUrlzSuB9/uI3SKxa6qd
	 VY1PvO4a71fH5BpoF0/NA1FMZvSeuy8mMymUkZuwyyBUG8Qc+axejne/PdLG4g/Ls5jza
	 4S6q5YThsgT6PZlfUj1xRtgzBk7fiQpoUDtMXI3PbpFRjET+jIA5JbVl/1D72CECwHQIR
	 Clg8jeRI+2QY9C31gkDjJA3MB0FFqqMPLwl5cqOzrvPfq89j6jt6iV7ckc2rXAz1THw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIsdf6LG;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0417606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 16:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0417606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIsdf6LG
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e47de950fso589273b6e.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353751; x=1797958551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
        b=SIsdf6LGV8i7fMKhG8jo/Fzvwcr/lFdxnmNKQB3NnoHHOZ+WaWS6sWc4rO6Rcahqmo
         OSU7D/sYyqAE8pr3xxo8QPgZZD6N2aaUO3Kh8GcoETSTdAM+3fRpotDRbDGu7mDcROcw
         F3OCh4kLo+HlHLFerF+LqmQaWwNVd9qI+XBLRpv/4c7aw5DnQ0zDFz3vW6oWNchQLi5G
         0SbqXkUhvo/LmoORCqMd3+SaRYAKkTTYb1s6/276WdxdZ+/fGMRw7qwFt9jVzAcmpMOP
         Uoz6gqs9d6+9vLGQzxG2juS1QXOxUZ6ArK9ywxZniJRSaN9NrlimBqyxhOcrMxS1BlwV
         kXdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353751; x=1797958551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
        b=DZYXy2rBUwqBiHBuBwnWt+Jb5TwseH6PeW8E79fSaRYXX22hj0zWan0MMICwOAE9xo
         91pSnMsiC8O7Sn7ce1FAeC8bjxCIXTRaA3U51DSILYdUcE1x9fYOS1QVrFZanQe1B9cG
         cZupJhac6b8Xl6dqsVG8aJ+K8tHGKF3ovXoEMxZ/6V1lf7JMQzMdhCGobtF/ljIx+xLM
         pzCjR5jPOrMWPCpkRqmmyCoar8XwOyhGbHahZl+tzToTtmNmYRe9GHiyu+jKIAiEGNVd
         rOsgY9cHrIQz5NOQOY18dl5QeDBGX4hk5J3ngTkQm1jU5qpWxEoX522D5za36omEo5Ly
         MvcA==
X-Forwarded-Encrypted: i=1; AL+hErHHArAIEXwMAoViSvNq31hYW15KUMIdgKIs1d0KR1nXT3UxsqGa+4d3FoF6sMeCGbrTURCwZHwlK04=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rjGV3MMnquAqm14NTZH0ERYYtMRhAMW08MNeKoPQEiyVPfKxp
	YcFwC1zoe+tgd2s/ZzVRvC3raLpKyAWBrkcvMivfaT6R+tSW9ATS0A5G
X-Gm-Gg: AZFdTZfJDyP9BOEVHkGxSV+y1hjPkM3oImd+26sN01UlXy2fJUPoUMAiT8cEnFbhaqz
	xDsfFAMEbf3tb9QJrJHJLfPvhyCOTjX3DvdTfkOFW8hW/AzN7GDVkcXw85GOzlvwtl9uD54VgDM
	LAycckbpRLB6eLSGW9LndJAQJhE77fZAEXMrlFECp4rwBCtPSp6lv7yijk+SEXchDoG0zrvqbwK
	jJHfEM6EIXtRDZSujhCzURmVtXARrH8dxYM/FFsCyJPY6d3Vq20S/rHGtDZ80szB8tYBdXmsyRm
	LgBdNeSCztQz5cneQlchk+xSpseW7trNLIOMVwLVrabRLR9I4QMh2j38oOeE5oCjsj04xqjPk4N
	sRM5j/raXqH+Hj7L2w3t/ZB4UOLr7qATtO5eQzRlErY4obJC6Zi4EPeZSL13dnLuRmfCMcf5a1e
	AQPun3B4SnNY235Or5XpoU0IFdxyDeZdFaNoDw1oP450b1wUoe/qR3HPgnsdEO7KiT5FXRdBpmD
	yu+bFtm4pk4e9+sdHMEka2vs4sOpUj2Wxk2/3s4OIoKKcUiAA0EN4oB+OxobtL5zJHuJ6sR/ZQp
	ccmxOqalEb6YDoFAo/lmAaG831vylH8Tur1GGqzxcb9BGVDgOwlIrFze2W1rbC69DPXHaBII0mO
	nzfAyBmqMXgluQKHkR4whBvZiJnolDGj5Iw7R4D3Esc/4u57L0G9UHfweRXrftbG/WjwuqvJ0/L
	XXonpXppLZx8KMOAjR7s+bCE1NsHLYSbjLmg==
X-Received: by 2002:a05:6808:c1b4:b0:57f:86d1:6b35 with SMTP id 5614622812f47-581e574e882mr131579b6e.15.1797353750810;
        Tue, 15 Dec 2026 08:55:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5f1bsm1656786b6e.3.2026.12.15.08.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:55:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Tero Kristo <kristo@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] clk: ti: omap5: Put the clocks used for the DPLL setup
Date: Tue, 15 Dec 2026 16:55:35 +0000
Message-ID: <20261215165546.3025356-1-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

omap5xxx_dt_clk_init() looks up seven clocks with clk_get_sys() to set
up the ABE and USB DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP5 boot leaves seven of them behind, still
listed as consumers of these clocks in debugfs clk_summary.

Put each clock once it has been used.

Fixes: 52b14728dd89 ("CLK: TI: add omap5 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on clk-fixes 65cf6d500df2 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). QEMU has no OMAP5, so a test-only initcall
called omap5xxx_dt_clk_init() on "virt", with fixed-clock stand-ins in
the DT for the seven clocks it looks up, set up so that every
clk_set_parent() and clk_set_rate() in it succeeds. Before the patch,
debugfs clk_summary listed one extra "deviceless" consumer on each of
the seven clocks, with the clock's own name as connection id. With the
patch those seven entries are gone, the rates are unchanged, and there
is no WARN or KASAN report. A W=1 build of the file shows no warnings.
Not tested on OMAP5 hardware.

 drivers/clk/ti/clk-54xx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/ti/clk-54xx.c b/drivers/clk/ti/clk-54xx.c
index 74dfd5823f83..06e884d31b5b 100644
--- a/drivers/clk/ti/clk-54xx.c
+++ b/drivers/clk/ti/clk-54xx.c
@@ -622,6 +622,7 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_clk_mux");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(abe_dpll_ref);
 
 	/*
 	 * This must also be set to sys_32k_ck to match or
@@ -631,26 +632,32 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_byp = clk_get_sys(NULL, "abe_dpll_bypass_clk_mux");
 	if (!rc)
 		rc = clk_set_parent(abe_dpll_byp, sys_32k_ck);
+	clk_put(abe_dpll_byp);
+	clk_put(sys_32k_ck);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ);
+	clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_m2x2_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ * 2);
+	clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE m2x2 DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to configure USB DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_m2_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ/2);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to set USB_DPLL M2 OUT\n", __func__);
 

base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
-- 
2.56.1

