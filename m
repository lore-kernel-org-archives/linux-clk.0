Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793333;
	b=l7b5OmdLBSbljL3E05EO8vgIdXwadiAiAQPHdp1XnXL4a/FGLm5fb8S1tvKsIe8VlY44
	 U9yC2A4Ao5d7Jffn8PyFU9nRaEBY4t//AiTyUhCmIn9wfZYLaf4cYiv2wlyK4jXxGsA/i
	 HQLN3DvqyokKTL4Nn7G8IsckYMR+KU2rClC2NwrqxQtQDdFx64BeYLV7KDeg+JBQ3mUMP
	 UkifZ0Qhlk3p7zpQDc5FDxgd6kL97KBbmdcWMJvwyKuFJCLcUhe4VWvA5P0iuM0DPjOiA
	 ka4gGkOcFKEERi8SDN1GgiuCk8TC0n1DNrakrqBiSd1D5iBTWyXjQklTzC+7E1xwREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lYdnCRx2DEJaQSaFaEWkmQXP+Ap4NeiCxOzOB2Mfpzw=;
	b=Ds+8szAWF3MaWlh8pz8fumrm7y7KBgVv/QULVhGOeu8PFKdjns9n7KNSKuUkaLxJ/CF/
	 gOz9RywZGA/MNzQFRdJqA470nYpDfImc9bUs30hFk23hnL5ZqtGNuHZfqNptjP566fJuB
	 iahfi+HXeUQVxl+DcGZfST3UE3+DFE+oUhx1UwJQ/EavxKF5hQlZkpGj72tZb1Je3pc4X
	 woaQuFfSBpY49g3Wzg+tLMd2Q7Ti/dwk0wKuLxFbLxn5SgdKyfWocBMVaLOCgMKuuD6cn
	 lrktdZ+L6XqZqsN4ttdf3Is3DwMIDzMZYKiZZ0Em20LfpjK9y9Zvy8lLftNRbjuVNTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdzqScsa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20285606A31A;
	Sun, 20 Dec 2026 19:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdzqScsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FAA71F000D9;
	Sun, 20 Dec 2026 19:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793332;
	bh=lYdnCRx2DEJaQSaFaEWkmQXP+Ap4NeiCxOzOB2Mfpzw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EdzqScsa3co7viwq52fbGFukSPqGS61d+sGuPzt2vkTVe3olsiu8Hxkt5Qtk9852D
	 f4ecHsTtmN85wqpzvoRH9yylXYCa0+tU5c85s9kUejnCFUZ8UdD4IcW9Vq6RYll5wS
	 u1VdrBaCWj4JvulUH043NLLpnIR8Cab1KUkmWjeLvmVsSYR8VoI0+6SE0M015EStX5
	 Ue5NFi0SpMPP0BkyxdrVsRM52nOB7UmNKCaDy7S6VPkRfNpqg7agHGbuCiZGYeGCz1
	 bddfhN4n3A5KhN2BZNBulBM2+bk3MEoWQnTv/PevBWY16mipedN+2dZpkYuZz5MlnG
	 MOR+UbJ7Xqtkw==
Date: Sun, 20 Dec 2026 20:02:10 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/5] dt-bindings: clock: qcom: document the Camano
 TCSR Clock Controller
Message-ID: <20261220-classic-rampant-jackrabbit-587ade@quoll>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-5-7c392a88448d@inferno0230.in>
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
In-Reply-To: <20261218-camano-clk-v2-5-7c392a88448d@inferno0230.in>

On Fri, Dec 18, 2026 at 08:43:49AM +0000, Aditya Choudhury wrote:
> Add bindings documentation for the Camano (e.g. SM7550) TCSR Clock
> Controller. It is fully compatible with the one found on SM8550, so use
> that as fallback.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
> index f199655790da..a9073443074c 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
> @@ -42,6 +42,11 @@ properties:
>                - qcom,maili-tcsrcc
>            - const: qcom,hawi-tcsrcc
>            - const: syscon
> +      - items:
> +          - enum:
> +              - qcom,camano-tcsr

tcsrcc, no?

Best regards,
Krzysztof

