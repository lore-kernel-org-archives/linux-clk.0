Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376251;
	b=wkeR8T3iAJenotz7cl2hiQgThhCNw5merNfrKIYKRwoLLEwcKehkWDgsVmFHXC6u5ZSW
	 a9G9zNRgsq/qrwSCsRHpEjLcSVwJM9NFwgIMi+sJmWczhori8z8YHq21Cfge6W8CXUlsp
	 jkC8tG2ut6ciwcRcpWMHWhOjrAnjg5kPC6R/o5F/mJTVZANLmCBvi3Qn0VuefjilpWIDk
	 6joRhBrgDo8loboUbiV/+v8Vjp8Z5mLBobzR77FqmPXR5ucu/NuMPrglSNlMKpb/39/Q0
	 uW9ySpAzsPFZ5AwGHNik3zBlyCGGpor9mSV8e2vycbKm1z0mFPKOwPj3AnmCDS1Or0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
	b=tgxIQz+llgNMYIWkhyAReTHkRfR3XZHO7iWBS2gyUsbioxCuZq425N+mjhljlwpqTFQd
	 aUM8WRdOBZ5nBth8x4j8IFKY90WqP38GDgVDsR9rx6CM5c/xasA4I4c0pflQ6ieSIYMXW
	 8NO/en+956EMIFatP7ChDI/kpQBwXJd0rkA+luDNkuub1rGOk8pcPDWSnVHm+eFMsbCNb
	 +vFqOtVRhzrf9HZ3A2T4dwqs4MBw2Im/dF/i9/UNvONjiIDehzO3Mc+vejdp3PzIW4/EP
	 nX8ymPCIknHltiY56gJdtX23J7u98Ck69eeYNTmX+i5Syr7+tyfy1hiwRRvfWNlsoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ae7qvcDN;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B767606A33B
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 09:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B767606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ae7qvcDN
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso3703165e9.0
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 01:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796376248; x=1796981048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=ae7qvcDN0rpH/o/jm4AnEoHfr0e0laa5PuF8pS/fORCACHuf4mKTvREhFPhAcTw+qe
         n8HTfQUDk3fn7T3vFfwjX/i9zEwm3zkpDY7LZvU2lWDqfj0ZIyi2FQIp8exn+W6DII5K
         hMOjM/hVI8DsImuTKFSKUS2sHJoA1mzBLlgbx5waDm0eNSPBj9GLQAMdhss619XUz267
         VFZoNZriP5xjdxrxq9+nTqgS23lPkVY3q908WUA4HZezoMfqEwpEd49HWNXSwhoMAJV5
         OEy04nocD3fAQk/IbgVTsR2v1CW5RxI0uoAUv+vYIoonZaay4LWmOmJnTytmkmGY61g1
         T4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376248; x=1796981048;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=JEmlJixBJpPddwkIGBXYGAcC2ItvvnPb8KVJgQQRSMZ/GAfZzTJI37GWy3vfm2A6le
         4ju2wlzF1aZv/a4E8Fx05k9rFFaf4/lm5cTrzP3IK9/Y5KJdcsJSWvLnaivYcba7zTr/
         gSVFD4rAEa9nc2AMu11lNo3UjyjcINrkx+SM+3IH3d2eL+ciuFQvjg9RKnAYwSkwUiTT
         2WIDv4m2pqAyBuG0Ayike9RoQUjW9EcScAhqIqVwCxMZ5y98GKR6aeYosundn/yFxBSr
         zCXFdOg38f3HwjH2m/uA9zE1Zg6XG9LWGlXkaaUFJ5DI+qnC1k4FlEva4aGAyrVwT5Bu
         /YxQ==
X-Forwarded-Encrypted: i=1; AL+hErE3Gc/6IvzPfJdD4VZwd7kdVHObcLmQifjaUu5CjyNQMt2Zq5uR1R8od75wR5BuDnzd6GZ6X0GgmWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tmbLNd95oeQTdFXDPTB1UcKzEY6dmYGUeWVWDMFR79+a+lZCU
	rT+qSgB1OxW1w0vW+wZocLlP3C5y1SDAMIaWypBeluZJNB8sjlTfqt6dE4cLNM9EpLE=
