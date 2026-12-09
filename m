Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857263;
	b=2AwPSwDyBmBYHSF5YsUTo47p3M3FbEO0cqngA/OdOz/SLIPbY0J6grxx4TTmqIrwd66l
	 SG8/4aJDQsEXxTIkyl3MNyyZ0MC5j9QWsJFdzAU5/k/5G3rjYg19p4zBznORsS3TTTk7I
	 kr9gDTplLEuzavbmBekqxAr3kjSVbU/Lr7U5xwH9SGw7GFnyN7JeSuulovzWaIrYABJdb
	 DIRLXlV0APCSPpnF44p/940tdlmDusb++5fmrjQrSXe5vGc70TX2IuhP19Os8DxxVA+54
	 +nmnj19RHYfVA5W2J30v7RLvaPs9elVCqyba67KKJuSKT+dGwfTDMREym96vMOYeFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857263;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Oe95R1dMbsoG8wJPSI04ajk2nGDTgIRP7xqeb/zpQSI=;
	b=rbVz3WhToPedNqJ0/bibEPB7kkukCSGzrRa3ByljtkOMH7ZKd/J+P5HzXmdJ71jS+9y8
	 rlzIyFbpGGFquNmDUYtMFn3RFNn6e/00rcN1qCMjMjClrb6DcNDA2hdTewPGAkQql6XD/
	 S0xVf8MCHZB3N8/A7fdDFK6kYmAnu3uhQItjXd0V3uF25sV8xrJ1jDH6qgrm90ULQYcwV
	 0XZu54MQMrvpAR48W6qPEOsN87rApPxXclUOfZ4mJCUNbAKiQs2UHjapabIy7ADuuDRm2
	 PcC1KCbuJfzHEXaXpFfJT1dS+FnsIxXky/jzZEaUkbWYKnuokOoI3d2TfsL6YfB+YUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLepqjyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69023606A31A;
	Wed,  9 Dec 2026 23:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLepqjyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52961F0092B;
	Wed,  9 Dec 2026 23:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857263;
	bh=Oe95R1dMbsoG8wJPSI04ajk2nGDTgIRP7xqeb/zpQSI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cLepqjyA+XKR1RO2O46dXu6aLbLFs4eFR+QaPcHP6SkeFPVW6ktb3UrwP7cnlbbHU
	 92zFcKB53kmQkW+R+LqM4cYWsTvt3+1Gr7Iktv2FGYfshEhHI1cYcPigzKaRlqaeTN
	 qVBA67TgJc1cc5XBk3sfyZQ9Qug+yTAkb3/v+W6sUaaUyGSe/iVWAxomer4otsrfpa
	 f+DPs1SdfdQj6vdzPsq58qLObhNtYSUBRwybpK0/7wVq/AdpqDSVKsQeyuLpsA9VvM
	 AUP48SJA8e3NtQbSJsLhF4Z/zk0hgRm2oJP46WSeFnEs1eqS7bhT/ZRXxkAvowavXl
	 /WpYJQaZ6Li7A==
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
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
From: Brian Masney <masneyb@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
Date: Wed, 09 Dec 2026 18:00:57 -0500
Message-Id: <179685725722.364129.13176771017870447526.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=3992; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=x4fLaTxUWmpRc03Fix/5dtUKSnLF+ZbFdHBRTrnybTo=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIl766anvDL/ZiodO2kkMm+Wg78ymGJHaEWf6fM2iV10
 FmnLGhKRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABOJ6WZkeBbhylQ+9/6TVRIf
 7505vq3HZ8oXQ8+vZZ6Bp/6oyfyQsWdkOHvdgCev/UTKT8+EsL1NPX0b5O7K5l77/i33M7OFwba
 HrAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Fil,

