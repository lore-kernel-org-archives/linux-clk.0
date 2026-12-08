Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753210;
	b=x1K17dc7aag+rhTzHMTzTnUiv6mmS8cSTipI2R4egQTjzGZIuwjnXkyLWUMAmq6GIiGR
	 gv8JjDcu+GI4CEA6z2YPwKJ2pMJcgEilstsZxt9+cAGgnN1tebsCUGHEFbTDP63/AdQlZ
	 IR1QLA0WGFTRZEG1T8KV3HndALSN+sBf75qh+aLPDC5OOkNjfKF9I7+DTe3wORNnCBo66
	 fNN9UrBwpDrWoz5CVaG4hRV2zVAKl+mN2XXoIsaUbUNViJVbZvX6//wd4OxuRfRkq1Tpc
	 1gvXQ1KI415rS602byACPd5ii0tvkkxmr7/j0aZEDdKnK4k9un7MgD54z7RPxXK6GOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753210;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Gy+aNyr6JWwjuFM2O8jG49NSTmMR4QkNdt9ZuS57+Lw=;
	b=Qn6MbGwgeP7nYe4U+hr3dVA60/s5t+oJnKOZ8T+U1vceSsTeuGTWuT/QssS1CxUUw+/T
	 On7Ty5t3K9eYtgE8R8wmWiNOCv3uhGAo9kbhZn9VY+aB9Us9b4RtufxU9iOgjwvgKf9RF
	 doYt+0OS0gkenGwcV9yPXVaw82y67JFJAAymO1huGeBCb+cSTBbEzJLtdUAEumaX5zwAc
	 eVeXlvB2YD9Q+mzjl9OsbgEZ3pUdn3hgDyaHtGGZs76owKb5MzDGLU+Z1139oNzVRjDRa
	 i5TwceDEeLNrT5uPGKz/5VB0iaiH1ntfxnAfDn/Bd+tkkURjxVBHVB4kfXiyAJtC/HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNxPF53c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAD1606A699;
	Tue,  8 Dec 2026 18:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNxPF53c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB071F00A15;
	Tue,  8 Dec 2026 18:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753210;
	bh=Gy+aNyr6JWwjuFM2O8jG49NSTmMR4QkNdt9ZuS57+Lw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NNxPF53c11a3V620+F3nnE86AvNxln58GBZlhmHw3qkgNSV+OOvTNUuvZClU0LySm
	 dGYfVkErULJzAiTZk/IuEuwEvkX/+/AhFSozrF5pOh1TZCJp1YWKWAUL0Ac3ZO31VJ
	 nuaLeFzr7rkWdS0qFP3nLzM76cdEhNMZD5bST9pyTVieNiBF39ss+A+5+3wPSTY3m4
	 IFm9grZ2NAazRc3UDkgZKgdZ0lc13h/R6mBg7uglp/4hMjgen8qfC4E7gfqtsm8w0i
	 /gTMs4p7zwJXaorXsdeHQvl2Txhq3tiyoOXwC0u7/uW/884UdJ6txtV/YONJs4vwx9
	 pHBRAXVe9PLEg==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/5] dt-bindings: clock: airoha: allow MDIO
 controllers under the SCU
From: Brian Masney <masneyb@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Vitaliy Sochnev <sochnev.v.74@gmail.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com, 
 zhengping.zhang@airoha.com, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261201193657.3072138-5-john@phrozen.org>
References: <20261201193657.3072138-1-john@phrozen.org>
 <20261201193657.3072138-5-john@phrozen.org>
Date: Tue, 08 Dec 2026 13:06:39 -0500
Message-Id: <179675319990.188821.1604502413799295277.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1406; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=O9iyIeGpPoh66HCbae2l34/Z8Y0+XhVuQHToUZrhb4E=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIl3I0nhzxdvGu2zAwXK3WjsHedp+dftVFKWMfa2M9VI
 KFtU6HSUcrCIMbFICumyLIk16ggInWV7b07miwwc1iZQIYwcHEKwET6uxn+V65+dly3VPrvq0xl
 yVbf1S1v7xooir+qO+h2U9rAevZuW4b/7tUxP+Vaakzu7PnF//u9f/iZSw9XHdlk9e9IdM8MgSv
 avAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi John,

> The AN7583 and AN7589 MDIO controllers live in the SCU register space
> and take their registers as offsets into the SCU node. Allow them as
> children of the clock controller.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> v2: rebased, no other change
> 
>  .../devicetree/bindings/clock/airoha,en7523-scu.yaml | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
> index 7dc929f8586a..5fa885e02544 100644
> --- a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
> +++ b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
> @@ -65,6 +65,18 @@ properties:
>        for configuring and read the base clock sources, dividers  and
>        clock gates.
>  
> +  '#address-cells':
> +    const: 1
> +
> +  '#size-cells':
> +    const: 0
> +
> +patternProperties:
> +  '^mdio-bus@[0-9a-f]+$':
> +    type: object
> +    $ref: /schemas/net/airoha,an7583-mdio.yaml#
> +    description: MDIO controller living in the SCU register space.

Is it expected that this will apply to all the existing compatibles in
this file? The commit message mentions AN7583 and AN7589, and I'm
thinking of airoha,en7581-scu and econet,en751221-scu.

Brian

-- 
Brian Masney <masneyb@kernel.org>
