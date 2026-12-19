Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686346;
	b=u/UxEXItQsHLeRSRS+kIjzIH9CpItv/EfN0zYOc4U9o0VFpcPQVjQzwgyN4fd9R450bb
	 EIzccWtriSbKmSnOWDCp1ZDYJIVNeuJVUmft73yhVv5Qv6yOuwlsrjqd/NJnbsW3PFKyR
	 6acnI2BXd8ygrsWWqT8UndJUhyiXaK3xhdSmODZgOhK1xmodx2slVq+jyS5yO9Bun0it/
	 QW5lZGRlULEnQOGATtzgcrVM79f1QyOzzszgawU2iNZOEKTOsn92vTHrWAW/Q27nRq/Fo
	 EkgaJlDrJpZB0qg+uA3Dhnh6+XsZ613Y05Khd2THKz4ZE3yYHiOTO+9KlnIxal5nWPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iwUYuQe7UCER4rlKtBP2Jd86ifw8n5rMHOOE5VM8zr0=;
	b=ZRFxwXQrUPKPZjTmVmnKfjFaxcrCeK8HTCDbcfQYZk0ccd0DQB5vu/o1CWhZsSR/8P9r
	 8bkub5JWtlWPF3GjW3Y68mbXyXU5kqUvHGh3vUPyhCdb789FaMLCroVjSlKTrzXBEAFwI
	 9B9RTqqzRsEmra5Drl3tgLFacE9A6U83dgui02iE550lz4J1LackD+cnWeH+03Hh1mpdm
	 AQaHcN7bQGJsOKgDM4rMnr4naABbkJ8WLbXTlQlgGaBBrBdWyKEiEicRcTvyC5IlT53S+
	 +AfxW2ULZAedhmZQPyivcQrZEwGW1mlnCDJ/kUl7XTM4WsuryBywgXiRaPmTltbUYwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QYBf1P/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4868F606A32F;
	Sat, 19 Dec 2026 13:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYBf1P/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A8E1F000D9;
	Sat, 19 Dec 2026 13:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686345;
	bh=iwUYuQe7UCER4rlKtBP2Jd86ifw8n5rMHOOE5VM8zr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYBf1P/1w/+jBi0hvM5cV+AXUSv+VQdSIi3iZRX5O3616O2LRb7fc/4UdvfC0KeB5
	 r6uT0RJIRognXrOIqkmfLes2zJC0NbkKaEA+wwl6/rsakO1nhd9ei8SU5TqaSMDTxJ
	 cjgSiKT7/G7PXibW7R0kOq49AYYLWBTgotAJ/vX1OyGy2ILALvhOGnv63inGHgiMNP
	 +DJInheRiayJ0BTzlqvXfrkaBPJpQAePNbj3Vh742F2IUSisL383MiJHN1tgpbGu56
	 y65dHAb3i2AZpoRqtQnN2ZQve7AXjGMuCR7uBLziyDfe8txIadxfK8G15/kRupVfIC
	 yql0ST6czDacw==
Message-ID: <sashiko-outbox-279471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/6] clk: cix: Preserve Sky1 AUDSS interrupt and
 reset context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113319.2901444-4-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
 <20261219113319.2901444-4-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 13:19:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: cix: missing reset settling delay after restoring
  INFO_SW_RESETN
- [Medium] clk: cix: INFO_SW_RESETN save/restore unsynchronized with
  reset-sky1-audss
--

commit e3261967d9f35d8c1c25af8d4ff314d794ae1c01
Author: Jelly Jia <Jelly.Jia@cixtech.com>

clk: cix: Preserve Sky1 AUDSS interrupt and reset context

This commit adds INFO_AP_IRQC and INFO_SW_RESETN to the Sky1 AUDSS CRU
register save/restore table so interrupt gate and software reset state
are preserved across runtime suspend and resume.

> diff --git a/drivers/clk/cix/clk-sky1-audss.c b/drivers/clk/cix/clk-sky1-=
audss.c
> index e096b8121df30..1da86f6def4f7 100644
> --- a/drivers/clk/cix/clk-sky1-audss.c
> +++ b/drivers/clk/cix/clk-sky1-audss.c

[ ... ]

> @@ -28,7 +30,9 @@ static u32 sky1_reg_save[][2] =3D {
>  	{ INFO_CLK_GATE,  0 },
>  	{ INFO_CLK_DIV, 0 },
>  	{ INFO_CLK_MUX, 0 },
> +	{ INFO_AP_IRQC, 0 },
>  	{ INFO_MCLK, 0 },
> +	{ INFO_SW_RESETN, 0 },
>  };

[Severity: Medium]
Does sky1_audss_clk_runtime_resume() need to wait for reset deassertion
to settle after restoring INFO_SW_RESETN?

drivers/reset/reset-sky1-audss.c:sky1_audss_reset_set() waits
fsleep(SKY1_RESET_SLEEP_US) (50 us) after every write to this register
(AUDSS_SW_RST, 0x78), whereas sky1_audss_clk_runtime_resume() unlocks
priv->lock and returns immediately after writing INFO_SW_RESETN.

When a CRU power transition clears INFO_SW_RESETN, a consumer accessing
its peripheral within 50 us of resume can hit hardware still coming out
of reset, risking dropped MMIO accesses or bus faults.  Since runtime
resume runs in sleepable context, it can sleep 50 us after unlocking.

[Severity: Medium]
Can saving and restoring INFO_SW_RESETN here race with
drivers/reset/reset-sky1-audss.c and clobber reset updates?

sky1_audss_reset_set() updates register 0x78 via regmap_assign_bits()
without holding priv->lock or taking a parent CRU runtime PM reference:

CPU0                              CPU1
sky1_audss_clk_runtime_resume()
  sky1_audss_clks_enable()
  reset_control_deassert(rst_noc)
                                  sky1_audss_reset_set()
                                    regmap_assign_bits(..., 0x78, ...)
  spin_lock_irqsave(&priv->lock)
  regmap_write(..., 0x78, saved)  <-- clobbers CPU1's reset update
  spin_unlock_irqrestore(...)

A similar lost update happens if sky1_audss_reset_set() runs after
sky1_audss_clk_runtime_suspend() snapshots 0x78, leaving a consumer
peripheral stuck in reset or unexpectedly deasserted on resume.

In addition, if a reset consumer calls reset_control_assert() or
reset_control_deassert() while the CRU is runtime-suspended, the access
hits 0x78 with CRU clocks off and rst_noc asserted, and the next resume
overwrites all 32 bits with the stale pre-suspend snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113319.2901=
444-1-Jelly.Jia@cixtech.com?part=3D3
