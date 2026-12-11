Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979489;
	b=wR4cj8na6uTEHwYSuH2qwmMRQfqm0LRJSYbKMvBg/nNTJ4O1RCNRBL861mKUDxSNQLXo
	 xsHXxAfCencj+ksHB/BS3n4RzSMSo/wIylTUiIjYPNaftRfmsIzMoTVPuzxPuH/IbQJbj
	 KSPr9/DozoFQawtGNKEoeWjqHcxUNy030UWP7aMwh6TkkgjCFBL7acVespACPJUvmpZSY
	 fK9vjKD/zFxvzDWI+A/IQmMD8MSSKx4nHY9l4skoW4Q80BnalxQBje64DM768R6yGycte
	 ZxYCYJLoo6FmX80Q5VzTo1lwN3LxTcPZFb95zzFdKFFYU1T312qS9NimZmA75ViEiYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hzrj/c4AM+i5RWbAHk9/sDnp8Fuz5OiahQncedg6Gbw=;
	b=sKVLEu51DNh4zVPCXUrVGm8X+af3IFn/W4RSbUGbBZ/SkD0uOvHd9+0k6T0F6kRyR+ta
	 27NiPgd+WdjcSm5aeVTVeAI3lLT9jc2vzBCpCEA1dTpv+au9pRtXQ9omqXVUfGF4zxICv
	 x7fSEhyR9qELrjIfBiMxUKBfXx6bpnfL7O/pJQdfcoH4o91esVW883bx4kVITWe4HYoCX
	 n+Xk32yJcISyBsWWYPyziEOKUceJeazGQBWcd2wDb7CNsjlR+kv9pa/yTRAqeaC8Lw3lY
	 BlUJmgMsx4k/vEKOQCaLosDQzG24BRCCnR5HA5b7X+59lRQohx8wj/rlH73Vn5lNH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZX23+aU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ED8606A680;
	Fri, 11 Dec 2026 08:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZX23+aU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D371F0093B;
	Fri, 11 Dec 2026 08:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979488;
	bh=Hzrj/c4AM+i5RWbAHk9/sDnp8Fuz5OiahQncedg6Gbw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hZX23+aUoyMpoLvES8ziHcnT5EMDjDfiFCOQhrgLac9gUzU7GKmeK5ydJ/cMmfXU7
	 6h7QGA0V95vt06qo3xNJLnfVJ1XDGLwzj0lNcvAURaimEqaR70VDewEXzFGC0jF71o
	 WKPTEeoCSCP4AxJYwzDCgEp9xz6lMNJCw/ZEtSx5rIhD11OAFUzbkLe/5lqPmf3JMS
	 59kuNt9KrmYgBh/taHs9a5yMWJiU/jsUp301fpUqq4oNIttbMXIuvphLKZm0mVDGdH
	 08WU8dmBBvhO32iWVCknxKrPzXAwWv9vQ5LJK+Vtn/33khCJQxQO2gEPWt8pOkfmlZ
	 BIExKuW+GTQ+Q==
Date: Fri, 11 Dec 2026 09:58:06 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Felix Fietkau <nbd@nbd.name>, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	lei.dong@airoha.com, Linqi.zhang@airoha.com,
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH v3 2/6] dt-bindings: clock: airoha: add AN7589
Message-ID: <axu7HhQqhO1WROI7@lore-desk>
References: <20261211074444.1685895-1-john@phrozen.org>
 <20261211074444.1685895-3-john@phrozen.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="dX7viQcWuEa9sgWg"
Content-Disposition: inline
In-Reply-To: <20261211074444.1685895-3-john@phrozen.org>