X-Gm-Gg: AZFdTZdTmH+d9BZFsXxMhzHgFCjQVcyvBXKuscL5aCNDa99Eo809pjuod+1lnHXHAIH
	K5cmVPKoMKbI8j/Hjm+loaV9NBAysV/XOVEKDm0Nx9+gZY62FPPTYjqjWC1toXw7Ar6vGE3/T2l
	PY4d9dq8rPXrRg/RR107bn/BrHmcPOT9k6NGdvnsrV+te/hP1HTBXX4Y/5F2vRBzWkOPWv5sGKy
	LSXcDJOWxLP2gVKUxhieiuq48eq8/r79YIHBP/H053DRv4DuuK9MMrKlCxSuAgprRH9R5UdwZOk
	R2VuNiyjVaERE4nas5dDuuIT189tHmPd9d0WwFJyD83ViUsUiRLY79b2GIMFdPX+96JJiuP8XJu
	cYekmQfM1sKTYzhnZ9llCLktxuGYpFOxzHzncYWO5BVmaFHPb4nyeNUjC+fIoWOfeuyqsRAVtcR
	4dZogLe9Gus8UACm41XygZIqVO9jJmOTNYNNPHds4bd/emvqJ53egAPde1btEntqDtcnc1zbV5J
	mqnRe/6Nz487FIetXKAXYu6981tFqhuGoalNm3n1nm33bEB+EAx4umlqXlMgFw4KS+b2+1k6j++
	/5Fpy6hUsGi/keirGW4uocKRIwq6YY6WJr+rLIXlmWorbpia
X-Received: by 2002:a05:600c:3114:b0:4bb:665f:7e52 with SMTP id 5b1f17b1804b1-4bbeb8bc05dmr27776635e9.10.1796376248680;
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm39809655e9.3.2026.12.04.01.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Dominique Belhachemi <db@domibel.de>, Doug Anderson <dianders@chromium.org>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Hal Feng <hal.feng@starfivetech.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Joshua Peisach <jpeisach@ubuntu.com>, Linus Walleij <linusw@kernel.org>, 
 linux-clk@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-tegra@vger.kernel.org, Michael Turquette <mturquette@linaro.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Nishanth Menon <nm@ti.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, Rob Herring <robh@kernel.org>, 
 Rosen Penev <rosenp@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Tero Kristo <kristo@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Thomas Abraham <thomas.ab@samsung.com>, Timo Alho <talho@nvidia.com>, 
 Tony Lindgren <tony@atomide.com>, Wentao Liang <vulab@iscas.ac.cn>, 
 Xingyu Wu <xingyu.wu@starfivetech.com>
In-Reply-To: <20261127192620.3443537-1-lee@kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/10] clk: Fix OOB writes, UAFs, ERR_PTR
 dereferences, and rate-calc bugs (batch 2)
Message-Id: <179637624321.3916230.417624864974852305.b4-ty@b4>
Date: Fri, 04 Dec 2026 10:24:03 +0100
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1275; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=A+cJcaUZmXadE8evZl3wI7siVobWxxlb0DHUApQgbA0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCbduzL+9gffrJ07ZC6dXFwEnXTN4uvXzdNNMpKsCz6
 Luz1K9zHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhI0QaG/4kf1vnP3CnspRK7
 jeunllVsXsg0y7PMlnu3CbaW625lmczIsDl725RjdVt8Pc7fbX4VdNGjw2Xm0fdbTe+ckWr6Ipi
 dxwIA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-pile), thanks!

[01/10] clk: ti: fapll: Fix output clock array allocation and bounds check
        https://git.kernel.org/clk/linux/c/2a866acf9b7f
[02/10] clk: tegra: bpmp: Drop manual clock unregister on provider failure
        https://git.kernel.org/clk/linux/c/b473edca8fe5
[03/10] clk: starfive: jh7110-sys: Use devres for PLL0 clock and notifier
        https://git.kernel.org/clk/linux/c/e625469a8c8a
[04/10] clk: starfive: jh7110: Duplicate top clock bulk arrays per device
        https://git.kernel.org/clk/linux/c/cd2dd80440c1
[05/10] clk: rockchip: cpu: Allocate rate_table before registering notifier
        https://git.kernel.org/clk/linux/c/039aa70776a7
[06/10] clk: tegra: bpmp: Skip ERR_PTR entries in tegra_bpmp_clk_of_xlate()
        https://git.kernel.org/clk/linux/c/f7f4c102cfda
[07/10] clk: rp1: Propagate determine_rate() return value for PLL dividers
        https://git.kernel.org/clk/linux/c/9d15232e8d44
[08/10] clk: rp1: Reference secondary PLL divider clk_hw in parent tables
        https://git.kernel.org/clk/linux/c/f94ba5db0590
[10/10] clk: versatile: icst: Check kasprintf() and put parent node on error
        https://git.kernel.org/clk/linux/c/443452dcbcc9

Best regards,
--
Jerome

