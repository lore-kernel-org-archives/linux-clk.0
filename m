Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936176;
	b=JJ/gPcjDWQn+JRqoHbeNUgRC+VfOOH+QkdaUAbTVnGqomNBy6+uo63Twj5+lJUnLmDvd
	 pL5psLRpUUSdJHE1iBWtVtFsd/QbZxQun9wRt17XVAl/EWi/CyvfZrz5FIAnlmFErlAlz
	 M9ioJnV61uxjgLq1BGblPhmqfI+QC7AskUHE5rCU8ioHxP46oqzRIip/+fQBDDBfATZdV
	 J4WPy4v3aDKOIbmXfS+W1WVuXypjou7WDR32kPXOKi0IaDVLDHFPD+09KUBqEX+dj3BYH
	 qpk0WHi//jSoOK0Tjf2QKA7PRb7Ch7UB0le/ZhzKUfZPfMtzz4VD8vUd99LK/8rEGIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VIYcUYOQhtFa10ahh9Z0qvzyIGtwLZm4zIHszQHo/QI=;
	b=wHWlRLeRycQEozmrcLBOTaZAYOx3agkJX7LZ//dBD24xiZmK2DjinsZrsJ2POMMqd0Fw
	 cn3Aa2NbuZs8uurqXglrrxc93hIfq1OE/6D7zwKhrGx6tn8QkdFL50fhz4HqKlxrtCOsc
	 pGvdlwcGE1gRIrEoffUF94xbRr7Z0LigOwHDuLZatFuxs4VCIa9UrtMiQIrnHPeYI43JZ
	 PEvm2T44QyY2bTfjwrMwA0F4bL5F6fqjZhQDf52TUekTKfk1dyoGbgS+Iq9LC0gu7POQi
	 n5Fjz2siSMGaH8vYm+ODxyA2dfOkKvco1aFrg6JnCIHMkPLcozwmEAC9DOzoN0gKHLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpG6FBnw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B930E606A31A;
	Tue, 22 Dec 2026 10:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpG6FBnw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5E11F000D9;
	Tue, 22 Dec 2026 10:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936176;
	bh=VIYcUYOQhtFa10ahh9Z0qvzyIGtwLZm4zIHszQHo/QI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MpG6FBnwrLgHPPB6WzgsnbYhxSIrVarWKrPmUuyixNYiMGhPnyWJgaPiYqk4XrnVu
	 No5T5pEsQxtUPCC7Dak/ePTKISiAvWjEE8DRhstSk3JS1lXp67mut58nIKrn+pFLbe
	 fLBoI3j8HaWFs8+XyXEFKd2jcec8dKLYjqHbv1QoDYBZAIFcR4dr1cp/izdmUvYCWg
	 EHQn/oM5rYxRl0b2U8U0x3F3lAG/usGP0cCsXMZ2lj/US1mXpC7PYzrf1n3+3b95m0
	 Ik5G+52YjBtHdD/t5p6NoGufEs/K5iFC4qYyi3E+WuxbYtMXtCAnaKmrYBiMVMT+Zg
	 u3IZKrrfigU7Q==
Date: Tue, 22 Dec 2026 11:42:53 +0100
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
Subject: Re: [PATCH 09/12] dt-bindings: clock: qcom: Add Seca video clock
 controller
Message-ID: <20261222-kind-secret-raven-590dd5@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-9-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-9-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:11AM +0530, Taniya Das wrote:
> Add the compatible for the Qualcomm video clock controller on the Seca
> platform. Seca reuses the Glymur video clock controller bindings and
> headers, and adds the reset for the MVS0C clock.

It cannot reuse bindings.

Also, explain why Glymur receives this new reset.


Best regards,
Krzysztof

