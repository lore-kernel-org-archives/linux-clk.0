Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636468;
	b=VLoJE8sQ2MaPrjS/9dAZ2TcBslVQWdscozpqF/LLYEifubUO1C495/xdpNpMejVWBWkb
	 qV+OaeQkmOFup4n0ABFFRY3bRzvO52n7gV7iSzBwKUw9dbzyDO1ppO6GHhpDstiRSDX+E
	 PU7rtFoK9E1bDqOl+GjSTTaF2DGlt+7VX1Zj1G6Tlfn/C8jT01kshDJbl0RzAiJoyibS5
	 5ObQ5Qqy4HCNwTDIq+3qG1hlZLC2jiIvwL5fwRT1dKpZst8xcNhEj9S+q3pKgV0wcPtj3
	 AExiT5K/xJHczRHEEQbvL9EniOGUmR4hRIbeL2DlCsXmnoY6fcYH1T+zCGlV2VT27xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kq5DMHx5p6HSMFson6gUQEVbZq/+yzU8/YJnedbadJM=;
	b=VzptJubsGqxn6hcbH6SI86vo63WDUZnmA+eFh1MX+x5Wi2zH4L4c5Drmn/UX7Ta7EOvk
	 cixluDYXSla4Tx5gUmqqsmNS2tu2dgMJ0tF0G0m4SchsCSxBbJbZzpUuO77Eklo5387Jl
	 UpBbRK4x0JD0tOMrQJze/7UpoClUXhViqoL5IRb6Lruo+bJYx4K99Xv4CZ9wT2drX8ClV
	 NmG0ahkTreq0eNS6+yKM4Z1ZChQTteqI0wgDCVZDTJM+CTJIBErQIv6UmrI43LapHQGdO
	 3fSbNqzmHRshAWPduGJqWbWCEsxBWB2qwhEbQfU+jIp7lLGEKc8/+O1aqDxA/zn15bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eS3BgM9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175E0606A32D;
	Fri, 18 Dec 2026 23:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eS3BgM9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945541F000D9;
	Fri, 18 Dec 2026 23:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636467;
	bh=Kq5DMHx5p6HSMFson6gUQEVbZq/+yzU8/YJnedbadJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eS3BgM9jAKdJscTD+QYIVD/kfHaW+dFWiUYxGwALXnzMUoPNOAufZg1NAHZcuCHj0
	 Q8xIN1cFjsch93h5dRw+dBny1eF1fbl1t9LmTGLcwqi203eFnebHjMCqHSlHHvuO9i
	 usNX4Ml2snmrHJRPsN+dhThaVBFel5Z6G3H6PQWgs74Iiy379hSqalPvacYvMwo+Bl
	 3buOgHB+8KDAGD0K8I48MATYXCas27ttIHEdB05k7KbOx86Eo8Hn7NS6EpPOsIWwLF
	 HOyvi9mxDPHhnMwRdwaOgfnIA8NqIF3oJLZtLqzW+K/eOTiqtDP5FgAQ9gjb7Zefb7
	 XEzchPYvrn/dA==
Message-ID: <sashiko-outbox-278783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 04/70] drm/msm/a5xx: map the A508, A509 and A512
 speed bin fuses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-4-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-4-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:27:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/a5xx: unchecked devm_pm_opp_set_supported_hw() in
  check_speed_bin()
- [Low] drm/msm/a5xx: missing Fixes trailer for A508/A509/A512 speedbin
  fix
--

commit d4d2711962f7a3f4a1aa48b5d798358b164751b6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> drm/msm/a5xx: map the A508, A509 and A512 speed bin fuses
>
> The A508, A509 and A512 GPU OPP tables are filtered by speed bin, but
> there is no mapping from the fuse value to the bin: check_speed_bin()
> uses the raw fuse value as a bit index. Most fuse values are well beyond
> 31; on arm64 the shift wraps and picks an unrelated bit. SDM660 fuse
> 135 lands on bit 7, which the SDM630-derived table enables for 775 MHz,
> above the 647 MHz that bin runs, while fuses 157, 146, 122, 90 and 78
> select no OPP and the GPU fails to probe.
>
> Add the fuse to bin tables of the vendor kernel to the catalog and use
> them when present, and defer the probe while the fuse cannot be read
> yet. Leave bin 0 for an unknown fuse, so that such a part only gets the
> OPPs every bin runs, and put fuse 0, the vendor default, in the top bin.
>
> Pick the bin numbers so that the existing device trees stay safe. The
> SDM630 775 MHz OPP is masked with 0xa2, so the A508 bins are numbered
> from 1: the top bin gets it, bins 2 and 3 do not. The SDM660 and SDM636
> device trees merge the same table into theirs, with the other OPPs
> masked 0xff. The A509 and A512 bins running 647 MHz or faster use bits
> 2 to 4, outside 0xa2, and get at most 647 MHz from such a table. The
> bins topping out at 585, 430 and 370 MHz use bits 8 to 10 and still get
> no OPP from it, rather than frequencies they cannot run.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This fixes speed-bin selection for Adreno 508, 509 and 512 GPUs.  Should
this include:

  Fixes: 1d832ab30ce6 ("drm/msm/a5xx: Add support for Adreno 508, 509, 512 =
GPUs")

[ ... ]

> diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a5xx_gpu.c
> index d31d11ddd34a1..db6d5a7e522b0 100644
> --- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c

[ ... ]

> @@ -1820,6 +1821,29 @@ static void check_speed_bin(struct device *dev)
>  	 */
>  	val =3D 0x80;
> =20
> +	if (info->speedbins) {
> +		ret =3D adreno_read_speedbin(dev, &fuse);
> +		if (ret =3D=3D -ENOENT)
> +			fuse =3D 0;
> +		else if (ret)
> +			return dev_err_probe(dev, ret, "failed to read the speed bin\n");
> +
> +		val =3D BIT(0);
> +		for (i =3D 0; info->speedbins[i].fuse !=3D SHRT_MAX; i++) {
> +			if (info->speedbins[i].fuse =3D=3D fuse) {
> +				val =3D BIT(info->speedbins[i].speedbin);
> +				break;
> +			}
> +		}
> +
> +		if (info->speedbins[i].fuse =3D=3D SHRT_MAX)
> +			DRM_DEV_ERROR(dev, "missing support for speed-bin: %u\n",
> +				      fuse);
> +
> +		devm_pm_opp_set_supported_hw(dev, &val, 1);
> +		return 0;
> +	}
> +
>  	cell =3D nvmem_cell_get(dev, "speed_bin");
> =20
>  	if (!IS_ERR(cell)) {
> @@ -1836,6 +1860,8 @@ static void check_speed_bin(struct device *dev)
>  	}
> =20
>  	devm_pm_opp_set_supported_hw(dev, &val, 1);
> +
> +	return 0;
>  }

[Severity: Medium]
Should check_speed_bin() propagate the return value of
devm_pm_opp_set_supported_hw() instead of returning 0 unconditionally?

devm_pm_opp_set_supported_hw() can fail (for example with -ENOMEM),
leaving opp_table->supported_hw as NULL.  adreno_get_pwrlevels() ->
devm_pm_opp_of_add_table() then fails with -ENOENT on an all-gated OPP
table, or silently builds an incomplete table if ungated OPPs exist.

Using an if/else with a single return devm_pm_opp_set_supported_hw()
propagates errors on both paths and matches a6xx_set_supported_hw().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D4
