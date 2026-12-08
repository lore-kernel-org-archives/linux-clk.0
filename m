Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748434;
	b=48KyCduCtwK9Z4gkFZFvN1cGJmb6PBeqIDMotxWIbAkhM8AyDeO03UoYeT+Ty7zZuk6M
	 oP1ucn8QZ38Deg8bTkjxc8/tEjeMlt19ovlsO/cE/sL4/QYoOo50gyffabvVYlmHelfLY
	 z6gyJp5lJlkBjLrhUbQiW4MsOSBa/vQ3nQApjWLOL5bwrfLUIlY9m2piUBrLjh/cx6e/K
	 yKDy7xZOCFQonaWWqgbBH2NBAoSjmeKFwwmOKxAScRTNXhTINkKiYlNq+QBZJTHFDt/9d
	 nBsB77aW81WKwKW/nsSQzHtzlYqvKsFr20wfsv0Ju424vuXO2vat3uVLp/fyXLgqQVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d9cNMaxMezGYVXyguLZyJ+ldtClx93/vQjASwFOhNSA=;
	b=A+ImLMzRnjPLLz+X3nC77+ae8j6YpOglgWZ/68RxqVWT1lfeJov8UdOSLG8yMXE+N/BG
	 Wp12A2aDLRrrgeynteJ581PiA+owYeiR9b0fvt6ko8PLUfQXtuxJ+NwuHxKtnqNvOTaXS
	 7iDwFqsxPSiZxPdlbwMtDqElBEm8vG8Hck8Y+rmTZ6ZmnqiHpLM0sr+ZZioAvoMxrRc0s
	 dFRriziJQz+C+d/tzcgjgHjQVIzvdZx4ZYP/ICA0dHy68p0Ive06gchPrDf7t+BkwDLD7
	 ZL8ib8Xi38d4EvWRiYnaGw9FcCUvcpZWWQX72IYfgIDvCA+Ug4Hy4VkBbO6x19El6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvaKMKbX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29266606A31D;
	Tue,  8 Dec 2026 16:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvaKMKbX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F701F00A13;
	Tue,  8 Dec 2026 16:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748433;
	bh=d9cNMaxMezGYVXyguLZyJ+ldtClx93/vQjASwFOhNSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BvaKMKbXSnMQdnYs/HsN49CwvxYhzmOpzRQ34oWToyZvErUnT2JECT3ECjQv41dm/
	 9LdKYq8MiJ0PmCQ/9jnldcfGV1OvkEQgQhU4gVC954ww08V0HNnzFugNBBalUfhpuX
	 Qrs0n6JxviRoib3JX71TPnPj23N8V2+wCf/q0gpZ2ZBu8uG+wagYwS0p8oEWsYTLqs
	 u319Y2A9IKNsHLIYjz4IlSsAJUYMG24aS3g7wSfSQWkQiPhIUqbF9bSD3e6VQPljLa
	 kPGYZK38t1dloAxwOtlpYJ39C39auwQG8AeH1bCFYBplwy4xKSkCOMRuOELB6djADt
	 Zobc2L87Ygl8g==
Message-ID: <sashiko-outbox-257090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 16/19] clk: renesas: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-16-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-16-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: renesas: CPG and MSSR helpers still pass NULL dev to
  clk_register()
--

commit d296cb7020739da6012848bfc3f45fe3257c1788
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

clk: renesas: Pass struct device * in clock registration

This commit updates several Renesas CPG and MSSR clock drivers to pass
their struct device pointer instead of NULL to clk_register() and its
helper wrappers.

> diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas=
/renesas-cpg-mssr.c
> index 42236917a830e..7fbe570456ddf 100644
> --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> @@ -469,14 +469,14 @@ static void __init cpg_mssr_register_core_clk(const=
 struct cpg_core_clk *core,
>  						priv->pub.base0 + core->offset,
>  						&priv->pub.notifiers);
>  		} else {
> -			clk =3D clk_register_fixed_factor(NULL, core->name,
> +			clk =3D clk_register_fixed_factor(dev, core->name,
>  							parent_name, 0,
>  							core->mult, div);
>  		}
>  		break;

[Severity: Low]
Should the custom registration helpers called from these same functions
also forward dev?

In cpg_mssr_register_core_clk(), the adjacent cpg_div6_register() call
still registers DIV6P1 clocks with a NULL device in clk-div6.c.  The
R-Car CPG drivers have the same gap where dev is already in scope:

- rcar-gen2-cpg.c: cpg_z_clk_register(), cpg_rcan_clk_register(), and
  cpg_adsp_clk_register()
- rcar-gen3-cpg.c: cpg_pll_clk_register() and __cpg_z_clk_register()
- rcar-gen4-cpg.c: cpg_pll_clk_register() and cpg_z_clk_register()
- rcar-cpg-lib.c: cpg_sdh_clk_register(), cpg_sd_clk_register(),
  cpg_rpc_clk_register(), and cpg_rpcd2_clk_register()

Leaving these helpers passing NULL means those clocks remain unassociated
with the provider device, so provider-level runtime PM tracking or
clk_hw_get_dev() lookups will miss them while sibling clocks from the
same controller are tracked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D16
