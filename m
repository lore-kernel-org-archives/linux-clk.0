Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711206;
	b=O780ZrB/wky8p7gILt6BsVGpSWYkKtM5x9wc/8yQBuPE5Gt5ydTSmIsu5xpthzIYZIaw
	 7Oq0CymjlXfMkXp0mioG7dK4lQRSQFajt44u4UNB+YhkXeP5S3m/EgDGguTK/JGcXklOV
	 0pGriOUYPj6MXoT9Ed4Se7lM+SGgS3/AjF5RlPSZb6ixTa9LyBeNrNrB18oC3joIy13ih
	 4z8DPcX7vehFQdFP9zNKmvFVURQqr2gCWLDd2p0TDlGms28naGaUcCnbHXOAxLTdVsgF7
	 Qr82qaGeNG+Wx648LFOEX3cvolwR1VTQmRW4o5OkYylKP7cE3WHfN9IJnZ9d5l4fzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/oi8dqzB1/HL/oOGE27zD71XfzYp718w02phptBsOCA=;
	b=qtyPYALboCIht+9STA+EYAA+xR+WInPoGkhh9tjHSp4MiuG4KihJh7nnrBuV0o0M9MXx
	 rGA7bGf+meQxU1QsEtnJPd3KK9T8ZdZlX9e/iYKEdvhi5jMT5K99tA/A7/GCMTKYtYmgF
	 qg0Iok7nYsAcocX+8s2GKEy9htI1llSug5nDlrgDZoVDx2Obd8joVdKWxIep/B0xFQQgX
	 vfcnYFReeRn6T862vaUg8h4Ie7W6L5PRbzyMD6KpYYg3zVJQmGs3Zii253WE9BmJuq4Y8
	 bdES3mrSl03dW5P6W2/W5npHV+WKDihJWhcnTlw9xJbfZrSVvDjOcO5BVodqOhzC7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlbmrCpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB3F606A686
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 10:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlbmrCpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797EF1F000DA;
	Thu, 31 Dec 2026 10:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711206;
	bh=/oi8dqzB1/HL/oOGE27zD71XfzYp718w02phptBsOCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XlbmrCpPUj7F1OCpfqAi2pMHYXOZ5Iuts9E47hPGrEkxFGsCZ3m0v3aounnUsr75N
	 Thzpy4uGCfb/Cua7/b29WBXWtjGfd4zQCX+yCDoiE+fOKHHxO9WzVtrz6eic/D7FR7
	 ljJGktfUOL0ZB8dTfMrlnSjfnusBSuMdhVKLMcZypuysQdOsWpynN1brOjbLNLzs+2
	 HoSTTJaDj3VkD3Jis8K7e9QCbhVDL4i3SGnF1sVZi6dMeC/5sMxgkjU5pRGgoVDgs9
	 z8cFdMAOv7XLbi6f8GH451lWA49HrQkpAtwn6/7EmOaJJie6BOwiz5dvAOJmF6D2nE
	 Y8OOUskCb9Y1g==
Message-ID: <sashiko-outbox-293836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] clk: rockchip: don't ask a fractional divider
 for more than its input rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Giulio Benetti" <giulio.benetti@benettiengineering.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261231094737.1916649-2-giulio.benetti@benettiengineering.com>
References: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
 <20261231094737.1916649-2-giulio.benetti@benettiengineering.com>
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
Date: Thu, 31 Dec 2026 10:00:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: rockchip: Fixes tag cites 5d890c2df900 instead of
  d13501a2bedf
--

commit 1b8356fba1c9697b01232d2e8e75219e5e45a757
Author: Giulio Benetti <giulio.benetti@benettiengineering.com>

> clk: rockchip: don't ask a fractional divider for more than its input rate
>
> When the requested rate is higher than the input rate of the fractional
> divider, "*parent_rate / rate - 1" in
> clk_fractional_divider_general_approximation() wraps around. The rate is
> then shifted by 48 bits on 64-bit and the result is a divider of 65535/1.
>
> This happens for example when a UART asks for 48 MHz while its divider is
> fed by the 24 MHz crystal.
>
> Use the input rate in that case, it is the highest rate the divider can
> give.
>
> Fixes: 5d890c2df900 ("clk: rockchip: add special approximation to fix up =
fractional clk's jitter")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

[Severity: Low]
Should the Fixes tag point to d13501a2bedf ("clk: fractional-divider: check
parent rate only if flag is set") instead?

At 5d890c2df900 ("clk: rockchip: add special approximation to fix up
fractional clk's jitter"), clk_fd_round_rate() returned *parent_rate whenev=
er
rate >=3D *parent_rate, so rockchip_fractional_approximation() could not be
reached with rate > *parent_rate.

That guard was relaxed for CLK_SET_RATE_PARENT clocks in d13501a2bedf ("clk:
fractional-divider: check parent rate only if flag is set"), which first
allowed rate > *parent_rate to reach rockchip_fractional_approximation() and
wrap *parent_rate / rate - 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094737.1916=
649-1-giulio.benetti@benettiengineering.com?part=3D1
