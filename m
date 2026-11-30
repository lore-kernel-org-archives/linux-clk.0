Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054450;
	b=U21EQQPWf/frfv7klh9iR3trQv08Q4dN3TBQnzX+jUq7E7212rCIAK0a/s5TzYk4P97Q
	 JcgitA6zdj0bG8RDRXzzkHleqFxo+3g3b8t32ipG/CyT6sW/7IQGjq5MYDap8NM6eBWbT
	 DsgX16GkTR1KCT1ICqD4KG/AhlJjLUFylqJ4LkuOsvNBM6mM0LDBMTNYcv7paOHFwJIsN
	 ynV0TS83DG5XtOwffsOAZxjKQABcf0vd2sehyp04vi3Pf5mcbBsvERkgQ62md3x8RFbNm
	 lnGKwSqyDWoadxqqUfl5UHi3aCD3bDPSgUJ47NbNmpTGdUaqBjsme4G6gc8WMG8gBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054450;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=s0AKTdJpDG0q0zWX9H5NR3KRQ5Jnjmuf7r/Pcx5Zwxc=;
	b=BphyeZkkWrlGh2bQqHD4NX4y80jkQva86r1Ze0g583PSnF09Esv8lKpsvd/JVMM7iaKt
	 0RiXU5QI0QRlQ0Ke6OeSsb8HuyZ0JVYWD+bGjxQi6Ix9pFaxUrT1KfATIw/QJUS18y5b4
	 OscMEvA0rS+qLEw/vkF1/MpLlICQ0qk69s76NRgtwinhJz4M1NhNZfMiSI/RH9CwqA9Vu
	 GVdq7ET72nIhQfWfsk+mNbmZHbMilKtdUbEMKw/IK/r5BWeHzhkgyY1TZIE0iW23MWSZu
	 +cJPdPmjrR4juwPht2vnH1g44ujuYpU3bT3VHuiJR0oP2Jw2YyrLSSwotC9CVro1uhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQYy+FX5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772FE606A31C;
	Mon, 30 Nov 2026 16:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQYy+FX5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308A61F000C1;
	Mon, 30 Nov 2026 16:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054450;
	bh=s0AKTdJpDG0q0zWX9H5NR3KRQ5Jnjmuf7r/Pcx5Zwxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VQYy+FX5INVQfN4tryCLSDDDxXhrPCZaWKQTNZNhaDRGHHVSlFXxCtw8w2btZ+iLg
	 0Clo6rn5l/6XGJOxT3QhAzYy9hqCv2pZAORiJxwU1q/0vS/3xnCIGzs5dKkNe6vlxI
	 eHqMHl8FZlOFSascDzZl3aULzmFe453hfbN1YsIn5n/4J/noL6PWvESf+u68ugLuiV
	 ltrYACaXHRYTtv9SVhSP6XCGu8gKnYGNSfq1bHZosKNuYC7k8obGLBrypYoTlzMdM9
	 BzWhEac57DCX9336dBhNmdTn9VbL0fr06XwJtfYqrkg7qnRGkKqRsTgh/Tst9WgFD9
	 pJSv5exWExT8Q==
Date: Mon, 30 Nov 2026 11:00:48 -0500
From: Brian Masney <masneyb@kernel.org>
To: Yixun Lan <dlan@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-clk@vger.kernel.org,
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] clk: spacemit: Updates for v7.5
Message-ID: <aw2dsMThVEsIAlaP@x1g10>
References: <20261130105353-GKA66602@kernel.org>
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
In-Reply-To: <20261130105353-GKA66602@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Mon, Nov 30, 2026 at 10:53:53AM +0000, Yixun Lan wrote:
> Hi Brian,
> 
>    Please pull SpacemiT's clock changes for v7.5. It adds support
> for registering pmdomain auxiliary driver via spacemit ccu framework.
> 
> Yixun Lan
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git/ tags/spacemit-clk-for-7.5-1
> 
> for you to fetch changes up to a2aa2b526090cad0199bda2fcf713f25cb15dd18:
> 
>   clk: spacemit: register pm domain auxiliary driver (2026-11-18 22:22:01 +0000)
> 
> ----------------------------------------------------------------
> RISC-V SpacemiT clock changes for 7.5
> 
> - Support register aux power domain driver
> 
> ----------------------------------------------------------------
> Yixun Lan (2):
>       clk: spacemit: rename to generic ccu aux register function
>       clk: spacemit: register pm domain auxiliary driver

Pulled into clk-next

Brian
