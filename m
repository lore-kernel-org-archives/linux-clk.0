Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942997;
	b=SAvyPz7z8xyCpRAvIY663uf6+Fg1Lp3iw0iFvjYVJFywCpMKACmdA6wiAdf82IuJ1IYX
	 6L+rw3Ntd+8ewALABZNDsJC/NWweDABRsdCTIqwo2f9S5nVQBvZnM5SU8S0os96WOG+hD
	 sbNpy+DIgxoWaKYFzL3UTYnhl0htD4UbP90EADo51oTYycuptIiwq80jZK2LCxwqC7/Jt
	 2YyErhABS1eyLH9KXHg9E0HJ3JMbS6vBZhpz4l+80bPLo0T0fGcBHTv/LuVKQ2erK3bWv
	 8aN8yNXGNwp/0TJuuohiHiO+DWHnSxTIRS3o11udQ1/BrA9Ok6YaHao9PC1+d8kwLxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
	b=OHoOwrB+fNw7EjNBg5SWFxLDLsaopG2leaNet39OZUlJhApQOnoswq8gPF7X//pREB5D
	 UlEQ3rAsxQBoW4F24r2NzIUCzT4xhFPk1yBQdJrDD0NOnmSlnY4TVbAuUBASLUHPcwXia
	 M9bDqQSES85P5Gr5JBwbt384dfwKnRrP2CLV1uMN4cspp+Vge2OZKqo/k9vwCsvRBPgzI
	 sAX6kpQy9r6DhlGnQxUNbiC7g3bMf3W+aqspxVQdRr+g/ZXrHlCl6YBPf9OJyL6Cw9u5E
	 9nYsPLbzTPl81aVQUZYGyhZHSP6bXbFT+8TDELuI4qsJaCZcJ0o1Vs80OJjAOl1FZdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A20606A334
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 12:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A20606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBHTaCb9
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso428634f8f.2
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 04:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942994; cv=none;
        d=google.com; s=arc-20260327;
        b=StAW19Mnry1ApdJNwM4ud8UiRa1bnS9rKEWQ3lJ1GUPpddwRYEwWUxfMzPn+LjYspY
         PH1c/xJjFvOhQY6HqPAuXZXqno3Q4MCzngVzz4ymzIIS8R9Mqm+8OezylrYmljIsprrH
         LR2tjHADtkBLdVV/3xKUkmlvdO/dQ7aHSkfqqUuhWynvDI6znkdQ5E/jSgya48DsNf9/
         Q4jnQJlvbYuud4Un6NbFfUtpVCPn6k0vVExI20HFv5Dh6hl8XtiHzqWGr4BOV3Ckgxr8
         krHS0+Y+GuWt/LynWZCmQWv1As1YWf7cgbasBBMJyz0w7db/eGc/nobJWCdWT3tFr2Nj
         ldnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        fh=FHOTkxbG+LwLT0b31VWupVs43a9i8lFjx40McnhJ+PI=;
        b=YZbeAjwpFboUd62ET7SeC3L6SSW0M0HTwgpIp0IvxQj9vcnpenEvF6iM1wKjpmlw0v
         Hb8X77LV9n1YTcIWmiTmfTZkf62qrOcm3cb18jANvtmo14YeqPVcxqU474kNMg3OrS0L
         tIPVvr3MoBM31PS1t+66RXJkMrwojo2k5giD5ZO3NyG3y74oq4HMKvPow748mCMQhJO9
         Fwalgsz8adAZv1nzZ9gnI3LIXDMeZhOpdcIkX8kFIvo6cQ3f7bIAlw4wH+fgibyMl+6a
         j7u4fKkAzQUmq6eNUmL5L3x6vKmsbZOQ5ZKYKSCZQn4t+n3diQk/Bj2BEcGLNGUXYSfe
         ve1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942994; x=1798547794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=GBHTaCb99COT/VkR37L2Fl3WPB2NY5tZRIX6WFF1wlhL0OTGZnCuF7GwWjmifZWuZa
         OKWqtUyF1EU23Ce9JeWGg7PJDbpF/DWlAkss/ybkaxxRRrm4qK3PYKN48qdRvanhLo8Y
         saweclkNrAeLYa4e82cZRe5xwwusYqwSFy7OuMunsT2wZmvrNgQ8wu6uLEYnhShNiOQU
         RgP379hWFjIOZVVXB2v73/Mc6l0AwPG0ozXF+yQMz3b7iFwPPZQIfndPfGicC3YMEuzG
         +Owi3D/4CzD87rDDhNVDLJ8JdDOPL+fptERFFrlMYGLBx7wPBcvdZava4scNCeAk8veZ
         EUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942994; x=1798547794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Phl+3DRezcjI5UioIkHqf32eYY2py9H34fFUtqFwAu4=;
        b=tbkYAtcCBNJ6Ys0LSDcyivn5WzaWUvRcZdHTx666Ee69qJNtmKjx/Xtrr5G/VS0q33
         MI6XOZ1xY8FEByPAIg7aDg829CXO74nWKkEJg6g+g3hV0dyDYrwI6SGdWuI1r3lVUlhZ
         BukjC1vrHbQEiNQIst3mqcHxBhW3q58R2SlRfbrxf+A+0IC4mCUUGK9yWsR95mSIYL7I
         4wTwnvlSrp2Pvp+8GA0IyyiDaICxX7K+90r7qJuElNzc7PoGvXpcNxlQPh8GyXTbeQ9g
         WOVA1Pz+6J46SJuevRI+HpEqydI0KFHvr2skyzwtXDnCDSDhhOgg2y22JZLhKkcVBeJE
         lCIQ==
