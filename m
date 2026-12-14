Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238294;
	b=vENg7hi45R+5y7vZkFNtFr88JgKOpk4IepRiAcAFct7dIfDF/Hr5H7uVIH2nwhoQWKS5
	 J6+vVRAMIeWWvpfIxqX1x92vXx2vmSgBC7E7irttCc2EkYhSJr8kfIbjQnknbn+2rYc7r
	 0rh016sTBI8I7U41iE6sEeybOoxFGhvnYQ+AQ5SwlEUiksk4y00SXzlDfee3sHoPxSGzO
	 d7UfDpE2MsKH+Cw78aswStQ642r0eGKZfmsuqyAhMdf+bXiDpCdbUNPKJFJ7VUM+PJsti
	 R63s4/GX4P+66mzZCvFbEXDVmYdCp0bFty9ivmbgYMd59XlKIUTzsr647WXxfYRDjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QiExtWP22c+U0s4gOgK9s+mwTVheWHKnaTabpnOiy9M=;
	b=LSlwl4tEH5Vj67uuhiqKIq62ck7jrnKXHjXxqtYW6QoWk0HVZeIW+aItZFltio3IGHgz
	 aPP6LE4oVoYtwQ43EgH1VBFrZX3ETo8ulCz2vS0mpNdk7RZKst85i/KdNvr/QCXyKzepf
	 nx4Gdz2fpGPnsb9tg/PlCrmZ6Uee9M36swue/FtS4LHOkJBgGjZXzE8alY6BRfFiK7nW0
	 pBTay8mz50Vrv1tJHlPhKwyTxs9/YQ1eumTfbgLPAVmJvjrPx9kvkFxUIpvEXPNpDMVCb
	 E6MNf4iniB0lvagEEIj0T1hlos/U8SH4c67Ibo2a+P/nur8BVTp1t8uof46ePfhVNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AodamRtP;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24821606A32C
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 08:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24821606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AodamRtP
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24497315e9.3
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 00:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797238292; x=1797843092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QiExtWP22c+U0s4gOgK9s+mwTVheWHKnaTabpnOiy9M=;
        b=AodamRtPrbVoaOwCHtEh5n4gAgD+CkLkW4S6FeIKoJy0XJx2xueMHSUs8w9ZK72vxn
         REasGIl9AJUkYkvXmWPRXLDR7R5o1oUCG11NdCrBTdx56uTLPzLAYaYpMWPWDPkWRimY
         d+ZXFRXZ6O/OWfIIHstqOK4czRJrGTIfjESSx/OAInazSrZHcoSK6SvTc8Dt5aYxTIKY
         0/Z9zpV2VgKuy35K3EjA7d2QhK+tj+jmPhyCThaf8ylhsT5EV3gH2Cuwv0+P43u+wCMZ
         R2yDvMSAKDJkJ7Qr+VfKP1EuvuZbKprAGRDCAJ8Vf0Yg3b/WmO8sEDYQdIjLup4TCvnX
         nVRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238292; x=1797843092;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QiExtWP22c+U0s4gOgK9s+mwTVheWHKnaTabpnOiy9M=;
        b=GIPqFlTVts00cnbul9G+/JmRroDg45fJJ9q7sgBG/HYptxybs11wyJQhyGXwLyvBKR
         v2B+/idxOgehOMjZuwc1iJPOxhMIiCbtCReGkv7yyRPXfYAFSMLOW5jU3gGJUmEJ4Ec/
         NtaVr1TtHROjs62+/Zafv3+eWMkO6b0N5mmAA3HZnzNbekyqcLhSFNm0SlWCTbjAgsSe
         +Qj3vbz9mifgAESit+PcfwtSPvD+oG9Yyr5je7dz4xIQuqAYLOVjALZ5fHi0kWwGDm2e
         6nL2XLs3z2ZFViXlWD81mpYnhhVEtJGtBbsI8u73y/+xdYGiE2QchRuUCU2nrzkkJ3/1
         IGmQ==
