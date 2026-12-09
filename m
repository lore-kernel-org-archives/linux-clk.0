Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842283;
	b=kzOVWqNSpEkrRXHhIVIBcRwXgmKIuu6fd+uhRPm8er4R8rdZ1a7ROeFvfDv4hewNTrdk
	 M+GjPhgtE908CIeHtc7yovHJ9pUFWds5djcRNZgZxLxhfbTwQP6lYKRky4gL2AVoCf9rI
	 RLxUX7KQK6b6pwDP/tWCpsfIdVBqbiNBmEGytFEePU0Yxzzso8E8yj7TkNK30QqBzVxjk
	 v617KTaVZ0vzJJkXAr6Uldb7/xFCHDV0QzTfpSVJmIpK9p37eoPnA2gBYXImQtWTEQmK8
	 fTJYGq48fKw0xM6zgHNVFqDL9WwUnEbgSyX75J/4cSyfinP4YX5a7bPVhjH4bYLYWtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842283;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KQP4TjD3TAXVCOrxFxFRy1ThMDaUoO3ePQlDslbXlWE=;
	b=Izb/iL4BMpUuUYnzPBkfEL8Prj4QDHHb9GYZsLru5lhZt7ptJuowfYdyTQWaISpHC1xu
	 ubft+4Ri7bMv1OY/sEkzmUhBFXqoE9FeL6REQiw0C7JJiiSzodgLqsFhy3x4mKTnhDz0u
	 GtAN5zCgeEnUQ9P6nV5+VKvIKDWcJ8EWvj5blJ1ApKeeE2J+mnUbkWUQx8xj/kI0a0w+3
	 wxGptsLKLnaK59EmGHAhA7eiZqlZgpY1Y2jMm909rJCYqVvCwbToes9G/D27ZTtndNF9E
	 LhLRheF4qTHuO+sUAq6YHJ1Jkd6hrhTIAnfT0MteLln6PBhnzXN2CAh8ubdYi8ll3bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvJ5riYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ACB606A31A;
	Wed,  9 Dec 2026 18:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvJ5riYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C669C1F00936;
	Wed,  9 Dec 2026 18:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842283;
	bh=KQP4TjD3TAXVCOrxFxFRy1ThMDaUoO3ePQlDslbXlWE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZvJ5riYXCQqkD1erlsEySOxL0PZGr6hcHSI8DQd5iwIVg7dFk91LGEQGqvxM7KgCD
	 eep71v0fALRivhW+B0rbq00tAloi9De5mGcxYUBl015UsSxx764URwT0b5pbGOfpG1
	 onuLBxAP+5pOtJFHggM3rQ9g13lRdARnHpibR+qVwdZTLv1QLuS1d0wJ77/14gw2fs
	 0JlCKNtNnQxZtu3NuK8A6CaPUU+MiXIJ6pe7SLgk/bxLVAd9r6rGy7K+lSTa06izmd
	 SvqbfrgMsXPoAkfr5Yq3zLUbPkJIOmqI5dBHkfZnJedNLm6AD/9589MFergNM0bXcg
	 alUWFBrGDhjOA==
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
Subject: Re: [PATCH 2/6] clk: ux500: Move CLKOUT programming to the clock
 driver
From: Brian Masney <masneyb@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Lee Jones <lee@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-2-77c49daad1d2@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
 <20261128-ux500-prcmu-clock-move-v1-2-77c49daad1d2@kernel.org>
Date: Wed, 09 Dec 2026 13:51:08 -0500
Message-Id: <179684226808.342551.15691935666882233880.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2835; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=zUifCUE7sboV/Bz3IPIIAKSKdspjK4Alsa67ThuXIc8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlFyt93JsbpXUhjEPjcF2Gco/oquYfitcW8O1/XdqtP
 OXOfm/FjlIWBjEuBlkxRZYluUYFEamrbO/d0WSBmcPKBDKEgYtTACaydCYjQ58Zp5/SqsrPtn+V
 pj6//UIiZeUZ1btPbXf17mgVXDC3pJ2R4cI++T7/CO+Xsy8aOL99cbn73dVZlkIC7quWuO41C2F
 WYwMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Linus,

