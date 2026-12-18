Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621264;
	b=RCXMYuPV4tCKAWqosYCAm2GxAgikvBphB5QwCdLLLATSlJJgDS+f+IO/3AEGtwOMqixw
	 ZmfjvaaZQBoSjE0WssXBa1MPhc5TPHc4mPwKCprnKNA+vaxyC0EjKIB3X6THJMCgu7tVV
	 gc6bLb9lJpqTcDMdQgywAhZ4a+2ILKnmCrDftUm2r4LOjM4ggdmnOaHykCDlA36p/YyNa
	 sJoa6LpOvh+IZ+gcgIVf0gUEzl55KLcpYvw9npCmMI0HJAJhI50vMl57gklNctAIFRyzx
	 CgMOPzRlXwaTjIBhvHc4NDjtOTTibaNbGRy9VV5eYo+wo5b1//QGi6cA/cotZQqGQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ysEw5Ez+gZUCCXT3/5wXSeQF/RSMEdOX3jWvKGtk9Eo=;
	b=iRrQX4YLS5iekMswVPhE2OtZx4z0RvVBhhSp+jLlXBxpMX2R4PqBVxyp9/hJSJv+6ghE
	 SwOF2tWGNEH8mYL21bnlyGY4jIm+vu8cLz1OMbxrlmfSeQz6XxcRFFn1MMFdLsh6kZRZk
	 JJs1VMkuryYPxxJrw4Kr+foi41FtnOkAz23rkuWBYa2em7hzqbg6FcXwihV7zkZXjkf0C
	 o0nNId1Dxezm/6563GTKTOFZIY+J5S0Ykp4YXh5uokQn/BODQiajDVlzQ4FKhOSHIJdJV
	 B5qVEgygJ60b4ErSbBFL/7mxtr+J/qlrBUa9oDD41cLX+cS5gFGRu94fgpDpzurF5Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQI0UniB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A7A606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQI0UniB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978961F000D9;
	Fri, 18 Dec 2026 19:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621263;
	bh=ysEw5Ez+gZUCCXT3/5wXSeQF/RSMEdOX3jWvKGtk9Eo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IQI0UniB/ufYuXqtgp4KaM2K2uW3pKAnbRTDG1bvD8GKafpaOVIPinWHIxZ/bZSiC
	 iIen5bMrQpWdJ1WImrfOw8U4hG3G529MaYwqkYFE7HvzUZ9Fy+5WUfceCDlEPwYDen
	 whAV/XWwL2J92gReUqdafEhre18ogIr2EEuts35tpA8p7aHSSzC7DHNmH/75bBGZS/
	 YHf+/9BoEUWJYxn7eRhm5QVxknFlpQyMDnkD3SY2kcGOES36phzdmJx//gKHSmdVLV
	 v/aLly9RBNq8lohntTlIRPm28OzhNehP+VwMKnapFLIKaLr8BhkdvSAJzQ8KOyak5H
	 zFNy8o6yDZ/ow==
Message-ID: <sashiko-outbox-278488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:14:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: meson: missing Fixes trailers for vid_pll_div
  CLK_SET_RATE_PARENT bug
--

commit 89a4976ee63a2b3e12caf8ece514dcf2423e8f80
Author: Jerome Brunet <jbrunet@baylibre.com>

> clk: meson: drop CLK_SET_RATE_PARENT from the read-only vid_pll_div
>
> On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
> CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
> determine_rate(). The framework handles such a clock as a pass-through
> clock and sends rate requests to hdmi_pll without change, but this clock
> divides the rate of its parent.
>
> Remove the flag. A rate request no longer goes to hdmi_pll through this
> divider.
>
> When read-write ops are added for this divider, they will need
> determine_rate() to use CLK_SET_RATE_PARENT.
>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

[Severity: Low]
This looks like a bug fix for forwarding unscaled rate requests through
the read-only vid_pll_div clocks.  Should this include Fixes tags for the
commits that introduced them?

  Fixes: a8080f247bcd ("clk: meson-gxbb: Add video clocks")
  Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
  Fixes: 57b55c76aaf1 ("clk: meson: S4: add support for Amlogic S4 SoC peri=
pheral clock controller")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-ra=
nge-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D8
