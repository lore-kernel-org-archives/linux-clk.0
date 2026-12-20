Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793514;
	b=hoSle+stHgJlm3BrP2YUAkRZYSVBl2BIkvqUXv73PllB3EmjRU8dAjHPyHnxcEUbr4In
	 cXd/yY5OE2QikLgupWl3ujKtndZ+MN2hzm/6ipC4D51UGSNQOaP6eVtl5ygEjqv4iUcde
	 GcNrJvE10WNOcsA16EaqptUEvxAJ8Tiq5Tfg4SZ/5wtrWCr+DRP6mGI+Gum2278/bpjBc
	 73smGL+76oPhuDeDeKlHxlcYGCtMLhsM/K6iVX3yNGK1lkwoTtl0dkuTUY9ZzqCXCJdhS
	 Irge276l7vTAfwG/9ACCzYLA6St78JD9wg6jk+rgPmwE2YEnOWhWRTKHUO7GTtAIKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793514;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=12NjbJr8To9l4SVTCgZP31h4XjD1+wbrV+K+9M88asU=;
	b=dtt7QZRc86PQVm+HMDNocfcYi1qBNAn7dj79FzrAjOx55d2pWcg3TAoxGA2d9Pd45XHo
	 AiW64yI82chRVdNLEb8uYxoWZdIZWOlBDiugn4ACbVw5K8HnanudVheHhCX736LDJ5v+L
	 U+Nelc7zRVN+QKeyKKBChfg+N7P8cxpNKSfaYjwyCFAsV9zrrdXEbJoKNObWWLVfWuaeI
	 AgXfZB5Rp1xun43WtjbdM4DPQOfdR+sKhuNGXDvBga5tWZELKD4Wzf/73YY5Bcs5WDL/O
	 Ojdt2Dp52rKsHF9F4EVGPjbbIqwl6D4fJcGXmNDr6FAAMRBxOLgNkjG0JtNNzaIQt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/RjpfQk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BBF606A31A;
	Sun, 20 Dec 2026 19:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/RjpfQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02DC51F000D9;
	Sun, 20 Dec 2026 19:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793513;
	bh=12NjbJr8To9l4SVTCgZP31h4XjD1+wbrV+K+9M88asU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q/RjpfQk6lSinFkmdN81Df0qJLMOP6FtCP3yOF4/DWVQceeF90F2Pi/fvkpcbTwQ4
	 2qRYCVeijooFMYOjpv9phgNiXtlTLhKzvshka9cGEUDQiD6NL8rTokkEZatWrPh5WF
	 E3mp5bwmWOFYXLzq63slcsStMs/gAyvFqm8PwFMLKxYlD4puc3Jkau8NHCJr02yy0S
	 03jRAE1STACiRhj+djqlKgjWuZR0KImu+MkJDxW2lEhNwzudOok7cj1897UIAh0n3U
	 yPbfK8GDCoSDwJWE4nYoudWwI021etXyYOjIVh8GBpJx6KoDz/hdXfh7FozukMHzyE
	 Zp235QMMHU+rA==
Date: Sun, 20 Dec 2026 20:05:10 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Andy Gross <andy.gross@linaro.org>, linux-media@vger.kernel.org, 
	Stanimir Varbanov <stanimir.varbanov@linaro.org>, Stephen Boyd <sboyd@codeaurora.org>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-clk@vger.kernel.org, Brian Masney <bmasney+clk@redhat.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Bryan O'Donoghue <bod@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
Message-ID: <20261220-debonair-monkey-of-refinement-db60c8@quoll>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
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
In-Reply-To: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>


On Sat, 19 Dec 2026 13:13:56 +0200, Dmitry Baryshkov wrote:
> The venus core clock rate on MSM8996 needs a matching voltage corner on
> the CX rail. Allow an operating-points-v2 table, as the bindings of the
> later venus generations already do, so that the core clock rates can be
> mapped to CX corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




