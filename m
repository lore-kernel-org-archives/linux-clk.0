Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636642;
	b=weccW6415e9vXbIHfbgl36z8sNOiRJy+YnFvcjLKsql8ZEkby2TyQ3JD5lSarqybJsND
	 DtL/VeP9VKMX5854cepwbjtMU+t1ncJKOGowuMqyI3x5vUpgckcw+VwXEfypF6NKzPsCQ
	 /H2nItOV+PuiVFoPL2FZx1RVaoWhXKSki/Y4FS5t8yDRea0hWfywZsUKbvvp94Xa5RZsE
	 CNl1AhpMU2iGbTshklWitRtO9PEsLjULqda3U/ZUTTSRMay9b3qYtb1KDkENKPHavA/yS
	 2y2b99EIU35PKcYb7gy8KC70tFpEqLVJFQZXNZKV1nigVxxDI7rq3Qza7BDZhL+c9bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XTU+OWljpxa/97Bah8ocdGxnS57UHD3O2MK2oDebxOo=;
	b=3wTdKqf4d8nmVzaLweGwyQif7PZfOR79VUraVfCiKMZy05fvl+Q1DVZNopmK72f9ShMQ
	 45OYC8ULd3g2A/tr3B1X6wmLzWFxOtuJAAEOLmbRdFc+wrTLX+yCqqGvr599lrFNlBKMv
	 sZK/yREH1X5RSEnUICbAZw756zLTLHEAOV2UoXalBP3flraaV/lGyzyT3fsH/qpOeqnQ9
	 t5nx0opN7m+yZ84jgCH7LliezSQrXfLclVPmUgKp30Q929OpeYnD662m07bJwtRISLOza
	 FLjMPCZ9spm39TWX0K51MtuyiHRk1vNgpbxCIeBTGVnTJtq4pkuX6oLouy82enfliTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBNvmSlJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041BB606A32D;
	Fri, 18 Dec 2026 23:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBNvmSlJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C011F000D9;
	Fri, 18 Dec 2026 23:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636641;
	bh=XTU+OWljpxa/97Bah8ocdGxnS57UHD3O2MK2oDebxOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBNvmSlJzoO4X6iu90H7tKJ0CJ/kHSIQvLmJ8zAW95GkcWQtjGws+G3WwZ57rj+rm
	 Bjep3V9uNzokj4X7jhmRmMDrJBBPWE/qlWldVR6ou0vF0+4oWY3L2eegzW/pyWKaLS
	 lN6eotY9aF1vo5HumUMzKgp8UdgILMXa02FqNc+JyJa0SHWT7RY4/yj4T7Xeqa68ZL
	 NF1HXfUbpk25yoPDlnqNy/H3Cgbj7rsXMBc3wkgahO/kpuL8Z8ao40j3pTfPvEQN00
	 xJMFDX55Omq3z8Fcc9ftQ3IdznW9p8lZMDQPIJ5C3YO6ipd04x9yfU7KcWKVJiflvR
	 VnDL0ARdpybQQ==
Message-ID: <sashiko-outbox-278789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 06/70] regulator: core: don't fail the last step of
 a stepped voltage change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-6-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-6-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:30:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] regulator: no-progress loop exit causes wasted balance pass
  and extra notifier
- [Low] regulator: redundant regulator_get_voltage_rdev() read on
  stepping loop exit
--

commit b85838e38350d4879b489c7495b83ee059d7193a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

regulator: core: don't fail the last step of a stepped voltage change

This commit changes the convergence check in
regulator_set_voltage_unlocked() to keep stepping as long as the voltage
moves closer to min_uV, and to accept any settled voltage within
[min_uV, max_uV] once a step makes no progress.

> diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
> index d65b75c48006c..4b030aa127d55 100644
> --- a/drivers/regulator/core.c
> +++ b/drivers/regulator/core.c
> @@ -4222,9 +4222,16 @@ static int regulator_set_voltage_unlocked(struct r=
egulator *regulator,
> =20
>  			new_delta =3D ret;
> =20
> -			/* check that voltage is converging quickly enough */
> -			if (delta - new_delta < rdev->constraints->max_uV_step) {
> -				ret =3D -EWOULDBLOCK;
> +			/*
> +			 * A step that brings no progress means the regulator
> +			 * has settled, possibly above min_uV, held there by its
> +			 * selectors or by another consumer.
> +			 */
> +			if (new_delta >=3D delta) {

[Severity: Medium]
Does checking only for new_delta >=3D delta force an extra wasted iteration
of regulator_balance_voltage() whenever a stepped change settles above
min_uV?

When selector rounding or another consumer holds the rail above min_uV,
the final step still reduces delta (0 < new_delta < delta), so the loop
runs one more pass just to observe new_delta =3D=3D delta.

That extra pass repeats the hardware voltage reads (up to ten uncached
SPMI reads on MSM8996 VDD_APCC) and emits a duplicate
REGULATOR_EVENT_VOLTAGE_CHANGE notification from
_regulator_do_set_voltage() even though the selector did not change.

regulator_limit_voltage_step() already tracks whether a step was clamped;
propagating that state from regulator_get_optimal_voltage() and
regulator_balance_voltage() would let the loop exit right after the final
step.

> +				ret =3D regulator_get_voltage_rdev(rdev);
> +				if (ret >=3D 0)
> +					ret =3D ret >=3D min_uV && ret <=3D max_uV ?
> +					      0 : -EWOULDBLOCK;
>  				goto out;
>  			}

[Severity: Low]
Can this second regulator_get_voltage_rdev() call be avoided?

regulator_get_voltage_delta() just called regulator_get_voltage_rdev()
under the same lock and discarded current_uV, so this adds a redundant
hardware read (two uncached SPMI reads on MSM8996 VDD_APCC) on every
no-progress exit.

Since regulator_get_voltage_delta() has no other callers and current_uV is
already declared in regulator_set_voltage_unlocked(), calling
regulator_get_voltage_rdev() directly avoids the extra bus I/O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D6
