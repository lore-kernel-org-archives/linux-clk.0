Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590980;
	b=ODhZFU/2221DzKo+yuyMXTlW2TpPa5s9cK+74Cff/Ci6mN8vXqV7C9EtdYxCJFbdHkHh
	 Bqdhst+DFkbcYFD4jG7eliHipNxIc+3/J40BErDsDgIqaCy0QV+x+gpFUquLqDQkYqAAx
	 ls3jSAFnRC+TiVD54zUApIhlS/46IIiC9OfuFSwig6ZVmF752aHjSMTRzaRO+EAPH3uRj
	 p/8ifL0/mQrAKnJR+NYYiVDin15E8MF8dYkXwx82vjBmqkAF1NklKTD11MXEh+0lnKQFY
	 eh8GSX7vG/MCs7SucoWW4Acrx30SSkOt/qRfNcI2ETT1Z6/e3w6KB3H8Rq9u/TDexjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=V7bhcnOaa5scjnoE6Q16f/5DwYM+bgI5qlJqNJ1z32g=;
	b=1AOGsxmYg0bIotIqFwmN6aFkDkXvRWyXLfjUvZoQ8ksOS5+YK+LbCAe2l0gGtUFBIC8/
	 7ajQ2ZuSnBhiUkqYmNMD2q6iIVFB/cUba4rMWchOVlUAMRDSEhNv+vSogWTDDtAbol67R
	 71RlZbRl2CTTOaDMyO+sJ8JS9PJLj3DEVBSRw+AgXH3/2/uzri/XRBeyCuV+/QR45RtEH
	 pxIWW/7FfBU/cr8wtXf64vYgYR73Z34KUBJ4ThR4TxmjoFbLAN9yGTRqBC8wy1VrfwWCM
	 MlGiPK2Bd9/3hq9lJD9iblw3nyGlQW7pnoLkinvR6VtRIxG5bd1b174nbujIFys5zyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEwuFw1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55215606A31F
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 21:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEwuFw1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD791F00A07;
	Sun,  6 Dec 2026 21:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590979;
	bh=V7bhcnOaa5scjnoE6Q16f/5DwYM+bgI5qlJqNJ1z32g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEwuFw1VArjtND/HOV44D0a8nylsH25xysSQ/3Op0NCFbvxAK88uwVYZL3NU3KcyD
	 xzgqVr0tHyezySUVl9fJQRQIjc4nzwxllNeL+HwTivy8yQ6MqrivXNBvb7M4dJenzO
	 rqVdwm/hcFARz/SsxND+0cmauexHt9NbVZjCW9gaHGnKFOnIfgtf6IJf0Owqn4hYT/
	 ulOOyqSKytuiPVB4Ggx0Og3kDNZkSzRNANjaG3+gqrzdRAfMOEDPl2I/pTrDwJVUfB
	 KvjQKA0nq0kwSj3mW44CXeJdBYq4dDpT+M+zoS0AgqQ+c5CiKrTt1nelPe01u9aOFj
	 nzb1BscsDuMcw==
Message-ID: <sashiko-outbox-252859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-sc8280xp: Allow PCIe GDSCs to power off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261206-sc8280xp_gdsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz>
References: <20261206-sc8280xp_gdsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:02:59 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: qcom: gcc-sc8280xp: PCIe GDSCs power off active host
  during suspend
--

commit 13464ad1f639ac0b8156df6a8914fc1401afafac
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

clk: qcom: gcc-sc8280xp: Allow PCIe GDSCs to power off

This commit switches the five SC8280XP PCIe GDSCs from PWRSTS_RET_ON to
PWRSTS_OFF_ON so gdsc_disable() can power them off during system suspend.

> diff --git a/drivers/clk/qcom/gcc-sc8280xp.c b/drivers/clk/qcom/gcc-sc828=
0xp.c
> index 2191e27626efb..b109f5b90627b 100644
> --- a/drivers/clk/qcom/gcc-sc8280xp.c
> +++ b/drivers/clk/qcom/gcc-sc8280xp.c
> @@ -6781,7 +6781,7 @@ static struct gdsc pcie_2a_gdsc =3D {
>  	.pd =3D {
>  		.name =3D "pcie_2a_gdsc",
>  	},
> -	.pwrsts =3D PWRSTS_RET_ON,
> +	.pwrsts =3D PWRSTS_OFF_ON,
>  	.flags =3D VOTABLE | RETAIN_FF_ENABLE,
>  };

[Severity: High]
Can switching the five SC8280XP PCIe GDSCs to PWRSTS_OFF_ON power off an
active PCIe host and QMP PHY during system suspend?

qcom_pcie_suspend_noirq() calls dw_pcie_suspend_noirq(pcie->pci, false)
without setting pp.suspend_poweroff.  When a downstream endpoint cannot
enter D3cold, dw_pcie_suspend_noirq() returns 0 with pcie->pci->suspended
still false, keeping the controller, clocks, PHY, and link active.

Nothing inhibits genpd power-off in that path, so genpd_finish_suspend()
-> genpd_sync_power_off() still calls gdsc_disable() and collapses the
domain while clocks and the link are live.

On resume, qcom_pcie_resume_noirq() sees pcie->pci->suspended as false
and skips dw_pcie_resume_noirq(), leaving the controller and PHY
uninitialized and downstream PCIe devices inaccessible.

Commits 32e7501b4ffe ("clk: qcom: gcc-sc7280: Use retention for PCIe0
power domain") and 11b170abe4d3 ("clk: qcom: gcc-qcs8300: Use retention
for PCIe power domains") fixed this same regression.

Allowing PWRSTS_OFF_ON here requires pcie-qcom to either set
pp.suspend_poweroff so the host always tears down and reinitializes, or
prevent genpd power-off when pcie->pci->suspended is false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-sc8280xp_g=
dsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz?part=3D1
