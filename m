Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361133;
	b=w1ZhgKXh7QtTX8Mu6aA5OO/5mL/li9r7bIca/nJNL48RGjdGlu44EATVc1wKso2jbYGS
	 ScaMKItL/VW8HdYqlNYJDxuiS7mrptj+9r64cxybRe7bi9pwcdmWQ16P7pcvD20vk/YSm
	 gAcR5A/8VEKX1gp+Qiy2MWVRE+fNUCeyqwWOgGQwBiqyGw+qbFIQvrY6E6Cf0XwKhipRk
	 3b++ZGljR08c04jqZUBaI31Koi+Bn1gZpTQcKSpsqg/YT+YvYGTsF7ORcrsIUKuuzW2kw
	 Z56xemF6uPvzzN22T4iPQpygscE2oyWVfYyZ41uIlF/EFM9HW19Z7DYMM7BI4PHHPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vhe1kkV57XAWXf5+ZcS/7uyQOsusLLj1taLhoTbH/TQ=;
	b=xl4n1O6C0h/qJ5e+4nDg3Ukf7wyVIR8bZC3OEAHolbLN9U1U2vjNdPOJOHkxvMgi7oZu
	 D6yhl+L0AQMIHFT2QeVq4zgwfDi2xBl5wpGofpA9T/fAt9WZctF8Iiv0yuRSn5aa8Xp8U
	 XVzL839Tm/PHST/2sXzBLRdZqkX4MAZKtuHld88O7JySmG7VJVWD/FPfKTiQ3AIWGjjiR
	 bBJKx/uMtPLqq2+rHdqSFGo3RQ9CkzA3yNCkfHVFRgIlJmscZTB2f78Vd8Z4hzFJw9Ipv
	 SivjNczYbVA4930EwXQNGWMOKlKjVikeU84XBuFxDq9g/y54aKettjMrJAdD0AB6x0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJCbI8yu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C22606A31D;
	Tue, 15 Dec 2026 18:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJCbI8yu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1291F01565;
	Tue, 15 Dec 2026 18:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361132;
	bh=vhe1kkV57XAWXf5+ZcS/7uyQOsusLLj1taLhoTbH/TQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IJCbI8yuqopI9vJBAUSEoCdCxsXTjNoGdi6lXrNEJqfdR2H1Ag4MbEPyRL+TS6cVk
	 q5j8JdVLY4TS3VLXjb4ogyM8u4xqSUzF1+jWmh45eCr8J6kzLvp9NW1umztLiShT0E
	 zKuol9oku39+uJ2TtoI+fT5tR1igN26OOlIQ7YM+l1jjc2QPXTpWVuTLDmzGi2L64+
	 dn2VAzIwxN0JBnv0ystlF0pQF/4kWyef/Ph4eRxUfIHfw30lmA4g7Mpvp5sx6mREpI
	 LQ+tEvtV9j/oUbg2wSBzmymK7qoda7agc4IQEr3P3D3G1LY45bj+XjYQqnrFOWC2DQ
	 qD9rHOuY6v+jA==
Message-ID: <sashiko-outbox-271295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 18:58:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: missing Fixes trailer for HSIC function
  schema fix
--

commit a0b3499117c62480cfb887da66373b0952189763
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> dt-bindings: pinctrl: qcom,tlmm-common: allow functions on the HSIC pins
>
> The common TLMM state schema requires the function property for GPIO
> pins and forbids it for all special pins. That rule is wrong for the
> MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
> muxable pin groups (between the gpio and hsic_ctl functions, see
> HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
> lists hsic_ctl in its function enum. As a result any valid HSIC
> pinctrl state fails validation.
>
> Extend the function-required conditional to cover the HSIC pins and add
> the now-required function to the msm8974 example.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This fixes the overly restrictive ^gpio pattern that forbade function on
MSM8974 HSIC pins.  Should this include:

  Fixes: 1b88672e7fd9 ("dt-bindings: pinctrl: qcom,tlmm-common: add common =
check for function")

and optionally, for the MSM8974 example:

  Fixes: 6f3ff1689448 ("dt-bindings: pinctrl: qcom,msm8974: convert to dtsc=
hema")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com?part=3D1
