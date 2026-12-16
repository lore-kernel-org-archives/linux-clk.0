Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454196;
	b=r/FbFie/59bowIGDgTs3r8H4Vp4HJTdVL4dZPc726AK6ZkPUEiyJh9gUFmaPw5T+TAR3
	 MnYLO4Ure/kIgDaKNB18yebSzXD8sY3XgrUaTllZSWRPm99uBFtMv+0vWm26Z5XZ//L+j
	 P32M4YGwnW0JCI2rbCx3Q863LRp/bTPc9QPy/oTCm6kxAt0hKLxEI8Gd7MCVSLuSAxIKl
	 nRU8q+f4VWZ80fF5Dy8v0KfrJDgXWMlgPw8XPRKvfqlu4sKZ4KOPzKZ+5X9fT+ntU3byP
	 U7XFnO8pMcjgQ4ynpKXmjCpHa2Lm9z7jSssVRyxCZTbdhIMgaAPX3hHtC4s1ThNpghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454196;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AAMWF8pDNEUoIf2xXCnkUAVP34Qoml4juUnpETYi+GY=;
	b=iEP1AVtE2FaSdf+HPZGwPVnCkqD+Tx3WsfN33MaCs+czo4c6fJf5Q18U6+3ybuv8ewoX
	 RFrVdnWfncV5+Luv/vPfOGjEz2j+dWu2VM9WgEKf8xjRtYjFDqstQAKLvxC/lLvg4rlAH
	 uGo/R6kr3JO7fx2btIUmNY+vjrZLA/wA2yaW53HnCjfG5cg7s3qEz41KTscOfroNQpk6R
	 ghJCiRWooaRKOfDoqmFenni9cq9QWeP1NYsOOSFDqDnd3fiSh5yTMY9Wf5H147BxQLLNc
	 g/5jTpCXbLMUjDxVtqKPETCvW1EuvA7WqlNph1Ihmn5F3hpMOBzNJEWFSdQxZegSZ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLMOXldo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B418606A33A;
	Wed, 16 Dec 2026 20:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLMOXldo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78F11F00936;
	Wed, 16 Dec 2026 20:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454196;
	bh=AAMWF8pDNEUoIf2xXCnkUAVP34Qoml4juUnpETYi+GY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZLMOXldop/CKQg2+v//PGGA+pHoArxb+B2pnt1dKlk40+3mAcjNKwfh88Dz1ByySf
	 IycS89WLWhfAabuEJBr6R+/I4zMPxVHuQiiRVhl1cj9UOx0y2aTuDIre2gPtekEVMP
	 Hc/Cnofen2xX7LE0/McpOaMxylZO3kZn+j/7mJL7CRjwtctq3C8h6r3Cg0U3rG2JO3
	 VhGxqVvSyzbNdnxCHlg7V+118q+asYPMMsctOe2qQY7bAzJmKGlhWKTgXuq1e37qiW
	 s2sSCd8G/7zQ5B54yOYc+NewP4uBD1LfgKZ+ibgEaL6Gm7hvP+N8lXiBY2N4eFchZ1
	 JaBwXYY3qbxag==
Date: Wed, 16 Dec 2026 14:49:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexander Letuchiy <asalde.le1@gmail.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>, Lee Jones <lee@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org,
	mfd@lists.linux.dev, Matthias Brugger <matthias.bgg@gmail.com>,
	devicetree@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	Stephen Boyd <sboyd@kernel.org>, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
Message-ID: <179745419063.362409.264546009774667661.robh@kernel.org>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>


On Mon, 07 Dec 2026 19:55:51 +0300, Alexander Letuchiy wrote:
> Document the register block of the MT6895 hardware voter (HWV), which
> the MT6895 clock controllers access through the mediatek,hardware-voter
> property.
> 
> On MT6895 the voter only collects clock votes; the power domains are
> switched directly through SCPSYS, so there is no power controller
> function to describe, unlike on MT8196.
> 
> Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

