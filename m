Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748434;
	b=oyvXLFUcGWRWere+EItdK640baaTpcJy5KnysSLZ7BblhfTfYhvHWf2VdF+4xpSXlfgs
	 vCs+pAo/kgJixMkZcyfIwqHyfp7Z1MobTcfQrEI+LXQMzKLfREg7Lw/DX6cTyRNRUxYI8
	 AutcalkasdAg1GOIOLZrt6HVouhsaZ2RIv/tGmYaoqVxOGN/V1J9c8jdrF7s/YH5GPKu3
	 H8Z/ChLetmrFWHDn4iztTlqfH0cAB0eUaL1Ob4/KS9nRbbmZ+EGeVY6xOFFU8vxaDVluG
	 DTN0hL9L073WLd689ITOqwpO+OmuRJyM5r6dhEuUA2jdPpb7LNuLKWDyrhudciIlHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GiaBs2SDvgMn2rSMPzm6gz9oIbb1a4mkL00rNSlOGUI=;
	b=Hixl9QXZBtBtvbeZswYx9TL6ZXdTYWT1bTpaPE1P3ld6FU2EXX1mJ0dAwIc0atC7Fq2z
	 6wCTIVHeJ8X+rlFX2nBps6FpIGQBHR7qNqtgZrvUWwbbzPOOLGXvYOWRdlLZQXQRkc9gs
	 uR0/4t/qp5aA9qB37i5BMfJsfLy8K+bDBCzCoP5lnUh+oY6rLbfkh1RZgL3z1H2if4TS5
	 vPGcEwDHStkCZFIZ8uZxMhC1k9/x0pkb6KTb8KcJnHhivtyjXWLZNvIJq0pcSrQCrpAfY
	 rTtV5CJDvS07xsf6lPOgGSovwsOabSZ+/8Y1EGFhCgUVRgQrr58wZzkywBIHdTqgZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxHsmojK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D484D606A32D;
	Tue,  8 Dec 2026 16:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxHsmojK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369881F00A06;
	Tue,  8 Dec 2026 16:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748434;
	bh=GiaBs2SDvgMn2rSMPzm6gz9oIbb1a4mkL00rNSlOGUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QxHsmojK45QE2uVrNuO/Hpe/nChK+5n+dsqCj/d18Xpul3y9O+v3anpaj/Vs8fq1h
	 DKGmKJJ5AaPdlhTZO+fjTwMM8IL1a1TPevJaI26bNqKz3xX6l3vh2Ecvs6F5b1JhuG
	 rvOP/KwR4uufL1764ybqp5lKggjPT/B5GpRb00VV8/aPl6U/NjczsY4RtL17v6YfPm
	 yMtBDqUbPsEN+TXMue5UPad0TGhZTszTHDRpePUlj2m1J7Uj7EsEqTCAwABvdPbTm+
	 R+9V/2pYVboRvwS5RLjsx4Qwv13sb5XfyV1sOqQkM0vNezkjYa9fzd1F2fya7Gbgos
	 Mkd0N7Xql0g6A==
Message-ID: <sashiko-outbox-257093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 19/19] soc: ti: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-19-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-19-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: ti: pruss disables runtime PM before devm mux clock
  unregistration
--

commit 38d8ea6c7dd069d6065522965588793e859d8c5c
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

soc: ti: Pass struct device * in clock registration

This commit passes the PRUSS struct device pointer to clk_register_mux()
in pruss_clk_mux_setup() instead of NULL so the registered mux clocks are
associated with their provider device.

> diff --git a/drivers/soc/ti/pruss.c b/drivers/soc/ti/pruss.c
> index 7a72bb4dacdb1..2dfb4a4bc7542 100644
> --- a/drivers/soc/ti/pruss.c
> +++ b/drivers/soc/ti/pruss.c
> @@ -346,7 +346,7 @@ static int pruss_clk_mux_setup(struct pruss *pruss, s=
truct clk *clk_mux,
> =20
>  	reg =3D pruss->cfg_base + reg_offset;
> =20
> -	clk_mux =3D clk_register_mux(NULL, clk_mux_name, parent_names,
> +	clk_mux =3D clk_register_mux(dev, clk_mux_name, parent_names,
>  				   num_parents, 0, reg, 0, 1, 0, NULL);
>  	if (IS_ERR(clk_mux)) {
>  		ret =3D PTR_ERR(clk_mux);

[Severity: Medium]
Can this leave the mux clocks on clk_rpm_list after runtime PM is
disabled?

pruss_probe() enables runtime PM before pruss_cfg_of_init(), so passing
dev causes clk_pm_runtime_init() to add the mux clock to clk_rpm_list.
Clock unregistration is deferred with devm_add_action_or_reset(), which
runs in devres_release_all() after pruss_remove() or a failed probe.

Both pruss_remove() and pruss_probe()'s error path call
pm_runtime_put_sync() and pm_runtime_disable() before returning.  Until
devres_release_all() unregisters the clocks, clk_pm_runtime_get_all()
(e.g. clk_disable_unused()) fails with -EACCES and aborts the walk.

Registering runtime PM enable and the put action via devres before
pruss_cfg_of_init(), or unregistering the clocks before disabling runtime
PM, would preserve teardown order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D19
