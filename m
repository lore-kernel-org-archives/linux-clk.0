Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853776;
	b=VDUQMIHbI83/wK7KznrpnoRO45NMZV+NBCj4v+ahFjbaFJU6fB8+09yUV4zoqiPlQNc4
	 FcNIbXWQDhrjxr/ZdiQc0+Lc4aTcvMVSM350ncSTDFxhuSPdmNANIksMaIJLE5FgdaiXG
	 o1GuNNWwHUhaM89Tg26DcQA10PdejNHo++Yb2cX3n0YIrKyJ5Wf+DcLqm4vRy4wLC/ZJg
	 f3aicZutEoEYMRiy2wEUf9eA1Tjwri64i9jx5z1SGnXsSlBlC4sugl0xm9XRyG2hO0nGI
	 TW0tVQbjCUichL0ZcPkh7Xk7PQKAx9JTZEMLtf0qre/aKw5Z0HgYJmm3Y6YyRFuhGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853776;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=plzblgdtNHBAxGFGJfx/yTFEHEC7j9heKuwnVVgJe/g=;
	b=yTgzJrbEwggk7j8fzd/eCnGjHYiU5FO2rIhAhL20TtpESdkNbpNazDchf8EMyPGsbvVm
	 PrHbDbYPpMb+VyvuhiIssj0g1yTd4urKa1UpYdZfMD5j+llaytQB5uVLGrCDz+HsLdCEg
	 /5RzFFVQ8gS2uzgdL7mtUyNMfxe6ZqzTlBHvD7WDYz9XTDRleC9THJdw7lC2FhGYZgaXK
	 aIp9koaoIhSRbV4os839cafrjRAqm81JevmD8diL0d/1JZ5jrhHCKnTq9G7fTP8jLDeG8
	 Pp+wb6dZQTsLzTVCDblwV+DtU4wly8fVVYS8HgGe15WHfGdMu35HP1f+AhnS6cIhNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XozI/zUW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51873606A335;
	Mon, 21 Dec 2026 11:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XozI/zUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DFC31F000DA;
	Mon, 21 Dec 2026 11:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853776;
	bh=plzblgdtNHBAxGFGJfx/yTFEHEC7j9heKuwnVVgJe/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XozI/zUWjoxQNqn6TkR5pfnHZP2CM2Bx4q56clKrblEFd1Gw4SgxDtYVrC72O3bOD
	 5M+1qEoj7L8NBEOoIw3BEChpahyJ/l3satg4VNep7yNU0SSrDQLBfRm7CT9IOVwfQI
	 u7QRqKfamGUlJ5vIlN3vJBSW2763ydBKSdpegz4P2HWOzcju3RnxiDmRE4v7pMVQO0
	 KBsAso/29wXdIx/anxrtDEXTIZyO12OPj6ZcbHoAoOwX5p7K81NIQYAXxv8JW6Sgir
	 gtNquVbLWu3Ph5XCHjfqe/y9SJu2S7JG7u2Htx49oD3U2aNoOemzM1rb0OZgmzBOSd
	 fBcE0xxxtmvxw==
Date: Mon, 21 Dec 2026 12:49:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, linux-clk@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Richard Cochran <richardcochran@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, devicetree@vger.kernel.org, 
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Bjorn Andersson <andersson@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Imran Shaik <imran.shaik@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Brian Masney <bmasney+clk@redhat.com>, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 01/14] dt-bindings: clock: qcom: Add PDM GP_MN clock
 divider
Message-ID: <20261221-wonderful-gorgeous-buffalo-b4eeaf@quoll>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
 <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>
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
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>


On Mon, 21 Dec 2026 11:44:59 +0530, Taniya Das wrote:
> Add device tree bindings for the Qualcomm Peripheral Web's PDM GP_MN
> clock divider. The hardware generates a fractional output frequency
> from a fixed input clock (typically TCXO4) using the relation
> Fout = Fin * (M / N), with duty cycle controlled by a separate D
> register. The clock output is routed over a gpio controlled pin.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  .../bindings/clock/qcom,sc7280-gp-mnd.yaml         | 96 ++++++++++++++++++++++
>  1 file changed, 96 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




