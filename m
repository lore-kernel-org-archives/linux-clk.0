Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894674;
	b=ObwuXAyMlm/3f/KB8/EC+6QaVMsRdnPSYlJ6zs1XAv0njAI1aytTTXhvCbXB+4J1jQ9P
	 iuhmbfmXNw2PZHp+I7dWbLSpQOq1gq1FssGFInCvN/UTJIpBkhedZgn1Dh5uCaKorO98b
	 LECqO25K10TpDq2KRLkMV04D9NoIbc7ZtoQCsuRypd9tQFPzvuiRZ2w0slsoPq6rRTIaB
	 CzV/N8ISZ8+GsHMZOYkjO2cVCfSVWxXR+6CTyfQK1aMO5K4zff2ALmPIsBJByb1xwdwm3
	 j9WYcY5JBzQmDZHb+QnAwQYJEFIVxgK6n01wt5o/68EGYNEV0k5PjagOb4Rp8dBrBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AIwCWFYl0uD24amRuURuBO0LmAKExiPkVP/3ISF+/jI=;
	b=4czowQ8DClpq3BmZnXScth0AAUMBru5PKKpu685ADI2WgMsEac7EFAUDkp5uFVbn5sxI
	 8P9ty06D3RdJnZoDxfTUwkd6KSlS2bh+vaZOmaBLTnHlApccdFDOIvnWibxIzxawc8RvZ
	 /a2YeKY7Sft1ZNT3P0o100yuy2QrVfiBpXEZr6CH0tavGAOYh1vhjuuoXTgzh7d/tTtpL
	 VR6hmzrqTPHHcjXSx8NjMUuTYnsMxIUsyCrYaSyczp4GRLM0Kj3+HatpSwQBvjEDrL+VJ
	 v0HqSjs0PwBT4wJ/XfiwYKQEw0ZgTfhnELkk70C5ncg8wefub1XbVpCZ+GOpqf/jGKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=N5HkYfXf;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8A0606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 09:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=N5HkYfXf
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so14687785e9.0
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 01:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796894672; x=1797499472; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AIwCWFYl0uD24amRuURuBO0LmAKExiPkVP/3ISF+/jI=;
        b=N5HkYfXfgtw4qtWgJKZ6e4wb4Hd5hkEUFUW8YaST9CZml3stgOqpPDP9tD2o74tb5J
         LC9aSwvwqZChBPUX+tZiYpveG646bAApZ1W1n+IWFVYzeTcyGENPGvw+sjhrcL6khnWx
         YdxQmuhBL8SqvWu5H/CtAXXuADQ4eb4wn8TYWEKoZXYl7QPHIxtMVwz8Z6WT9CSFgqZH
         9BzQ1UXU+ATX4FFKxbImpWhfz3aEVJKLb17f3iuawAMRQR7Jz4UaYCDJDqYdyk32EdYS
         mAxX6MjVRl/RThDVGAA3YFiCg7IyCQBig/pgyt46iiBGA0/1I21nvQNLmLgjaAPZQLvX
         jkwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894672; x=1797499472;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIwCWFYl0uD24amRuURuBO0LmAKExiPkVP/3ISF+/jI=;
        b=e9mCpXvwBC+bl72AW5KgtNXb6vT+3N/dnFkMdEsalZPE472Zdq387VcK3mTteOaLZo
         beVdjHQRAiTplPqsJ5KVmpN0JpDW1PSZiinowUj0j+9whR2WT5NH4UoV//AoMEFdJlnU
         qcmBcRrvG8nAW8MIhelVgsqiofcLLCdxdVcdhlzw9svM/MAELMUPRSU0DHnZjEFA/iL4
         GJV7X92kkY7ruiCgHHZjQWgFDDj73mDrSEqKtDKGnKx1iN0wAogol0lYDQASmLxN4Txs
         KE/xu10f9ACXRc4cLVUiIHPktjNdhngKGApIF9qSkIqcvWdrzZQA0mn8PkJikwa9Rz/0
         v4Hw==
X-Forwarded-Encrypted: i=1; AL+hErEIJsW1uJ+UJRCQ38YKJnTmTHKDDM16J3tutpjCmCvmsXREwmi6ayHpEhdRxQhk7vddkw6ufIA0izs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/delvkrhqEbpuZiT248fRusS+V1bOcLhi5SMN7B4K0FKkVurqJ
	57SKt+nchDxLJELzPth5oItLwrRnwFZeHB0vKCXE5k4V820NHy36XfAPfHDEq8v8vl8=
