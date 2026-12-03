Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296668;
	b=OldXlv2Ol5CH6vPGhBBgU8nIQ7JLs63eiQ8EzSVlpwntw2oc1oYHvS3YXPpjKC1TOKd1
	 M3Na17eKe9uhGTmvSNcvRw4c5f96dIknEsgOTTr3/ErCQkswsDiL9LlHxkU6eCwz0KCay
	 NnQM1xprjHr46mCIYtar73K3ruiZ8VYqBouoQSMdJauRPuN+v26vzZdbldB59cZaJWAx9
	 ClK2NFP8h80ZOJou6Lj2oONavN/aXagnD8jKGNM9CpjWdcbAxc2L4PYzP8u0sbY4O/Dzl
	 H2P6dxb9ERylyWL0m1ULo7NR/G47dfz9nyVkTsYHQPm+V/D4Bguf3addO1jM98bhtOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296668;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ztq1/H2TCgOQWgxh5GR89bt5L/bvKeElQpCuM8W1WxE=;
	b=R6hzVQZlakRIOHZrzrFMKtyjWXSBo1Q8Cj62u44MYGQp3k7qRTWhcbJRgbjsxyYt/vt1
	 zk06zXZfv5d1Tv41M+IMTn1RsPfeFnpwMlK8nE3BYq6D/BktlmNv+uhQuf1llgVnlFJeG
	 MWiPZTMp2kFv+Q6pCSlb0Ox+666+vN0RJe3FO1Cg+MNiJG725255BtoQ6F2++yLPdWpJ8
	 G/3z3k4dTzrwUFoe+iWczwKRMt0lIE+LG/3FQ4Ng84HzPCVQHSIu849AqzEMbVuGLIAiC
	 IP9m0gYDmHfcSlvZtR1715JHQCct+HKlka1Lbr4QwfHhxsAtmGSOGFfStJw84FfUbPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkEyJdkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8277A606A322;
	Thu,  3 Dec 2026 11:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkEyJdkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229B21F000C1;
	Thu,  3 Dec 2026 11:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296668;
	bh=Ztq1/H2TCgOQWgxh5GR89bt5L/bvKeElQpCuM8W1WxE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JkEyJdkMh7VGL0YdEUppl9Ce2JDDdBk7MtmKMpYk90IP20rUYvANe58YoTKGs0Rb9
	 vKeoh63uDpbK6cEs2OZGhVBFvnw50qF5dxYH8aBHVUoL4y3jUvPEtkOtLhSDzSd9Jv
	 fiIWR8iXbNoVoUltRNDzOkbLexzSUcEy3hnmLsJ6DMnNo7fC112Lg5VUl3f2TLhxgx
	 ASSQd9gCfmrP9UZpktq56meR+2bEpKzp1X2F01cZLOvFlVN2zZfNWixyDsGg/WTnGW
	 o/LncuxaH1ljJn7ZZ2iNM4SStdUxZaYH8145pQuaOAzOxTKapSDRI9DJobdxR6LRKt
	 79M9rjb+ITIAw==
Date: Thu, 3 Dec 2026 18:57:20 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Richard GENOUD <richard.genoud@posteo.net>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
Message-ID: <axFLENpRAYMS7omd@xhacker>
References: <20261130170352.12853-1-jszhang@kernel.org>
 <20261130170352.12853-8-jszhang@kernel.org>
 <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>

On Thu, Dec 03, 2026 at 10:29:02AM +0000, Richard GENOUD wrote:
> Hi Jisheng,
> 
> Le 30/11/2026 à 18:03, Jisheng Zhang a écrit :
> > Support the SoC and MCU reset controls exposed by the SL2610 system
> > controllers. Match the MFD-created platform devices, use the parent
> > syscon regmap and register each reset provider against the parent DT node.
> > 
> > Handle both pulse resets and sticky resets with assert/deassert controls.
> > 
> > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > ---
> >   drivers/reset/Kconfig        |  13 ++
> >   drivers/reset/Makefile       |   1 +
> >   drivers/reset/reset-sl2610.c | 224 +++++++++++++++++++++++++++++++++++
> >   3 files changed, 238 insertions(+)
> >   create mode 100644 drivers/reset/reset-sl2610.c
> > 
> > diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> > index eda9c698a95f..981d3ec29595 100644
> > --- a/drivers/reset/Kconfig
> > +++ b/drivers/reset/Kconfig
> > @@ -358,6 +358,19 @@ config RESET_SUNXI
> >   	help
> >   	  This enables the reset driver for Allwinner SoCs.
> > +config RESET_SL2610
> > +	tristate "Synaptics SL2610 Reset Driver"
> > +	depends on ARCH_BERLIN || COMPILE_TEST
> > +	depends on OF && HAS_IOMEM
> > +	depends on MFD_SL2610_SYSCON
> > +	help
> > +	  Support the reset controllers in the SoC and MCU system control
> > +	  blocks of Synaptics SL2610 SoCs. Both pulse and sticky reset lines
> > +	  are supported.
> > +
> > +	  To compile this driver as a module, choose M here. The module will
> > +	  be called reset-sl2610.
> > +
> >   config RESET_TENSTORRENT_ATLANTIS
> >   	tristate "Tenstorrent atlantis reset driver"
> >   	depends on ARCH_TENSTORRENT || COMPILE_TEST
> > diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> > index 489fafd6bbe3..d28276a4f2ea 100644
> > --- a/drivers/reset/Makefile
> > +++ b/drivers/reset/Makefile
> > @@ -42,6 +42,7 @@ obj-$(CONFIG_RESET_SCMI) += reset-scmi.o
> >   obj-$(CONFIG_RESET_SIMPLE) += reset-simple.o
> >   obj-$(CONFIG_RESET_SKY1) += reset-sky1.o
> >   obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
> > +obj-$(CONFIG_RESET_SL2610) += reset-sl2610.o
> >   obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
> >   obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
> >   obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
> > diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> > new file mode 100644
> > index 000000000000..dc55a05d29d8
> > --- /dev/null
> > +++ b/drivers/reset/reset-sl2610.c
> > @@ -0,0 +1,224 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * Copyright (C) 2026 Synaptics Incorporated
> > + *
> > + * Synaptics SL2610 reset driver
> > + *
> > + * Author: Jisheng Zhang <jszhang@kernel.org>
> > + */
> > +
> 
> [...]
> 
> > +
> > +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> > +			       unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (!cfg->sticky)
> > +		return -ENOTSUPP;
> 
> Prefer EOPNOTSUPP over ENOTSUPP

The reset core use ENOTSUPP, so I follow its style.

Hi Philipp,

which do you prefer?

Thanks
> 
> > +
> > +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> > +}
> > +
> > +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> > +				 unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (!cfg->sticky)
> > +		return 0;
> > +
> > +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> > +}
> > +
> > +static int sl2610_reset_reset(struct reset_controller_dev *rcdev,
> > +			      unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (cfg->sticky)
> > +		return -ENOTSUPP;
> ditto
> 
> 
