Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314644;
	b=1FKGO1iaihnD9Fx1vQKQizR2FYAnMJZ5/uSHWLuzEthPXxgqQUNXHFKTREv+ujqyRp3A
	 tzEGE+3yuvQC7dftJO2m/fZT+RMGyaZHjvQeSUrPqPj5fWNaSb/AC4NyVRwvjSlQNDDgV
	 koX6LVlSfHwJcgTayLgd4EGBUeE2EAihMTu21EbOhSQb0WMKN7FG57B59To1De6Cv3htF
	 vwnEcTWnjpfnRgXu9Y2xY7NeOidjUZ4R4qzBmacLlfyQA/jWnerEDEJkK2KWOYQsW830s
	 +rJ+JsDVguYRtwyWshdjuhhJBAFKxy4uGVYly80MhXOW2YY3DPXA4rcM6PUSPmJqzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VftzgRBPi0gcY/BCaI7O8Cq5msLjzHMbEMfgi1dwx/M=;
	b=VbL2nu7OTj+6Tc1+QjuRTpros4Hu++EyvoxUA/IBFYAfJezNyDUiCGZtFq0G7C8i9BY7
	 Ojd77y6yL8GiZQHCJcj4MZZPwMogql6CgfcmlOkRUU5rSuTqzqcS5EeujA65ntyGu6VAc
	 fd9WVA3rGTeqJbcH4xnc/Bl4UOvMismCZY6G/A5AEQIHNDOGGLbDb5dBfYj1dP7lsf1Ru
	 dI2Z7w5f9l4V7JWVk9VhYozyIlwAeNc1k9lln3R9hUMkXDz/Ap5Ahxy792X/7IsPUdwWf
	 17XUdyOLnb8ajlPiqNUVC6dDBTsO6OMMHUSmBzvoB4deDnmPkoKvwYIoZQaRd0jFiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kJnF+xKZ;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99AB606A333
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kJnF+xKZ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so1742985a12.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796314642; x=1796919442; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VftzgRBPi0gcY/BCaI7O8Cq5msLjzHMbEMfgi1dwx/M=;
        b=kJnF+xKZCOlRI3sKMSpDF+7tywHlFxbiKTmXC/RlnjkHF8EPzehFrZo+AcBye60qAh
         nrzz0RaiEc0Jrk3+jnSWCS9rRu9Eb3EAaKHj66h54L9IEkESPDbVLUQnnDTGGmTHnVYO
         z8gw25R4Hq4sdvF1ohLxzBm8t3vY73YUGM2A3+ORRdll1BTa+Eg3dQPv4kOJ6L8Vqzr/
         HZ+e+C3pxPaN+jjSy/hpIeAPZE7L9NX4aGprlwA8QsmEFQK71Y9w4Qy5D9eHjYdq8u+a
         1TaA9TGOIZTdCP8zGpiooS64BrGjfitOYsuS4b8CyplDDWIk4K8XQAaYjGroCUzBMdzv
         wcSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314642; x=1796919442;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VftzgRBPi0gcY/BCaI7O8Cq5msLjzHMbEMfgi1dwx/M=;
        b=qu6Ho4XYFC616rY2XHgge0525acW1RiAwsE0gLadswYSiobC6CLGq9Kq2VYXOELrjW
         lOxrAoDpD99NQKN9c/YFmhk4sGGBbmorL7ybxzsqQQDm0CWpEDxmS4fn+lV1F3Zw+67r
         ESm4HwSXty93LxTWyLCcGMl4tX/dLhHlW+qLXGr6M7OvZFP/FuDTBo/G3D1SZZ22gJ/L
         POhE73k/IpdTrshoD/Rsakho8NfiJLXOLEA/SC9ecqjIaSmZ/XdZ3NMMNciS/mstpSis
         nuY1CSJFXzhidcKZ+mjn+uY0q32lEAij9uKhSZ6BYDaVInL4bCorWLt0k+noQZDp6sqX
         GZOw==
