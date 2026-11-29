Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942715;
	b=Snr6ppzMFLinkB5lCpSjKZUNIlXvOmYvKm9CTEVVR4zobDGwr+UWGewya0mQ+97m49wo
	 Q+wndDGXSe95RePxcV6DY3T1rodMyLXr8t5tCPN+Nhr6eCF6/H4Mq1b3jJvEtpcFIo+W+
	 imTJa2iM13Oza7zb0Hn0J7ur49eduLtUYUKfpVqoRlqa6YL0rYGWTQxLcKxHdp07CW3Ly
	 vr44V38M9mVDXfbIplOmYYkmRTmh0qFrY9XP6ex+w6HfnXYu1qUq5UG0TrjNdv8QZdC5U
	 lLtVb+APHIipZG/8cVF117mf5qJP6fDIZeXbrdHqIHjrErd7s/q6Id3SzvL/0/BQNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942715;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K1EP/3ItokgRQrfBYGd5HgmPUhLurTuO3SZba+Ia6Yc=;
	b=tFI+GYfs0t2Ax3P/8yzpQ8ZpwOiTRMIdzkCt27sq6jW8FW9PGlu0vH93mNMNmmALP8wb
	 JXYFgCIvxPMlO5S53eoSXfB9PfKD8j24opqu47ylJW3SmECdFdt8Ob956Lhbgs2Omws+R
	 Lhox5Juq3NFLQbJB2GQEoVTBcwYp8Cs4aPQC2kOaotu+sqtIjQ4saqu6LtbTSPvORIHjY
	 wAyDTuPel5waq8+3yEstIDrg41jIu+dilmaE/6bWORQ86yQ46/rEseRXm+m1wkP9frllu
	 rYib66t7pE1JGU4rLnkv9Hr/SmkvP6V9JJTRXUTsEbglJgk0Ic7Tg4R97ALR1+N/a+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQbqsiVk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34033606A31C;
	Sun, 29 Nov 2026 08:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQbqsiVk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5211F000C1;
	Sun, 29 Nov 2026 08:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795942714;
	bh=K1EP/3ItokgRQrfBYGd5HgmPUhLurTuO3SZba+Ia6Yc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OQbqsiVkdVYc1RZO4xTbod7zlzBGLKDIuNHTDx2F1a8FMnZuvX+orim2nEFcQWHNE
	 e4ZEgoWPyCEjazxOVqysvXzd3tioiKp3SA0TdJ5jIl4vwN/y90UzaPshCF5kbTcNKK
	 GEVscRzmgVLRBV6lRH7aejRFp3lgvQ2GNGeweb/lBd7kvOoDKMlDb5Pf3Ymq3PWd+r
	 YmDHoNY93MBKrXZzw7Db78KzT+aYtpFqG9ce7hfQwqgks05cQpE1lvcgcxUzoGN8gI
	 H10BKxaXjpkKED2bDlVguBCnC1+zG/OIerjpDKqPUC3ZJyLB5qDGTp+d8/mjzl/Lu4
	 0UXSYkUlypMWw==
Date: Sun, 29 Nov 2026 09:58:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 4/6] clk: qcom: add the TCSR Clock Controller for Seca
Message-ID: <20261129-industrious-barnacle-of-memory-7b9fdc@quoll>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>

On Fri, Nov 27, 2026 at 12:41:33PM +0100, Bartosz Golaszewski wrote:
> Add the driver for the Top Control and Status Register Clock Controller
> on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig       |  10 +++
>  drivers/clk/qcom/Makefile      |   1 +
>  drivers/clk/qcom/tcsrcc-seca.c | 147 +++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 158 insertions(+)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 0680926b0ae0903d46fed642dd60e6187642e56b..13a6deb0db4f0524e0c2077a66a024ec35167ec2 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -339,6 +339,16 @@ config CLK_SECA_GCC
>  	  USB, SD/UFS, PCIe etc. The clock controller is a combination of
>  	  NE_GCC and NW_GCC.
>  
> +config CLK_SECA_TCSRCC
> +	tristate "Seca TCSR Clock Controller"
> +	depends on ARM64 || COMPILE_TEST
> +	default m if ARCH_QCOM

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

