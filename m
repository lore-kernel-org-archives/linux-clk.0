Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480886;
	b=K31qm8KfZ30wBKuGYmBai7Dlj6wrOC35cKHh6RoH9BwT94Bol1sYhusjX+ux435IgpIq
	 +FfZV8KpWxG7SFTTumNAjnrupmrgOu0HL6htP0NBgWi35+n8DBKGpgT+2za63dV/+hJlK
	 cdC0lkNid+gfftak032DD3LMjyj7JxGL2oOXhOJUyzgmDApuAwl3ctlTv8HiF0+ryImpD
	 V9r0Bj+iTNQ+HyK3jdxTjPK+89/y0ZamDlpnBuemux15CTWRtkN2CNsPu2ss4fD2r48I2
	 Jh55Oyornm/VIxijXr/skSfwVmnNFIAGHcIapm1Sotk5Gdqkti/rlE60y9fSrpwa1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i7SDrbjAQjoyPg6d6Y7a17wBLiZFl5IUrcaUpc/j18U=;
	b=3KRFn9jiM1pJbAxcM9iapxEANvJ7T45gtZ2BeA3R8Gxms1Y8W7DUSOO7mQceyKuoxZVf
	 5EpHpSbELeZgUkqJFTdbjIjkNlJcUkljO8HjTz3rcq99mo8EX6NNLd5B6jIaJuJekP/wW
	 C3zyd7usPmW3G7FQ4S7j5m1kk2scAUWfVTLpuEoZsmZgy6i3NVVGETRHTem8DroeTUo4u
	 sJ7FXml0R33ZaPiJPMqdKr0hgKq/44B3glTlh71YEqCWwWN9fT85rk4K4AlC41SL5p7My
	 sQON4J7A8u50dCD/0wdJFVWFUE1TbGB+1EjMOZmWE0X39+bQjSK7GLjxXE3DvJX6wcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyFpZBWH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62D5606A31D;
	Thu, 17 Dec 2026 04:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyFpZBWH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B71F1F00936;
	Thu, 17 Dec 2026 04:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480886;
	bh=i7SDrbjAQjoyPg6d6Y7a17wBLiZFl5IUrcaUpc/j18U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YyFpZBWHYNrQkqUtONsrLMgqPFUve0lyCH4PpGBS3xWkDtlTKhnMoZFRtC27nyjEN
	 vbxpmE/1k6cM/u2vPPm+0O3TjKGo1HxrGNcHPutbudW1QV+59rTa99loAhu/Zy9ZQ/
	 WqNCWWJr5beSvPQQQVvmGLfiwaC8ANmUhPbELXKjV8NiSUbw3zmsNLE148ABkVN6al
	 hlNx8JGZp6YpBcwPKwm1l4FrQ/6qZYaru1Ll+h4xHczt53DxYk+DoowugY3tabsmS6
	 2M0Y3U9oKqTwTwBTuOz3bg3JIOjYXApLhacum9V/rMWNCXrxQF7MvXcYGxmR64aQn/
	 a/dLxGeefOXOQ==
Message-ID: <sashiko-outbox-274457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/12] clk: qcom: camcc-seca: Add Seca camera clock
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-12-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-12-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:14:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: qcom: camcc-seca: parent GDSC index breaks
  gdsc_pm_subdomain_remove()
- [Medium] clk: qcom: camcc-seca: postdiv num_post_div counts sentinel,
  dividing by zero
--

commit 52574d5c4da1f3332fb7b55d137778d64134208a
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: camcc-seca: Add Seca camera clock controller

This commit adds the camera clock controller driver for the Qualcomm Seca
platform, registering its PLLs, clocks, resets, and GDSCs.

> diff --git a/drivers/clk/qcom/camcc-seca.c b/drivers/clk/qcom/camcc-seca.c
> new file mode 100644
> index 0000000000000..d1e9566700ef8
> --- /dev/null
> +++ b/drivers/clk/qcom/camcc-seca.c

[ ... ]

> +static const struct clk_div_table post_div_table_cam_cc_pll0_out_even[] =
=3D {
> +	{ 0x1, 2 },
> +	{ }
> +};
> +
> +static struct clk_alpha_pll_postdiv cam_cc_pll0_out_even =3D {
> +	.offset =3D 0x0,
> +	.post_div_shift =3D 10,
> +	.post_div_table =3D post_div_table_cam_cc_pll0_out_even,
> +	.num_post_div =3D ARRAY_SIZE(post_div_table_cam_cc_pll0_out_even),

[Severity: Medium]
Can counting the trailing { } sentinel in num_post_div cause a division by
zero in clk_alpha_pll_postdiv_fabia_recalc_rate()?

All six clk_alpha_pll_postdiv definitions (cam_cc_pll0_out_even,
cam_cc_pll0_out_odd, and cam_cc_pll2..5_out_even) set num_post_div to
ARRAY_SIZE() of a table ending in { 0, 0 }.  Their recalc_rate callback
checks all num_post_div entries without skipping div =3D=3D 0:

drivers/clk/qcom/clk-alpha-pll.c:clk_alpha_pll_postdiv_fabia_recalc_rate() {
	...
	for (i =3D 0; i < pll->num_post_div; i++) {
		if (pll->post_div_table[i].val =3D=3D val) {
			div =3D pll->post_div_table[i].div;
			break;
		}
	}

	return (parent_rate / div);
}

If firmware leaves a PLL enabled with a post-divider field of 0 in
PLL_USER_CTL, clk_lucid_ole_pll_configure() skips programming it, so
recalc_rate matches the sentinel and divides parent_rate by zero.  Using
ARRAY_SIZE(...) - 1 for num_post_div excludes the sentinel.

[ ... ]

> +static struct gdsc *cam_cc_seca_gdscs[] =3D {
> +	[CAM_CC_IFE_0_GDSC] =3D &cam_cc_ife_0_gdsc,
> +	[CAM_CC_IFE_1_GDSC] =3D &cam_cc_ife_1_gdsc,
> +	[CAM_CC_IPE_0_GDSC] =3D &cam_cc_ipe_0_gdsc,
> +	[CAM_CC_IPE_1_GDSC] =3D &cam_cc_ipe_1_gdsc,
> +	[CAM_CC_TITAN_TOP_GDSC] =3D &cam_cc_titan_top_gdsc,
> +};

[Severity: Medium]
Does placing cam_cc_titan_top_gdsc after its four child GDSCs break
gdsc_pm_subdomain_remove() on teardown?

The four IFE and IPE GDSCs all set .parent =3D &cam_cc_titan_top_gdsc.pd.
On unbind or probe rollback, gdsc_pm_subdomain_remove() iterates backwards
from num - 1 down to 0 and tries to detach cam_cc_titan_top_gdsc from its
parent power domains while those children are still in parent_links.

pm_genpd_remove_subdomain() fails with -EBUSY, skipping link removal and
genpd_sd_counter_dec().  genpd_remove() then unlinks the leftover
child_links from live parent power domains without holding their genpd
locks or decrementing sd_count, risking list corruption or leaking sd_count.

Either CAM_CC_TITAN_TOP_GDSC should precede its children or
gdsc_pm_subdomain_remove() should detach child GDSCs before root GDSCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D12
