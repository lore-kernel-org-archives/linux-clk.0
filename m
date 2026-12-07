Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683380;
	b=gai8QyuybUAbjDxgucbQo1x1quv0/4cEJdQW7d4wLl8MjQVfI2x+o0LXqE6bWrR4tkgi
	 vSzmGjzR7DKbe2H8ysy5hMPU5S4hUeWhRkVv+G8dfZo2wLqRbrM2IKHy2X3cPvEgW7aRB
	 qtj/BmMaltWzb7ykxoI3erXpmFcGGJ7ceVGJsux5y38n6d9XqrP59zbn6u59NkjLeJqA2
	 vCviA/WgPcE7GJLWVYR8cvLHUiZRfxlEEtEFO+kM1ZQavzzleFSjGRVC/9tFmGpoOK11D
	 CWAy7M/pyPNkyarVowTU3/ZfaBWl96Ncq9stBRQ1lDvo6afJtxS7+I9ge3AzWRSolNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683380;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xGntNIHGy/lwDdTOWOGiAxS9FqdkTACUOW1fkAQQ9pM=;
	b=cSc6ugnxkDe2paFNWdCqoGMMntMBExwBachD+vrf/TRdXCWFyqc5roLZPMjMepouzzBq
	 rXHcDZI6ztITnuSNaQF03pYktu/Ng1uJd14Lg0JzYGWOzCM2pmPX+LhNW1xKcdTQF/WDJ
	 +BvLYOXR9vLNxcTHpGjf23ITSYyN7g0y63DCkcioJmF569+fFMmVtvYUC0/t3jVOfR5/o
	 ZG/3CZ4D1qs2xW2eNdKt2tj9BELiua2QCBR7voLXzNHi3FKvaCiU9/+/hUJ16aW1CHa+U
	 0TnY45M0715G76glDjkMYx35YKM64t4ZM3HsAjHYd68RvUDczz7QdfNLQEZ6AaTmVqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCRgvtb8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7AF606A31D;
	Mon,  7 Dec 2026 22:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCRgvtb8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64E21F00936;
	Mon,  7 Dec 2026 22:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683380;
	bh=xGntNIHGy/lwDdTOWOGiAxS9FqdkTACUOW1fkAQQ9pM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BCRgvtb84IUNsUAqHu5Jq0nkl5jk83QdvOB5OCB0jNGZI/147QMPfx135WFfZNHES
	 k0bpL9LAjqKs4zwaaMBnr0VLKMUt6mWkGSUwRNag/K5tFRktsFWkhcy/5eYOy928+w
	 gl6aHdDzFsOxn99xuTtYFTKReumgjH2m4qug3hWbrEQ6yL7/Fg5KVCREzNgWdVp3qm
	 vuZY9wXF7MexVlmDTsS7XyWbDStCaVHXgpIzi+jKg0a1pydzCAlMHluudwU5wrl4pE
	 8ntVryPoD9bsAYG91H2xB1mrA4ucFmQL5lKu0Zp3iM4uMMIL/cJk96Ra4VLrKFqsea
	 s50dCXzE7Tlqg==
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
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
From: Brian Masney <masneyb@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
Date: Mon, 07 Dec 2026 17:42:53 -0500
Message-Id: <179668337328.43109.6911296838204536087.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=7021; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=a9ajQGVeAYX5WGTNIGCepgb034njl8eTRX9Ap8/BIDU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFzfJufnid6Ksl8vXN3D+5zaUvj8yefuaI9YG1qRejm
 o/2Ll93pKOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJ9MxgZJgU35l79IffV2fV
 KqmCI467nhr72HPt/eUiFc5dtXOeYBcjw/zVFjp3mDf1b/U5xmpau9dT2X9mZtqWC6/0tnkvMvm
 lxw0A
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Fil,

> Register the APB, CPU and AXI clocks from the boot strap and the three
> PCIe gates through one provider on the global syscon. Timers require
> the APB rate before platform device registration.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/clk/Kconfig      |   9 +++
>  drivers/clk/Makefile     |   1 +
>  drivers/clk/clk-cs7542.c | 161 +++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 171 insertions(+)
>
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 97db129f184e..1922c91e4b3e 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -58,6 +58,15 @@ config LMK04832
>  	  Say yes here to build support for Texas Instruments' LMK04832 Ultra
>  	  Low-Noise JESD204B Compliant Clock Jitter Cleaner With Dual Loop PLLs
>  
> +config COMMON_CLK_CS7542
> +	bool "Cortina Systems CS7542 clocks"
> +	depends on OF && HAS_IOMEM

