Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545381;
	b=cbyZlJtXgl3PKFUf85sIt1v9yO04575GX1L4Iok11OdtcPejmKCZXeYQ3UHY46598/od
	 OnP9TMbemRlhEOyXFVsdQX9nQWgFJQ1CWYh/85IgT35vwdcOA4eBaBH+HiRxN/VGZh+26
	 xxv2MGlyBg7gvOu/dxne+F1cnFvkQE8AXYJa3mRsTlTF8xMTOyg3+3UFHu1XWDsJDWleQ
	 zI2CN59zxK4wv34MvSpHWy94TZp4nyUTCGRq7hrK3PVoncpqzYZ+wn2FCetrDwVlNhjIo
	 3tLAQRxrV7/ZEFO7e9TVm24q2qHrDP0n7CjrExgRCgSYpDF6+zk3rycJsiSSs5yHCHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zSOpDY1DQALOzIFMLWuyqXdDNeFV62VV5HInpELn6Vk=;
	b=RG+I4W2UL5CyBlafQdbhsnfMPQRaE+imOhstn0/tFQwJyh/q6VYW4RHmKmCuc4OoO+G2
	 wZHCI0/Issvve0/IIGbGrNrIHICRjA+TrBySS1XKf5RT5vLy2lGXASpSCUMKCZG8FJqAH
	 sK6xWvnXCO5LyzXbUBc8hAn3Mt0RuuFQhrYvorxsISTpYEuETEsVje03JafR79KDgAS0D
	 fYpoMRqfuYE/kpnyOr93gHSn1ULpaLee1UuG4WActfI7alHeyI02rHfBkuUNnA+wUyY5d
	 Ot1TIpCPk2K22WWesGvLivpA8ksxigTn+PRHhU90slwbdBnSmCrny/+bXBTBcpSmmlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuS1PUcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BB2606A31F;
	Tue, 29 Dec 2026 11:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuS1PUcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2223C1F000DD;
	Tue, 29 Dec 2026 11:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545381;
	bh=zSOpDY1DQALOzIFMLWuyqXdDNeFV62VV5HInpELn6Vk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KuS1PUcHnHy0G1FpV+F+IIR3rOZE3mnQslwD2l6DMd2O/cDhjCompX+c+QVVMe1Ps
	 OKrFbxx4fJY/ebckQPfhfGrH/zBKIAzI9gRwtEmbac/GeX3d1vzs17l1wv7cXyD5sX
	 4b1U+BhK2M0hHL9kZ8Wc4T4UAXAFcKaDOjfZAjf9V8f/F8hKvakBjk7JhjCGpqZbbV
	 8lyrWX7NR6n+b6cTUck9XHtjq8QB4AOt4Ruu9199PR+NN/qiYNbDaFdqqMzWkg0WHl
	 x41+kFCgTkHZAImwFpSe8uwiL2i21gyr20QNS+N51lWvE3oIlyDRUw4P/csCCKopjQ
	 x335e6t/HOBYw==
Message-ID: <sashiko-outbox-291470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] clk: sprd: Handle divider_get_val() errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-10-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-10-7a2384e5ab56@amlogic.com>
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
Date: Tue, 29 Dec 2026 11:56:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: sprd: unreachable error check contradicts commit message
  and Fixes tag
--

commit a5686f7ec1a1f73741b183d5a284a0f8b9ff4cd8
Author: Jian Hu <jian.hu@amlogic.com>

> clk: sprd: Handle divider_get_val() errors
>
> divider_get_val() returns -EINVAL when the requested rate cannot be
> represented by the divider table or flags. sprd_div_helper_set_rate()
> stores the result in an unsigned long and writes it shifted into the
> divider register without checking for an error, so an invalid rate
> corrupts the register instead of failing.
>
> Store the result in an int and return the error before updating the
> register.
>
> Fixes: e3f05d3b18e6 ("clk: sprd: add divider clock support")
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

[Severity: Low]
Can divider_get_val() ever return an error here?

sprd_div_helper_set_rate() passes NULL for table and 0 for flags, so
_is_valid_div() unconditionally returns true and divider_get_val() never
returns -EINVAL.  The clamped result is always non-negative for all
Spreadtrum divider widths (1 to 6), making the val < 0 check unreachable.

In addition, clk_change_rate() discards the return value of
core->ops->set_rate(), so returning an error here would not fail
clk_set_rate().

Because commit e3f05d3b18e6 ("clk: sprd: add divider clock support") did
not introduce a register-corruption bug, the Fixes: tag should be dropped
to avoid unnecessary stable backports, and the commit message revised if
the change is kept as a defensive cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-clk-divide=
r-get-val-checks-v1-0-7a2384e5ab56@amlogic.com?part=3D10
