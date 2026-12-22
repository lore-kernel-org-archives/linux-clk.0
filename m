Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942411;
	b=dSO9KM+38Mu3ZhNfXqbR0cHA7Y9WlPtlU71BO4+ZCy9SPP1Z5qCVOWvGKNeFx+xVM8Xp
	 vWhjq0X9alTd6c3U4ap/2jxVdUcqoy0hSL3aRMoBg2O9E7JxyjuFdh5cpkmCsKmoJ5C//
	 9Klfg41pvnhfVBS5XEiHFhD8OE6m2TcdCRyiUyEKjCuH/C1GNih4lHeo7ifRG8OS0X+vh
	 iycxut5afv1ZVPuso+Cr5X19S3GuTIGw+VtJGNxAURv/p/GCfb8PjyhNxN1huxEBInCyH
	 rgq4F2jJaIAwPZW4ULogCKlgKa3M86hA2MDrqf184lT6Gg58EXQM0oI9oVJmWBrOTJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
	b=SxUdJ7TfhbYv4AtjZ+6G67O4kC8/Z+I4oAfhikx2cxuD3ySD6VwDVZcjnJ2dGF8Aa6Q9
	 +H3cqXhA7oslaImdmdpT/S3WWqmHE5pHK0U40D2541M7Sb2x0MLp+htdocu/kw78MuNNL
	 1ZxdKlQ78+55DTpa8W6UoklUzKyjt/WXnSjHRLkcHRwaBBJFsHRO0jN43ateIlas3g4ff
	 BXcTvlQnSL17mzIUKV7rgOc6KeoNIXgAJ7oKSjsS9R3ASIIMJLyGfTgSjbPg52jekFygE
	 5qtRRaBW7z5MOwMu/hFZCM0EP0uXU3ufKonV+ybOinDdwlFSbcvkExhCsEfwSud5FDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D3B606A336
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 12:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D3B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usNDcIQx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso414280f8f.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 04:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942409; cv=none;
        d=google.com; s=arc-20260327;
        b=lfjjGALPxVrJcvpnh8cMVCZCuHL1WTc+0QCAR6nEUbJbsnXwL0Lg2yB/IdYCEsXogD
         egxIDkaCBwDjLUC3XI0HAooBGA8eoG/19mENniy+bpUndDKAaHcjK6ykAEPL6nVx+PDu
         h+8WDthy+GWZu3jzwj1Ap9F2iDqFCf4cRWmII+DgINkCPgOL/+fKXdJfSFsvjeIIKDTg
         RPj5GH/jr1ZJGQT5rc/QfuHcb6GM/k/JMHFsji6yPiDZ8C69KqVzcDfLQkCqvyAwdLtM
         lPqA7c7EK6wuLyTFr9CdT4j4mm2qSkU6xigHS9qZ5SJni15dGw7P2YeQI7M4ZbEsfVD0
         5cxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        fh=N+3zRv53goaQDmys486fWZ8fAYcKQZCGpT3kx8MeAko=;
        b=H2C72eVWYQBV+16eWIMuo6UW+5wYH9M25LnjWeuznNOL+7P0+Zjdy3Z5aT+qQWhlfA
         DykQzdqWcCZxzLGziV9Ub9m+aI4phYeLICN+5n1lQa0NO5rc+hc3ejY2khxB+bz86NEr
         8WqZQW3Ug6y1Fd0a1PnIH5pCnRcvdYoVX19aXhYH8JoTLCNfQRhB0lfdMAC6qwHfEged
         dVH+ZowrXc7mWurtpK8V2mi4+DsOCN3+WylFaqoty5tyZceqeWp0vi8k4SU7tWZ+3Ccn
         mATYVTML6B/kpCd2KY6YUyAXGPY+5nZrQ/Wh1W8HhlUex/KIVLKnjOD2R7T+eiT24Nmr
         9gvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942409; x=1798547209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=usNDcIQxLHZo+Nm2xFoguS+1Ebt15RAKVnEfSp9tkMKcyO9DSQsM9oXWERHwVPkw3O
         zwdih+TtrdtDzEJX3RZchqbBs5QixUVY3kNFn7sFpJkwTfy5jHu7YKsnj6EDaAOn28nn
         9TYFVax6kFB0YMXDM9IDeIB869LG+jp9FQtzFQZmcSifeIYQBSUsrc9LuTJTMWIjks0d
         o2cDQ7fNqCogqA+/W+uutEUm+wXU6ugH7B/osi4k/vPoyc0xf2w/SC7f2noFqhQkyMMc
         7z3t5qTfMw9KKYFwSuswQbe6NtbZb2Qxo8brOgM1INXkvh6g5u0i5zEbf0o1w77NicZ1
         R1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942409; x=1798547209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQx5JM0TLFstdXt+YQ5CDi38JmrASkzdBYy+TxIqKU4=;
        b=iuublKHzpdaFSmIFEHbLmsJjMsJr3DmQ5Tac5kLB3V72QIAqkOsru8MnAnQonKQune
         vnIi+VPQuSYVRTzdJdFEAhHFtp+DiUd51AfquiPiGgtNucmrNIB+8FE1rvKHzz9yHQ1K
         0TwRwdM32A5wCkJhejzdWNplX44EJdV5ETCJT7lhLRz3LqkYVMhE22RLq7Wq5jsK/Srq
         fVV/KT2b8FqijjHXntxT1niX6fZVZ29JbT16IDw1+Gc5DPwJkcOYahAiE1NckI2ARtbG
         pds6KKdXZvplC2EAYPP3qVLbTgTQ8gA3tqM9kkZvYi9kJKgFkfT1ZtTyg6ToaDSYFHR7
         dKVg==
