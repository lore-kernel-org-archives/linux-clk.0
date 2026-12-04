Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394691;
	b=YrHMDDBkwAvv+qeA1ZTh8blFs6eWxkjN3Hrn+8GoKW8yR+gl9B0tQqIxppA5QWLYeu31
	 MhE1JPzxvX+LwcxDASWIhcAzRTeurtUl4ti38zLaz8vgrjTOtMqXwMb1Bvf4cSetxz6i/
	 Ku1N/wnwUSs4cDMlCWdMDqkvQF1pHH5e8ghbgtSWOEO3kZgn7VysbkGZZB1BZls8TM09v
	 hFPDKtWLyLnGpc8Ys+8KIu/IW8RMdNEr+LjgBhmQhiPUJ3GoWC0vRz9EcqqIHxnT0S63P
	 TbDnx59CGGNuHcGmF5L0fZMXmIrdLHRAGPqji4vLOTRCsv4smMgCrsEeZOWnbjosDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394691;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ier+rMfvj2ZqpeO6iToOjT4TaLcWYhjEP5jwpeeM3wc=;
	b=iWn0C+mD0f2kGkpnkSc10P7N5afR0V5esPUTEJZBx2yndh8oIBvHEqzTPIbFCKQVO+F3
	 ChnDj1oeg70r8LZLGQnkK8khNkNN8BQGx/HXPlfhlnxsMWpJxMtfhdpd8FcTKaDMG4ctK
	 yLtJmo9eZxhOW469briQeBBWNSnjK/3rKadOmqdFdNpFiEdvw1dGj6dfCAKyR9ofRsVtY
	 PyKURhZ2SUS0wQ8TUCP8u8uAosinqriRsS1//C8YjwMhcezIjUXLGOgFy0sF0gCAlHUUA
	 9y28miI3fT2Y1Ve9BGOUVDbnoObZND5qZMavc766EUnPgEYvkSeCJM1dwQhnHDnxVJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btG1ekCP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA27606A322;
	Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btG1ekCP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60A51F0093A;
	Fri,  4 Dec 2026 14:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394690;
	bh=Ier+rMfvj2ZqpeO6iToOjT4TaLcWYhjEP5jwpeeM3wc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=btG1ekCP9nlhIR2hglEOd1aly/D68JL+rtzlJA9Z6lp5MEJPLlnhBaGsanItyCDAr
	 ndgjL2WqKdchCg2hGhtCxe+i0oJ8L2hDLO76eS0zNEMwqaN9efRmEwAaq9CzfVljuY
	 8hO84YWrVvEO6eSB/3H1+URygWHv/W/kK7oZ9+IjiId80LYc4W3/q23S28yFMViQUf
	 zrSdMwPFaBNrr3aVc4QqSDdx69H0vqMPhEA9fmtuQmgkINtjGmOkSqnXC2zT1TV47t
	 TQfSWTM7FuhVk6H2LcxEOs/hgJslFYb9yoe4DQ0A0ImyRsOQuMSSU1UvWw4ZJ3RDOw
	 et3zjyn2sle2Q==
Date: Fri, 4 Dec 2026 22:11:03 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Richard GENOUD <richard.genoud@posteo.net>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 00/13] arm64: add Synaptics SL2610 SoCs and RDK boards
Message-ID: <axLJ94ma1h7MOgx4@xhacker>
References: <20261130170352.12853-1-jszhang@kernel.org>
 <7e0b5ab7-8422-4953-90de-6e70a1f05f70@posteo.net>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7e0b5ab7-8422-4953-90de-6e70a1f05f70@posteo.net>

