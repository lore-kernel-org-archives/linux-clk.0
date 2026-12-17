Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505215;
	b=teKV/djJr89Sn2BNUQiiSdAdOn6tn6aeyyXLYerSP25dEtisSHF9xODvxSjk1QoDAIcF
	 shQ5QVwVQHXWn+/SK27XiB0bN7pLclsqt6Wu0nn7Vji8s0eOEzdXChb8GU0eWywoxxndS
	 Ou0Py2zkhoPFW6ChhOq/k2Jmvny5AcS3V+SA58qHYZ0PnQ8JqyKvVJ/wXTTCF9haKrKpU
	 apwN8iEFGs1TqToVT9gYiLXSXJ/1qJm20bkVk6t/HUfIEsDHfq0EHljvKNQdjs5zGrBnZ
	 I9pZ6M+XbZ0/h1TRuw5cKHTaA8hoYAr0X5wKcECwovLbccTwwxztuvwKeZzyc5RCmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505215;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FzOrBzQs4v1kNOjmTxKRImhZQa8d76ddR0wPoAnd+DI=;
	b=oj5RwrcGxRZjQzkdREBykVm89iiuXJ6ZLF+l3wXldieRS/NAmbZl2tL6M3fYXiL16St4
	 GWM8+qMwyCmslwpnXGBDrOItB85ycl/gcSB5qaeVZf0OzDUeG1m4I3vhsHxrRvuwHOarO
	 7kSLhjXsXDZCPBEu3sKihn0HT2QknrCWADF2wqrC8TAImnS3uMEAc1HxWZXGjlkFaLT51
	 kGXCSsZqLGU4gOATEzQw1D7IQmKgl8zZAepwC+JC7cHp3HN2wXIfYsdnSoOP3trbYTNAq
	 VD1pKa0qaiUM5sJ8qoYlVXh4oubkmHE5rf9YY5Tmy3tNhj1DeA08KBJbu2yJOj0SSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzEmqDWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AB1606A32D;
	Thu, 17 Dec 2026 11:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzEmqDWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63BC1F01564;
	Thu, 17 Dec 2026 11:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505215;
	bh=FzOrBzQs4v1kNOjmTxKRImhZQa8d76ddR0wPoAnd+DI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OzEmqDWoj25mHEKL2VztfaD49LmwCSVeNT+S2Vk8fGYh6UnQGkHHGy06H9VnrqO1F
	 tJUurih+CFhb+HWG8oIgHRJqzVsBjBo8z7L8SRzObC7reHqJfTvCiRh95w6NcqQd3i
	 tAo6NjebqbhawEEPIMGSI2rKGL5Qdx5dwBLSZ6DXuJnS+wSIH3yJM2aqcNhx0DCgA8
	 IYWzZUdho80GzqC6LmKgnmwAwGslJIGd+oVLxOiA8cvCWJoDyxoyv1sT+ARHr0pcu0
	 2yZ0i7UbdBxCHWJtfE2YCwZj4xq7tXBaXhENa4QoYSAUP5+KuhnhD5FcwDOfGaw+84
	 LswFZmCAbMB0g==
Date: Thu, 17 Dec 2026 11:00:09 +0000
From: Lee Jones <lee@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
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
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
	mfd@lists.linux.dev, Richard GENOUD <richard.genoud@posteo.net>
Subject: Re: [PATCH v4 06/13] mfd: synaptics: add SL2610 system controller
 support
Message-ID: <179689856507.50849.15386300431487629680@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
 <20261204140732.31223-7-jszhang@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204140732.31223-7-jszhang@kernel.org>

--- checkpatch.pl (4 issues) ---
Line 125: WARNING: DT compatible string "syna,sl2610-soc-syscon" appears un-documented -- check ./Documentation/devicetree/bindings/
Line 126: WARNING: DT compatible string "syna,sl2610-mcu-syscon" appears un-documented -- check ./Documentation/devicetree/bindings/
Line 127: WARNING: DT compatible string "syna,sl2610-avio-syscon" appears un-documented -- check ./Documentation/devicetree/bindings/
Line 128: WARNING: DT compatible string "syna,sl2610-cpu-syscon" appears un-documented -- check ./Documentation/devicetree/bindings/
----------------------------------

On Fri, 04 Dec 2026, Jisheng Zhang wrote:

Please review, explain or fix the Sashiko review(s).
If this is a set, this request includes the other patches too.

