Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393515;
	b=X7TILCEVW1ooOKTYLOweE60bzIdIr3jCE0rc+93R+t5657spDAV6T/heaJunMSOxi7Wy
	 vG1gl2b2CYDPsl2B5Fh0APLkF31+T+cKPTMfHhYyOJcVMEsmkD1+64dL9I11sSFEMrd8q
	 dmohU1g/wOrGGyWhR22m2gUPFOvKk9VnN3ZmZJAy9LF99Ffcys+wJC40M+4PMmpsRxcMS
	 fbMZCbGZYywLkXCQz+HvrNTG+BZ+3VBKdPKxUwi7pZtj8gDDrG98dFBYFbG0HqJhzHtCu
	 9HU5BTY9MCSBkGmVTCmRJohTxMT+93XLvZSxwrdYYVwLPpe4ikueV4F2Ht7ayXnK7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HJMOLjQIvqSWF+1crYKIe6+9z0gQtWoLwO4tY0PciLo=;
	b=n8sxN/syZ8pOxROyzeKiKnEe7HEGz6XPbs8A3u23ljjmt+Jex6+1K/TO35whMgH6l2bZ
	 JyL6MKB2SCCT+K1ZEvUMT70TbecBXKwAbh/4iN/Aq9Q0mhBIteC9rsOzo+RkGF5TmMDjF
	 Y69ayVAZLU9Y4yOg8E3+4dHoNk7ffqSSzQnSNsXLB55C/8PikxPbncma8JG8pG3Rz4WSy
	 NRtqUjdZlE0kt1wfgTKhHhQ5fbF5RWC+nLnMrz3/VWqDG3xzU5au3ZYdydRKTOH4PKwYp
	 uf6NWGU1PZcnofqxxm4stcc5TH4peWpzzD41H9rVX4w3jMfSboswwXBwgrI6T3Y9nLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKpijS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4792A606A322;
	Fri,  4 Dec 2026 14:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKpijS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85851F000CE;
	Fri,  4 Dec 2026 14:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393515;
	bh=HJMOLjQIvqSWF+1crYKIe6+9z0gQtWoLwO4tY0PciLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JYKpijS0OfaV5wTm2yd1IZcUU/cfXIZjs1ofPrspBhqzrmCiBtlrau8Hl/pO7NTWr
	 pWGBGh6lW3pGjqcyml9R9lsP4x7TYXFNpRfjUPge5VRk+1nCqmTEXRTG2YvRMNwZR/
	 01HZQzrX4GPE8JCjfZ+LIUdYWS2MwB6fy11Jv0zzrdzdOSmXsJyzfgB0cwSrKG1I6H
	 1ZALEwuL8jAcuW8UnSMQSVFlUZGgknJtcI8gjqTsDR5KKsg3LBb8agVhDumRk4ReM/
	 WRZ1xne5MANtmX5QzS+LsnlBwQaUKBF2d5jwU2IyAIHV4syY9U9s8Fxn/MiCkmUdYH
	 ++/JzfilkB3yQ==
Message-ID: <sashiko-outbox-249937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] arm64: dts: qcom: msm8953: add CAMSS node and
 MCLK pinctrl states
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hikmah Gumelar" <hikmahgumelar@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-2-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-2-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:11:54 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: msm8953: missing interconnects on camss
  node
- [Low] arm64: dts: qcom: msm8953: use generic isp node name for camss
--

commit 5e164de3dc317513c4b821abff63a8502dcbfa20
Author: Hikmah Gumelar <hikmahgumelar@gmail.com>

arm64: dts: qcom: msm8953: add CAMSS node and MCLK pinctrl states

This commit adds the camera subsystem (CAMSS) node and MCLK0/1/2 pinctrl
states to the Qualcomm MSM8953 SoC Devicetree.

> diff --git a/arch/arm64/boot/dts/qcom/msm8953.dtsi b/arch/arm64/boot/dts/=
qcom/msm8953.dtsi
> index 753167c3f8619..396472ba8f280 100644
> --- a/arch/arm64/boot/dts/qcom/msm8953.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8953.dtsi

[ ... ]

> @@ -1214,6 +1235,130 @@ mdss_dsi1_phy: phy@1a96400 {
>  			};
>  		};
> =20
> +		camss: camss@1b00020 {
> +			compatible =3D "qcom,msm8953-camss";

[Severity: Low]
Should this node use the generic name isp@1b00020 while keeping the camss
label?  Devicetree conventions prefer generic device class names over
vendor-specific IP names, and sibling Qualcomm SoC DTSIs such as
msm8939.dtsi use camss: isp@<addr>.

[ ... ]

> +			iommus =3D <&apps_iommu 0x14>;
> +
> +			power-domains =3D <&gcc VFE0_GDSC>,
> +					<&gcc VFE1_GDSC>;
> +			power-domain-names =3D "vfe0", "vfe1";

[Severity: Medium]
Should this node also specify interconnects and interconnect-names for
cam_ahb, cam_vfe0_mem, and cam_vfe1_mem?

In drivers/media/platform/qcom/camss/camss.c, icc_res_8x53 requests and
votes on those three paths during runtime resume, and msm8953.dtsi already
defines the bimc, pcnoc, snoc, and snoc_mm providers.  Without them,
of_icc_get() returns NULL and icc_set_bw() becomes a silent no-op.

Because msm8953_snoc_mm scales bus_2_clk via RPM without keep_alive,
bus_2_clk can drop to 0 kHz when other snoc_mm consumers such as mdss are
idle, risking VFE DMA stalls, FIFO overflows, or frame drops during camera
streaming.

Documentation/devicetree/bindings/media/qcom,msm8953-camss.yaml currently
sets additionalProperties: false without listing interconnects or
interconnect-names, so the binding schema will also need an update
alongside the DTS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-xiaomi-tis=
sot-lkml-v6-v6-0-385bf76f42d5@gmail.com?part=3D2