--dX7viQcWuEa9sgWg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Add the AN7589 SCU. Like the AN7583 it has a single register range and
> needs the chip SCU phandle, but it has no serdes PHY. So only require
> '#phy-cells' on the AN7583 and forbid it on the AN7589.
>=20
> Add the eight new clock IDs after the AN7583 MDIO clocks and a reset
> header for reset control registers 2, 1 and 3. The layout is close to
> the EN7581 one but not identical. Most notably bits 3 to 5 of register
> 2 are UART3, HSUART and HSUART2 on this SoC. Reserved bits get no ID.
>=20
> The PERST outputs in PCIC are left out for now, nothing uses them.
>=20
> Signed-off-by: John Crispin <john@phrozen.org>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
> v3: added the Reviewed-by of Rob
> v2:
> - rebased on the applied AN7583 series
> - reworked the reset header, a few names and bits changed
> - the AN7589 gets its own rule forbidding #phy-cells
>=20
>  .../bindings/clock/airoha,en7523-scu.yaml     | 22 ++++-
>  include/dt-bindings/clock/en7523-clk.h        |  9 ++
>  .../dt-bindings/reset/airoha,an7589-reset.h   | 88 +++++++++++++++++++
>  3 files changed, 117 insertions(+), 2 deletions(-)
>  create mode 100644 include/dt-bindings/reset/airoha,an7589-reset.h
>=20
> diff --git a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.ya=
ml b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
> index 0d5f89187525..7dc929f8586a 100644
> --- a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
> +++ b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
> @@ -32,6 +32,7 @@ properties:
>      items:
>        - enum:
>            - airoha,an7583-scu
> +          - airoha,an7589-scu
>            - airoha,en7523-scu
>            - airoha,en7581-scu
>            - econet,en751221-scu
> @@ -73,7 +74,9 @@ allOf:
>    - if:
>        properties:
>          compatible:
> -          const: airoha,an7583-scu
> +          enum:
> +            - airoha,an7583-scu
> +            - airoha,an7589-scu
> =20
>      then:
>        properties:
> @@ -83,12 +86,27 @@ allOf:
>        required:
>          - airoha,chip-scu
>          - '#reset-cells'
> -        - '#phy-cells'
> =20
>      else:
>        properties:
>          airoha,chip-scu: false
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          const: airoha,an7583-scu
> +    then:
> +      required:
> +        - '#phy-cells'
> +
> +  - if:
> +      properties:
> +        compatible:
> +          const: airoha,an7589-scu
> +    then:
> +      properties:
> +        '#phy-cells': false
> +
>    - if:
>        properties:
>          compatible:
> diff --git a/include/dt-bindings/clock/en7523-clk.h b/include/dt-bindings=
/clock/en7523-clk.h
> index 0fbbcb7b1b25..136cbbea1f81 100644
> --- a/include/dt-bindings/clock/en7523-clk.h
> +++ b/include/dt-bindings/clock/en7523-clk.h
> @@ -17,4 +17,13 @@
>  #define AN7583_CLK_MDIO0	9
>  #define AN7583_CLK_MDIO1	10
> =20
> +#define AN7589_CLK_EFUSE	11
> +#define AN7589_CLK_TINY_NPU	12
> +#define AN7589_CLK_ECC		13
> +#define AN7589_CLK_PM_UPS	14
> +#define AN7589_CLK_DQ_UPS	15
> +#define AN7589_CLK_TM_UPS	16
> +#define AN7589_CLK_ACP		17
> +#define AN7589_CLK_MDIO2	18
> +
>  #endif /* _DT_BINDINGS_CLOCK_AIROHA_EN7523_H_ */
> diff --git a/include/dt-bindings/reset/airoha,an7589-reset.h b/include/dt=
-bindings/reset/airoha,an7589-reset.h
> new file mode 100644
> index 000000000000..2eafff5aa452
> --- /dev/null
> +++ b/include/dt-bindings/reset/airoha,an7589-reset.h
> @@ -0,0 +1,88 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Author: John Crispin <john@phrozen.org>
> + */
> +
> +#ifndef __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7589_H_
> +#define __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7589_H_
> +
> +/* RST_CTRL2 */
> +#define AN7589_XPON_PHY_RST		 0
> +#define AN7589_GPON_OLT_RST		 1
> +#define AN7589_CPU_TIMER2_RST		 2
> +#define AN7589_UART3_RST		 3
> +#define AN7589_HSUART_RST		 4
> +#define AN7589_HSUART2_RST		 5
> +#define AN7589_I2C2_RST			 6
> +#define AN7589_XSI_MAC_RST		 7
> +#define AN7589_XSI_PHY_RST		 8
> +#define AN7589_NPU_RST			 9
> +#define AN7589_I2S_RST			10
> +#define AN7589_TRNG_MSTART_RST		11
> +#define AN7589_USB1_QP_RST		12
> +#define AN7589_USB0_QP_RST		13
> +#define AN7589_HSDMA_RST		14
> +#define AN7589_EMMC_RST			15
> +#define AN7589_SOE_RST			16
> +#define AN7589_PCIE2_RST		17
> +#define AN7589_USB_HOST_P1_RST		18
> +#define AN7589_MDIO0_RST		19
> +#define AN7589_MDIO1_RST		20
> +/* RST_CTRL1 */
> +#define AN7589_PCM1_ZSI_ISI_RST		21
> +#define AN7589_FE_PDMA_RST		22
> +#define AN7589_FE_QDMA_RST		23
> +#define AN7589_PCM_SPIWP_RST		24
> +#define AN7589_EIP_RST			25
> +#define AN7589_TIMER_RST		26
> +#define AN7589_PCM1_RST			27
> +#define AN7589_UART_RST			28
> +#define AN7589_GPIO_RST			29
> +#define AN7589_GDMA_RST			30
> +#define AN7589_I2C_MASTER_RST		31
> +#define AN7589_PCM2_ZSI_ISI_RST		32
> +#define AN7589_SFC_RST			33
> +#define AN7589_UART2_RST		34
> +#define AN7589_GDMP_RST			35
> +#define AN7589_FE_RST			36
> +#define AN7589_USB_HOST_P0_RST		37
> +#define AN7589_GSW_RST			38
> +#define AN7589_SFC2_PCM_RST		39
> +#define AN7589_PCIE0_RST		40
> +#define AN7589_PCIE1_RST		41
> +#define AN7589_CPU_TIMER_RST		42
> +#define AN7589_PCIE_HB_RST		43
> +#define AN7589_XPON_MAC_RST		44
> +/* RST_CTRL3 */
> +#define AN7589_I2C3_RST			45
> +#define AN7589_I2C4_RST			46
> +#define AN7589_I2C5_RST			47
> +#define AN7589_OPTL_SYS_RST		48
> +#define AN7589_MCPP_DISPATCH1_RST	49
> +#define AN7589_MCPP_DISPATCH2_RST	50
> +#define AN7589_MCPP_DISPATCH3_RST	51
> +#define AN7589_MCPP_REORDER1_RST	52
> +#define AN7589_MCPP_REORDER2_RST	53
> +#define AN7589_MCPP_REFILLER_RST	54
> +#define AN7589_NPU_NIQ_RST		55
> +#define AN7589_NPU_NEQ_RST		56
> +#define AN7589_MDIO2_RST		57
> +#define AN7589_XPON_BM_RST		58
> +#define AN7589_ETH0_10G_MAC_PM_RST	59
> +#define AN7589_ETH0_10G_MAC_TOD_RST	60
> +#define AN7589_ETH0_10G_MAC_RST		61
> +#define AN7589_ETH0_10G_PHY_RST		62
> +#define AN7589_ETH0_10G_PHY_RG_RST	63
> +#define AN7589_ETH1_10G_MAC_PM_RST	64
> +#define AN7589_ETH1_10G_MAC_TOD_RST	65
> +#define AN7589_ETH1_10G_MAC_RST		66
> +#define AN7589_ETH1_10G_PHY_RST		67
> +#define AN7589_ETH1_10G_PHY_RG_RST	68
> +#define AN7589_AI_NPU_RST		69
> +#define AN7589_TIMER2_RST		70
> +#define AN7589_SPIM0_RST		71
> +#define AN7589_SPIM1_RST		72
> +#define AN7589_SPIM2_RST		73
> +#define AN7589_SPIM3_RST		74
> +
> +#endif /* __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7589_H_ */
> --=20
> 2.34.1
>=20

--dX7viQcWuEa9sgWg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu7HgAKCRA6cBh0uS2t
rEMPAQCKoJgrMUS57+7Iogm3ynrGSVY7+GHsn3eRGIz9iWVOqwEAohXkl1gSSvVy
g1juuvq4VAXDFr1FaCusnzy1Wmp5lgg=
=mCqq
-----END PGP SIGNATURE-----

--dX7viQcWuEa9sgWg--
