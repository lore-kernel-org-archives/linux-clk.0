Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793514;
	b=lOAkMXY2bEmSXlY412ggtcxPkHGVCR2xmQgoRQ7ScNMBUoHakdz4zyFlnfC/3/YkjUs/
	 brWUEDmUT2wnioSM4a3oHhMKClvggaCNQI8qdCKsZI5pr1fBF8OHmzIYZYf6hrh1vIScA
	 zLjWC3aCsNPnZCa1augvJo3zAirtglBNSXDDrVeisuUmWuCxGnZSmvpWMqtiFnUkPzDK8
	 dPw0MyAzISuOoA6SST9q8K1SYinzLHTP4owhMlN9jbeg2cysEFCWOQ9O/ibw0EulPTzXU
	 QTMr+2qL3Dd//gb6Y0uITWD9WqpG+I0V/XOZDWtyjjviTJ6eQy2PpjJyH8A4CqNG7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793514;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aT+Rs7ULyDZtbQ3p1HeOpwWUQi82zF+5Q12f7MNTvCA=;
	b=Wd/tBtXiyDIoBPBrV/Z0IK+rnFn07yXBFMcR38g0CQagd15/Wvk6T9y965OxXB7ic0dT
	 M+F9xECgxpY62RINLZB2uo2aUmtC4fIso4GPz+6mxYGzvKDTd8EBfJrebwgvJB5vswh/S
	 Nd7KJesFV+CRqPwPObj2X5aQynqPaZTMcEyWGH/+jwBMI8/ownMpr1ARa1ioe0s9ptB4+
	 pKfMhn9YfAREUDQl8jLt46V6r5AbCvhERXNJOx2AWPYlBr8+lo4nXGh+MqZ2frRQYUSf9
	 S9y84eBkJBtFzD9ctrYAJYzfM+o4zvJNLEb9iGxnOIdoNhOp7bRH19v/2GYylYXoUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMcjeP4O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7E4606A335;
	Sun, 20 Dec 2026 19:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMcjeP4O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044221F000DA;
	Sun, 20 Dec 2026 19:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793513;
	bh=aT+Rs7ULyDZtbQ3p1HeOpwWUQi82zF+5Q12f7MNTvCA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IMcjeP4Oay0aR5uIvzoKNL61Ddo97XQ7gzpXhZMFIeSnTddnUttqLixiL7ZgvpGqM
	 5bGte7DQW0n2XQZcnwlZjfRNAW0GpQZk7DrQoYD/nuYka8q61QrN+rWEMSxKMYHcsP
	 yRg1kh23GJyplmOfoz5NB4bnqh8/NDIl6SQTpzFlsHKXSHLyLByPSbZDUJP88jDTda
	 /kYSdovfnyOShwgs0uJ9n4weiflqatpDdFOK1HvW4ZJ/tq4sZ7TxCnnkNh+QlADJFL
	 uVZo+7BnCVjY/3HBvz9dXDRGgnc0CrXiBQRjKuPiuC4w0/NWUvz3IJepUEVoNACWKm
	 DcS9DyXyrBHSQ==
Date: Sun, 20 Dec 2026 20:05:10 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Stephen Boyd <sboyd@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>, 
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Stephen Boyd <sboyd@codeaurora.org>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
	Bryan O'Donoghue <bod@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Andy Gross <andy.gross@linaro.org>, linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, linux-media@vger.kernel.org, 
	Stanimir Varbanov <stanimir.varbanov@linaro.org>, Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Subject: Re: [PATCH v2 5/9] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
Message-ID: <20261220-quartz-manul-of-biology-bbd4da@quoll>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-5-ad8a4f82ac14@oss.qualcomm.com>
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
In-Reply-To: <20261219-fix-8996-venus-v2-5-ad8a4f82ac14@oss.qualcomm.com>


On Sat, 19 Dec 2026 13:14:00 +0200, Dmitry Baryshkov wrote:
> The multimedia clock controllers drive clocks whose rates need a matching
> voltage corner on the CX rail. Allow them to reference that rail as their
> power domain, so that the GDSCs they provide become subdomains of CX and
> the performance states requested by the multimedia devices reach it.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




