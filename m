Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748427;
	b=XnH6pkDUvav7eug4/HdZ1I/0sGt/FZnKvnpfSxnpm+wLwXFy5w0xCllUhXv+aSdVKA4h
	 HJnLnZigJxiu5ocirkzhymPD1l9JD7axxKRPczCOaY+k6JtvGW3n+in2GYvPZQaN2880g
	 +TC9c+SyG2yLX3eF3VCY2XQTbVTH6swU5+7cJ3qEEk3a6p1+UDe7ZeXwfDbidEbaQPfVv
	 yjoZbQsDgFj0uBt6ZStuwx+bN6ChaNdEIJ7d4PJzuLNp0QN35TZlqmdX0Otv3I3zKuYR2
	 LEHaihPonJn+he6Nl0AtuLnKleBNP7m3t8ETxgYe+nqhpHPl58mZnozg0BCharzo64w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v3sZVAMYlQ0y0JmzCvtfaGnSs5yCQg+1aswDWa2DNwo=;
	b=bbyRdQV+nruBpv5kwsSYsCiYXPNxA77D9B6ELF+l7vgW4PBs3Dg0meML+BzTAwsk0Dop
	 g9mHeUE8O5Eg77PXOdPqFhT0Azv4YC5gL6lAKfPNShVulAqoTQf5+o6mr3y8bFOlWcg2a
	 z1SvETQ46+utwpp/iId1DlykQ9dRBV5472c4nqYjbcQXqmMmUsFzldgoezBeKKO78ugf0
	 JduaHoRiTa3WAh70r9gDbPMsIrxQnIgL4Aw03NCrtH4nm60WPlC8jxeST59ZXmeRNmePk
	 zJooPmj7M2G1TBt2R7BGkT5XxXJs4sBX8XMzR63EnVp1z5grED1F8WgUi5MJallRjZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyJP2xM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDADB606A689;
	Tue,  8 Dec 2026 16:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyJP2xM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD5D1F00A04;
	Tue,  8 Dec 2026 16:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748427;
	bh=v3sZVAMYlQ0y0JmzCvtfaGnSs5yCQg+1aswDWa2DNwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HyJP2xM6DHJWTzYxRkAAVTHLwmrjjpGfsnRUlylgthoPau91tS8btUIra1XKmjMQ5
	 a2ao2NZ7ofVnqrprw0bX3cZMXu3bhfSNydaSTzDP6edW6Ds72+RXIF/DRgGtroTQBU
	 C3rmFOofiDcldB/i3mlrFY3bP90O+RFc0fNgIHQpORZEQIh9bmEQCVKSgzfb/KADTk
	 CjexYwYKBaSGMz8zdN9pabs7QgfIP63wWq5WaAl/LMJFKBKvDsGwrg/rYr0VcsnVGm
	 Sat0xVw4pCn2MBqvhJIR0mibi8yWv2Yin7+HOzOO1dIdz7sNPQ37RvfmjpBJ/QgQJv
	 GzoWr0p5KpfGg==
Message-ID: <sashiko-outbox-257083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 09/19] clk: visconti: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-9-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-9-c6e928b44ea4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:47:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: visconti: commit message omits devm conversion in
  visconti_clk_probe()
--

commit cff8466c690ccebc4e322714c39db34bfcffab12
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> clk: visconti: Pass struct device * in clock registration
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[Severity: Low]
Should the commit message also mention the conversion to devm-managed
registration in visconti_clk_probe()?

In addition to passing dev, the patch switches
clk_hw_register_fixed_factor() to devm_clk_hw_register_fixed_factor()
and of_clk_add_hw_provider() to devm_of_clk_add_hw_provider().  The
latter wraps of_clk_add_hw_provider() in devres lifetime management
rather than associating clocks with dev for runtime PM tracking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D9
