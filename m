Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105995;
	b=DzYV0YcMM/ezCESoir5WKMEYl2tAZt6hU/DsE5EVd9IVkPgXJQI6cCUCDyAHGuiDF67C
	 1kAojMjioSXn6Hffnzh4A+opJo5QqaJsXExUJcksWQVV/zpxnURnOpwW+dL0Ike9kdRny
	 mDmCcYxdMC6UqNviyifnvQkHTdentdazClLJ///jERsr6j3UuBGz+FjfoxZFVdjl5sTXn
	 SwyjFFQA0haoldxUnVaX/kv+KVrl9ddbynTrFkNnbQTxmUGC6G2vc2iSyWMkjGbWOVyfZ
	 S6FXNib4/p69pizwE+Bm8RiiI/pqXEMGaMubdoWhStLfPYp7EWBEmDX6J6x/33Mc07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=268++5hWizpdKld3tgMp8p7Aq4gGz1iEkdcJBF9tEmA=;
	b=fZHbWV8QL62egKjkVJtANNLCTJGxhbLgO0gWJPPdlySBzsnWzbBmFJJClgYPZOBc3nYo
	 d4AE+ig5umR0vQVEN5FdwPTfrH+KfCGeqy4zYOX29AuhRFZCRxfnOxNW+kiGaTZf0+kVG
	 B1eYELRoDLs1MpH1k5ZLiJGsdCEpX3NYDmDBMlP0ul18Il1WD50/27khzEBNFjRIvbhfi
	 Ka+loOssQkLClRrjZ2ZDTakzmVdzbIpO2T//SyDZnq2KoerrBZxVS85LJU1pozZiLtyGk
	 nh223bI0JruprNkD618PjgzKjSWyRah4EnT2BeOigxcVuklEfafwZDkcAoDDXyAkbmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPnkofiu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442E7606A31A;
	Sat, 12 Dec 2026 20:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPnkofiu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D661F01562;
	Sat, 12 Dec 2026 20:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105995;
	bh=268++5hWizpdKld3tgMp8p7Aq4gGz1iEkdcJBF9tEmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPnkofiu9Z9JL/PSKM4J23A11rskWZwRBCuKOFt0dJRvi3iKQZgGc6XErLEmSKPcb
	 7G+E3G1Vl7KfqbRClP/0tCh+VMwhgrUeK5ZF6AAQcuMJoEUw7NTXDEnNwwG/ZwvRly
	 h7QPEN6G1gY7BFzB23EPzYm1zc2+zYWV2/uv+dv+XLhuWLSYFeQJKPJZHotvH5mAC2
	 N12yBns6PddbXorMVLwnWAIsYM+XLLctyRNMdlpEVoy3HGxcWCXgid85giEkW0FolX
	 7Z6Anjf+jAcyHn1qFITc2ACEBKAFnQHngvF211QMDgNOEJCibDpl/npLR90cpu/6vK
	 QfmbJV/wRr23Q==
Message-ID: <sashiko-outbox-265978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: h616: Lower the GPU bypass clock to 300
 MHz
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261212-h616-gpu1-clk1-300mhz-v1-1-782d4541f7a7@gmail.com>
References: <20261212-h616-gpu1-clk1-300mhz-v1-1-782d4541f7a7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:06:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: sunxi-ng: missing Fixes tag for GPU bypass clock divider
  fix
--

commit 61dd7b357a238746546c97c57d187e9dd96471e1
Author: Arun Iyengar <aiyengar1990@gmail.com>

> clk: sunxi-ng: h616: Lower the GPU bypass clock to 300 MHz
>
> Chen-Yu Tsai pointed out that the GPU runs from GPU_CLK1 while the GPU
> PLL changes rate. GPU_CLK1 is 400 MHz, so on a switch between the 306
> and 336 MHz operating points queued in sunxi/dt-for-7.5 the GPU briefly
> runs at 400 MHz on 0.81 V, where that table allows at most 336 MHz.
> No failure from this was seen in testing.
>
> Set the GPU_CLK1 divider to 4, for 300 MHz, below the lowest point.
>
> Suggested-by: Chen-Yu Tsai <wens@kernel.org>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

[Severity: Low]
This fixes the GPU_CLK1 bypass divider configured for GPU PLL rate
changes.  Should this include:

  Fixes: eb963d7948ce ("clk: sunxi-ng: h616: Reparent GPU clock during freq=
uency changes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-h616-gpu1-=
clk1-300mhz-v1-1-782d4541f7a7@gmail.com?part=3D1