X-Forwarded-Encrypted: i=1; AL+hErH68pWE2cw6vOBhynvhI4J331Qyt4koauKvO1jTXTFVQm5y3QFze5qTIMKHxIsGweQEoLu9xtlJ9AA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1FJnjWxo4QdgSjLBpSw/9VhxUK6zCchdKE780WPQjAxyEElFZ
	q6yGH82vl3E86wxEBRm35VtaNaEzXqi8cXG4xqxlHK5KyRxFEIHZ/aGYYwCkPO3TACA=
X-Gm-Gg: AZFdTZdUdhHw4bMYz2/nFtlXkf9ceBWagdU+oNurGBjKEl4j7c1mDTWfPBy94zcSoJe
	ozXOt9a3+1f/AOiKm2iSbyTiM1aIBxSVSFJYdPbYYphaouiRV1dNKmUyvT6000Sel73e5CXpUF+
	WU6PrgkeynZSLVMZTT07s6QeFOrI5M2ri1dBjK9V+LCYzYtU788da3BRkBdQ0oLwShNJCnnRdAo
	Sec7UURkgAjVmLXywGZ4Zj1aGkpQT+tRco+XhUn0IfRUFIVk2gJ4CqzxryZ0uBBPY/JWJcvIOvG
	Bb3+mFsuRCHnL7K6lT44uw+HOtoylU3tZHsSzPyljnNeClVnmI2wioL0djzxMl5PQX1n1dzrmIN
	mU5NaM+G6xZH6E5ddz4Nwn/3tjZ35A5v84QdXVRvsg4h5//82LERQ8W8dLimyBB9aGhrDN88CiD
	mqdburn0R4TLbzmQQKfoDDAoYNmxx2hyvvI1TaCjos6RANx2GVShmOOYdFDeeCC1XyiINzHiWI3
	JD6zPCxMMS0hBgf/uqo1cv6FCclpJPfxPDyRVb95ms2LUbciI5XmdnSbDRA9rpF2HiIoMfM+5OV
	db92D2SxX101EeYJVXFf0mOwyz/apdxOlYaw+Z8YYEvwPjh0
X-Received: by 2002:aa7:c710:0:b0:6b7:37bf:13bf with SMTP id 4fb4d7f45d1cf-6bc9c4656admr1148186a12.4.1796314642231;
        Thu, 03 Dec 2026 08:17:22 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm17200198a12.25.2026.12.03.08.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:17:21 -0800 (PST)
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, sashiko-reviews@lists.linux.dev, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
 conor+dt@kernel.org
In-Reply-To: <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
 <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
Date: Thu, 03 Dec 2026 17:17:20 +0100
Message-Id: <179631464066.3767986.13287406761565723851.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5357; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=oXid1ja1wCbePz8Bhr/HGDWDuL8wha3QiO67heyYG0I=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC0wSYE6VPv7ofU5wUm/iC9VsP50I5jfvNvKtfLrT3P
 BH4pnR1RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZyV4yRofXvhLJlSeorZsY/
 Ny4O1Wlf3ezSfthM6dy3VANxsczKa4wMO9lnHhb65xhS8ijry/t5c+8Z9DBfsJLvWxZSkOKU03S
 SEQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 09:59 -0600, Alex Elder wrote:
