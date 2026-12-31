Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703407;
	b=QLZb+DbHPcmVQIujraE00TAiJDDCwqpPm0EPj+H15UUkF2dZW22K1wZpgBQ2eZkldpRK
	 xoa1X9oEcHfFFPJd4os3NjbZSQXtQClKEX27Dr4FCj7PSngLeX2QXAqoZGH1mj+D14wJt
	 UT5+KQoO//Y3/QGFUbDmIGrSB1mNJjBZKRdm2oiYAHA9Nc3ayDp5yDiGaW7FqeWSPVlw9
	 obT8GCpdOlePwr89y1t5/dYaDFayho0QOeGpEP1x53xfnvsHFWxj2QlWm/vB0phDW3RdA
	 /H+E5eNVjaVj1KmYlBpJ3y4sWH0OGAsXNp+c0eMkoqUWQ4+RwSHb17Hm4HengvRTCQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/L6ZPDpnRHCPDlwjLHjUO7yX1R0s/FMv2OSdffLZMHU=;
	b=KI/ZIwc5hYMbRHW8SnhbJOOvvaQHSLz7QFV20o5OHEmMsdQeOO50R/BBTuwFmmxOEEyG
	 HVi7lmR5xpZoEo3nojq91ws+0ClCWT1qqXkooHNX8nrHwDUKehCNCX+tO2aK1jM/T6FMT
	 AU+ExuOa+bYwmHQnS8kfTYYipAmd17ycgytUleX6VtsUfrU/FD8X1ch7sD0iDiWMHSbI8
	 yP57rp3ARn5FzIZDWWetO1STEH69XuWQ///tbNgi9d4B1nEftykbsB/loi3h4yPY53ts5
	 C99SaWrMGcmL0MGrv0mIvlKh4gWhfa8EWUcjug7GEb4SePhWOLLzNvKfue26DEqDwmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIDPSRiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C07606A31F;
	Thu, 31 Dec 2026 07:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIDPSRiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F06A1F000DA;
	Thu, 31 Dec 2026 07:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703406;
	bh=/L6ZPDpnRHCPDlwjLHjUO7yX1R0s/FMv2OSdffLZMHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oIDPSRiDL73MCjTqhdi0pzLmqT1qpkcbyw2Z/SdbvNmUZE/VQfrcAz1v0z8e04UrQ
	 jr5MiZipJ7SaDtwH4fWHCRytH3Ux+htzbvrTNpmlB4C0pPW4C+P0m43Tb+EnWOf2nN
	 VCkM2ITTP/mS1ENuPZiws5NIQtXqUOqTnXMGqhd9B52BqlRGR+KnJGOpfRUpGtnaHV
	 La2LjXK6X11HkxD7LOpaVUjlOPnPt56+dcj7xvgn9ONnqmKxCRoBCBIRP1KOVDzNu4
	 5/T5sJExwIe1Crliu4ovoVnNuKPABCmpF9M+nBRsRu08m0MKBruZq9AHxsW41ioCZI
	 9PH/Ki+DwLSOg==
Date: Thu, 31 Dec 2026 08:50:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Lunn <andrew@lunn.ch>, 
	Conor Dooley <conor+dt@kernel.org>, Haojian Zhuang <haojian.zhuang@gmail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, linux-clk@vger.kernel.org, 
	Michael Turquette <mturquette@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Brian Masney <bmasney+clk@redhat.com>, linux-amlogic@lists.infradead.org, Arnd Bergmann <arnd@arndb.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	Rob Herring <rob.herring@calxeda.com>, Stephen Boyd <sboyd@kernel.org>, devicetree@vger.kernel.org, 
	Kevin Hilman <khilman@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
	Rob Herring <robh@kernel.org>, James Hogan <jhogan@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v5 05/16] dt-bindings: clock: amlogic: Add PLL
 pre-divider clock IDs
Message-ID: <20261231-elated-taupe-impala-941c36@quoll>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-5-d2400c9284d9@amlogic.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230-meson_refactor_n-v5-5-d2400c9284d9@amlogic.com>


On Wed, 30 Dec 2026 20:15:44 +0800, Jian Hu wrote:
> Add clock IDs for the PLL pre-divider clocks. These IDs are
> required for the subsequent conversion of the PLL pre-divider
> into a standalone divider clock following the PLL framework refactoring.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  include/dt-bindings/clock/amlogic,a1-pll-clkc.h | 2 ++
>  include/dt-bindings/clock/amlogic,c3-pll-clkc.h | 3 +++
>  include/dt-bindings/clock/amlogic,s4-pll-clkc.h | 4 ++++
>  include/dt-bindings/clock/amlogic,s7-pll-clkc.h | 1 +
>  include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 6 ++++++
>  include/dt-bindings/clock/axg-clkc.h            | 5 +++++
>  include/dt-bindings/clock/g12a-clkc.h           | 8 ++++++++
>  include/dt-bindings/clock/gxbb-clkc.h           | 4 ++++
>  include/dt-bindings/clock/meson8-ddr-clkc.h     | 1 +
>  include/dt-bindings/clock/meson8b-clkc.h        | 4 ++++
>  10 files changed, 38 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