X-Gm-Gg: AZFdTZeqpcBvFz7bextl0kQdTQ8WSB7mIklmCYHNRdtNxzfRt5TxXmTDjWxsTBk5vwD
	fL3ljKtORICzEHJaTLaboNHv9lZz9DJu8sYeNiRhN7GSBlRqF+YzIr/iBChzY7FGZBvjPLroJWt
	6TRymj5pD76wu10e3u/tMa5y3zb7onIHFUofKpNOZGjYWH568R0tkLyx/B3Fpi9TxHZincwqBA6
	W1zbbjGM6lu7Uyg2iyVXxBfnykDhqaXr9PLG+3DY8lEqxq/1Tb3aJMQW4/pqUyuI7NHiV/DuvxX
	O7jaya9yNFg++rH59287Kj3pEUH41dPZ6LCtum0W29ZJe7yUZU24aBUCBHBY49sRuqEV17jz8f/
	BcgwGJ1FE5He3pP/M9DsPZ2ngG3I0vSPtF/Ih4msuS+emak4EQTomjpjCv9M+WHf+vgbT8FRlNX
	SGAcnPvsxYadurtH1b2hfXjiDFyMTQ+iyrdyo3E/gLikZmcfg7uk3OxoZmih+yReH/DfhifM0DP
	aKFmR/JbX3cKlFwcSh2j2UTIPhabhIsXaVR3Ol/IEpVW1vPOF7I/kGWvEM3U1qHeSwdW5yugNdR
	rkCX2Z3A2KHpJCTxgPD55hffEx2rZ5A9DEirBoKYXlNvBGaB
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr99736085e9.26.1796894672225;
        Thu, 10 Dec 2026 01:24:32 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1bcad1b3sm36150515e9.14.2026.12.10.01.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:31 -0800 (PST)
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
Subject: Re: [PATCH RFC 1/2] clk: add CLK_GET_RATE_RECALC_ANCESTORS flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alexey Klimov <alexey.klimov@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Sam Protsenko <joe.skb7@gmail.com>, 
 Thomas Turner <tturner@lineageos.org>, linux-clk@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
In-Reply-To: <DNGQZNYGQFTZ.22P4JMZZHCQ8M@linaro.org>
References: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
 <20261206-e850_acpm_clks_unstale-v1-1-3eda94959b0b@linaro.org>
 <179682995558.3916230.5696101536391650779.b4-review@b4>
 <DNGQZNYGQFTZ.22P4JMZZHCQ8M@linaro.org>
Date: Thu, 10 Dec 2026 10:24:30 +0100
Message-Id: <179689467044.3916230.5093630785600624498.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5711; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=bbAxOjm1IHCPjwi2W3HoBP+iVA6jv7cpt+W5UDOX3hc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlS+efOrYnUv266acLM6MPXRWYXfLr59EL9w6o7XT0rx
 a3uzLjwuaOUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQATOd/KyLAxbAHzW568ODFm
 LdN34gov6tWnK5vNFIk4lJ18Sm/plUBGhqfxX/+lSC6dsJ1LdcOEoseGx890rJs64YvqiqU3qnd
 5r2QEAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-10 03:54:57+00:00, Alexey Klimov wrote:
> On Wed Dec 9, 2026 at 3:25 PM GMT, Jerome Brunet wrote:
> 
> >> Some clocks sit at the bottom of a chain of PLLs, muxes and dividers that
> >
> > Yes, but working behind the framework's back and expecting it to keep
> > up just can't work. The framework computes and caches rates from a
> > topology it assumes it owns. The flags that bend that rule are
> > workarounds, not a model to extend.
> >
> > We are receiving more and more (AI assisted) core changes and, TBH, we
> > are not very keen on taking them. This adds complexity to something
> > already complex, to work around something the driver should not really
> > have done.
> 
> The flag idea originated during discussions between humans.
> AI helped, especially with noticing missing tests and implementing them.

To clarify my remark: I don't mind what tools people use. My
point is that the volume of far-reaching changes to the core has
certainly increased, and each one adds behaviour that every platform
then carries. That is the trend I'm concerned about.