> Create the clock, reset and pin controller platform devices implemented
> by each SL2610 system control block. Select the appropriate MFD cells
> from per-block compatible data while keeping register access available
> through the shared syscon.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  drivers/mfd/Kconfig         | 16 +++++++
>  drivers/mfd/Makefile        |  1 +
>  drivers/mfd/sl2610-syscon.c | 84 +++++++++++++++++++++++++++++++++++++
>  3 files changed, 101 insertions(+)
>  create mode 100644 drivers/mfd/sl2610-syscon.c
>
> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 87ed55c155f0..687012727bb5 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -1656,6 +1656,22 @@ config MFD_SUN6I_PRCM
>  	  in the A31, A23, and A33 SoCs. Other Allwinner SoCs contain similar
>  	  hardware, but they do not use this driver.
>
> +config MFD_SL2610_SYSCON
> +	tristate "Synaptics SL2610 system controller"
> +	depends on ARCH_BERLIN || COMPILE_TEST
> +	depends on OF && HAS_IOMEM
> +	select MFD_CORE
> +	select MFD_SYSCON
> +	help
> +	  Support the global and control register blocks on Synaptics SL2610
> +	  SoCs. This creates devices for the clock, reset and pin controllers
> +	  provided by each register block.
> +
> +	  Say Y here to enable access to these functions on SL2610 systems.
> +
> +	  To compile this driver as a module, choose M here: the module will be
> +	  called sl2610-syscon.
> +
>  config MFD_SYSCON
>  	bool "System Controller Register R/W Based on Regmap"
>  	select REGMAP_MMIO
> diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
> index f8101d2a9ce9..7807d98c169f 100644
> --- a/drivers/mfd/Makefile
> +++ b/drivers/mfd/Makefile
> @@ -239,6 +239,7 @@ sec-core-objs			:= sec-common.o sec-irq.o
>  obj-$(CONFIG_MFD_SEC_CORE)	+= sec-core.o
>  obj-$(CONFIG_MFD_SEC_ACPM)	+= sec-acpm.o
>  obj-$(CONFIG_MFD_SEC_I2C)	+= sec-i2c.o
> +obj-$(CONFIG_MFD_SL2610_SYSCON)	+= sl2610-syscon.o
>  obj-$(CONFIG_MFD_SYSCON)	+= syscon.o
>  obj-$(CONFIG_MFD_LM3533)	+= lm3533-core.o lm3533-ctrlbank.o
>  obj-$(CONFIG_MFD_VEXPRESS_SYSREG)	+= vexpress-sysreg.o
> diff --git a/drivers/mfd/sl2610-syscon.c b/drivers/mfd/sl2610-syscon.c
> new file mode 100644
> index 000000000000..c6fc2955ac0d
> --- /dev/null
> +++ b/drivers/mfd/sl2610-syscon.c
> @@ -0,0 +1,84 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (C) 2026 Synaptics Incorporated
> + */
> +
> +#include <linux/mfd/core.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +
> +struct sl2610_syscon_data {
> +	const struct mfd_cell *cells;
> +	unsigned int num_cells;
> +};
> +
> +static const struct mfd_cell sl2610_soc_cells[] = {
> +	MFD_CELL_NAME("sl2610-soc-clk"),
> +	MFD_CELL_NAME("sl2610-soc-reset"),
> +	MFD_CELL_NAME("sl2610-soc-pinctrl"),
> +};
> +
> +static const struct mfd_cell sl2610_mcu_cells[] = {
> +	MFD_CELL_NAME("sl2610-mcu-clk"),
> +	MFD_CELL_NAME("sl2610-mcu-reset"),
> +	MFD_CELL_NAME("sl2610-mcu-pinctrl"),
> +};
> +
> +static const struct mfd_cell sl2610_avio_cells[] = {
> +	MFD_CELL_NAME("sl2610-avio-clk"),
> +};
> +
> +static const struct mfd_cell sl2610_cpu_cells[] = {
> +	MFD_CELL_NAME("sl2610-cpu-clk"),
> +};
> +
> +static const struct sl2610_syscon_data sl2610_soc_data = {
> +	.cells = sl2610_soc_cells,
> +	.num_cells = ARRAY_SIZE(sl2610_soc_cells),
> +};
> +
> +static const struct sl2610_syscon_data sl2610_mcu_data = {
> +	.cells = sl2610_mcu_cells,
> +	.num_cells = ARRAY_SIZE(sl2610_mcu_cells),
> +};
> +
> +static const struct sl2610_syscon_data sl2610_avio_data = {
> +	.cells = sl2610_avio_cells,
> +	.num_cells = ARRAY_SIZE(sl2610_avio_cells),
> +};
> +
> +static const struct sl2610_syscon_data sl2610_cpu_data = {
> +	.cells = sl2610_cpu_cells,
> +	.num_cells = ARRAY_SIZE(sl2610_cpu_cells),
> +};
> +
> +static int sl2610_syscon_probe(struct platform_device *pdev)
> +{
> +	const struct sl2610_syscon_data *data = device_get_match_data(&pdev->dev);
> +
> +	return devm_mfd_add_devices(&pdev->dev, PLATFORM_DEVID_AUTO,
> +				    data->cells, data->num_cells, NULL, 0, NULL);

This driver does essentially nothing.  Have you considered simple-mfd or
devm_of_platform_populate() from somewhere more appropriate?

> +}
> +
> +static const struct of_device_id sl2610_syscon_of_match[] = {
> +	{ .compatible = "syna,sl2610-soc-syscon", .data = &sl2610_soc_data },
> +	{ .compatible = "syna,sl2610-mcu-syscon", .data = &sl2610_mcu_data },
> +	{ .compatible = "syna,sl2610-avio-syscon", .data = &sl2610_avio_data },
> +	{ .compatible = "syna,sl2610-cpu-syscon", .data = &sl2610_cpu_data },
> +	{ }

As Sashiko said, we do not allow data from one registration mechanism
(MFD) to be piped through another (OF).  Could we pass through enum
identifiers and match on those in a switch() statement in probe()
instead?

> +};
> +MODULE_DEVICE_TABLE(of, sl2610_syscon_of_match);
> +
> +static struct platform_driver sl2610_syscon_driver = {
> +	.probe = sl2610_syscon_probe,
> +	.driver = {
> +		.name = "sl2610-syscon",
> +		.of_match_table = sl2610_syscon_of_match,
> +	},
> +};
> +module_platform_driver(sl2610_syscon_driver);
> +
> +MODULE_AUTHOR("Jisheng Zhang <jszhang@kernel.org>");
> +MODULE_DESCRIPTION("Synaptics SL2610 system controller");
> +MODULE_LICENSE("GPL");
> -- 
> 2.55.0
>

-- 
Lee Jones
