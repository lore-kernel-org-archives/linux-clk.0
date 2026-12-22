Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936019;
	b=bZh89/8DoHT9+n3oRl4FHau/4sZmSc9oPRzHAqUnUkYP9alaFbBo45L/Kt+1KqRT0ody
	 i8gMG3qKODSJEM5KiO6fuAB1OzzEEauGvVRV/1glQo7Ty4/pKXqKzV6IZae/6+f2VZMy7
	 tBCSGnD95vSOUUeQ0t3INrm8F/KlSxeXJyl2wUsk3JkBa8f5tjCPsd7x++oUON1uoDJV8
	 WzAYhz5RSQGiSqn1/KR1/QeI5aBhs90X9cX3i8N3gRbm8ZPScXJ0lq0jNVqsFlXHElduf
	 xX1tNaHxDJu9ALpJKpZgzdXh//g1D9wGBtN/sK1V7g04fg9/b3DZZA8u4gIDke7OrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936019;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SzVMRpaUj95SAs1LYypAYSw98ZG44jy44Ya04EsHRkw=;
	b=PO3theTZAf6lA1zl6Cb8AskdCyyqcZhTnxNI4A1INgkg85xmxwA75QPmQDN2bfLyda0w
	 mpXfKCpcfXD1PNi8meg1+Rf+FEfWTqCoOcy18UQtpvaKoMZJdfcznC6lQNQ7mk9rGAkkg
	 qc5EVvZXWSewzZtaI/ea4/vlY1fmtioDxn6CVHz02DYggKkW7UwrgvTLsROeQ8OW682Ey
	 L0qQ2NNVVnFmSFHiZxlwrcdkbpN3hcOH0fEDuA7mDi96gdMZ5gyzkAeLv0u0Bgz4Z4+ax
	 AzPxRdfPJ3YVRaeHSWUV5jtL4xSrNyX8qPJK5kiL5/8PE2I1i/Gf8auDXYTYmwSloRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1GiFQ3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FB9606A31A;
	Tue, 22 Dec 2026 10:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1GiFQ3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA94A1F000D9;
	Tue, 22 Dec 2026 10:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936019;
	bh=SzVMRpaUj95SAs1LYypAYSw98ZG44jy44Ya04EsHRkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O1GiFQ3+PSnjSP3UOOxPieWi6Ie1yk3rPGULNiMkc01dTGnAt3Lelbfrzg8tUKG+j
	 ydvPqOnQIMkW/tRgWPy6uRrvWI+cJRpBNkpIi6wEFkfh+/ZbyrUTJLfwGJ9767qkdL
	 oy5eJCDq2h3kwp6HGgH1MkXGUWT3qcojSJckM41HbUPcgXQssBi7NfU1ByDl8kkJ2S
	 r5sO/LmTkve7K4h67oX0DyprhohHBlerrDqFdRTDj7PzE55dMcxDHwUm+G/B/pwjWA
	 KvJm/NfuLjaN+Mx89J+PZSJB+7T21moHPVqrsn9QQMHqGdLodjJrNUkpkdjsUCT2PR
	 UXSTL8mEsxl+A==
Date: Tue, 22 Dec 2026 11:40:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Ajit Pandey <ajit.pandey@oss.qualcomm.com>, 
	Imran Shaik <imran.shaik@oss.qualcomm.com>, Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/12] clk: qcom: dispcc0/1-nord: Add support for Seca
Message-ID: <20261222-convivial-capybara-of-experience-f1caa8@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:06AM +0530, Taniya Das wrote:
> The Seca SoC carries the same two display clock controllers as Qualcomm
> Nord, with an identical register layout and clock topology. Reuse the Nord
> display clock controller drivers for Seca by adding the Seca
> compatibles to their match tables, and extend the Kconfig help text to
> mention Seca.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig        | 3 ++-
>  drivers/clk/qcom/dispcc0-nord.c | 1 +
>  drivers/clk/qcom/dispcc1-nord.c | 1 +
>  3 files changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 8f1b4cd79530852e40f68d9b787efa88ad1ef055..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -263,7 +263,8 @@ config CLK_NORD_DISPCC
>  	default m if ARCH_QCOM
>  	help
>  	  Support for the display clock controllers on Qualcomm Technologies, Inc
> -	  Nord devices. There are two display clock controllers on Nord SoC.
> +	  Nord and Seca devices. There are two display clock controllers on each
> +	  of the Nord and Seca SoCs.
>  	  Say Y if you want to support display devices and functionality such as
>  	  splash screen.
>  
> diff --git a/drivers/clk/qcom/dispcc0-nord.c b/drivers/clk/qcom/dispcc0-nord.c
> index 835aba15961366c8336be91e10c39824cfd34b22..22f12caa687f062d3e3baadf4b3b8bed4c16d07f 100644
> --- a/drivers/clk/qcom/dispcc0-nord.c
> +++ b/drivers/clk/qcom/dispcc0-nord.c
> @@ -1981,6 +1981,7 @@ static const struct qcom_cc_desc disp_cc_0_nord_desc = {
>  
>  static const struct of_device_id disp_cc_0_nord_match_table[] = {
>  	{ .compatible = "qcom,nord-dispcc0" },
> +	{ .compatible = "qcom,seca-dispcc0" },

Why is this needed? Please do not inflate drivers unnecessarily.

Best regards,
Krzysztof

