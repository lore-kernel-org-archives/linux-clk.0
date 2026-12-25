Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195857;
	b=PQPCDRqpd9NTi29PPWnOzyGy6n8u8eaCY2YOFO30PlO0/72xYGlOn8OxaFCnMr2aAjjV
	 t2rqNlxgSSzX6DzdpgGaKLMa6UOVzVlBhtI0UBGwztFoyOnk6orFpSBvqOrBflnstSbLL
	 2mKHm4UX3fqkRi3bOdqzqNNtZvxKOGEgVh3cTKhfBjXgU6AU7FVJ7M7DVFrWzVe5f/pzZ
	 UXs2Bkt4gACtIZyPAFvTBowLksl7qVQxIx4l6dkL8RzE0swQx8GWaAe8F66fM98Npg6g8
	 wOQpnUOAm/zy40wM72pdafgQ53EOaoG0tjw5cqYqw62GMuXVWd7kYnePn7sztnKnhDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
	b=TxuLcuJT/iyIm1kG6lltaoymDDRy4qdQBOTiRSQsF7T+3vW80YGGTWBUXhap/lHbcnVp
	 iMIEB3uMp+fi/cfqIXTVrxb1GP4qgHOb6VAnhfFl9SYEz8eTZR38N3jWIpn383PvmAByu
	 jJ2gdhsBCTB2FCnk/TJofaZAHYEHLIoTF6pTXRNuQmRQ4AFc7q9Lz+MRhfE0103KIHp3r
	 R2k75wkX/i+v6jTLCY8Wc34aQ0DiD8clz2x9VSbphKd5BsRUKeGuQN7DIAelMLQ9tNhXe
	 LVNDPXMc6r09yglNw5M9Lj+EeXu7SWtzGdo76yW6NdFSE9yVo8wXBfaridqfZTTwj1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHXLJ20k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EFC606A31A
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 10:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHXLJ20k
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so5354798eec.0
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 02:50:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195856; cv=none;
        d=google.com; s=arc-20260327;
        b=WtSRqdEIRhtoGaMXDrkaShQ1OqGaPHMGvXdMr6Ydi3RPSEx9mvAmRmgJXX/sgBD1i+
         6N+fp1PCAnLjPMng4EAVoW7ecDdIutyN/M0ALqh68L3Qn8E2sktiaUJv9kYPnaXBuEpp
         p9R0wMbMDqevcQcT4UzwuAV/OJ1x3pF3ka48BpQFqkJ/nYweeDbHeCF5eYQzWMUZAT6E
         lFru1mitrbqktEY3XEXwUE+ssMWneU5QMTGMSKvZ99DIi5NJswwmJuuY5cwECwHG/TtQ
         h+t+aIhlpeeOShvrmVudTxSNQKDlilrkWzfKq6SEcW7n7GJNu6hx2n0fSB7WUyiV4TXq
         bxEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
        fh=5MN9qD+Ny7nCwxq23ZubmSV0gS5ry+3m0cnkJmODPkc=;
        b=BjSTfXERpGMJB/9ULif204QVFAs3ZLzO5kHApF+4TLueFUdM8SVLCdACPQQd9OpuV5
         NjBAS2EQWKH6AkwyY4UFyDxyjgwycRyvAFlvTpKGzWFRZBGDWOMmYtoXoF2NvJwScxAB
         +wk8QC/P0VIJ6G7U+yPJwn2W0fzR5ej/80l8Q6QO3ABhTODqpF4IeKcpjUUwuN3/aF76
         YWuBfq3mvcdlt7mIK7ybTVU/riXZfq+T3s0C5DrC+C+MRpGmdYD0/DkyYLhpfBJgJVqE
         +Mfz0pi+NU+WFPqdsefR/qA1xj25xwBsFccJZqvS3hwTT9LkPgFi11M1/lqjCv6TDyo2
         t8Og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195856; x=1798800656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
        b=gHXLJ20kh/sD6eBevQ0RdxldbA3C4TpNLIS9IU8rAdcRimsuRggOb79HkpHXSNDiq1
         IwU02c4WMau0YiCafB5mI3at+UESnI+vFjxSXTPNQDPiNfC50pCNetcrGdpFkbCI9eAH
         AhqnirrzC+skH3u83/Kd0EgWwzlGBDQul+kiD59mdDn9lejqS6vNu6tuY14qjhKXLHlv
         pp3stQ2vPuC+/J4nomKJrlMeBLbxPrCnUBOitEm0xtq12aLcM9v6aSsbVc+DX889VZOM
         dz11aXtcK3XQquqbbBjvPPF2MIRYCgnQ7PQIdB0oWOHPw/KuL3BcDtz+4+xEEIBeKHNf
         sbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195856; x=1798800656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAh7Sz7dJJCuRcrOYLN7eYUDL/6WTSqxfyAOwGRJQjY=;
        b=mLhZYy7tPXYmQsbLWMel702hv9acL17BxigAjFqbUGthoma4Xw03ZD6eDdVwPyXbdo
         GPWmHnuAVXBkIBZbxewnoo8qaTrPBwSTa8jmNaxXytcN0WzPdRAb5e9LF3BKAjbi4A1P
         PmYFjcC061bHUDQNU2nBUQB2sO4LDn1Ln4vbksaOKS3ipbosUCYvD7BNgNvGZSGfszhi
         EwP836YlAQGyYd8u3VyRJAw4yxE4mZCnK3gYXThz5cLpnlIsTEj2UwKFDDRjH5QE1jmW
         vv18SfbCdt5/seD70kNDaLMCruosLma65X1+Zd4kT7G6S94dSm5CiMsdyD3MgWpYt6v5
         nDPg==
