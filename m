Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832059;
	b=j2vgi7tQYKLev7rBPvnZfAV6QS6UXBgz+9X91sAsLYjOC1cqNobDHC2IdNu3UdWZLQ9n
	 ujtXWJnuZvaqygHp9ENZpgGYqT33XObtEZr/mruBUvd0zAsFsCwcCNlaenxHHm5F6W/hm
	 D5o05sQb0tLg6s12vQFRb2l+1ZDF3o9RFI2P0LXPsVN5IDt9YlTWKUtbOFRqt9QzauRs/
	 0zGgKhi53uXgHXALpC1euxuFK9S4IK/KmAlwL8HEH6ZWuQhQU3fd0oTXJcpN4G3hUn1sX
	 TGxboMAPG61SIF7xc5f+RCBhf9G/MuU+BSAsuWjUSxYVKUGs4q4baAcgLJ7c4tIQ5xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832059;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=yrbXkkAaJHGv6sxGeY5qqInGue8ehHLkMh2+zNFNQFk=;
	b=ZkENsWZeFYI55q6FNsdauVWsF2Lm90fYlSXVc2WOYjkolCigWtgQigCcuKLkgXgshZY0
	 N3NEBZdG8r6pxEV1hGVAqJGAFIxDe+TT3UVaY5xUVLhmOoCrestO8bJaFL0fKm6J+kIBe
	 79zk6962uBfyQ83U+avUZDOtq637N3+wEm4W8YvJXN5+6Jhjd7OmVb4KWfh5V6l1X0w9v
	 jJg00BKN+ElGEV/vc+QcX0m7QMEG1Wif9DCFxe5EDihLNB9MRVHjDAzbCLgN4Ltddgf2U
	 hj7gBIDOYc+cdVHxm5FO8HEWUSLkcMAtEx/L9Su35KoNxhN1IMDvIp+GIk1pDynABOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XrI1TVc2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C4E606A31D;
	Wed,  9 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XrI1TVc2
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4A8A32004F6;
	Wed, 09 Dec 2026 17:00:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796832052;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yrbXkkAaJHGv6sxGeY5qqInGue8ehHLkMh2+zNFNQFk=;
	b=XrI1TVc29ylwfNjy6f8dgckNYNrF0BuxHaCS4cCaetxiVVvNHeqo+vbUZ9CSYrqDRwUPMf
	R5FToAfWlOiw49bPer9L0qQZCjU5VsnpIui+9uENlOlHbMdf0nX6NTVGTvzJqpApKRRW9Y
	AWHInWdZjk7Ni6qojG7K3Byc5yiX/lB4I3rAJUgNZrZlMTjPep6KPUfMgdBG3XtK72/DJk
	Em0jRzG8CYnOm9SUBkjPkaY+R5gr2+We580ZhPj0+WuZsJRNg3JFbYNRGawcN21L3vTxx5
	dJBVYSpv4ivcvgti1o4ybZZj+ms9kq87md/OA6Wto9HJ4ZoKxFnA2zEbizKAsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796832052;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yrbXkkAaJHGv6sxGeY5qqInGue8ehHLkMh2+zNFNQFk=;
	b=C9Y+oiqdN0acLM3QzJ5CUxbOpRA19xRXIcJ0z/CFXdqPDekqV/4kyloEex4rfqMGmsqYC1
	YDuB8weBv60bg/SCLusri3HX+0s8j8mRhpH2PD7/Q/d6hXK8ik/3kl54evCqDoPGNWF3HL
	WP10adRRnNOZEiarcXznuNUCKU/rACn9txlXXczlr1WiRg/NQdM5zYX45LZVCBXfQdnojd
	dK03r9ivPShtDjuxwC9tbv+8/AwbNS3a0Vi+cYrSJYeGcPtbsnxzf2DNIs6z9JWyOKkw3S
	AE0/r2sO03vdvo1ZT6uQ0babjj8p5ldnInrcp20IHzLFUauqOgWCScXTVLcoIg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796832052; a=rsa-sha256;
	cv=none;
	b=Wpr/21taXvNr+7CEEHXqt4dFd34sRrfmnDDveulImxVXKljQFU+Ig1/Yu9P6O+vi8C8gJn
	phOoEnwDdS4LxhJPDugsxm/RBmLtKQI0H8xBH8i2Hg2GoNzVXY5/PNmbtYsCgsJgJZ/de1
	+dihf9Lns+i79Tx7RYL8e/7bAlDNwpOTTLL6b+PKInGHyfwR8tlN86w7EIIhqDntb7ZRq4
	QBP+F8JuBfpxmdGcxBC9yoBx4rsNdU3JPOSZOB+HLUqSenkm23N0CPBvE2cT5Q0CNjqaF/
	GAKYT0XkH419gSXj9YfAU/wxZ83s5o3Asgf1ZbwM6rSB7EVob8vESY9LzXDxxg==