> On 12/3/26 7:29 AM, Jerome Brunet wrote:
> > On 2026-12-01 12:22:47-06:00, Alex Elder wrote:
> >> On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
> >>
> >>> Thank you for your contribution! Sashiko AI review found 5 potential
> >>> issues to consider:
> >>> - [Medium] clk: tc9564: conflicting OF clock providers registered on
> >>>     same DT node
> >>> - [Medium] clk: tc9564: premature kfree() of reset_aux outside
> >>>     reset_dev_release()
> >>> - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
> >>>     COMMON_CLK_TC9564
> >>> - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
> >>>     multi-instance
> >>> - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
> >>>     header
> >>> --
> >>
> >> Summary of what's explained further below is that all of
> >> these are legitimate issues that I will address in the
> >> next version of the series.  The first one will take a
> >> little more work to resolve.
> 
> Thanks for your review.  I acknowledge what I'm doing in the
> next version (to be sent most likely today), below.
> 
> >> 					-Alex
> >>
> >>> commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
> >>> Author: Alex Elder <elder@kernel.org>
> >>>
> >>> clk: toshiba: introduce a TC9564 clock driver
> >>>
> >>> This commit adds a platform driver for the Toshiba TC9564 SoC clock
> >>> controller and registers an auxiliary device for the SoC reset controller.
> >>>
> >>>
> >>> [Severity: Medium]
> >>> Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
> >>> auxiliary_device_init() and auxiliary_device_add(), which are only built
> >>> when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
> >>> references when no other enabled driver selects AUXILIARY_BUS.
> >>
> >> This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
> >> for exactly this reason.
> >>
> >> I ran COMPILE_TEST builds on a bunch of architectures, but never
> >> saw this problem.  It looks like this already gets enabled on all
> >> the architectures that allow this to build (arm64, arm, riscv,
> >> loongarch, arc, mips).
> >>
> >> Anyway, I will add this select statement for version 5.
> >>
> >>>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> >>> [ ... ]
> >>> [ ... ]
> >>>
> >>> [Severity: Low]
> >>> This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
> >>> be unused leftovers from splitting out the reset driver, and
> >>> clock->gate_data is only written in gate_clock_setup() and never read.
> >>
> >> Yes the lock and reset-controller include were detritus that
> >> should have been removed when the reset driver was separated
> >> into its own file.  I'll fix this.
> >>
> >> It's also true that there's no need to store the gate_data
> >> pointer.  It gets cleaned up by devm_of_clk_release_provider()
> >> and we don't need it once the provider is added.  I will drop
> >> this field from this structure.
> >>
> >>> [ ... ]
> >>>
> >>> [ ... ]
> >>> [ ... ]
> >>>
> >>> [Severity: Medium]
> >>> Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
> >>>
> >>> Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
> >>> and gate_clock_setup() registers three OF clock providers on the same
> >>> dev->of_node.  Because the PLL and fixed-factor clocks are wired as
> >>> internal parents via clk_hw pointers and the DT binding only exports the
> >>> gate clocks, the extra providers mark the DT node initialized and run
> >>> of_clk_set_defaults() before the gate clocks exist.  Also, in
> >>> of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
> >>> gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
> >>> instead of -EINVAL.
> >>
> >> OK this was something I obviously didn't understand.  I followed
> >> the suggestion of setting up multiple hardware providers on the
> >> same device, and now Jerome's "That would means have a 2 cells
> >> controller" makes a little more sense to me.
> >>
> >> I'm going to have to look further into this and reconsider how
> >> to implement these different types of clocks.
> > 
> > You've registered 3 providers here on a single node but all you
> > can do in dt is <&clk N> and this will basically return a clock from the
> > first provider that does not error out.
> 
> Sashiko pointed this problem out as well, and I proceeded to
> address it.
> 
> > Even 2 cells is way too complex for the job as I previously pointed out.
> > 1 cell is more that enough. If you don't want the provider to expose
> > all the clocks, you are free do to so (though this is type
> > of filtering is rarely correct in the long run)
> 
> The next version registers a single provider for all clocks.
> That means there's just one clk_hw_onecell_data structure
> with a hws[] array covering all clocks.
> 
> The provider only exposes the gate clocks, and a custom "get"
> function passes back the clk_hw pointer found within a subset
> of the hws[] array that's associated with a (public) gate
> clock ID.
>

Well I think you don't anything "custom". There is nothing fancy about
your device. Just keep it simple

-- 
Jerome

