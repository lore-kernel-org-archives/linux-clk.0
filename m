Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636900;
	b=L6oPcsvrgqY6OfuP/bZzkx+8gOdfD0oFDMLukqrV9Pl+FhTR9PswsOtPAH6snDkbHu3C
	 dllqjm8xjxLWPAt7e1A4DhaZyiHU+T5jVBatKnO1l+TgbSIsGDj42upzxnNzLndAkMdnJ
	 ZwHG/WpCljAgn9cffMLyTOPwQj/xpGsE+aHfkhJshtDV1nOoTDhXuec4ssjV+tb/hvqOF
	 4Rd6sRHVmL3BDivzVGXq+22xUy9fo8MKOvWmjCGI3hg1+w0hFnz4FQEwUN/q9vLHn45ev
	 gpox4NxbahxYeuH2689p2Re3nNzhL9oIIRXhobdtc99/wmQI9uD9+PGl6hsNOE+V8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vr3eVGbVFb0RoMtbtstQxtL2jCVcPWf3vhS4Vh5J/bE=;
	b=mOfbBlC4Z3wbq0hcREbOPzj1/eKyJqqnz6rvgrqhmLq7dabXoaM8KkqcIMuSYRkSHfzm
	 dA05qG+sSJBIOT6dADTZ639keXU2Q+doQta4vfI6DkpZfoOAfNsWafHaEqXNSIKzodi3i
	 qlgqRSB+zEar8AfdYPJutvpOXypyXXeY3nZn6jFYtW/IWW8WoAGuKDPmz5BPOCG/ZwOcH
	 iYJd1dgCVZNJ23S8vXz+UHQC54ZbRX5Q1w2q9++zi9fvSjLu+Pr3zbHJpnKR/XW6XKvJo
	 3FoO/RhEMETxJ++pQL2316bi79HLOT46Ts7hd8ReH5jQlwZTy0AOOi2LqaEfY2JHkWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlkvcUy1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7106606A32D;
	Fri, 18 Dec 2026 23:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlkvcUy1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C5E1F000D9;
	Fri, 18 Dec 2026 23:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636899;
	bh=Vr3eVGbVFb0RoMtbtstQxtL2jCVcPWf3vhS4Vh5J/bE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BlkvcUy1eDMcKP+BeqJqlSCenRxOO1ZHMkcBdelyfKpjvj4RD0TEcecfPvuPhLKW9
	 emVXbUYcxRH/haNBLK7eN86VIOwlox6+zxl6vbyqPQyZvQ5AOwKwxQIcnV0lT72VpI
	 z83+eel1PO+rIaCll3wlsT4PDQ2BlMRQ/vYayzxkNZKlVs9dCzoKPsOJTl38Gvz2AX
	 peULdGC134wKD9Xc9f2FKeohZi2F8IONeHHXwj2bKt9C81Pla0Vy4CM67o7WJKaIkB
	 Tl0p2Ky5rTRbtzeCLg3hmV+wt1F+RA3hmXnw/8VkE68ulC9IKFvzmx8h2lheMCuiTp
	 l1tmICm/lb28Q==
Message-ID: <sashiko-outbox-278809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 50/70] cpufreq: qcom-osm: add SDM630 and SDM660
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-50-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-50-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:34:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cpufreq: qcom-osm: bogus SEQ_MEM_ACC_LVAL write in
  qcom_osm_write_lut()
- [Medium] cpufreq: qcom-osm: UAF/NULL deref in qcom_osm_recalc_rate()
  vs cpu_exit()
--

commit c829d184a975812b14f6d399e03221200f72386e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

cpufreq: qcom-osm: add SDM630 and SDM660 support

This commit adds SDM630 and SDM660 support to the Qualcomm OSM v1 cpufreq
driver, including a PLL override lookup table, fallback MEM-ACC pair
programming when level 3 is not reached, and optional ACD initialization.

> diff --git a/drivers/cpufreq/qcom-cpufreq-osm.c b/drivers/cpufreq/qcom-cp=
ufreq-osm.c
> index 13741d242b44d..4176cb893ea76 100644
> --- a/drivers/cpufreq/qcom-cpufreq-osm.c
> +++ b/drivers/cpufreq/qcom-cpufreq-osm.c