> 
> > For now, I'd rather clean up the framework and remove flags like
> > CLK_RECALC_NEW_RATES. It is another Samsung specific flag, born from the
> > same problem: the cpuclk notifiers rewrite the dividers behind the
> > framework's back, so the core has to recompute the new rates after them.
> >
> > On Exynos850, which side actually owns CPU DVFS: ACPM or the cpuclk
> > notifiers in CMU_CPUCL0? Both reprogram the same PLL. If it is ACPM, the
> > notifier path should probably go for 850 rather than live alongside it.
> > For the stale rate itself, I'd rather see the ACPM clocks as opaque
> > firmware endpoints, without the CMU parent, or the firmware reporting the
> > rate, than a new core flag.
> 
> AFAIK both Linux and APM (with ACPM firmware) have access to hw registers
> including CMU blocks. From a design point of view, it is the ACPM that
> should be the final arbiter/controller since it can receive requests from
> different software entities about the same hw blocks or maybe act on its
> own.
> 
> clk-exynos850.c currently does register exynos850_cpuclk notifiers
> (CPUCLK_LAYOUT_E850_CL0/CL1), which were added before ACPM support existed.
> Once Exynos850 switches CPU DVFS to ACPM, these CMU cpuclk notifier paths
> should not be used alongside ACPM (we may need to keep existing DT clock
> ids valid if older DTBs reference them, needs to be checked).
> 
> We wish that ACPM had both set_rate and get_rate commands implemented but
> it looks like it is not the case, at least for Exynos850, though might be
> the case for other SoCs. So we don't have working get_rate from ACPM;
> get_rate responds with rate = 0.
> That's why there is CMU parent and this RFC to create a workaround.

The right place to fix this is the firmware: it sets the rate, so it is
the one that knows it. Adding a get_rate command is not technically out
of reach. If the firmware is not going to be maintained for this SoC, I
understand you need a workaround, but I'm not keen on carrying a
driver-specific workaround in the core for it.

The problem started with the Exynos850 support in clk-acpm: the ACPM
clocks were wired as children of the CMU tree, with
CLK_GET_RATE_NOCACHE, to borrow the CMU rates since the firmware does
not report them. The framework then models a topology it does not own:
the firmware reprograms the PLLs, muxes and dividers, and the cached
rates go stale. This RFC is trying to make the core keep up with that
wiring. I'd rather see the wiring undone in the driver.

The model to follow is SCMI (drivers/clk/clk-scmi.c): a firmware-owned
clock reports its own rate from .recalc_rate(), and it only has the
parents the firmware describes. The framework never needs to know what
the firmware did behind its back, because it never caches a topology the
firmware controls.

There is one part of your problem that is on the core side: the early
bail-out in clk_set_rate() compares against the cached rate, even for
CLK_GET_RATE_NOCACHE clocks. A request can be dropped when the hardware
moved behind the framework's back. That will need fixing at some point,
but not through a new flag.

> We also tried caching rates but ACPM maintainer wants to see what
> downstream implementation does for "get_rate".
> 
> > Samsung could definitely help there by moving the DVFS code out of the
> > clock notifiers into a proper cpufreq driver. That can be done with an
> > auxiliary driver, to keep the DT ABI stable. This concerns the
> > Exynos850 cpuclk code too. That would help us tackle the framework
> > problems, and eventually maybe give us some wiggle room to consider
> > driver-specific workarounds. Right now, it would be more debt that
> > gets in the way.
> 
> If a new flag a no-go at this point then we left with the following
> options:
> 
> 1. Caching rate.
> We can do one-time CMU clocks rate read during probe/init and not
> register ACPM clocks as childs of CMU clocks.
> 
> 2. Basically implement what downstream does, read one or a couple of CMU
> registers and find a match in a pre-defined set of values and get PLL rate
> from that table.
> For most ACPM clock we will need a table with PLL rates and set of hw regs
> to execute that.
> 
> Do you or Tudor have a preference between 1 and 2?

Both are driver-local, so this is for Tudor and Krzysztof to decide.

As you said, if ACPM is the arbiter of the CPU DVFS on Exynos850, the
cpuclk notifier path should not be used alongside it. Neither should the
kernel be able to write the CMU clocks ACPM controls.

-- 
Jerome

