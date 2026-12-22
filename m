Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936241;
	b=GBKLk7Vn6fhzeKryfQcmQxBAJIskgInU73zjUSzG0jakHpZMwQ5noKk5obSQj5gwJ34Q
	 NDNJNFCObOu/fdj/algWEnW7Anmj9chTQd5EF5fWcgI8X623IpBqnfU7nnt5xrD0akKqT
	 Fk0waxMY7HSEsZMNUH7wdtag4YV7Wr0E9vLPMtYwbSb7ks53ZzvOgf7hYihv8JRA0AuKB
	 wBxrtyTmclVday4Qe1q+9DbCQgFOwL/Lj7v6VccT8uGeuDc09h/wsfxAKHbUXO8dj3yex
	 xy1gmLGF9IVbRcYxlGcBnU8eC1rmxHqXIQwyuYeMWG6mJN3DgvhEHo1vMV7azmc8s4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936241;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u9BA7Q5vy8es+vQoeLQlCe+A20gFxdGr8kFj6gywutY=;
	b=iWgW/kVW+O+6lmTvN7afny7YMzhHB7cXTepc0GF9npDzunjWowNZQkAxh2u9ECUscK2V
	 PgMn5xXeNX/NIkVsSa9QhaYBQ+yktt7zny5GyuiMzAlatLlVfItre3rK52YVwhUqESBi/
	 6G+Ug0wbX0X6yOPATMl18iXEaSY7GrDNR732ePNJcvlBdFjNLuyG6VYL71jyjXuIdlYui
	 UF7/Uy7jb3vzoliu7b7e0hnZL602x/vi6A4xNdzTp5cJDReXH/O0GwOZ9iL6EcBT0vjK2
	 sO6F6o+BVdv1bSu8dmPeu533h5dCqAsbbZnudnOieyNZNHerpFNsgCYGazf/+4IhNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKXHeSY9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F847606A333;
	Tue, 22 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKXHeSY9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59801F000D9;
	Tue, 22 Dec 2026 10:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936240;
	bh=u9BA7Q5vy8es+vQoeLQlCe+A20gFxdGr8kFj6gywutY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hKXHeSY9fNF/thUhBo6jNezsDTGQ5yAMPQWJ+FcffR/pXEVutw7P3TcHNJQZSgEMR
	 wvV89GmQJfuIK35x4+/rtbI+RiESNiuPcBT7bzwG7Wk4hgvJj8aSJPo7mE13WEmLVq
	 BEggID/dTe0a0C6EsevJfcbU72c83AVwHvlnhJfw3/f7z/H/gucH0ey7INZsudbscm
	 TATzpZkL91WAi2HNe50utc7Vb3XsX3zifwLr1qy7LWEUdvKx/+b8oGcbaYtN/r5KaA
	 E2ZfBYCw+nZridB1xG6ltiBQmFkKRzyBpshIti4p5aDqhL5Z6R+2Q1BEyihqOS3Chw
	 L53F/DJCBnuqw==
Date: Tue, 22 Dec 2026 11:43:57 +0100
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
Subject: Re: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
Message-ID: <20261222-wisteria-pudu-of-realization-cb5a95@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:12AM +0530, Taniya Das wrote:
> The Qualcomm video clock controller on Seca shares the Glymur video clock
> controller register layout but drops the MVS1 path and drives PLL0 as a
> Lucid OLE PLL. Reuse the Glymur driver and apply the Seca differences at
> probe time, selecting a dedicated descriptor.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig          | 11 -------
>  drivers/clk/qcom/videocc-glymur.c | 60 ++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 59 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
>  
> -config CLK_SECA_VIDEOCC

There is no such code.

This is very confusing. Are you fixing other in-flght broken code?

Best regards,
Krzysztof