[ ... ]

> @@ -794,12 +859,20 @@ static int qcom_osm_write_lut(struct device *cpu_de=
v,
>  		acc_val[acc_idx++] =3D i;
>  	}
> =20
> -	if (acc_idx < SEQ_MEM_ACC_MAX_LEVELS) {
> -		dev_err(&pdev->dev, "Only found %d of the two mem-acc crossovers\n",
> -			acc_idx / 2);
> +	if (acc_idx < 2) {
> +		dev_err(&pdev->dev, "No mem-acc crossover found\n");
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * Some speed bins never reach MEM-ACC level 3. Program the second
> +	 * pair the way the vendor driver does in that case.
> +	 */
> +	if (acc_idx < SEQ_MEM_ACC_MAX_LEVELS) {
> +		acc_val[2] =3D 0;
> +		acc_val[3] =3D 1;
> +	}

[Severity: Medium]
Does setting acc_val[3] =3D 1 here cause qcom_osm_write_lut() to program
SEQ_MEM_ACC_LVAL with the L-value of corner 1?

Later in qcom_osm_write_lut(), SEQ_MEM_ACC_LVAL is written whenever
acc_val[3] is in range:

drivers/cpufreq/qcom-cpufreq-osm.c:qcom_osm_write_lut() {
    ...
	/* The L value of the first corner at MEM-ACC level 3, if any */
	if (acc_val[3] < lut->num_rows) {
		acc_lval =3D FIELD_GET(LUT_L_VAL, lut->rows[acc_val[3]].freq_lut_val);
		ret =3D qcom_osm_seq_write(seq, SEQ_MEM_ACC_LVAL, acc_lval);
    ...
}

Because qcom_osm_gen_params() requires at least two OPPs and neither
sdm630_cpr_desc nor sdm660_cpr_desc sets mem_acc_threshold (so lut->acc_vc
remains -1), speed bins that never reach MEM-ACC level 3 always pass
1 < lut->num_rows.  The sequencer register then gets programmed with a
MEM-ACC level 1 frequency's L-value on every boot of affected parts.

Should that guard also check that a level-3 corner actually exists, for
example (acc_idx =3D=3D SEQ_MEM_ACC_MAX_LEVELS || lut->acc_vc >=3D 0)?

[ ... ]

>  static const struct of_device_id qcom_osm_match[] =3D {
>  	{ .compatible =3D "qcom,msm8998-cpufreq-hw", .data =3D &msm8998_soc_dat=
a },
> +	{ .compatible =3D "qcom,sdm630-cpufreq-hw", .data =3D &sdm630_soc_data =
},
> +	{ .compatible =3D "qcom,sdm660-cpufreq-hw", .data =3D &sdm660_soc_data =
},
>  	{}
>  };

[Severity: Medium]
Can qcom_osm_recalc_rate() race with qcom_osm_cpu_exit() and hit a
use-after-free on policy->freq_table?

This race comes from commit "cpufreq: qcom: Add CPRh aware OSM driver for
MSM8998" and also affects the SDM630 and SDM660 platforms enabled here.
qcom_osm_recalc_rate() runs under the clock prepare lock and passes the
unpinned data->policy pointer to qcom_osm_get_freq(), while offlining the
last CPU in a cluster runs qcom_osm_cpu_exit() under policy->rwsem without
synchronizing against clock callers:

CPU0                                CPU1
clk_get_rate()
  qcom_osm_recalc_rate()
    policy =3D data->policy
                                    __cpufreq_offline()
                                      qcom_osm_cpu_exit()
                                        data->policy =3D NULL
                                        kfree(policy->freq_table)
    qcom_osm_get_freq(policy)
      policy->freq_table[index]     <-- use-after-free

The same race can hit a NULL pointer dereference after __cpufreq_offline()
clears policy->freq_table, or a use-after-free on policy itself during
qcom_osm_remove(), which unregisters the cpufreq driver before devres
tears down the clock provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D50
