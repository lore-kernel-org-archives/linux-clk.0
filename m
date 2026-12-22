Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942532;
	b=s9wJMueIFWPlw32RQUI11ArMdp6zWOH5wAaF4RONEZHSsCl8UKzHDYcbedV7YaRM0FBg
	 nXP5t/0aYhOGrdzpq1lF+uPQWGlkhpRtHVUjrarWSxr5vcDmXv3cxmSstW8kd8JvIxuxo
	 jctXmWDS5Mcl0lc9grUW3Wo7O10CuD7JEQhfN/MiD3y/m/FAkoZjfIhow1nLgfXQWRlb/
	 h2FdUT3Yl1yeTwl9eNpKr7/K2sPSpR1mP4tj5mZae+G2y6g+V2CzBbPOoEb8xfEZ4WH8y
	 7BcHHI11dyqDUNFQza1leHl8Ym0OIbDuY40Nh27ZIaNNAyxqO/VOn7W3LiQouK2cB+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
	b=f22XFdVk/aQLKzjm8m79PduUhJaSahXqD6xDWfPeP0VKqyTBwovqv8mOwFt6fuxbH/IA
	 u48l93uMLoboU7mluw3gpKWLb1CjUcmp2a8XK54DguAHgguzCtNFDoNd4P7VKMYs5JbLZ
	 dKpmeXphMXwALnek3uARo2jKRTMRQoW7GpzKhxjXiDRLFoEf70+TDQtYfBsbdU3nCwnll
	 0tMkZJwbH0T22hqn3ROy9td2e9f2uNc752KG8y3c9WlJNOCEjYF2ZT4WIZhkjBYy+cYVC
	 gq6ezwIHu526HpgP2sKF9y3lJ3kfrNalyL5JxQ50hM0vxmFCwuFiZfsnhekYldRaq7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B92606A338
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 12:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B92606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY1AXhqE
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so447836f8f.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 04:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942530; cv=none;
        d=google.com; s=arc-20260327;
        b=hXG07R6ilIhx7oBBvhuRlY02ZrBD1cuY9FeHuRKArFq86mklUAZvOa/pgqKw9xytsu
         IVXoCHkdbP4eXdeipdeWrzoLrCV5yGEaAH390+kq+vDoASqDigIQwk3Hw0LsBcuLb/Gy
         VLxkmIYy5qEwQc/xM0UqYVpUNA9JpFy4iRqNZh2A4Sm7fkkioFERSIWiKnq9/5tyseCf
         f01CN5HXow+/V+aXf50GZTgVfmxXUPAHmGzd9erV8oZ9PK2Hc0rRVOvsldUb7+PnNcRy
         HTOPdwMSFPGp5SewvpZiDaNlDHpF07eCIFdEYhTkszp8SAASSqqUbjY+P1zTb9GclSRG
         LU/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        fh=++vi8pKu2z09BGZ/8aGIkb/Mo4ntAt6dyXnc1R74QQ4=;
        b=boUs5orAEaD0/9y93Inums7a1stlt3hH4uupC7dXcJv1TWeZONEDRy9tHnfi8YGZQ2
         oJ2d2J3jQeNRPdOi7Q5bspCTIFW+648rDkpJZUFrQxVvwhPx62MMfg1OTf/cx7NezZIQ
         0zxiNQWY0bmVPW1TfhZZfFv+Otqb2jY38DuyMxXxRpgl/vamWrFXvZdcvpcNig4utaN1
         M9vGYviARSMjRll2C2CFKkwnuChDwU6Aqa9zDKPX9aTC28KUjJHJ9GrPd5F5dTzkRUtx
         Q0lPBYlPPTGnsW11nE2BsIwG8aD289HaeEA9oGSdUtsi9sRPmkleE6sRjUfQMCIqOVky
         E5hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942530; x=1798547330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=lY1AXhqEqDypOXqpieB9CIEu+s/tAWQWBSqfU6mxtntlm4TYnahmj9FegA6STa7oIl
         9/NfHnEfP30kJgE0hnWm4O6EbbLd1TTZybObc5Zp1SS9pEjvFguh/DwZJLOpc5ezSgYk
         7hBleKYusDVVopJDAkkycyB3cVReUuRdSR1r3E6Tpb2sqcfe5wJW3Fta/nDVBcw3egxM
         9OKClTO8Xbnf+RYUjX3QxFL9lZzxyc6FhkuOgXndpdFalVB+BmZNTPp9Q2e2POVxfLf/
         xsHUP7gAE5j5Oqw9UAYZMSDhnHpiDGvJ50jrG34LnJ6dsUSjjZn1KPRmJm2vsOiI6v5G
         M2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942530; x=1798547330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NG8xZC4qcBsjgY9WWHC7oQfTnJu0DGCvPKSMX+igVqY=;
        b=1VdgqWBJXsmSluhO5qdSpb/VHnScThxFhTbFIn2EmcyLEpYHLou5DrRaSuThizpxcg
         RdZnzvxz8v4XIneAiXYsHTGYSZuT8mKY7SMvALnsya5viFblItq6F0YtRlAYlU4xuCIg
         N3XnN0eWO2CI2PPY3oGTrnBfT/4EZa8qiCF3fcvsu+BUxzt2Dv3i0hQigMRnrdqKMjeN
         pklBElwOLeDgjuSb2P9dixRW/fimjtwm47iP9r+nOtj/qlG5sKuNcfKgyI/DZDHukaKO
         8GON6B0m+pcn+NBQauGgEwKJXFpFRDtbT1S+oOG5s6NcYpKOFYSPle5JLhKjMwIVM67U
         fGxg==
