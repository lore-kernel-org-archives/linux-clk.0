Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935919;
	b=p7BYNJKUb58H4Fh9Jfg7g0AJBoHfhn4LzjJQ5dIev+QC6gASvxYb9fD3YxABn+kYAd11
	 RiRqXP7EDFUJASHAJIZQIQoYNiUPLXAEkCedWaT9YVqrtnLPs7WGWco+UeebVO1LOG9XN
	 DzkJuIBj/QFfpXwGO0fHL67hjFsUS5iFbVlNmW4oLIEG8tvMzQ+LjG7KJNDi3irUAn2xe
	 h20QuQtrySb2mm8f1XRCNz09h62Be30Gc93PW2oqSOJOEipUK0DstCYNxd0Mf5aLoTlCy
	 eeiCBHrGOFAW29HLWg0Hdz+kx10+W2z9iprXo6nRDN8LPlwMOVkdPps1SGSZcLyBN7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6FMknRjHXcpmOXd97stX1ZQXLtzvr6WQcw365RpJnUs=;
	b=NlaEFOTWigGy/p7hOXIeNOW+jH0lq5oBzX0KoAPr/l+IcPCDD7WtBfl62ztmXmfEbBZ2
	 9sdxz7DcyU094+BIwfLCshcyWEjXapqzZcSvpimAbH2zB7xfnc6GEwUhuexYJxUUY8hL3
	 Ic4r56T1UhERAunCRDJoU0bT619wOB8y0mR4FZyYvewZdSclF85cl5dkBbEh6IbswNfSv
	 omuzD645xzpFjfyVT6HbdfFbc2aBcm6jkYdWpF7wPmMefM03hU/NLodLR+zCHlVpQs5Gh
	 FWXxszvSj37edvfLaE+epxcGpXNLB9p6sY07+ugcmNiynYIsInP38/drK/uWtz6NgoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRsbvbh9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1024B606A333;
	Tue, 22 Dec 2026 10:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRsbvbh9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25E51F000D9;
	Tue, 22 Dec 2026 10:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935918;
	bh=6FMknRjHXcpmOXd97stX1ZQXLtzvr6WQcw365RpJnUs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZRsbvbh9sRl91n7MClJHj3BRUaFug35ZlnSFwxgYh39WrpEZKxZmcR60oM0INRNpe
	 nWrAb8beDBejoIfUfeYFyzaMGFxKpswZP977YCTKtoCkEcLHEjC7uuLPUoKMWeiep7
	 nOfplEXpdi5IC1awfcp0iqkdnp6qO+Hi+dvOlDKK9Uf4dZEih4AktIHFVEYvuYqSFu
	 6yJgsExdUpS3J2MCAEnTUODvJK1Dv+VyTqh196cQKanyRFjne/1/BtCScp/Pz6Tg8m
	 GtVBJK6LuY6Se+yK4zsLC8q2xHk7mb5Lo3GyVoSSDHbz4oDDlv4Yz9nKlKRYZ+1JvZ
	 urQWDS8P9/rZw==
Date: Tue, 22 Dec 2026 11:38:36 +0100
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
Subject: Re: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
Message-ID: <20261222-meticulous-worthy-boobook-9687ce@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:04AM +0530, Taniya Das wrote:
> The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
> SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
> register layout, clocks, resets and power domain.
> 
> Rather than add a standalone driver that duplicates all of the identical
> clock structures, extend the Nord DPRX driver to also drive the
> "qcom,seca-dprxcc0" compatible by adding it to the match table.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig        | 5 +++--
>  drivers/clk/qcom/dprxcc0-nord.c | 1 +
>  2 files changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index d076d28c10a5b8ec410cbacda984ce2fc88371b0..8f1b4cd79530852e40f68d9b787efa88ad1ef055 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -282,11 +282,12 @@ config CLK_NORD_DPRXCC
>  	tristate "Nord DPRX Clock Controller"
>  	depends on ARM64 || COMPILE_TEST
>  	select CLK_NORD_GCC
> +	select CLK_SECA_GCC
>  	default m if ARCH_QCOM
>  	help
>  	  Support for the Display Port Receiver (DPRX) clock controller on
> -	  Nord devices. The DPRX clock controller provides clocks for the
> -	  DPRX core, audio, AHB and video memory paths.
> +	  Nord and Seca devices. The DPRX clock controller provides clocks
> +	  for the DPRX core, audio, AHB and video memory paths.
>  	  Say Y if you want to support DPRX functionality.
>  
>  config CLK_NORD_GCC
> diff --git a/drivers/clk/qcom/dprxcc0-nord.c b/drivers/clk/qcom/dprxcc0-nord.c
> index 456666834a4f41eb9b6eaa99f57023b9a3567549..da2c5029bdfce42ebc4bb79b81be0c7bcd140d77 100644
> --- a/drivers/clk/qcom/dprxcc0-nord.c
> +++ b/drivers/clk/qcom/dprxcc0-nord.c
> @@ -418,6 +418,7 @@ static const struct qcom_cc_desc dprx_cc_0_nord_desc = {
>  
>  static const struct of_device_id dprx_cc_0_nord_match_table[] = {
>  	{ .compatible = "qcom,nord-dprxcc0" },
> +	{ .compatible = "qcom,seca-dprxcc0" },

Why do you need this?

Best regards,
Krzysztof