On Wed, Dec 02, 2026 at 02:20:30PM +0000, Richard GENOUD wrote:
> Hi Jisheng,
> 
> Le 30/11/2026 à 18:03, Jisheng Zhang a écrit :
> > Add initial support for the Synaptics SL261X SoCs and corresponding
> > RDK boards.
> > 
> > The SL261X SoCs include five pin-to-pin compatible SoCs: SL2611, SL2613,
> > SL2615, SL2617, and SL2619.
> > 
> > Only reset, pinctrl, clk/pll, uart, gpio, i2c, spi, i3c are included in
> > this series. The support for Ethernet, USB, SDHCI, CAN, DMAC, XSPI will
> > be submitted after this series is merged.
> > 
> > Since this series may be split once got acks from maintainers. So a
> > consolidated MAINTAINERS update will follow once the subsystem series
> > have merged, avoiding overlapping changes to the Synaptics entry.
> > 
> > Hi Linus Walleij, Conor,
> > 
> > I didn't split the series in this version, because the same syscon node
> > exports reset, pinctl and clk, so I want to collect some acks before
> > split.
> > 
> > And query one question: the reset IDs, clk IDs header files are
> > needed by both pinctrl/reset drivers and soc dtsi/dts, so I'm not sure
> > how to split the series, any suggestion is appreciated.
> > 
> > Thanks
> > 
> > since v2:
> >   - fix a typo in "GPIO54" offset, 0x887c instead of 0x87c
> >   - adopt Philipp suggestions into reset-sl2610.c
> >   - put sl2610-syscon.c into mfd/ instead of soc/synapitcs/
> >   - dt coding style fixes
> >   - Drop bootargs
> >   - Split the binding file
> >   - move i2c timing properties to board dts
> > 
> > since v1:
> >   - rebase on latest rcN
> >   - drop some patches which have been merged
> >   - let the "gbl" node export pinctrl/reset/clk devices with
> >     MFD_CELL_NAME()
> >   - use <linux/platform_device.h> instead of <linux/mod_devicetable.h>
> >   - adopt some coding suggestions from Uwe
> >   - Use 0 and 1 to select normal and strong pull-up on 10-bit pads
> >   - collect Acked-by tag
> > 
> > 
> > Jisheng Zhang (13):
> >    arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
> >    pinctrl: berlin: use u16 instead of u8 for the offset
> >    pinctrl: berlin: enable module build support
> >    pinctrl: berlin: add optional pinconf support
> >    dt-bindings: soc: synaptics: add SL2610 system controllers
> >    soc: synaptics: add SL2610 system controller support
> >    reset: add Synaptics SL2610 reset controller support
> >    pinctrl: berlin: add Synaptics SL2610 pin controller support
> >    clk: berlin: add Synaptics clock controller helpers
> >    clk: berlin: add Synaptics SL2610 clocks and PLLs
> >    dt-bindings: arm: berlin: add Synaptics SL2610 SoCs and RDK boards
> >    arm64: dts: synaptics: add SL2610 family SoCs
> >    arm64: dts: synaptics: add SL2610 family RDK boards
> > 
> >   .../bindings/arm/marvell,berlin.yaml          |  20 +
> >   .../synaptics/syna,sl2610-avio-syscon.yaml    |  44 +
> >   .../soc/synaptics/syna,sl2610-cpu-syscon.yaml |  58 ++
> >   .../soc/synaptics/syna,sl2610-mcu-syscon.yaml |  97 +++
> >   .../soc/synaptics/syna,sl2610-soc-syscon.yaml | 104 +++
> >   arch/arm64/Kconfig.platforms                  |   4 +-
> >   arch/arm64/boot/dts/synaptics/Makefile        |   5 +
> >   arch/arm64/boot/dts/synaptics/sl2611-rdk.dts  |  16 +
> >   arch/arm64/boot/dts/synaptics/sl2611.dtsi     | 476 +++++++++++
> >   arch/arm64/boot/dts/synaptics/sl2613-rdk.dts  |  16 +
> >   arch/arm64/boot/dts/synaptics/sl2613.dtsi     |  12 +
> >   arch/arm64/boot/dts/synaptics/sl2615-rdk.dts  |  16 +
> >   arch/arm64/boot/dts/synaptics/sl2615.dtsi     |  46 ++
> >   arch/arm64/boot/dts/synaptics/sl2617-rdk.dts  |  16 +
> >   arch/arm64/boot/dts/synaptics/sl2617.dtsi     |  46 ++
> >   arch/arm64/boot/dts/synaptics/sl2619-rdk.dts  |  16 +
> >   arch/arm64/boot/dts/synaptics/sl2619.dtsi     |  44 +
> >   .../boot/dts/synaptics/sl261x-rdk-common.dtsi | 137 ++++
> 
> I don't see those files in the series.
> https://lore.kernel.org/lkml/20261130170352.12853-1-jszhang@kernel.org/
> It seems it stops at patch 10/13
> 
> Is it just me?
> 

I checked the mailist, it did stop at patch 10/13, I'm not sure what
happened, I just used git send-email. v4 is out however.

Thanks