Which platform is this on? Is there an existing corresponding ARCH_XXX
defined? Please please add COMPILE_TEST like so:

    depends on <ARCH_XXX> || COMPILE_TEST

Also I see APPLE_NCO below, so this doesn't appear to be sorted.

> +	select MFD_SYSCON
> +	help
> +	  Read the boot straps to provide the APB, CPU and AXI clocks.
> +	  Also provide the three PCIe clock gates. The APB clock is needed
> +	  by the timers before platform devices probe.
> +
>  config COMMON_CLK_APPLE_NCO
>  	tristate "Clock driver for Apple SoC NCOs"
>  	depends on ARCH_APPLE || COMPILE_TEST
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 99377a13ebc5..06bc2589338b 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -63,6 +63,7 @@ obj-$(CONFIG_ARCH_AXXIA)		+= clk-axm5516.o
>  obj-$(CONFIG_COMMON_CLK_BD718XX)	+= clk-bd718x7.o
>  obj-$(CONFIG_COMMON_CLK_BM1880)		+= clk-bm1880.o
>  obj-$(CONFIG_COMMON_CLK_CDCE706)	+= clk-cdce706.o
> +obj-$(CONFIG_COMMON_CLK_CS7542)		+= clk-cs7542.o

Please keep the list sorted.

>  obj-$(CONFIG_COMMON_CLK_CDCE925)	+= clk-cdce925.o
>  obj-$(CONFIG_ARCH_CLPS711X)		+= clk-clps711x.o
>  obj-$(CONFIG_COMMON_CLK_CS2000_CP)	+= clk-cs2000-cp.o
> diff --git a/drivers/clk/clk-cs7542.c b/drivers/clk/clk-cs7542.c
> new file mode 100644
> index 000000000000..643bfaf8456f
> --- /dev/null
> +++ b/drivers/clk/clk-cs7542.c
> @@ -0,0 +1,161 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Cortina Systems CS7542 global clocks. */
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk-provider.h>
> +#include <linux/err.h>
> +#include <linux/init.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/of.h>
> +#include <linux/printk.h>
> +#include <linux/regmap.h>
> +#include <linux/slab.h>
> +
> +#include <dt-bindings/clock/cortina,cs7542-clock.h>
> +
> +#define CS7542_GLOBAL_STRAP	0x0c
> +#define CS7542_STRAP_SPEED	GENMASK(3, 1)
> +#define CS7542_NUM_FIXED_CLKS	3
> +#define CS7542_NUM_CLKS		6
> +
> +/* Rates from the GPL vendor kernel's get_platform_clk(). */
> +static const unsigned long cs7542_rates[][CS7542_NUM_FIXED_CLKS] = {
> +	/* APB, CPU, AXI */
> +	{ 100000000, 400000000, 133333333 },
> +	{ 100000000, 600000000, 150000000 },
> +	{ 100000000, 700000000, 140000000 },
> +	{ 100000000, 800000000, 160000000 },
> +	{ 100000000, 900000000, 150000000 },
> +	{ 150000000, 750000000, 150000000 },
> +	{ 170000000, 850000000, 141666667 },
> +};

Please model these clocks as an actual tree, rather than having a
hardcoded rate table. More on this below.

> +
> +static const char * const cs7542_clock_names[] = {
> +	[CS7542_CLK_APB] = "cs7542-apb",
> +	[CS7542_CLK_CPU] = "cs7542-cpu",
> +	[CS7542_CLK_AXI] = "cs7542-axi",
> +	[CS7542_CLK_PCIE0] = "cs7542-pcie0",
> +	[CS7542_CLK_PCIE1] = "cs7542-pcie1",
> +	[CS7542_CLK_PCIE2] = "cs7542-pcie2",
> +};
> +
> +#define CS7542_PORTS	3
> +#define GLOBAL_CONFIG	0x10

Prefix with CS7542_

