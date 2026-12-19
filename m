Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679739;
	b=Jismg+uqeA+Q+R/72Is+YeSbdE923wzG924DBTEEbk4xo415DJoDs7mkuw7o9nAeLpoK
	 NfzYBhu1MSL6QkI71chYnkeZUKoFokgnGnIF3SLMazsU0GUz4UO28dFptmzEpW+vPXneq
	 4x3QPQJ1RbmZ5UfLVbPSkcGwNCBhW32x4MkCGtQq96+9SrHLsyiQ1xkhleZ7VMxt3QcON
	 ofEgED4A4Fx1T+m4GRMzZ24ENHrFHtt4RwIhMgiEtVxdEQrcrulxLJcwSpVoJZ2M8PcMf
	 f+N+IG4LYSmORZ2qb5N42Zey1RfegSf+ex+L3ARZ2d8RCb9hlBamKVs2I+8Xn9PQ4hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R+adbN793oq6bdXHm2tcRNEB4ZKPyODJzAX6rgUdVvk=;
	b=AgN2ps5+x9wrOxHylJszXGRt8LVyhCaVGxrCv2mp2arHdHoJlgIs0rTP9XONAwvlMEzh
	 VdW7xZ04buBOw5ycGvmGp3ekDSL84+6pizVMC2xCN3JMfXKnp+Qnu4bmwaxc+b7F2UJ4m
	 VFU1JpR4WEo7zxa/O/clIPiMkw1V2UOp7b0c+s5OGISrnUkVYhNruggOUIMUKa2wH3hzV
	 272pR6aVLdOdHxFg8SV9szeDk4u4q7B7Con491JQ2LMHSgOltkzHzqDL6BlvBaTIX30+O
	 oKiGRiauTJ2A/wN/683co4w+KK5f7xgWDABs1EsoMO+TRrIEPRZ1XCEnjfzLeZxRNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWl8dZD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBCC606A32F;
	Sat, 19 Dec 2026 11:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWl8dZD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 121CA1F000D9;
	Sat, 19 Dec 2026 11:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679739;
	bh=R+adbN793oq6bdXHm2tcRNEB4ZKPyODJzAX6rgUdVvk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWl8dZD1/RNPsFaefluFSLUS9cKPl/heSCUlg3prz016sbDmZ/hPZaiKRuVXGSKvK
	 lTuxFkHvqgYlnKYF9Eal7/1C1ejRAKgN8+8bEL1clrTMR90jl31p/u4olNn9QErBcT
	 15uxl6WPtVVmxlw31XfDPq/M1p6jL0uc+Q8oxZN3T8xMfTJ4l1Vy4kvM30dj48mvaN
	 gUt/BiOrY+b1uC0SncjM6NjT1wBApfUFLQmB9xvHFgTWlFcDfw8pBimml7Epo7hZaT
	 PmCQKyaFbCaHuuZvskhDTvRMlewJTWFoHrOFvxNVouvBm3GS5mDQ6xChy/lEZ3QIpU
	 5rY6vmCgL15tQ==
Message-ID: <sashiko-outbox-279395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/9] media: venus: lower the subcore clocks before
 the core clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 11:28:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: venus: core_clks_set_rate() misclassifies scale-up on
  SM8250
- [Medium] media: venus: core_clks_set_rate() lacks rollback on OPP
  failure
- [Medium] media: venus: lockless vdec_put_v4()/venc_put_v4() clock
  clear UAF
--

commit 4f08317af7cf2aa498f13aacd101f9b5f2a8fea1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

media: venus: lower the subcore clocks before the core clock

This commit moves subcore clock scaling into vcodec_clks_set_rate() and
updates core_clks_set_rate() to lower subcore clocks before calling
dev_pm_opp_set_rate() when the requested rate is below the current core
clock rate.

> diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/med=
ia/platform/qcom/venus/pm_helpers.c
> index e88e66be4f6df..e1a2e8e24428e 100644
> --- a/drivers/media/platform/qcom/venus/pm_helpers.c
> +++ b/drivers/media/platform/qcom/venus/pm_helpers.c
> @@ -87,34 +87,41 @@ static void core_clks_disable(struct venus_core *core)
[ ... ]
> +static int core_clks_set_rate(struct venus_core *core, unsigned long fre=
q)
> +{
> +	int ret;
> +
> +	if (freq < clk_get_rate(core->clks[0])) {

[Severity: High]
Does comparing freq against clk_get_rate(core->clks[0]) misclassify
scale-up transitions on SM8250-family SoCs?

On SM8250 (as well as SM8350 and SC8280XP), core->clks[0]
(video_cc_mvs0c_clk) uses a div-2 divider off video_cc_mvs0_clk_src,
while vcodec0_core (video_cc_mvs0_clk) and venus_opp_table use div-3
rates (240, 338, 366, and 444 MHz).

When scaling up from 240 MHz (core->clks[0] at 360 MHz) to 338 MHz,
freq < 360 MHz takes the scale-down branch.  vcodec_clks_set_rate()
raises the shared RCG to 1014 MHz before dev_pm_opp_set_rate() raises
voltage, then dev_pm_opp_set_rate() drives the RCG back down to 720 MHz.

Scaling up to 366 MHz or 444 MHz similarly takes the scale-down branch
and raises the shared RCG to 1098 or 1332 MHz before
dev_pm_opp_set_rate() fails with -ERANGE, leaving the hardware
overclocked on the lower voltage corner.

> +		ret =3D vcodec_clks_set_rate(core, freq);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Can calling vcodec_clks_set_rate() before dev_pm_opp_set_rate() now hit a
use-after-free on core->vcodec0_clks[0] or core->vcodec1_clks[0] during
child device removal?

On legacy qcom,sdm845-venus bindings, core_get_v4() skips OPP setup, so
dev_pm_opp_set_rate() previously failed with -ENODEV before reaching
vcodec_clks_set_rate().  Now vcodec_clks_set_rate() runs under core->lock
while vdec_put_v4() clears core->vcodec0_clks[] without taking it:

CPU0                              CPU1
load_scale_v4()
  mutex_lock(&core->lock)
  core_clks_set_rate()
    vcodec_clks_set_rate()
      clk =3D core->vcodec0_clks[0]
                                  vdec_remove()
                                    vdec_put_v4()
                                      core->vcodec0_clks[0] =3D NULL
                                    devres_release_all()
                                      __clk_put(clk) -> free_clk(clk)
      clk_set_rate(clk, freq)  <-- use-after-free

The same race applies symmetrically between venc_put_v4() and an active
vdec session.  Taking core->lock in vdec_put_v4() and venc_put_v4()
before clearing the clock pointers would serialize teardown with
load_scale_v4().

> +
> +		return dev_pm_opp_set_rate(core->dev, freq);
> +	}

[Severity: Medium]
Should this roll back the subcore clocks if dev_pm_opp_set_rate() fails?

When dev_pm_opp_set_rate() returns an error on scale-down,
vcodec_clks_set_rate() has already lowered the subcore clocks and any
shared parent RCG.  On legacy qcom,sdm845-venus bindings where no OPP
table is registered, dev_pm_opp_set_rate() always fails with -ENODEV.

When a stream stops, load_scale_v4() passes freq =3D 0, lowering the shared
video_cc_venus_clk_src RCG to 100 MHz before dev_pm_opp_set_rate() fails.
Later higher-load sessions take the scale-up path and fail in
dev_pm_opp_set_rate() first, stranding the video clocks at 100 MHz.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-fix-8996-v=
enus-v2-0-ad8a4f82ac14@oss.qualcomm.com?part=3D3
