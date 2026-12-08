Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697822;
	b=tYhK9wSxCcbJbyyY3QZelatxSk8jVQqPNiTMqJVDCC04dhW1P8noHbAv38fQvr1ZOJC+
	 Ke5GDOxXbgBVd6zbep5emi2VArpJ5ysRgOguPNL808DxSUD5c4xxUJm465WJpahJdRDxe
	 +UIqmdQGqWpBHEjv/Fvn2jfky+Kag2GZHA1/SrsNyO7rRzGBWZ4JfE+ewM0CyRjMChE/L
	 CK/jhkex97cBZUX1ihYAI02fFW3kpM3/HGoC8jRiWuItbT4TaOuZFGB1XV8iL/R9tMeRj
	 uxGBecR36xNTBwmnT+YUPrsJ86XDTgY+adCy00uXp1yFo/RGlGS58dX9ru/0nBn24jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697822;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FNV/WNM/zSL3Gs/6pzilu/aI1E4btmgfj4Xf3Mt1g6A=;
	b=qeVx+XzSJDI3FZ8YvXHPsCcocjc/QyFzshyqsNN2k90IsICoAJNKIEDqKZfiY9ZDx3Hv
	 clgu57ZW4MURXw0jECzCLtKdbG0XGeUSkOorVmVn8GSNeKy4BH+Ax5awEbnXD9urVrJAx
	 j/yWyvMKp34bVoc+F4Zfu99M3BxrudOkZi7jwAiDK2F7PlhmAmsNZRaT8i1Kk4HcPLv1o
	 4dbfF5ofXLG5XNv/kPfeaNftXWC7zo7+HaepnQwsVmgjOc5YCZVRH2wMxwWuFLxym6VKy
	 9/fI2nObTsENPcTYjHWWBLOC3hdi7pso1PXJ+cenLx5WfdB6dl5TlaoK+6ogdzDReEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z+X/MAie";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A8D606A684;
	Tue,  8 Dec 2026 02:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+X/MAie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B391F00936;
	Tue,  8 Dec 2026 02:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697822;
	bh=FNV/WNM/zSL3Gs/6pzilu/aI1E4btmgfj4Xf3Mt1g6A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Z+X/MAieYrEFJxOLclY+uisx6UuHPYvYx2Z/bbEB8N9Mvl9/pE5p7wFYRzD6YWkkM
	 RGaaCQxRnLI+Rs+0CjBEK5i4LhJ7oUg7I1vEmIse8Y62jMwzRl015bHfpZ8w2Bt5/L
	 K1DZpafhGRRfkvWYw3jdEjJ0fP2vFWdePrgdvdJL9xZCHPI70HP+l+IHvv1sTx9/u6
	 3WuitNf1kafPNXd9Gke0CTUxu//e/wfiPbhU1T6jerD4xpCcSZ7qvNgVsC2pQfwXHZ
	 MlE9QsNkGgvrZ8OYf9Tmg0/O9w8wkxVy2JoOoMrl0pRUfbOehsf3ab4PFXD2OzGqK2
	 hTTndc4XH/wKA==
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
Subject: Re: [PATCH v17 3/9] clk: realtek: Add support for phase locked
 loops (PLLs)
From: Brian Masney <masneyb@kernel.org>
To: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 cylee12@realtek.com, afaerber@suse.com, jyanchou@realtek.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-realtek-soc@lists.infradead.org, james.tai@realtek.com, 
 cy.huang@realtek.com, stanley_chang@realtek.com, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261124023558.4088635-4-eleanor.lin@realtek.com>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-4-eleanor.lin@realtek.com>
Date: Mon, 07 Dec 2026 21:43:28 -0500
Message-Id: <179669780802.76296.2831176455316824454.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=4388; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=qvyARLgZO8FPuncu1SHy+6B2DCgwO2cQu++tuyGbA8Q=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLF8y6mfBV1rAjw+nz3SPP5syKhS7oNbdbo7pjHWV+Vf
 UejVvlNRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNRtWdkuKnoGp879+LJJw3b
 zCdJh5zJW+y9Q1JlllyS1tK0jAWHjBgZXsSt3rl/quOMGB27KwtOH+KT5hDWSZ4xf7Khc/tjTcN
 pPAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> Provide a full set of PLL operations for programmable PLLs and a read-only
