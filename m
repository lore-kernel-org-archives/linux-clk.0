Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837769;
	b=z+b5vy0/hnXcsIbuOlziUyDaMRt/8tIwjCE0RH43BYQtUUVQJB4nYe6g7wVLOOGuy9c4
	 XjiK3u4O5RPV+udr5ZOLV7ojkcS9e+q6zBz6cFJtF+PyjzJ9L0ZCz7QTN5gvLn/X3DWEo
	 r/DLeaCGNWBh75igEgoNzvwaqtXRFQKDIoA+v8J+HXgRpHsAQjDQl7d+BL3vuWeDbvu2P
	 4U3PuaOA/lxHoE0D0JJQbZ/TzCNTzFwObR4h3uY/htpWGVQGDW4GNW+vViKIukz4sAjV3
	 1AroHcPna1BycUwU5QqUWlu6SvrYhwdYqkYKHmQjAwkrPhCSjSbXoz0O5JiXUsmpN2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sPx2/oQWnn4kPYyWTKC5v6CjRlsxsUIAI/kLxPL2lOU=;
	b=wv2hXHzH6dOHPuHqF7eqd0qWrtamqLZIU491tF5tF0kHzxdixHL9P3SLoxL0rXKOs0UO
	 iksjHHegUox9icyoIaU5kXvnw/V0jBvLjr/rmhbmLx0d+kSYofe/Oph2DcS8bh8uLMbw6
	 JggOvwOAM+LH0hgd94RwzKTRTOTf7tkXK0QyZqqlaxKVmnWMFtuwLIH/UTAoopv5LYQjl
	 Nh2TQHNwpnYI6K9LqLgq2TKyOQcDdzvnLSBtsRvt0xaJYK3Fqsc3xytAd+BLqDVKrWjXG
	 pUhHkhYYK3SUwSQYqxy2i/48d2GsG0oLQcCGC0MWVehKkVsLoxjd3TUjedNgG8CBibQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2I3S8cwF;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269B3606A330
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 17:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2I3S8cwF
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-717080a2d50so1246350eaf.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 09:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796837767; x=1797442567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPx2/oQWnn4kPYyWTKC5v6CjRlsxsUIAI/kLxPL2lOU=;
        b=2I3S8cwFhVeMa6v2P8vmQelQR/HgExpBoODr6PRyy/dYRMNGp5P4M+3m/EsWzdKwdK
         LysEAHS+2UHTP4qVmTgLIpGyncJvmSvSVWS7gJhxFn+GTtlvcUQvMGfGKQDEyO573tG2
         k37HD7rxbwoGIshnjv5IWPmMfKIHaMxvxfB1HZiQ7jA3REiJd+4qH228B5iawX2ix7tH
         rJ1xdYetw9C5oTXBdWxTmCHmO94tzsYTYJOXscYQ3f/VqIAoVjZY3ZJlzlykLFQoXllK
         wZJ6MZ0vcQdj8iXKyTJ4IP1XRrYRtt8p1Se5Fq3SCUp3jBBQWDcH7eKlW6leAyuVdRsh
         3Fuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837767; x=1797442567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPx2/oQWnn4kPYyWTKC5v6CjRlsxsUIAI/kLxPL2lOU=;
        b=h9+pRdniB5z3STKqtWK+fxVJNxXz6cSHD43uYcHPAMnUOLVoUjQUYxPhy7JN2kK1Ur
         HxuT3Q8mW1Fu0t7QzEXD0azt70X3VJLnA6OEM25KilmFGSc/sHeFes03ALx0i0ogV2rv
         UKc/o7LG0CXGz9Maa2zlMqYZJzNWRh/PjMolZRqaTObm6CV6bDkgh0blRjGgT6Rbuty/
         nwGi9m3tsFmlP53XHQNT885Dc6OUIe6K+pcK0CwK4BhN/GqorAg/wwNnVYxOEc5jewoe
         1xKC4DAEs6iaSrWPynN7cmeWAafD/TTcLRfb8lew9IaV89B2zHM9PHuiwy4zEO840w5k
         iGHA==
X-Forwarded-Encrypted: i=1; AL+hErHhT0RylEMpVA8UM/pTx55vbdnnAdDC8sBjxim8TaLA7yO89EpfEm3j41awgpT55eachTBOaICdZ7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z81jEZEbrwqBKsuNi5RaPILc8uYh2s9UVUz9HutwWj4RYekLErL
	DP9LlDMOrpJlTs6VEAFsRLBPe+etmrZa053AorbBekz3s/2jFpq9tmOH9bCzz8ntkZU=
