Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798424880;
	b=t7l02s8Tn/WSuXhexVIYC9NfrMhm5pwjwDiHisd6aITNsF6C2QPb3XJbv2agINVT5fEU
	 LMLLPnSGxPyLN4fUqvQMwjNU08pk7AUHDYiwy4m1ytJAs287HWldKSjmSGy0IxnGuTQld
	 xJ1qQtV27Thiaodsnzx4fLTKufQcM6Pbv8OoQL9JCSlwDVkIzEbuGgUcL5y8fL+VdG68g
	 6s6RARYmoRJBaprg+u5kicoc7sgAFbq91w+TPqi4e/XKWuW2SZ/KpkfLf84oa3WWjbmU9
	 6f19SasyENnnRlHDznHtjVPF76MxNK6YkvU177AhXMP5DNEWoY5rN7H+hvCZrRtbpsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
	b=IQ9V7289aNd8XHEe0SjHhlVdXUgglVUH2o/oA2jJMN1Gw67ac9/x88Hb6iMQJllaNKrj
	 MQswpMT/FMTzb275UvY6VXrMhNASnOHbV+bUe/0cQ9QEZdN0mnRl5VxSRO6HLWY6AsK5R
	 RqBOQ4NJjFiiuT2XflMUZZkkVyUtghk38OgUw2Y67cdYB5nRhpYF8ZO+7Mrxm5/5IyZai
	 wloIip/iXmNmcQ84nYPk9aPSKbeHKQC//y41p1GqW1qzsjzGaSpOpeI9+MWWmy0gtxUrN
	 W/MUw+agQ1EwkeTdaEzYNztja7t4O+eRRFJLyuwYmDusxvLnIkzh6liudEu0VZVsYpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nWSZT/XO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7AE606A682
	for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 02:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7AE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWSZT/XO
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92489d5040fso42808876d6.0
        for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 18:27:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798424879; cv=none;
        d=google.com; s=arc-20260327;
        b=XJFpxKVetwBEo0XtJZTeqkkjmp9+pl5D077P77uBY7AHk+qisMSagp1dA59m6dlkoc
         wyXIdOw9BnvI5iRRNjQEeNprj5oee/3UWtC4fq7P2CCz9TMci7YTNyqzGTKW0t7h1TxM
         RTy5xpdxYS2vhH6kg48xEkDPgw8nKfkTmkW2OMF0hXhxt/U0SDt4Ed9figybhlYECyp0
         vjA/vVOr/4aHzFs8s8gBQWBhkLWSZnHNyPRlSzN3rJDdjDRGSxOYtHZRY06hYHBFfku9
         EJsSPa3tUCMkyFOEB9aj6vhzejtGiLRQ+8ppVwWgCFcjzBEskRJzYUNWwEYidqy8FEKW
         KTUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        fh=jf8HzkpoID8nUWsyJUw0GQzZocbe7OtsZksMfUEhr6w=;
        b=IJ6gSLC4eAR9hsMnkRrvF2JBLFIBDQ3jOHXHbo/KYHgFIfrsEfjjYBPIqyodn2RysE
         Y7eANbSSwFzyaImz/pkx+HJAnmx5xuRzlis66DWBTsO8H/h63riYk7F6HjDMsf/eYxHK
         4jdDVuEZZfR3WU/7YONaWyU8yYFB/1TfzpeeFs26tjWFT1K5cKQEqsaj1BAIWWeIZN5M
         dxCN8jvP7PjO5WPSJZqaPMobh2uecE1OI7lzSxmZSVP7a4Yb3pXGXKz8utdePjiOIbGK
         LRuxKVZMLd6Z9zb6nrosDZ0uOk5fMP6dJrD21fQ2whyrvXCorO0hntrrCF/FwmeoXF1q
         kcbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798424879; x=1799029679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        b=nWSZT/XOc6scqrravSgcWqws/a54fw9rF2h69mDkjrzmrZlycsDQT61Zx4jxJvC8Co
         hzMpK/vSJyvZDstkDAgzuP8YJC9PClcc9CSWfIlT1UzI7msvOi18Sh7LUK0dIBYPCfrm
         r15At9xqBnvPAHIMzFgkWMge85iBJqiTHrW3RmhvA6vk4t0qQ0S5SxbjCgbVeLb7HuBt
         ze4HyRX0FrHlYVDHDmFYI4GKls4Mt21AhmzJwPIgpaS9DHUksr/d/pHB2hpSDF7nhBy3
         JAe1YWR6AzoEACjEOOJWx7unUF/VNK+rSRAOVWSvIwS5yGY4BiJCHFQouP3nYWh/bROE
         u7ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798424879; x=1799029679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        b=FWvaR4RUq1G+4Wo5pH4B15WnfMQ1MbMILwJSyWTpDIMzDs7Hm/FMh+TgmfPWkM1A2l
         +GqhwWb6z0kYjwwN6166IdvIq8SiZrlJrALlvFQDyHAn5OAEqHZUSSq/Sg7wHzmAbP9V
         ueztDSc3IlsN7z0T9JuLyQKfYuS+uHIr14B5kGnPMssBe4bpiR8bB8/suAF+A2OmsM+q
         c3ds7NeHvk8GiydykXtAX2mWbwoqf0w+2KpggsRp2jPUBIv7c4TowZi+8X3h1rUlrUSi
         VgSYhBxW/GyN0mBoSCp4qHP3f797o3nHcKV/YUFmIQMKSx0bGqmp3GNDQ6t4HE5BN+/g
         SLVw==