X-Forwarded-Encrypted: i=1; AL+hErGHBlHjT5RUC/M314X42U0QGKtYWYOMG+VMeJCrP7MLAbQvYTnC3bvyxfD0l+1ugAU+25UfOgEkkzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCxxYh4VOorqh0tpzYYgaRLDFsJtILUiBemV/BW5uQV+cGJfLy
	9u+R9LJGN+OfVGFkGIC8cVh3MGVXvD68hWz0kf5Jpi5V4G+HeYTJS93WWS+q+Kwe35BgskMgLAs
	fiDUcbayiXTXdpko9nxOHJwUJIcTA1vI=
X-Gm-Gg: AZFdTZdtnBsRopar3cNa2pwPwVVxkJQ8SCppyjDngJC4iGZuSHfJFjzVSOdOdLx67RH
	K4SkedfyuQYSZk6QFMrI5ykl/Gx/oqUGH/DGaLdQb3ZswbJsnIJNo/+hdAxSlVk3dJBrUN9/0Fi
	Wub4s+TInxKeGcptK0MwcQ8nH6HCAUbDGyJ+FcY1omZkumVhf5hxdT/QEKTIqC+dFnr7P9tAZMp
	hPOHPRMuvhFcK1V4mgbA5mqrgqvZZEsHBZ3vEHCt4vR8EAUNlaqrn3KEiYTYfGUu+CjZJTMcCFU
	VqIk8By2O5on94QPUxV6NWmc7n/xYeoyL4vU3tKb5sYPKlwl1dcSlo+2+QdR32IyvmBPFEQ+xtr
	vGpHrVzP+9YAeCTnh9IlnqCYk8RCjmzLzCIwRQYPPIofq4mrWvQVxyTPOWPxxg0VrvPPhsrUcj5
	OYo3sTXopqwrxME3I8tJvn6VjnKeV3cA+HO/SEytJE6GoxmHGpNj87fv+ANZYMyWX6RJr7p7n+L
	aaxCPDdrw==
X-Received: by 2002:a05:6000:45ca:b0:4ef:bb72:d9ca with SMTP id
 ffacd0b85a97d-4effbcbb84cmr2665816f8f.13.1797942408600; Tue, 22 Dec 2026
 04:26:48 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:26:22 +0000
X-Gm-Features: Aa3M54ryrDzMFH8UxqkU5kEDyOrP4UhoGb4MwLfzS0V37CoRqUsBp0GrljSvV94
Message-ID: <CA+V-a8s0OhU8YJy_bPEc2Opoq_trFNhhBdLms9pWR94nD6thwA@mail.gmail.com>
Subject: Re: [PATCH 4/7] media: rzg2l-cru: csi-2: Reorder struct
 rzg2l_csi2_info to avoid holes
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

On Wed, Dec 16, 2026 at 11:42=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Move the bool in struct rzg2l_csi2_info to the end of the struct to
> avoid holes. Move the assignment of the bool in the instances of the
> struct for consistency.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index ffa2f138cbac..59bd0faea8c4 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -129,11 +129,11 @@ struct rzg2l_csi2 {
>  struct rzg2l_csi2_info {
>         int (*dphy_enable)(struct rzg2l_csi2 *csi2);
>         int (*dphy_disable)(struct rzg2l_csi2 *csi2);
> -       bool has_system_clk;
>         unsigned int min_width;
>         unsigned int min_height;
>         unsigned int max_width;
>         unsigned int max_height;
> +       bool has_system_clk;
>  };
>
>  struct rzg2l_csi2_timings {
> @@ -441,11 +441,11 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzg2l_csi2_info =3D {
>         .dphy_enable =3D rzg2l_csi2_dphy_enable,
>         .dphy_disable =3D rzg2l_csi2_dphy_disable,
> -       .has_system_clk =3D true,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 2800,
>         .max_height =3D 4095,
> +       .has_system_clk =3D true,
>  };
>
>  static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
> @@ -569,11 +569,11 @@ static int rzv2h_csi2_dphy_enable(struct rzg2l_csi2=
 *csi2)
>  static const struct rzg2l_csi2_info rzv2h_csi2_info =3D {
>         .dphy_enable =3D rzv2h_csi2_dphy_enable,
>         .dphy_disable =3D rzv2h_csi2_dphy_disable,
> -       .has_system_clk =3D false,
>         .min_width =3D 320,
>         .min_height =3D 240,
>         .max_width =3D 4096,
>         .max_height =3D 4096,
> +       .has_system_clk =3D false,
>  };
>
>  static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)
>
> --
> 2.56.1
>
>
