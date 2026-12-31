Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719807;
	b=Qs/fzRVt7gHAdFlITieTTcq//GgV8XBMnhMk3giZddweJldybG0xIQBUBj/K1kmsgoYe
	 16iWBmcAXpglCzWBf/COM3WZUIKhAmnybEVd9ghnTLWyK5dTH0tZhOwNs1Ry3S5gQ7ehL
	 wkF+7nILmlEW0jGaUv14kb+K/M0DqOmcG0IVayOxClvDNY3AtwiaaMa/gkgEiYSL+Yc/j
	 lCwPTBmdKule/gLkYxQjkMxACwTqDApYgwuYhE2VleqbNKkSrBRcBVILDv5oach413txN
	 DuSHhWDtO2tmwpm63DR93C0L4MerB2ltP/255LYuJpPbPk2sWXpS1IaOpEmdYEf3WJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NbSTjDwcQTWuDNfd2iuaLzmSg2oddHhnNyMjyY9QDUU=;
	b=OpSIv+QNM/3vwAJ8KB94Xfm89WAVz9mHJ4pXGCcFMy54fTpjPPv37xtoYL6R1tMUis91
	 PFG5JjpBXUu8wEH2oioFp9V03cpjS43vy6oFowLY76bxU+J7TqeNGo9yssM0bNzvNBufD
	 F3ytdyEt7P24hig8sy7HnvNSjELt0lV3pz81B2N45K1ZCGwlu3BTeGR+n4MCh+G9z/Fj6
	 pyd/GcnHnQDEI9oUgFK8aYOXJXrcT+GPUcWeibpKrhTjubC9YmFrPBFed3GhXpAaUImmB
	 nnZ8ZErD8ain9/Q1R6guHFkoFxYMm0qty8jpth/bHAc97MMKEyYC9SC5nj1fqGK0V0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt5+oy0K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18718606A31F;
	Thu, 31 Dec 2026 12:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt5+oy0K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4041F000DA;
	Thu, 31 Dec 2026 12:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719806;
	bh=NbSTjDwcQTWuDNfd2iuaLzmSg2oddHhnNyMjyY9QDUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nt5+oy0Ka4yggAJha7QgQI7sTMQetIgKrFWpb3cDCMOWTkZaFccaR7fgGUheuJYZH
	 b0P4DU3EsivIXKSOBQQHAgApKsNwQTZVFSqTnGyfpCvhz9fnp+02SFjCS4B7GN4GfI
	 D9aZGX3jlhCRTJHaps0pKhgD0l2nwhr3jADOly5MkYbsjqKwuT2PN1coUY5dL2FwNu
	 FYJfECN7JrUvB50D+v1CaxGGNFhVsfjgbqwihbZLXfg/A0gFcoeNMN2an5v7KQwWii
	 d11E1QHPm8KaLOl1xEEqGnek3Z539seYNoMPWXfv4rjaMnLVH1U2k9GY1lMAhFH/sS
	 ZjT6fSvuQPqsA==
Message-ID: <sashiko-outbox-293921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: gdsc: deassert SW_COLLAPSE for
 collapse-voting GDSCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pankaj Patil" <pankaj.patil@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
In-Reply-To: <20261231-pcie_gdsc_collapse_voting_fix-v1-1-cc69ebb7e075@oss.qualcomm.com>
References: <20261231-pcie_gdsc_collapse_voting_fix-v1-1-cc69ebb7e075@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 12:23:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: gdsc: clearing SW_COLLAPSE in gdsc_init() races
  status check
--

commit 3972d092a0bd22b7293976f8530979010d742a13
Author: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

clk: qcom: gdsc: deassert SW_COLLAPSE for collapse-voting GDSCs

This commit clears SW_COLLAPSE in GDSCR during gdsc_init() for GDSCs that
use a separate APCS collapse-vote register so that a stale SW_COLLAPSE bit
does not keep the domain collapsed.

> diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
> index be9c14eb7b064..9aee5a2eea20d 100644
> --- a/drivers/clk/qcom/gdsc.c
> +++ b/drivers/clk/qcom/gdsc.c
> @@ -454,6 +454,19 @@ static int gdsc_init(struct gdsc *sc)
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * Collapse-voting GDSCs are controlled through the APCS vote
> +	 * register; the per-GDSC SW_COLLAPSE must be deasserted, as the
> +	 * hardware collapses the domain if either source requests it, and
> +	 * some platforms come out of reset with SW_COLLAPSE asserted.
> +	 */
> +	if (sc->collapse_mask) {
> +		ret =3D regmap_update_bits(sc->regmap, sc->gdscr,
> +					 SW_COLLAPSE_MASK, 0);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can clearing SW_COLLAPSE_MASK here spuriously power on the domain and race
with gdsc_check_status()?

If SW_COLLAPSE is asserted at probe while the APCS bit in sc->collapse_ctrl
is 0 (or another master is voting it on), clearing SW_COLLAPSE_MASK starts
a hardware power-up without gdsc_enable() sequencing.  gdsc_init() then
calls gdsc_check_status(sc, GDSC_ON) immediately without polling or waiting.

If that read catches the domain mid-transition and returns 0, gdsc_init()
skips RETAIN_FF_ENABLE and VOTABLE sync, clears memory retention, and
registers the domain as off in pm_genpd_init().  genpd_power_off_unused()
then skips it, leaving the hardware powered on out of sync with genpd.

Even when gdsc_check_status() observes the domain as on, collapse-voting
GDSCs with PWRSTS_RET_ON are never collapsed by gdsc_disable(), so an
unintended power-on during gdsc_init() becomes permanent.

Checking the initial status first and asserting the APCS collapse vote via
gdsc_update_collapse_bit(sc, true) before clearing SW_COLLAPSE_MASK when
the domain is off would preserve the collapsed state across the handoff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-pcie_gdsc_=
collapse_voting_fix-v1-1-cc69ebb7e075@oss.qualcomm.com?part=3D1
