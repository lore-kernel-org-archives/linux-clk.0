Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667679;
	b=m+OaThQblAHN3VJTBMtiLSk92UaCxc0dXdhv+dZ8wCbaCmXb7wQEhUFiaLsDbjaLtu3P
	 x/Lqybt+qyPYbcdcTRGvfvMKXzF6x93n8Iu7ViBLaGKasNj6I3SOiiX/7bMyZB3QT/tZQ
	 D87/H1Phm7lvujYcAgATSHawrhr73RIhGrrI05lcJyRK+FM6pNgrOVs/MMrfmIKSnMiXu
	 BQ46ORlrESiPPMsJjZUU+AfMKiw4L0nbWPF8De4No3dSpg+dXkDTET/mDJjAkNlBtn5KR
	 WQpZEz2SpXWzaSb/zyxUPoV37WX+EFpJ6YZkVMFgr66iseB0DO1QcUvsR9P2Mq9TzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HfXytOYtY2cpDpJNd9ek/EvD0h6khFGAewTkYsLoig0=;
	b=3pyZGZELVmnhg7keyrLqCAk4tQuQ0SZj0LqTvI7X/qA488M2QbpLNRfn1SPpbNET3Am8
	 QWURPp0wJG26CyGxC81XsdxCuJb9ikU2yTtotyAvg1pQPZgJRU8Wt7QL/+Ta05GQC2PrT
	 AJUBJjS4qrqRBJr0CBTPyJpfd2s/MaITlBIhMeIFt2tSaVc5sGA/JStfZglfFrY7hrIUi
	 czV6kSXy0cZydKB2joNzDouV+48Q1Q314BXgThyBm7STxcmP4yywV8WzY8f9fOBUWO9Kk
	 FoZsKABFfsj1o/qcnP/NICz3QEDemWC/YDXqbL1oz83E0hXKdXSija4hzBSOFoGYYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7tgIxvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406C4606A31D;
	Mon,  7 Dec 2026 18:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7tgIxvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE2E1F00936;
	Mon,  7 Dec 2026 18:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667678;
	bh=HfXytOYtY2cpDpJNd9ek/EvD0h6khFGAewTkYsLoig0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h7tgIxvAShUZabzV055w+jxTJ7VZwteMwIoXJZM9ziPpiVsmzjhZBt5l2voBGnI+Z
	 PHceiVgetrte5v8rJl0f/OBEciEar87cb6S7HD879VqlyxW1NCFFutZ+SNU9j6Tejx
	 +8q0H45QbfPc6RZS78p8Fy2zJ+oo4sdYWIUD9mDsptpkjPWiMXfjrBjwkSbSnfFIm4
	 BBCIVa9vpd3EtC2fEl88eNWCL6JDvVNktd/Pclz14g6a8jINnrNDbBxloUWsi90AWU
	 aBmOQlnIAnebKdSPbiF6HxUPRJ6v3G4Ie0jwH2GZwrnRHCOIBG1n9dAz2pEelaJd4E
	 fue3ikuRZraew==
Message-ID: <sashiko-outbox-254715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:21:18 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: mediatek: missing mux->reparent update in
  mtk_clk_mux_hwv_enable()
--

commit f9cd3297ea865f8079caf6d9ed2844922a5c4bd5
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: clk-mux: Add ops for HWV muxes without FENC

This commit adds mtk_mux_gate_hwv_clr_set_upd_ops and helper macros for
hardware-voted muxes without FENC status bits, polling the mux register's
pdn bit after the hardware voter status bit on enable.

> diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mu=
x.c
> index 5f4b07e7c757b..5e322af4c000e 100644
> --- a/drivers/clk/mediatek/clk-mux.c
> +++ b/drivers/clk/mediatek/clk-mux.c

[ ... ]

> @@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_hw=
 *hw)
>  	return ret;
>  }
> =20
> +static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
> +{
> +	struct mtk_clk_mux *mux =3D to_mtk_clk_mux(hw);
> +	u32 val;
> +	int ret;
> +
> +	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
> +		     BIT(mux->data->gate_shift));
> +
> +	ret =3D regmap_read_poll_timeout_atomic(mux->regmap_hwv,
> +					      mux->data->hwv_sta_ofs, val,
> +					      val & BIT(mux->data->gate_shift),
> +					      0, MTK_WAIT_HWV_DONE_US);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_read_poll_timeout_atomic(mux->regmap,
> +					       mux->data->mux_ofs, val,
> +					       !(val & BIT(mux->data->gate_shift)),
> +					       1, MTK_WAIT_PDN_DONE_US);
> +}

[Severity: Medium]
Should mtk_clk_mux_hwv_enable() check mux->reparent and write the update bit
to mux->data->upd_ofs after the pdn bit clears?

mtk_mux_gate_hwv_clr_set_upd_ops uses mtk_clk_mux_set_parent_setclr_lock(),
which sets mux->reparent =3D true when mux->data->upd_shift >=3D 0.  As not=
ed in
31a42c2f3b5d ("clk: mediatek: mux: Update parent at enable time"), a parent
change made while the mux is gated may not take effect until enabled.

If clk_set_parent() runs while disabled, the mux can stay on its old parent
after enable while the clock framework reports the new one, and mux->repare=
nt
remains true.  Checking mux->reparent and pulsing mux->data->upd_ofs under
mux->lock after polling, as in mtk_clk_mux_enable_setclr(), would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D2