X-Forwarded-Encrypted: i=1; AL+hErFxswaxRhFT+6py07oZmzl2qM249ResjYphsMsB6I0TF9nvz5k+5NfR6dcxXrrVHw9JfaK//el9Q5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOJogPFE7WNm1paOIjsmJnUgtKi7Np7IBteuLYQfxEtsygrUZu
	/GAV3/OgZ4udUo22jPHeb0Zsj5UVWCMvShkk1jRlYF0RClSvEejh6SSsYqG2hRWqV+LPqLDdRQc
	gf9xgQnubAVyPpeaF4Pbb9qrRt60XzZ8=
X-Gm-Gg: AZFdTZenzdrhWy8yvrhbLF1aLgWgXAYE85W1k1Aap36ljXZWgepzqqtq7Qkhxgdy/Gf
	ddMFlcQ/wNGs+arDQkYMwxS6smrKx6nWSxdiP6aJzUnPLFeWPdm9jZD58k0TGbtJTsIn6MN4bAY
	/uKjAfrxHrWi60hnV/jkKiicT2Nrj75JiW/HXLG3/vGg12a9ikdwOegbK6qwDChU1msWfOQsuB2
	ICk9+2Q8EWt2qmybqlBjDEBuZoKHZuZEvU0vjMssi6Us8QWbTbzgsHDh/aaY3TR4L2KpzA42bp9
	fliqgMYSyMsJURbQffmeXpyKgnQBGW/b4obGUT4jyowkOviusqth+Bi4L2A9DgzrrEyc6bg0aHH
	1M16JZbnj+/zQxyEN+nBkdKpVzg7FCrq03Z+UWNeH7trYsDWn/sGTlCMyfiGH7fqVrt6Ywq6RjP
	XbZoq9A1ziPt4ZZy4w8NHwzEqZCz3SBbB74TbeVR9/tw/nhoLPCLZgwypalCl5aGFX4YZAdTMPq
	CLJ3LZgYQ==
X-Received: by 2002:adf:ef8a:0:b0:4ef:3c12:8837 with SMTP id
 ffacd0b85a97d-4f00e1d8e68mr2628134f8f.49.1797942994555; Tue, 22 Dec 2026
 04:36:34 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:36:08 +0000
X-Gm-Features: Aa3M54onF_y_EIO2RBRHjuAhJdcp4EhE7ALKl8Sn2My2GR15yEHtSzsOdtARc3o
Message-ID: <CA+V-a8tNF+Ezem_KTh6W2OxD3EJCWvm09Xmry1ZANuBksm-vWA@mail.gmail.com>
Subject: Re: [PATCH 6/7] media: rzg2l-cru: csi-2: Add RZ/G3L support
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Add support for the RZ/G3L SoC to the CSI-2 driver. The CSI-2 IP block
> on the RZ/G3L is similar to the one found in RZ/G2L platforms but
> differs in the CSI-2 D-PHY timing values, maximum picture width and
> height supported and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 92 ++++++++++++++++=
++++++
>  1 file changed, 92 insertions(+)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 8f6f5cad0764..5fee793607bc 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -248,6 +248,81 @@ static const struct rzg2l_csi2_timings rzg2l_csi2_gl=
obal_timings[] =3D {
>         },
>  };
>
> +static const struct rzg2l_csi2_timings rzg3l_csi2_global_timings[] =3D {
> +       {
> +               .max_hsfreq =3D 100,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 20,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 19,
> +       },
> +       {
> +               .max_hsfreq =3D 130,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 17,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 17,
> +       },
> +       {
> +               .max_hsfreq =3D 200,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 16,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 15,
> +       },
> +       {
> +               .max_hsfreq =3D 300,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 15,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 13,
> +       },
> +       {
> +               .max_hsfreq =3D 400,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 12,
> +       },
> +       {
> +               .max_hsfreq =3D 700,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 12,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 11,
> +       },
> +       {
> +               .max_hsfreq =3D 1000,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 11,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 10,
> +       },
> +       {
> +               .max_hsfreq =3D 1500,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 9,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
> +       },
> +};
> +
>  struct rzg2l_csi2_format {
>         u32 code;
>         unsigned int bpp;
> @@ -455,6 +530,19 @@ static const struct rzg2l_csi2_info rzg2l_csi2_info =
=3D {
>         .has_skew_reg =3D true,
>  };
>
> +static const struct rzg2l_csi2_info rzg3l_csi2_info =3D {
> +       .dphy_enable =3D rzg2l_csi2_dphy_enable,
> +       .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg3l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg3l_csi2_global_timings),
> +       .min_width =3D 320,
> +       .min_height =3D 240,
> +       .max_width =3D 4096,
> +       .max_height =3D 4096,
> +       .has_system_clk =3D true,
> +       .has_skew_reg =3D false,
> +};
> +
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
>  {
>         struct rzg2l_csi2 *csi2 =3D sd_to_csi2(sd);
> @@ -1067,6 +1155,10 @@ static const struct dev_pm_ops rzg2l_csi2_pm_ops =
=3D {
>  };
>
>  static const struct of_device_id rzg2l_csi2_of_table[] =3D {
> +       {
> +               .compatible =3D "renesas,r9a08g046-csi2",
> +               .data =3D &rzg3l_csi2_info,
> +       },
>         {
>                 .compatible =3D "renesas,r9a09g057-csi2",
>                 .data =3D &rzv2h_csi2_info,
>
> --
> 2.56.1
>
>
