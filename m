Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834844;
	b=qA+BN2lQP0hfOBB+Rj3f7jRuKCbMFf1ouOf1d+GXvSWQ+65SXFhVv7vk6/JPtsGtUboE
	 kIlxkx1h4VHUcjwbnfESGj2yFpacsFck6ir/BTZqGnxhl73y9GRA0vuw3F90cdc1VoFR8
	 5RnUHnitO/AD2yNwQC/imv/VA8iHfxjGb/89OosCmvk/+g/LOTx1PaC6T2/o+dcq44zQi
	 0xCErtKiuz2th5cZVvf6rWg4IC78MaOpVAZb9CMOmlniopaXvyyIpa4Zlwx1A+6PluO60
	 ovvtHBiDCBGZtkyS1ihkIR9wqQ2pRzJyvee0R7JB+TXe/36fKpsMrenKKKcxpd/VRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hYnU19e/159KQ1iKdOIQIIqhKMfISA89l9GcAmbDku0=;
	b=RPJCZvJ7LLtPvC1PmouKBAsDEOrjM3Z+RjSJNwqa/KTJxmY3wT72h5W5dtdwyuPre1lc
	 VTlc2IsEu9kwd/7iqhV3U77MHIPdWLzcWjSQtmbJ61Mx8u3ieK4MXjBs+H1BPcJjEFTJs
	 i6vuKZt1S6D2OQwOhfcyv6F9kp68fPKJJEtipbj4/uN1JL4GPUU6UuBG06Mtlv2AftUo+
	 5Id/H5amaA0Qqn9lZjWla4yl8y9Twz8YDnxFwkcQcAqdBf/t9ZbybU2TzfXf7/vPNH3zS
	 FeUue516i1DnZz2xxzSfEaOC5RQRjhbbftvitQy3UlA7DLlIU2B/zvO1ydSTKnz0nOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T3boQzNh;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BC1606A330
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 16:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BC1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T3boQzNh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so10087195e9.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796834841; x=1797439641; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hYnU19e/159KQ1iKdOIQIIqhKMfISA89l9GcAmbDku0=;
        b=T3boQzNhb857hjIi8EcuJ5Fw23Q0vlWSfYq/89dowZakSjmWSDcaEyReaK4XtUHpEw
         AcVGexKXOie2ngM52yz1fygnpQsjtYXTBpiBMntOSrddDcq8LpxAC5F5XcTLGcNfyDOJ
         z4OfL//0tsZ9I4HzBU2me53lqCRovfNgJxiP6A3nS8tulFueyo4OCZ/YXEl4yevylEr0
         AD5X77wBXsAoQ+IDQNabHxHNUwvUXdHV/5VJycL+3TYPeOxlqGFMGCGKMOcHRUqyn1UQ
         4KlMa4pmZFJ0eYBnlVKCXaMnpB8fHLDC+9YKRin326MnaU2ux8z5tAZ/byFbmveOIptQ
         relQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834841; x=1797439641;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hYnU19e/159KQ1iKdOIQIIqhKMfISA89l9GcAmbDku0=;
        b=PPjisAqsOpuWQ070Lg/a1DCSTtJ6LWc40BQXn2284hsdxyF5BsK5PGkhjFlYrukkSN
         wMwRBW63qNU8m+/CAO31FqBbEjMGfio79kq8ga/e8S/seDX2VsnuHCE3VWwbM8hJcydp
         fRmMQHwgZDW2nD4zD2MM0Weda3tglfeootHAdj3RzB53/MnFAV7MHuPHyqbvH3rqTXEP
         tG3PHrl54OXwR/OK77bE+GpKwgv91tqG+lQ4BFXws9a72SsIUWZgUjBQWkK4bJSZ+CnJ
         AvO+aO6LuMWhopdzkZlx90MalWoSG3scAFB9+lxjx2NnXmIuYcqshNtNrghYtYrNflBa
         xJYQ==
X-Forwarded-Encrypted: i=1; AL+hErHgV6xO5uNtB6xNSvmO/1vC05smoTVEVlKsMCk+WuV0+xOk0Wd1CLrbC7y3GYSoqGLd6WUYY9JLaow=@vger.kernel.org
X-Gm-Message-State: APuU4Z8L6O1P0MH2cIQ+YhG5jLtDHVI8jPiCVdk+N3OLLONYMhqWtGDN
	WO/P2AgoDXre82/I1oPAokI+yQBrsCEfonEs2hbeqK2iwv5blpMtus2bC5IQP/lWRAU=
