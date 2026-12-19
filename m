Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698477;
	b=IRiGjsoZuvKFbWjbHfSraODVoiqs8i4RggRU3KlhX9yA+f5I+VRzwyhVdS7ynyhNl1Mt
	 1wczVqkIIYdJAyt9ykE2eJKVaWlcPObmqnf1oC4oMXA+rB+IgarDEt+0sZWGIGeqTkhrj
	 faUf6QmwM8r0Qe/Pt/8esLkEIOjte+WjY50QljMt3HHQeJ25IxfWVgP0Ix+cgCzF9eH6s
	 D6vUfRdyhVgMcLA6RHqK+DmIktTZK4lnIiGgdbgltUoeJByLhjC1amsG8yvCX8o34Q+Lm
	 BSMS+GGFqT8P5ma45dCYfrmvJS57qcG7m5XCscrKLwEUboOGN6sX/8HBKe3Qme2/kEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CNJfdFbYFU/IFXCxO2AD37bcEFvsYa1OnybHVmIXbQg=;
	b=QJAA72Obceg6JAN2DcTtvDX8WYeSOHDd0SVS2LiZERjF+HlPwIBbHtRSosEBkhgDTOHc
	 qDNZsGGnubgkHcC+U3O+P3UUkRbBBPvHlX/zI01zwsTaQGzfouW11cFB2OAXhVU+l5nCk
	 p/LNdzVkPRui5F1+ICXEmT+nLGrl1aysPdh1CAYTh4kwEWrmoXz3iSR5V2eYtpa/kilfY
	 KsIF4Qr/yngwc29dPyNhpkjpWlnNcrQftsaMZh9XG2yHGiUUW0BNdbvQXJWtn/WbySOCE
	 RXJzNYEPsfQ2PPIHGvmfekowlP9IJeGBg1hDi80EJejG9Cpiij0dJSL7qg1+wNdonFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K70mTJ45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03E8606A32F;
	Sat, 19 Dec 2026 16:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K70mTJ45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6A81F000DA;
	Sat, 19 Dec 2026 16:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698477;
	bh=CNJfdFbYFU/IFXCxO2AD37bcEFvsYa1OnybHVmIXbQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K70mTJ45yuvnHC2TRkQ5KkKZS3MI0kovQWczNLqWZ/2nngiOa4Cbg14sz15xHX4lC
	 yeObw+BQ+pbTpyL3BVHZE1XGtizHJda5H98a8C+vCOzgWSIa7YXmzAnPESDf2akJ5W
	 pXEPYYtAlJOVS5mzaF/iQu9/Do86iPoiy6wnwI8E06zGQ+PFWj5QF7leog78Uja8vy
	 odPsNQmIol+AHPDYM80X4HagoKoryagbZ79iVQCOR8NLb1pxR17/6V78hgxEGlVTCd
	 IrUUpmBy22vHdXHk628TCE8XUO6eacJ70besPPojjWFBnPPHDb1ZtiKwYgp6ZjZCWE
	 MKyaBXhYJ/urQ==
Date: Sat, 19 Dec 2026 17:41:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	Stephen Boyd <sboyd@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	Brian Masney <bmasney+clk@redhat.com>, linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v7 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
Message-ID: <20261219-majestic-excellent-koel-706fe8@quoll>
References: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
 <20261218-topic-sm8650-el2-clks-v7-1-c1dd880dabb6@linaro.org>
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
In-Reply-To: <20261218-topic-sm8650-el2-clks-v7-1-c1dd880dabb6@linaro.org>


On Fri, 18 Dec 2026 11:02:51 +0100, Neil Armstrong wrote:
> The SM8650 LPASS HM, core, audio and AON clock controllers need to be
> described to drive audio from Linux without the ADSP firmware.
> 
> Document these clock controllers and add their clock & power domain ids.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
>  .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  45 ++++++
>  .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  28 ++++
>  3 files changed, 247 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




