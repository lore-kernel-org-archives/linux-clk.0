Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748430;
	b=47KQ3zxkzqtj7cJY3Q11YUgIjbZ3wTO1FjYJKOTRprCYIu/9jNRc47Zwh0PnmOwctRdE
	 b/u/LiDhg841QR8koVn8Eg1ZaCNJF3/8NYEmITifaQNuV0h5RRagKG+ReLpszSt+Hgeo4
	 DMmDzZ84zejKFAqN4ioUdwoszvK0Fkisv6LLIerddHjw41/GN0sBj7mLQgo0oAkHIx1Xh
	 SVo29IhZ6TjOffN89mbuFE9ZWnEezWJz2YhOL0wdRTeHYjgRJY3mjMtS9TKhF/WYjsuTD
	 4oOqG81x2xte39enlZQ+3TT+28phiJbbyBLBg6WxRAT/IowKnJx4Tzqd01C3/DNGqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VHjMkPu9WgU/xzTkIDEPm+JuZbBETH6Uxh4x73Bxg88=;
	b=ERfGf01o1L5c3S3vXG1MLUJViCArbLzC90Y1KcFt3iW971Z7PbN/lP7KqSYXJf8oXwpv
	 C77yndiPyJ24hxXqqdvcpgXDA1r1bRh+xH4VmecJeXwJZQ44/pT5/kooG877TaE14mFAB
	 rUBot/TPw0LxWdUTBVK6E/F4ihY07fU5rlQRTgQM3WscKOOtBV/vCPJWgD36JKRmc+rcD
	 vmJMktb5eJzMMkvsY3ghG/4I52YNe0ewRgWov6j2srJhTwlCkH23I3giFAXxri0FFyfnD
	 5uFiVi5Km+scGtbWt/PphNrteFU8Z4YPl/QL6YCN2rt3AcBa/9jYlirSSHn94tshUEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INslxww7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADE3606A31D;
	Tue,  8 Dec 2026 16:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INslxww7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1601F00A07;
	Tue,  8 Dec 2026 16:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748430;
	bh=VHjMkPu9WgU/xzTkIDEPm+JuZbBETH6Uxh4x73Bxg88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INslxww73mEiDqvCsDHGWEOJAoLz25irbE9iyr3gYCe8dPfL7ZdOXRXXYBzFvEufO
	 8AxYJmI+7XIhr3B9VC81uBcJrPM3/ZoM8i7pYlzN4kyCmb1Cn76TA+OpFgbBlwLZf9
	 oEKS5CAZqnzQ5907iB9eSeYIIbu6odYOxrYNuDEs7+6x3hc2v5tzk+xMCkfLoO+a3X
	 I9UBxzNDoGa5alXjOF3CSKcyKSEOTCi+qLlIBkWAutMt0B5ZPt9qXh1yK5lrfkfCUM
	 wqT7PH8nUrULNK01byqwVLM+/etlsyOLdy0uole/cuwkAC6h2J/HtxPdJYHoQK28al
	 7sSGPingwgP3w==
Message-ID: <sashiko-outbox-257088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 14/19] net: txgbe: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-14-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-14-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: txgbe: txgbe_clock_register() pins module via child
  i2c_designware clk
--

commit 5abf18dee921f80b7aa9e710d499bbad69fd87ac
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

net: txgbe: Pass struct device * in clock registration

This commit passes &pdev->dev instead of NULL to clk_register_fixed_rate()
in txgbe_clock_register() so the fixed-rate clock is associated with the
PCI device.

> diff --git a/drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c b/drivers/net=
/ethernet/wangxun/txgbe/txgbe_phy.c
> index f40ee2935e6b9..e149a1d824a27 100644
> --- a/drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c
> +++ b/drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c
> @@ -428,7 +428,7 @@ static int txgbe_clock_register(struct txgbe *txgbe)
>  	snprintf(clk_name, sizeof(clk_name), "i2c_designware.%d",
>  		 pci_dev_id(pdev));
> =20
> -	clk =3D clk_register_fixed_rate(NULL, clk_name, NULL, 0, 156250000);
> +	clk =3D clk_register_fixed_rate(&pdev->dev, clk_name, NULL, 0, 15625000=
0);
>  	if (IS_ERR(clk))
>  		return PTR_ERR(clk);

[Severity: Medium]
Does passing &pdev->dev here prevent the txgbe module from being unloaded?

With a bound device, __clk_register() sets core->owner to the txgbe
module instead of NULL.  When dw_i2c_plat_probe() binds to the child
i2c_designware device, devm_clk_get_optional() -> clk_hw_create_clk()
sees owner !=3D core->owner and calls try_module_get(core->owner).

That reference is only dropped when txgbe->i2c_dev is unbound or
unregistered in txgbe_remove() -> txgbe_remove_phy().  On non-copper
wx_mac_sp adapters with CONFIG_TXGBE=3Dm, rmmod txgbe will fail with
-EWOULDBLOCK unless the device is manually unbound first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D14
