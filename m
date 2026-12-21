Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853776;
	b=bDFl6zXHgkRKfwtoUerUFgd35kN3AOxxT87U4Pvf82DKvChG0tdk7m21Ff/cwHk1qC0d
	 01+LLD3a9KSL+HaiEwSH9Fi3FQZ/LyuHJmrhMVGb+8VRhza3KyxJRV17TvjK6f3VezSHS
	 D/Aaticjt8rMvDWEvNkVJK0dkov9OYZwYRR1zX+ZS3vi72FejDrn+4xXMlABlwDHntTVm
	 GFPtGmdWhqsSi9QFzeU8vTheRvjxisKL87vJSvzqjMj8TovTEAhdfMDgy8+5qby8D9qME
	 wHoFr3u0gmoqKfGw6Tajr1s6aQkDs6asBoNfO79kS+tvWKKQroBVapGIAfzCUgw99gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853776;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9xx5xRQl2xQNJCM0I+wfrkDVRZVFme1glWN7c0remd4=;
	b=jm6Z5SIbDVZpBb0bk9NaHymZcdXCy4S94Vln5gfArsEtt1lnLnqUHjwwTILBKv+FSX58
	 lWL8G3mqs9QrNx+OnEG65I/u7G+DW3GrP/XhJxXcBFLrmtqAm17DHrJbFUNWmJ7CiRRwy
	 dPdxlVpl9TsxRfX4hOT7gvCYf5B3rcokx61COXV+NOoOeoXY7sNWGOPxnSwnltLY2ckXl
	 52BYlCAKZ+u5QuF25eWVgTEfk9cjDXlyKvQF+uYjSt28+nj5+N/S6YB0OymKILsos/svs
	 XjSt1MRL74CNbzfxMB9hu3x4NWctaXk6zpQYJd6ZU6YKhkxyMLkvMmWSBUogbal53iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMIJ6nAR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71819606A333;
	Mon, 21 Dec 2026 11:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMIJ6nAR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2D41F000D9;
	Mon, 21 Dec 2026 11:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853776;
	bh=9xx5xRQl2xQNJCM0I+wfrkDVRZVFme1glWN7c0remd4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WMIJ6nAR0qpQVWGysJZe6ks3R4qmxoDNmTiCOU9AxTwZtpl1mPZ6DodxEIj1QML9o
	 cKXPpImktNnNp4IZvWGXbKiEVyejQeoKROV6/DQyfW+6keCZJjGRI2u9uiLlCbvEdc
	 m/FE8xTLQEyywlWHrI6BMd9sPTQMeH+M6qPM6HwmtEhg+81kYqJIQF2VNB8YixNK5Z
	 EAWtkoc8OL2+Jd4pxrOnGNClon+jii1ob841ERfhCkEhuG88tVSNVgqMS7otY35Y4y
	 goYkFGSn/8ntvbD08e+pglSxvOPwOyWG3NvinDo46BqfFkqxbhuaeznnqxnVkSNSlQ
	 758Qp1Axlqz+Q==
Date: Mon, 21 Dec 2026 12:49:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Stephen Boyd <sboyd@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Rob Herring <robh@kernel.org>, Tyler Baker <tyler.baker@oss.qualcomm.com>, 
	devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, linux-clk@vger.kernel.org, 
	Brian Masney <bmasney+clk@redhat.com>, Lee Jones <lee@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: clock: qcom: rename the Seca TCSR
 clock controller compatible
Message-ID: <20261221-faithful-primitive-mongrel-e752fc@quoll>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
 <20261218-seca-tcsrcc-fix-name-v2-1-b2c23a755b4d@oss.qualcomm.com>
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
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-1-b2c23a755b4d@oss.qualcomm.com>


On Fri, 18 Dec 2026 11:29:35 +0100, Bartosz Golaszewski wrote:
> The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
> refer to the TCSR *clock controller*. However, on its cousin platform
> Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
> to the register block modelled as syscon and provided to the SCM driver.
> 
> In order to avoid confusion and free up "qcom,seca-tcsr" for the syscon
> device on Seca, align the naming convention between Nord and Seca by
> changing the compatible to "qcom,seca-tcsrcc".
> 
> Fixes: 2606a05944a6 ("dt-bindings: clock: qcom: document the Seca TCSR Clock Controller")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




