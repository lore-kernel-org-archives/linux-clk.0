Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389955;
	b=KaHK1+OoF128wUbHur2ShT+93h3y6iJIGcLQpLciV8EKcrVhhG5hq1wzEpyLue26zCcJ
	 evrYEStbQ2B3E6ulfXeDKrenGH6GDGvgNhPbVwR1CafU0csLbKxi/aQUklqsyP/+UPSiq
	 IMPQyL39LeblhzHlw4Rajj7Rpsnf/9fuKemnY2LuiZ5QksvKQVxyuvyM85nebLOjmVa8w
	 tnw9iD0VH/pmB7e3ZcqEWeh7FB7SvCXDzYofcJwuRujd5u+hRd14be07dzytyzvxR5fex
	 OHDYaNWMb9Wctx/traTNqf4ndXoFy1qOidERcXZW4142d0HC4m0+wD4nRuaxPRYkPvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P3yR6uRF5dZ/mFhFCuvUKMGQkKKKrmOX4Q1f1SNmEYo=;
	b=A8xzoCIce3urtMnvLM1LWWaXlmBIvfzrmAPFvG9ww5XWOC19isGIbosvYLw4FQ1CKSGJ
	 CYX8OTQcGp9k0Lju5RYxWE7tauFTCQj3McD7maG75y67QSKXSc7YVLallkVyVIzyBpgMO
	 EKRGUVruWy7lW7YvDeRItf8lue4lSjb+wfw0Yy2iBswjqDL6Ee9UlNLOf5g6J3UyNF+RD
	 M2ikU9R9SOuuZe2wkiVBfHSZZvRV4PbRh4QLb+V9KLkkCy55zFPKkfXYq6ZJKg7/NWSzS
	 3gHEXWaEt71/GmpsuBoDeZ9SuSjfg6fE4xGO4nNnodCXwxdknsJ+KcQhngu0l4rba8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbornI9k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610B9606A326;
	Wed, 16 Dec 2026 02:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbornI9k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F33F1F01562;
	Wed, 16 Dec 2026 02:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389955;
	bh=P3yR6uRF5dZ/mFhFCuvUKMGQkKKKrmOX4Q1f1SNmEYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gbornI9kB55ZX3S6V1FJdTJgyJFhvxcWnybp0jOGt6N0FH5T8qfbBeWH7rWzyWn/R
	 /O+4HMo0e+Uokff6kqAjSdIW9TngKN5tUQ6gdFDfeCFKtvjYBeDDMlsH2fHlkPnDGf
	 lWFzmImY6ISiBKdJl3/yq3Q78oEGZa0oR8nUXqamdWWU70M6B1PogjBYV5FQ4bBJTZ
	 K9kK9sToBHmvEh2+2OaH0J/ityWVaiOw22rqSDGq4D+pGRa0Bbq23xYwaZbRSu10z6
	 12lZh/HzCwDHd+e2TUKJYFscJaAVUcpOWFQ1QFgqXfMC3EWZd+QLQG1vc31Opid80O
	 bSYhYX1dHuLFQ==
Message-ID: <sashiko-outbox-271926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 3/9] clk: realtek: Add support for phase locked
 loops (PLLs)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216024639.3411373-4-eleanor.lin@realtek.com>
References: <20261216024639.3411373-1-eleanor.lin@realtek.com>
 <20261216024639.3411373-4-eleanor.lin@realtek.com>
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
Date: Wed, 16 Dec 2026 02:59:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: realtek: rtk_clk_regmap_pll_recalc_rate() ignores
  expected_parent_rate
--

commit 7ee892aa9c32d1c4d24af25ce437780bb6c751c2
Author: Cheng-Yu Lee <cylee12@realtek.com>

clk: realtek: Add support for phase locked loops (PLLs)

This commit adds regmap-based PLL clock operations and frequency table
helpers for Realtek SoCs, supporting both programmable and read-only PLLs.

> diff --git a/drivers/clk/realtek/clk-regmap-pll.c b/drivers/clk/realtek/c=
lk-regmap-pll.c
> new file mode 100644
> index 0000000000000..ead1de2cc7ced
> --- /dev/null
> +++ b/drivers/clk/realtek/clk-regmap-pll.c
> @@ -0,0 +1,201 @@

[ ... ]

> +static unsigned long rtk_clk_regmap_pll_recalc_rate(struct clk_hw *hw,
> +						    unsigned long parent_rate)
> +{
> +	struct rtk_clk_regmap_pll *clkp =3D to_rtk_clk_regmap_pll(hw);
> +	const struct rtk_freq_table *fv;
> +	u32 freq_val;
> +
> +	if (regmap_read(clkp->clkr.regmap, clkp->freq_reg, &freq_val))
> +		return 0;
> +
> +	fv =3D ftbl_find_by_val_with_mask(clkp->freq_tbl, clkp->freq_mask,
> +					freq_val);
> +
> +	return fv ? fv->rate : 0;
> +}

[Severity: Low]
Should rtk_clk_regmap_pll_recalc_rate() check clkp->expected_parent_rate
against parent_rate, as rtk_clk_regmap_pll_determine_rate() and
rtk_clk_regmap_pll_set_rate() do?

If the parent clock has a mismatched rate (or is not yet registered,
passing parent_rate =3D=3D 0), this reports an inaccurate preset frequency
and leaves expected_parent_rate unenforced for rtk_clk_pll_ro_ops.

Returning 0 when clkp->expected_parent_rate is non-zero and differs from
parent_rate would keep all PLL ops consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216024639.3411=
373-1-eleanor.lin@realtek.com?part=3D3
