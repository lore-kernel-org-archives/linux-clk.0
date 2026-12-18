Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567000;
	b=ktcPUThbnXBanYm+2uoUC9mlSLe6stdzhrNWGNNric/ulrp/0EP+nZ96Mfnwbfvqe4M9
	 FPs5oXl1W7O0KTTqoSC7ciez3Bhs4bJgYodGlAsCMUgCgwELE/bMIqf0PPAe4r3pnxAms
	 ZMei8e3Ca2i4EAHIsNwAcgrYxkQz7R8L4FbYPmCWf1oBeSMJZALz7mHfEvmAQP5iXYAOi
	 8BqGiYsOHZEVLbcnr9Ys3uYbiZYachEcea2VxyfTO7dR42DDzqx0w62NhF34XnuaugkBq
	 H2bG6Mv67oI6oAXvWGTlAGx6SgMHYQlxhkiT/+2bDvMd1icSn3111zh7WsBJEyUs6fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
	b=OTiCSW2YZ+WeLAaOPaJO5AJV46A6Eh2xrGpg8Uf4dUyKEv6yaa3OThMYdSmRrW+wiiyV
	 YdROaQIpYYeqn0ZIbjEGmX+7BLjHMVH944axk3+1UyUVRtKKloOn3av48fCCflhhiF4X1
	 4u3DmMDhXFfO08/cN2YkPvookPUGr3cPi2s57HjC0i4b3ws+gonkiimrpA+Gsn1p5vmn0
	 ZuHKJVt70iSb3EVb/+EnocQ4TLsqWHldSQf0yVj9ajMqW5MUkGdaB6tUTT6QqVV3oMQ3h
	 KdYU4JxypO799foI3zvF9XSjIT2/5lcnuuGRXhT8aU31eJj8YlQlDnJ0qLE58FdVbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEeAjn+q;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA195606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA195606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEeAjn+q
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8663b9e669fso337536a34.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566999; x=1798171799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
        b=pEeAjn+qkid5qfGLaqYQF9Z2dDInQIeI5KiPuQmBcNhodT3HqqJJw0Uf593TioGWhv
         0S/3Gk7iZsEPXLWUwo4GpnHYgqkCpXyapD43bUUbplYKGlvQpLks1yvPHs6I7/9C+LxF
         kdftlRT0m+ESeds5W1z4zklMv2NUH51Mq5YTp1HDSxkdfPvPxxIyoDIdQYmOeTzKgGCq
         +ncSPKXh2NbU+ru1q9hgkRpD4yb0wpomOWRAQ33FCZAxvc0KUnvR7oXmyfWmSCa2ZDHS
         4ic4G6hSr/RIRVGVAb+2H39Xg7Fw4sKfPe47QtLLapdOrtACsqiAxQJtYNS6qexEKRY0
         1l2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566999; x=1798171799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
        b=UuzqZ6rxtreLraeUHKPWRIFkqlWAbp7d87Z5QEVkLH2U7SCQK8ZreNarU8dfPnEfwc
         q0iNNtYj9T1Xa4j1Ndj7Bl7IRW1wI+WypuEOmYIQhA7+N6Immvot5aWEdVvnhv+eDUV1
         6tJvU0AvootHqLjUV4W28SvC/ZkRktN+zoRuzXTaFkEh5o9JKpJxHJrneVMlSTWkY0vJ
         lA18L2jv/ILpLB1s8szbxZezQ8p7KkmU5lwnurPIXvARlBmtqU+iVnCK3jcEmBSDx1Mn
         gEVWM0U/dAFuB00aGGOD1h2IBy1AlKepFxJUhomSkmLRyrv/wr1irJWqIcdGAJhxAW30
         2jKg==
X-Forwarded-Encrypted: i=1; AL+hErHcaWmB2f4GaQYpaeqp0nJftAAduz/qfHg5t9leDfCqoDSSgm8Hhufk1rNlZOKmr6o8R4Q4qAvfWtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmi4cvmyOydZ6B9SUBrEp9AkekWw+55TBnHw0+vn2Z6xmGck6M
	g+CLpR/F3Fp3HE0ahPhHi8VGUk0+3unVABBIFG4c/1cAANcoexHi/o2Z
X-Gm-Gg: AZFdTZc1OF3+5lt9izZ8M/0IArA6DVnza/Q34vq3ojNPI1aZ9UGNirYnFu70Vdj7/Ym
	OXxw2RrvQGh6IxaWXBVSmbCg4K0MmZa1tbT+MY9OCQukaZ6wChAwd82MqRe7h02Y4Hg82BlepQQ
	Yzvb/JJhxi+JfLhpVx2VxBqLR3HroU19fstmROx4Lt2jqn7lwaf/h02T1o2VPeqaeMqsQl3nYC9
	6H4BNQ5bY0KHJlWagdZ00Uk5JwSVQl2jTPRtTxbxZBItwARA1rmckc6OgXUhVDbfqGR4nEOGYEA
	gZQ6O0z+BcR7Cyk52u4y1AED2/1tpf1a1vaeDB7AfGZbiMFki7YCfpMv4GidOcq5pwAci68jpMv
	aywtkOeerLWNymHP77e5Ez61dwRJaXxepDnlyMHsb0N/E+x/RffIB6oh0chLLP4/sR58AvkHXoY
	FITnQ7yed2wJ539FhPdtuRQH5gRghMSNnUnOPHwboPCa3YtiIcs8KuRestLEIER9h1Ycm+WJNRA
	eonmUoysB7nM3LiSnHK1w9JhXLE6665GBuy/wF6n2JqLguI86x6FP00V+RYVYGEuK37nYtElwEt
	A1lMKuL+/IjaqtExlYPj8pqfMW6CPIepP8K+/RWG8a72TVHgWI+QZLqeBqsBS3+1laFsEvM+tFq
	WynheDBiz8rz1FCVzpNfcArh/6m+xxKGseFrSpL3VD62xaJMG5Q8ulB6LA1Us43pPyAMksMTEm1
	rcwYPmu9jMCKBz
X-Received: by 2002:a05:6809:117:20b0:583:4345:a13f with SMTP id 5614622812f47-5834345a2acmr1593760b6e.32.1797566998731;
        Thu, 17 Dec 2026 20:09:58 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:57 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 5/7] clk: ti: am43xx: Put the clocks used to reparent the CPTS clock
Date: Fri, 18 Dec 2026 04:09:23 +0000
Message-ID: <20261218040941.1617552-6-oss.patchbox@gmail.com>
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

am43xx_dt_clk_init() looks up cpsw_cpts_rft_clk and dpll_core_m5_ck with
clk_get_sys() to reparent the CPTS reference clock, and never puts them.
Each lookup allocates a consumer handle, so every AM43xx boot leaves two
of them behind. Put both clocks once the parent has been set.

Fixes: f9786f419d58 ("ARM: AM43xx: clk: Change the cpts ref clock source to dpll_core_m5 clk")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-43xx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/ti/clk-43xx.c b/drivers/clk/ti/clk-43xx.c
index 35af3079c002..4b431be454a7 100644
--- a/drivers/clk/ti/clk-43xx.c
+++ b/drivers/clk/ti/clk-43xx.c
@@ -296,6 +296,8 @@ int __init am43xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "cpsw_cpts_rft_clk");
 	clk2 = clk_get_sys(NULL, "dpll_core_m5_ck");
 	clk_set_parent(clk1, clk2);
+	clk_put(clk2);
+	clk_put(clk1);
 
 	return 0;
 }
-- 
2.56.1