X-Forwarded-Encrypted: i=1; AL+hErEyuJwa8d6ZlCdn2v+BzuXRmbl+7CWbwJYded+zMrZg8lc28Mvvo0ntSplBRQNkY95qlEW9uqUkdo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHglww/gzpr9IYtr5RXW4v0VFuHrpcwID3ukwc3RLZWgOChxu2a
	laAmjbla9Q0Vmj1QtWvwK1x2ATsBmzbbzy3ZvZhvbJcWBYUP68nO6yOsAG+rFi1+q0vXDaWfQGy
	Fn+bnIgT+IB/hcYRJqli1XvdG+MFZQz8=
X-Gm-Gg: AZFdTZcUm6S81QuNUHj+ye91AzCVORcs1+gEWzdmlAkLPf2+oNwtAx4+i5rkFgEhvmo
	i3o8wNCBwfhCzuN3BLy5LDD/Ehje/kA9TUXEKJhgoMiJaDPSg/j/suL2X7Dd4Jxq1mZl3moS2VI
	AV3bxeC4+E2sxr6XC4xeP7AVm76Jml3r/L/wJJjPFy2NoXt7WDX5uTcQncPQ/me3HXBkpDMKd8x
	fUFpnexXztL/bBlxXxaBRgoyNnmOlRJg+tOaJ9LoB1mWKCfAZ7uXMLHc1sOMknbMJEgL6JdET3C
	6B5PVMIh94D1JFP/ALEkcDOdYxHR8qDsLXqG0nfwc98rbEHGBd2JTLdiyGdPWuhfZEs1iZHBoQc
	km7T7RqlaHDOCxuFiNaVIev3XrEfCcx/iZNdpTwctnc25Br3EwxTkkjp0d1EwDd1CJvG3lwIvm9
	k8HNROzDfyOfZ1R8SMFnCFs44DG6vFV74lkfhjPvsTBBJQ4LTGmMC1AJ4sIt0WXNLMxlnL9gXTx
	zKpfm8urQ==
X-Received: by 2002:a05:6000:3109:b0:4ee:88d2:a572 with SMTP id
 ffacd0b85a97d-4effbcca68emr3262392f8f.44.1797942529656; Tue, 22 Dec 2026
 04:28:49 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:28:23 +0000
X-Gm-Features: Aa3M54qvASiSZomeF-WzTxhF_FoIEyQ-C47ZtCTwyaoYX5PQNgacccf-QGEoetE
Message-ID: <CA+V-a8vPgoFaVt2++iap7EqeV-PixTNwbTGLxEJKXpz9d716Lw@mail.gmail.com>
Subject: Re: [PATCH 5/7] media: rzg2l-cru: csi-2: Prepare driver for more
 generic G2L-like support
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
> Currently, for RZ/G2L-like CSI-2 IP blocks the driver only supports ones
> that are fully compatible with the one found on the RZ/G2L: it hardcodes
> the D-PHY timing table lookup and writes to the CSIDPHYSKW0 register
> unconditionally, which does not exist in the RZ/G3L SoC for example.
>
> Address both of these limitations in preparation for adding RZ/G3L
> support. While at it fix an erroneous comment around the skew register.
>
> No functional changes intended.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 18 +++++++++++++=
-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 59bd0faea8c4..8f6f5cad0764 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,14 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> +       const struct rzg2l_csi2_timings *timings;
> +       unsigned int num_timings;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
>         bool has_system_clk;
> +       bool has_skew_reg;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -393,14 +396,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>         csi2->hsfreq =3D mbps;
>
>         /* Set DPHY timing parameters */
> -       for (i =3D 0; i < ARRAY_SIZE(rzg2l_csi2_global_timings); ++i) {
> -               dphy_timing =3D &rzg2l_csi2_global_timings[i];
> +       for (i =3D 0; i < csi2->info->num_timings; ++i) {
> +               dphy_timing =3D &csi2->info->timings[i];
>
>                 if (csi2->hsfreq <=3D dphy_timing->max_hsfreq)
>                         break;
>         }
>
> -       if (i >=3D ARRAY_SIZE(rzg2l_csi2_global_timings))
> +       if (i >=3D csi2->info->num_timings)
>                 return -EINVAL;
>
>         /* Set D-PHY timing parameters */
> @@ -413,8 +416,9 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *=
csi2)
>         rzg2l_csi2_write(csi2, CSIDPHYTIM0, dphytim0);
>         rzg2l_csi2_write(csi2, CSIDPHYTIM1, dphytim1);
>
> -       /* Enable D-PHY power control 0 */
> -       rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_SKW);
> +       /* Set the default D-PHY skew adjustment. */
> +       if (csi2->info->has_skew_reg)
> +               rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_S=
KW);
>
>         /* Set the EN_BGR bit */
>         rzg2l_csi2_set(csi2, CSIDPHYCTRL0, CSIDPHYCTRL0_EN_BGR);
> @@ -441,11 +445,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> +       .timings =3D rzg2l_csi2_global_timings,
> +       .num_timings =3D ARRAY_SIZE(rzg2l_csi2_global_timings),
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
>         .has_system_clk =3D true,
> +       .has_skew_reg =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -574,6 +581,7 @@ static const struct rzg2l_csi2_info rzv2h_csi2_info =
=3D {
>         .max_width =3D 4096,
>         .max_height =3D 4096,
>         .has_system_clk =3D false,
> +       .has_skew_reg =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
