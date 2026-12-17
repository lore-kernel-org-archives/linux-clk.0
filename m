Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480708;
	b=M24SvZyLttUb3LCzp6JGQngYftRVt7s+SqLNxNPIx03b2JtLr/soeUJlK1z0GWiGngpt
	 Nj7k9xR27lUl2Pz7RgXp+j+0Ym5HR5bJMpT0rVkgOpW+5LT+RfaXoyV+x6yDnd8C1LmZi
	 1F11phAhCEw+0x65UxKuRSgtHm/AixSIqFYUGocwWDefDcTdiD9H2ljkf0TLf/Z/Z+451
	 evY8dAXXoiO4FiD4Hq90jsFsyWxtm2VNLZWS9MnDBItZ2A1GcVRZGCQJFVxwgnje3lh7w
	 5fg2RpQwjoTrylmKJtIAHH1qKdxz9YKiAhEBeBfR5W2AL1eTLSmpWy0HdXhz9jPKZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VkjYcyO/pKiGw83a2d/IQGs0B4yEvwu8hCb0qugXxvI=;
	b=JZC11SN7boS+Z36W6zsWtAsRts+q2AOiv4D5q66Xuya7RrblF/EDkSPSnGkZzaTpmhFP
	 TLwexlPaA5EPeWrBuKwjV9zkyRnxlZ/Wy+Xs4TYU7iuZOAGk4Js3tN4qLMdoNX5mDo0Eq
	 h4b9oJ3YkxAoh0Q4PHXTGQWyZye5OC7AMWcPfHjNPUDnUDoWeYgljKnoIxvlrQM0pLgTL
	 FRkRG8fCNJZUq9fhc65+VAs5c/shE4edQVmEFVoDIMn7zecvtHYODqDsJBJjeiNW0UmfW
	 AhnsHhFaqYnjhbfRL5yPCbpG8gGR6vSQk7nbNcC6tAeTZg4//oy7cb4s9r3LOYCaf3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MezFGKlD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BF8606A31D;
	Thu, 17 Dec 2026 04:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MezFGKlD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62691F00936;
	Thu, 17 Dec 2026 04:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480707;
	bh=VkjYcyO/pKiGw83a2d/IQGs0B4yEvwu8hCb0qugXxvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MezFGKlD2jr9ci78mVYntClOpdJFwt+1wAU2l3f5yEvhdjbr7jNHuj8haJT3l8wM8
	 ThUJQZSxrH2LGndKyTx7ogVUBjzSeJk7PzwmvRIelA/oQsfqYgpfnnB2hovR/F0fed
	 TM5wprwHklVHJy2hgaJq/TtN/s0lAKTIgyoviAMLGmstYvssq3VC532WTvLvQubh9t
	 50283lb0hXcZcjdrxfeCcnMlVEBfxR3vBjTTT6THIS5rQ+/zoxZD079KuOfU2Dl9Yn
	 bBGxHsFTwwT9mdO58gleyJpRvOIt6fRYeee+egYhdxAhGS2D3AbEgog39h7P8ueM//
	 JoroszIusVIdA==
Message-ID: <sashiko-outbox-274454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:11:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: sparse video_cc_seca_resets maps holes 5-7 to PLL0
  register 0x0
- [Low] clk: qcom: undocumented CLK_SECA_VIDEOCC removal leaves Seca
  without Kconfig
--

commit cb1bc47262b85a86319e1e720f6d7f72b2e8d660
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: videocc-glymur: Add support for Seca

This commit adds support for the Seca video clock controller by reusing
the Glymur driver with Lucid OLE PLL0 settings and a Seca-specific
descriptor that omits the MVS1 path, while removing CLK_SECA_VIDEOCC
from Kconfig.

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index b728ade0e3edb..0db68115a9ff4 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
> =20
> -config CLK_SECA_VIDEOCC
> -	tristate "Seca VIDEO Clock Controller"
> -	depends on ARM64 || COMPILE_TEST
> -	select CLK_GLYMUR_VIDEOCC
> -	default m if ARCH_QCOM
> -	help
> -	  Support for the video clock controller on Qualcomm Seca
> -	  devices.
> -	  Say Y if you want to support video devices and functionality such as
> -	  video encode/decode.
> -
>  config CLK_SHIKRA_GCC
>  	tristate "Shikra Global Clock Controller"
>  	depends on ARM64 || COMPILE_TEST

[Severity: Low]
Should CLK_SECA_VIDEOCC be removed here without a replacement, and without
mentioning the Kconfig change in the commit message?

drivers/clk/qcom/Makefile only builds videocc-glymur.o under
CONFIG_CLK_GLYMUR_VIDEOCC or CONFIG_CLK_NORD_VIDEOCC, which select
CLK_GLYMUR_GCC and CLK_NORD_GCC respectively.

Deleting CLK_SECA_VIDEOCC leaves no way to enable qcom,seca-videocc in a
Seca-only config without pulling in another SoC's GCC driver, unlike
commit 0e7bd6d5fac7 ("clk: qcom: videocc-glymur: Add video clock
controller support for Nord").

> diff --git a/drivers/clk/qcom/videocc-glymur.c b/drivers/clk/qcom/videocc=
-glymur.c
> index 2776140de3555..eecdef657ff9a 100644
> --- a/drivers/clk/qcom/videocc-glymur.c
> +++ b/drivers/clk/qcom/videocc-glymur.c

[ ... ]

> +static const struct qcom_reset_map video_cc_seca_resets[] =3D {
> +	[VIDEO_CC_INTERFACE_BCR] =3D { 0x80dc },
> +	[VIDEO_CC_MVS0_BCR] =3D { 0x8064 },
> +	[VIDEO_CC_MVS0C_CLK_ARES] =3D { 0x804c, 2 },
> +	[VIDEO_CC_MVS0C_FREERUN_CLK_ARES] =3D { 0x805c, 2 },
> +	[VIDEO_CC_MVS0C_BCR] =3D { 0x8030 },
> +	[VIDEO_CC_MVS0_FREERUN_CLK_ARES] =3D { 0x808c, 2 },
> +};

[Severity: Medium]
Can the sparse holes in video_cc_seca_resets[] silently corrupt
video_cc_pll0 when an omitted reset ID is requested?

VIDEO_CC_MVS0C_CLK_ARES is index 8, so omitting indices 5, 6, and 7
(VIDEO_CC_MVS1_FREERUN_CLK_ARES, VIDEO_CC_XO_CLK_ARES, and
VIDEO_CC_MVS1_BCR) leaves three zero-initialized entries within
ARRAY_SIZE(video_cc_seca_resets).

Because fwnode_reset_simple_xlate() accepts any ID below nr_resets and
qcom_reset_set_assert() does not reject zeroed entries, asserting or
deasserting one of those IDs toggles BIT(0) (PLL_OUTCTRL) at register 0x0
(video_cc_pll0's PLL_MODE) and returns 0 instead of an error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D10
