Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566992;
	b=ZlCXxEWJSKYsMpAsdh5NyP0vkzCq1palwLcYnKRCNRKD+hzzv3MinJWTkKSpvwyVYuOA
	 iM/cDl9R6qC6REMVyiXKOQUgKzosjIBnkifRONymhXkAjQMNeHdBa8uQ+CxDS5pP9vc1I
	 hsaBEGMEULtGlZwjjOjsbSlIVuWsGZGyQZliIwQJp+79+fmjk3yxijJOauTTLwNV6UBwL
	 akDX93h0fE55CkY2ECAxnC+xoQ0FIuu9vS4Fo2wxGqlaIbi+VzTFCDB6HqRh2iKIiGVx7
	 ef+5XhYSyEVRLGEKyulFl5pQFznjdT7E+WLbWaJbEnwXZ6T3svqzC9zOSKi/WVKjgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
	b=iuqKLCcKQaDWcvWy125ZJJPi5wJHIUG0IdQ/BkZdMkBncmSmF/1ioSa2BYK7/PuDDVU9
	 FOVLdmQqqgcXKtM+AcQc/GjjeAtwlKSDy6MDoayOf4jm0D4dGsim6qNax6Dz/pbW6q35F
	 HaWu+3NQRp5X5T1/Q2bPsJlNc/uHJXKCDrebHoVP1IN3gSRUsw62YttTUhvksMlx74OC9
	 nsRCx8oo233gE4gyaRYTZrAT7h7Ynoqf6pL4N0QRZSRmdG5JQJfYIin2LltUpFmmbsUI0
	 qinaqSILcEW9i55s+iAgfTmoiCGBovB5jlebCka5fMsWSEKQEFPCSTGLtvd4uAAxZzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25E7jw4;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0276606A33B
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0276606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25E7jw4
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-580417d2c44so914938b6e.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566991; x=1798171791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
        b=T25E7jw453B6gdT9NDFv7jHAuNT8cGugehoLZ8oKC60Oi3Da5TyGOB8ZvmRKy/Y5kh
         LVXi792MAdFzSYXfeStw+yDM7SIhP3lu9AOUQg02tgHhxWloUNeCfBef5MM2uoZoO6uh
         i7MSZoyERWvTbRAxcyYKhr+W5GktinErO8U2a+R0lKs5q3tn4tEcQ7iwwzKUtwO0AXLm
         eocFlBaisBy/FH6Y4Jp5Y/Ui/M4nf/mn4qRwRhCMAyRNUzasjSxdB5WDMJ3IHA1vkVvN
         ROWgysIA6atuPTyrHQyAMzBi63st/NT0+04yGcl2+nL5+tYMEE4wY9V0AOglW0OkT0k4
         cM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566991; x=1798171791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
        b=fVJGme1YWLjYzKv3qxekankaoBshq7PFDxJkq9S1HVk9gm018Dst1F5SievPfIT44s
         Zw/+iLUJ2L+jzbhcJ5CnPkOxAfsZuGF/QBhoDfdEdX7LudSDL6tVJP8d+hvhbqJdSAzs
         OGMyTjCnbOmVt6e84oteCFpd3/qs+Z3/QCUa8obvxHcFy4/Ho80WeWENOLRWNNkZsVrs
         /BjTD9YRuD86OSe9BS9+2LzUmwmMA3XH9Ij/zhLKplBmH8zH+kgJ6gbcN2He6siq2vf5
         VwNFRtNCkDC5TfWIE/vbSeV6B8w4c0fMTnxzCGX7VlAswG9EjiJGKX/EROG/kZQDb4bx
         yifQ==
X-Forwarded-Encrypted: i=1; AL+hErHz/DQmAyFb3F0gUP8HoV1VuY9gnD7+6g1wjOs/WECTuHG2mKiio+9otQNcqGywHuMmilclUW7z0jk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX9ct8BZJxpSdNLwBOwwfMv/pm9JBaYlzyU1kGWWVVhW5TsrNl
	GatE3osns0c2CGvwiEg+NBVz64lX738sc6h6TSZNOm4Ks66r9PknHd6z