X-Forwarded-Encrypted: i=1; AL+hErHmgS7aVYhpSUWNkOtfQkgJVqhwNm/nfglskOmML/JVwlcVAs4Xocm5NNjQdsjQvN7lhHeh02VMTVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HWfu8npnbvFAczdZ2r2I47rjKMCaYshIifiyLGWL8WCnDOKhA
	LOSowPIySZVjbijfMHtuEKTdu/GwkyEPZ+yemClSB3W/koIfVFL5U+3TwP3Q2H34Gho=
X-Gm-Gg: AZFdTZfoXUYhZNgFXd5okvz0c6AawKHlmFqEYQr4N1b24N2SGTDL1wnXZISkz6U4SxF
	g/xVJ0x3EBvMUC0W6VSkpKLIGuVdHrkOEtIC17288M95XeCVPQ1ZRAbpX95M8+1bBo45Obx9Jgj
	na6bf+ML/dJq+SAnXNR6V+9wQGR+Zm5qQ1NuejC8C/jdQdwzaf/gwBRhziZVQ8NO4KfPIzRDABg
	9SrhkPDzGlX5ELRjzHI+LDKD6xFEqm8qxJob6ZgdH+M9Gy1/Tms/iX8ikUYtdr+Ahjxj/i7f9rm
	FrpXG/PnNjiWmsrc8KkVavGzI0MU2xtbEpA6pAx/exirhMGXswvHC2JvDMD3f52iCG5LXtaMUTT
	Xxm3VvZHyT9+nDLrYdbQPEFkzGelZbo9vdkX6/0HQOVwtAtmjWbskSxeMtOChYsUp3A0zpYO/9E
	t2GsUV2kGJESJf1kv1pX3dr9icNsD7AoI6yJdE2z02N75XVTEvvWyqHAvTTgGkWUDvkONn0QGo7
	9iInwadobqNJy+a+Y+wdC9NmebCOlXV2GGZjkLAkEJTHZYcZ+JY5OfBfWbJXtfb/yaFiLFqRklb
	Mf7DRyOSjcKWPZoHh/QPYgqwj/iNjE/1ZFQCpRKN9NmcyBToDVzrwDkkznfXTjCtxsb7uBvF04a
	1MtpO2Jv9JGN5TaZpMRqU6n0Li8l9
X-Received: by 2002:a05:600c:19c9:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bc368965fdmr102662235e9.16.1797238292212;
        Mon, 14 Dec 2026 00:51:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:21d:6115:ef4a:6982? ([2a01:e0a:106d:1080:21d:6115:ef4a:6982])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm185173765e9.10.2026.12.14.00.51.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:51:31 -0800 (PST)
Message-ID: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
Date: Mon, 14 Dec 2026 09:51:29 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
To: Lucas Tanure <tanure@linux.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Lee Jones <lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261213100421.907799-1-tanure@linux.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/13/26 11:03, Lucas Tanure wrote:
> This series adds display and GPU support for the Amlogic T7 (A311D2):
> a primary plane, a cursor plane and HDMI output up to 165 MHz, and the
> Mali-G52 GPU, tested on a Khadas VIM4. It is an RFC because two design
> questions should be settled before the display binding becomes ABI.
> 
> Question 1: a new driver, or an extension of meson-drm?
> The T7 VPU keeps the OSD register layout of the G12A, but the rest is
> new: an HDMI transmitter that is not the Synopsys one, a new HDMI PLL
> and PHY, encoder routing owned by the secure firmware, and a colour
> matrix per OSD layer. Extending meson-drm would add a T7 branch to
> almost every block, so this series adds a separate driver
> (meson_t7_drv.c, meson_t7_hdmi.c). Would you rather see the T7 inside
> meson-drm?

