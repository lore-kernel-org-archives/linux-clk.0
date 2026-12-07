Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639997;
	b=EmdXVinZ6T6C88cH77V71NY+XR0JcYVvplCl9RG/LI6Wqy4M8eI2pKk2Kb5YLPX1/0js
	 +CjFjW/fWo7FIoO+AtK6oEVyYL6Co794ltVkoOkGSMbuWE9ttncXEX9V66qsYLme6VS19
	 Pg8ef9LZk+mO8PW7NToFn1XPFctntnymY2TlYymd+4pPHcJc2dXMCtf8FfgHhHtRMX8nv
	 YiCjZp6saGk77SPc5/vFDWpKqGzYfZS7OEnAtZ7wqIuCOUaOA/TtXxGzWOABpBJt9Etrs
	 Z26V13CkjSTXJLdacEzg6l+vpIwRktG5u349JYlhY45Xchk/MLjp8S3NeUhWFHMxkPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=;
	b=VfzCc2fj2+bzsUVGl33ClVsdf8BID4dlmsDoy4MrtnXahTZoPnGbmzG2x1z+b/ACfR16
	 P71NoiIb2ZcfaQEDUMAMzIdGhAfsxckXhDk6qNfzzd8L2cRjnOJBk3TftjWYUFaqp9n0Z
	 H+lU4mTG4jEyWgBh9ciEWb8oPNF5fwQ8QfNwHq8UyF2pxylcWSMVhYLGhOgGO+qqv/NNr
	 /naPPI+KCWwZ8QNUMCDh5HAmUCVlDP3YdzpQtw7PwTWlPyq5Ot6LxDfN98ezU1eVPGWpS
	 GR/c0d2XC5fowwov2VmQ6VpjgiuLLZ/85w1GEhU/qdHbTfJeX7wYQXL7sa9geDL+wnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=eMcSawV0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916FE606A326
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 10:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916FE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=eMcSawV0
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da62357acso3374974d50.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 02:39:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639995; cv=none;
        d=google.com; s=arc-20260327;
        b=XP9vHYXe9aJbha44ng8m6U7K7tj8S7toOuw3cBr0YbTV4TcX8gicrxUa4OgHVLhvdC
         3OrbZM6v4CvrnY6nOigpUo08QgRHyN79a/hRRQb40+YfEOjjFT/uzmJrRj03E0sR2CWs
         nj+pqyamXyisiHeDryd6eknzYMh1PW1Y6MlOV1jpdkh92frIxqx+gFLgbk931wNR/MIZ
         rFVyT6dTrv5c8z7iFKk23VDKh0gA4p+LCib0gaoeTMRUHod6tHnWDgmSmnNLbpK+WkT/
         Sx1h4ImXLqzIkNz8fQOVPndpEMvzoUrm8hRMyeZoPLyPm4BiRnOLJUrOju7ncEaEYcJA
         t3Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=;
        fh=5OveJcCNJeDFB3haFY/hErsH+kTcGDb2YkPRjfnSZCU=;
        b=sMAZmEsbBmqlzYjxKrDgnQiKVVTx8eV/u9wzQ9WKyXeamVZHE4AFnX068pWQe4yEHV
         83kCystW9XDIXD9UiAqwC/BT+cwuEmdXRhJX6hdZySMjppplOrRS1ZxyWSXH6eM8su3o
         oVVQV9jNa4X6ajk36+6fBi6iaKZneSCzvbw9f7ivA6X1FLwOC2nMCWAfXeHAV8xFAlCG
         VTWL+Y/jwnl123lNXNnj/X5+/BzjPXbxi0tDIF1Df1O/AGFJKFg6LhWJ1yLrQEE/E/rd
         PtS0oHva3KxrNcSSrxI4I7WXKTK2YK14SdS+6461ISE3NgSqBW6hFVZOezgajUXr4aLO
         nkrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796639995; x=1797244795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=;
        b=eMcSawV0WczVjEe03Febj09P7KuDBz+vouuA9qK7a+4N6d6edN9okiVhtIO+AWQL/g
         uLXSVFBog1k12Q2Ado7EcDvixScZvDgiSqb1l63nw0eQcDWEwoHeT7GNtyzGtb3Z5CH3
         47Wraxbx+6K4iFdIniljNmzUYsy7S94Y+Y3ow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639995; x=1797244795;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=;
        b=Nw0RvVnMmGiNRgPQwelpIIkBHV6bk/EgfOyQH8iTvRbmZaMsBvCfWBH5g7LgDD+hvY
         3gfxc/Njj/4XHnN21FyjhKh0fClP0j6w6v6NqX9+lwmEkPjfnKoXdaGkQDloo3nwT9nX
         pwbnvrawvSBNWLYPQkoWCqfkV+5s42+IeELnA99oAViL0SBZ9Lsq9lU8pRimLyAJlpN9
         jNp9RlhXWi5/+BInrutgUQwRPWRUHLGaV3Jx0OjurMegQSTpYxmbsl55xuF+aZed8yTP
         qpnFyb8e5vaSxn2fDVRXeVP+kRKZ3paw/O+nWZN6vFdLOfq+1NsdQOeqnLx/LCwJpsBq
         vsOQ==
