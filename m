Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668346;
	b=Bl5sQWa7RWq+bsAgpn7TOvwQ6gIfXXaT7eFvHU4uyQp8W4yynNVuofDdq4Gq3zzx8qqy
	 Dh1RNvt/nlOTr1ilA0qSMO1Cq3EtpGMvmQjbWAwvboMTCzwATGNz52x7ncp6OCMoU2AJ8
	 5JJOfxgIDQ35PlDy6DP0mxluBRk//7s5O9ycWMhn4p+zaR9ByJ3azOuRkIBCwYBwR5VH2
	 GSZ28BKa/q2tOXVIPjcje/S99/wPR2QF16rDfoQmL3TRD9o19H30ckEE2JK5DTTH4Rveq
	 YmT5vkXUBr95dml0VtxNrIKj7rbwgDcppGIbX+g/LwmAD9ZtPupylVeggHGQR6px0Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
	b=lK2zff/f8sn/qM7y43kMf8hEN8ZYlaUuoD2IDrN6w6khNkisolcTKl/DrcE6DAOHYm7S
	 l/Ft1mQWvZapyrllD/tY4v9BK0UV0qR/+AdaoD0Fa9Hr8LsXS0hLoSzGP4y3tyA5i/eX+
	 nDsAIPfgI1E1SoiSd7eA2/X9+5nCeklRscTaD74K0kJOnbwDJ+LkcP3qMJI43YTYH0pga
	 2ggIYWcJtuEZVreBbcO2nHbQDtkjsebGOgzjAb2/YB/8DtSKGu5wrRDSeHld6mnaJwPNL
	 rqUKRF0Etp83T8CMOQnBUmTAz4YbbouPptu8ocjeXkKulKQHbn1E/k+8F1HUuc8O+LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic62k89M;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0870606A335
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0870606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic62k89M
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so3060455f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668344; x=1797273144; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=Ic62k89Ma7Vi0FoKSyqi3Y/y9Hu6sk8VGPmNjeVDxcoO5a8B57gF+H+KKPm7o3rFl5
         J8CCVBbtTCM+Y+00mKNDM/tn4Akf1BR3+vUxZOmqmZ+F5aFjbQoYmPPCL1mbW59S6fVl
         mpaCTqs66df/cgpshL0xDwhplILohm0wFkkwr7N7uqh5ITz6KhoplAlGhSzEEjAjirgj
         hRoHG77CD0nHBkvIH/wle3zCWCMTtNKH9XKgsLdg1ojRe3kY0C7+a8bMyi9jP8EluhST
         pB+7ZPrW00hxfZ1x+bGFuX6QsPHZVbMbuoAfZt63MHH5nWFEgiiGv0qS3NoJiHbnLTUh
         XH+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668344; x=1797273144;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=X9knMZGtlEz2DcVUGRsC9oFchWJMkGhG9Bwenc5ZqQC8MTL9QZW/UtkzA+QNeR1q2A
         4FUoztCoPKggmVTgflIcZlGE5VdrO/s4hap7r4mMnOIuIQvJ46JpewJP1LgStLDxkRy9
         ykGaa1VT2KR4qVTcImYLG2QHXFanflDXBJiK/1NSltp/4zLFoTnV4i3NzgrWk/dz9Fc1
         bdKKgf/I1ViUJUBPvwes8V9c7+DugRszLaDtsg5QVJA2zvTjH6Wz4SRzNh3jgZC8MNSb
         8lahVmhaN+VIrKf8GHizm1iOIOPuFJ8P42SbFUEjVOn8wQkFm2dfYQsKh3auL9vYM6O0
         dGcQ==
X-Gm-Message-State: AB4q+uGV9/si2SgWJjaSAH5A34rwyLWaewPmFiJaDHUtqFFHTUButf6j
	Ajq9I81dCQOkw1bJ/gYZYcIFTadqO3v4s5AZlFq+vrPshfEWpw0R7dqk
X-Gm-Gg: AZFdTZfvB/HYAcBmWQibsxAJO4wZszsKyq7yrD3aEsreUIDFrAmff/YDSxP02M54LCX
	dMAGL/CNMGxNRxrbQDYZv1jSHcL3NpPcWzgBCvXPOlei7jgxrnBhU4uljZsx6Ow7adD2VNAaULd
	oLp8K8BjK4u+TuMlC3qx7LpccXE9aGePkdxxW3TrCE6xtptlyYoniM5fpkDQb6eNHyFPdVxSOJq
	VbedDvRYL879IHkmTBhsfQg3oOgyT120xYrqfiL8+iW9nwkGHBDl+E4RExgCYixvEADASmcPXf/
	rqKx6vDQiMGahCAuAt8HcqFDKfYqHwWM9usSRDsIaX/afP36soQo/cAxHmqpJzz4GYQTzGghI0U
	TrMEuEH+UaPFfbkxCY9vYkms/u9MRFsrD+KK+Av0gbInmj8Uhgm3x5ng73p0ZSj35IDsXV8tl1Y
	wXlLufhi0rLuuWTTON754SqJABMJaSVswVzOOPkxstzApEZPdDi4bDXt4LS/bfMj6AAlSyvGvfp
	tlqESm0YbfakV9njapawXfXXu81HVIoWSzdDq8RjPe9DdTUv8QRiim2meHLkjfknmOoWlH6jnWj
	/W4Hp4u+1H00QQS0jqdQP+42UiDRpYAhMhOnsqstJvsAOhAOaZ+MiV44U/kZQXGo
