Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425049;
	b=idNFWRMmgw9kYFNtetO2OPktTcedf6vrfhROTXoNjBlqsl/s8imcpym1Qqgo/IF/XGsa
	 ghMDxoKz96dOg2gxdwBPbR4awCnbnKHL1xL9h0buCZckS4DwqBxbY/DEIBxM5Ww4QY2J/
	 BxcM9L4csTRHO6nkmkL0P/vvYVfiByXZT/+9NxKcLFVD7H3SZx34jBpgL/jrdqlpDmouM
	 7m2QsChJbpIce4D+4wGZS2JNFC3LHltKCTUdCmebiqI+KKWAyZAyQxZugyHpMSPWw01cV
	 N5icBAuIO8tjkNzmJA7rPQkBjHumuiG3e5MtcQpj77yNC24lVlRClsMyLijEcj1vqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425049;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=3wLWEk+GHp3WnrSTouUX5paSKyico4gm4FUrVsSroCY=;
	b=KWThfADzscd/mY4eRZyaNAonbF/29FODB9D9BDr0awJYXjmutZ6NPbTwUgu50TO9s4Ze
	 RKM01XGyGYb4uz/Wq5YtaeHwsrrbLbFsNRxjw4CTc4igfmrlkSBl1suedW0YZSuHXsfsD
	 Ae6v6WB+4tcHN6btoqcCP+ckgvEHZBx5Ii8rvUrmGjRLAlH+gi4E4Ul4Y6Xi7uirGe471
	 xWAJ3O6H2RJp1TfCuOri/yuvP2JZQMNHD3d/MGQcUeptgpUXYWzK0P4OIhZ4tL7LOtCM7
	 twdKeG38Uol7e76EeRZoZrhLRql4Yfhn5jdBUc6Ie+jn0jvLI5ojrpe8F+aYTlCEEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 974E5606A31F;
	Mon, 28 Dec 2026 02:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from yuno-loong.localnet (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id C6664818;
	Mon, 28 Dec 2026 08:00:39 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
To: Dra <oss@bydra.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] clk: qcom: Add the Netrani global clock controller
Date: Mon, 28 Dec 2026 10:29:19 +0800
Message-ID: <nIN88tTMT3mQnH8xcy5GBg@krgm.moe>
In-Reply-To: <20261224223121.97870-1-oss@bydra.dev>
References:
 <20261125-netrani-clock-v3-v3-2-9b19d320f422@krgm.moe>
 <20261224223121.97870-1-oss@bydra.dev>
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

On 2026=E5=B9=B412=E6=9C=8825=E6=97=A5=E6=98=9F=E6=9C=9F=E4=BA=94 =E4=B8=AD=
=E5=9B=BD=E6=A0=87=E5=87=86=E6=97=B6=E9=97=B4 06:31:21=EF=BC=8CDra wrote=EF=
=BC=9A
> On 25 Nov 2026, SignKirigami wrote:
> > +static const struct freq_tbl ftbl_gcc_ufs_phy_ice_core_clk_src[] =3D {
> > +	F(100000000, P_GCC_GPLL0_OUT_MAIN, 6, 0, 0),
> > +	F(200000000, P_GCC_GPLL0_OUT_MAIN, 3, 0, 0),
> > +	F(403000000, P_GCC_GPLL4_OUT_MAIN, 2, 0, 0),
> > +	{ }
> > +};
>=20
> Is the 403 MHz UFS ICE rate specific to SM7435?
>=20
> I'm investigating mainline support for the Motorola Moto G57 (SM6435).
> Motorola's related parrot driver lists 75, 150 and 300 MHz for the
> clock at the same register offset (0x87074) [1]. Its device tree
> specifies 300 MHz as the maximum for core_clk_ice [2].
>=20
> With the ceiling lookup, a 300 MHz request would select the 403 MHz
> entry in this patch. Do you know whether the two SoCs need different
> rate tables here?
>=20
> I compared the sources with AI assistance and haven't tested this
> driver on hardware.
>=20
> Thanks,
> Dra
>=20
> [1] https://github.com/MotorolaMobilityLLC/kernel-msm/blob/b51ed36a9427c9=
8d59eec120854b9c68611fdefe/drivers/clk/qcom/gcc-parrot.c#L1076-L1103
> [2] https://github.com/MotorolaMobilityLLC/kernel-devicetree/blob/64a11ce=
2c479de36e0fb0a4bc036cfd2780cd182/qcom/parrot.dtsi#L1918-L1947
>=20

You are right, there are some places to be different from downstream
kernel and may from SM4450. Next time I will check whole code and fix
them. Thanks for reminding me.

Regards
SignKirigami


