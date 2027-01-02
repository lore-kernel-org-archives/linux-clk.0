Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885442;
	b=DRSD2rZuvbLJtz7FU8uhlK4yGY05xc//sx3/1wP8VNqI00gtrhWN4hnxPNVM3dPxaJi2
	 ahsC9KA6lenvfnDzGYbabakKCHVNBrfoImNyr5376p+qz1Lpmb2Z0O2WzJ/uaP0xVo+c9
	 WehCEHZ1oA0gefNyp7B7vES+2N5dv4tlYitYLOUafIP1sf/1NBbRW+QFQyNJc4CjJySid
	 IbkUJ3WihHRWEtCSWlZ5LMXpHmRVpDxSDTWI4kQeX9wGezaFW0mNJSxsqVbrhFRPdQBn2
	 FnqotNOYYq/GI/IxuvRh+QzXFoC0AYo4whqjqmwng+2CNhFzkAKyZpCM3CgkVpfw4Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885442;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z68UkE3s0QAmMgVNy/tSo8U9QTz6vEHMxx31EEC4SfY=;
	b=ZwCGN8Gr0wuH0ZStEBo1ziXE0R5/WPG4+lGYC4LtuQyRJ4p1Q4tbThe1cPS9o/ND3S63
	 NeGUTqS6rJhFKqpiMs+MOIyKR8e4+6xTehG8l35sx573WysGcBOSUlqzRIgcuEejzmxGz
	 apdvX8ryeJQmBhTgg98Ax0Glje0w7Fl/hujr8KlBPmTjHDPTnu68XgUE/+HXLfqPa/ihh
	 6lJocMFtCnpPX8Wmi0FgqJJuGNa7zVAfeBj8klLR8xHHhznIXPS1413M7P0pvi2gxucim
	 L1MI0XHW4DZUJM5gvr/XO2W5YQyylSv8/VOYq0MzxVGB8goPdDw8l8raPdjWcyyW4vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNLD+YOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F40606A31F;
	Sat,  2 Jan 2027 10:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNLD+YOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28B41F000CA;
	Sat,  2 Jan 2027 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885442;
	bh=Z68UkE3s0QAmMgVNy/tSo8U9QTz6vEHMxx31EEC4SfY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YNLD+YOM4FVpp46tclkfGTCooEB7VVSgA3j53KzFFR6JZevFaEJ1wG3QEtKcDUoEH
	 BhXxzdkmv62EDFUGNpPh/10ux0QWu6wtftqrdlwKo7GKgQ3T4APyQchRJyJ9h1Oqn0
	 uU11UQut87MFxxdQeb5Xl7aEz+9+kVjFjWZ5qvkfPLW1o1lqZ/xIsAIeIyebp5rSUW
	 f8x7Cf1Mh35eJ4P2l0OrTMOdrvA4OeLzYfHsyhx5S/wzWMTPnJUmBNlbnOH+A7I2qj
	 43lGX+i/hi03J86PP1qzcbhQoBYM1VJH4sCXsGgV23B/VwoYtJrXrng01Urx0KCiw9
	 1NtEuHS0iqy/A==
Date: Sat, 2 Jan 2027 11:23:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Yufei <lyf98405@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Wei Xu <xuwei5@hisilicon.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/4] dt-bindings: arm: hisilicon: Document Hi3516CV610
 SoC and DEMB board
Message-ID: <20270102-hairy-furious-junglefowl-9bb85b@quoll>
References: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
 <20270102-b4-hi3516cv610-soc-v1-1-266fddf12163@gmail.com>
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
In-Reply-To: <20270102-b4-hi3516cv610-soc-v1-1-266fddf12163@gmail.com>

On Sat, Jan 02, 2027 at 10:06:32AM +0800, Liu Yufei wrote:
> Document the HiSilicon Hi3516CV610 SoC and Hi3516CV610 DEMB evaluation
> board compatibles.
> 
> Signed-off-by: Liu Yufei <lyf98405@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Hisilicon was one of the platforms with highest number of dtbs_check
warnings. Also many patches were stalled on the list, probably related
to the former.

Not sure if we want new platforms, until at least the number of warnings
improve.


Best regards,
Krzysztof