Message-ID: <1976a9768364fb4735b7baf4023f1fe8f10c31bf.camel@pengutronix.de>
Subject: Re: [PATCH v1 2/2] reset: starfive: jhb100: Add System-1 reset
 controller support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Changhuang Liang <changhuang.liang@starfivetech.com>, Brian Masney	
 <bmasney@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Stephen
 Boyd	 <sboyd@kernel.org>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 17:00:52 +0100
In-Reply-To: <20261128083554.2993-3-changhuang.liang@starfivetech.com>
References: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
	 <20261128083554.2993-3-changhuang.liang@starfivetech.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sa, 2026-11-28 at 00:35 -0800, Changhuang Liang wrote:
> Add the reset controller of the JHB100 System-1 clock and reset
> generator (SYS1CRG) to the JHB100 reset driver. Its reset IDs do not map
> one-to-one to the hardware reset bits, so the controller is registered
> with a reset ID map.
>=20
> Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
> ---
>  .../reset/starfive/reset-starfive-jhb100.c    | 23 +++++++++++++++++++
>  1 file changed, 23 insertions(+)
>=20
> diff --git a/drivers/reset/starfive/reset-starfive-jhb100.c b/drivers/res=
et/starfive/reset-starfive-jhb100.c
> index 883f67ff1fa6..2170c88810db 100644
> --- a/drivers/reset/starfive/reset-starfive-jhb100.c
> +++ b/drivers/reset/starfive/reset-starfive-jhb100.c
> @@ -38,6 +38,25 @@ static const struct jh71x0_reset_info jhb100_sys0_info=
 =3D {
>  	.map =3D jhb100_sys0_map,
>  };
> =20
> +static const unsigned int jhb100_sys1_map[] =3D {
> +	[JHB100_SYS1RST_SYS1_IOMUX_PRESETN]		=3D 1,
> +	[JHB100_SYS1RST_MAIN_RSTN_CHIPTOP_SENSOR]	=3D 5,
> +	[JHB100_SYS1RST_VOUT_RSTN_HOST0]		=3D 8,
> +	[JHB100_SYS1RST_VOUT_RSTN_HOST1]		=3D 9,
> +	[JHB100_SYS1RST_HOSTSS1_RSTN_BUS_ESPI]		=3D 10,
> +	[JHB100_SYS1RST_HOSTSS1_RSTN_BUS_PCIE]		=3D 11,
> +	[JHB100_SYS1RST_HOSTSS1_RSTN_CRG]		=3D 12,
> +	[JHB100_SYS1RST_BMCPERIPH3_RSTN_CRG]		=3D 13,
> +	[JHB100_SYS1RST_BMCPERIPH3_RSTN_BUS]		=3D 14,
> +};
> +
> +static const struct jh71x0_reset_info jhb100_sys1_info =3D {
> +	.nr_resets =3D ARRAY_SIZE(jhb100_sys1_map),
> +	.assert_offset =3D 0x54,
> +	.status_offset =3D 0x58,
> +	.map =3D jhb100_sys1_map,
> +};
> +
>  static int jhb100_reset_probe(struct auxiliary_device *adev,
>  			      const struct auxiliary_device_id *id)
>  {
> @@ -59,6 +78,10 @@ static const struct auxiliary_device_id jhb100_reset_i=
ds[] =3D {
>  		.name =3D "clk_starfive_jh71x0.jhb100-r-sys0",
>  		.driver_data =3D (kernel_ulong_t)&jhb100_sys0_info,
>  	},
> +	{
> +		.name =3D "clk_starfive_jh71x0.jhb100-r-sys1",
> +		.driver_data =3D (kernel_ulong_t)&jhb100_sys1_info,
> +	},
>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(auxiliary, jhb100_reset_ids);

Acked-by: Philipp Zabel <p.zabel@pengutronix.de>

to be merged via clk tree.

regards
Philipp