X-Gm-Gg: AZFdTZfTBGEByOTKaEnxxBqdhdQwScqalByKiuVsz0hfSyMmXfHuZk5R0noRipH+9a9
	vUa8n6OT9RgxpZsWhxw7PNoD6oLoKXzchzlyWITFKeunVSb8pyiUqPlbU5Z5BDtTirK3G7hjbho
	AwUloK1vvScdBsUP7/tCR/tyNxr3/DlDStDWUz0iwsMSOP9ueIH2yo02T3++iXZ8sdPAAJLBwEC
	ZtwNMwrpA2kBTlhRzrfb24ElzlF8pfMDyVywRKd7m9mninzCAsfrHY2P48bnlvCwWMCMUhWYBhQ
	6p3fyngIiYyl68koCLu7AZ/Iq0V0eUuUb7hM0YJAx1uobZ/M1i1D49ToRbJgKg46gNt5USqeoAk
	g/gSYD/qiIMy7x7ieJO2W6LV+YMy744uhcx9xtJAYhqRhYW/DqXsf412I0FtFvm9oSXEzqylNS6
	UmndqOSvApWXXEV0wF+STRZjpyQZqypQe3dM+RwxWncFWtms+JoeuIRdUNK0fRivi9pGVY1hGLf
	Nkecs0wwmBKXGO+Kb1BNEsBgOhUylWRVbsMYAH1/p4kd4QoAZuhgXTN1gSv1RsWt7RsZ59twdbn
	quZMWUe2PK7RNxPpP69Ibu7Cj8NykH8=
X-Received: by 2002:a05:6820:5710:10b0:71b:7deb:6531 with SMTP id 006d021491bc7-71c29b8a067mr1648372eaf.22.1796837766904;
        Wed, 09 Dec 2026 09:36:06 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2aa1a577sm3054793eaf.0.2026.12.09.09.36.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:36:06 -0800 (PST)
Message-ID: <1cca4387-34b0-4bf0-8c76-ce0a992bc06e@riscstar.com>
Date: Wed, 9 Dec 2026 11:36:04 -0600
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209132001.1163105-1-elder@riscstar.com>
 <20261209132001.1163105-4-elder@riscstar.com>
 <179683483840.3916230.14429920341807629305.b4-review@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179683483840.3916230.14429920341807629305.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 10:47 AM, Jerome Brunet wrote:
