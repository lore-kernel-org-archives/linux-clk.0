Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886339;
	b=s4oo9kzlGtWWigaMigpaAl3jxJdNMM/37lVIEhxhcXUA7CRekwW2crtd4Np0EZ5GsMjp
	 +EZlPqlBAJNuezGVNp9Cw7nJ2DIm1GKEz8B/zyv57t3Tlk9QZtvv0Tz7idIikmsJtDyrO
	 vx0trhPehUjni9I1Fc9TRTdRubLo9/zuPjji5s8gpXQi02Cfz2F0dyLAO/8jKKy3Oiev5
	 NaDWbTTQxNxiZKKNcvvT1RHN5FOSzbAsPRrREywigFIDrt8qVvkCh971nHKn4HNKgLvzu
	 nv/xtV4V8RlCUXGQISiSDlLqSNvknk/2yKgBiXoYsfIcU6DOx4kIHPMAilYmhS4H+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k3dtdwgXqOwHW1dMvx2PPSOEDImaQTFrTzpNkJ9iFu8=;
	b=2zGTHFpI35bMWSRpBlV73hO5T2HYN5f3fwTSvWy+Loz1U1HcVipIn6INbUpIKaF/iNy6
	 cpbCPMf0qlWOZY2b8LWrdVyImsjKMkrdi+SsgcnbIidFHHdZUs+BdGXKTbeTQSFURPqyW
	 QCC2J9svMOITYt7bGTUFOEAWHmQX8xDoI0HrrsEf2xL/PWEq3oT8guXiCCKNSp6uaatFO
	 JS3fynZy8saGALHcHPPkZWtU2KcQYrJexVExAkeepy1fdBMZSUG1h0X3jWRJ8/tvxs6nk
	 n3BRyEicblkh3H9A/9zprbZHze4H4YDwDx9LTRRNO5jhuchfd4q+lXhkg/MuhMLki4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrXoPYOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D72606A31A;
	Thu, 10 Dec 2026 07:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrXoPYOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166041F00936;
	Thu, 10 Dec 2026 07:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886339;
	bh=k3dtdwgXqOwHW1dMvx2PPSOEDImaQTFrTzpNkJ9iFu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZrXoPYOrPXBzpQl9KkYESPmuPuQKqZNFrANtFoS5hckfRytHQVXnJ0157/wfQQs/U
	 rwsjGkR5arY5tlMJVHhBtAlTu5/jEa13uODhw93T44EQ2OPcrVvddlc3C2izBoRSx4
	 3BYS2CYQTYlwfSIX/pDEtudw8qnEvLK4QaO/abUVcjhxh2LZfl+NzpzlktWKvCgxdn
	 6FsNy+wFGzQFErNC8svcVPVwQKWjXSObVagxBQZ1o3dq4X93zU9qyA+5yxhXuTMxKf
	 zPWLq2vfAAenhjlQnJ1djkex320CWW+ywpGlfga1DUk0Q1P5MYxqKWiAJvOQrwey8r
	 o4AR2aGUxGdVg==
Message-ID: <sashiko-outbox-260372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/14] clk: samsung: exynos8855: add block top clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raghav Sharma" <raghav.s@samsung.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210065023.3056582-7-raghav.s@samsung.com>
References: <20261210065023.3056582-1-raghav.s@samsung.com>
 <CGME20261210063303epcas5p1e99f3cd7744284cc7b4af94cb49173f6@epcas5p1.samsung.com>
 <20261210065023.3056582-7-raghav.s@samsung.com>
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
Date: Thu, 10 Dec 2026 07:05:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] clk: samsung: exynos8855: CMU_TOP dividers bypass
  top_gate_clks gates
- [Medium] clk: samsung: exynos8855: inverted PLL parents on AP2CP
  shared gate clocks
- [Medium] clk: samsung: exynos8855: duplicate parent names in six
  CMU_TOP mux tables
- [Medium] clk: samsung: __init exynos8855_cmu_probe() registered
  permanently
- [Medium] clk: samsung: __init exynos8855_cmu_probe() callable after
  free_initmem()
--

commit beb44d1cd42b2c8a2abcf28ec9f774ef45465dbd
Author: Raghav Sharma <raghav.s@samsung.com>

