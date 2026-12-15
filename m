Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357803;
	b=IKi8tGWWGR0t2MW67rk3I8nZYW7k/knvtdoOoxcpOJkC92JsXSuNHCOwQNXEcHBm1SH2
	 Z4/nqcgoRJBt6vIdgbc7nXfWWmEe6+Tqnbqu7crgqgYafgu6xGDtHnL0YRy/K38mDmXhH
	 uxcryXhj3I0DCKVX0Y+ueNagGBkEMYFjm+eSc+MUgYL6XtNK4gjejgJkjPe1GtewJwg8g
	 iLys5EV9H+WS6fVaHxvh1NehciG5ufyKAd0s4PuHnN8blOEgWco5h+0soXRWbNgrTwy+k
	 pUzp4m8SICW8XodE3rNxg8kZCUx5eip/I1CnfbhiVRD5JFkd8dNkZzX/8VauAeyARpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3/zBYMLhYgY+d6vZinuw2dHiluP9E+IOxuKi0SRngh0=;
	b=wbcAa7S6Vp8ewiL90suJuPM7EPk+TpGYKhbG4RR32rqLtsaXBot3L6QiXGWSbwo17hu3
	 RExnSAli7EUpYdsxw8WcGpq+7N8WWgo5uf8EEJUQ6rjFwiEZ9bCqYxpkZb0HCah1PyFUf
	 k5DSy5Tvzk1Roe+aPu/VmKAJ3u0N/83P2fGDU5uQwOBAQxQmF5LGSwrSijBgiIKAp9y1m
	 b59i1e9rnojquT7PH8bN8zBWAwZSMCYKcqTWJp2olva1zPxh2HYGIVTpFkZFh7f2T4L5q
	 4g+G4XGiYQyI3qifTXL9rWesilja05dc2KMM56a5bzoeoZPLXM0mvi88Q8ufqlDnT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mW0ar/lP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107E0606A31F;
	Tue, 15 Dec 2026 18:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW0ar/lP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78C361F01567;
	Tue, 15 Dec 2026 18:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357802;
	bh=3/zBYMLhYgY+d6vZinuw2dHiluP9E+IOxuKi0SRngh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mW0ar/lPGBmZM5wN4CIV0mUBOhYvix2D/WIKMR08ZDpVzlgBgYvUL60AA4TX9wHZr
	 SBjrdmmnjIKLqfn/Y7iWVLCI6xf8oTUGYtkGJtftLoQqiOKFtET4XcCHGiVRXORoSL
	 pWn2ieMNwD9ANcqVwWFPyR9alLldJ0ZfdtQpg3a76P0DmLRhxqbZotii+W1du70vh3
	 MWcGmfrXZcPpanR5uYkM9AVcxGgYY/fQuROMgDyE0TnJoHKbh0UrgUoEe8Ov5fZ+k6
	 7CUT9Gh8Nm1A+OxPBAQ0G5ieZ3U7KN8Gex/SNLt4Mve9ZVRrEnwdroHyD8fBjX8/ku
	 mQzeZbhFrUtjw==
Message-ID: <sashiko-outbox-271205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/12] iio: adc: stm32-mdf: add external timer
 trigger support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-9-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-9-62589170d6fd@foss.st.com>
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
Date: Tue, 15 Dec 2026 18:03:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iio: adc: stm32-mdf: missing INDIO_BUFFER_TRIGGERED in
  stm32_mdf_adc_init()
- [Medium] iio: adc: stm32-mdf: UAF of indio_dev->trig in
  stm32_mdf_adc_filter_set_trig()
- [Medium] iio: adc: stm32-mdf: TOCTOU trig reads in
  stm32_mdf_adc_postenable()
--

commit 5e078c21cba9b3c07a75dcd3afa12aba5516b0b6
Author: Olivier Moysan <olivier.moysan@foss.st.com>

iio: adc: stm32-mdf: add external timer trigger support

This commit adds STM32 timer and low-power timer trigger source definitions
and lookup support to the stm32-mdf-adc driver, along with trigger validati=
on
and filter trigger configuration.

> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-=
adc.c
> index ef672e0d797bd..5add4ae8edf23 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

[ ... ]

> @@ -408,9 +448,84 @@ static void stm32_mdf_adc_stop_filter(struct stm32_m=
df_adc *adc)
>  			stm32_mdf_adc_stop_filter(adc_inter);
>  }
> =20
> +static int stm32_mdf_adc_get_trig(struct iio_dev *indio_dev, struct iio_=
trigger *trig)
> +{
> +	int i;
> +
> +	/* lookup triggers registered by stm32 timer trigger driver */
> +	for (i =3D 0; stm32_mdf_trigs[i].name; i++) {
> +		/**
> +		 * Checking both stm32 timer trigger type and trig name should be safe=
 against
> +		 * arbitrary trigger names.
> +		 */
> +		if ((is_stm32_timer_trigger(trig) || is_stm32_lptim_trigger(trig)) &&
> +		    !strcmp(stm32_mdf_trigs[i].name, trig->name)) {
> +			dev_dbg(&indio_dev->dev, "Trigger [%d] found\n", i);
> +			return stm32_mdf_trigs[i].trgsrc;
> +		}
> +	}
> +
> +	return -EINVAL;
> +}

[ ... ]