X-Forwarded-Encrypted: i=1; AL+hErGCsdnWUJ3ftM+4oHbZ57lybdxg15ZyXYTIApGlEowlym8SXh7xWUvNXyIhuNqRiRZe8m9xkha9kbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4nHzFw+18JzYLGkTVwove+ZED/CsG5CL+hI7vUjrvRoEUuljb
	zImR0rIKCu7YKydu6AOuNX5X/8bV//i5EjPPe/jDTBpgYOnx9my98FrIyBjRopiJEpnzUXgi9Af
	0LZM1yaXDZrHZDRKYfeJ4aEFqKBrGXT6DDTt8
X-Gm-Gg: AZFdTZcFAKx8uypsOA7CbMaONVrXPENnF1L7uk8mY5Qm6OyOI59UCkYV/EH3917mpzY
	uk09/tPT1uRF5IsT6346nV5/U0Z0I9qW0D/exR4trmKv1Aj0Ze/XanYa87yP9cuFCHWxIxv4Gh2
	w3wLFNen7GWA5iEfHMp/aRBsqxLxN3CdjjC+Tj1AveQEMCaUQHJKU13QUFf7ujc8Fbp8XG6uULU
	+T+rZXrW83vzPnO6/G/hJerBjjl111lQIaauBKTl551uaNTT+zfN6D5wRidWeM8yprS+Vc7Cg6s
	WsLXcFl9BG+c4lEb1IGFRWIhYCKxVcYYY3IIFxNACs+k/FMakrJF5nkPvc6EgUNlLK/EH4OXKRB
	1JsvXrSRKoaYoNT2ze56MvhQmBFZzGa/7NxXPJUsuuHQxCyyZKYUJ0BF7gSSzmsP0E/lmciN7Qz
	UNo23IgQGpsK3X5d1LaFpDVDG0oDvFM8gqjnv0dNejriiWDr6VoL8luJK1aBol6KJRT0nuftM1
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-38b2783ccdfmr16843450eec.9.1798195856164; Fri, 25 Dec 2026
 02:50:56 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-tegra114-disp-clk-init-v1-1-4b676e0531b1@gmail.com>
In-Reply-To: <20261225-tegra114-disp-clk-init-v1-1-4b676e0531b1@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 25 Dec 2026 12:50:44 +0200
X-Gm-Features: Aa3M54rZ8JuivHuCqxgZH6T6dHgDfyyngQIg3e13JLPVi4ZxI-9PPFclx19nVz8
Message-ID: <CAPVz0n3wPR1u90Fu5Pp1SM+fOcf82wKR41zBMhVkyk-rj0oZPg@mail.gmail.com>
Subject: Re: [PATCH] clk: tegra114: Do not pre-initialize display clocks parent
To: azkali.limited@gmail.com
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 25 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09:1=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> init_table[] in clk-tegra114.c still reparents TEGRA114_CLK_DISP1 and
> TEGRA114_CLK_DISP2 to TEGRA114_CLK_PLL_P at arch_initcall.
>
> Because tegra_clk_disp1 has no CLK_SET_PARENT_GATE, clk_set_parent()
> immediately switches CLK_SOURCE_DISP1 away from PLL_D_OUT0 while the
> bootloader display is scanning out, desynchronizing the pixel clock from
> the DSI bit clock when simple-framebuffer/simpledrm is used.
>
> As in commit cb98598e68aa ("clk: tegra20/30: Don't pre-initialize
> displays parent clock"), pre-setting the parent is unnecessary because
> tegra-drm explicitly selects the proper parent in tegra_dc_commit_state()=
.
> Tegra20, Tegra30, Tegra124, and Tegra210 already omit DISP1/DISP2 from
> init_table[].
>
> This is a complementary fix for the simple-framebuffer node in the LG
> LH500WX1-SD03 panel series (v3). Tested on an NVIDIA SHIELD Portable
> (tegra114-roth) with simpledrm and tegra-drm across boot and DPMS cycles.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> I reviewed and tested this change on the NVIDIA SHIELD Portable.
> An AI assistant helped identify the init_table[] reparenting, drafted
> this commit message, and ran the builds and on-device tests.
> ---
>  drivers/clk/tegra/clk-tegra114.c | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-teg=
ra114.c
> index 392eacf91e35..bace0c657eac 100644
> --- a/drivers/clk/tegra/clk-tegra114.c
> +++ b/drivers/clk/tegra/clk-tegra114.c
> @@ -1151,8 +1151,6 @@ static struct tegra_clk_init_table init_table[] __i=
nitdata =3D {
>         { TEGRA114_CLK_HOST1X, TEGRA114_CLK_PLL_P, 136000000, 0 },
>         { TEGRA114_CLK_DFLL_SOC, TEGRA114_CLK_PLL_P, 51000000, 1 },
>         { TEGRA114_CLK_DFLL_REF, TEGRA114_CLK_PLL_P, 51000000, 1 },
> -       { TEGRA114_CLK_DISP1, TEGRA114_CLK_PLL_P, 0, 0 },
> -       { TEGRA114_CLK_DISP2, TEGRA114_CLK_PLL_P, 0, 0 },
>         { TEGRA114_CLK_GR2D, TEGRA114_CLK_PLL_C2, 300000000, 0 },
>         { TEGRA114_CLK_GR3D, TEGRA114_CLK_PLL_C2, 300000000, 0 },
>         { TEGRA114_CLK_DSIALP, TEGRA114_CLK_PLL_P, 68000000, 0 },
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261225-tegra114-disp-clk-init-9ed28b63bac5
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>

This one is valid. If bootloader sets TEGRA114_CLK_DISP1 parent to
PLLD, switching back to PLLP will cause hang.

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
