Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454487;
	b=bSl59WRXDe8E8W8Zq3YpsAkYhOzshSKdoBPbEePoH+R9SuwDw8JOiK1uv6SUK2foDMwR
	 IED5eIMZf1gsYP9HBzihhMSdb4frwrOagzh1X/P9bH7rnmrYakZvu9GOAI1b/KewHNQXw
	 CJh8yyaF2/4NeSKwHLaZd2scXivOpeFnGkooeNxLdKZB1mylLG+XGbF1C1/F4aQYCwn4r
	 iDBkrOW7Th3CNnvz2alMAQJU2XbigCXSPuAPoUMn/SZVePT/AZYLRJ/9361j935/kGEw+
	 e9XPDCG49xIMl+YMbD5MQa+qFIm7QAA8jJUMa/NmlVEwF9MniQQNt6tVX2M/gmR/HLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BgkGGKFZNQBi6+bkxcjuiZrjFoTz8ubjISLXMfku6Vo=;
	b=tI/92wxQ73iJk4yWAoXs1CjAZCXagYy32DHmKNugABJFJs2JxjlpRpcU5D54ZvyE8hlq
	 fCUF+wAWb7LsWE4AlPWk4cVzbmk3/AzVrAY/DDuJ/Q0RoKsz8Oaes5JHkGQMfFxCxDug9
	 GORFO3KafnIXkSp+/VfAriOr9V5GBBHghmBPQqj8iGRkFfXgkvlfwmOVhGig+S3RkTYTt
	 R9STxZc84+mkTUg4Q2YBvc4lBFgWDKYqqzBVPkMza18S5kBNnY9jfwILEHS/tTKm2LrGN
	 ZPMlecLCVXZXyjzQCnOQyg042DzFvxWmdzuFWCzbZBEyz3lYnrSa5YmQuKlcqRf825Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaemTqlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ADC606A33D;
	Wed, 16 Dec 2026 20:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaemTqlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FAF1F01568;
	Wed, 16 Dec 2026 20:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454487;
	bh=BgkGGKFZNQBi6+bkxcjuiZrjFoTz8ubjISLXMfku6Vo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LaemTqlBF7T8ZXrIO1gCVkvJd2Ceelp1Pc1C4PH3mx4Qe95JYIiTg3NmdxSZhkZEC
	 j4sZrlA1tUA34stjV6PPgHF4FheYho1zxG2bzsMpK4gv4/PMJQIYj6g0/TEVrxCR/A
	 F/jrUOyL7ny24HO/0O9oiscOA+5QuUCGdcLrofsAK1lKG6FeEbDnn5Xtyjn58t4sEg
	 6B4PfnAu3FtOo4mhqCtGmlxGTj2b+6IAY7jT3RMvPWSS+JWkX84TX4qBJow0MrH7Ap
	 oniPdaQaER4R4j5ruLNbftDlp8y0Z0GXKR62KswXHNyN0JpUkp20p0aGL051qiT2z9
	 VZlWzNuCNtKzQ==
Date: Wed, 16 Dec 2026 14:54:44 -0600
From: Rob Herring <robh@kernel.org>
To: Alexander Letuchiy <asalde.le1@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 04/19] dt-bindings: clock: mediatek: Describe MT6895
 clock controllers
Message-ID: <20261216205444.GA363147-robh@kernel.org>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-4-50b3bea13c96@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-clk-mt6895-v1-4-50b3bea13c96@gmail.com>

