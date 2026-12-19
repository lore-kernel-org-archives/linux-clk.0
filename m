Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695510;
	b=aQBGdVpKHn7c+xIO3XLwbUAh27R+JF8XSWCJ4ru0bYJt53GW7EhxeQ5Q9vx5ZLwJRVZp
	 j+0KMRUhLXpoaIkhGLDL7d+2mkd+vSng8e9tLcByYPocyREdABYmsnKqgbrB27Z7fIWY/
	 ADp+qYdGD1oKiHT7LAc1TKnELL9h5fBY4eVgQCKYcDaNWt+N+/oA7dSONEDnzFB2Mp3ec
	 m9vThJq+BhhxUCg3S4ORDuRir4j4ZGlWjYpzk+rLMgrNfNf19gmYt4/NfAaLtCt+Ouwsv
	 5KPU8gjcgm3CT1d3WL98iEZQaZr6IhDH46XxbeVF6X58avMdwY1VKgivO+BnhQHLk8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uO3eMXht5XpjOo3x6UFwxXLb31cEuEc32m4SOZR6Azs=;
	b=Rvz96p7iLehHE5reL+4Y2vqNYrzHO1z0GRvccztW+cV96sY1lKkk/0am5fit9OCp/T/B
	 d+tKrlYWvX7P7D92l1ZFDlphUQN+0SDeLNanUPYKYpPGZWhiSYkwfqCUsHS7Dbll/tjxa
	 R5pSyZIkyVHDlQK1d3L96TdIiSbFu1091pSSePY5eeoik6eeDPkSCo2pawgxtlp3wcjRd
	 PMpPVkSDwc7AnY65T5YAO+koqkoa64CB9PyoFrTn53N/Wx389LLVqJAceqtOM3oQB2kdo
	 mt9WLZpQPSdrxpsc0zVgWztRW3WsqMyduSz3dD9SkT3RZDQ/QjpqoTvU1eRhMSwm12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7XXiqJJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BC7606A332;
	Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7XXiqJJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491B21F000DA;
	Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695509;
	bh=uO3eMXht5XpjOo3x6UFwxXLb31cEuEc32m4SOZR6Azs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X7XXiqJJlUuCUN4EJbzzUK7IAynru7sRUH1YkE5pUvY7XAiHEo4CD5cya1mlOlWn8
	 ri1meMwGSqPoz2M+sAZWnb1/JTIkSlWp5IbAgZx+82kIRwajsoa4E0PY68p0VhTnbu
	 keoE+W6CnyTpBWN3A8CffgQvEaiMEwe3lTIQ+vqZz9nJPKMMhj6uCBfM+gSlWNfzIA
	 sTn6asTbCkq7R15PFqfPNbumhHPgPXutwsxBZ0TzazkP0fBdKikLMKv7KCoq6HP7m3
	 6aZjhiiJjsueyNWAI3ibxFH6dGFWYO8wOSsaxE9/6eCSd5/HfMaUesGz0WVvmbs842
	 7JhlY2eIY1xHg==
Date: Sat, 19 Dec 2026 16:51:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Stephen Boyd <sboyd@kernel.org>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, linux-renesas-soc@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-clk@vger.kernel.org, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	linux-media@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH 2/7] media: dt-bindings: renesas,rzg2l-csi2: Document
 Renesas RZ/G3L CSI-2 block
Message-ID: <20261219-predictable-diamond-shrimp-b0a9e5@quoll>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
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
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>


On Wed, 16 Dec 2026 11:42:07 +0000, Diogo Ivo wrote:
> Document the CSI-2 IP block found on the RZ/G3L SoC. This block is
> similar to the one found in RZ/G2L platforms but requires a different
> set of timing values for the D-PHY block, supports higher maximum width
> and height in comparison to the RZ/G2L, only supports up to 2 data lanes
> and does not have the CSIDPHYSKW0 register.
> 
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../bindings/media/renesas,rzg2l-csi2.yaml         | 23 +++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