X-Gm-Message-State: AB4q+uGNS84C0FZeQ+3cotgcrlstTn9m2ROAVD0zb5tWjOZRo/gi4MGk
	YU8w171XiwM0E0frCSe3PKNWcZGZgXKSTpK2ygTt8DVKy02l+2ZPlStPValIelqi0bO3/Fa1c+f
	HU/aWj4n8+X3o6l3glaC0za3mj/Y8EYQ=
X-Gm-Gg: AZFdTZcFYEyiq0f8KFbM00TTXNygaPpq8F6+njA8IKctiM318OT+6OfkSMXA2vl1kry
	F1IebJztQHaZyqAQMZy9r4pzPtWOtfvbpvkqDLsrWBIdp73lJRkeiiccbd5mL7RwVOEjj+ocTGw
	M2bdzdUdHf3eDEDgBXpw4hCmt6VHkjV6LlpECl6X3nSmsjkfn7rDYheTlowXVcRP3UYFysxjnSc
	rm4c2lOJVXQ85xXExUyWfxeNXHFYPlaYz2gYc65ipiYXow/rYeQlvSlGZHqfEg+NG/Fn+32uDna
	Wvi14rCB6wkv8D+9QfSmwqSb2QYB2qBeGJkpHJAkkLM7sqzyA7aYp6HSkRyio5IJZhMTTVXsxfH
	oRQptioa5QI4HbPTYXZiT1do+FvDg0Xq1MHNYgrJ/Bx8ZOVIz2oL7LBh4iQ==
X-Received: by 2002:ad4:5e88:0:b0:924:87ad:30f2 with SMTP id
 6a1803df08f44-9249fc97c58mr336688786d6.23.1798424878880; Sun, 27 Dec 2026
 18:27:58 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
 <20261227-lumia-03-clk-rcg-dsi-v1-2-92ddf380ee8b@gmail.com> <sashiko-outbox-289146@kernel.org>
In-Reply-To: <sashiko-outbox-289146@kernel.org>
From: 512KB <0x200kb@gmail.com>
Date: Mon, 28 Dec 2026 10:28:00 +0800
X-Gm-Features: Aa3M54qaSD3VbnyyAJHC-2U5FGjAz0uHGolyyNfO2sP8aevTAFrLvYjyW2ztgWc
Message-ID: <CANBr_bobjaDnbwMVB5dDSQ=HVmG5OMuZhL=Tk8XRDjWFsWLQtw@mail.gmail.com>
Subject: Re: [PATCH 2/2] clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for catching this.

Agreed that switching clk_rcg_esc_determine_rate() and
clk_rcg_esc_set_rate() to DIV_ROUND_UP() breaks dsi_calc_clk_rate_v2()
(which passes a floor-truncated escape clock rate) and inflates the
divider past pre_div_max when src_rate is not an exact multiple of
div.

