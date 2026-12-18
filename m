Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637288;
	b=guGntF2fcWkpkurHWVCKnrAYNMM1wasPDZgR+0wkxL0Z7Jy/IsKd/IhQvEn5QIO9dH11
	 qfc3yZvKNUBPVcKjFu36sdkWb7bZh1I82a1QOJy93ukE9gBPWiC/ip4itf8+KXS1BMJLN
	 WsQZETeJrUYIc6PKecAKKKEvuddPPji8HXCe1l9AWNzCWFMMzmbqtKByBcFhmlRrsK7v3
	 ZIJy/MkX3rVi0nBYjBbarTj9smIenhfH5r2h9Ay2pSxD/LohufIM4LaFtEArJSrlkBz2r
	 5kGRjTNk0Yxu8ep1njr6PcWKjSUEnbWRlHLJU0IzFPSGsh/20jyuEPhyYuaQz/VWVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jD/FS281Nj+K3N0FXXOrX+EWPwBvAWPt/1AmSmLp1qY=;
	b=tVenzCI6UxG+dmNmFx3etjwSVptu4RjXmDaQT7NYDGW1nVASS0MihugUwt1XzvML0Nsl
	 WqqDhIQV4Kogs+COyI++4yk6b02Piqpk+NKN7zrWnazaydMsYIwsVrtn6SyQ64Lqggs3P
	 d11iwXsnfFIx3dxOataUTBPI7KvAGbPniyInPrTOtEgLjskAhOkJcu/8Ji2LwCd4WLBOD
	 c0LXBgGIrCxDlc0D5nAK8ZlDdYn6LDVD3KWjApSf71t7mlR9RZ6mJv40R5fdoqUiM6c/9
	 JIJ6Wg/IkJOS+iio1/wOTgW4VCbeyZVA3s1IEKmCtIzmE+LHuHLrfqDo+yKcJkpLV/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYxwLAoo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E122C606A32D;
	Fri, 18 Dec 2026 23:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYxwLAoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED351F000D9;
	Fri, 18 Dec 2026 23:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637287;
	bh=jD/FS281Nj+K3N0FXXOrX+EWPwBvAWPt/1AmSmLp1qY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mYxwLAooCUqDqUbpo3/Gma7JenMeZN82zi/JvWFHgT6wCLWV+cqojBWIGAjLZk+z/
	 woByPTXOLqhaRVAHVN+sl7ISXex+xIYU3BFYHdWAPHTIUv8pYzgv749RW9Xbu88OB+
	 fMdPRuzNlrV3pluWSEk2bL/OELj2AnYXg+PlcS4Envsff7dzbW/GzRjyd7Ksc93Yjo
	 d+OcJlL4e+ylYvppQVLUxm5gQzviLJ1nLbMhA94AODCWnIo8vFAfpaIkdh2MdxEPJX
	 kOErXCZqpOFIiZNwQebzm34Y8OwamzqLjuhLUXlRtTLiAkw27RRqJ5aqHPfiS51t/Q
	 9cnb+qMZZbluQ==
Message-ID: <sashiko-outbox-278820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 68/70] arm64: dts: qcom: sdm630/660: enable CPU
 frequency scaling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-68-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-68-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:41:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sdm630: duplicate unit-addresses on QFPROM CPR
  fuse cells
--

commit bddae49f4214f2ed4a678fbde554a384c0fa9b82
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sdm630/660: enable CPU frequency scaling

This commit adds the CPRh, OSM, QFPROM fuse cells, and CPU OPP tables to
enable CPU frequency and voltage scaling on SDM630 and SDM660.

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index b16316b5cdf91..d40231565fb72 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi

[ ... ]

> @@ -600,10 +811,210 @@ qusb2_hstx_trim: hstx-trim@240 {

[ ... ]

> +			cpr_ro_sel3_pwrcl: rosel3-pwrcl@4218 {
> +				reg =3D <0x4218 0x1>;
> +				bits =3D <4 4>;
> +			};
> +
> +			cpr_ro_sel4_pwrcl: rosel4-pwrcl@4218 {
> +				reg =3D <0x4218 0x1>;
> +				bits =3D <0 4>;
> +			};

[Severity: Low]
Will these duplicate unit-addresses under qfprom@780000 trigger dtc warnings
with W=3D1?

Seven pairs of sibling cells added under qfprom@780000 share identical
unit-addresses (@4218, @4219, @421a, @4223, @4227, @4228, and @422a).
Building with make W=3D1 dtbs enables -Wunique_unit_address_if_enabled and
emits seven warnings on every SDM630 and SDM660 DTB.

The NVMEM cell binding (nvmem-deprecated-cells.yaml) allows appending the
bit offset suffix (for example @4218,4 and @4218,0) to keep sibling
unit-addresses unique.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D68
