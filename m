Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826690;
	b=s0REdsfIgrZfddglCXThY7j4M+jxTa0vE5iX02wJf8XggaKC5KAnC8u5xPY/NHDEIkHq
	 B34b7I5LMKt/JXXefBfB64AXMpS5WCk73qZGRGNyK46qtqiQUIFJ+a9qt5wrTnM23kFHZ
	 0OgZvrG1nEH8upDl1S1EYIqf/dZCRCEi2EHx0ks7A+B6nN+NuDMSsOX/FWRdDhBAtZq3u
	 HLwmT5ucfketP9yUoAHh9zrVHiXm3UwdCfC0YGuoJKMr6+qgCz+9MjPsptc3umAM+8iW5
	 tqdRO1DeUpCXYgqRITOZJfMm5BPJgJdFIFaOGtBGNBJttntVNyE25rmpQg2a+fNsPqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8omR+8XpKjYZjzW7UcWJY30PYf58/zUGEGw30kDsu/w=;
	b=jMb3Sw8j2/GOcYH3gvNSmCkQIEm+JGXvRTPewunBlh3V5iEtuw9zHtVBzfZj688rd7u2
	 Ra+VXgwmYOUDS/ACMUrwI/1zygVLuClkmhcj9OaRruNirTwg9hxz7Ip+EWSUbmWe41Wl8
	 /DpHP4N+bvk+ViI/2XKAOTTidnRyh8EPRX3mp5+7s+f+5zkeSsYXTenQuZ3kNrNitE44U
	 XL0lbMn/42E+lU+tYMOppR/4g2M7xuOmV9+dgLpCUPxODybHFvTh3e/ygS+DfAFk+uMk5
	 c1WC4/nmg1JUKY6W4SkVfYJbPjBzz3EkNAvdJ+i/0iufX+ZTdd2FKD6m1IOGdwwfSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSXPLtAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51223606A32D;
	Wed,  9 Dec 2026 14:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSXPLtAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7C71F00A13;
	Wed,  9 Dec 2026 14:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826690;
	bh=8omR+8XpKjYZjzW7UcWJY30PYf58/zUGEGw30kDsu/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SSXPLtAUHwlzqeuJiGAXWyFK3t1D4B06zgQuaxWbBG+uPM1mgtF7qyog44de7Gz5w
	 Aj22YRdbVRKAolGTzlmqaxEhuXzOiFbeXl4Wk00F6oyK7WoYMekd5N5Zp5VoNA6J8e
	 GiTr2zOx2foe2PWaT6wzSh4XEp14wVoqOccmnIa7aLzIZo9C40hRsbUxw4kTFenAmc
	 Gp1O7W4ZeBKY4UPD4VuVw+BHaJRF9uSBxfSlXysmKDc0otJtFgguJiu83bs1xCExAc
	 pC0ihWoM/gSL7KC5k6I6D2BbzODrapnl8ijAKTfq2WfSlxKreyiqyOUbH+Y1F2Tf0x
	 wD/HGmLOxbppw==
Message-ID: <sashiko-outbox-258919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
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
Date: Wed, 09 Dec 2026 14:31:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: tc9564: direct int-to-void* casts break 64-bit
  CONFIG_WERROR builds
--

commit 1791ab0097713faa3f93e7199f93dca72890262b
Author: Alex Elder <elder@kernel.org>

clk: toshiba: introduce a TC9564 clock driver

This commit adds a platform clock driver for the Toshiba TC9564 SoC that
registers its PLL, fixed-rate, and gate clocks and creates an auxiliary
device for the embedded reset controller.

> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> new file mode 100644
> index 0000000000000..b3e5e0f2f1014
> --- /dev/null
> +++ b/drivers/clk/clk-tc9564.c

[ ... ]

> +static void reset_adev_id_free(void *data)
> +{
> +	unsigned int id =3D (unsigned int)data;
> +
> +	ida_free(&reset_ids, id);
> +}
> +
> +/* Create the TC9564 reset auxiliary device; called by probe */
> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *=
regs)
> +{
> +	struct tc9564_aux_data *aux_data;
> +	struct auxiliary_device *adev;
> +	int ret;
> +	int id;
> +
> +	aux_data =3D devm_kzalloc_obj(dev, *aux_data);
> +	if (!aux_data)
> +		return -ENOMEM;
> +	aux_data->regs =3D regs;
> +
> +	id =3D ida_alloc(&reset_ids, GFP_KERNEL);
> +	if (id < 0)
> +		return dev_err_probe(dev, id, "failed to get reset id\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);

[Severity: Medium]
Will these direct casts between 32-bit integers and void * break 64-bit
builds with CONFIG_WERROR enabled?

On 64-bit targets, casting int id to void * and void *data back to
unsigned int triggers -Wint-to-pointer-cast and -Wpointer-to-int-cast
(and the Clang equivalents), failing the build under CONFIG_WERROR=3Dy.
Casting through uintptr_t or unsigned long avoids these warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209141839.1235=
590-1-elder@riscstar.com?part=3D3
