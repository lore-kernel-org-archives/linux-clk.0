Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935423;
	b=Vu4fvrfnetqcK8PXUE9OaTk61G2/8OWobuAs0OR+RbC6uVoU4ph2BQQRhWwKVwf9CC2V
	 vvpUQ0rgabsjfYkMAB3L7wvKT6IoPRlF7zKH7ultUhK7wm4GYHfvfcD80ch0wPkdysEv+
	 PsqWkRK61WPxBcpShp4sUzx3sqsIJCWXY/Re8VDkZp1OgZUszTiXoA21CN3wI8PXc2+yb
	 gdu1r/xNUyNFANg/WF2RivuTfFlkeBPJTunQMxHTFp8anwA+2OyjnwhFmlEdQ0Z5xq41u
	 QGYuMAN3W4ZuxIrFeIR2BGddfiHuhlK131AjsXynCRYOaQnrNvG4LaSDGvzpmADFRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935423;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9AqyTkl03UdPxkORnd7aQQR5GSM8Ida/GyRc8z1G7NI=;
	b=3chI28k0JIRhCvmjxZBoeLyKNKO2fEZZUqLkCD1ozUwcIazPS71rJXnolZguZU9GbaiZ
	 D1lm8qEpoPyUGsHO19rRsc1cvi2qK6mvq29R5ZWetNXlPI9IYFhhXaw8ldxWDGCu1DbUD
	 THvWmRo71cRzsAwnXTO/8qpRH4WalZX32/QEpbu2FTyBX0a8Y1Iq6gReC98bQacqcgn0m
	 6dL3jl7hWyOsXadhUeNiKz15StDdbayDDCXSgcWU6QROaemNTe3EHWF1wLiCQhMp4spJp
	 HpxmOnu0YJdhMgfiWIu8cxv6zseS/PUI3NLrPd6CGFpDS46pRiq1nAQJql6c/r5yusA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45817606A334
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 10:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45817606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7d0db49c8so5944317b3.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 02:30:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935422; x=1798540222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AqyTkl03UdPxkORnd7aQQR5GSM8Ida/GyRc8z1G7NI=;
        b=xrzB+qcg/Nb6jUvWLLxDiCjHQebvpto5xcQkAXsQE25l+j8ppODknDJwItDP+WWiYe
         HQTbFoppuHVRxwbFbSqTRzYxBBw71ExqxtjyGqVtsxcg7E/dxXC0YhJEYn4eiCKpTUYU
         AXWIBd/OJ3T8GyklpTVb4RMfVch+RyTU/uORIbXFZ88OhAENUIqRSxThsMqu3qJEyAMV
         If5aKyQa/9eleLtuGS0C3XPU74yYAwCSPOIx0vO/oK0VWXbTlI4sUou+bAJUfvYE5P3k
         2p+PBgRjWHLKMQ3Yn2Jr9LwXEx3vrLNHL3lgq7Uu/KM0UfEEVDCHFkbV4aORXB8WoZo6
         TgXQ==
X-Forwarded-Encrypted: i=1; AL+hErEb/tPvcG3abXBU9vHkJp7U5gaUp4JFzUNVVzrYCJ2KjeAYBUgmtqyjCEpQqK5EMe1UELBJ5JJ97DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uET4M8+7v6cFmIk9wn3ms9uVSwgihhqzTFCNCkSst/KjRvCyeEm
	AT8/+4L6c41gWrOHtdp5Nc9wIqBoIOEXTggrD4HGQGaM/Kq/qPJSsIM6ehEZdrmvwl8=
X-Gm-Gg: AZFdTZehw03Bl9Z/NwkohI6Cxgpxd2fCN3SCzIlgOLI0z54jkKFRCYwjS5Ip42bEajg
	04JirphUt8nubMpteCvAc5jFCJada966OMI2hvSxFh7+ZqeEZiuFXq6YQEHjb17qkwjyXeAc4Th
	c9WBghyLAsYAhNR96plL5sTucMhF/GEYKi02ZbbeJainWfbEeePEInlkXBOlL+amT7CKKbLuHyx
	9KWx9dEh23Tru719aqVExbcWgMIxdiFalRf4hgtzVaNO+a0mAYNUPftoS/sPZNMEn1P6HdzS41u
	ocHDkqVzf647DE/t2vQgwKRht6Vm2u7G0bawzavKaYJM8AD4ND5NtVyB1vT2JByJfHN3LKNHrzq
	9xZmdVDhs3Kf8B7whFKakWySdzrEaEJ4Gf9vsli4dhHuy5cBS19WBlLiZu1FbRyhKhd1C/xIUgN
	tyQQtJgtyDtxpYxqEW3zDyPfcJjFnkiCIpvtwNVaaeYRP0x8iMHW0pPblMhT+p9Qk+HL7hpcp6x
	SuHplYxw3f8jRMEKP7KJScAG2hCR3tylj1f7NWCKM+1oPkmnKdlxnLQODoFnXL7NYQUCRexcWKK
	UaVQrSTmTf2y/Anw4tfxOf4nzBFC3a9prFCUikzyl149AZ7umlmgR1K0R8arR1EL+xWJhhYTytd
	xMLKSAgpPAZjsUiLjuzo6dWTh2H7RYaJc/Zi4FFzoK6YORgatFoUDjSJHAq/d7ODFNtoxkjwqTa
	pfoRdkcZxFMtErQEuWiTT9
