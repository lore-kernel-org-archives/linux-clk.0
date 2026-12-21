Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881279;
	b=zHC779vJeYExMoGE/k87eCH+/sSlaG0pfKC0IJzTSRkaXCG7zhh71CLOQqH8/5rgkSGG
	 SIGjcuynJFe4cd+gGDAzraUWuge49zBGgH6UeNCsO1cce/SDaFtBrledHzHVOk12hLc6H
	 OpCrGAGRI2e5z1xC2x9bX1MPZ91E4oakfxHUsLnQvAg64ladOau96YSjrwUbJhb0jhs7i
	 KUsH+8neiwEAbm1xzw6SLVafy+speAou232JbV6DiXm5hBZJiWkqOAPLm6RXSkExXdiCm
	 JBkqrT3HzuXOg/a2btXuetKY5bpcOA1Y02mSj0cEqRThJ/BDcF2fQvsnPPAfE5MvRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l5Z6qJRauwEulqRSynn0zju6kRb4D0PY4HgJU0O20AY=;
	b=UrjX5joeof+SLuJkyGRR7uXvd0DFolc2irt5aRqkngvQ+IzUJtGNkXxm9gYVLy1MUXog
	 zhnqu1pulGkCo6CZPHF7upmN0/2IVKo7fgkmYb6b5mBhqU3nakswCZD5wOrhoGR3AUgs5
	 pqgtNZ1PwYpODDoAVG5TzxdmkTv73JnRL6I7DENQYsCU6n+LDnd8tHDFeSpB4BqdYRfTx
	 qH854Has5WMas8QY996Qixtxc7tcTSrQ5cM5DhpnVkE/newpdoZvjd3sQTQvY7H7k/c3u
	 SfKFbCW/EWufq36r7s8K6ARnKl/5K/CF0Ir01k/ShOeu5WNkayEj5cx8eVfpzBLKBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJlNllOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1488606A31A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 19:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJlNllOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BCA1F000D9;
	Mon, 21 Dec 2026 19:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881278;
	bh=l5Z6qJRauwEulqRSynn0zju6kRb4D0PY4HgJU0O20AY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SJlNllOGyad7XTBYq6OSOvKTC5oZhtwzz9GG7lFmok0a+URJJV1WPN7NjvEy3pqhE
	 t57wBF8wX8K5VnRLe32w5nkvChYk7ZlTkzkcnh3d/vZ1P42zU9vUpaPtuUqvSbrNpi
	 /fLmD5ZZEfhFWL0QBw3E8qjsMCzqoc5qWFLMS5vLyCMyHZBVWpimPXGGLmn0r7rm5r
	 ZduQDuRObSmOAGL5S1QN+YF7LIfGZTNrKYK+ScxFV0mLzMjaTfgDijFe8B9TPN3z6x
	 MAEqCIckwSlvkbrL6YuP8wMLOLHDQAEWfP7o9sWrV6aPzNdxy4wlfVMfs+QNWAH6r9
	 J5e2cbPJEphmw==
Message-ID: <sashiko-outbox-282865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: qcom: gcc-msm8917: fix stuck venus0_core0
 clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261221-b4-gcc-msm8917-venus-clks-v1-2-3ce1fb96cab8@proton.me>
References: <20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me>
 <20261221-b4-gcc-msm8917-venus-clks-v1-2-3ce1fb96cab8@proton.me>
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
Date: Mon, 21 Dec 2026 19:27:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: gcc-msm8917: missing Fixes: trailer on bug-fix commit
--

commit 845e947edb3d90759fdeaf123a24afaa22289d4a
Author: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining.org>

> clk: qcom: gcc-msm8917: fix stuck venus0_core0 clock
>
> This clock can't be enable with VENUS_CORE0 GDSC turned off. But that
> GDSC is under HW control so it can be turned off at any moment.
> Instead of checking the dependent clock we can just vote for it to
> enable later when GDSC gets turned on.
>
> Signed-off-by: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining=
.org>
> Tested-by: Devon Openheim <devopenm@proton.me>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes the halt check for gcc_venus0_core0_vcodec0_clk introduced in
the initial driver.  Should this include:

  Fixes: 33cc27a47d3a ("clk: qcom: Add global clock controller driver for M=
SM8917")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-gcc-msm=
8917-venus-clks-v1-0-3ce1fb96cab8@proton.me?part=3D2
