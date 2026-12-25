Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216848;
	b=BUAkD92INJAQJ9VS7BcYT/jqKre6WwoI99mfjtNHVPfxo8+MJzvUAxFsh/fhfL/pHILi
	 77FRAV88aXDwfXfxEj0Nrnv32nkGAMOD1/ji8tnBGqhzMbbcYl8kiQWLixbqZ55f7JZdg
	 dnSTwShCv2B4a4IfPB3MRVbLSMSAI6taWr393L9JQqxSRC4XTzvwQp310gtBNtS6FRaka
	 YblIopoiHV6w/g5IooAlcxmS/TkhIpavKNcCum4PJfjl66QUD+D7e394spOMN09yCAM7S
	 +KvgxnqLwE1sBnkbsc3ukKRAwo0Ah+DAXZKLGKKgI/wY/KL5FGwipe0dKznpkN4AVgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dvBeJEIUwwpC8fcL23lwunfj56vhb2ktpdHdqfX3hAM=;
	b=ybOeDq7KLpLjcsPSYOZLstU0kpJ/V8SuuZwFfGKzo6BQE1acvkCE71GdnAzR5F4UpSg2
	 obaMUiYZL4Itnmggvq7fHMjCY7VVBnt0Ext3rki/D10LxRuMA59r+XnivbZvURxBPzOAz
	 DJmWJ11YfXbaJMEfh3zFO4I8eZWaoPURmGF+dPwT7Qqs1R4RgJgr9E2uSYhg2GjL+y14M
	 9kxkw2ZkaubROFrxRqiBQwQYQMTkO1i0Uluy5bU2gFCW5KvaUYFeP6xiUdLnqtY6T1Fgk
	 oSr2Dwlvp42C4+/OcWi5MV9nwag50sKNpAUCEAYb68vHlQ2PQBbdfyKPtBgC0UoONZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGS9TaS7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25713606A31A;
	Fri, 25 Dec 2026 16:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGS9TaS7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163201F000D9;
	Fri, 25 Dec 2026 16:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216847;
	bh=dvBeJEIUwwpC8fcL23lwunfj56vhb2ktpdHdqfX3hAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HGS9TaS7hgb41OzY5f0CCxHgVmb78NFxqK6QrFUWozkzkOOQ2rMtS24uTjJRxJIg6
	 VuSF+uy56KfhKdEMOXp6M8P7Zd18iBROTkmQK29EV4NxPGIrMAdC8Wy/AaZ+nXur+Y
	 +QtYhUhqKQ+sHcCn9H/jth0nffc9Ze8JG86qtiT0HwEvOX0ml+/sOanSFWrl0jY4wI
	 SsKGnO8Jr+CzzwUQe2gw+VJ2JV7d6+bo9M7Ux8j8uLMXzUb/g4RZyHPwA5JwXgM5c/
	 PzSSV8uh7/6v+tHoEruxbt13JzQk8vzCtUbP76TRoFfWupRmzCQsjyXSSOqznMgfgt
	 gh0vZAusPuDxw==
Message-ID: <sashiko-outbox-288342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/11] clk: qcom: clk-alpha-pll: Add support for CRM
 based PLL ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-5-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-5-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:40:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: clk_alpha_pll_crm_ops sets determine_rate without
  set_rate
- [Low] clk: qcom: torn PLL_L_VAL and PLL_ALPHA_VAL read in
  clk_alpha_pll_crm_ops
--

commit 8335e4ae41d3495cb8b9abd2301c90fbe69e3418
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: clk-alpha-pll: Add support for CRM based PLL ops

This commit adds clk_alpha_pll_crm_ops for Qualcomm alpha PLLs controlled by
the CESTA Resource Manager (CRM), exposing .recalc_rate and .determine_rate
without direct PLL register programming.

> diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alph=
a-pll.c
> index 7e8c19218a955..4843855ca66d7 100644
> --- a/drivers/clk/qcom/clk-alpha-pll.c
> +++ b/drivers/clk/qcom/clk-alpha-pll.c

[ ... ]

> @@ -2610,6 +2611,12 @@ const struct clk_ops clk_alpha_pll_reset_lucid_evo=
_ops =3D {
>  };
>  EXPORT_SYMBOL_GPL(clk_alpha_pll_reset_lucid_evo_ops);
> =20
> +const struct clk_ops clk_alpha_pll_crm_ops =3D {
> +	.recalc_rate =3D alpha_pll_lucid_evo_recalc_rate,

[Severity: Low]
Can alpha_pll_lucid_evo_recalc_rate() return a torn rate when CRM switches
performance levels concurrently?

CRM updates the PLL's integer L and fractional alpha registers asynchronous=
ly
without holding CCF's prepare_lock.  alpha_pll_lucid_evo_recalc_rate() reads
PLL_L_VAL and PLL_ALPHA_VAL in two separate regmap_read() calls without
re-reading PLL_L_VAL to check for a concurrent update:

CPU0                              CRM hardware
alpha_pll_lucid_evo_recalc_rate()
  regmap_read(..., PLL_L_VAL)
                                  switch perf level A -> B
                                    update L_VAL and ALPHA_VAL
  regmap_read(..., PLL_ALPHA_VAL)  <-- torn (L_A, ALPHA_B) pair

This combines L from one level with alpha from another, reporting a transie=
nt
rate that never existed in hardware (off by up to one XO period).  A
CRM-specific recalc_rate() could retry until two consecutive PLL_L_VAL reads
match.

> +	.determine_rate =3D clk_alpha_pll_determine_rate,
> +};
> +EXPORT_SYMBOL_GPL(clk_alpha_pll_crm_ops);

[Severity: Medium]
Should clk_alpha_pll_crm_ops omit .determine_rate since it has no .set_rate
callback?

Because .determine_rate is set, clk_core_can_round() returns true and
clk_alpha_pll_determine_rate() rounds to an arbitrary VCO frequency instead
of returning core->rate.  When clk_set_rate() runs on the PLL or propagates
up from a child with CLK_SET_RATE_PARENT, CCF emits PRE_RATE_CHANGE.

In clk_change_rate(), NULL .set_rate skips programming, clk_recalc() reads
back old_rate, and old_rate !=3D core->rate suppresses POST_RATE_CHANGE.
Notifier subscribers are left stranded without POST_RATE_CHANGE or
ABORT_RATE_CHANGE, while clk_set_rate() records req_rate and returns 0.

On a child RCG propagation path, clk_change_rate() also runs top-down before
the child submits its CRM vote, so the PLL recalculates a stale pre-vote
rate.  Omitting .determine_rate (as in clk_alpha_pll_fixed_lucid_evo_ops) a=
nd
clearing CLK_SET_RATE_PARENT on CRM-managed child RCGs avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D5
