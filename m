Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151611;
	b=5XRM0ooiIJvRqqGtx4Hla7n9oFtDoAnhOPvLWP5/Tf9tFsfryfcf8xApNyoZ2UhyaToJ
	 4R68M88J6IOLkRoSLD/IdcSHaawbQfpTvAKtcFUVZRjUaD0Q0ry7e1XzQoSlPTvn+29Hl
	 +92P+xodm5imQkPRhajnhScAzqAVWwH2yz01Ng2ROzzQS1gcw69R+nN1U6szU2rWx8lcu
	 T+HmwEGcagtBdqiZHOHj44DvElhRjfHR+V8lwficZDJRu9f15r6CEdFyJRe+8L3bBtv0s
	 ak17EHedLwg/RLVYvKE/7Pi4r1tJFpJPL9ewUJNuOOZLzuEdc1UrY7yoHPE4cxdu1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ar1uAZHfdKiB2JNoQKCbFVU6KHWQj9iGVinXOAQOLd8=;
	b=M89dywvLYPg+br9+5V+ZNMSi6jIwxZveDuc0XHmPwx3UIra5roshI35jJRFP1PzmTC4W
	 S+CniD9pJKyWr8RJIVb+yD1H1DXfgzTxqYiUR6tn+lfasV3gbp2o+mlKR9meyPcwC/hxj
	 kK8nLYqV4PxouoDLqDJ4tVl1uCqjdiG+TiPZTJVXdU9FGCV78P3OAKPO5ZzgAAxYnPBVR
	 OH4YtoQ7gbdxSnJKpBLakKxa7yvmRrwlMaCFJgzN/MVEMqWkP22w4KXgFq1J8o6n7CyHJ
	 dqiWXjLm5ndHyavl2iWXpSnkvExVhCze788l4Izyxb94SVG9WKFFUqAql8C/dn0RthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnkXAEbf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491F1606A31D;
	Sun, 13 Dec 2026 08:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnkXAEbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A232D1F00936;
	Sun, 13 Dec 2026 08:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151610;
	bh=Ar1uAZHfdKiB2JNoQKCbFVU6KHWQj9iGVinXOAQOLd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gnkXAEbf9o6McaMBZtnJtBcVihYIMQZnL+CcuEnd6Z8y8c1hyw7xgnpR5Zd/LIoA+
	 Hi+/OdaBUn4fipa1WLDDIh67zq/sHSq2ERhsfuDU2SkSycSo2A3Fssr/R+XqqZ/gU5
	 +m2FTHZqiZz55/yykzL9JzKJyLGOKaZcBhvDhMi9gDg+GZgci3Ityy8ysej+GgrWD1
	 8LIGqsFX0NEsOTrRV3L/pzs8C1TJpa17FFvlJz6EsU8EZc34bGwMWHVRQGf50+tnFW
	 m7xL+0MAIzMfhBRwKsokBFEvIfCTfljS0O5OWiX1DDBzYLUypwTFiOkF8u9zWspFYM
	 FvUqmnhLzm5zg==
Message-ID: <sashiko-outbox-266471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:46:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clk: mediatek: MT6983 UFS Kconfig and commit message claim
  nonexistent gates
- [Low] clk: mediatek: clk-mt6983-aud duplicates
  mtk_clk_desc.populate_children
--

commit 096d14a5eca20c584e2c30ffd7f849324f16948b
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

clk: mediatek: Add MT6983 I2C, UFS and audio clock controllers

This commit adds clock and reset drivers for the MediaTek MT6983
imp_iic_wrap, ufscfg, and audsys blocks, along with their Kconfig and
Makefile entries.

> diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
> index eddc44ea2765d..504672e6c51b7 100644
> --- a/drivers/clk/mediatek/Kconfig
> +++ b/drivers/clk/mediatek/Kconfig
> @@ -384,6 +384,36 @@ config COMMON_CLK_MT6983
[ ... ]
> +config COMMON_CLK_MT6983_UFS
> +	tristate "Clock driver for MediaTek MT6983 ufscfg"
> +	depends on COMMON_CLK_MT6983
> +	default COMMON_CLK_MT6983 && SCSI_UFS_MEDIATEK
> +	help
> +	  This driver supports the clock gates and resets of the
> +	  MediaTek MT6983 UFS host controller and its M-PHY, in the
> +	  UFSCFG_AO and UFSCFG_PDN blocks.
> +	  Say Y or M here if the device boots from UFS storage.

[Severity: Low]
Are the Kconfig help text and commit message accurate about UFS clock
gates and M-PHY support?

clk-mt6983-ufs.c registers no clocks (ufsao_desc and ufspdn_desc only
set .rst_desc, and the file header notes clock gates are left alone),
and its reset maps only cover the UniPro, crypto, and UFSHCI resets
with no M-PHY reset.

[ ... ]

> diff --git a/drivers/clk/mediatek/clk-mt6983-aud.c b/drivers/clk/mediatek=
/clk-mt6983-aud.c
> new file mode 100644
> index 0000000000000..ea2b83adbcac2
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6983-aud.c
> @@ -0,0 +1,131 @@
[ ... ]
> +static const struct mtk_clk_desc aud_desc =3D {
> +	.clks =3D aud_clks,
> +	.num_clks =3D ARRAY_SIZE(aud_clks),
> +};
> +
> +static int clk_mt6983_aud_probe(struct platform_device *pdev)
> +{
> +	int ret;
> +
> +	ret =3D mtk_clk_simple_probe(pdev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_of_platform_populate(&pdev->dev);
> +	if (ret)
> +		mtk_clk_simple_remove(pdev);
> +
> +	return ret;
> +}
> +
> +static void clk_mt6983_aud_remove(struct platform_device *pdev)
> +{
> +	of_platform_depopulate(&pdev->dev);
> +	mtk_clk_simple_remove(pdev);
> +}

[Severity: Low]
Can aud_desc set .populate_children =3D true and use mtk_clk_simple_probe
and mtk_clk_simple_remove directly instead of these wrappers?

__mtk_clk_simple_probe() and __mtk_clk_simple_remove() already handle
child platform device population and teardown when populate_children is
set (as used by clk-mt2701-aud.c and clk-mt8183-audio.c).  Using that
also avoids mixing devm_of_platform_populate() in probe with manual
of_platform_depopulate() in remove.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-clk-=
v1-0-040b3aa93f07@yahoo.com?part=3D3
