Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515367;
	b=RiwPasu6UCu5aUFTVjCuf4VGytSHqVniOyLMP40VFjxOyo2KcjMzxWiuzeGScz6fICLC
	 ibBwLooL/tzk8RE6MeVrlR3Fxehn6rMQHTnlpV188qeXrgc+xQyZ8csrFQKKHMbQFY8bk
	 LitCZtM6YZycGA14230t7av9aI9oUlSWOb+Kc9rp42aXg9AR2mYAK42u326z7efqv7tSY
	 bsYYycYOjiXkAA+q3Of4tYSXQjOHFuALlY4bjk1GFL7uNjHBrdOuQuak7ljsV753uNJd1
	 8ReMzirXEnCGAlE5KRh3Ia3q0HysfCgjS9iLRnAo+cfQ8+4jY1I+EXoocy+qeB5U0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TNMxpv5JKjl3KU+Am1+9QuEWW1fxlfO7EbTlZuUn23c=;
	b=RuVmq5+yW/2qeotMtGdBplVEyvu7BcVOoWHLXL23C3cARzvfAkLOwMEOl+BTdEytvtsU
	 Pr9f8kROA73SFJzGT6jcAncEZt9qCse3PdDAXPuxgXbUZDj9PkPKgem+XXEsJDJDx4Nst
	 Drqmk/tYO0XRmSiX/MmyriP/U/L8GBTsTtFwzveBvRQynz5nZqpgWLPSiYvm8+xZEpoWd
	 6g5BcRSPgMpMTY8wj34A2brMDvKoHT+hxNzyfHAY1KFqO9nmUUSp5f1Y8PUBnqdq/u9UU
	 mJdSzIDcOGNEhEaVwp7yNDBgcFhwmWWHyf43mOvz1y5vUReFnfDNX24kiOWGi9jAeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdScJdSI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456A2606A31D;
	Thu, 17 Dec 2026 13:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdScJdSI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271AA1F01564;
	Thu, 17 Dec 2026 13:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515366;
	bh=TNMxpv5JKjl3KU+Am1+9QuEWW1fxlfO7EbTlZuUn23c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MdScJdSIqi6ok87BEHqWo4rokpAiSOEbvPgd8DCwzEKudGnY8hVAXHqbWZ3GOx2Xw
	 1UlPzv4lyKcPfeEaYRbRrEhF9V7u5kPNapId6tdd7QZa+10wXRq8nTe2x7xsj12xf0
	 dW8G9w0qOWScYoMSNG53yngD7efPJPsxoZ+DbdmJ0yMTEjHbPEtZX3pTrRwDGa8Rej
	 upOaH+HxvgPBCIUs2h7l4qRnGU3PI0zExf9ieuz/aPvgPztUCdZj1wUeQq+7kwCfN3
	 lXL0QRR+3nyYOIhNcT1XNLKees4RUfTWWB8EryJRSkg2uFwN9yHl3UwNP9INLdmdtx
	 Y+QPGcUBDs4uw==
Message-ID: <sashiko-outbox-275411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 13:49:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: venus: CX voltage lowered before subcore clocks on
  scale-down
--

commit 844d55c21897885e46271c90e47b7dc25f7c9629
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

media: venus: vote the CX corner from the venus OPP table

This commit loads an operating-points-v2 table in core_get_v1() so that
dev_pm_opp_set_rate() votes the CX performance state alongside the venus
core clock, while tolerating -ENODEV on platforms without an OPP table.

> diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/med=
ia/platform/qcom/venus/pm_helpers.c
> index e88e66be4f6df..9e1b10063fbb0 100644
> --- a/drivers/media/platform/qcom/venus/pm_helpers.c
> +++ b/drivers/media/platform/qcom/venus/pm_helpers.c
> @@ -343,6 +343,10 @@ static int core_get_v1(struct venus_core *core)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D devm_pm_opp_of_add_table(dev);
> +	if (ret && ret !=3D -ENODEV)
> +		return ret;
> +
>  	if (!res->vcodec_pmdomains)
>  		return 0;

[Severity: High]
Can populating the OPP table here cause core_clks_set_rate() to drop the CX
voltage corner before lowering the subcore clocks on scale-down?

core_get_v1() only registers the "core" clock with the OPP table, and
core_clks_set_rate() calls dev_pm_opp_set_rate() before adjusting the
subcore clocks:

drivers/media/platform/qcom/venus/pm_helpers.c:core_clks_set_rate() {
	ret =3D dev_pm_opp_set_rate(core->dev, freq);
	...
	ret =3D clk_set_rate(core->vcodec0_clks[0], freq);
	if (ret)
		return ret;

	ret =3D clk_set_rate(core->vcodec1_clks[0], freq);
}

On MSM8996, video_subcore0_clk and video_subcore1_clk use independent RCGs
separate from video_core_clk_src.  During scale-down, such as
vdec_session_release() -> venus_pm_load_scale(), the subcore clock is still
enabled until vdec_pm_put() runs.

Lowering the CX corner first leaves enabled subcores running at the higher
rate under a reduced voltage, risking subcore hangs or corrupted frames.
In addition, an error from clk_set_rate() on vcodec0_clks[0] returns early
and leaves vcodec1_clks[0] at the higher rate.

When scaling down, the subcore clocks should be lowered before
dev_pm_opp_set_rate() drops the CX corner.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-fix-8996-v=
enus-v1-0-f84dc98cad59@oss.qualcomm.com?part=3D3
