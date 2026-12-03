Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313048;
	b=WucbLeh4qUiv2eV7TCEDJ5py6+waFu+6zjcVaJf1q+NTxUr7Xr2tG/5exAZEyGL1ljQr
	 yEbfeBBzpx1JSFPi6k5X3Yqn0PXN9RrY9QLCeGIqePORkDAeVlU6Hyc8ahPEYmbwQgJMj
	 QSChMRrTZKffsq1xY/2VnOCcEEb812zF52quMU6Posq32maHNRUS52zIksIdFMfptiTem
	 zOo4KGebMbY0wFYVPwCdOwDMBzI4dW0MicZ7NxX2Y8oJVv1gAKDT8MKwyJoaTOTmp8UAX
	 9IQCS4f5M63zEcnAcGZHW/7isaFDIWMGzhJT5UGJ+vb4p+WxSwUrrrA8uSavOFZt95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313048;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QRhfPZnG9aZQvrV84Mq9LrcIGy0hTmU1T7GvE2I9KPk=;
	b=3guqcrmuD8ntQB3IqAu07eK1Tv9ESmXZ02E61YQjAc66vOwbEWSkxWBAbOZjrAOIejCk
	 92BdmlvwYC1fRlzYiv52MIQkcE6ekQOnEEG+bEZoT2obtdAuTDd3EPS9RUiU50Wb3VqTM
	 0S3rLiQdg6essvbx7tSmLJESmOW/ae0t4OxSvEoxZr5AQ0mFZDGFOJrvlTmFo7KjG7ztS
	 bEUKDWVGsZ06J19nY4c1kUgnxemxLy4w8gaDvCM98Jehk+CbJq2c8dNDqVOKdt0iKg2M3
	 TfHf/6qShF0TbWJjShGN3TiqFY12kvMGgIyar4G7Mw1NMb9He1kBvnw1XTkai8B5Opg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXv1bwHu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABD9606A32D;
	Thu,  3 Dec 2026 15:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXv1bwHu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DF1E1F00893;
	Thu,  3 Dec 2026 15:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313047;
	bh=QRhfPZnG9aZQvrV84Mq9LrcIGy0hTmU1T7GvE2I9KPk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OXv1bwHuzCn8+tJmy11aPN7rQ8kXy8OymFA3P9d9FoLFq5jE0GC1sD7KFP9ucPHBB
	 4qZwe7SF3A/1wQXHCa4RgYBejSvHbKuVMAD9uelp8v1we1neKAV/VbH/6jVtFqTi5+
	 rGUtdHYH/9uknFx7uDw43m2xCZWARTp7hfEdkyPPovppq5ZGdXaBJb5CdXgaOwg/Yp
	 XSjb6tOx/K4xpSRrb6FEcV+Lb2LizN0aKJCXAS9w8XG2ZN6Am9wIGqr9Q358tfaxzC
	 f7o1Lh1qDUXQaPIQ7+/WiYdmDt0A4qek8rqs0JPfJj4aHAwPAsKgZeOdCqPkzB5sAj
	 EdM9YwJxuqBlA==
Message-ID: <sashiko-outbox-248149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/14] clk: samsung: exynos8855: add block peris
 clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raghav Sharma" <raghav.s@samsung.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203151046.1562399-9-raghav.s@samsung.com>
References: <20261203151046.1562399-1-raghav.s@samsung.com>
 <CGME20261203145333epcas5p350dec97f0172073655b88ad9b9d5a4a8@epcas5p3.samsung.com>
 <20261203151046.1562399-9-raghav.s@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:50:47 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: samsung: duplicate DMYQCH_CON_DFTMUX_PERIS_QCH entry in
  peris_clk_regs
--

commit 1a94bfd8bf338ccccaff84f38503844c5b0727f4
Author: Raghav Sharma <raghav.s@samsung.com>

clk: samsung: exynos8855: add block peris clock support

This commit adds register definitions, clocks, and cmu_info data for the
CMU_PERIS block on Exynos8855 and registers its OF match entry.

> diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/c=
lk-exynos8855.c
> index e5b3e4f03b31a..70a3206b569e3 100644
> --- a/drivers/clk/samsung/clk-exynos8855.c
> +++ b/drivers/clk/samsung/clk-exynos8855.c

[ ... ]

> @@ -2155,6 +2157,180 @@ static const struct samsung_cmu_info peric_cmu_in=
fo __initconst =3D {

[ ... ]

> +static const unsigned long peris_clk_regs[] __initconst =3D {

[ ... ]

> +	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_I_OSCCLK,
> +	DMYQCH_CON_DFTMUX_PERIS_QCH,
> +	DMYQCH_CON_DFTMUX_PERIS_QCH,
> +	QCH_CON_GIC_QCH,

[Severity: Low]
Is DMYQCH_CON_DFTMUX_PERIS_QCH listed twice here by mistake?

samsung_clk_extended_sleep_init() does not deduplicate peris_clk_regs[],
so the duplicate entry allocates an extra register dump slot and causes
suspend and resume to save and restore offset 0x3000 twice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203151046.1562=
399-1-raghav.s@samsung.com?part=3D8