> variant for fixed or hardware-managed PLLs.
> 
> Signed-off-by: Cheng-Yu Lee <cylee12@realtek.com>
> Co-developed-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> ---
> Changes in v17:
> - Move the power-on sequence from '.enable()' to '.prepare()', and use
> 'regmap_read_poll_timeout()' instead of the atomic variant: 'wait_freq_ready()'
> can take up to 500 us, which is too long to busy-wait in atomic context.
> - Drop the spinlock now that '.prepare()', '.unprepare()' and '.set_rate()'
> are all serialized by 'prepare_lock'.
> - Turn 'ftbl_find_closest_by_rate()' into a macro so that tables other than
> 'struct rtk_freq_table' can use it.
> ---
>  drivers/clk/realtek/Makefile         |   2 +
>  drivers/clk/realtek/clk-regmap-pll.c | 177 +++++++++++++++++++++++++++
>  drivers/clk/realtek/clk-regmap-pll.h |  44 +++++++
>  drivers/clk/realtek/freq_table.c     |  38 ++++++
>  drivers/clk/realtek/freq_table.h     |  45 +++++++
>  5 files changed, 306 insertions(+)
>  create mode 100644 drivers/clk/realtek/clk-regmap-pll.c
>  create mode 100644 drivers/clk/realtek/clk-regmap-pll.h
>  create mode 100644 drivers/clk/realtek/freq_table.c
>  create mode 100644 drivers/clk/realtek/freq_table.h
>
> diff --git a/drivers/clk/realtek/Makefile b/drivers/clk/realtek/Makefile
> index 13000ed4ba11..6fbe6e07b760 100644
> --- a/drivers/clk/realtek/Makefile
> +++ b/drivers/clk/realtek/Makefile
> @@ -2,3 +2,5 @@
>  obj-$(CONFIG_RTK_CLK_COMMON) += clk-rtk.o
>  
>  clk-rtk-y += clk-rtk-common.o
> +clk-rtk-y += clk-regmap-pll.o
> +clk-rtk-y += freq_table.o
> diff --git a/drivers/clk/realtek/clk-regmap-pll.c b/drivers/clk/realtek/clk-regmap-pll.c
> new file mode 100644
> index 000000000000..cc356b679c40
> --- /dev/null
> +++ b/drivers/clk/realtek/clk-regmap-pll.c
> @@ -0,0 +1,177 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (C) 2024-2026 Realtek Semiconductor Corporation
> + * Author: Cheng-Yu Lee <cylee12@realtek.com>
> + */
> +
> +#include <linux/export.h>
> +#include <linux/regmap.h>
> +#include "clk-regmap-pll.h"
> +
> +#define TIMEOUT 500
> +
> +static inline struct rtk_clk_regmap_pll *to_rtk_clk_regmap_pll(struct clk_hw *hw)
> +{
> +	struct rtk_clk_regmap *clkr = to_rtk_clk_regmap(hw);
> +
> +	return container_of(clkr, struct rtk_clk_regmap_pll, clkr);
> +}
> +
> +static int wait_freq_ready(struct rtk_clk_regmap_pll *clkp)
> +{
> +	u32 pollval;
> +
> +	/*
> +	 * Optional register: return success if not provided.
> +	 */
> +	if (!clkp->freq_ready_reg)
> +		return 0;
> +
> +	return regmap_read_poll_timeout(clkp->clkr.regmap, clkp->freq_ready_reg, pollval,
> +		(pollval & clkp->freq_ready_mask) == clkp->freq_ready_val, 1, TIMEOUT);

Do you know how long on average it takes for this to become ready?
Timeout is 500 usec, and waking up every 1 usec seems a bit agressive.
Would 10 usec for the sleep work?

> +}
> +
> +static bool is_power_on(struct rtk_clk_regmap_pll *clkp)
> +{
> +	u32 val;
> +
> +	/*
> +	 * If the PLL does not provide a power register, it is considered
> +	 * to be always powered.
> +	 */
> +	if (!clkp->power_reg)
> +		return true;
> +
> +	if (regmap_read(clkp->clkr.regmap, clkp->power_reg, &val))
> +		return false;
> +
> +	return (val & clkp->power_mask) == clkp->power_val_on;
> +}
> +
> +static int rtk_clk_regmap_pll_is_prepared(struct clk_hw *hw)
> +{
> +	struct rtk_clk_regmap_pll *clkp = to_rtk_clk_regmap_pll(hw);
> +
> +	return is_power_on(clkp);
> +}
> +
> +static int rtk_clk_regmap_pll_prepare(struct clk_hw *hw)
> +{
> +	struct rtk_clk_regmap_pll *clkp = to_rtk_clk_regmap_pll(hw);
> +	int ret;
> +
> +	if (!clkp->seq_power_on)
> +		return 0;
> +
> +	if (is_power_on(clkp))
> +		return 0;
> +
> +	ret = regmap_multi_reg_write(clkp->clkr.regmap, clkp->seq_power_on,
> +				     clkp->num_seq_power_on);

On a later patch, I mention the 200 usec sleep while holding a spinlock.
You should be able to move that here outside the regmap.

> +	if (ret)
> +		return ret;
> +
> +	return wait_freq_ready(clkp);

If this times out, then the PLL stays powered on. Should the off power
sequence be ran?

Brian

-- 
Brian Masney <masneyb@kernel.org>
