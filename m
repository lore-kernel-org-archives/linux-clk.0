Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063683;
	b=smo5fiI8QldNfdtE4D3gXNWnMY8fT30UF08dC6v34dOjAUqOCXcAvK+O7x9B/9EjBMOw
	 iMauMZxIWtV89vhVKRFly8sN7Zt0OJRwA3Oqw8Ls316DdyJDuMTce2SV4+Q0exTrxXvjG
	 nkNoPxUa0sgTxMSzI0FGSMsjQWb72tpnIc2PUC+kQq6duIZzkkugUmJwoIvEXAZdysapE
	 9jL7KocEaW/zi5HKABEb6xtsT838oSJXca9FhzYVwPhj9I2kH+CumRQ6gZgxXMW7ey448
	 fesHBH0QHXXP8M89rt/H5h161L34Mz0IG6hSpVciDyrfwU8dKBUl6U9V4v5PHRndYjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
	b=zuzvrgVbgsvN0WoxVioslUfeQhutZC+opgvr7c6BdaSq1xj0EtrhLQKnKkhR8RGAMHdm
	 hJ66IgCuYO+qXbbd8aHVDyDRegGFLtUhMOPMYUdCqVuwNh8LOpqglqoDU+kH89FNuxVPI
	 /II8CMYqOX3aSMuiu0/IVmMA8teU01RnfKiEbywWqeg7e6FeX4PmlnT4oA7VUc4/GXIPg
	 +vqqkLVRjbyagzXp0FsStwUQ12yXVqiQ/5h/fc+tPyeyYgn5oEj8SGHcf9NfzQ5wfagfo
	 r6Kqd2gKhi7Oo6fAcjbAXHqgbbHUIMuptI1S1or99gXwPzfirou/nBOf6nOMBT5ekmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlqiWiSH;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB17C606A327
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB17C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlqiWiSH
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso83560605e9.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063681; x=1796668481; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=ZlqiWiSHr7MBxwCTGgwTFlcCEMmZaT5lcRTC9l7w5oGLYbJZL2UBZzgHehvOdBii0L
         fmHTH6EvMI6MOblC1ssfuf8nIT+UQ/CVaxF5URE9jRZRg20sOkgz7ERHASrWnlMlseyy
         sM4wZ9oCWahSWpIxvVRLVfigLqVgbqedmUE9idiLoUuZVFtsutmglXMrFBk8+EvSMqVO
         PKxKd0f2mEIomgxdD/JTr/iuruN8yYdZprsRgCr+N5/qu92FPOwSqPrvqqFqx+kT6Y8+
         dyJSMUKKqmsif8b5vPGQxMiDy2+lmh9xdLGsCr3USbVF92b6ZhuaW37YyYC+D+Y88mPL
         vX+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063681; x=1796668481;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=YyISveoqebcQA2pW1zgyAoSCwSzdHyy1hsfHbWJGscleTOX4CIZzklu3NNtb7lE7gI
         6pO3VgIKHeTe9zIgk0gEU9mPLV2IT2R0r5epaqJT3ZtwCoebgC2GGjpQnhY5nraAmKGc
         tNr14pJRHWtjM7zNvQ9Rni378as+uDHtiOUXDpEbUQ3GEmVkGeipxXg2gqn/JwIJZQiY
         A14krlAZ3/sZaEOCdhw/CtvBqkSTMQFp7X5fr481H6ntBZJbGcflD3u6MyTrLSz4DPEZ
         IYPZVqr9d5IR0NVA8bDFO1t0rvDwU/We0Cu1d6cALdNPo8MHDGXqMpVHQMcSdXml7++G
         mXEA==
X-Forwarded-Encrypted: i=1; AL+hErHLa7CgpLjOY9NJUOyCXDVlGy0jPgnv015jvyH1N6M5LCiVzgksGGgoSqi7Sr6327OVEIk7OKnWGAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qwZS03wfbCtJU5Wrnqc7Uq1RVyOBK9YRZLRRqw+JAoHXT0xWa
	Y8wwD7F/w22zlb2mXW7uRpMnqqWOdYDzKpnaAU+z3vHo5+ZBJxuMQyYR
