Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685544;
	b=MzNMkLj2fL5sbVIDb2yqsU2noLBfyZO4HvwrOvNujccqjETKGRGvdNkKalkOFOcew02P
	 Grc+6fSJqHkkYl9+K8Q+8OSojIBvuyJ4yGwQMSQzNaR8s1yHl2aFRR9sJ+qRIIXz5bIkd
	 4KjURbXtCrwZbwtUku8tFtbXm9uy4E/YhXFaGPM9DmaOXmlDBWK51peByO78SgaKzT/6d
	 +4H0fzAN459GXJ+npTzcvCURkjmgcPbSmX0/nqr9yRbV1VE4OYoK361emkDtFM7PSroTJ
	 J4UhG6LUPOaFGx4UBGKvAH+aw0JOe41EFX8Jegx4LU36Zka7F63mtqBvxGHi/NQCaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qPtJnyQF5U43LkDp2ld0KHyYJvpaDaFQGCXvMkhBhRE=;
	b=IVU7QNRcDVZeoPT+c74Jz+32Jqzqg9O3yZcPJZOdOo+T+3S2hGsDi1QjuBfBr7e4uSYG
	 iQd2GHyjSXE70ImMuT2TRmzjulX9UMl8Otv6KsWe9g5nmCh8SOZPDjEEjBbwcLd/HClUv
	 cSHeEuhMbI6vnABthQlw1MxWySf2sAbEnNpWGuM3oacaFhQCP4vYlssIz0oOkHEWaTJ6r
	 RZ5efsptGwHnUKJNVHAPK7XYrI/8+hHeQVj2uHvbyQLLS2p1JHab4CiKdabtbrybSMCbI
	 DOn+1jypz52cgD5Vgdpka2C6pzbUTrOKik6cGOJgsxjfEOAWgjSnfGOS6qn5ed01xJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1KTXrrV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71393606A31D;
	Mon,  7 Dec 2026 23:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1KTXrrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE97E1F00936;
	Mon,  7 Dec 2026 23:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685544;
	bh=qPtJnyQF5U43LkDp2ld0KHyYJvpaDaFQGCXvMkhBhRE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T1KTXrrVPfYiPusSVijg3NXo/Fy3ddNOvvjPSg6Cn7LRyY1tXkTFd0k0wek1Z1QLD
	 blbyaaNFxhmYAvYR1aNr3NlknFum19CjKOdhxAFfWzuD6Iy4OloEFq0jRy9GGrhUi2
	 wJD2Vq5XjkZJLHFWdW+kG80cp1t0OROm7OJ671A9jyO/byiXtfoCIKOfB8Z77dASZW
	 x3FExGxMA7f2bUAxShiowKc5MKaeLHP3CBhq8Z/HrjeUssKVBVw2fjk5HmseN0mKQm
	 vU+LIeqBXqJ2EebBwjZ3Hr7pvb5FEN1WfMk/3/TSu5nAobEFDT8WlTXJ7d4KPnUsLq
	 ZYnn1p5Ggj7CQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Bin Kong <0x200kb@gmail.com>
Cc: linux-clk@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register offsets
Date: Mon,  7 Dec 2026 17:18:40 -0600
Message-ID: <179668553323.339392.109355461460586852.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
References: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Mon, 07 Dec 2026 21:07:45 +0800, Bin Kong wrote:
> vfe_src declares an M/N counter (.mn) but omits .md_reg and sets .ns_reg
> to 0x0108. On MSM8960 MMCC, VFE_MD is located at offset 0x0108 and VFE_NS
> at offset 0x010c, so rate updates overwrite VFE_MD with NS fields and
> leave VFE_NS unprogrammed.
> 
> Set .ns_reg to 0x010c and .md_reg to 0x0108.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register offsets
      commit: b34aa69181f5a574cfffbe7902544da2001c2b81

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
