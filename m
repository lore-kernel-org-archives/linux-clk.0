Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669233;
	b=k3mKhcz0nu71G0aDEjY5CfUdfpyMvNYgffS9PZcdjb0rm0HZyM+pUj2JNKUR2+oGhYQq
	 Vp6GAhfsIrpK4+UF4N52MDCc04ZjiH/Y1Sd5ud8tU0h8SnhQGvNMaFaOzgV9wM8sHAWuc
	 a7tSU7T5VIzElGPddsh2xl6TGisy0+JcdK/qcW++K2a1aBB2m72B/6P/l/NK+JrdQo9Q0
	 NA+4p6qmzLwxNHktfEDn3h8+Cpigjg9F3OI5noMnjN7gUKAZT59UmZU4Kni1tbBz/vRbZ
	 Gj+SZ4lsvKswdT0jUnU/DsGb2Src0AcDHEPMN7Qe3lKBy2Td0h/26eE1iayIgy5RxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669233;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	b=PCrtd5E6uCQtfO0PcLgLdOa0z/vUC6+I//uJQDSyiAfaIqprtmYxfdr6CHWzQTwKiBLQ
	 cfoyO3OUw30uwam7qjxREHQzUMgDx2SJqZpg3iv7IVOC0Xt4v4zRDl9Qr5DihdbwKGwdn
	 FeMv4KO0yXM6qoIm4Gv6k5G9+47o6dNudkxKydJM89/MmjrZ8n74nkSivm/EqdTUJB2dD
	 wC8bEMIKHnZRyBzr5f+XfNcQK+z8HAD/tulNEjaklyuY8Dfp2y2p7Gr9SXJKzToOU3BwH
	 qN9phB5eBt1qeai/Dsf2xW7R+ZCbLpw7nEZL01NoarFVrLsOtakjEpTtaKvSVbt/M5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF24+KkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436C1606A334
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF24+KkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F8E1F00A13
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669233;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eF24+KkXY+mlab/uJcpvlZnBnlZaucbNFBt6DyCfsmJEenaSEC24n5uuLNgXwV6YZ
	 sodQDYXGS0cJ5TGm3Xo1/NmXI0x9TYPwwBew8UgIVY8VJZ6EDbQjSiSJXDUZwHqmDQ
	 e8oQEG2M4M28YZ3cZVqRtyKlEQfQ2i5C7bWn7+PUxgCwbdAC4ts1m5BOlGOf88iTOZ
	 W2ahsrfSz2t5FfnhowGpNVAIv8ewBqBbjkpd4cK21IizrCKx1AdvcuXdNTQJFOq5Jv
	 mHfgcBSBH7pvqWrnDEGMR5049jH3mBg0FntGWeH7Y7VmYs/4FC9bs7bb5TSWynaIIW
	 56+2J4R5w86MQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso741616e87.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:47:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHudLK+7K6wwGFj9I2241zmpvu8KMGCtGdoilkITYTynkUrfOmDai+0g4aR8mLUVRrkSGNGZkbWSNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE99pw6WDiDpK9MX//88ERPttCuFdBt8awc8G2Av7Vo8MURwrL6
	Kw/cX9Zi6145khmGJK+j32M4TE3oiGgjpJPuK4GAakqp2JCyl1CdOz7d3WVPz47eDQibtTFBpSF
	KJ4sDpXRDEeEFmD1NY4kz/IwaUgR/0k4=
X-Received: by 2002:a05:6512:15a7:b0:5c1:ace3:1313 with SMTP id
 2adb3069b0e04-5c386178643mr3023903e87.29.1796669230819; Mon, 07 Dec 2026
 10:47:10 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local> <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
In-Reply-To: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 19:46:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
X-Gm-Features: Aa3M54o4LMx7ZrJuf-ZsiKW5PvZHGJDSprci4vb_mOzfdRkc1TnXZ-Qwzfvw7Jc
Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock registration
To: johannes.goede@oss.qualcomm.com, Konrad Dybcio <konradybcio@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Taichi Sugaya <sugaya.taichi@socionext.com>, 
	Takao Orito <orito.takao@socionext.com>, =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
	Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Martin Tuma <martin.tuma@digiteqautomotive.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-media@vger.kernel.org, mfd@lists.linux.dev, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:44=E2=80=AFPM <johannes.goede@oss.qualcomm.com> wr=
ote:
>
> Hi,
>
> On 7-Dec-26 17:48, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
> >>
> >> Clock registration functions allow the clocks to be associated with
> >> their provider, e.g. to track their runtime PM state. Pass the nearby
> >> struct device ptr to enable that.
> >
> > ...
> >
> >> static int register_device_clock(struct acpi_device *adev,
> >
> >>      prv_base =3D pdata->mmio_base + dev_desc->prv_offset;
> >>
> >>      if (pdata->fixed_clk_rate) {
> >> -            clk =3D clk_register_fixed_rate(NULL, devname, parent, 0,
> >> +            clk =3D clk_register_fixed_rate(&adev->dev, devname, pare=
nt, 0,
> >>                                            pdata->fixed_clk_rate);
> >>              goto out;
> >
> > I'm not sure about this. I think for pure ACPI device we must have a pl=
atform
> > device as physical representation. ACPI device per se nowadays has to b=
e
> > considered only as a virtual companion. Rafael will correct me, if I'm =
wrong.
>
> I believe you are correct. acpi_device-s really are firmware nodes which =
are
> also a device for mostly historical reasons, but acpi_device-s should not
> be used as parent-devices since they are really firmware nodes only.

Right, thanks!
