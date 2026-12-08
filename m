Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755601;
	b=HRt7btRfxsaouqQZ19R8azVzQKK7qmiqhty4Std1dww7HH+hLqvu67LKIO7vbdl/SE6E
	 HnpQ7tmcnBu4+0tQb2YaFga7QvBHHbtal98zBZyc7EdfzLf4sXAinIfQ86VFZEyq8v3MU
	 rvxAdeYITT276+oRUaQ60K2M9ddKSY4TCo7yFaicOQnWtu9JUPbDpQEdb0xvE6PPwaUtH
	 suzibWU27XaS0ASTDkY+PLzGyQs1uZ2i+sTQ7WFAGLh42k6mjgMia81uW7YT9TfLKFfG0
	 sxK562Z/unuXvthqviwy/BJtU8u26MQCmIoWhdTfrNH31Q06HnA2UhGICmD1nPE+1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WfjkRYnhF5q4vFG31WPtXXU+CwHVxm49uWpAc+/EyA8=;
	b=5EIl2PhkgJ93xZZUD+i/TB4HjGGhHVVTN7R7kD/32CNvGCjOL3/cJatQcePtZNcZlL/1
	 TVDiwkOF+ZZgdfn77/yqyCUUUcyBuHdU6xPN8w21bycl50ypT9OATgFhE/B1K3TmHd067
	 srjdolutzrl5Ot1jdY3+FOvwK8Du3eREzGufovqMQ0sxIBvhmjRnW9ebTDkiRpIv5oW+D
	 Wgp+AFpZ4G88GMx+RuL4wSeFpNqP/ctM7BdJbvF0oQH9VT8VXZjM4iWzmuY+2JPAPgJn4
	 uJU+273UDbEuwRDLpP1SHpqxQsrS3ayAdT9D99gGhvngj6Kc8Ye0vBDsAD7ahu7gDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFfaW9N1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C9F606A32D;
	Tue,  8 Dec 2026 18:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFfaW9N1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525181F00A06;
	Tue,  8 Dec 2026 18:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755601;
	bh=WfjkRYnhF5q4vFG31WPtXXU+CwHVxm49uWpAc+/EyA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HFfaW9N1HvVx+mRNZqRDVi4dwKG8ZX9OV1eJf4UVzWNwayWacY+Whh3fz/2ssJ/O7
	 0eOYkcbkNEgYOdjfNYTh8dcSCAYtae/V9lVH4921H2TSYD7srCDaOaQ3aawJy9lyCR
	 dVRKMZ/A1dQp3DAtJX5nPuy9LZ8raPHejlCV6UKti4oa+YFQIeh47jYbCkjfKIvc7+
	 Kb1KuE0gXyAx+/kRNDD8C2cWHevky8VT3Ks+TvI2SqZRvLRkCYgi47ebHjizD8m12K
	 wFFEM2gETfQfmNSNpHVnOGk+3EDQJ80+nY9a1P/PbZt+yZu7tLGQoQrVZz4JuQdTjA
	 56HR2LccoGffA==
Message-ID: <sashiko-outbox-257270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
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
Date: Tue, 08 Dec 2026 18:46:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: cs7542_clk_probe() fails to reparent orphan CPU/AXI
  child clocks
--

commit 900015fc556f03954863e2f9b4a068e33480060a
Author: Fil Dunsky <filipp.dunsky@gmail.com>

clk: Add Cortina Systems CS7542 clocks

This commit adds a clock driver for the Cortina Systems CS7542 SoC that
registers the strap-selected APB clock early via CLK_OF_DECLARE_DRIVER()
and registers the CPU and AXI clocks later in platform probe.

> diff --git a/drivers/clk/clk-cs7542.c b/drivers/clk/clk-cs7542.c
> new file mode 100644
> index 0000000000000..e97024549fa87
> --- /dev/null
> +++ b/drivers/clk/clk-cs7542.c

[ ... ]

> +static int cs7542_clk_probe(struct platform_device *pdev)
> +{
> +	struct cs7542_clocks *ctl =3D &cs7542_clk_data;
> +	struct device *dev =3D &pdev->dev;
> +	int i, ret;
> +
> +	if (!ctl->np || dev->of_node !=3D ctl->np)
> +		return dev_err_probe(dev, -ENODEV, "missing early APB provider\n");
> +	if (READ_ONCE(ctl->late_ready))
> +		return 0;
> +
> +	for (i =3D CS7542_CLK_CPU; i < CS7542_NUM_CLKS; i++) {
> +		struct clk_hw *hw;
> +
> +		hw =3D clk_hw_register_fixed_rate(NULL, cs7542_clock_names[i], NULL,
> +						0, cs7542_rates[ctl->speed][i]);
> +		if (IS_ERR(hw)) {
> +			ret =3D PTR_ERR(hw);
> +			goto err_unregister_rates;
> +		}
> +		ctl->hws[i] =3D hw;
> +	}
> +
> +	/* Make the completed set visible to concurrent clock consumers. */
> +	smp_store_release(&ctl->late_ready, true);
> +
> +	return 0;

[Severity: Medium]
Can downstream clocks parented to CS7542_CLK_CPU or CS7542_CLK_AXI stay
orphaned with rate 0 after cs7542_clk_probe() returns?

Inside clk_hw_register_fixed_rate(), __clk_core_init() runs
clk_core_reparent_orphans_nolock() before returning.  At that point
ctl->hws[i] and ctl->late_ready are not set yet, so cs7542_clk_get()
still returns -EPROBE_DEFER on each pass in the loop.

Because cs7542_clk_init() already registered the provider early, a DT
child such as a fixed-factor-clock registered during of_clk_init() lands
on clk_orphan_list with rate 0.  After ctl->late_ready is published,
nothing triggers clk_core_reparent_orphans() or of_clk_set_defaults().

Calling of_clk_del_provider() and of_clk_add_hw_provider() after setting
ctl->late_ready would trigger both orphan reparenting and
of_clk_set_defaults().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-cs7542-sys=
con-v7-0-94bc3b586968@gmail.com?part=3D3
