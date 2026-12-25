Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221935;
	b=nnUGoRlghLIeCfDlX4LSP3el1snlJbwOLhI30vGGBYklzNsTS3bH7Uq9AW6WSQz9OJJX
	 TI/Nb4Y07VY4fpbRH6Q2i+qzR0m60TP3PRiXtiZdWyUIz8MXkXgE0IsNK16Jc15M1FcOb
	 XF59JSyHPjyPYPp/EMER0V2lLmZJnVzf+M8I4lDDlSXCKqSRmmadSedwoBjqG35JU7Of0
	 0iuS6aiIM22Wqpi04oAIEaTj+Y1x05Z/RAU8d96zpYfTfQ3qj3k9cUc37i6wVPyJzSS/h
	 cKUtERG7MXajLMIZyUedquq6C+ZrQezKGkP/v5FsK/zit+368hgLLFN2rsx4jfMAdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JGZIR32op2NmuvH9lwKZOF9JS1MGLz84h1BDoRGqP+I=;
	b=Oq0KJnQAGYWkmrF+7Fol5w8Uem1Nz4ZkQlCk5PwlG1jeOKwqo2RicJI+XNjd0A/56Pp8
	 zGUZoxWzVGbdBzA1arkUyR+A01jb9+MGIoSRw/b49uAWVqpKI4MaFa3SkplX6bDz9fOxA
	 IvpkqCaFoWVfXq7cR4FjjL8Vyq9IYBjDiIkyT2TudUXl6QMvyNGEXY6SzMEqgGFm4NfN8
	 voZJ/1wXHB9lpdDGhD1c4R328W0h1gmHEndpDtSt+NKLaQ/aEPXOnf+SR2YSXUY5Wyfdf
	 3G3BcAjKj83JJOZVwOOkNbq6byhBrSLEZq7z/PZWEdyi9PDwDo1ngqxeTwek625aWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFG8lrqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F0B606A31A;
	Fri, 25 Dec 2026 18:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFG8lrqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932471F000D9;
	Fri, 25 Dec 2026 18:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221934;
	bh=JGZIR32op2NmuvH9lwKZOF9JS1MGLz84h1BDoRGqP+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cFG8lrqWiZ7h9As2j8CwVcm3ShH2W9zVjnHKPSBItI/ZSRHY1bLYacirkypK5cptG
	 D8N6Ola6BzpUFZua7Hv/F/odlf8PEp7FjFSxzwWFlQfq6dOvGJOepUvWvVyh8qEEHP
	 TgJZzMA5zXEAUjlyHQDp+0nDwEMtPV3gKX6+dapptjAP8BKjW/8hO5SHisgrk1l/iR
	 NV+wvifEd7qCuWqvF7lSjAkA+uPCwfSyBVrEEPSlF9YY0wtUpDTujPdycwsjeYWYah
	 phuxTQQrfkwj7ZlBw9AYNdouYDMTqfo2oAnqiRaki/zNApwm78dajLPcz0m64cLhxt
	 x3X94WtjATzPQ==
Date: Fri, 25 Dec 2026 19:05:31 +0100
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
Subject: Re: [PATCH v2 2/5] dt-bindings: clock: qcom,nord-gcc: document the
 Seca GCC
Message-ID: <20261225-belligerent-astute-spaniel-6a2fad@quoll>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-2-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-2-09f0e80870ed@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 04:52:42PM +0100, Bartosz Golaszewski wrote:
> diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
> index 148bfd6c75a75..1f6b3fd18517d 100644
> --- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
> +++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
> @@ -4,20 +4,23 @@
>  $id: http://devicetree.org/schemas/clock/qcom,nord-gcc.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
>  
> -title: Qualcomm Global Clock & Reset Controller on Nord SoC
> +title: Qualcomm Global Clock & Reset Controller on Nord and Seca SoCs
>  
>  maintainers:
>    - Taniya Das <taniya.das@oss.qualcomm.com>
> +  - Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>  
>  description: |
>    Qualcomm global clock control module provides the clocks, resets and power
> -  domains on Nord SoC.
> +  domains on Nord and Seca SoCs.
>  
>    See also: include/dt-bindings/clock/qcom,nord-gcc.h
>  
>  properties:
>    compatible:
> -    const: qcom,nord-gcc
> +    enum:
> +      - qcom,nord-gcc
> +      - qcom,seca-gcc

...so here you add Seca which is used before.

>  
>    clocks:
>      items:
> 
> -- 
> 2.47.3
> 
