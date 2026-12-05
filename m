Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458870;
	b=ECQp3OrQxcS+DCMIpBPvjjSQA0T1jQdjpM5aJmGW+HN4/h9ajLCC11HJp05P+BqM94lT
	 /dtt6olzDmTWLOjOHSuuKhBc8dSdZXXxw6hcI8jKWpdxDvUEx27mz1NQZQDSeZ8Iyu/Mp
	 UIkj72Z+J7nK27oxhM3y1WHTbG+BOlTweU0sHEHcm9WO5PaxMSlEpTYohqoQtnGvm3Hxg
	 IUMeeKQy/TPQSxUVjVvjQ2KSdbvDslN7ytpu1HA5IpWbz8WsjIz7GHDXCbjR65Vnhs4yg
	 fQhjChO8QrB6gQKUA5wCfelPeBRQQzio7OH9/XNUjVaAu/BoIl4crvnA68Yc6QQX2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
	b=WbLpoX2LR931xcUdKt9edzruP+5XpM3fq1n1GqDa4wGWbcoHTIpzkj1Y44HLztm89rZ4
	 ePRBM1yXomyhZiA/tQTfXbikUQxg+QnZBgD9EQWgHX4vHsZx+TXrASWCKwvqI3sVgJbjM
	 OencTtIEgthWkqrzNlPV5CgTGk3IS/X1eYY/xRMdkMwOXfGXSdamK3OgPu71nQBd9/I4l
	 dbv4FjIBmOhNN7alSD2siyAUQ9HAVOyFmIBEmoWpGRJtObnHqL0kpHNOdfZTgGBJRD/Uw
	 UZ++nSRo18LLXTyDCXtxDnnYjAJ5Ou425XGzG0o7ZmwPye/jppIRpmaA3Xcm2A1wwUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oi0DeXuT;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81266606A690
	for <linux-clk@vger.kernel.org>; Sat,  5 Dec 2026 08:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81266606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oi0DeXuT
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38747f42472so2823957eec.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 00:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458870; x=1797063670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=oi0DeXuTHKYdxr61ebRofuKkx56pwnEDdbM51efv6wPCmD5CtlaxsUWlf66ls/NWDB
         k78tTS3s9dghBeiWvEsZWWiZ+WycoSyxyfZawpQMJK3tb+VFN4OtJG4Rneihe1bbQs0X
         wskrMLcvWxTGrlqcT539qnylmYRXHeeePc1R1HjZugvMo4ayY9h9cfHIxqhT1a59MbpU
         vH/yeIergJF9lZxX4qbB/ICxCF5SBIx17XaB6cl+NnkMKGuu8BMpFj9Hj26qF3GQlhOY
         7Ply71V8IlsJYJbgeU59UWBLjVTotCcNwtLh7oUFj8Cpgt9//ddRPV+8koZVDs8TpkNG
         51hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458870; x=1797063670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=CrnG1Mj0B2aNQDAODRGPDpTwX2Q3lJMXRV3CLYfWYtL4rslHHw4/rQz+T+qkCokgl/
         Sl9tePkB1xxkT+TSPNhyhAo0a40dpg1SUclbPvplJBIN2OECH166uPyHaULUcbBFTBNo
         hkayrGki4sZh/E/SF0yDzHiCTfmscsRv2P8SLlNdWblJuzXXgw8sfsUOqHHm1Hn/wmJS
         gDnSHZOqMYP3D0QVDMcG5gyj7jMc4tTmDrTSuFK7To6JGWmvo244/G5ExkzyV2Diq7Iy
         7tlg608ryqH0AaZdtB7vwRiCaoQbjP7mXm4T8ZZBvhY1naNQqGgcT42XZc/bvNoPNGSF
         mF6Q==
X-Forwarded-Encrypted: i=1; AL+hErGuYscr/0o6e26NTewDVChVR9r8zaSqP+QziCZ3AmCG73xkX+aFFx8qXiNxIZlPwOCUvLD602p5yY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGtunM1lA2chQSLWd/SmnIrG71Qxe8IFOyHmPEndZAaqMXe1ZM
	zy9Tpj+n/WIHyMML5TEpG7dvKDfLNicRl+7y3rtDYj87mTAwyW+w2q/M
X-Gm-Gg: AZFdTZfucvHZEqSRCoHIqzJL3m3/+aecEPvaTWnyw4MSD6zxPTrwW5LZ6vKzPjVmjaQ
	XYFuYX5h//WcgmQURAqFjuUE3LRWKYasHKbOlZbysRIsnyC1PIfhKtXP4XpDZ94+Hsw8v71pifI
	N02wuCP83bggoXbgEVWQ3B99DPErMHfGC6u4SbZ98wymS4WTkiL/o/2Sg9NGDydszDpThKjr+pO
	EgwTDE23XxHOFqiEgPlweqcO8e31Arsj/awDA4XOKzhT2S9Pc3Ac8uVLOR7WBk/qOEwZyPp6E+H
	1WJgKGUQufMI05iSTqGsE/+0dk6pF6AioNeTcYUTNqaTRFVm/8CYZQ8f/VaDike+CJ6ZbzX3eVL
	Q9HODThydXhocP9jiGuUnRsvDfPHm+earxg3OaBJQluWeCF3qlTs4xqABWEmEZz8TU42JFkmPVe
	E0wVinTzNKyhdkucsKTMIdSfUzRGjeljamJgkXkGxhNGFYXPXPSVKRcvTlCwGBLotyaUMmM4H64
	4slFvw2B96RPriUNCtlhM2HlOtIIIRNedHHostHibnljsdYtfzV/edqd8zJ/OFMcdeYbpWTlMt9
	IMeY0BxB1+NOG8iUOHL75NUBgToEVhNxlb2O+7p96ENyDtrNfDDw8k5LECZ9gbhKFKA=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr5683608eec.14.1796458869570;
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm22511426eec.7.2026.12.05.00.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: rockchip: Skip PLL lock wait when GRF regmap is unavailable
Date: Sat,  5 Dec 2026 00:21:07 -0800
Message-Id: <20261205082107.2597142-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251172@kernel.org>
References: <20261205064016.2525825-1-praneethb2002@gmail.com> <sashiko-outbox-251172@kernel.org>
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

On Sat, 05 Dec 2026 06:58:51 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning 0 immediately here let downstream consumers run on an
> unlocked PLL?

Yes. Please do not apply this version. Without the GRF there is no way
to see the lock bit, so v2 does not let Linux gate these PLLs at all.
It adds rk3066 PLL ops with only .recalc_rate and .is_enabled and uses
them when the GRF is missing. The PLL then stays as the bootloader left
it. I did not use a fixed delay, since I could not find a lock time to
base it on.

v2 also fixes the comment above rockchip_pll_wait_lock(), cites
9be83448951a in Fixes, names rockchip_rk3066_pll_enable() and says that
rockchip,grf is optional in the bindings.
