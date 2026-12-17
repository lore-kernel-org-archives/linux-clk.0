Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480282;
	b=ycjFpgUG7VwqJCIQBKFpzgnfHoi9uyNY3VlGup1RsZ+1AVsubChFejdBmdk2ztiu7Kl2
	 unzMW9j6yPf8hr8x0JROmoIPm1ih0/QPTPDZdq6e0PDAyxxGb+gDjZIoECRqN5T66dksA
	 5FUf0Ib4mqcJ8BXIJ3OxkpESD4AOREhUrYU3bnKc1V3vQmD5lye5avlHkfbEEAtCtoEm2
	 Wo70xozZrqLjx0OGGe/1ONTydFi9dfB43jYRGmd/uOGsf61xYssKJw+DvXQcMrPMwA8ce
	 GE/gSyrx42zlpHDwTG933lEy9/B3fDsEj5TCK72y9mNDdh/dWm0OPHTpW0bf9wulGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E4R4+0hy98v9pKbs8VDxa1n93jRl3nj3qyipGQUpJ/A=;
	b=FeyIOKO53R04Hzk/ovsnBoDLCy1JNPXP40SsbqIXZMpPHwt/hIi76IZINWqEskTSAJqA
	 Po80YrDxis6ZpeUIKFGCy0WpAFDMYj7YAQmCFurbaRs5LJXk1xw8gc8WTpDVSoxMMTDGw
	 Q3U3htgUY+i0Hzc+3abu40wnb72TYIUkBc0buPDKxp0X3fm6omEa3qHRcLn7Ot2hrOtl7
	 +wd/0BfcTgGrxGki2vWUuenIRgwrnyse27+GwHB84gk2a0D1YwQ/vpL190UJJ33r+OkAN
	 brN2Rmdp5QaF49SziDNTVHcVDaYyieW7IPWEYPopvpXYFpu54nzs1LMiscNmA/ozQsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWb4ROt1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAE2606A31D;
	Thu, 17 Dec 2026 04:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWb4ROt1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936D91F00936;
	Thu, 17 Dec 2026 04:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480281;
	bh=E4R4+0hy98v9pKbs8VDxa1n93jRl3nj3qyipGQUpJ/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cWb4ROt1uLPf2o+Hmm81rkfguPsSCcWLxExbdoLgoUI7v800RrijEZoS5ASIjbIXS
	 pV85+IYCbIH/j/tY1pfRQD+4xRzu6v8hF0kOSH5lxJhk0tpHnIn1sw9xVClbbpDkED
	 YO/gfEkLScQf3pt81tVunzgex5BcsGGkPPrtygTITFNhYbhd335s3OIOgmi+Tuo/A4
	 hG08h6TLt56u6gUB3D+5gkfD2Uo7ZBNP/lHdeWi2hr8H4C/JZmb80RlXUtc/MpWCq8
	 UdEDfXvPJEwHCmUrL96toh50n6Yn5yDOr5apFuV1G6IytGuQZFSM48oU+y+00jB7j9
	 UArnkifVwF5yQ==
Message-ID: <sashiko-outbox-274444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for
 Seca
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:04:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: gxclkctl-kaanapali: redundant match entry instead of
  DT fallback
--

commit 3d06487aa9ffae58c85f47a2c9b68154829cd289
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: gxclkctl-kaanapali: Add support for Seca

This commit adds the qcom,seca-gxclkctl compatible to the OF match table
in the Kaanapali GX power domain controller driver.

> diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxc=
lkctl-kaanapali.c
> index 8b71dc66ebbd6..6d9813ccdedb7 100644
> --- a/drivers/clk/qcom/gxclkctl-kaanapali.c
> +++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
> @@ -55,6 +55,7 @@ static const struct of_device_id gx_clkctl_kaanapali_ma=
tch_table[] =3D {
>  	{ .compatible =3D "qcom,glymur-gxclkctl" },
>  	{ .compatible =3D "qcom,kaanapali-gxclkctl" },
>  	{ .compatible =3D "qcom,milos-gxclkctl" },
> +	{ .compatible =3D "qcom,seca-gxclkctl" },
>  	{ .compatible =3D "qcom,sm8750-gxclkctl" },
>  	{ }
>  };

[Severity: Low]
Does gx_clkctl_kaanapali_match_table need a separate entry for
qcom,seca-gxclkctl?

The match table carries no driver data and Seca GXCLKCTL is register
compatible with Kaanapali.  Adding a standalone compatible grows the
match table and prevents older kernels that already support
qcom,kaanapali-gxclkctl from binding to Seca DT nodes.

Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
already pairs identical blocks (qcom,hawi-gxclkctl, qcom,maili-gxclkctl)
with a qcom,kaanapali-gxclkctl fallback so they bind without driver
changes.

Moving qcom,seca-gxclkctl into that fallback list in commit "dt-bindings:
clock: qcom: Add Seca graphics GX power domain controller" would make
this driver patch unnecessary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D8