For the HDMI transmitter, Ronald is already trying to move the PHY out
of the drm/meson dir and the meson drm driver is already able to use
any drm bridge instead of the Synopsys meson dw-hdmi glue.

And for the clocks, Ronald is also trying to support CCF to setup
the clock tree, so this will make it easier to support other SoCs.
=> https://lore.kernel.org/all/20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr/

It would be better to reuse the current drm/meson by making it more
modular, try to move the current GX/G12 code into callbacks and implement
the T7 with this.

> 
> Question 2: one node, or a VPU node plus an HDMI TX bridge?
> The VPU and the HDMI transmitter are described by one node and driven
> by one driver that creates the connector. The transmitter has its own
> register blocks (TOP and COR), so it could instead be a separate node,
> a drm_bridge with DRM_BRIDGE_OP_HDMI, linked to the VPU by an OF graph
> port and ending in an hdmi-connector node. Which do you prefer? The
> answer changes the binding, so I would like it before a v1.

Separate nodes, as today for GX/G12.

> 
> The 2025 S4 display series [1] stopped on direct access to registers
> of other blocks. This series has none: clocks go through the clock
> framework, the PHY is a PHY driver, the HDMI transmitter memories are
> powered by their power domain, and the system controller is a syscon.
> 
> Patches by tree:
>    1      firmware: meson_sm (encoder routing call)
>    2-4    syscon binding, pmdomain (HDMI TX memory power)
>    5-6    phy: T7 HDMI TX PHY
>    7-12   clk: HDMI PLL fix, video and HDMI TX clocks
>    13-15  drm: binding, driver, cursor plane
>    16-19  arm64 DTS and defconfig for the display
>    20-22  Mali GPU: binding and DTS
> The GPU patches do not depend on the display patches. HDMI audio is
> not part of this series; it needs the T7 audio series and will follow.
> 
> Tested on a Khadas VIM4 with this series on next-20261211, eMMC root,
> Plasma desktop on Panfrost, 1920x1080 monitor. Two T7 problems outside
> this series show up in testing; their fixes are not part of this series:
>    - Without "clk: meson: t7: keep the always-on PWM clocks running"
>      [2], about one boot in three hangs or corrupts memory, because the
>      PWM outputs that set the supply voltages lose their clock.
>    - Without "pmdomain: amlogic: t7: keep the eMMC and SDIO domains on",
>      the system stops on the first eMMC access after a system resume.
>      This fix will be sent separately.
> The results below are with the PWM fix applied.
>    - HDMI on a cold start: with the cable plugged in after boot, so that
>      the bootloader never set up HDMI, the driver brings up the output.
>    - The VPP output CRC of every frame, read from the VPU, while a DRM
>      client does page flips with events, legacy cursor moves, cursor
>      on/off and cursor buffer swaps: no torn or broken frame.
>    - Cursor plane colour: the cursor plane output equals the primary
>      plane picture under it bit for bit.
>    - Broadcast RGB: FULL, LIMITED and AUTO program the right output
>      matrix and AVI quantization range; AUTO gives limited range on the
>      CTA 1080p50 mode and full range on the monitor's own 1080p60 mode.
>    - A full read of the HDMI TX TOP and COR registers through regmap
>      debugfs completes, with no bus stall.
>    - GPU: six Plasma restarts, no Panfrost fault, devfreq 250-800 MHz.
>    - Suspend with pm_test=platform: the display driver suspends and
>      resumes without error; the picture after resume is not checked yet,
>      because without the eMMC fix the system stops right after resume.
> 
> Out of scope: modes above 165 MHz (no SCDC scrambling yet), YUV and
> deep colour, CEC, AFBC, video planes, and a DDC i2c adapter (the EDID
> is read through the transmitter DDC engine).
> 
> [1] https://lore.kernel.org/all/20250110-drm-s4-v1-0-cbc2d5edaae8@amlogic.com/
> [2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/
> 
> Lucas Tanure (22):
>    firmware: meson_sm: add the HDMI TX encoder routing command
>    dt-bindings: mfd: syscon: add the Amlogic T7 system and power
>      controllers
>    dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power
>      controller phandle
>    pmdomain: amlogic: t7: power the HDMI transmitter memories with their
>      domain
>    dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
>    phy: amlogic: add the T7 HDMI TX PHY driver
>    dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL
>      output divider
>    clk: meson: pll: allow a delay between enable and reset release
>    clk: meson: t7: fix the HDMI PLL
>    dt-bindings: clock: amlogic,t7-peripherals-clkc: add the video and
>      HDMI TX clocks
>    clk: meson: vid-pll-div: add rate setting
>    clk: meson: t7: add the video, VPU and HDMI TX clocks
>    dt-bindings: display: amlogic: add the T7 VPU and HDMI TX
>    drm/meson: add a driver for the T7 VPU and HDMI TX
>    drm/meson: t7: add a cursor plane
>    arm64: dts: amlogic: t7: describe the video clocks of the peripheral
>      clock controller
>    arm64: dts: amlogic: t7: add the VPU and HDMI TX
>    arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
>    arm64: defconfig: enable the Amlogic T7 display driver
>    dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
>    arm64: dts: amlogic: t7: add the Mali GPU
>    arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
> 
>   .../clock/amlogic,t7-peripherals-clkc.yaml    |    2 +
>   .../bindings/display/amlogic,t7-vpu-hdmi.yaml |  179 +++
>   .../bindings/gpu/arm,mali-bifrost.yaml        |    4 +
>   .../devicetree/bindings/mfd/syscon.yaml       |    2 +
>   .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  |   39 +
>   .../power/amlogic,meson-sec-pwrc.yaml         |   18 +
>   MAINTAINERS                                   |    1 +
>   .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   18 +
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  219 ++-
>   arch/arm64/configs/defconfig                  |    2 +
>   drivers/clk/meson/Kconfig                     |    1 +
>   drivers/clk/meson/clk-pll.c                   |    3 +
>   drivers/clk/meson/clk-pll.h                   |    1 +
>   drivers/clk/meson/t7-peripherals.c            |  415 ++++++
>   drivers/clk/meson/t7-pll.c                    |   52 +-
>   drivers/clk/meson/vid-pll-div.c               |   66 +
>   drivers/clk/meson/vid-pll-div.h               |    2 +
>   drivers/firmware/meson/meson_sm.c             |    1 +
>   drivers/gpu/drm/meson/Kconfig                 |   23 +
>   drivers/gpu/drm/meson/Makefile                |    3 +
>   drivers/gpu/drm/meson/meson_t7.h              |  334 +++++
>   drivers/gpu/drm/meson/meson_t7_drv.c          | 1269 +++++++++++++++++
>   drivers/gpu/drm/meson/meson_t7_hdmi.c         |  454 ++++++
>   drivers/phy/amlogic/Kconfig                   |   14 +
>   drivers/phy/amlogic/Makefile                  |    1 +
>   drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c    |  132 ++
>   drivers/pmdomain/amlogic/Kconfig              |    1 +
>   drivers/pmdomain/amlogic/meson-secure-pwrc.c  |   72 +-
>   .../clock/amlogic,t7-peripherals-clkc.h       |   61 +
>   .../dt-bindings/clock/amlogic,t7-pll-clkc.h   |    1 +
>   include/linux/firmware/meson/meson_sm.h       |    1 +
>   31 files changed, 3374 insertions(+), 17 deletions(-)
>   create mode 100644 Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
>   create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
>   create mode 100644 drivers/gpu/drm/meson/meson_t7.h
>   create mode 100644 drivers/gpu/drm/meson/meson_t7_drv.c
>   create mode 100644 drivers/gpu/drm/meson/meson_t7_hdmi.c
>   create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> 
> 
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1

