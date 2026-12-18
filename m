Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566997;
	b=OAJzZqE2fSkLvL7lIs4RxBXTm9P+UNfRrTtPgj3Za3/iYUWjFS3tEw36p54D+zK2eMTt
	 /bf3jU9j3mRjQ0Sh8z2XBjKzxdsE1zRFgCNFmSaMUx5zMUH27K45XpzqgNRagLdNDSEOm
	 mbBgY5axSsy3zhX/F8pgJUbS2Cqrt4t33pPlFaFrKpP9VsB0c60jaFDjJeJTbzr78jTGx
	 xx0Yu/IT33qcfUi9Uzgs8LNq4uI26zb/6WoRlCS3rXRRNBPFmVGD45zaeDNuCMXVyMkmf
	 aZZy4KZTIK32EGsuVhWT1NK1cywMFI4sxouMm1Lgr4yYAMzf7nmcuJfJD71HYGKfYHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
	b=HnmGByoFuUfR2Znhe/lsR89QbYifyPMqjwb5z36OkkhE8uV3YMbBw9ePeymyn0aq15ok
	 b4Q9qJeDjDlP4mGoLhRDREQMU9S402RZqC41ZseE7A8SRyIU5ByTc0XRK18lsnYWxWkjJ
	 71M/0Kik53c3dnL8He9pPdUjO5T2rezbpA0hNVFLtqp7GbUaNdUmB0WZdfBmm1LGkto4G
	 TK59w4m36GP9S94ojIYZMt0H+3IgNS+RfV7j7pFhq53uELnbIFr93SnLLwuRxM/og/VVY
	 rJ8swpj/r94ZK86IhwY5gQhfUDKPMsHkpY28wjEbzAG0/VMugKg13d3wfBN8UsbQ0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenwyUYB;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF65606A334
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF65606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenwyUYB
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57e4bd7fb1eso652480b6e.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566996; x=1798171796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
        b=SenwyUYB9nZBS+YdKGa5+JaG+YTNeGtia6t8aoVR3rj6QG2d16nTFvHeZHtDNNJf1i
         pjsa7wLBZEqeKIuJ+eRlz/Cuzlo2kxYKqa6tZUV/fKeu0I3TU5ZCzgb4XQ/TAPXfwpEL
         m2dk2oMZwQOVwDRjXfRH9wrWz0FF4AiJ6i3IpwjYpLTbBPis86DdBKEnG58CMTA/+tm6
         PyDNXR2eRIMU/vy0FTqOvjVY2nU1U6kb5APXqLhq5N27ypnbg2u3WhuZw5rW093SSsNi
         hZOJp7CCSbN7/MfHO3nS4ewH3QoUuqxaY5ILHZGblh70zzhtwnsg7Egh/s8YcJJiQsU1
         fSJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566996; x=1798171796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
        b=XLJV5WB8/EZjGkcqPmuB9317HkU/TOe4/f/RxLtvDtoXXYxX9L9gMcBe4wsEm5cYMt
         MZ5U9zuaiKgzpZlJANXPfr8005cIZ87OuHI+BB4cnVvc1bUube1BNk5CrGMh+5fv3KZ6
         GKQ/lNUhggg8+WJGhPRWoC4KyF6Dk0eTDHb7iso9KOopXcsDhegZjFnrQIEBo9Rk2nNZ
         7PVrO28iCqQUoiqmnYI90Re5/cRDuBps9j7D7MehJ1PNx8wNJ6bZAjdx6gfsZk21JLsl
         4duSNMBPok3exngcPQzm0LzkyL20+dIOnMDCOFkLU0Fyd3XfV6suHrX98ohWBnbnS9Bk
         bwzA==
X-Forwarded-Encrypted: i=1; AL+hErFbGwpIAwkAEKZlPj2d6jH7TTgqd7+8XlawcJGulqPxxnRMVhEtOsMePaqH7kbT6JjFJW3+4qskY+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7B/5RS422PbQtOzXe5zSCQLKQrSxt8ra/qc8D8cEJTiAmUp3a
	23PX44ow+riUmL66TqNm66b5y4BnGOlukvK+RpWjHZprNpXxC4euMvci
X-Gm-Gg: AZFdTZehpSbJoM8fFCbrPDf5xQ+D3conNcNFQ3lVY/vmu6qHr3Mp7jP6wx+vOYi/Gzz
	fmlYn2AAXBJmeXaAaCRGwaUjqPVkKSBKdP4uK/3sxJDybeK7BVa1Ppmcnugk2F2tVvn2urISYmE
	BHPoxHTOBVlgbzQCfBWdrU3oaPlv+GAitjfovSsNVU/IUJb/Rul2UKmLoa1IMiDdGcr51z5A5fG
	CxiK+jaoaOrX9ZThm4Be0JR5HJbPqJHas0bJPFemVHf3VhoPCQmx+rUlpyDqhTg3bAiBLuc5eZw
	BQLqo5ftN5YMFmbhqJj7bGScbPy5z9jPvwgUi7w0ID/IXXfY9xfYm8nGepbsJ+Nz1s83eFeZSFh
	qaFUNFOj1Cfm6ij+cHhBJvmR9isUX9J0QYpL+uZ5thoWA4wo6UCI53vWjIV3JvHLafRXI1dCK12
	8rHBOgkU6vjG3qsdXY7YA2XP17d3fNCR6OqaHQwVj9v0Pin8z6JcIsi8FRMiACdmLKkAOutRgII
	X/FzGzXvLDL4KWJGkAeNkcaWt3NXwQUWiSAMFBjFsyPbhgMA7tMo6Jse4GGFHx4VkOOoALOdz48
	Jp8uhbdJFQ1d56vV4dd/mIJ/gyZ8wBsDB0CWpltaMKRwIpjx++pQ1BsBSWAoABHIrReoi6H+lg6
	XOPKZXxgmBAZFwOYFC3jOERh/EYXF8YsMXpOuT7BGh2vvaWLypoT35tWb7xe19F2LgzzfPSTMne
	MdglW5yWuTHapW
X-Received: by 2002:a05:6808:5086:b0:571:76cb:b4d2 with SMTP id 5614622812f47-58272131890mr3023259b6e.38.1797566995981;
        Thu, 17 Dec 2026 20:09:55 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:55 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 4/7] clk: ti: omap3: Put the DPLL5 clocks after locking DPLL5
Date: Fri, 18 Dec 2026 04:09:22 +0000
Message-ID: <20261218040941.1617552-5-oss.patchbox@gmail.com>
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

omap3_clk_lock_dpll5() looks up dpll5_ck and dpll5_m2_ck with clk_get()
to lock DPLL5 at boot, and never puts them. Each lookup allocates a
consumer handle, so every OMAP3 boot (except 3430 ES1) leaves two of
them behind. Put both clocks once they have been disabled again.

Fixes: 035a61c314eb ("clk: Make clk API return per-user struct clk instances")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-3xxx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/ti/clk-3xxx.c b/drivers/clk/ti/clk-3xxx.c
index 4fddec153f53..c4c94cfc199a 100644
--- a/drivers/clk/ti/clk-3xxx.c
+++ b/drivers/clk/ti/clk-3xxx.c
@@ -295,6 +295,9 @@ void __init omap3_clk_lock_dpll5(void)
 
 	clk_disable_unprepare(dpll5_m2_clk);
 	clk_disable_unprepare(dpll5_clk);
+
+	clk_put(dpll5_m2_clk);
+	clk_put(dpll5_clk);
 }
 
 static int __init omap3xxx_dt_clk_init(int soc_type)
-- 
2.56.1

