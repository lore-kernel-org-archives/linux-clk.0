Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661275;
	b=v5jtgsINlMKv79Z+PXYP7qDjsldRsIWev8eiFJeAdVd6g7WrQ068RM/emskUyUr11qwM
	 gSWV/zDZvkJHmQfn712N1k62vKN/kF6f5UGFFY9UFyKLuUOxi99dHswHIpBnNshMFEnXa
	 HHkTR8Y0hGMwfs9f1KwdCHYrUEUKF104wyRu6vvtNhDT0PD1MEWzXm0LKuU5vnkos7hm/
	 Nr1jLai9Ab6k1kQJgaPcMvGNPjZKTdaOrjW15gizMEX1dC/Kz+HgKLG4bF2Clt/VoHrKo
	 V46qG+MDMae3p3LR8Zc7cFwTS3/H44+xUbomXd6PjoRX82skNdmzOkwrJilYifWtqFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=WC1F6VyDNFBWY5e2pSnHbKhTbdYvIU1efuHj2ToUsGk=;
	b=IBZrsK4PUYizUWQVVcmx2Dv4fis8SjQS5vzbqB1qnEZzKuIL+dY74P8Y1aid1+zmjmU6
	 u074/1rDfK4PSRVM/yM4aInnjkLMs/QGHPdHlIP88O+H8ZUyZWRGzRrMBRNBadLe2i4q4
	 wZpJMY4SvC9APtPuLwkDcpyKojbcpc4bYeccN+9FSIBL675Fnu+hFydGicg7XRIvTAQ49
	 UFEKlZ3T9YXm6YfB0ebONAua/ICn5NfRiUIImCGTb5j3FFu/VUZ0kj4bY7x6pJaYZKKqV
	 Mxp2BAtqxJKrA0vvHJfyu4+oUOSmp4XaK75eEQqtrNDnmGyRJuhtp0yT3DJ55Dgd86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V5ZHN/3R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82863606A31D;
	Mon,  7 Dec 2026 16:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5ZHN/3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1901F00936;
	Mon,  7 Dec 2026 16:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661275;
	bh=WC1F6VyDNFBWY5e2pSnHbKhTbdYvIU1efuHj2ToUsGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V5ZHN/3REOdQyLAXOCBBqU2VukTy/prQT5aFNa2c0sgXLgh/zwrOXA3eLQFcOFT2Y
	 YtyKefa/IRODfKL4ceodufLlCsXci6kkz7wwRH2uXp9VrxQPRb24ZDFz2+0Eoz5AeO
	 o8h/uvOqkoqaG9BdeS4Ti2Jca0vxKIfB8Tpq+okVY7zdx6RJscrNuFLKnXGM9+Z3K3
	 LqB7fmRvT4LCUnYEQi+f82arqq32+tMZXYT0y1z0qGBJh4MVavFpK7N2lm0NzErMUh
	 WuZ7Hftw41ErroGehuE0OsikelSc7I+04xwPN6P3et4HKzKdQ51dV8LTc4p+bt/m7l
	 6ayazyhlkbd4g==
Date: Mon, 7 Dec 2026 11:34:33 -0500
From: Brian Masney <masneyb@kernel.org>
To: Drew Fustini <fustini@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [GIT PULL] clk: thead: Updates for v7.5
Message-ID: <axbgGVlGCe4gdNnG@x1g10>
References: <axKEOQGIKtiFiYW1@thelio>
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
In-Reply-To: <axKEOQGIKtiFiYW1@thelio>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Fri, Dec 04, 2026 at 01:13:29AM -0800, Drew Fustini wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git tags/thead-clk-for-v7.5
> 
> for you to fetch changes up to 4f38d7bdaef4b1e2e0a6c69beab111fd2488b22e:
> 
>   clk: thead: th1520-ap: add support for MISC subsys clocks (2026-11-27 13:30:04 -0800)
> 
> ----------------------------------------------------------------
> T-HEAD clock changes for v7.5
> 
> Add the MISC subsystem clock controller of the TH1520 SoC:
> - Add the thead,th1520-clk-misc compatible and its clock IDs to the
>   binding
> - Add the USB clocks and the MMC/SD bus clocks to the th1520-ap driver
> 
> The binding change is shared with the T-HEAD device tree branch.
> 
> ----------------------------------------------------------------
> Icenowy Zheng (2):
>       dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
>       clk: thead: th1520-ap: add support for MISC subsys clocks
> 
>  .../bindings/clock/thead,th1520-clk-ap.yaml        |  5 +-
>  drivers/clk/thead/clk-th1520-ap.c                  | 64 ++++++++++++++++++++++
>  include/dt-bindings/clock/thead,th1520-clk-ap.h    | 10 ++++
>  3 files changed, 77 insertions(+), 2 deletions(-)

Pulled into clk-next

Brian
