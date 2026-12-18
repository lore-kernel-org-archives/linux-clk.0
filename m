Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637049;
	b=mavR5paUYCjsvx+4xeAGJQOj+gt2cZ4HHyik02IjcIItCPSkCsbtrlzKpE2SF0HiugFi
	 1cQKBqHFKMoi9fc5r3Z+Th7MPg9uGM73xB2IGsV0Owt4nFAe8RCyYr3VZHaNkH0dh8Hx/
	 3BrzYDAo3kp7on7Y/t/QJIPG22hCizstiWCUhn7Cs2jtPVmS8L+rWxCv904Kxg+h7ncwc
	 xKbvs50ixbWS7Xp/vUSsZnr4xYVxDtjjLRVH+6lizh+WyTyKrK2VAx312ftR4WVvbnGFk
	 BUF2zq0lB78ByBqERqg1agf06kq5HfoGQamIYXu0Km7yaMJfQSijdMf07ITXgqAWR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XJOWUijRPzDpi5ZZf/qVWhxHx8ukcYiqo1ELJ32ryWk=;
	b=hg9MO/v0QOOmGVburJO1VfOblph0u0xxAlJA+zGv3CaYJDBCIyFmQjB/0pvTp+YlfAC+
	 zqWlCCLREB5wqinMZS1AFw3GN8Pt7l+mw606TCZs+j1NDvHrtszNnLb0xE7oX9kAztdW+
	 XrXXYexY1Br+0uL2uGh7Fuc7EwC6gjSmP3u7TacTiQwYyHT1Pbic4LdutbW6zmHX24W4Q
	 gDogTzlOF/S2cgWQiVYoDrIL6ltQBPPY4lMJ45uuPj4Ebkv1S1a+yeewoncma5/W5HlOD
	 inkSkbHMZEMW+c2+pm8pMsrxAUchyi7lyHPmYdia8BS1rcFiW5nxt7pY1Q9B8csrLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOHePI4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F95606A32D;
	Fri, 18 Dec 2026 23:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOHePI4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E388C1F000D9;
	Fri, 18 Dec 2026 23:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637049;
	bh=XJOWUijRPzDpi5ZZf/qVWhxHx8ukcYiqo1ELJ32ryWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mOHePI4EMsnu2BNE2Nw8/xx5CFZbMM0lS/h9KmgEOXNU7LMMJjtk23XKT1dNiQkDe
	 NnudtggvbAgTQ/vOpKEvPK31tQ1apwvhPtsaNT/Gq1NJtEuiAFjho2+09/ohaKaERt
	 i/Gw4IAuUjW50rufQn7wJ2DixYvcpc7BB/cY8xAVmlbQB3mREeICFKVgp2V9S8+Q8Z
	 p5Nmm7HtI58Yf6McNhbVJGP/yJ9c2JGT6AJlbpOmit0hYgMMGHBFM0Zg6f1cpgMXaU
	 PXJy7Pj/5u8I2tGfTdMEUD2XFh1DBrCYRyyYxoErUlw0N/0D4DT/uJzlc648CR2t9R
	 fvtR0BDg19Z6w==
Message-ID: <sashiko-outbox-278815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 62/70] arm64: dts: qcom: msm8996pro: scale the CPU
 rail through the CPR3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-62-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-62-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:37:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: duplicate qfprom unit-addresses @1ec and @215
--

commit d502e14bfcabfdb6e25b779051864dca5a22134c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8996pro: scale the CPU rail through the CPR3

This commit enables CPU CPR3 scaling on MSM8996Pro by wiring up the CPU
and CBF OPP tables, enabling the cluster LDOs, and adding the Pro CPR3
voltage offset fuses under qfprom.

> diff --git a/arch/arm64/boot/dts/qcom/msm8996pro.dtsi b/arch/arm64/boot/d=
ts/qcom/msm8996pro.dtsi
> index fd3af250c4de0..383111235341e 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996pro.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996pro.dtsi

[ ... ]

> @@ -408,15 +719,57 @@ &kryocc {
> +&qfprom {

[ ... ]

> +	cpr_hmss_voffset4_1: hmss-voltage-offset4-1@1ec {
> +		reg =3D <0x1ec 0x1>;
> +		bits =3D <0 3>;
> +	};
> +
> +	cpr_hmss_voffset3_0: hmss-voltage-offset3-0@1ec {
> +		reg =3D <0x1ec 0x1>;
> +		bits =3D <3 2>;
> +	};

[ ... ]

> +	cpr_hmss_voffset2_2: hmss-voltage-offset2-2@215 {
> +		reg =3D <0x215 0x1>;
> +		bits =3D <5 1>;
> +	};

[Severity: Low]
Should these qfprom cells include their bit offsets in the unit-address
(@1ec,0, @1ec,3, and @215,5) to avoid duplicate unit-addresses?

hmss-voltage-offset4-1@1ec and hmss-voltage-offset3-0@1ec share @1ec,
and hmss-voltage-offset2-2@215 collides with gfx-offset-voltage2@215
and hmss-ivolt5-pwrcl@215 inherited from msm8996.dtsi.  This triggers
dtc unique_unit_address_if_enabled warnings on make W=3D1 dtbs builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D62