> Register the strap-selected APB clock early so the Cortex-A9 timers
> can use it during time initialization. Register CPU and AXI clocks
> at platform probe and defer lookups until both are available.
> 
> The rates are the seven hardware modes reported by the vendor
> kernel and bootloader. The upstream mapping is limited to these
> outputs until the parents of the PCIe clock gates are known.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/clk/Kconfig      |  12 ++++
>  drivers/clk/Makefile     |   1 +
>  drivers/clk/clk-cs7542.c | 172 +++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 185 insertions(+)
>
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 97db129f184e..9121f15bcff8 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -66,6 +66,18 @@ config COMMON_CLK_APPLE_NCO
>  	  found on Apple SoCs such as t8103 (M1). The blocks are typically
>  	  generators of audio clocks.
>  
> +config COMMON_CLK_CS7542
> +	bool "Cortina Systems CS7542 clocks" if COMPILE_TEST && !ARCH_CORTINA_ACCESS

ARCH_CORTINA_ACCESS is not defined in this series, nor in next right
now.

> +	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST
> +	depends on OF && HAS_IOMEM
> +	default ARCH_CORTINA_ACCESS
> +	select MFD_SYSCON
> +	help
> +	  Provide the APB, CPU and AXI clock rates selected by the boot
> +	  straps on the Cortina CS7542 SoC. The Cortex-A9 timer needs its
> +	  APB clock before platform devices probe. CPU and AXI are
> +	  registered when the clock controller platform device probes.
> +
>  config COMMON_CLK_MAX77686
>  	tristate "Clock driver for Maxim 77620/77686/77802 MFD"
>  	depends on MFD_MAX77686 || MFD_MAX77620 || COMPILE_TEST
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 99377a13ebc5..c0411a6376ac 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -66,6 +66,7 @@ obj-$(CONFIG_COMMON_CLK_CDCE706)	+= clk-cdce706.o
>  obj-$(CONFIG_COMMON_CLK_CDCE925)	+= clk-cdce925.o
>  obj-$(CONFIG_ARCH_CLPS711X)		+= clk-clps711x.o
>  obj-$(CONFIG_COMMON_CLK_CS2000_CP)	+= clk-cs2000-cp.o
> +obj-$(CONFIG_COMMON_CLK_CS7542)		+= clk-cs7542.o
>  obj-$(CONFIG_COMMON_CLK_EP93XX)		+= clk-ep93xx.o
>  obj-$(CONFIG_ARCH_SPARX5)		+= clk-sparx5.o
>  obj-$(CONFIG_COMMON_CLK_EN7523)		+= clk-en7523.o
> diff --git a/drivers/clk/clk-cs7542.c b/drivers/clk/clk-cs7542.c
> new file mode 100644
> index 000000000000..e97024549fa8
> --- /dev/null
> +++ b/drivers/clk/clk-cs7542.c
> @@ -0,0 +1,172 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Cortina Systems CS7542 global clocks. */
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk-provider.h>
> +#include <linux/err.h>
> +#include <linux/init.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/printk.h>
> +#include <linux/regmap.h>
> +#include <linux/smp.h>
> +
> +#include <dt-bindings/clock/cortina,cs7542-clock.h>
> +
> +#define CS7542_GLOBAL_STRAP	0x0c
> +#define CS7542_STRAP_SPEED	GENMASK(3, 1)
> +#define CS7542_NUM_CLKS		3
> +
> +/* Rates from the GPL vendor kernel's get_platform_clk(). */
> +static const unsigned long cs7542_rates[][CS7542_NUM_CLKS] = {
> +	/* APB, CPU, AXI */

You should be able to model these at dividers so that you have an actual
clock tree in debugfs. For example:

> +	{ 100000000, 400000000, 133333333 },

CPU=400 MHz, AXI=CPU/3, APB=CPU/4

> +	{ 100000000, 600000000, 150000000 },

CPU=600 MHz, AXI=CPU/4, APB=CPU/6

> +	{ 100000000, 700000000, 140000000 },

CPU=600 MHz, AXI=CPU/5, APB=CPU/7

For the rest of the series, you can get a clk.md file that you can pass
it to a LLM to have it help you with some other subsystem rules. Sashiko
will start to flag these issues once this is merged.

https://github.com/masoncl/review-prompts/pull/123

Brian

-- 
Brian Masney <masneyb@kernel.org>