X-Forwarded-Encrypted: i=1; AL+hErHruEshCUn5ZocNtl08uPjzCsphu1Whk8hg0z53G8faqYnpFLZBTuEdUF3oHzMIkRDoEmD+bH+f4e0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEfVtsIAEDWiYOt2cISPGG6BRASjERxF6fXqH18BK8gmQX7s3y
	HUMLSo+Z++ImfY/zq2yJE8z6HR85YzVOpC1ltIxhdZ40o/aPaVl66Vzt74IqPiEsg+38BafDm1z
	aUWzmNjSvZcXKj6okPzhdDuyva3ebqHqpjHrDnz6/yA==
X-Gm-Gg: AZFdTZdvrzWYNZ2kfTyR0utPz7ghOPlVzbq3Mp2O5Fm5LHpAcC07VTBqFr3bDS6QPlK
	OXR9Tslmema9ZMASGd0eazzUCdcez8YRnErE9BYHRUp2vtdXEQplaQaolp3+s35OBMx+uEmRik0
	HUmqvT6zw52yIDyP0T36P2pTuq9cyB1zg4lw6zdXp+3t9x+pF4sDkjcKiZQHXo7RjDFWSJkAvxC
	rJUJEUn/lvU5mohqVWpjZpLeNkjRPcRtfKgSRItBpBcsWzI51rRFti9NhNmIJFaDZXO2A8GCBZk
	CeyD9/pGb/8ZEv2ng1yfUKMnAkyq3fgfpaoMgpY8CAhjOotNeCo9DASdnUihIv6TLQYkoaqck/1
	6C47WrMfVzYDy3ee+5ty2p3K7hxRA4ptXoD1leoLyAF71SMAi+N0r1fF3q/bMddqe4TQBXgsSnb
	t2fVajW7VqP+I=
X-Received: by 2002:a05:690e:439a:b0:67c:2b1:dd30 with SMTP id
 956f58d0204a3-67f7247b820mr2292027d50.62.1796639995630; Mon, 07 Dec 2026
 02:39:55 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
In-Reply-To: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 11:39:44 +0100
X-Gm-Features: Aa3M54pWtCXT_eN4XMgnQ2KWdqNJJE1bO77EZT0Wds_KjGCDteXVLSVlM3GEoRw
Message-ID: <CABGWkvr87PqUAgP=XZB5tZVQT6fVhfNn0v1KZP7vPRyHxRzwuQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Brian Masney <masneyb@kernel.org>, 
	Amelie Delaunay <amelie.delaunay@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gabriel,