X-Received: by 2002:a05:6000:4383:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4d1ea1d5cf7mr25445188f8f.28.1796668344211;
        Mon, 07 Dec 2026 10:32:24 -0800 (PST)
Received: from localhost ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm26237361f8f.11.2026.12.07.10.32.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:23 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:32:19 +0300
Message-Id: <DNEPRSWHLCWU.2ZNRSNEG5D8R4@gmail.com>
To: <sashiko-reviews@lists.linux.dev>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
Cc: <linux-clk@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>,
 <lee@kernel.org>
Subject: Re: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
 <sashiko-outbox-254715@kernel.org>
In-Reply-To: <sashiko-outbox-254715@kernel.org>

On Mon Dec 7, 2026 at 9:21 PM MSK, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: mediatek: missing mux->reparent update in
>   mtk_clk_mux_hwv_enable()
> --
>
> commit f9cd3297ea865f8079caf6d9ed2844922a5c4bd5
> Author: Alexander Letuchiy <asalde.le1@gmail.com>
>
> clk: mediatek: clk-mux: Add ops for HWV muxes without FENC
>
> This commit adds mtk_mux_gate_hwv_clr_set_upd_ops and helper macros for
> hardware-voted muxes without FENC status bits, polling the mux register's
> pdn bit after the hardware voter status bit on enable.
>
>> diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-m=
ux.c
>> index 5f4b07e7c757b..5e322af4c000e 100644
>> --- a/drivers/clk/mediatek/clk-mux.c
>> +++ b/drivers/clk/mediatek/clk-mux.c
>
> [ ... ]
>
>> @@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_h=
w *hw)
>>  	return ret;
>>  }
>> =20
>> +static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
>> +{
>> +	struct mtk_clk_mux *mux =3D to_mtk_clk_mux(hw);
>> +	u32 val;
>> +	int ret;
>> +
>> +	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
>> +		     BIT(mux->data->gate_shift));
>> +
>> +	ret =3D regmap_read_poll_timeout_atomic(mux->regmap_hwv,
>> +					      mux->data->hwv_sta_ofs, val,
>> +					      val & BIT(mux->data->gate_shift),
>> +					      0, MTK_WAIT_HWV_DONE_US);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return regmap_read_poll_timeout_atomic(mux->regmap,
>> +					       mux->data->mux_ofs, val,
>> +					       !(val & BIT(mux->data->gate_shift)),
>> +					       1, MTK_WAIT_PDN_DONE_US);
>> +}
>
> [Severity: Medium]
> Should mtk_clk_mux_hwv_enable() check mux->reparent and write the update =
bit
> to mux->data->upd_ofs after the pdn bit clears?
>
> mtk_mux_gate_hwv_clr_set_upd_ops uses mtk_clk_mux_set_parent_setclr_lock(=
),
> which sets mux->reparent =3D true when mux->data->upd_shift >=3D 0.  As n=
oted in
> 31a42c2f3b5d ("clk: mediatek: mux: Update parent at enable time"), a pare=
nt
> change made while the mux is gated may not take effect until enabled.
>
> If clk_set_parent() runs while disabled, the mux can stay on its old pare=
nt
> after enable while the clock framework reports the new one, and mux->repa=
rent
> remains true.  Checking mux->reparent and pulsing mux->data->upd_ofs unde=
r
> mux->lock after polling, as in mtk_clk_mux_enable_setclr(), would fix thi=
s.

The UPD write in mtk_clk_mux_set_parent_setclr_lock() already takes
effect while the mux is gated on MT6895. Tested on hardware: with
mdp1_sel gated, parent switched univpll_d4 -> mainpll_d4_d2, then
enabled through the HW voter; the frequency meter reads 273 MHz, i.e.
the new parent. Same result when switching from mainpll_d5_d2.

This matches the existing FENC and HWV+FENC mux ops
(mtk_clk_mux_fenc_enable_setclr(), mtk_clk_mux_hwv_fenc_enable()),
which don't re-pulse UPD on enable either. mux->reparent is only
consumed by mtk_clk_mux_enable_setclr(), which these ops don't use.