X-Gm-Gg: AZFdTZdIJLXfmGvAinW/OtLCPho8vCfLBO6qSFMXGcR4STkjh+C/8h4RN8sBNXfQyfz
	ywioR37XDXYHCmA47g8zEiN3cE2XL7mo/KKPB7Z6CbaxdD3Wc+7Kyu9YjySaRD7MN+bFkhK0CSw
	M2CfV9MDn7PAhC9NYnaBRseYOgzhVlwuTPe2Kk6YE6PD9r+RlhWiZYBQkcbOmttXYOclQ5EC0ld
	rJJy4rK7jmfMIyczJQ6OWW5ZhLUwXFCXwz5rxcAaKXckj9CeWD2CMsgBgsWcqMxc5zi8GFYHXLX
	DRt6wW3lgmg4PZa3tRV672HFtU9khITf0BFk6vpzs4t/pOkUXt7wwPeDjdgFmgWyqPGhUJT3JCj
	VEazoHCuoKRdcSjW7SKxsDpBZi1+8HsQRNc/k7/Oni8NJ0KomjlV6Wk6V+6X8Agtkb3PYtt546h
	BFpV4IDj6Y/hzIj8FP+qS9FXW6JmuTtRTlUaRLUnX45fRgkiW9wbul+ird6nH4nIcRLCO6w5z6r
	JbI2BbSryZ+fm+pIfYX9uXA1AJcWtBYKA1dyKE7/fLMEZDvJuIAl3XOdUQHJOjTCVwdKYG2jfzk
	OgKQZiUxjA3f5Ponin0HDR1KRFu/ontkzugdJL8UHLuEd6LB
X-Received: by 2002:a05:600c:4e46:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bc0ed27e33mr67294265e9.7.1796834841637;
        Wed, 09 Dec 2026 08:47:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19de28b4sm513385e9.3.2026.12.09.08.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:47:21 -0800 (PST)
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
Subject: Re: [PATCH v6 3/4] clk: toshiba: introduce a TC9564 clock driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261209132001.1163105-4-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
 <20261209132001.1163105-4-elder@riscstar.com>