> The programmable clock outputs only use MMIO and have no firmware
> transaction. Move their register definitions, lock and request
> bookkeeping next to their CCF operations. Use the existing PRCMU
> register accessors rather than exposing the mapping.
> 
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  drivers/clk/ux500/clk-prcmu.c    | 87 ++++++++++++++++++++++++++++++++++++++--
>  drivers/mfd/db8500-prcmu-regs.h  | 16 --------
>  drivers/mfd/db8500-prcmu.c       | 67 -------------------------------
>  include/linux/mfd/db8500-prcmu.h |  6 ---
>  4 files changed, 84 insertions(+), 92 deletions(-)
>
> diff --git a/drivers/clk/ux500/clk-prcmu.c b/drivers/clk/ux500/clk-prcmu.c
> index 842962be7f9e..82c905394eff 100644
> --- a/drivers/clk/ux500/clk-prcmu.c
> +++ b/drivers/clk/ux500/clk-prcmu.c
> @@ -6,9 +6,11 @@
>   * Author: Ulf Hansson <ulf.hansson@linaro.org>
>   */
>  
> +#include <linux/bits.h>
>  #include <linux/clk-provider.h>
>  #include <linux/mfd/db8500-prcmu.h>
>  #include <linux/slab.h>
> +#include <linux/spinlock.h>
>  #include <linux/io.h>
>  #include <linux/err.h>
>  #include "clk.h"
> @@ -350,13 +352,92 @@ struct clk_hw *clk_reg_prcmu_opp_volt_scalable(const char *name,
>  			&clk_prcmu_opp_volt_scalable_ops);
>  }
>  
> -/* The clkout (external) clock is special and need special ops */
> +/* External programmable clock outputs */
> +
> +#define PRCM_CLKOCR		   0x1CC
> +#define PRCM_CLKOCR_CLKODIV0_SHIFT	0
> +#define PRCM_CLKOCR_CLKODIV0_MASK	GENMASK(5, 0)
> +#define PRCM_CLKOCR_CLKOSEL0_SHIFT	6
> +#define PRCM_CLKOCR_CLKOSEL0_MASK	GENMASK(8, 6)
> +#define PRCM_CLKOCR_CLKODIV1_SHIFT	16
> +#define PRCM_CLKOCR_CLKODIV1_MASK	GENMASK(21, 16)
> +#define PRCM_CLKOCR_CLKOSEL1_SHIFT	22
> +#define PRCM_CLKOCR_CLKOSEL1_MASK	GENMASK(24, 22)
> +#define PRCM_CLKOCR_CLK1TYPE		BIT(28)
> +
> +static DEFINE_SPINLOCK(clkout_lock);
> +
> +/**
> + * clk_prcmu_config_clkout - Configure one of the programmable clock outputs.
> + * @clkout:	The CLKOUT number (0 or 1).
> + * @source:	The clock to be used (one of the PRCMU_CLKSRC_*).
> + * @div:	The divider to be applied.
> + *
> + * Configures one of the programmable clock outputs (CLKOUTs).
> + * @div should be in the range [1,63] to request a configuration, or 0 to
> + * inform that the configuration is no longer requested.
> + */
> +static int clk_prcmu_config_clkout(u8 clkout, u8 source, u8 div)
> +{
> +	static int requests[2];
> +	int r = 0;
> +	unsigned long flags;
> +	u32 val;
> +	u32 bits;
> +	u32 mask;
> +	u32 div_mask;
> +
> +	BUG_ON(clkout > 1);
> +	BUG_ON(div > 63);
> +	BUG_ON((clkout == 0) && (source > PRCMU_CLKSRC_CLK009));

Replace BUG_ON() with WARN_ON() and return an error code.

Brian

-- 
Brian Masney <masneyb@kernel.org>