clk: samsung: exynos8855: add block top clock support

This commit adds CMU_TOP clock support for the Exynos 8855 SoC, registering
its PLLs, muxes, dividers, fixed clocks, and gates along with the platform
driver scaffold for sub-CMUs.

> diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/c=
lk-exynos8855.c
> new file mode 100644
> index 0000000000000..25b6e0150a39a
> --- /dev/null
> +++ b/drivers/clk/samsung/clk-exynos8855.c
> @@ -0,0 +1,1470 @@

[ ... ]

> +PNAME(mout_clkcmu_gnpu0_noc_p)          =3D { "dout_shared2_div1", "dout=
_shared3_div1",
> +						"dout_shared1_div2", "dout_shared1_div4",
> +						"dout_shared4_div3", "dout_shared2_div1",
> +						"dout_shared4_div3", "dout_shared3_div3"};
> +PNAME(mout_clkcmu_gnpu0_xmaa_p)         =3D { "dout_shared2_div1", "dout=
_shared3_div1",
> +						"dout_shared1_div2", "dout_shared1_div4",
> +						"dout_shared4_div3", "dout_shared2_div1",
> +						"dout_shared4_div3", "dout_shared3_div3"};
> +PNAME(mout_clkcmu_sdma_noc_p)           =3D { "dout_shared0_div2", "dout=
_shared0_div3",
> +						"dout_shared0_div3", "dout_shared1_div3",
> +						"dout_shared2_div2", "dout_shared2_div3",
> +						"dout_shared4_div3", "dout_shared3_div3"};
> +PNAME(mout_clkcmu_dnc_htu_p)            =3D { "dout_shared0_div2", "dout=
_shared0_div3",
> +						"dout_shared0_div3", "dout_shared1_div3",
> +						"dout_shared2_div2", "dout_shared2_div3",
> +						"dout_shared4_div3", "dout_shared3_div3"};
> +PNAME(mout_clkcmu_dnc_noc_p)            =3D { "dout_shared0_div2", "dout=
_shared0_div3",
> +						"dout_shared0_div3", "dout_shared1_div3",
> +						"dout_shared2_div2", "dout_shared2_div3",
> +						"dout_shared4_div3", "dout_shared3_div3"};
> +PNAME(mout_clkcmu_psp_noc_p)            =3D { "dout_shared0_div2", "dout=
_shared0_div3",
> +						"dout_shared0_div3", "dout_shared1_div3",
> +						"dout_shared2_div2", "dout_shared2_div3",
> +						"dout_shared3_div2", "dout_shared3_div3"};

[Severity: Medium]
Are the duplicate parent entries in these six mux tables intentional?

mout_clkcmu_gnpu0_noc_p and mout_clkcmu_gnpu0_xmaa_p repeat
dout_shared2_div1 at indices 0 and 5 and dout_shared4_div3 at indices 4
and 6.  mout_clkcmu_sdma_noc_p, mout_clkcmu_dnc_htu_p,
mout_clkcmu_dnc_noc_p, and mout_clkcmu_psp_noc_p repeat dout_shared0_div3
at indices 1 and 2, omitting dout_shared1_div2 which sits at index 2 in
the other 8-input NOC mux tables.

Because clk_fetch_parent_index() returns the first matching entry, the
duplicated higher indices cannot be selected via clk_set_parent(), and if
hardware selects them CCF will calculate rates against the wrong parent.

[ ... ]