Maintainers, please drop this patch (2/2). I have dropped it from v2
and resent patch 1 standalone as "[PATCH v2] clk: qcom: clk-rcg:
Bypass pre-divider in clk_rcg_bypass2_set_rate()" (Message-Id:
20261227-lumia-03-clk-rcg-dsi-v2-1-d64c12aca35a@gmail.com).

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8827=E6=97=A5=E5=91=
=A8=E6=97=A5 02:13=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] clk: qcom: clk_rcg_esc_set_rate() inflates div and silently
>   fails at max
> - [High] clk: qcom: clk_rcg_esc_determine_rate() rejects
>   dsi_calc_clk_rate_v2() rates
> --
>
> commit 6c04ec01201c1fb64dd762eaa232ec998bd463e4
> Author: Bin Kong <0x200kb@gmail.com>
>
> clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops
>
> This commit switches clk_rcg_esc_determine_rate() and
> clk_rcg_esc_set_rate() from truncating division to DIV_ROUND_UP() when
> computing the pre-divider.
>
> > diff --git a/drivers/clk/qcom/clk-rcg.c b/drivers/clk/qcom/clk-rcg.c
> > index 4c47e8b85dfd1..97d9c0077e684 100644
> > --- a/drivers/clk/qcom/clk-rcg.c
> > +++ b/drivers/clk/qcom/clk-rcg.c
> > @@ -691,7 +691,7 @@ static int clk_rcg_esc_determine_rate(struct clk_hw=
 *hw,
> >
> >       src_rate =3D clk_hw_get_rate(req->best_parent_hw);
> >
> > -     div =3D src_rate / req->rate;
> > +     div =3D DIV_ROUND_UP(src_rate, req->rate);
> >
> >       if (div >=3D 1 && div <=3D pre_div_max) {
> >               req->best_parent_rate =3D src_rate;
>
> [Severity: High]
> Can this break DSI link setup for dsi_calc_clk_rate_v2()?
>
> The only in-tree users of clk_rcg_esc_ops are dsi1_esc_src and dsi2_esc_s=
rc
> (pre_div_max =3D 16).  In drivers/gpu/drm/msm/dsi/dsi_host.c,
> dsi_calc_clk_rate_v2() computes esc_clk_rate =3D byte_clk_rate / esc_div =
with
> truncating division and passes that rate to clk_set_rate().
>
> When byte_clk_rate is not divisible by esc_div, DIV_ROUND_UP() rounds up =
to
> esc_div + 1.  At esc_div =3D=3D 16 this returns -EINVAL and regresses DSI=
 link
> bring-up; for smaller esc_div it programs a slower clock than the rate
> passed to msm_dsi_dphy_timing_calc().
>
> dsi_calc_clk_rate_v2() would also need to stop passing a floor-truncated
> rate (for example, using DIV_ROUND_UP(byte_clk_rate, esc_div)).
>
> > @@ -728,7 +728,7 @@ static int clk_rcg_esc_set_rate(struct clk_hw *hw, =
unsigned long rate,
> >               }
> >       }
> >
> > -     div =3D parent_rate / rate;
> > +     div =3D DIV_ROUND_UP(parent_rate, rate);
> >
> >       if (div >=3D 1 && div <=3D pre_div_max) {
> >               f.pre_div =3D div;
>
> [Severity: High]
> Will clk_rcg_esc_set_rate() inflate div and silently fail at pre_div_max?
>
> clk_rcg_esc_determine_rate() still computes req->rate =3D src_rate / div =
with
> truncating division.  When src_rate % div !=3D 0, DIV_ROUND_UP(parent_rat=
e,
> rate) here computes at least div + 1 instead of recovering div.
>
> When div =3D=3D pre_div_max (16 on MSM8960) with a remainder, this comput=
es 17
> and returns -EINVAL without updating ns_reg.  Because clk_change_rate()
> ignores the return value of ops->set_rate(), clk_set_rate() silently
> succeeds while leaving the hardware divider stale.
>
> For smaller dividers, this programs a lower rate than determine_rate()
> reported, breaking PRE_RATE_CHANGE/POST_RATE_CHANGE notifier symmetry on
> repeated calls.  Rounding req->rate up with DIV_ROUND_UP_ULL() (as in
> divider_determine_rate()) would let set_rate() recover the same divider.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-03=
-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com?part=3D2