On Mon, Dec 07, 2026 at 07:55:52PM +0300, Alexander Letuchiy wrote:
> Add bindings for the MT6895 apmixedsys, topckgen, vlpckgen, infracfg_ao,
> pericfg_ao, imp_iic_wrap, GPU PLL, UFS and multimedia (mminfra_config,
> mdpsys, imgsys, camsys, ccusys, vdecsys, vencsys) clock controllers, and
> the clock IDs.
> 
> Four of the PLLs and nine of the topckgen mux gates are shared with
> other processors in the SoC and are enabled through the hardware voter
> (HWV). As discussed for MT8196 [1][2], the HWV is not a separate clock
> controller but another register interface to part of the same one: the
> PLL rates, the mux parents and the actual state of the voted clocks are
> still in the apmixedsys and topckgen registers, and the other clocks of
> these controllers are not voted at all. Use the same
> mediatek,hardware-voter phandle as MT8196 for it, require it on
> apmixedsys and topckgen, which need it, and disallow it on the others.
> 
> The two GPU PLLs are in small controllers of their own, mfgpll and
> mfgscpll. As on MT8196, describe them with the system clock
> controllers.
> 
> The gate registers of the multimedia blocks and of ufscfg_pdn can only
> be accessed while their power domain is on, so require power-domains
> on the controllers of dip, wpe, ipe, venc and ufscfg_pdn. Disallow it
> on those whose gates SCPSYS needs as subsys clocks to switch the
> domains (mminfra_config, mdpsys, imgsys_main, camsys, ccusys, vdecsys):
> a power domain that needs a clock from a controller in that same
> domain could not be switched. imp_iic_wrap and ufscfg_ao are not in a
> power domain, so disallow it there too.
> 
> The display gates of mmsys0 and mmsys1 only get clock IDs: these blocks
> also hold the display routing, so their nodes belong to
> mediatek,mmsys.yaml and the mmsys driver registers their clocks, as on
> MT8196.
> 
> The infracfg_ao holds the reset lines of the thermal controller, and
> the UFS clock controllers those of the UFS host controller, so add
> the reset IDs and allow #reset-cells on these controllers.
> 
> [1] https://lore.kernel.org/all/20250701151149.136365-3-angelogioacchino.delregno@collabora.com/
> [2] https://lore.kernel.org/all/20250730105653.64910-10-laura.nao@collabora.com/
> 
> Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
> ---
>  .../bindings/clock/mediatek,mt6895-clock.yaml      | 151 +++++
>  .../bindings/clock/mediatek,mt6895-sys-clock.yaml  | 119 ++++
>  include/dt-bindings/clock/mediatek,mt6895-clock.h  | 627 +++++++++++++++++++++
>  include/dt-bindings/reset/mediatek,mt6895-resets.h |  20 +
>  4 files changed, 917 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml b/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml
> new file mode 100644
> index 000000000000..291389fbdcbd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml
> @@ -0,0 +1,151 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/mediatek,mt6895-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: MediaTek Functional Clock Controller for MT6895
> +
> +maintainers:
> +  - Alexander Letuchiy <asalde.le1@gmail.com>
> +
> +description: |
> +  The clock architecture in MediaTek SoCs is structured like below:
> +  PLLs -->
> +          dividers -->
> +                      muxes
> +                           -->
> +                              clock gate
> +
> +  The device nodes provide clock gate control in different IP blocks.
> +  The ufscfg_ao and ufscfg_pdn also provide reset lines of the UFS host
> +  controller.
> +
> +  The display clock gates of mmsys0 and mmsys1 are not described here:
> +  those blocks also route the display paths and are described by
> +  mediatek,mmsys.yaml.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - mediatek,mt6895-camsys-main
> +          - mediatek,mt6895-camsys-mraw
> +          - mediatek,mt6895-camsys-rawa
> +          - mediatek,mt6895-camsys-rawb
> +          - mediatek,mt6895-camsys-rawc
> +          - mediatek,mt6895-camsys-yuva
> +          - mediatek,mt6895-camsys-yuvb
> +          - mediatek,mt6895-camsys-yuvc
> +          - mediatek,mt6895-ccusys
> +          - mediatek,mt6895-dip-nr-dip1
> +          - mediatek,mt6895-dip-top-dip1
> +          - mediatek,mt6895-imgsys-main
> +          - mediatek,mt6895-imp-iic-wrap-c
> +          - mediatek,mt6895-imp-iic-wrap-s
> +          - mediatek,mt6895-imp-iic-wrap-w
> +          - mediatek,mt6895-ipesys
> +          - mediatek,mt6895-mdpsys0
> +          - mediatek,mt6895-mdpsys1
> +          - mediatek,mt6895-mminfra-config
> +          - mediatek,mt6895-ufscfg-ao
> +          - mediatek,mt6895-ufscfg-pdn
> +          - mediatek,mt6895-vdecsys
> +          - mediatek,mt6895-vdecsys-soc
> +          - mediatek,mt6895-vencsys
> +          - mediatek,mt6895-vencsys-c1
> +          - mediatek,mt6895-wpe1-dip1
> +          - mediatek,mt6895-wpe2-dip1
> +          - mediatek,mt6895-wpe3-dip1
> +      - const: syscon
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#clock-cells':
> +    const: 1
> +
> +  '#reset-cells':
> +    const: 1
> +
> +  power-domains:
> +    description:
> +      The power domain of the block, required on blocks whose gate
> +      registers can only be accessed while it is on. Not allowed on
> +      always-on blocks, nor on blocks whose gates SCPSYS needs as subsys
> +      clocks to switch power domains.
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - '#clock-cells'
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - mediatek,mt6895-camsys-main
> +              - mediatek,mt6895-camsys-mraw
> +              - mediatek,mt6895-camsys-rawa
> +              - mediatek,mt6895-camsys-rawb
> +              - mediatek,mt6895-camsys-rawc
> +              - mediatek,mt6895-camsys-yuva
> +              - mediatek,mt6895-camsys-yuvb
> +              - mediatek,mt6895-camsys-yuvc
> +              - mediatek,mt6895-ccusys
> +              - mediatek,mt6895-imgsys-main
> +              - mediatek,mt6895-imp-iic-wrap-c
> +              - mediatek,mt6895-imp-iic-wrap-s
> +              - mediatek,mt6895-imp-iic-wrap-w
> +              - mediatek,mt6895-mdpsys0
> +              - mediatek,mt6895-mdpsys1
> +              - mediatek,mt6895-mminfra-config
> +              - mediatek,mt6895-ufscfg-ao
> +              - mediatek,mt6895-vdecsys
> +              - mediatek,mt6895-vdecsys-soc
> +    then:
> +      properties:
> +        power-domains: false
> +    else:
> +      required:
> +        - power-domains
> +
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              enum:
> +                - mediatek,mt6895-ufscfg-ao
> +                - mediatek,mt6895-ufscfg-pdn

Shouldn't #reset-cells be required for these 2? Either the block has 
reset controls or it doesn't. Same comment on sys-clock.

> +    then:
> +      properties:
> +        '#reset-cells': false
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    clock-controller@11282000 {
> +        compatible = "mediatek,mt6895-imp-iic-wrap-c", "syscon";
> +        reg = <0x11282000 0x1000>;
> +        #clock-cells = <1>;
> +    };
> +  - |
> +    clock-controller@17000000 {
> +        compatible = "mediatek,mt6895-vencsys", "syscon";
> +        reg = <0x17000000 0x1000>;
> +        power-domains = <&scpsys 23>;
> +        #clock-cells = <1>;
> +    };
> +  - |
> +    clock-controller@112bc000 {
> +        compatible = "mediatek,mt6895-ufscfg-pdn", "syscon";
> +        reg = <0x112bc000 0x1000>;
> +        power-domains = <&scpsys 2>;
> +        #clock-cells = <1>;
> +        #reset-cells = <1>;
> +    };
