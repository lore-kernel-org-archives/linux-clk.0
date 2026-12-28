Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433486;
	b=IGQscsuX87OG5CRDkVZsNbBedt1m5zm/HSo45lbZaqmzq4ZRzSt6izr4MDES5RPlb/bh
	 OVaX8aZedFD0kKYTZfKHnCPDSLh+ck//eowWg9IGUXxZmOlY+3y+K1nn9fm7qUo7tZHT+
	 bGhYYfDNRZ+oNGXbObkoY2CXAl8wmnk0VJQ62LijYQ7WQ71cdHJzU4GLoGFD6S6JAwmoM
	 rYz93dtFYT6/ApWmgUCQqdMiDpbu/Ywah5i9ViYrCvx38qlbAIL5NE1J+LhzbJssyWtLr
	 45i6qVhtT0ruw0B5WsOhPWavM1zAK+7yMvH+ZMvrC8lrJaU0/YHETiSzOOFo3AHobOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BbFHcrAGn+NRpVvKbdcsPdu8UetA2u30d3vtmCDquyI=;
	b=Qeiu/oUmozw+eLBilP5+9FwNHx+HCN7+qTyHYzhszOfeY9++pYkmwPHx1OXU5WSf6wrf
	 X9sMnNdTtzP2rpfwLL+9I4yKSSfVbxj1O+Az8uQk+bhAo9NVEn+6tLiaJuE5VAlbG3oK9
	 MMgD2JhEOuBJh+z7VctqJf+VkH2e0ycgAs6g2Gk8tpMYKbX/PpMEHXAeB+Cbu+fnxJNTB
	 fxyufrkSl1YiEjMByluSNIOhjOeNnhmQTXkWO+ggST7v5mVgyNDBktNHJFmcKdcvfEPzB
	 SXm++QpPPavQbQ0h7Oz91DwWwjxJDJyQCKmBuBh0fp3QF9FSHIAiYXuR0OWkIaRjJgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+45B3Bc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C77D606A31F;
	Mon, 28 Dec 2026 04:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+45B3Bc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544631F000DA;
	Mon, 28 Dec 2026 04:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433486;
	bh=BbFHcrAGn+NRpVvKbdcsPdu8UetA2u30d3vtmCDquyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R+45B3BcWJSLAv/YXIu/azr7nmK4p9aoNKNj08gmPhGTt1YI/IQU/6cgm8QKtmeOy
	 YhawfPX6/urOG1wcsxqLQYWWD2T6d94Shf/FVQLsxmzBCqUa66+mhITbe61XnQB+43
	 PEbd9F5tDRdD+NQ4Tsj/rUBGAGIZIBqCWVrPxzWtrqFkbeZqlpVUPvwVEDwIupCHbN
	 XeiRnSE1JQmrQTzaVEpUsWuUZp/DajEFvv8ghgkiidz+mqphvMKut+7xyMaDskQ4N6
	 wgOUZXyAKaQ36hQvkJ+q3JXmiEBOa7Gxm0vnHjxS2flob1leRdyodgrxyxi8mlVA3W
	 1O3vAehLtQzzg==
Message-ID: <sashiko-outbox-289984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] ARM: pxa27x: enable PCFR_PI2CEN when power I2C is
 enabled in DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingjian Du" <xingjian.du97@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-6-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-6-a63c1416be8d@gmail.com>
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
Date: Mon, 28 Dec 2026 04:51:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: pxa27x: hardcoded DT path in pxa27x_init() breaks DT ABI
--

commit 756288758731972feb6c7a5e12bf2e46f3084a5d
Author: Xingjian Du <xingjian.du97@gmail.com>

ARM: pxa27x: enable PCFR_PI2CEN when power I2C is enabled in DT

This commit checks for the power I2C Devicetree node in pxa27x_init() and
sets PCFR_PI2CEN when the node is available so the Power Manager I2C
controller drives its pins on DT-booted PXA27x boards.

> diff --git a/arch/arm/mach-pxa/pxa27x.c b/arch/arm/mach-pxa/pxa27x.c
> index 617af225628b2..06bc4ef39f42f 100644
> --- a/arch/arm/mach-pxa/pxa27x.c
> +++ b/arch/arm/mach-pxa/pxa27x.c

[ ... ]

> @@ -273,12 +274,24 @@ static int __init pxa27x_init(void)
>  	int ret =3D 0;
> =20
>  	if (cpu_is_pxa27x()) {
> +		struct device_node *np;
> +
>  		pxa_register_wdt(RCSR);
> =20
>  		pxa27x_init_pm();
> =20
>  		register_syscore(&pxa_irq_syscore);
>  		register_syscore(&pxa2xx_mfp_syscore);
> +
> +		np =3D of_find_node_by_path("/pxabus/i2c@40f00180");
> +		if (np && of_device_is_available(np)) {
> +			unsigned long flags;
> +
> +			local_irq_save(flags);
> +			PCFR |=3D PCFR_PI2CEN;
> +			local_irq_restore(flags);
> +		}
> +		of_node_put(np);

[Severity: Medium]
Does looking up "/pxabus/i2c@40f00180" with of_find_node_by_path() treat
undocumented Devicetree node and bus names as ABI?

Documentation/devicetree/bindings/i2c/i2c-pxa.yaml only defines the
compatible string ("mrvl,pxa-i2c") and reg property as ABI, not the /pxabus
bus name or the i2c@40f00180 node name.

On a valid DTB using a different bus container (such as /soc) or node name,
of_find_node_by_path() returns NULL and pxa27x_init() leaves PCFR_PI2CEN
clear, while i2c-pxa still probes the controller by compatible string and
power I2C transfers fail.

Matching "mrvl,pxa-i2c" nodes with for_each_compatible_node(), checking
of_device_is_available(), and verifying the 0x40f00180 base address via
of_address_to_resource() (calling of_node_put() on early break) would avoid
relying on hardcoded node paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-series-=
1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com?part=3D6
