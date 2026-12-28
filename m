Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443242;
	b=WpOcOyBmKtArLC48lDoV/MtSU0D1sWx7IDopQqCAJLOoVM6kwbhO+mZGrlW9AM8j3+V7
	 uwJTGo8OZYZym+pSMYO99UZyM1sUNTHUg5fA3s77G2DoFQ4B2hAXh7aQr13oROUC6yFu8
	 5DUws8NsyoSVmi2tcNIKc/2yXGUazsNguIUVWMQYa6Oe1gjJJWh8dI5K3TESjmzjmqQmW
	 YDsYqLAZ5hCZzB3t3DltgUq7wYn/MJwAB5HIU6BOox8Up5w+xs1oDqMHISV4G4BHJ1kWZ
	 TEgplXWSfwqwFTxZSL4NiIg710rTkuIZwqlazZgxDBUlbRO6MLldGgp9Npup8iSR8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443242;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N6BFm0ru2Fe3OhCWZfKMvF4e+rMb0PhcCwp9k1y2cZ8=;
	b=pYic9CY5S3o4/HNsZ6eGAOF1tLip3I62f9UJMWdVMlUD3IWgqxyh2c58St8/CziqrJ2u
	 Lv1WHDw8/VPZLkvgrDMcLBLlfTbMPunUDn7+/Hp2wCFYL1nN4sS7tgu8SbqqwepL9TUcn
	 a8W14tMNZA7iWH//eMN97ke8/Cs4MkPzljghDC2uYJoDZgJzeIzbwrqLNxRDOHDUhFPwq
	 czWgJxPA1WvqxASnT1HZz4bQgRFqaeHPlwgwIwr9cpxjGRZgm1L5qQlmlqxpkzKLTKCbg
	 vW+s1fBv/vUUwbjXQ1Gyvwr9mNtMydwyW9PSIKypxNiGsYXJa6ZTnpnCXHoAOR7kv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNdRNlO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC601606A31F;
	Mon, 28 Dec 2026 07:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNdRNlO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E36B1F000D9;
	Mon, 28 Dec 2026 07:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443242;
	bh=N6BFm0ru2Fe3OhCWZfKMvF4e+rMb0PhcCwp9k1y2cZ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LNdRNlO+TCx8UuWpbOu2pQ0aIG+PqJovUes2K8RqqEtRb0Vlj3io5hESqWPkDH7ir
	 R2KcUZt6r0hZkacpm3beJ4gBosjv2UACWHIaH42GCBq6hoT4ssdJS7vWBAgpm90tU4
	 jJB18Xlc6hrsxCj7O+9gFYPxU1KlWzxtwsy+StP14Qs97qq0RwOwRpo0pqd5cR/YYm
	 o+M18KxMRWcsPO4gEMCBtvoSly+CL4C2gD1W0X9ePRZ/2sienhMefwXmqF4wcovLqf
	 aext1bYOCqIDYzj2fmIHoV+JXM5j8IbH7x/1z6NO8Uk078Cr6mVeP4d6ib/VetUJMi
	 mgp0xbdJI9LdA==
Date: Mon, 28 Dec 2026 08:33:57 +0100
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
Subject: Re: [PATCH v2 00/11] Add support for CESTA Resource Manager & clock
 control using it
Message-ID: <20261228-magnetic-tactful-wren-4f0d1d@quoll>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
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
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 09:57:36PM +0530, Jagadeesh Kona wrote:
> The CESTA (Client State Aggregation) Resource Manager (CRM) accepts
> clock performance-level and interconnect bandwidth requests from
> clients. CESTA aggregates these requests and adjusts the clocks,
> interconnect bandwidth and associated voltage requirements.

I do not see how you responded to my comments:
https://lore.kernel.org/all/5337c2c4-8f04-4185-9d09-130d9e99d147@kernel.org/
nor how you implemented them.

Best regards,
Krzysztof

