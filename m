Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985182;
	b=Oyeb+4V3pJyclGsIffDjSgwoGYY/6ReyDMXoA0cMWbvlIaYgGg3FBI1HMXL1K2HPqves
	 SCyBTFCUBoEN88KHm4WpCio5E9O0eng5i5IMB2i5cSUnANgzU758KsT8KRumQXdADC0xq
	 ZvmLVPnk1ck37RhVGqd7VhCtKBPMimRHUX31oOJebchZIJxWejnalBwT9tA0y6K912AQl
	 aFeI9R1zHpWbHgS+9Mpeyk9gMw3I51UnXugUPbd0iYKQ4Y+W06/zfh5mlafDRe67m3Cf6
	 vJv8U3L+UGe4WaOXG5Rv6IDnJ7AQv0DUJYmIQQme9FIn8vl7TB9MiaBRkTRd8Ft6nxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b+69XkAmslj+AdiqaWqg3tO9zubtKJ6U5qv9vmvdlNA=;
	b=zHF2AeCj5l6cez5gDvvdcN+6El2Q7Ow9hSjQBbgYBWNEasceLEi1LTYyTk/G8BXzcIEd
	 aLOe7wpCHvbHuyZLnlYfbeCOKL+bkClAOutuKH/FkmPLxWk5MKBFoo8gedcsiocAV/mba
	 irlygYQeb6/AVJrEhXZwm1YXBNbXh8xUcQ+B0AZ/jOWD4pfBVON/l5HwxnwaoN+b3ipED
	 P2YG24z3j7nqMc6FOeJu1b36IIxEC/eVIlX50HS6Sq4L+4fpLEPWT+Sxpc1tE8ABGdK6h
	 d0RP8qjQ04Eb+QZbfFZrJG/QSX78OZUOIAyXernBLpRQ2BmMKwyjTOQEXrHd0jbzJJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9hxleG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A458E606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 10:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9hxleG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207AF1F0092B;
	Fri, 11 Dec 2026 10:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985182;
	bh=b+69XkAmslj+AdiqaWqg3tO9zubtKJ6U5qv9vmvdlNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H9hxleG1z0vOV+A1vY6+k3Kv4JH8BB1XO71pD5nYmZhtZlxPoC0QudI/8zFUGdHAf
	 e2zB+j7W1EJC9uNrN8mTtLyRtHkD4ftH9suD5LVKVTNAKfxgYDzNB203/rAidX7Axs
	 qSX/YxCU1Xo2j5/S0q8z02NmxLrSLmYBfSgmdzo9oaSLh4Ay/tBATIWnaGu7N35tFM
	 YZ3xMHPR81Yc4UsDVOWduEgsjl4DAFv8PKSucOtS+Wr1g4mQOTsCVTg5zdusm9RTl9
	 P0r7LCKmmsI+tEeHa8cdbO1g/L1aN4gD/0FAlJybWolufetxQarpnpX+L2Okgt1sdn
	 sdTj6PbBnfrgQ==
Message-ID: <sashiko-outbox-263100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH treewide] pmdomain: Pass genpdspec to .attach_dev()
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geert Uytterhoeven" <geert@kernel.org>
Cc: linux-clk@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261211100733.562390-1-geert@kernel.org>
References: <20261211100733.562390-1-geert@kernel.org>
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
Date: Fri, 11 Dec 2026 10:33:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pmdomain: zynqmp: missing kernel-doc for genpdspec in
  zynqmp_gpd_attach_dev()
--

commit 7f6edadcce1408f8d7f88c69fda6c8318571bd88
Author: Geert Uytterhoeven <geert+renesas@glider.be>

pmdomain: Pass genpdspec to .attach_dev() callback

This commit passes the full power domain specifier (genpdspec) to
generic_pm_domain.attach_dev() and updates all .attach_dev() callbacks
accordingly.

> diff --git a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c b/drivers/pmdoma=
in/xilinx/zynqmp-pm-domains.c
> index 892c070933409..f31a5bbf02640 100644
> --- a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
> +++ b/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
> @@ -150,7 +150,8 @@ static int zynqmp_gpd_power_off(struct generic_pm_dom=
ain *domain)
>   * Return: 0 on success, error code otherwise
>   */
>  static int zynqmp_gpd_attach_dev(struct generic_pm_domain *domain,
> -				 struct device *dev)
> +				 struct device *dev,
> +				 const struct of_phandle_args *genpdspec)
>  {
>  	struct zynqmp_pm_domain *pd =3D to_zynqmp_pm_domain(domain);
>  	int ret;

[Severity: Low]
Should the kernel-doc comment above zynqmp_gpd_attach_dev() be updated to
describe @genpdspec?  Without it, W=3D1 and documentation builds will emit a
scripts/kernel-doc warning for the undocumented parameter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100733.5623=
90-1-geert@kernel.org?part=3D1
