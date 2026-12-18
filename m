Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637299;
	b=c2MC8L+Ny94sfn1odUtNE/f2nJfCDsJ+GaZTkR/VbOkr9ZmE5nYMoXV9jZcxalzF1E/6
	 yASKuxEMgxzwS683hZ85b2eXAYLi23ri8A85kPon+h9rpdELw3tyqwM3yCYBLb/h3vqYb
	 45jVvDcf6GjUrwmHVuSIDyCMo2JUSc1ilHUoGm/VrcoRTTDb+5NahHkvY2Mp+G/yD84SF
	 a1JVeVE8JgTZVMhjNnW5C0YJyVIvD33sz2F6uS2GQH0EYRRnb14PqTqyN6rr2KVtPyO2W
	 ua0Wf6Luy8HXa459a0zrnFpQoQnRMRMypOWZX96/o1wudHT4AEkOnbWk+uEmimyOgFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AE0pi3c1xYBm5/frNKcGuVUTxtqmUKQWzsc1tKumA4Y=;
	b=4zGneRHkginJHXxVs+P17J67jYAUribykH2MPZlHPbipY7uwaeyV88aBw/QVkQ0W8Xci
	 Sbm+mb8gKncHKeUGigf5dEt4EDL2N32YulHmlOO3o7FPTMDgwpDpsMBqassehO9NUnR+1
	 85HDlD5ER0C2MBQLkVehwomfLe72bMKuZfMFS+RSygsc/e+eq403crzyb2ZBpMJm/aFJz
	 UFXccA/WoR1Pi6n8Dx10prPWsb03fsH2WImhT4HcStRKpGGMZF9rTuN0iVlIRLXy9S/X5
	 FHxvaN7aI7P4vshGD+9NMIiZtt3KC7L9JSzdfnDaflp15CY/V8BQe51RH59IyAr7Ucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NNOY/0bw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDE8606A32D;
	Fri, 18 Dec 2026 23:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNOY/0bw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467341F000D9;
	Fri, 18 Dec 2026 23:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637298;
	bh=AE0pi3c1xYBm5/frNKcGuVUTxtqmUKQWzsc1tKumA4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NNOY/0bwSI6wiz2d2ifFEc6gdEOGQBJUl81foiCjndLEfM577/MLED3NSyXGfaEXp
	 s/Db/o7GzczN3ZZOl/GzLMN6n5hzwX38LvJBR12+aTOUiUa9cRczpxWjZdNzU/Dkga
	 +9BJmRdHyKg+nBnrEJVEjGmTrh3hf9FZbNyaS8K1dLOXSXxE3R9IC8Uu5KDUBHJ050
	 ZrewY/dk/fIritPJdbvAKAyO35epSCg91wthA7wECsiDKJb0tV5fK1SfRXCACGK1/i
	 fcLfq36VuYs5bvZnVf8E50w0YxutwOK/xEOyrObNsTFxtu5mLN1V/B+VxVetlgE9Eb
	 cJza219TTDqMQ==
Message-ID: <sashiko-outbox-278821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 70/70] arm64: dts: qcom: sdm630: scale the GPU rail
 through the GFX CPR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:41:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sdm630: duplicate unit-addresses in QFPROM
  cells
--

commit 9f1257056a907de360b05ffefff978cb06ef8379
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sdm630: scale the GPU rail through the GFX CPR

This commit adds the GFX CPR4 controller, its QFPROM fuses, and the
accelerator TCSR to SDM630, and wires the SDM630 and SDM660 GPU OPPs to
scale through the CPR and MX power domains with speed-bin masks.

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index 90ff3753b6f05..a1cddff7c218b 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -821,6 +821,41 @@ gpu_speed_bin: gpu-speed-bin@41a0 {
>  				bits =3D <5 8>;
>  			};
> =20
> +			cpr_gfx_init_voltage5: ivolt5-gfx@420b {
> +				reg =3D <0x420b 0x2>;
> +				bits =3D <5 5>;
> +			};
> +
> +			cpr_gfx_init_voltage6: ivolt6-gfx@420b {
> +				reg =3D <0x420b 0x1>;
> +				bits =3D <0 5>;
> +			};
> +
> +			cpr_gfx_init_voltage1: ivolt1-gfx@420c {
> +				reg =3D <0x420c 0x2>;
> +				bits =3D <7 5>;
> +			};
> +
> +			cpr_gfx_init_voltage3: ivolt3-gfx@420c {
> +				reg =3D <0x420c 0x1>;
> +				bits =3D <2 5>;
> +			};
> +
> +			cpr_gfx_offset_voltage6: voff6-gfx@420d {
> +				reg =3D <0x420d 0x1>;
> +				bits =3D <4 4>;
> +			};
> +
> +			cpr_gfx_offset_voltage4: voff4-gfx@420e {
> +				reg =3D <0x420e 0x1>;
> +				bits =3D <4 4>;
> +			};
> +
> +			cpr_gfx_offset_voltage5: voff5-gfx@420e {
> +				reg =3D <0x420e 0x1>;
> +				bits =3D <0 4>;
> +			};

[ ... ]

> @@ -1015,6 +1050,46 @@ cpr_fuse_revision: cpr-fusing-rev@423b {
>  				reg =3D <0x423b 0x1>;
>  				bits =3D <4 3>;
>  			};
> +
> +			cpr_gfx_fuse_revision: fusing-rev-gfx@423c {
> +				reg =3D <0x423c 0x1>;
> +				bits =3D <2 3>;
> +			};
> +
> +			cpr_gfx_ldo_cl_enable: ldo-cl-gfx@423c {
> +				reg =3D <0x423c 0x1>;
> +				bits =3D <6 1>;
> +			};
> +
> +			cpr_gfx_ldo_enable1: ldo-en1-gfx@424f {
> +				reg =3D <0x424f 0x1>;
> +				bits =3D <6 1>;
> +			};
> +
> +			cpr_gfx_ldo_enable2: ldo-en2-gfx@424f {
> +				reg =3D <0x424f 0x1>;
> +				bits =3D <5 1>;
> +			};
> +
> +			cpr_gfx_ldo_enable3: ldo-en3-gfx@424f {
> +				reg =3D <0x424f 0x1>;
> +				bits =3D <4 1>;
> +			};
> +
> +			cpr_gfx_ldo_enable4: ldo-en4-gfx@424f {
> +				reg =3D <0x424f 0x1>;
> +				bits =3D <3 1>;
> +			};
> +
> +			cpr_gfx_ldo_enable5: ldo-en5-gfx@424f {
> +				reg =3D <0x424f 0x1>;
> +				bits =3D <2 1>;
> +			};
> +
> +			cpr_gfx_ldo_enable6: ldo-en6-gfx@424f {
> +				reg =3D <0x424f 0x1>;
> +				bits =3D <1 1>;
> +			};
>  		};

[Severity: Low]
Will these shared QFPROM unit-addresses (@420b, @420c, @420e, @423c, and
@424f) trigger dtc W=3D1 build warnings?

With make W=3D1 dtbs, dtc enables -Wunique_unit_address_if_enabled and
flags every pair of enabled sibling nodes with the same unit-address,
producing 19 new warnings per compiled SDM630/SDM636/SDM660 DTB (15 of
them from the six ldo-en*-gfx@424f cells).

Could these cells append the starting bit offset (for example @420b,5
and @420b,0, or @424f,6 through @424f,1), as allowed by
Documentation/devicetree/bindings/nvmem/nvmem-deprecated-cells.yaml?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D70