> +static int stm32_mdf_adc_filter_set_trig(struct iio_dev *indio_dev)
> +{
> +	struct stm32_mdf_adc *adc =3D iio_priv(indio_dev), *adc_inter;
> +	struct iio_trigger *trig =3D indio_dev->trig;
> +	u32 trgsrc =3D STM32_MDF_TRGSRC_TRGO;
> +	u32 val;
> +	int ret;
> +
> +	if (trig) {
> +		ret =3D stm32_mdf_adc_get_trig(indio_dev, trig);
> +		if (ret < 0)
> +			return ret;
> +		trgsrc =3D ret;
> +	}

[Severity: Medium]
Can stm32_mdf_adc_filter_set_trig() hit a use-after-free on trig if
trigger/current_trigger is updated concurrently with buffer/enable?

Because INDIO_BUFFER_TRIGGERED is not set (see below), current_trigger_stor=
e()
does not reject updates with -EBUSY, and it releases iio_dev_opaque->mlock
before overwriting indio_dev->trig and calling iio_trigger_put(oldtrig).  If
the trigger provider (for example stm32-lptimer-trigger) has been unbound,
indio_dev->trig holds the last reference:

CPU0                                  CPU1
enable_store()                        current_trigger_store()
  ...                                   (mlock released)
  stm32_mdf_adc_filter_set_trig()
    trig =3D indio_dev->trig
                                        indio_dev->trig =3D new_trig
                                        iio_trigger_put(oldtrig)
                                          iio_trig_release()
                                            kfree(trig->name)
                                            kfree(trig)
    stm32_mdf_adc_get_trig(..., trig)
      is_stm32_timer_trigger(trig)  <-- use-after-free

Dereferencing the freed trig->ops or trig->name can crash the kernel.

[ ... ]

> @@ -982,15 +1097,20 @@ static int stm32_mdf_adc_postenable(struct iio_dev=
 *indio_dev)
>  		goto err_irq;
>  	}
> =20
> -	ret =3D stm32_mdf_adc_start_conv(indio_dev);
> +	ret =3D stm32_mdf_adc_filter_set_trig(indio_dev);
> +	if (ret < 0)
> +		goto err_trig;
> +
> +	ret =3D stm32_mdf_adc_start_conv(indio_dev, !!indio_dev->trig);
>  	if (ret) {
>  		dev_err(&indio_dev->dev, "Can't start conversion\n");
> -		goto err_conv;
> +		goto err_trig;
>  	}

[Severity: Medium]
Can concurrent writes to trigger/current_trigger cause
stm32_mdf_adc_postenable() to program an inconsistent filter mode and trigg=
er
source?

stm32_mdf_adc_postenable() reads indio_dev->trig three separate times: in
stm32_mdf_adc_filter_set_mode(), in stm32_mdf_adc_filter_set_trig(), and as
!!indio_dev->trig passed to stm32_mdf_adc_start_conv().  Because
current_trigger_store() mutates indio_dev->trig outside mlock while
currentmode is INDIO_BUFFER_SOFTWARE, the value can change between reads:

CPU0                                  CPU1
stm32_mdf_adc_postenable()            current_trigger_store()
  stm32_mdf_adc_filter_set_mode()
    reads indio_dev->trig (non-NULL)
    sets SYNC_CONT
                                        indio_dev->trig =3D NULL
  stm32_mdf_adc_filter_set_trig()
    reads indio_dev->trig (NULL)
    sets TRGSRC =3D TRGO  <-- mismatched mode and trigger

For a non-trgo filter this leaves the acquisition permanently hung waiting
for a TRGO pulse that is never sent.  Other interleavings can start an
ASYNC_CONT capture that ignores the programmed external trigger or fire a
spurious TRGO pulse on the shared MDF core.

[ ... ]

> @@ -1532,6 +1655,9 @@ static int stm32_mdf_adc_init(struct device *dev, s=
truct iio_dev *indio_dev)
>  		return dev_err_probe(dev, ret, "Buffer setup failed\n");
>  	}
> =20
> +	/* lptimer/timer hardware triggers */
> +	indio_dev->modes |=3D INDIO_HARDWARE_TRIGGERED;
> +
>  	return 0;
>  }

[Severity: Medium]
Should stm32_mdf_adc_init() also enable INDIO_BUFFER_TRIGGERED?

devm_iio_kfifo_buffer_setup() only sets INDIO_BUFFER_SOFTWARE.  Without
INDIO_BUFFER_TRIGGERED, iio_verify_update() in
drivers/iio/industrialio-buffer.c always selects INDIO_BUFFER_SOFTWARE even
when indio_dev->trig is attached, and skips iio_trigger_attach_poll_func().

Because current_trigger_store() only returns -EBUSY when currentmode is
INDIO_BUFFER_TRIGGERED, userspace can change or clear trigger/current_trigg=
er
during an active hardware-triggered capture.  That desynchronizes sysfs from
MDF_DFLTCR.TRGSRC, drops the trigger reference while the hardware is still
triggered by it, and causes a suspend/resume cycle to reconfigure the active
capture with the wrong trigger or TRGO behavior.  Setting up a triggered
buffer alongside INDIO_BUFFER_SOFTWARE, as in
drivers/iio/adc/stm32-dfsdm-adc.c, would put triggered captures into
INDIO_BUFFER_TRIGGERED while keeping untriggered captures in
INDIO_BUFFER_SOFTWARE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D9