>> Define a new platform driver that manages clocks implemented by the
>> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
>> and disabled, but currently only the clocks that are (or will soon be)
>> used are defined to be controllable.  The I2C and PCIE clocks marked
>> as CRITICAL to prevent their state from ever changing.
>>
>> Two registers in an MMIO region manage the state of the clocks.  The
>> region is provided via a BAR on one of the PCI functions embedded in
>> the TC9564 SoC.
>>
>> This driver creates an auxiliary device responsible for managing the
>> reset controller implemented within the SoC.  Definitions found in
>> <linux/soc/qcom/tc9563.h> specify the interface between this driver
>> and the reset auxiliary driver.
>>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v6: - Added more comments explaining things.
>>      - Now call clk_get() on the oscillator to ensure it's registered
>>        by the time we need to use it.
>>      - Now verify the oscillator rate is 25 MHz.
>>      - Use standard of_clk_hw_onecell_get() when registering the clock
>>        hardware provider, which only publishes gate clocks.
>>      - Reordered a few things when creating the reset device to avoid
>>        use-after-free.
>>      - Made a few other minor code changes.
>>
>>   MAINTAINERS              |   1 +
>>   drivers/clk/Kconfig      |  10 ++
>>   drivers/clk/Makefile     |   1 +
>>   drivers/clk/clk-tc9564.c | 341 +++++++++++++++++++++++++++++++++++++++
>>   drivers/misc/Kconfig     |   1 +
>>   5 files changed, 354 insertions(+)
>>   create mode 100644 drivers/clk/clk-tc9564.c
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index bd41311cd591..c71b4f4df78c 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -28338,6 +28338,7 @@ M:	Alex Elder <elder@kernel.org>
>>   M:	Daniel Thompson <danielt@kernel.org>
>>   S:	Maintained
>>   F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> +F:	drivers/clk/clk-tc9564.c
>>   F:	include/dt-bindings/clock/toshiba,tc9564.h
>>   
>>   TOSHIBA TC9564 PCI DRIVER
>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>> index b005b95f3475..ea9e0ddf3ace 100644
>> --- a/drivers/clk/Kconfig
>> +++ b/drivers/clk/Kconfig
>> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>>   	help
>>   	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>>   
>> +config COMMON_CLK_TC9564
>> +	tristate "Toshiba TC9564 clock support"
>> +	select AUXILIARY_BUS
>> +	imply RESET_TC9564
>> +	help
>> +	  This enables support for the clock controller embedded in the
>> +	  Toshiba TC9564 SoC.  It is also required to support the embedded
>> +	  reset device, which is represented as an auxiliary device created
>> +	  by the clock controller driver.
>> +
>>   config COMMON_CLK_TPS68470
>>   	tristate "Clock Driver for TI TPS68470 PMIC"
>>   	depends on I2C
>> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
>> index 52d138d4ffc8..a11a8326d79c 100644
>> --- a/drivers/clk/Makefile
>> +++ b/drivers/clk/Makefile
>> @@ -111,6 +111,7 @@ obj-$(CONFIG_COMMON_CLK_SI570)		+= clk-si570.o
>>   obj-$(CONFIG_COMMON_CLK_SP7021)		+= clk-sp7021.o
>>   obj-$(CONFIG_COMMON_CLK_STM32F)		+= clk-stm32f4.o
>>   obj-$(CONFIG_COMMON_CLK_STM32H7)	+= clk-stm32h7.o
>> +obj-$(CONFIG_COMMON_CLK_TC9564)		+= clk-tc9564.o
>>   obj-$(CONFIG_COMMON_CLK_TPS68470)      += clk-tps68470.o
>>   obj-$(CONFIG_CLK_TWL6040)		+= clk-twl6040.o
>>   obj-$(CONFIG_CLK_TWL)			+= clk-twl.o
>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>> new file mode 100644
>> index 000000000000..b9c0bcb0d92e
>> --- /dev/null
>> +++ b/drivers/clk/clk-tc9564.c
>> @@ -0,0 +1,341 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +
>> +/*
>> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
>> + */
>> +
>> +#include <linux/auxiliary_bus.h>
>> +#include <linux/bits.h>
>> +#include <linux/clk.h>
>> +#include <linux/clk-provider.h>
>> +#include <linux/io.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/slab.h>
>> +#include <linux/soc/qcom/tc9563.h>
>> +
>> +#include <dt-bindings/clock/toshiba,tc9564.h>
>> +
>> +/*
>> + * The Toshiba TC9564 is an SoC accessed by a host system through the
>> + * upstream PCIe port on the PCIe switch it implements.  The chip includes
>> + * an embedded PCIe endpoint that provides access to various peripherals
>> + * within the SoC via its BARs, including a simple controller to gate
>> + * internal clocks, and a reset controller.
>> + *
>> + * A 25 MHz input oscillator drives an internal PLL.  A set of fixed rate
>> + * clocks is derived from the PLL, and a set of gate clocks are children
>> + * of the fixed rate clocks.  An auxiliary device is created by this driver
>> + * to represent the reset controller.
>> + */
>> +
>> +/*
>> + * Two registers implement the bits that control whether our clocks are
>> + * enabled.  These offsets are relative to the address space defined in
>> + * devicetree.
>> + */
>> +#define CLOCK0_OFFSET	0x0
>> +#define CLOCK1_OFFSET	0x8
>> +
>> +struct fixed_init {
>> +	const char *name;
>> +	unsigned int div;	/* Rate is PLL rate divided by this */
>> +};
>> +
>> +struct gate_init {
>> +	const char *name;
>> +	unsigned long parent_rate;
>> +	u8 offset;		/* Control register offset (0x0 or 0x8) */
>> +	u8 bit;			/* Bit in the control register (0-31) */
>> +	bool critical;
> 
> flags directly instead of critical indirection ?

OK, I'll store the flags value here instead.  It will
only be 0 or CLK_IS_CRITICAL.

>> +};
>> +
>> +/* Device IDs used for auxiliary bus reset devices */
>> +static DEFINE_IDA(reset_ids);
>> +
>> +/*
>> + * Fixed clocks are derived directly from the PLL, which runs at 1250 MHz.
>> + * Each fixed clock divides the PLL rate by an integral amount.  No two
>> + * fixed clocks have the same rate.
>> + */
>> +static const struct fixed_init fixed_init[] = {
>> +	{ .name = "312.5MHz", .div = 4, },
>> +	{ .name = "250MHz", .div = 5, },
>> +	{ .name = "125MHz", .div = 10, },
>> +	{ .name = "62.5MHz", .div = 20, },
>> +};
>> +#define FIXED_COUNT	ARRAY_SIZE(fixed_init)
>> +
>> +/*
>> + * Each gate clock runs at a fixed rate, determined by the rate of a fixed
>> + * rate parent clock.  Bits in two registers are used to enable/disable
>> + * these clocks.  Gate clocks determine their parent by finding the fixed
>> + * rate clock that has the desired clock rate.
>> + */
>> +static const struct gate_init gate_init[] = {
>> +	[TC9564_CLK_MAC0_TX] = {
>> +		.name = "MAC0-TX",
>> +		.parent_rate = 312500000,
>> +		.offset = CLOCK0_OFFSET,
>> +		.bit = 7,
>> +	},
>> +	[TC9564_CLK_PCIE] = {
>> +		.name = "PCIe",
>> +		.parent_rate = 250000000,
>> +		.offset = CLOCK0_OFFSET,
>> +		.bit = 9,
>> +		.critical = true,
>> +	},
>> +	[TC9564_CLK_I2C] = {
>> +		.name = "i2c",
>> +		.parent_rate = 62500000,
>> +		.offset = CLOCK0_OFFSET,
>> +		.bit = 12,
>> +		.critical = true,
>> +	},
>> +	[TC9564_CLK_MAC0_RX] = {
>> +		.name = "MAC0-RX",
>> +		.parent_rate = 312500000,
>> +		.offset = CLOCK0_OFFSET,
>> +		.bit = 14,
>> +	},
>> +	[TC9564_CLK_MSIGEN] = {
>> +		.name = "msigen",
>> +		.parent_rate = 125000000,
>> +		.offset = CLOCK0_OFFSET,
>> +		.bit = 18,
>> +	},
>> +	[TC9564_CLK_MAC0_125M] = {
>> +		.name = "MAC0-125MHz",
>> +		.parent_rate = 125000000,
>> +		.offset = CLOCK0_OFFSET,
>> +		.bit = 29,
>> +	},
>> +	[TC9564_CLK_MAC0_ALL] = {
>> +		.name = "MAC0-ALL",
>> +		.parent_rate = 250000000,
>> +		.offset = CLOCK0_OFFSET,
>> +		.bit = 31,
>> +	},
>> +	[TC9564_CLK_MAC1_TX] = {
>> +		.name = "MAC1-TX",
>> +		.parent_rate = 312500000,
>> +		.offset = CLOCK1_OFFSET,
>> +		.bit = 7,
>> +	},
>> +	[TC9564_CLK_MAC1_RX] = {
>> +		.name = "MAC1-RX",
>> +		.parent_rate = 312500000,
>> +		.offset = CLOCK1_OFFSET,
>> +		.bit = 14,
>> +	},
>> +	[TC9564_CLK_MAC1_125M] = {
>> +		.name = "MAC1-125MHz",
>> +		.parent_rate = 125000000,
>> +		.offset = CLOCK1_OFFSET,
>> +		.bit = 29,
>> +	},
>> +	[TC9564_CLK_MAC1_ALL] = {
>> +		.name = "MAC1-ALL",
>> +		.parent_rate = 250000000,
>> +		.offset = CLOCK1_OFFSET,
>> +		.bit = 31,
>> +	},
>> +};
>> +#define GATE_COUNT	ARRAY_SIZE(gate_init)
>> +
>> +/* Caller must free the returned pointer */
>> +static const char *clock_name_alloc(struct device *dev, const char *name)
>> +{
>> +	return kasprintf(GFP_KERNEL, "%s-%s", dev_name(dev), name);
>> +}
>> +
>> +/* Initialize the PLL (parent is the input oscillator) */
>> +static struct clk_hw *pll_register(struct device *dev)
>> +{
>> +	const char *name __free(kfree) = clock_name_alloc(dev, "pll");
>> +	struct clk *parent;
>> +
>> +	if (!name)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	/*
>> +	 * Since we're looking up by devicetree index, we can't be sure the
>> +	 * parent clock is registered yet (it might be an orphan).  If we
>> +	 * look up the parent clock first we can proceed safely (we'll get
>> +	 * -EPROBE_DEFER if it's not ready).
>> +	 */
>> +	parent = of_clk_get(dev_of_node(dev), 0);
>> +	if (IS_ERR(parent))
>> +		return ERR_CAST(parent);
>> +
>> +	/* We assume the oscillator runs at 25 MHz, so make sure that's true */
>> +	if (clk_get_rate(parent) != 25000000)
>> +		return ERR_PTR(-EINVAL);
>> +	clk_put(parent);
> 
> I agree the sashiko here and honestly I'm not sure the check is worth doing.

This is two statements.  I quickly posted v7 that addressed
Sashiko's concern about leaking the clock reference.

But are you saying you *disagree* with Sashiko's earlier
statement that there's no guarantee the input clock is
registered when we call devm_clk_hw_register_fixed_factor_index()?

I have no objection to removing these of_clk_get() and/or
clk_get_rate() checks.  I just want to be clear on what
you would prefer before I prepare the next version.

>> +
>> +	return devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
>> +}
>> +
>> +static struct clk_hw *fixed_clock_register(struct device *dev,
>> +					   struct clk_hw *pll_hw,
>> +					   const struct fixed_init *finit)
>> +{
>> +	const char *name __free(kfree) = clock_name_alloc(dev, finit->name);
>> +
>> +	if (!name)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	return devm_clk_hw_register_fixed_factor_parent_hw(dev, name, pll_hw,
>> +							   0, 1, finit->div);
>> +}
>> +
>> +/* Return the clk_hw pointer for a fixed clock having the given rate */
>> +static struct clk_hw *fixed_hw_find_by_rate(struct clk_hw **fixed_hws,
>> +					    unsigned long rate)
>> +{
>> +	for (u32 i = 0; i < FIXED_COUNT; i++)
>> +		if (clk_hw_get_rate(fixed_hws[i]) == rate)
>> +			return fixed_hws[i];
>> +
>> +	return NULL;
> 
> Unless the HW actually scans the parents to make the links depending
> on runtime rates, which I highly doubt, don't do that.
> 
> Please dont invent new fancy parenting schemes.
> 
> Describe the topology as it exists. Those gates are wired to specific parents.
> Just pass the ID of the parent. This is what I have been asking for since v3.

When I defined the fixed rate clock ids in an enumerated type,
your comment was:

     not sure why you need this

But then you said:

     What you can do is store the DT id associated to each clock,
     because this is fixed.  Then all you have to do is iterate
     over your 3 tables to fill the HW onecell.

     This way, it is still possible to add clock later on
     without wrecking the DTS ids you can also put the onecell
     id of the parent.

The fixed rate clock IDs aren't being published (i.e. aren't
defined with the devicetree binding).  Those clocks are defined
only to provide a "reasonable" parent clock for the gate clocks.
We don't actually know the true topology, so I didn't want to
expose these.

