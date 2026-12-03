Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305175;
	b=fn/8Y7bVEXZ+S9qzgp3iMWq5gd5RU/rumkCslrDtCCTXXu6O5kCW2k+aO6TU1I3REzGt
	 E4ODwOF+DsmICHwUb4hiOjRZ8GRYdxFI5DpBjPLUK9Ks0K5lCybhD8hQyup9IxlvhBwAe
	 sczOMvWnr2bon8wmcyRu8RG5gN5WeXwYgvMgeeIaUM8FX6cPiPzHaaeuYsvbZem0rS3Xu
	 3c6RQW1KuegUgNZkSftR78b3yuAqKThcoIalKscEAKah937Vdb8HX7Gav57s8xOt5HxMY
	 Z+iBwIwxr+rEF4Okewpi93ZrCAM7+l0l1jrHVrOstLviFTJJduekKHEQP/AHeNpKdIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305175;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=X5fFDNYDZgqn+Ql7Dwntr1wewXYHHfBaFse00rl+kSU=;
	b=lo7ljOBlaJhMk9Zz6MJqfCr/uNu3mAvaw5qh2IsAKHOYlXLF1WO+dsrpdddWhw+pbYrx
	 QFT+B6viCWvJbAhtTnLTLq3ri11oq/2BNuc/Qa3h4l4OiToGixAqbeF8FTzg30lNNcbSd
	 50wzmvn+JpC4oAflQ0xIQOcMJmyChMCyQaZR9wLDOZiv5JPlGWB81AXeJ3fugnyvoHHYF
	 UkOOkCfD880svmLnf8/A/tRKyAMPIqG0BqKlOd24LHEWOGPZESaUeHMPv8hMDgwVI4Mjk
	 gXiDO64mog8YSaMTJcYQ/RTnmw3MGHFaplwhE0aFy1jcJAu0q920R7k/UiWvhRgpFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nre2fqmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6654A606A330;
	Thu,  3 Dec 2026 13:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nre2fqmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428601F0089C;
	Thu,  3 Dec 2026 13:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305175;
	bh=X5fFDNYDZgqn+Ql7Dwntr1wewXYHHfBaFse00rl+kSU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nre2fqmciaIULFeyhStycQvmsQmUWlouLsrwttERjnuu5MK1m8HlcYNOqWWoXHs2m
	 G0ujatAxVyD/Pu1ukVduai24VfInB7MihG2RL5pJVQy1sTaP9wO1WOuPaU/R/T2Jr+
	 JyYmZnv3JF+3LLidV8cXEKXghYKK4bTkTZ0f4QK6Z33oKezCjd7LtncKB6gXkneSOT
	 j0nepYgbIdsS2YIi6PT8BEK7FDIrvZaFs7Gc4dPO5xhrTw3B+RxuDVAS8SCDQMswvL
	 TgoBgBl2T63VBywM/oaOuV2PIIRRqr7xT+t063opo+DzYHbNUdYz20Y0ZM5+dF3ymK
	 JMnu/NGxCbYQw==
From: Chen-Yu Tsai <wens@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, 
 Herman verschooten <Herman@octarion.eu>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120153723.85232-1-Herman@octarion.eu>
References: <20261120153723.85232-1-Herman@octarion.eu>
Subject: Re: [PATCH] clk: sunxi-ng: sun6i-a31: Fix LCD CH0 and IEP clock
 mux widths
Message-Id: <179630517303.293011.10759747922343182085.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:33 +0800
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
X-Mailer: b4 0.14.2

On Fri, 20 Nov 2026 16:37:23 +0100, Herman verschooten wrote:
> The source select fields of the LCD0/LCD1 CH0 clocks and the IEP DRC0,
> DRC1, DEU0 and DEU1 clocks are 3 bits wide (bits 26:24), like those of
> the BE, FE and MP clocks, but they are described as 2 bits wide. The LCD
> CH0 clocks have 5 possible parents and the IEP clocks 6 (the same
> de_parents as BE/FE/MP), so pll-mipi, pll9 and pll10 can never be
> selected. Worse, if the bootloader left bit 26 set, Linux keeps it when
> it reparents these clocks, and the register ends up selecting a
> different or reserved source.
> 
> [...]

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: sun6i-a31: Fix LCD CH0 and IEP clock mux widths
      https://git.kernel.org/sunxi/linux/c/9c0935a57706

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