X-Gm-Gg: AZFdTZe+Jjy3C8ePceyjia/wchZ+O6oCuO17SGsw//qEFvih8nvgX5GjK9rFTrhtJao
	8XodxZX2Sv9BatYvz2CvnGeKKDqZpJD7tMlOSti/qD6delBl5enmesAxChBIv3ADKkisSz6xCeR
	JxFKnfivN5eakieXooreoO1HX7b0gDsKedmlcd/0OdR4/M0xj8wMSo+0sh9Vst5XmHKQPHgfdbt
	cKhoISQl4F9ZqmjmCpk6zMpGbw6AmNPYbgIrjloYHyXnoauHHBWgBwjJBGmh91USS3CAtjlDOCA
	LdZs6bF3tnYi5LY64C7PxdK7ZXa2SrgDL3vSDAT2zuZM8d2xvYd97TLREpuEWnqqxmz6r9dQhz7
	6bUUu9Z1YAOiZxIP4jTcvMviDyv/rK5hZgRFCRygDkfB/L0g2lKjmhDewLdZaD/vbWK/qmn+vxl
	3GoyS/HaDXzHBr33Py2aQ85hn0bW/35DciSKucAVKa9+LyIl/AIs/TcxstlPEr9MR5oq/DNw1pl
	4VrqW7iY+JIaJwvzndN5MF6ahMb7qle5fDs/HBcCVNQuCFYuF0skX1psBwzgSSb5S+X3/hM4o3q
	wJLH5YL1ewDxModaltql83FYT80N2v3Ura1aT6EM03TAlmT1wxR7PxfnZGhHJZGdXIuWAlHMQVL
	xOlCyUxn99OT0inRnJwl409ezMUfptKXNg7x6bm3siUOlNfdRe6LQ+Okoa0mFdzbNj3mq4TRbsz
	3ud92NBF3tifVZ
X-Received: by 2002:a05:6808:2204:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-5827266c07bmr3095695b6e.14.1797566990685;
        Thu, 17 Dec 2026 20:09:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 2/7] clk: ti: am33xx: Put the clocks used to fix up timer and WDT parents
Date: Fri, 18 Dec 2026 04:09:20 +0000
Message-ID: <20261218040941.1617552-3-oss.patchbox@gmail.com>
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

am33xx_dt_clk_init() looks up five clocks with clk_get_sys() to move
timer3, timer6 and WDT1 to other parents, and never puts them. Each
lookup allocates a consumer handle, so every AM33xx boot leaves five of
them behind, still listed as consumers in debugfs clk_summary.

Put each clock once it has been used.

Fixes: 45622e2162b6 ("CLK: TI: add am33xx clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-33xx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/ti/clk-33xx.c b/drivers/clk/ti/clk-33xx.c
index 9269e6a0db6a..9a8e4de0c683 100644
--- a/drivers/clk/ti/clk-33xx.c
+++ b/drivers/clk/ti/clk-33xx.c
@@ -294,9 +294,12 @@ int __init am33xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "sys_clkin_ck");
 	clk2 = clk_get_sys(NULL, "timer3_fck");
 	clk_set_parent(clk2, clk1);
+	clk_put(clk2);
 
 	clk2 = clk_get_sys(NULL, "timer6_fck");
 	clk_set_parent(clk2, clk1);
+	clk_put(clk2);
+	clk_put(clk1);
 	/*
 	 * The On-Chip 32K RC Osc clock is not an accurate clock-source as per
 	 * the design/spec, so as a result, for example, timer which supposed
@@ -307,6 +310,8 @@ int __init am33xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "wdt1_fck");
 	clk2 = clk_get_sys(NULL, "clkdiv32k_ick");
 	clk_set_parent(clk1, clk2);
+	clk_put(clk2);
+	clk_put(clk1);
 
 	return 0;
 }
-- 
2.56.1

