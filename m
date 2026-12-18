Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636573;
	b=e9UZDcrO+PNrHuE+ZGcjlTXvoG+4m+SexW3G88iy2WyFWCpHSVTQC2EavWJa8NgTYxzS
	 i+eV+R3UCZopE/fNN0EYzYEzHe5qMyT9uCJMUKYelfXfn/3t9Lbw/H+/rNYA+ZZBYBpPV
	 xomxiYJJ4sfx99C247EPzdMbFUWp7DevU+gKmQ1ojx7zklkEKJKr8SxVYzxHakszmwKyb
	 fpxhNuteJnbvq9+K0cd4jvbLfxMOIioBMoUQB7AsbEZhWo0D8Gm/FPFKUcnim1jmJrPbQ
	 WoDxcRRkS3kvPcTDg5Re0faHSFRVVLbR0UHkMZjqmHCJGHBg1Ue6PMO+fDaPAoqResg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c022L06p5+lWFglA0ldJ7CorTTnip/k3dAh80B2WHlU=;
	b=bkbzHywCb9dTkFMP2VzngcvYwjVQChu6GgrRUjwHjQZerj2u2KR/CqmiIi3rOkDh7EEK
	 elshsbkNKTbsNDqGtGCbVeF21QyWLt1Ru6FAV5ZL2Q7wpH20FlgSFWBaG5O91aEKuB9ZC
	 X0lYZptpVB1TyHLVD4bJ/r03HKXeounSx+vwgOObKhvmJzPHDSDiuDaPbwZqVCFNkOkt+
	 4e96WSfrUQkrsDu7YW5rYJ9t60yjeMQaWHfAqjWlMI8cn1+jE7JMD58YwDXw2yt+U2l5E
	 a+urri+vNe75veeXwSb834VK2T6ezhG9IgPGOfBVrZDZL6X4yr+n9PIrPoEJyMB2B0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCiMHjgt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98411606A32D;
	Fri, 18 Dec 2026 23:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCiMHjgt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D494B1F000DA;
	Fri, 18 Dec 2026 23:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636573;
	bh=c022L06p5+lWFglA0ldJ7CorTTnip/k3dAh80B2WHlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZCiMHjgtc6RLrhnuVz6MsQIEQUjcymIjg4Jndf1+Ygx1x61wJeyevYSCTCOW8Wr1Z
	 GvHsl23MupBpGip6N1DD16Tw4yJX1cdJPgWTQOhsKhJgFF9jurvynjifPVDocLMib8
	 wR+M02wg7ViWGEusNoubCbGc10DYlKlgkTmDYUYMyNxJmuGyJ+K1sY6SqqZHgyzc4+
	 9WI1kZeTLWEZpkXR/hB95Y+5nxII5/9K0E6iibcZ/Hch51J1WCtE9crkprd2M0N9LE
	 fAb61+rSRN4+xh4gLnmtet8pF82x+5zcg74baqllvAZblg4oyLG2l4+gSv/FclxZui
	 2WoqkH4vnXEkQ==
Message-ID: <sashiko-outbox-278786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 14/70] pmdomain: core: don't translate a dropped
 vote to the parent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-14-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-14-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:29:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pmdomain: unratelimited dev_err() spam on pstate 0 without OPP
  table
- [Medium] pmdomain: pstate 0 OPP lookup skips disabled OPPs and
  validation checks
- [Medium] pmdomain: pstate 0 triggers global opp_table_lock and O(N)
  table walk
--

commit b767798a8c864a1f335c57543b0fead3836d8306
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: core: don't translate a dropped vote to the parent

This commit short-circuits genpd_xlate_performance_state() to return 0
when pstate is 0 and no level-0 OPP is found on the subdomain.

> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 9c362b4faa430..0545d5c68e1d1 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -453,6 +453,15 @@ static int genpd_xlate_performance_state(struct gene=
ric_pm_domain *genpd,
>  	if (!parent->set_performance_state)
>  		return pstate;
> =20
> +	/* Without an OPP at level 0, state 0 is no vote on the parent either */
> +	if (!pstate) {
> +		struct dev_pm_opp *opp __free(put_opp) =3D
> +			dev_pm_opp_find_level_exact(&genpd->dev, 0);
> +
> +		if (IS_ERR(opp))
> +			return 0;
> +	}
> +
>  	return dev_pm_opp_xlate_performance_state(genpd->opp_table,
>  						  parent->opp_table,
>  						  pstate);

[Severity: High]
Will this flood dmesg with unratelimited dev_err() messages on subdomains
that have no OPP table?

Pass-through subdomains without set_performance_state, such as Qualcomm
GDSCs under rpmhpd, never register an OPP table on &genpd->dev and leave
genpd->opp_table NULL.

When a consumer drops its vote via genpd_runtime_suspend() ->
genpd_drop_performance_state(), dev_pm_opp_find_level_exact() reaches
_find_key(), which logs "OPP table not found (-ENODEV)" via dev_err() on
every drop.

Handling if (!pstate) return 0 after the opp_list scan in
dev_pm_opp_xlate_performance_state() (where commit a5663c9b1e31 ("opp:
Allow opp-level to be set to 0") removed the !pstate check) would fix the
OPP core contract directly and keep the !src_table fast path intact.

[Severity: Medium]
Can returning 0 on IS_ERR(opp) here silently drop parent votes for an
unavailable level-0 OPP?

dev_pm_opp_find_level_exact() filters on temp_opp->available =3D=3D true and
returns -ERANGE when a level-0 OPP is marked unavailable, whereas
dev_pm_opp_xlate_performance_state() matches opp->level regardless of
opp->available.

Short-circuiting here also skips the is_genpd, lazy_linking_pending()
(-EBUSY), and required_opp_tables checks in
dev_pm_opp_xlate_performance_state().

With CONFIG_PM_OPP disabled, dev_pm_opp_find_level_exact() returns
ERR_PTR(-EOPNOTSUPP), so pstate 0 now returns 0 while non-zero states
still return -EOPNOTSUPP.

[Severity: Medium]
Does calling dev_pm_opp_find_level_exact(&genpd->dev, 0) on every drop to
pstate 0 introduce global lock contention on runtime PM suspend paths?

Previously genpd_xlate_performance_state() used the cached
genpd->opp_table directly, returning locklessly when NULL.  Now
_find_opp_table() takes the global opp_table_lock and walks all
opp_tables, acquiring each opp_table->lock along the way.

On pass-through subdomains with genpd->opp_table =3D=3D NULL, every
genpd_runtime_suspend() -> genpd_drop_performance_state() now scans all
OPP tables in the system and contends with concurrent cpufreq or devfreq
transitions.  When a level-0 OPP exists, this also scans opp_list twice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D14
