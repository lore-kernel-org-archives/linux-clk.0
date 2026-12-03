Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317013;
	b=Q5hQ8lPeCLlfgGzNcm7Rphh9vGKR+JeRuOEPPQDy+Qz/U+3DastiwQRpvNqqnD9BW1yB
	 Tel00g1gF/AZlhY+FBSnvXWjsKAFGOdgjrOb1TlNctshK36rqk7X+kYqZDxfzMI03V7b9
	 5KwwWLw9z8XnVIidfP06V8nmbueNAuVSUpe14rPm+X11G9TjiUT6DhS/VeyVHXYHexe3R
	 PsOwGofdu1lh31uxAHgQP+h48UVA8I9W6PHr6F0r/gbdIEeAloFj2O4OEuTntU7Aw0gXG
	 qbLbKBHTrgOwjs+Sd3P8GLkbYi0rQMthbj0M/3vXrYdSPr5FZI4GIvlgVaZODKLJS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317013;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eUnGNvIA0ZL8686aKW0JLMqVbzX826B9beUWf26dEcg=;
	b=dhJeCMZzgodhvgWpSwFYq7CIUtwsDdzJ2oENBH+Xos6lo6BBE4HAQUIOnph2zOJTLwgi
	 y52OFojBM8E4yiNy61+VQThD76FHxvDkZZEZSCKYrzxEI8rvjkd1th1OITIxsw24xtpDn
	 QLsGcO4jS+nvJbLkoKjMvuGzPMajowVhLAQ2fFysl3H7Ds0wD7okd6q+v2SmB1Hcg8Kbn
	 eqeoudY37bvuxl9R4uV140ICvGyVXxY1kFWFIGamJvJLcyTMGOsCwMRmGkg0Dq6JVf4DO
	 bBdcoqovaVGV7trD+I8gG9dM/nG0inIryc68GMPTLUWszmz9P1YqKddkgYUuZm0DzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GESnNNZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5B3606A32C;
	Thu,  3 Dec 2026 16:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GESnNNZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB1E1F0089F;
	Thu,  3 Dec 2026 16:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317012;
	bh=eUnGNvIA0ZL8686aKW0JLMqVbzX826B9beUWf26dEcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GESnNNZ7s2zSlT9PHu9fRCCN+kjX9OL6mQdKzCrZ1SeK+5i2/ont2aLOC/DsBfJRo
	 RxC84xyur2pvS9hO5dD/ESUC/OXuKZgC/TxaVnTVddOdlzC/o6OkJGETdABrUqOJMo
	 3ErVr1xwoiGkKLFc5tqcMN9H7L9DX/Z8Ea5Sz0RdKbYVTWAvRXizE7YrX5ragY4Ndr
	 eVTF8+rdFaAwCz16sS+H6QvAqcCX/p959sPxlziTyiGZ3BcohCmI0osdTmsS65EK9B
	 3wtWBjVodqk6LqiuXj/DLMmfx4FIpC4xQFgjMvqTKvuNbo7Z/JdwcxfAG4huKakH4i
	 i8vwrhwBRIxxA==
Date: Thu, 3 Dec 2026 10:56:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>,
	linux-clk@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Stephen Boyd <sboyd@kernel.org>, devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v6 2/6] dt-bindings: soc: Add Cortina Systems CS7542
 global controls
Message-ID: <179631700968.3479928.13263371376572551107.robh@kernel.org>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-2-553dc4c01460@gmail.com>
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
In-Reply-To: <20261129-cs7542-syscon-v6-2-553dc4c01460@gmail.com>


On Sun, 29 Nov 2026 15:00:51 +0300, Fil Dunsky wrote:
> Describe the syscon containing the CS7542 boot straps, clocks, resets
> and pin multiplexer, including a complete example of its child node.
> Define the clock gates and individual reset lines used by consumers.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../soc/cortina/cortina,cs7542-syscon.yaml         | 76 ++++++++++++++++++++++
>  include/dt-bindings/clock/cortina,cs7542-clock.h   | 13 ++++
>  include/dt-bindings/reset/cortina,cs7542-reset.h   | 18 +++++
>  3 files changed, 107 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

