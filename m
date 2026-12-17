Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492377;
	b=A2x3A9iScDiMSr16miDH44ioPRIvALa4aPb+fJGxyje7L6FlBka4bdY6y9MCWr9UQy13
	 qaYGdHnW2F1VM6YmuwzJPr9Ex41vFAO6OuMgKnDvJnvKtSdNzCQ36pMDFtQv8rxmrKCSR
	 bciTbOBP1gDqvAhLWOLsi3QFUPeav3NXyFelA4FcMUA46CrOrLNsRNy7wXk9VQtkFr7Xh
	 EIeutja6vMATW1Qwn+M1E/72ExGwNP7tgv0txN+lYIMd/wYofuBZO+lMcAKlTZmUVzJt4
	 bQb8m1pgZqsGhIO0w/7KUzdkH1KrT7LUo7KwbrcgP271gWI4bpjWrudHN35OV6lmHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492377;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Jo3tVF8WrPJeI5qPASndsluTdHhN7GMucxTU5a8cvcA=;
	b=AEwW1Xq7IPdlO/SHVLdNaxOzdir1dXZhUtrL623TW6G5nX2ptX1O6/6LtDzSlk0B0byZ
	 nqalR3zl2zebTjIi0lo//PUzHoJlFaCk+XaOghL448pVZcMo08A60v8uF5yIMTkLHmSfb
	 Ej/kGyT4lNmHeg3W6tRRb2Umerfjuh2CmDcjw5V3XjdS6ajMI4M4bg8uScsuLEOIllpCE
	 rcQaazmuTYVts4i8wSGcaot6q9PN2cX+p0/oUj+x2cv8D4QtuRMqk3iYN6xu3As/1i4yz
	 Owi/li9tmEfL+chGgVBrOFmdRTISiWvuG6BdoOzoLCSG1xh+ckd26KHOxTN6b37sL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiEuG7uc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEF4606A31D;
	Thu, 17 Dec 2026 07:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiEuG7uc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E201F00936;
	Thu, 17 Dec 2026 07:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492376;
	bh=Jo3tVF8WrPJeI5qPASndsluTdHhN7GMucxTU5a8cvcA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UiEuG7ucXPPKq3uASBN8aNxsxNJz7dJX+CCu9DsRK/M+Il56KJYHE85GfGebPFJqw
	 BcrSJWv0tOjxT/4JrhqNSLDpyeJzmFEmdh7JXt7V8Pn0a54czYEA/7MhHskNsQBUsA
	 329mwv9D3DSVp1uJ2Wdn61pl3o+XfjbAbsHHE00l6F3pS/tGuvjaCaXmwqzcsri/MT
	 KJ1iwtKp5Y46UXiivK4joyme2FZyGDtgDI/v3hrgA9F4EzggUJPjxNh8eJ5yyGenxo
	 fP2tSSx9VQ9pZKAf/M0Ql4f04SAu9EyNob0OoHDU9u3HpJZeT80QNfy9C5k/UoHQai
	 xyor9J1CJQl1w==
Date: Thu, 17 Dec 2026 08:26:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 2/8] dt-bindings: clock: qcom,gcc-msm8974: allow a
 power domain
Message-ID: <20261217-outstanding-amphibian-wrasse-8fb685@quoll>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 08:51:39PM +0200, Dmitry Baryshkov wrote:
> The GDSCs of this clock controller sit in the VDDCX power domain:
> consumers of the GDSCs express corner requirements (the HSIC USB
> controller requires nominal or above) that must be translated into
> CX votes. Allow describing the CX power domain on the clock
> controller so the GDSCs become its subdomains.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

