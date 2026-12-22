Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936326;
	b=X//ANKOz39hnEA65UGkOVZm0j1Eqxv/hSHaBpMmQHrftTA7DNpHvL1LN999Z/foNuw8I
	 t1a78Uygjdrjan1sFXF58YHnFMLn4RzGECLigBhDoIz0UbBR2DF+lcHYhwWYOK2Lx2fsU
	 b2XQqB//HaZtDFixrfR4/bcLNMEarMOt+DUzOtWMfZ1wwzNhAtNHH+NkuDiQQUgloRb9J
	 7kwJFub/8RL49HPrYLfeO6Glv+XVuJJ8GeQoJ4Jk106VwCdnbV2uCMafJ8HbWAZgDTUjG
	 pEDKT4pbYzTkqxLk9gw2Fs+LNrZ/Dd3y5ftFhaUUg1xd8bI2ET1Brbgy5buCQII6+fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936326;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sy3d9SLzTFqO7mGAs/Hq6n6BnE61uHjKGGgHvB6zIbw=;
	b=U+FoycfEJMJaMLvwOkQbLdTO7Nsos2veky5cdoL7Tj1t4m+5xrSk8lXWJ7jeIT/mSD2q
	 0K/MBrB42j8WZpqd5LQMWzUoFMmn5KWJqyTIkJaIOfZmbwNsC5B5WiISrtACrSJ4qcFeu
	 YXZYlCX4sX23Eu/93wcmVjEqb4o5j243CjnZe/BtvuRnjJSxA9KQUFioASgxSWwvczAec
	 Z8naVrtfKpkQtjcDzQVwoLPDdH5Ch1+FNeGYck12BvShL5Oyb4zlWw7EnFj5FSefgqfn8
	 rgaXQ6yBlDqcmwultZLBZUQY/3dxXNUC914dhmJkL2AjFGpz/l3GMMZcgTfO6dtsvOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv6sl5ho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7AA606A31A;
	Tue, 22 Dec 2026 10:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv6sl5ho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A491F000D9;
	Tue, 22 Dec 2026 10:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936325;
	bh=sy3d9SLzTFqO7mGAs/Hq6n6BnE61uHjKGGgHvB6zIbw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dv6sl5hor2IKl/tfFmHpLSHacHWcK7RI7MhkeVFcTYJmezmGTIXpirSQgzKhvc+Ch
	 xWvh13XuA1mr5c06JBtBrjg0UY+Ycpc+T9sW4y9SlDFjzyNM8n4GuK3GaO/nMg5a7i
	 6tOQzqTAD0kXclbgu5WOEmf1QUN00cybIQqcHjFL82SyTdKrDGCx2cTLneHv+K8rzs
	 2UKpyxCf0gEMtdTPDKRQy7iWNuZfbSYicZ2Zs2yxh3yYdHiVaWR+H9ze617bdr6Xl0
	 MHCGxsKCiNxsS+OXRPyUdBu4y+MgL313etPCtxeTPE1MoT6xCh2XepBoeFivGMBLRk
	 a2eg2T3s5mbcQ==
Date: Tue, 22 Dec 2026 11:45:22 +0100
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
Message-ID: <20261222-hasty-platypus-of-camouflage-e5a5af@quoll>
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
> +
> +static const struct qcom_cc_desc video_cc_seca_desc = {
> +	.config = &video_cc_seca_regmap_config,
> +	.clks = video_cc_seca_clocks,
> +	.num_clks = ARRAY_SIZE(video_cc_seca_clocks),
> +	.resets = video_cc_seca_resets,
> +	.num_resets = ARRAY_SIZE(video_cc_seca_resets),
> +	.gdscs = video_cc_seca_gdscs,
> +	.num_gdscs = ARRAY_SIZE(video_cc_seca_gdscs),
> +	.use_rpm = true,
> +	.driver_data = &video_cc_glymur_driver_data,
> +};
> +
>  static const struct of_device_id video_cc_glymur_match_table[] = {
>  	{ .compatible = "qcom,glymur-videocc" },
>  	{ .compatible = "qcom,nord-videocc" },
> +	{ .compatible = "qcom,seca-videocc" },

No, stop this. This clearly means devices are compatible so express it.
Also, drivers are NOT supposed to sprinkle compatibles all over the code
in other places. Device match data is for that.

>  	{ }
>  };

Best regards,
Krzysztof