> +
> +struct cs7542_gate {
> +	struct clk_hw hw;
> +	struct regmap *map;
> +	u32 mask;
> +};
> +
> +struct cs7542_clocks {
> +	struct cs7542_gate gates[CS7542_PORTS];
> +	struct clk_hw_onecell_data *clks;
> +};
> +
> +static int cs7542_gate_prepare(struct clk_hw *hw)
> +{
> +	struct cs7542_gate *gate = container_of(hw, struct cs7542_gate, hw);
> +
> +	return regmap_update_bits(gate->map, GLOBAL_CONFIG, gate->mask, gate->mask);
> +}
> +
> +static void cs7542_gate_unprepare(struct clk_hw *hw)
> +{
> +	struct cs7542_gate *gate = container_of(hw, struct cs7542_gate, hw);
> +
> +	regmap_update_bits(gate->map, GLOBAL_CONFIG, gate->mask, 0);
> +}
> +
> +static int cs7542_gate_is_prepared(struct clk_hw *hw)
> +{
> +	struct cs7542_gate *gate = container_of(hw, struct cs7542_gate, hw);
> +
> +	return regmap_test_bits(gate->map, GLOBAL_CONFIG, gate->mask) > 0;
> +}
> +
> +static const struct clk_ops cs7542_gate_ops = {
> +	.prepare = cs7542_gate_prepare,
> +	.unprepare = cs7542_gate_unprepare,
> +	.is_prepared = cs7542_gate_is_prepared,

Since this is MMIO-based, you should use enable instead of prepare.

> +};
> +
> +static void __init cs7542_clk_init(struct device_node *np)
> +{
> +	struct cs7542_clocks *ctl;
> +	struct regmap *map;
> +	unsigned int strap, speed;
> +	int i, j, ret;

Reverse Christmas tree.

> +
> +	map = syscon_node_to_regmap(np);
> +	if (IS_ERR(map)) {
> +		pr_err("%pOF: cannot get global regmap: %ld\n", np, PTR_ERR(map));
> +		return;
> +	}
> +
> +	ret = regmap_read(map, CS7542_GLOBAL_STRAP, &strap);
> +	if (ret) {
> +		pr_err("%pOF: cannot read clock strap: %d\n", np, ret);
> +		return;
> +	}
> +
> +	speed = FIELD_GET(CS7542_STRAP_SPEED, strap);
> +	if (speed >= ARRAY_SIZE(cs7542_rates)) {
> +		pr_err("%pOF: unsupported clock strap %u\n", np, speed);
> +		return;
> +	}
> +
> +	ctl = kzalloc(sizeof(*ctl), GFP_KERNEL);
> +	if (!ctl)
> +		return;
> +	ctl->clks = kzalloc_flex(*ctl->clks, hws, CS7542_NUM_CLKS);
> +	if (!ctl->clks) {
> +		kfree(ctl);
> +		return;
> +	}
> +	ctl->clks->num = CS7542_NUM_CLKS;
> +
> +	for (i = 0; i < CS7542_NUM_FIXED_CLKS; i++) {
> +		ctl->clks->hws[i] = clk_hw_register_fixed_rate(NULL,
> +							       cs7542_clock_names[i], NULL,
> +							       0, cs7542_rates[speed][i]);
> +		if (IS_ERR(ctl->clks->hws[i])) {
> +			ret = PTR_ERR(ctl->clks->hws[i]);
> +			goto err_unregister_fixed;
> +		}
> +	}
> +
> +	for (j = 0; j < CS7542_PORTS; j++) {
> +		struct cs7542_gate *gate = &ctl->gates[j];
> +		struct clk_init_data init = {
> +			.name = cs7542_clock_names[CS7542_CLK_PCIE0 + j],
> +			.ops = &cs7542_gate_ops,

Where's the parents?

> +		};
> +
> +		/* Gate-only controls: no source frequency is assumed. */

Because there is no parent.

> +		gate->map = map;
> +		gate->mask = BIT(10 + 2 * j);
> +		gate->hw.init = &init;
> +		ret = clk_hw_register(NULL, &gate->hw);

Only register the system timer from __init, and do the rest from a
platform device.

Brian

-- 
Brian Masney <masneyb@kernel.org>
