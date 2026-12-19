Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691778;
	b=RxFPrZBy208weRuiiIQg6qFmHB/YYhdYz9XdrO06TxF3Z/jatB431ZNrtZgdDzFlcXWt
	 xws5hHsAZJvbTj8AOKNCMldbaJG+cbZ0qv7Jy3OEKE2+XJ5BmzhL+HGn9rY5vMc7OuNKu
	 q6PHe6HebMIQW793fLiVTLt/jkYpLgaCCCUbHLUmKg23mqY2ZZ4j7J147MCQ2o40cFyzB
	 qJO/DlVIHALwXu7RWo1jukFyQG7jXiYQWezzlAyhleq4pfiC9xUjoYmvPQxD9DVfKDAMk
	 IgIBpBG8rIhQT2CY8TPn1Kq3TbRyqTeSMiyF4ZaIGxVxxB3f4XDVLAaizw79x0sa4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DP7EjBf2MnxATXv2HgslYGGgvVheZMQ8paWQqRw46wk=;
	b=so0N488ntSGjTefd11ZVZ6lQvy1XX7T1dlGT9DVHPtmENOd+CFPxwTitd3i1qkg1J4F2
	 AQO7mJXcVSZ8XpYeHFsM3+AnKy94ZhA8fKQCxg04sDAVrJNzU4csmIQadqOpXG/JdZgxi
	 4rK6s00m8m7SX3sVmUNgvXBrulVystyO0tx3W6hvM4LQ38emgjeDcJ+ksKYAoYcEgYu3G
	 b9SjqyejNSh4IW5PnKkt8rELAgVYS63Ilz37JRsvP+xgWmDcRvjzKKqkem2uZScA3we7p
	 rCNkG+ziM+Q733ryk4BStOnIQle/Q38jiVk2sHSnhHRSr4h9UdaSutKBmIChTrFO7/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+IIUoZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BD0606A32F;
	Sat, 19 Dec 2026 14:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+IIUoZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18C91F000D9;
	Sat, 19 Dec 2026 14:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691778;
	bh=DP7EjBf2MnxATXv2HgslYGGgvVheZMQ8paWQqRw46wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O+IIUoZZv0rJcyfnIH9nm1CGBvYBZMgFDOTmXUjWAeDGfenXZ20eUIsaDf06t/GZE
	 NrvVPW0uKCln7e+3i/ljgr3zbpkyIgSFgheAJxtA6BfWslfgjInHAnlJAl5Zk8DMsf
	 cpVsMuQe+E1+A3DC1IrJw0V+BZ+eWyiluM+aymsvDHw94kOeONP4/A/YX1WmtIELmk
	 M0475TXReo2NM/07gvcRY+v7Q0s/5P6qvxb0c3AbNgWtzcMM9kt5pQ7Pv0ghQXSwzv
	 MbkQwh5U5qms92sqVYLxFXERGQfkLCEWL0oVXRN3FHk4OuHEThwS6nqd+9t6GXBuub
	 lL72TTB6mT3og==
Message-ID: <sashiko-outbox-279543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/4] mfd: simple-mfd-i2c: Add TI CDCE6214 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sen Wang" <sen@ti.com>
Cc: mfd@lists.linux.dev, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219144030.1613133-3-sen@ti.com>
References: <20261219144030.1613133-1-sen@ti.com>
 <20261219144030.1613133-3-sen@ti.com>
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
Date: Sat, 19 Dec 2026 14:49:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mfd: cdce6214: unprefixed R0..R81 macros pollute global header
  namespace
- [Low] mfd: cdce6214: R0 bitfield macros misspelled as RO_ and
  truncated suffixes
--

commit 0eb0b5e0eb192c8730bbfbc2cf6bac11526b4334
Author: Sen Wang <sen@ti.com>

mfd: simple-mfd-i2c: Add TI CDCE6214 support

This commit adds TI CDCE6214 support to the simple-mfd-i2c driver,
registering its clock and pinctrl child devices, and adds a shared
register definition header under include/linux/mfd/cdce6214.h.

> diff --git a/include/linux/mfd/cdce6214.h b/include/linux/mfd/cdce6214.h
> new file mode 100644
> index 0000000000000..712a5bd6ff17e
> --- /dev/null
> +++ b/include/linux/mfd/cdce6214.h

[ ... ]

> +#define R0	0

[Severity: Low]
Should these R0..R81 register and bitfield macros be prefixed with
CDCE6214_?  Exporting bare names like R0..R81 from a global header under
include/linux/mfd/ pollutes the preprocessor namespace and risks colliding
with macros in other headers (such as R8..R15 in ptrace-abi.h).

> +#define RO_I2C_A0			BIT(15)
> +#define RO_PDN_INPUT_SEL		BIT(14)
> +#define RO_GPIO4_DIR_SEL		BIT(13)
> +#define RO_GPIO1_DIR_SEL		BIT(12)
> +#define RO_ZDM_CLOCKSEL			BIT(10)
> +#define RO_ZDM_EN			BIT(8)
> +#define RO_SYNC				BIT(5)
> +#define RO_RECAL			BIT(4)
> +#define RO_RESETN_SOFT			BIT(3)
> +#define RO_SWRST			BIT(2)
> +#define RO_POWERDOWN			BIT(1)
> +#define RO_MODE				BIT(0)

[Severity: Low]
The bitfield macros for register R0 use the letter O (RO_*) instead of
the digit 0 (R0_*), unlike R0 and R1_*..R81_*.

Later in the same header, a few channel bitfield suffixes are also
truncated compared to their siblings: R66_CH2_LVDS_CMTRIM_IN and
R76_CH4_LVDS_CMTRIM_IN drop the trailing C from _INC, and
R71_CH3_DIFFBUF_IBIAS_TR drops IM from _TRIM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219144030.1613=
133-1-sen@ti.com?part=3D2