> +/* ---- DIV ---- */
> +static const struct samsung_div_clock top_div_clks[] __initconst =3D {
> +	DIV(CLKCMU_DOUT_PERIC_NOC, "dout_clkcmu_peric_noc",
> +	    "mout_clkcmu_peric_noc", CLK_CON_DIV_CLKCMU_PERIC_NOC,
> +	    0, 4),

[Severity: Medium]
Should the dividers in top_div_clks parent to gout_clkcmu_* instead of
mout_clkcmu_*?

All 59 entries in top_div_clks bypass the corresponding gates in
top_gate_clks, leaving the CLK_GOUT_CLKCMU_* gates as orphaned leaves
with no children and no CLK_IS_CRITICAL or CLK_IGNORE_UNUSED flags.
Downstream CMUs consume CLKCMU_DOUT_*, so enabling or disabling them
never reaches the CMU_TOP hardware gates and CLK_SET_RATE_PARENT on
top_gate_clks is unreachable.

If manual clock gating fallback is triggered (when the DT reg size differs
from 0x10000, as in the binding example), exynos_arm64_init_clocks() puts
the gates in manual mode and clk_disable_unused() disables all 65
top_gate_clks gates at late boot, hanging the SoC.

[ ... ]

> +	GATE(CLK_GOUT_AP2CP_SHARED0_CLK, "gout_ap2cp_shared0_clk",
> +	     "mout_shared1_pll",
> +	     CLK_CON_GAT_AP2CP_SHARED0_CLK,
> +	     21, CLK_SET_RATE_PARENT, 0),
> +	GATE(CLK_GOUT_AP2CP_SHARED1_CLK, "gout_ap2cp_shared1_clk",
> +	     "mout_shared0_pll",
> +	     CLK_CON_GAT_AP2CP_SHARED1_CLK,
> +	     21, CLK_SET_RATE_PARENT, 0),
> +	GATE(CLK_GOUT_AP2CP_SHARED2_CLK, "gout_ap2cp_shared2_clk",
> +	     "mout_shared0_pll",
> +	     CLK_CON_GAT_AP2CP_SHARED2_CLK,
> +	     21, CLK_SET_RATE_PARENT, 0),

[Severity: Medium]
Are the parent PLL muxes for these AP2CP shared gates swapped?

gout_ap2cp_shared0_clk parents to mout_shared1_pll while both
gout_ap2cp_shared1_clk and gout_ap2cp_shared2_clk parent to
mout_shared0_pll, even though mout_shared0_pll, mout_shared1_pll, and
mout_shared2_pll are all defined in top_mux_clks.

Because these gates set CLK_SET_RATE_PARENT, wrong parent muxes will
compute incorrect rates, refcount the wrong PLLs, and propagate
clk_set_rate() to the wrong parent once a consumer uses them.

[ ... ]

> +static int __init exynos8855_cmu_probe(struct platform_device *pdev)
> +{
> +	const struct samsung_cmu_info *info;
> +	struct device *dev =3D &pdev->dev;
> +
> +	info =3D of_device_get_match_data(dev);
> +	exynos_arm64_register_cmu(dev, dev->of_node, info);
> +
> +	return 0;
> +}

[Severity: Medium]
Can exynos8855_cmu_probe() jump into unmapped init memory or dereference
a NULL info pointer?

On arm64, free_initmem() unmaps the __init section before userspace
starts.  Writing "exynos8855-cmu" to a platform device's driver_override
and triggering /sys/bus/platform/drivers_probe invokes drv->probe() on
the unmapped __init function, causing a kernel paging fault.

Even if exynos8855_cmu_probe() were moved out of __init, binding via
driver_override to an unrelated platform device makes
of_device_get_match_data() return NULL, which
exynos_arm64_enable_bus_clk() dereferences via cmu->clk_name.

[ ... ]

> +static struct platform_driver exynos8855_cmu_driver __refdata =3D {
> +	.driver =3D {
> +		.name =3D "exynos8855-cmu",
> +		.of_match_table =3D exynos8855_cmu_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +	.probe =3D exynos8855_cmu_probe,
> +};
> +
> +static int __init exynos8855_cmu_init(void)
> +{
> +	return platform_driver_register(&exynos8855_cmu_driver);
> +}

[Severity: Medium]
Does registering exynos8855_cmu_driver permanently with
platform_driver_register() leave an __init probe callback live after
free_initmem()?

__refdata only silences the modpost warning, and suppress_bind_attrs
only hides the driver bind/unbind sysfs files.  A post-boot DT overlay
or a deferred probe retried after free_initmem() still invokes the freed
__init exynos8855_cmu_probe() and reads freed __initconst match data.

Using subsys_platform_driver_probe(), or marking exynos8855_cmu_probe()
__ref with a system_state >=3D SYSTEM_FREEING_INITMEM check and an info
NULL check, would avoid calling into freed init memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210065023.3056=
582-1-raghav.s@samsung.com?part=3D6
