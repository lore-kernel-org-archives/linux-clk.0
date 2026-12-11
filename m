Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998789;
	b=tyFl5JrYCfnD3ad42HL3x4S+5A/IfYDM96AthcySGW1FIJFScxMNLO8dSCV1Vqj+NC4/
	 MOhYBhFZQEDkXyOjAq7lOnsBrBK5Mp9Vi3Q0C0VyZQqyeNFifjBs/JKmtBzTmTnVQ6nbS
	 jUOIkrrr6uxy2GnmoGWc+oEkY/ClzO4XTUPNs61jgzg49rnOUpJ0gTVpg968J4sgdKaaD
	 L6657Z3Mojp6EOemsGODJFi/sTGSMVa/MAbj5pK5OrKF88NSe2bA77q23hvAmPaTuwIzi
	 gCapbhk7xWGeXtT6L/x3KdV/gV7K62JLXddlENj+C7Wfk9A/13xmJUv3pHPAudNEskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998789;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=uc1mChMdR5guaSaSDO83ljwZCOcZvoVQFigVXj7GQoA=;
	b=qjtwaETAx8FH5VdH7ZCc0QyjO41BFVzcQnVL0hCJvbGitJ8xNedz8skpW386Z2M4UjCE
	 LBu5TAv6XYa/B0NiAxD1N729E5gS0i/7NZ8pDAlv5NtmxRV6B41wTy+FYzpfmN4Lp9TWv
	 0KoaFDglRvgikBNevcsoUuqYDUfEPrv1j3Czxuvt5Fqcq5BMEbZ6Uo8Hbdi+IE9ujH5fE
	 oG4XSwz+UV/MtXGT1CdnaQXsqqtX50lY6TbWEYjHaPtMj3LFMs7+deyKl3DxI4gWZKQqd
	 AGSFqT6zlTXtv4wA6//16+8Yk4tyt7Gj0bVxHqRuyXT5ZRvpdw45nKPX35zeeMJwiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvTOkSma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49647606A31A;
	Fri, 11 Dec 2026 14:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvTOkSma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BD51F0093B;
	Fri, 11 Dec 2026 14:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998788;
	bh=uc1mChMdR5guaSaSDO83ljwZCOcZvoVQFigVXj7GQoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PvTOkSmaTQyBYmlCqonmzZW2mo7l83n8xUlKy7CqcNGBaBrUWoVgXfnXiTg08TsjL
	 78p3aNgGTyzUDeeOcBqEE+XDs467gZoSA5Al8Tb3rO1gUFMT5sy4+umtY7MiMKNO91
	 oS2IlDuE/8tyMxwfLd5kVg3Leuu0WAecxlpQc9Hxdtza1YSLkEVbXwtzqJxYXzFequ
	 gu7nubIRJq2Vi8KU/voSxCG6HqbhMoT8J2jCMW4YN0UoXtZGvBAA1pVjma2MoalAyn
	 PTirNff9PiGZPm5f2V3xBDaa/wvCxfmuH3nVZtiv/l1NQghdZnBYptPUFuTOhasaAV
	 uetGmWZtlhbXg==
Date: Fri, 11 Dec 2026 09:19:46 -0500
From: Brian Masney <masneyb@kernel.org>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, imx@lists.linux.dev,
	NXP Linux Team <linux-imx@nxp.com>, linux-clk@vger.kernel.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: Re: [GIT PULL] clk: imx: Updates for v7.5
Message-ID: <axwGguGWPXwiGaNd@x1g10>
References: <20261211103238.1888385-1-abel.vesa@oss.qualcomm.com>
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
In-Reply-To: <20261211103238.1888385-1-abel.vesa@oss.qualcomm.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Fri, Dec 11, 2026 at 12:32:38PM +0200, Abel Vesa wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/abelvesa/linux.git/ tags/clk-imx-7.5
> 
> for you to fetch changes up to ef22a96a4d7de7d67e91a766f1b47b40f25b1f57:
> 
>   clk: imx: imx8ulp: select REGMAP_MMIO (2026-12-05 23:58:51 +0200)
> 
> ----------------------------------------------------------------
> i.MX clock changes for 7.5
> 
> - Harden the i.MX8QXP LPCG clock-indices parsing: reject duplicate
>   indices, prevent a stack overflow when too many indices are given,
>   and return an error if the parent names cannot be read.
> - Fix a potential integer overflow in the PLL14xx rate calculation.
> - Select REGMAP_MMIO for the i.MX8ULP clock driver.
> 
> ----------------------------------------------------------------
> Abel Vesa (3):
>       clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
>       clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
>       clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read
> 
> Florin Pavelescu (1):
>       clk: imx: pll14xx: Fix potential integer overflow
> 
> Pengpeng Hou (1):
>       clk: imx: imx8ulp: select REGMAP_MMIO
> 
>  drivers/clk/imx/Kconfig            |  1 +
>  drivers/clk/imx/clk-imx8qxp-lpcg.c | 20 +++++++++++++++++++-
>  drivers/clk/imx/clk-pll14xx.c      |  2 +-
>  3 files changed, 21 insertions(+), 2 deletions(-)

Pulled into clk-next

Brian