X-Gm-Gg: AZFdTZdOs0wnI651fZQ1sSRACGB4nV01DGE1gVoRpJ5NBULilXNpCwJdnsZU/oCS/j1
	+dNm0uKpl8ZZWJnw4+EFhZz0l3Sg8uGZzf2ngTQZlPGThTIxjsvqgBfLZmf0kjTZ/5JzlMotwAt
	Rjkjc5CnVSITYPNjdte1+a3Dthgr6RBJ25ixD/cF3KTp0yzms0+ZzvSJzXB7Trfnx5KEPRhOJmG
	P5WD6okibf/DKbcDS9mcHly+yR09rtA24yrw1ffdTrM3stsIhegJl48B3gYoOMKTxNZRBK+dgxP
	wCaZ9Qz+6410YlRIQwuxvqf+bGYXUAKLbBykgQE+TnA7IlYpsCZQvnY3BJx/gfPsCZvPTTc/dKF
	j+wSUCxe8/Oiczg1KsQ7TaHkZgq6IRUnhBLa2ddH5wh3/J3TZVEri53rnrhfJaHkSw66spCPflw
	v/Am9WY9aw8AQwiyqflh1kHrt/MpdXj49c60gui0CxrdABrKeHpCCrZuMG+QgidEbUsCI2wPR/3
	p5qp+IB21oYL+6RP1CoALL5kTECKEzeGY3z/o7IT+yXyHYygGcI1cmOQkuYz1xtf2WNEntfdaW/
	O58FfGwfUdfbZLVFF0B1+Xu7VGjgLC0u1Wljk6HP6+5ynb2XV8O2vN2UaeX11qcTJtpwQ4zSc9f
	4xjmb7nTrR46EzWeK7INli/AXR8LhqrWvhYAXPZnQ0CTxuQfZ/VmKS0c8p7/Z4N38o8/NU3Zwd7
	jMtqfTmPcD44xZtCSpmzcpmoXkJakxNHt9qOJ94d57PwYDrAKkF+g7k+1wnxuRPtGe2DjUQk9nd
	isknHiwmzJsTgrYiNqNWLqPQUOTkA0S4VgYMcuEYIOjEhlub2UybwVslZJChPg=
X-Received: by 2002:a05:600c:1d09:b0:4bb:73d5:ab33 with SMTP id 5b1f17b1804b1-4bb88816acemr757140435e9.22.1796063681282;
        Mon, 30 Nov 2026 10:34:41 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55307773f8f.45.2026.11.30.10.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:34:40 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: sboyd@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, wens@kernel.org,
 samuel@sholland.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, hppiscas@163.com
Subject: Re: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 19:34:39 +0100
Message-ID: <E9sceydKQmmEBvRPbNattg@gmail.com>
In-Reply-To: <20261130132638.83998-1-hppiscas@163.com>
References: <20261130132638.83998-1-hppiscas@163.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 30. november 2026 ob 14:26:38 Srednjeevropski standardni =
=C4=8Das je Pengpeng Hou napisal(a):
> ccu-sun8i-r40.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.

This sentence is a bit convoluted, "Select REGMAP_MMIO instead of
relying on other drivers to enable it." would be enough. Not worth a
respin on its own though.

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 17de4c857b1f ("clk: sunxi-ng: r40: export a regmap to access the G=
MAC register")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
>=20
>  drivers/clk/sunxi-ng/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
> index 6af2d02..82e7322 100644
> --- a/drivers/clk/sunxi-ng/Kconfig
> +++ b/drivers/clk/sunxi-ng/Kconfig
> @@ -122,6 +122,7 @@ config SUN8I_R40_CCU
>  	tristate "Support for the Allwinner R40 CCU"
>  	default ARCH_SUNXI
>  	depends on MACH_SUN8I || COMPILE_TEST
> +	select REGMAP_MMIO
> =20
>  config SUN9I_A80_CCU
>  	tristate "Support for the Allwinner A80 CCU"
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>=20
>=20