X-Received: by 2002:a05:690e:b86:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-6820eb3cd24mr459039d50.62.1797935422208;
        Tue, 22 Dec 2026 02:30:22 -0800 (PST)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com. [74.125.224.48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm33459387b3.8.2026.12.22.02.30.21
        for <linux-clk@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:30:21 -0800 (PST)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681ead3b7d8so640214d50.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 02:30:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEIkeFyOiuPKpcU1d551SB6MH/0dlVxvac0pSKMyPQ3bX/V05+q8+ptU1EOLuvioN0i7k4TpNTrEQs=@vger.kernel.org
X-Received: by 2002:a05:690e:a45:b0:680:1799:4875 with SMTP id
 956f58d0204a3-6820eb1dec4mr486607d50.39.1797935420905; Tue, 22 Dec 2026
 02:30:20 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202115324.269132-1-tanure@linux.com>
In-Reply-To: <20261202115324.269132-1-tanure@linux.com>
Reply-To: tanure@linux.com
From: Lucas Tanure <tanure@linux.com>
Date: Tue, 22 Dec 2026 10:30:09 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
X-Gm-Features: Aa3M54pdEAVrUzvSbHmX_XFAobyZRFX4QVy77SQ7tnmgJlquvPFSHhWCkyzHngs
Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
Subject: Re: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
To: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Chuan Liu <chuan.liu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:53=E2=80=AFAM Lucas Tanure <tanure@linux.com> wro=
te:
>
> On T7 boards the always-on PWM outputs set the supply voltages: on the
> Khadas VIM4 they drive both CPU clusters, the SoC core, the memory, the
> GPU and the NPU.
>
> When the PWM driver is a module, these clocks are still unclaimed when
> the kernel switches off unused clocks at boot. Each PWM output then
> freezes high or low and its supply jumps to its lowest or highest
> voltage. About one cold boot in three hangs or corrupts memory.
>
> Keep these clocks running at boot, as the S4 driver already does for
> its PWM clocks.
>
> Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller=
 driver")
> Suggested-by: Chuan Liu <chuan.liu@amlogic.com>
> Link: https://lore.kernel.org/all/b16d8f3a-0f12-4e0e-950a-854d28481519@am=
logic.com/
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/clk/meson/t7-peripherals.c | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-pe=
ripherals.c
> index 2f429ea86796..2876d9a5499c 100644
> --- a/drivers/clk/meson/t7-peripherals.c
> +++ b/drivers/clk/meson/t7-peripherals.c
> @@ -899,35 +899,35 @@ static T7_COMP_GATE(pwm_f, PWM_CLK_EF_CTRL, 24, 0);
>
>  static T7_COMP_SEL(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static const struct clk_parent_data t7_sys_pclk_parents =3D { .fw_name =
=3D "sys" };
>
> @@ -1015,10 +1015,10 @@ static T7_SYS_PCLK(sys_ts_gpu,          SYS_CLK_E=
N0_REG2, 31,   0);
>  static T7_SYS_PCLK(sys_ts_nna,         SYS_CLK_EN0_REG3, 0,    0);
>  static T7_SYS_PCLK(sys_ts_vpu,         SYS_CLK_EN0_REG3, 1,    0);
>  static T7_SYS_PCLK(sys_ts_hevc,                SYS_CLK_EN0_REG3, 2,    0=
);
> -static T7_SYS_PCLK(sys_pwm_ao_ab,      SYS_CLK_EN0_REG3, 3,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_cd,      SYS_CLK_EN0_REG3, 4,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_ef,      SYS_CLK_EN0_REG3, 5,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_gh,      SYS_CLK_EN0_REG3, 6,    0);
> +static T7_SYS_PCLK(sys_pwm_ao_ab,      SYS_CLK_EN0_REG3, 3,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_cd,      SYS_CLK_EN0_REG3, 4,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_ef,      SYS_CLK_EN0_REG3, 5,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_gh,      SYS_CLK_EN0_REG3, 6,    CLK_IGNOR=
E_UNUSED);
>  static T7_SYS_PCLK(sys_pwm_ab,         SYS_CLK_EN0_REG3, 7,    0);
>  static T7_SYS_PCLK(sys_pwm_cd,         SYS_CLK_EN0_REG3, 8,    0);
>  static T7_SYS_PCLK(sys_pwm_ef,         SYS_CLK_EN0_REG3, 9,    0);
>
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> --
> 2.56.1
>
ping