On Thu, Dec 3, 2026 at 6:12=E2=80=AFPM Gabriel Fernandez
<gabriel.fernandez@foss.st.com> wrote:
>
> On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
> SYSCFG DISPLAYCLKCR register among the LTDC kernel clock (RGB output),
> the LVDS PHY pixel clock (reset value) and the DSI PHY byte lane clock.
> The SYSCFG node is already described as the provider of this clock, used
> as the LTDC "ref" clock, but no driver registers it, so the RGB output
> can't be used.
>
> This series adds a clock driver for this mux. It is based on the RFC
> sent by Dario [1] and on the driver delivered in the ST downstream
> kernel.
>
> The SYSCFG node remains the clock provider ('#clock-cells =3D <0>'), and
> the inputs of the mux are described by its "clocks" property. They are
> only described on STM32MP235 and STM32MP255, which have the LVDS and the
> DSI and whose LTDC uses this clock, with new SoC specific SYSCFG
> compatibles. As the SYSCFG node is bound to the STM32MP2 SYSCFG driver,
> the clock driver is an auxiliary driver, whose device is created by the
> SYSCFG driver. The LTDC "ref" clock is left unchanged.
>
> As the SYSCFG node is a syscon, the syscon core attaches its first
> clock to the SYSCFG regmap, i.e. the LTDC kernel clock on STM32MP235 and
> STM32MP255: this clock is kept prepared, with its parents, and enabled
> around each register access. The SYSCFG registers don't need it, but
> this has no functional impact. The LTDC kernel clock is listed first as
> it is always provided by the RCC, while the LVDS may be disabled, which
> would defer all the SYSCFG users.

It has a functional impact on the Engicam MicroGEA-STM32MP257D-RMM,
which is in mainline with its LVDS display overlay. When U-Boot leaves
the display on, v6 hangs the board at every boot. The hang is silent
and comes right after the first SYSCFG accesses, 1.36 s after the
kernel starts. Each access leaves the LTDC gate off and the next one
switches it on again, while the LTDC is scanning out. I get the same
hang at the U-Boot prompt, without Linux, with raw RCC writes that
switch the gate off, on and off again. It looks related to ES0598
2.10.1, with the clock gate instead of LTDCEN.

The STM32MP257F-EV1 with the same software does not hang, so you will
probably not see it on the ST boards. I do not know why yet. I suspect
the memory. The RMM has an LPDDR4 with a 16-bit data bus (half bus
width in the DDR controller), the EV1 a DDR4 with a 32-bit one, and on
the RMM the system dies at the first heavy DDR access after the gate
was switched. It is not proven.

>
> v3 avoided this by registering the SYSCFG regmap from the SYSCFG
> driver, but the syscon users could create it before, all the more as
> fw_devlink defers the SYSCFG probe until its clocks are available. As
> doing it reliably would require an early initcall, this patch is
> dropped. Please let me know if you would prefer this approach.

Yes, because of the hang above. With the regmap registered by the
SYSCFG driver on top of v6, so without the clock, the RMM booted more
than 200 times with the display left on by U-Boot.

Thanks and regards,
Dario

