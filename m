Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221890;
	b=wB9+jO8dA7K21AgmrCL68M0kDVcWi/VJeBzuLHawyMc+7Q2Vv2BHWncDHhnqWyuJ8QF+
	 dNGX2pSrG7B+lGsLNZIwbnSyk3CDD0QawecbTzmUGZwVoOvtxl0IvfmfCQcA7HWbbgJn4
	 e90u2YBycBYr85MGGvzVwadskOqDGUyqSXsJ/gzpE0zyrvCc0Hc4Y4cN6NSp86X8PRBSy
	 g+cFgciNdz59YHL0BPqCZz8fu4opAXTXHmesmQipmlbfwlnJJJgu8cq0XIwjvt1fI7Pqj
	 BK2fyyZNLB3SDYs32dr5Y6ejpysaNS+sWxVUZ7KVP517jDsABAQZk50Lp4UCTt7ZUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221890;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=METz8MAT67nT/XxFMmKjqCNbdlittRPqM3P0by0fmEg=;
	b=QyHzaEyPmsgYNP0dcaOqDCulMBSfWeXXo5bjNDpSkx1klcCDn03kf4EaS6hwnS9hI1AS
	 nOn+/c9uz+tg+RdgHEMM4HaoprA9ISTT3PbyHbnhPKmw+M0G8hzZCBR7MIZkBpAT+UPv+
	 fOSKupZA7SJUHBQVAuslEITHCbURSaS5YnnKqZ4Qd3aqSlT6WOkhSegYfLXarzAHaw1q8
	 4dW0Z6kCal1RMBcGEEIgowt6kzCZy7IODO2M/BpKgZUdkyM0DBUUDhw/b5JWwx6M6bGY/
	 OOo1sdm8IvyFNvFU+O/MY4dncgEz/L3nqvVJdBZC7g7giOPWXo0Ge7jTxyGH8r1BfEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxIpue+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7192606A31A;
	Fri, 25 Dec 2026 18:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxIpue+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26801F000D9;
	Fri, 25 Dec 2026 18:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221890;
	bh=METz8MAT67nT/XxFMmKjqCNbdlittRPqM3P0by0fmEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HxIpue+3fvR4L3R3FxjEUMwZJ1HkeaJQfWeinOmNSAjd1/dParxsHfPFdrD6AdMy/
	 xnlmnySdLvzw/o/uewOD6GcXr/IcjEhpDD55cfoTBAXpFWFNl4QdNXVN4H5y9Qu1go
	 gDWPUfwmzuZDrqt/7Cy2Cbe72a94oiXz3O4J1naVCp8Lpk17eTJPsBzzIRVH0BzEic
	 NzER8ohlYEgTJtWLX007nQoN8v7q6OSX8bKi56HoMMrEkS0StDbbTIxW5XoYRIQtRj
	 y11Ym+WfG7/pEY6Gl0asbGqG4rAonu20Y4eMWOfQ7lPgzzsnOn2S2joZi1lSHTdCc6
	 luzUPNyANjkOw==
Date: Fri, 25 Dec 2026 19:04:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Richard Cochran <richardcochran@gmail.com>, Taniya Das <taniya.das@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH v2 1/5] dt-bindings: clock: qcom,nord-gcc: describe the
 CX power domain
Message-ID: <20261225-worthy-beautiful-swan-e2ec47@quoll>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-1-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-1-09f0e80870ed@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 04:52:41PM +0100, Bartosz Golaszewski wrote:
> The PCIe and NoC GDSCs of the main GCC on Nord and Seca are powered by

There is no Seca. This commit - if applicable to Nord - should be
specific and verified against Nord.

> CX, but the binding doesn't let the GCC node reference it, so the GDSCs
> can't propagate performance votes to it.
> 
> Allow the CX power domain to be described. Make it required on Seca but
> not on Nord as this would break the ABI.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
> index e35136722a931..148bfd6c75a75 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
> @@ -28,6 +28,10 @@ properties:
>        - description: PCIE C Pipe clock source
>        - description: PCIE D Pipe clock source
>  
> +  power-domains:
> +    items:
> +      - description: CX power domain
> +
>  required:
>    - compatible
>    - clocks
> @@ -35,6 +39,14 @@ required:
>  
>  allOf:
>    - $ref: qcom,gcc.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,seca-gcc

There is no such compatible.

Best regards,
Krzysztof

