Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055006;
	b=fFSx07kUuFmZd+r26AQQk/vP53UJWnOHcrvgpfuDx9f4UiemCLWgWsUkwt6Ua9YjWkVC
	 0WJPvO9RsUIUxp+cHMC/CjSQ+bAwZPM7gBQepm+jKDSLE6wda0P6UrR/71BMyzi7Pcvmb
	 mTE2pY9hbAKHPtEjKeJTYiQ5PMdW17ru2YJlgUQyaqZcBkWkUZMuakEzndqcVzk9EWLPB
	 qmoSy4Y6N4mvGY7rnIBmmr/slOiAxgZwYGDnHE4NHpJcEcpN7hFhxw6CUcxdokaFpAZ0O
	 UlOSe0JoO9wcLWEccMq5xegCPh0mzTV2FkC+2FiN7YbuMvQFvtimKhRjncRfxIHg0og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=47Wl+PhIR9IdnsGX/u67nUI6t8ehqQovmBrRDNyjCJA=;
	b=q355uenARtq05q7CK+iFzOBxqkRdN13jlosAkq4Mqyvqo8qtFK6iC+Kf8JayuyhPcr5A
	 zoXclZzEjg6ODjNG8d9yLXh6W5LUF6E0nCkGuy/W+/7QrrXucprpq439+KZ1zOlwLkROJ
	 aJ42GSbKMzPc0h2q7z9o6Kr5AJJL29TtuBcma1nImiIp8PZbAULtJdjKomtPE6qJeed6T
	 IsTNdzJEKyEaFkPM3azWVQrwPKzD4FKWkoLGcybMwTW/uaAbMHqrndDJeFy9pKROh7SB8
	 kwWRRKqqaV56Sa752snYicfBdUFFH/IBHqkVLakILISgc8ZtSDKpouK5fi8a1bPjM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bipHGv1S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A938606A31C;
	Mon, 30 Nov 2026 16:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bipHGv1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902311F000C1;
	Mon, 30 Nov 2026 16:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055005;
	bh=47Wl+PhIR9IdnsGX/u67nUI6t8ehqQovmBrRDNyjCJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bipHGv1SE6rxPpk75hL8qcPfiVZy7N2LK0N1zcJNbSYtLJv4ZHInXJwzVObicRM2n
	 Fil9pyfBDj9hW3SRLjTbR4JuOIrC937Okw4mK/+Hs3GlQsK90CrgUtfdxrcKkls/LK
	 u4O3kPt3ZwMu23QBdyNRGAj6cvZLko0mvrxFObbL4nx77tZ6Flb6DQk68HSL6p8WPC
	 bDdXOsk4zv2yizASpRxbvVI1iEjtu1W/X6zvF01HnFgxpdK1IeKrQanTTAOx2nb5a6
	 k89Zd5PxVaQbZKuSbmUCiDlCT9OZDnRnlOvpWlzDgF0/QkSzYVVLwLYRgHFit0J+ol
	 kvahBDhBDVoTA==
Date: Mon, 30 Nov 2026 11:10:03 -0500
From: Brian Masney <masneyb@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm clock fixes for v7.4
Message-ID: <aw2f2899fZRKVz1M@x1g10>
References: <20261126194442.8026-1-andersson@kernel.org>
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
In-Reply-To: <20261126194442.8026-1-andersson@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Thu, Nov 26, 2026 at 08:44:41PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-clk-fixes-for-7.4
> 
> for you to fetch changes up to 60521e4ff9e7f1b41758f387842d73667a7f0410:
> 
>   clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs (2026-11-07 18:13:36 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm clock fixes for v7.4
> 
> Fix Glymur GCC power domain handling for PCIe and USB.
> 
> - Use collapse voting for PCIe and PCIe PHY power domains shared with
>   other masters, including domains enabled by boot firmware.
> - Retain USB and USB PHY power domains to preserve configuration and
>   fix USB host controller resume from suspend.
> 
> ----------------------------------------------------------------
> Jagadeesh Kona (1):
>       clk: qcom: gcc-glymur: Use PWRSTS_RET_ON flag for USB GDSCs
> 
> Taniya Das (1):
>       clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs
> 
>  drivers/clk/qcom/gcc-glymur.c | 46 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 36 insertions(+), 10 deletions(-)

Pulled into clk-fixes.

I'll send these to Linus today.

Brian