>
> Changes compared to the RFC [1]:
> - parents described by clocks/clock-names instead of global names
> - auxiliary device created on STM32MP23x too
> - SoC devicetrees updated, Engicam board patches dropped
>
> [1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacchi@a=
marulasolutions.com/
>
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
> Changes in v6:
> - soc: st: stm32mp2-syscfg: return dev_err_probe() when
>   devm_of_platform_populate() fails (Amelie)
> - soc: st: stm32mp2-syscfg, arm64: dts: st: add Amelie's Reviewed-by
>   on patches 3 to 5
> - Link to v5: https://lore.kernel.org/r/20261201-ups_mp25_clk_syscfg-v5-0=
-aaf559bf6c15@foss.st.com
>
> Changes in v5:
> - soc: st: stm32mp2-syscfg: create the clock auxiliary device only if
>   the SYSCFG node has a "clocks" property, i.e. on STM32MP235 and
>   STM32MP255. Otherwise the mux would be registered without any parent on
>   the other SoCs, and with the existing devicetrees which don't describe
>   its inputs
> - dt-bindings: arm: stm32: add Krzysztof's Reviewed-by
> - Link to v4: https://lore.kernel.org/r/20261124-ups_mp25_clk_syscfg-v4-0=
-894d95dffec4@foss.st.com
>
> Changes in v4:
> - Describe the mux inputs only on STM32MP235 and STM32MP255, whose LTDC
>   uses the SYSCFG clock, and make them fixed for each compatible instead
>   of a variable minItems list (Krzysztof): add the "st,stm32mp235-syscfg"
>   and "st,stm32mp255-syscfg" compatibles, the family ones being shared
>   with the SoCs which don't have this mux
> - dt-bindings: arm: stm32: drop Krzysztof's Reviewed-by from v3, as the
>   binding changed substantially (minItems removed, SoC-specific
>   compatibles added); it needs a new review
> - Drop "soc: st: stm32mp2-syscfg: register the syscon regmap": the
>   syscon users could create the SYSCFG regmap before the SYSCFG driver
>   probes, and the regmap was leaked or left registered on errors
>   (Sashiko). The syscon core thus attaches the LTDC kernel clock to the
>   SYSCFG regmap, see above
> - soc: st: stm32mp2-syscfg: add my missing Signed-off-by to the patch
>   from Dario (Sashiko)
> - Link to v3: https://lore.kernel.org/r/20261118-ups_mp25_clk_syscfg-v3-0=
-935de791a4ce@foss.st.com
>
> Changes in v3:
> - Drop the clock-controller sub-node, its binding and the dt-bindings
>   header: describe the mux inputs in the SYSCFG node, which remains the
>   clock provider with '#clock-cells =3D <0>' (Krzysztof, Conor)
> - Keep '#clock-cells' in the SoC devicetrees and the SYSCFG node as LTDC
>   "ref" clock, not to break the existing users (Krzysztof)
> - Make the clock driver an auxiliary driver, whose device is created by
>   the STM32MP2 SYSCFG driver (RFC patch 3/4 from Dario)
> - New patch: create the SYSCFG regmap in the STM32MP2 SYSCFG driver, so
>   that the syscon core doesn't attach the LTDC kernel clock to it
> - clk driver: depend on SOC_STM32MP2 || COMPILE_TEST, check the
>   regmap_read() return value, drop the redundant CLK_SET_RATE_NO_REPARENT
>   flag, fix the copyright year and the order of the local variables
>   (Brian). The of_get_parent() change doesn't apply anymore, the driver
>   using the SYSCFG node directly
> - clk driver: drop <linux/mod_devicetable.h> (Uwe)
> - Link to v2: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v2-0=
-624559bb8ec7@foss.st.com
>
> Changes in v2:
> - Deprecate the '#clock-cells' property of the SYSCFG node and remove it
>   from the SoC devicetrees, the clock-controller sub-node being the only
>   provider of the LTDC pixel clock (Sashiko)
> - Explain why the mux needs a sub-node: its inputs can't be described by
>   the "clocks" property of the SYSCFG node, which is a syscon (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v1-0=
-667829cd290a@foss.st.com
>
> ---
> Dario Binacchi (1):
>       soc: st: stm32mp2-syscfg: register the clock device
>
> Gabriel Fernandez (4):
>       dt-bindings: arm: stm32: Add clock inputs to STM32MP2 SYSCFG
>       clk: stm32: Add STM32MP25 SYSCFG clock driver
>       arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp23
>       arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp25
>
>  .../bindings/arm/stm32/st,stm32-syscon.yaml        |  40 ++++++-
>  arch/arm64/boot/dts/st/stm32mp235.dtsi             |   6 +
>  arch/arm64/boot/dts/st/stm32mp255.dtsi             |   8 +-
>  drivers/clk/stm32/Kconfig                          |  13 +++
>  drivers/clk/stm32/Makefile                         |   1 +
>  drivers/clk/stm32/clk-stm32mp25-syscfg.c           | 127 +++++++++++++++=
++++++
>  drivers/soc/st/Kconfig                             |   1 +
>  drivers/soc/st/stm32mp2-syscfg.c                   |  20 +++-
>  8 files changed, 213 insertions(+), 3 deletions(-)
> ---
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431
>
> Best regards,
> --
> Gabriel Fernandez <gabriel.fernandez@foss.st.com>
>


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
