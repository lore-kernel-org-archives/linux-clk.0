Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291270;
	b=Gp1UfD1PUPJswggMhVjKiQaVy1Og8JTFK6Ne0IvQnMJf0CqY/OXtE/mVRezMxnzdMas3
	 8YG/Kd+8jzLqdbFgYgPFR5SK4D93zQmgfw+cjOmOlYKF6EN3y8zEBi/alToc314wcQo0e
	 9eXtd9BFVmc2Grasw+YCATHH7lEzkhi9X10LRw9heeVf4Y2bMT/NoAJCbhlLm7DmyBdS/
	 kDREs2dRgZxvVnnovN5dix14tAcOxYOJNTG6bAkHW9Iv1AV8OF2+MgQa7/kbRq9IF8gkD
	 rKptXirYwhcm6RRvM11aTV6vOY2tTUVOaRY1w60nk9kCPE5EPlSpLI4zCuw00yDKlCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6bIW1fHWsp9ULNhcl7jrP+S9FUyWUhbVdFrEfIyVpco=;
	b=y1x/DgaDb57N9NaFa5eWNNYwPepNtaKi2vg7yCNNu5DcZwHOT3Mb1F9fMr8juoCfOWYr
	 /ZMiFdhKp966CS6EfCX4Kk4qdG9BDCeby4qehhLbhR9heAd2bjg3pJCElWvD+EUbX+KzS
	 BCoB0UwtsvThYTc9O8FUPYTa9KP5w+z+RRysPU8vTF4CSknPsvGMo3DvNS12RFDgIjLsK
	 RtoZ22YAUfBIKQtzAhGmbrWIwa7KtxG9b6UnuM6H08xbFjRUuFGFAoo7Uv5VD5n+G+W/f
	 0vbZRVv58S7C87jS+f/HURyvKqYn8muNQvJ202FSzCDYIe+HTD0BgLa3gYMVUx3WPsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F5Pg/CTB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5432606A31A;
	Sat, 26 Dec 2026 13:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5Pg/CTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60CB31F000D9;
	Sat, 26 Dec 2026 13:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291270;
	bh=6bIW1fHWsp9ULNhcl7jrP+S9FUyWUhbVdFrEfIyVpco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F5Pg/CTBtHkrPsYjUy6ZdYDwB3wJuwAL52ChAS6kxNUNDk9cx33JFmJXgulrBmLzf
	 Mt04scGhw682KZ2CoEcV5gb4QzduIbHkBWIhDe228/Xp7NomUL3MUrZ3Fe0IKJDlDk
	 YSzcprzAYb1ex2TzxGBYqFsgl/P/YYkbMEbOk5OCscRqmx5QYLHVQ98yc3PQiNJY/g
	 D/LIyXXxDsLjlhyg4YWo/wIguoGAaKtNUMzlo+eoVr+B4H8BcJT1O2v32ZHRfbj2ld
	 X4tBLgYReVwPsC+zhXmjBErw3TwJPR46KR5CS3sAEpWHSwIGhvhk999k9sSvYOP4j0
	 6htQ6V5mzarNQ==
Message-ID: <sashiko-outbox-288962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: clk-ref: register clockless regmap with
 syscon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liviu Nicoara" <lnicoara@thinkoid.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
In-Reply-To: <20261226130809.25524-1-lnicoara@thinkoid.org>
References: <20261226130809.25524-1-lnicoara@thinkoid.org>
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
Date: Sat, 26 Dec 2026 13:21:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: qcom: qcom_clk_ref_probe() fails with -EEXIST on early
  syscon lookup
- [High] clk: qcom: use-after-free of devm regmap registered in global
  syscon_list
--

commit e9831c9b58aca32f68ce1d8a7a7ef70e7f697b25
Author: Liviu Nicoara <lnicoara@thinkoid.org>

clk: qcom: clk-ref: register clockless regmap with syscon

This commit registers the clockless MMIO regmap from qcom_clk_ref_probe()
with syscon when the node is syscon-compatible, and expands tcsrcc-glymur's
regmap max_register to 0x20ffc.

> diff --git a/drivers/clk/qcom/clk-ref.c b/drivers/clk/qcom/clk-ref.c
> index 4ae855ac49954..d5c45adf2edd5 100644
> --- a/drivers/clk/qcom/clk-ref.c
> +++ b/drivers/clk/qcom/clk-ref.c

[ ... ]

> @@ -189,6 +191,13 @@ int qcom_clk_ref_probe(struct platform_device *pdev,
>  			return ret;
>  	}
> =20
> +	if (IS_ENABLED(CONFIG_MFD_SYSCON) &&
> +	    of_device_is_compatible(dev->of_node, "syscon")) {
> +		ret =3D of_syscon_register_regmap(dev->of_node, regmap);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Can an early syscon lookup cause qcom_clk_ref_probe() to fail permanently
with -EEXIST?

Because TCSR nodes are compatible with "syscon", syscon_node_to_regmap()
passes create_regmap =3D true to device_node_get_regmap().  If a consumer
like qmp_pcie_read_link_mode() runs while qcom_clk_ref_register() defers on
regulators, of_syscon_register() populates syscon_list instead of deferring.

When qcom_clk_ref_probe() later calls of_syscon_register_regmap(), the
existing entry returns -EEXIST and aborts before
devm_of_clk_add_hw_provider().  All TCSR reference clocks then stay
unavailable, and the generic syscon regmap keeps bi_tcxo prepared.

> +
>  	return devm_of_clk_add_hw_provider(dev, qcom_clk_ref_provider_get, prov=
ider);
>  }

[Severity: High]
Does registering a devm-managed regmap with of_syscon_register_regmap()
cause a use-after-free on unbind, module unload, or probe error?

qcom_clk_ref_probe() ties base and regmap to devres, while
of_syscon_register_regmap() keeps regmap in global syscon_list permanently
with no unregister path.

All callers (tcsrcc-glymur, tcsrcc-x1e80100, tcsrcc-seca) are tristate
modules without suppress_bind_attrs =3D true, so sysfs unbind or rmmod frees
regmap and unmaps base while syscon_list retains the pointer.  A failure in
devm_of_clk_add_hw_provider() hits the same unwind path.

Any later syscon lookup or access triggers a use-after-free of struct regmap
and an unmapped MMIO access, and re-binding fails with -EEXIST until reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226130809.2552=
4-1-lnicoara@thinkoid.org?part=3D1
