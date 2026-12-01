Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145107;
	b=oJp/Nv3M8jXzfVdQoTjbD9Ad/hXZjAEOGHXCe/S2fvYkc81ZvknEVM5bZ+4PTuXQTa/6
	 OcAM8YTXenPFnMzcMe6usBjA9uHWJndGB+e8UjaOkO38UQCjGxlZ7RSgdV35cY5zahJsm
	 q/+LHX65Rm0Ptq9kJPn7rayEnTraowtxa05NwlY7Tx5zwhAxtOBvvagCCXZ0tf19AP5g0
	 aA7ZdCLC6NvsHg/m7Ce4nijuXRvQO2k5LfCBnd/pvxisSRN0J/qCE4U4c1/hgzeOalbxU
	 pqh4Huv9zfe8qUWdkFFvCmAfq3ATV/8FkIrEepBq/QivZuIvDOrQG4UtpXTGnT74Ugg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145107;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=CihyyLgNqZtt2BK9T7Ni86A451KKb7PMTcSf1K2dVwM=;
	b=w/B5Juxy695N9Tblsgfhqp3R7aee7vHkPoEADv0JxBs0G6q6k2jgdYX/qZ3Wy3AKfKtp
	 vcXKatBSSnkWBbH/9Xt6u/InYFZoU1EVxII0GK73DvCkvaHwgvbqrUdfb8JUK396TrO4m
	 oYTaEgvHKccExGNPUoGKSCCkjkHInkgiXIthiCPey59RHXVCbCRZN8SLhi1ala7+1GNcV
	 cJ91k2rbMU/ohRfm/hbcerYmADq+wQHMKYIbJLcO9vzqtVG0FWGqqEtXet7J+KwVSF6v/
	 8prUt0s4ILoShJwoRnLui0xYbzRNCENEBM9UJah9EltG9sT71XQDMrwNVPQRKeXOsWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="QC4/nw86";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3365606A31A;
	Tue,  1 Dec 2026 17:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3365606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QC4/nw86
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4CD7A201911;
	Tue, 01 Dec 2026 18:11:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796145099;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CihyyLgNqZtt2BK9T7Ni86A451KKb7PMTcSf1K2dVwM=;
	b=QC4/nw86RkJgawukL0aHV2Oh5fYACIh+zWo+Vk/if9MJy0F3r0TcXrDAHCMayABvKsv25E
	Qf/bYzlz+N89bSiXTgBpuffHAvOWS/I67c8jsHFBXwawKPZMdV9TI088pvs/eoFcgp5Uk6
	hlc29iYApHEAm8I48dRJvR54iOWa9D6dJcvVxpB1/p3CBrKwoiHCdT1ZSKJeMH7CFpok7/
	7AO9R7ute8heWnXD/UP2vpQB2unxBS8MggemrcR5qgkCaeRitNniXD4yULVNkp/O3M4qap
	5b8Q5ndlUnwlWh6wJPBp6lSsAXsjUWKA0xUgldzTwDQamayFZ8wCzJhwogqEGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796145099;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CihyyLgNqZtt2BK9T7Ni86A451KKb7PMTcSf1K2dVwM=;
	b=OOSru2ioXZlAMu4en6jjqzN/OR39aJV3WU9IIRuuTPb7OChksm1Vlx9Vvv74YDhoLhCPhN
	3Lqi2bPpX/9LwBfjRP3iOS3dF+eVK8LRzhgAowz/5Mvp/tITpwITkJgRO1bQNLGRDV3ojp
	WmojzsGOAqZrzal53Si/hLSWdsYeu+CLPEFoXxxbhaq4w4LNlGx8gn1CaB6CyNnIcu+ODj
	InK8VmnGMhqmgyzHCjtkJdoqgevQ3/RnAI33V3Pka+KIIiU1YSOe/tZeiMjcFFvsQWeiQy
	jzhafMAy3QTs0oCQf8OZr5bF6SDAtCKd4H58W20Q3NWL1KIymBNUx1KKjJl0FA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796145099; a=rsa-sha256;
	cv=none;
	b=VN+yo7SKOCwKRzdSu6p8zU/Kqs5s4wBqhBK9WOkwxdsr3qPDnp039u5gdkaQzXfPwhtxDk
	pxIKIJXKv/M1I5ZUGjz7rbu02UMSSzlY+SvpxSJ5b8JrvaqlHH4kZ5xVHtzX4nga6qXdLp
	NHkX87GXB33xswgGUUplgGj7Mx2ug0qqza5tP95bxmIcXqq4NUYnyHB3ExRfOkuQegVxir
	fpst68ZujI9Cw1Ispy2UAzeSRlYrJRWG4nGdMhA4YUkoZ91kCwXrNAME60kSVU69ZGLpvZ
	AH/T3iSmFRazx4ngirZMgsg0Az53cvZfTED4cFnf566jHkjF7cDfqI0p4kAdqA==
Message-ID: <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Alex Elder <elder@riscstar.com>, sboyd@kernel.org,
 bmasney+clk@redhat.com, 	jbrunet+clk@baylibre.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, 	andersson@kernel.org,
 konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de, 
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
	alexandre.torgue@foss.st.com, marex@nabladev.com, 
	changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 18:11:39 +0100
In-Reply-To: <20261201160810.2422466-4-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
	 <20261201160810.2422466-4-elder@riscstar.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
> Define a new auxiliary device driver that manages resets implemented
> by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
> device, which will bind to this driver.
>=20
> The reset controller uses two registers to control a set of 13 resets
> that can be asserted or deasserted.  Only a subset of the resets can
> currently be managed.  The I2C and PCIE resets treated as CRITICAL,
> meaning their state should never change (and any attempt to do so
> results in a warning).
>=20
> The MMIO region containing the two control registers is mapped by
> the clock controller driver, and passed via the auxiliary device's
> platform data.
>=20
> The reset driver should normally be present whenever the TC9564 clock
> driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
> the reset driver's config option, RESET_TC9564.
>=20
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v4: - This is a new patch containing a new auxiliary driver for the
>       reset device.  This code was previously included in the clock
>       driver.
>     - Checking for attempts to update "critical" resets is no longer
>       done at assert/deassert time.  Instead, the reset controller
>       defines a new fwnode_xlate callback to check it at "get" time.
>     - The spinlock used to wrap read/modify/write updates to the
>       reset control registers is now handled by guard().
>=20
>  MAINTAINERS                  |   1 +
>  drivers/clk/Kconfig          |   1 +
>  drivers/reset/Kconfig        |   7 ++
>  drivers/reset/Makefile       |   1 +
>  drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
>  5 files changed, 200 insertions(+)
>  create mode 100644 drivers/reset/reset-tc9564.c
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index aa52ede9a1aa3..8fe319f72eace 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcom=
m.com>
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
>  S:	Maintained
> +F:	drivers/reset/reset-tc9564.c
>  F:	include/dt-bindings/reset/toshiba,tc9564.h
> =20
>  TOSHIBA WMI HOTKEYS DRIVER
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index a3d89c55f17a5..c78c5a817adec 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
> =20
>  config COMMON_CLK_TC9564
>  	tristate "Toshiba TC9564 clock support"
> +	imply RESET_TC9564

I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.

Otherwise,
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
