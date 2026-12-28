Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443108;
	b=KBf4F8ls5vuqEC/h8Z2gZgE0W9ohb7HaT4VuPxVf0h/yZ94B6h+pxR5D2v1jhcFqUwrv
	 adSJRvuUSwRm7PBgq8WnlZo7OlQRHgcds0h3P7E0ZiCPo/urR0LIVc5L4eLlRIS6zQhp8
	 nT6VxusTkDGn27hJB5mEzSTTFsy6UBC2+eg5VRghzjEEG8zsrXvpsM6p1ay1ZClIhrEj6
	 eC2x8ZF2Nm0qUQuSZBLrBSh+RnR1tucWka3Lws5Gz6SPWale5dpiw6lPXCtGpcXavVbfh
	 vD3GN5Uqc48rvh2twd4mQK2+6njCotiPn5giucQ5fEanU9fMj31IXMPmYqvoRByR0gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LC4sbmz9mJdmA5qS6sTngoZfoRrt5UfD0Ef0qUlTl5M=;
	b=e2w3o5iZpq1EmChwkG/oD1HN8Yn3iYX9if22yI2GY2GlIMrC4Q2/2HBqoYezocOZeS8P
	 uURYEqTHiXsMEdwWjIIVd9nWxsn2e4y8RCLzD4AehVc4j4QEhVhtKseOekg86OE0wOksu
	 CZb35mrCJpmAHDM6gaD5YfTxnumCTkxz953Fd0S0mEjfEMzkOI3AlWGrFb1FFONz4UC4p
	 yylSyRGJzogoPxlRsf2vmcxIZvxtr8MXeckp04VYlh+i/ZW4EuaHUWAeWgWsUmJlmWgUG
	 /TCnH4WgqMqILMMt8D08daYaUOA9wFF0iuXecl2VRFvX2IFlLkaS0mdLWhKgK8wOyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEWvadkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4AC606A31F;
	Mon, 28 Dec 2026 07:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEWvadkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E3231F000DB;
	Mon, 28 Dec 2026 07:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443108;
	bh=LC4sbmz9mJdmA5qS6sTngoZfoRrt5UfD0Ef0qUlTl5M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZEWvadkP9JXLFL8EIn3LjlbOoaVtD71bJgA+IYmzRttmtsdkZ9QcDD9lYFSUlcDes
	 2F7Pb2DMNS3TC6La+szPmOI5NzzLk/2Vgomv2hP54CuX8I+3H7siNchQ9oSbZS9EaO
	 5qX9pyOdOjgDMs0HuufiQwh8IkMo1g1qDMfTzB+SN9szXpzRhLve4wngLuEopPuNyO
	 NvJGkuDFbr/mHCoifrcli63YQQqmjfm+MPsmpShou756zYRC+sCCv2J9WF/uFi5nGZ
	 pQ47oJBYO2GPRd5gjn5CVTgVXbQr59OsJ9NMgu9xTNzkaHPNXGndkfMjOB8siWVYc/
	 J8XfnLKDxaTFw==
Date: Mon, 28 Dec 2026 08:31:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>, Imran Shaik <imran.shaik@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-clk@vger.kernel.org, Maulik Shah <maulik.shah@oss.qualcomm.com>, 
	Taniya Das <taniya.das@oss.qualcomm.com>
Subject: Re: [PATCH v2 02/11] dt-bindings: clock: qcom,sm8550-dispcc: Add
 display CESTA support on SM8750
Message-ID: <20261228-uncovered-magnetic-mastodon-e5a4cd@quoll>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-2-236c24399aea@oss.qualcomm.com>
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
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-2-236c24399aea@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 09:57:38PM +0530, Jagadeesh Kona wrote:
> On SM8750, a subset of DISPCC clocks is controlled by the display CESTA
> (Client State Aggregator) hardware. These clocks can be scaled to the
> desired frequency by sending votes to the display CRM(CESTA Resource
> manager) instead of programming DISPCC registers directly. Add bindings
> to allow the DISPCC node to reference the display CRM node for sending
> votes to CESTA hardware.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  .../bindings/clock/qcom,sm8550-dispcc.yaml         | 41 ++++++++++++++++++++++
>  1 file changed, 41 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..ce77dc946cf37a14030c899aef66bf34f0384cc8 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
> @@ -63,6 +63,12 @@ properties:
>        A phandle to an OPP node describing required MMCX performance point.
>      maxItems: 1
>  
> +  qcom,crm:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the display CRM (CESTA Resource Manager) node, used to communicate
> +      with the display CESTA (Client State Aggregator) hardware.

Sending votes should not be via regular phandle, but one of Linux
frameworks and associated bindings, like interconnects, domains, clocks
etc, depending on nature of this vote.

Best regards,
Krzysztof

