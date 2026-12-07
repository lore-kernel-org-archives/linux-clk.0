Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684735;
	b=maYhIjqhtdyqL3wE4RCYTPm+OfreV+01sIYSdWNX7ZetnW++EWsRNBshwTu/RIdqyQF/
	 BOGkwJEc3b/JC8moJPHm5j7Ua/wHP5fK2w8ZBvmDWOwoJCSVOKgLblfsULjSKSF/p0krm
	 kosf2OttDUiC3S4eJZqJomXgQ5h6GKD7bwa0TNJenT4kTmHzjQgRbrPaa5MBrbWtTOQ18
	 goNrwGVMentLXPsTEMuF71wVAC4Prf2GNenlb2ueTQx2oPj1nixQKNjY41Ksg3xZdzUfI
	 FCqV+5XUhuHD8ubgJZEM1WomhhivCuzvtc27gqsKktfuSAuKba7i5WuCHllzI36accA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684735;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BgqtSrCUCeBSZz913TQl+UtZ68tlYT8g7HH6qxxww14=;
	b=aZJ+NH1hL1O9t6/45QqmmKJsqWsrJGzvAx+gx3nnLQWQ1VUh/Eazdd7/41YZZz3hod6F
	 SFibMfLJpOHT/Zf9hcYaSq4j+yuYIe+mONNmVVSHzE0Hfvx9cc/7psT4Ww/Dw8f0eyn7K
	 fI1ELmbJ7uBM4bhBaVzS5e21SkskXIwdd9jhPtqxvyj0PCOr0r/A2lMfNOml2nE0izixB
	 4bfWvV2D8keORG5kXGVAAdx0CcD/r4B/4E76d1xNuMItcx+k0EcMwLC6JV0jXlhBTbJHx
	 Ni9iLX+UH+zxfT60m+6GW26/HyWh5B3xjA8gIzrROEHzAd95jZMlzpoPvI9uJRFSf4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOXe354P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8916606A31D;
	Mon,  7 Dec 2026 23:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOXe354P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7593E1F00936;
	Mon,  7 Dec 2026 23:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684735;
	bh=BgqtSrCUCeBSZz913TQl+UtZ68tlYT8g7HH6qxxww14=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SOXe354PQGhjrNxGuy+A67rH+JgUAqmxFcvkZrHNsNXZGMELY0qvSIJ4YbF9Z4Xd5
	 ryb1db/EikL3K8bntpgmwZwzsPyVakPYrlCEEuH7FFXJqTY9uu2XyJxya/BJglMnKC
	 +1xfffsFm2oj6YT/S76VHDGxx9l4goDpTHGLDlWU3/BlP5Zqe3hLyCFrFDwOMoRsHq
	 j7N9u2PZHIy8MnLkHQWvf27ircnHplJ0/3X2B0ufPuDz9v4QwN/cU2pp9DuMOJcj/E
	 JYdbFR/ORrrLdX1Fah7qIL0sIDyYSs112oMihAggvITeiUKxVDX5haZtzgibi4pRFM
	 xitHH20FydGOg==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: linux-clk@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
References: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
Subject: Re: [PATCH v2 0/2] clk: stm32mp13: remove LSE from the RNG1 kernel
 clock sources
Message-Id: <179668461323.43109.1027195831906972830.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:03:33 -0500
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
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=924; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=9o/1wQR7cDi9qkfiDFVyeELlEyW3YW0nD3ydkmmUlt0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFrXcJ7nnxbFO+sPrOV4e2/BS4umKO5IIm41LFE4tkP
 xQ0TPrs3FHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBESuYy/PeY9yihbsolj1Du
 592OF+8Ihz2d6HR7klqB11xHPhb79A8M/5Rb0i+oak6R+nu6ZClD40TDuZp3J89cklda9muZJLO
 1NhcA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Wed, 02 Dec 2026 16:54:23 +0100, Gabriel Fernandez wrote:
> clk: stm32mp13: remove LSE from the RNG1 kernel clock sources
> 
> On STM32MP13 silicon cut 1.1, the value 0b10 of the RNG1SRC field of
> RCC_RNG1CKSELR is reserved: LSE can no longer be selected as the RNG1
> kernel clock source.
> 
> The clock framework assumes that the parent index is the value of the
> mux selector field, so the LSE entry can't simply be dropped from the
> parent list: ck_lsi, which is encoded as 0b11, would then end up at
> index 2 and the driver would write the reserved value 0b10 to select it.
> 
> [...]

Applied, thanks!

[1/2] clk: stm32: add support for a parent table in the muxes
      https://git.kernel.org/clk/linux/c/5177cda2f6d0
[2/2] clk: stm32mp13: remove LSE from the RNG1 clock sources
      https://git.kernel.org/clk/linux/c/5557be0d824e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

