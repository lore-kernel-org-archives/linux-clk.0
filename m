Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936136;
	b=TlAIR5gFnX2rLTf4aQ8/Dh18fs3GReRj8wZt6rdiEZpOzTNhzcGPbwOXsukqCI4SCNYl
	 hlxV+BfHPsr+Ooxjef1y8RBtXBCSQIc/zdCg0L+Go9UhcUBfSoNYHAHVoPGuk9LlQnPKa
	 i5mRgdqm42EnsTMHXhD2yRLzJj0qNMjCcDraWYR/6CDrzBeomx1fW4gdGnmsjF3MQd+Jg
	 kYf0d9a1/4JCtFxJ3rXURXLBKCQ/x0UGSzUSngs7kfoSbge9Ds2YQOReZvvyoG9RndcwK
	 uZu22daEZwlNn+phzTRC7ITnNmMfR3Eou/2hA/qyFKGxH4L//HWWIe0blVvjUJL/Ldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936136;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Jlu0+3ivC/tKRyx0HqLaazRrtR7Mg/lAUv2UwxFdUdw=;
	b=Vh7v8KsENsdine5FGEmMIN+J0GgUIYnQNJPxAu0TsECJdrGu+xVns074t98MCbPmavAy
	 VR3943dZ3jVIGTEi1M8TQD2nT50BkQDtGlgfDIRu3McsAGlucvF14K2cisorMRHVWivrW
	 hABYrM85YllHUKV7qP6HC6dfVGhx94WciFNKCc7+ADcvYAE0pu1e9ymtBKeacan8TSZH7
	 pYQxrCnnP4u3g/86MWdJRcLoeh4IwlBhzSBUGrpzTsA4lYy4rqNoB0H6ExDJjNWZE2Un1
	 NAVj4pYiDjDv5a1BfeV2+JkZds/FzyNEb74yUws4wJGvnC/YieLWB5HSNPXInWVwNag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiFe67zA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C207606A31A;
	Tue, 22 Dec 2026 10:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiFe67zA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582001F000D9;
	Tue, 22 Dec 2026 10:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936136;
	bh=Jlu0+3ivC/tKRyx0HqLaazRrtR7Mg/lAUv2UwxFdUdw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OiFe67zA87X97BZtTOkQflhVxyo/8Wfinf1hcOk5ZSU5DFQbhCIv1sn01SAY8pPEx
	 dSsAaLmAu1b0zr9E3iOjNEXF8zsLUFotR9rXYkxFj9KBx5zdRC0Z5AyO0M7g9kenfG
	 uhGBIOk4eM8kwxABbfieaUV3GTFh9marB+MuiMrSQLY2Rgs9Ji33GqIS8ilPTx1+uG
	 TznJQQ2DVXR84iRsJGZLbtOPqZJCvqC0O5yLPYxTOc3G2NSm25sLr+2wVUgL0IHsJH
	 20RmyRE2rZbFSVz5lU+UkAlLgR1fvM9xc/z2jQ4imJv9iM5rQqH2N1DxogbI4Fl/4n
	 CeNzL95uHUNaw==
Date: Tue, 22 Dec 2026 11:42:13 +0100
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
Subject: Re: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
Message-ID: <20261222-dexterous-mutant-wren-b9e2ee@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:10AM +0530, Taniya Das wrote:
> The graphics GX power domain controller on the Qualcomm Seca SoC is
> register compatible with the Kaanapali GX power domain controller and
> exposes only the GX GDSC, with no SoC-specific differences. Add the
> Seca compatible to the match table so the shared driver binds to it.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gxclkctl-kaanapali.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
> index 8b71dc66ebbd6d1b5fc238cce28dc0fc109bcb9d..6d9813ccdedb791c1737ff035855b1bbf029bf91 100644
> --- a/drivers/clk/qcom/gxclkctl-kaanapali.c
> +++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
> @@ -55,6 +55,7 @@ static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
>  	{ .compatible = "qcom,glymur-gxclkctl" },
>  	{ .compatible = "qcom,kaanapali-gxclkctl" },
>  	{ .compatible = "qcom,milos-gxclkctl" },
> +	{ .compatible = "qcom,seca-gxclkctl" },
>  	{ .compatible = "qcom,sm8750-gxclkctl" },

Why does this list keep growing like that?

>  	{ }
>  };
> 
> -- 
> 2.34.1
> 