Date: Wed, 09 Dec 2026 17:47:18 +0100
Message-Id: <179683483840.3916230.14429920341807629305.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=11536; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=a4iFGRdn3Q2KCkmgZAdOvmrPkr9PbuYbBz8BMQRLa/E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmSbRI3ZFQEc44vLuVKK1n9IMv98Bn5hfxL5yqd7rsx0
 ebOahH1jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEzk5HtGhqM5H5e6fJ/WMSc9
 Jd3vuk+pxaky5nnTnTq2rb37PffQy9uMDP/CzuVe5pnZKpk+4Rn7l61Xohpvd0rsC/9Y/HrRxvQ
 cPw4A
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
> 
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
> 
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Definitions found in
> <linux/soc/qcom/tc9563.h> specify the interface between this driver
> and the reset auxiliary driver.
> 
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v6: - Added more comments explaining things.
>     - Now call clk_get() on the oscillator to ensure it's registered
>       by the time we need to use it.
>     - Now verify the oscillator rate is 25 MHz.
>     - Use standard of_clk_hw_onecell_get() when registering the clock
>       hardware provider, which only publishes gate clocks.
>     - Reordered a few things when creating the reset device to avoid
>       use-after-free.
>     - Made a few other minor code changes.
> 
>  MAINTAINERS              |   1 +
>  drivers/clk/Kconfig      |  10 ++
>  drivers/clk/Makefile     |   1 +
>  drivers/clk/clk-tc9564.c | 341 +++++++++++++++++++++++++++++++++++++++
>  drivers/misc/Kconfig     |   1 +
>  5 files changed, 354 insertions(+)
>  create mode 100644 drivers/clk/clk-tc9564.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bd41311cd591..c71b4f4df78c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28338,6 +28338,7 @@ M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> +F:	drivers/clk/clk-tc9564.c
>  F:	include/dt-bindings/clock/toshiba,tc9564.h
>  
>  TOSHIBA TC9564 PCI DRIVER
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index b005b95f3475..ea9e0ddf3ace 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>  	help
>  	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>  
> +config COMMON_CLK_TC9564
> +	tristate "Toshiba TC9564 clock support"
> +	select AUXILIARY_BUS
> +	imply RESET_TC9564
> +	help
> +	  This enables support for the clock controller embedded in the
> +	  Toshiba TC9564 SoC.  It is also required to support the embedded
> +	  reset device, which is represented as an auxiliary device created
> +	  by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>  	tristate "Clock Driver for TI TPS68470 PMIC"
>  	depends on I2C
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 52d138d4ffc8..a11a8326d79c 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -111,6 +111,7 @@ obj-$(CONFIG_COMMON_CLK_SI570)		+= clk-si570.o
>  obj-$(CONFIG_COMMON_CLK_SP7021)		+= clk-sp7021.o
>  obj-$(CONFIG_COMMON_CLK_STM32F)		+= clk-stm32f4.o
>  obj-$(CONFIG_COMMON_CLK_STM32H7)	+= clk-stm32h7.o
> +obj-$(CONFIG_COMMON_CLK_TC9564)		+= clk-tc9564.o
>  obj-$(CONFIG_COMMON_CLK_TPS68470)      += clk-tps68470.o
>  obj-$(CONFIG_CLK_TWL6040)		+= clk-twl6040.o
>  obj-$(CONFIG_CLK_TWL)			+= clk-twl.o
> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> new file mode 100644
> index 000000000000..b9c0bcb0d92e
> --- /dev/null
> +++ b/drivers/clk/clk-tc9564.c
> @@ -0,0 +1,341 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/clk-provider.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/slab.h>
> +#include <linux/soc/qcom/tc9563.h>
> +
> +#include <dt-bindings/clock/toshiba,tc9564.h>
> +
> +/*
> + * The Toshiba TC9564 is an SoC accessed by a host system through the
> + * upstream PCIe port on the PCIe switch it implements.  The chip includes
> + * an embedded PCIe endpoint that provides access to various peripherals
> + * within the SoC via its BARs, including a simple controller to gate
> + * internal clocks, and a reset controller.
> + *
> + * A 25 MHz input oscillator drives an internal PLL.  A set of fixed rate
> + * clocks is derived from the PLL, and a set of gate clocks are children
> + * of the fixed rate clocks.  An auxiliary device is created by this driver
> + * to represent the reset controller.
> + */
> +
> +/*
> + * Two registers implement the bits that control whether our clocks are
> + * enabled.  These offsets are relative to the address space defined in
> + * devicetree.
> + */
> +#define CLOCK0_OFFSET	0x0
> +#define CLOCK1_OFFSET	0x8
> +
> +struct fixed_init {
> +	const char *name;
> +	unsigned int div;	/* Rate is PLL rate divided by this */
> +};
> +
> +struct gate_init {
> +	const char *name;
> +	unsigned long parent_rate;
> +	u8 offset;		/* Control register offset (0x0 or 0x8) */
> +	u8 bit;			/* Bit in the control register (0-31) */
> +	bool critical;

flags directly instead of critical indirection ?

> +};
> +
> +/* Device IDs used for auxiliary bus reset devices */
> +static DEFINE_IDA(reset_ids);
> +
> +/*
> + * Fixed clocks are derived directly from the PLL, which runs at 1250 MHz.
> + * Each fixed clock divides the PLL rate by an integral amount.  No two
> + * fixed clocks have the same rate.
> + */
> +static const struct fixed_init fixed_init[] = {
> +	{ .name = "312.5MHz", .div = 4, },
> +	{ .name = "250MHz", .div = 5, },
> +	{ .name = "125MHz", .div = 10, },
> +	{ .name = "62.5MHz", .div = 20, },
> +};
> +#define FIXED_COUNT	ARRAY_SIZE(fixed_init)
> +
> +/*
> + * Each gate clock runs at a fixed rate, determined by the rate of a fixed
> + * rate parent clock.  Bits in two registers are used to enable/disable
> + * these clocks.  Gate clocks determine their parent by finding the fixed
> + * rate clock that has the desired clock rate.
> + */
> +static const struct gate_init gate_init[] = {
> +	[TC9564_CLK_MAC0_TX] = {
> +		.name = "MAC0-TX",
> +		.parent_rate = 312500000,
> +		.offset = CLOCK0_OFFSET,
> +		.bit = 7,
> +	},
> +	[TC9564_CLK_PCIE] = {
> +		.name = "PCIe",
> +		.parent_rate = 250000000,
> +		.offset = CLOCK0_OFFSET,
> +		.bit = 9,
> +		.critical = true,
> +	},
> +	[TC9564_CLK_I2C] = {
> +		.name = "i2c",
> +		.parent_rate = 62500000,
> +		.offset = CLOCK0_OFFSET,
> +		.bit = 12,
> +		.critical = true,
> +	},
> +	[TC9564_CLK_MAC0_RX] = {
> +		.name = "MAC0-RX",
> +		.parent_rate = 312500000,
> +		.offset = CLOCK0_OFFSET,
> +		.bit = 14,
> +	},
> +	[TC9564_CLK_MSIGEN] = {
> +		.name = "msigen",
> +		.parent_rate = 125000000,
> +		.offset = CLOCK0_OFFSET,
> +		.bit = 18,
> +	},
> +	[TC9564_CLK_MAC0_125M] = {
> +		.name = "MAC0-125MHz",
> +		.parent_rate = 125000000,
> +		.offset = CLOCK0_OFFSET,
> +		.bit = 29,
> +	},
> +	[TC9564_CLK_MAC0_ALL] = {
> +		.name = "MAC0-ALL",
> +		.parent_rate = 250000000,
> +		.offset = CLOCK0_OFFSET,
> +		.bit = 31,
> +	},
> +	[TC9564_CLK_MAC1_TX] = {
> +		.name = "MAC1-TX",
> +		.parent_rate = 312500000,
> +		.offset = CLOCK1_OFFSET,
> +		.bit = 7,
> +	},
> +	[TC9564_CLK_MAC1_RX] = {
> +		.name = "MAC1-RX",
> +		.parent_rate = 312500000,
> +		.offset = CLOCK1_OFFSET,
> +		.bit = 14,
> +	},
> +	[TC9564_CLK_MAC1_125M] = {
> +		.name = "MAC1-125MHz",
> +		.parent_rate = 125000000,
> +		.offset = CLOCK1_OFFSET,
> +		.bit = 29,
> +	},
> +	[TC9564_CLK_MAC1_ALL] = {
> +		.name = "MAC1-ALL",
> +		.parent_rate = 250000000,
> +		.offset = CLOCK1_OFFSET,
> +		.bit = 31,
> +	},
> +};
> +#define GATE_COUNT	ARRAY_SIZE(gate_init)
> +
> +/* Caller must free the returned pointer */
> +static const char *clock_name_alloc(struct device *dev, const char *name)
> +{
> +	return kasprintf(GFP_KERNEL, "%s-%s", dev_name(dev), name);
> +}
> +
> +/* Initialize the PLL (parent is the input oscillator) */
> +static struct clk_hw *pll_register(struct device *dev)
> +{
> +	const char *name __free(kfree) = clock_name_alloc(dev, "pll");
> +	struct clk *parent;
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	/*
> +	 * Since we're looking up by devicetree index, we can't be sure the
> +	 * parent clock is registered yet (it might be an orphan).  If we
> +	 * look up the parent clock first we can proceed safely (we'll get
> +	 * -EPROBE_DEFER if it's not ready).
> +	 */
> +	parent = of_clk_get(dev_of_node(dev), 0);
> +	if (IS_ERR(parent))
> +		return ERR_CAST(parent);
> +
> +	/* We assume the oscillator runs at 25 MHz, so make sure that's true */
> +	if (clk_get_rate(parent) != 25000000)
> +		return ERR_PTR(-EINVAL);
> +	clk_put(parent);

I agree the sashiko here and honestly I'm not sure the check is worth doing.


> +
> +	return devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
> +}
> +
> +static struct clk_hw *fixed_clock_register(struct device *dev,
> +					   struct clk_hw *pll_hw,
> +					   const struct fixed_init *finit)
> +{
> +	const char *name __free(kfree) = clock_name_alloc(dev, finit->name);
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	return devm_clk_hw_register_fixed_factor_parent_hw(dev, name, pll_hw,
> +							   0, 1, finit->div);
> +}
> +
> +/* Return the clk_hw pointer for a fixed clock having the given rate */
> +static struct clk_hw *fixed_hw_find_by_rate(struct clk_hw **fixed_hws,
> +					    unsigned long rate)
> +{
> +	for (u32 i = 0; i < FIXED_COUNT; i++)
> +		if (clk_hw_get_rate(fixed_hws[i]) == rate)
> +			return fixed_hws[i];
> +
> +	return NULL;

Unless the HW actually scans the parents to make the links depending
on runtime rates, which I highly doubt, don't do that.

Please dont invent new fancy parenting schemes.

Describe the topology as it exists. Those gates are wired to specific parents.
Just pass the ID of the parent. This is what I have been asking for since v3.

> +}
> +
> +static struct clk_hw *gate_clock_register(struct device *dev,
> +					  struct clk_hw **fixed_hws,
> +					  const struct gate_init *ginit,
> +					  void __iomem *regs)
> +{
> +	const char *name __free(kfree) = clock_name_alloc(dev, ginit->name);
> +	unsigned long flags = ginit->critical ? CLK_IS_CRITICAL : 0;

Per the v4 discussion, the driver is where the reason for
CLK_IS_CRITICAL belongs. Please add a short comment on the I2C and PCIe
entries (or on the critical field) saying why these two gates must never
be turned off.



> +	void __iomem *reg = regs + ginit->offset;
> +	struct clk_hw *parent_hw;
> +
> +	if (!name)
> +		return ERR_PTR(-ENOMEM);
> +
> +	/* Each gate clock's parent is one of the fixed rate clocks */
> +	parent_hw = fixed_hw_find_by_rate(fixed_hws, ginit->parent_rate);
> +	if (!parent_hw) {
> +		dev_err(dev, "failed to find %lu parent\n", ginit->parent_rate);

Nit: probe() already reports the failure with dev_err_probe(), so this
prints two errors for one failure.

-- 
Jerome