Is part of your point that the IDs should not be used as indexes
into the arrays?  I asked about that before but you didn't
respond, so I haven't changed that.

Would you prefer that every clock be looked up by ID, with
the ID stored in the structure rather than being the
array index?

I have no problem rearranging things, I'm just not understanding
what you're after.

>> +}
>> +
>> +static struct clk_hw *gate_clock_register(struct device *dev,
>> +					  struct clk_hw **fixed_hws,
>> +					  const struct gate_init *ginit,
>> +					  void __iomem *regs)
>> +{
>> +	const char *name __free(kfree) = clock_name_alloc(dev, ginit->name);
>> +	unsigned long flags = ginit->critical ? CLK_IS_CRITICAL : 0;
> 
> Per the v4 discussion, the driver is where the reason for
> CLK_IS_CRITICAL belongs. Please add a short comment on the I2C and PCIe
> entries (or on the critical field) saying why these two gates must never
> be turned off.

OK, I'll add a comment.

> 
> 
>> +	void __iomem *reg = regs + ginit->offset;
>> +	struct clk_hw *parent_hw;
>> +
>> +	if (!name)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	/* Each gate clock's parent is one of the fixed rate clocks */
>> +	parent_hw = fixed_hw_find_by_rate(fixed_hws, ginit->parent_rate);
>> +	if (!parent_hw) {
>> +		dev_err(dev, "failed to find %lu parent\n", ginit->parent_rate);
> 
> Nit: probe() already reports the failure with dev_err_probe(), so this
> prints two errors for one failure.
OK, agreed.

Thanks.

					-Alex
