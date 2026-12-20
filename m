Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775621;
	b=lBTlz+5I9BEVIOtzVM/B/qsnaTER8/dcDgwDULUqR+6PgphV7I6Hqu5zWBn+cacqrSbm
	 qd17YC7uSODwFkGDwcdparNCEL/u6FzuOYtARRBYtBZD0T+yXYKg6xCnXtNtWTIITxvgh
	 3OBd0PV6o9t4UwBhjjOZ9wNHUQpnX+shWqIY0Wltuo8Sb6UfwT3h+sY/SONKGOCNY6GHr
	 owIAujkjj+2/lkEJmIbRL7LSsaaNJQNp9RShqySRi/AYMXRth9RRB8su4KzPR+EHZduU3
	 VFzFlLsqP/jomqOp8P2V3sKr1gFKIU0HYiwA9DDGZYnMPqRpsohZDhMq2bXhETgJHlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
	b=E/iViQVeCgI4tZhEV56rjXpqh5aGWTk+3HGivPfacV5mz50XD+5fKjVpFCGUoDM+TCwK
	 HpWlxBpu913t8mr3Y4b2KwV8fwDDFk3jhzbd/otJxgjstxhRg/kVz3Oq1lZ7m81+3A5ae
	 mNw13Mt/udF/Ice9c0WW8NwJKBbQj3a0f5zsxtt+PXRgpe+yWfgcHFteVn2n/QChUe44c
	 yyovOCIIsnw5rYnIoxmFRU5scn5ppOnWVfHTSjQ1YIIs5eFCX7YijW7+sg9dbJZm+nPA1
	 dulNql97G/H/FUenKBDEM5XffxmhNgQ6gR42CHezxk2FSHwyIq3XINRSTJ+EEM94aRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lssk7+lp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFC1606A333
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFC1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lssk7+lp
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56075a8ef5cso5690591cf.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 06:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775620; cv=none;
        d=google.com; s=arc-20260327;
        b=liSPR3UWLBhpkEq327SJrTqT1u0czfAk+4b5XVbb3QT+JR0q83xdy2WtIl3FMZkl65
         mZWW18s2PMYVLJvWVgeY3CYJPv1ceBB255H01jKsfsdCcCFWZrvrKos9gqv/hGhZMxt5
         T1gzpvYddpZK4iuKceZZe8itSEzH8I38mX3dnCAl2ggycMWv661uZEiEpE+JZKBOfSIk
         tfauMrcmkYX6DGdvbrfAwqr/A70uHMhqDQmvXROadsFn+Sgy0gXL8R3RCJcYWc8aI3sX
         GoGrLySeH2S8xMyahWteKbtYrD5c5BWDRq1EQO9OmD0lickOqcwEBnMnqDTfmnOJH2dX
         no3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        fh=V/ukXZO73dvAozbgu5Jumom8Fc/fd2M/TlIKF/Ffn7Q=;
        b=HeGLGdXg8T2NmgJWeEC1mMpI+NdmKgs7l8A8AT03NdvBrMvK+jXOHc8dhTkmwMgZNN
         f7tWLxL68d4xmp/vJZo/m/kIuOMIY3R702W6TllV8H7v/sIj14xQXr2Y9+QZshMtIzKH
         SpKAUFgCcdwDd67PSOmdZknz0xeKR5LhjQha4vV2tUkXPVItKBhUey9SKlqYVFkvTSut
         7Wt0lSAGRn/EY+YAi2N1WTzNEh8rR50jG4EyT7ohUtZ3Y0+rTj4Ym0J3j6blJJ/Ac9/T
         fcYU+Yga9sNooX/RZUPatnoa1ytBd9T0oV5jZfXJnwEBwIXOdDcNjPmOYzomFvzA0WFk
         L3CA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775620; x=1798380420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=lssk7+lp2pDdY3Gx2KuVSWCRJcc6Ft7GPdy9zOJxhN9YBH8tXOCdf9gAFq925LYGGa
         J1zDSWr4ypcp6rHJJvjKVXe4i0t5D0FCafn5y+Ln16PZHSxdQ482bJ92MmksptrgK+OF
         uS4joY50kqbW5xw94AjNkjKZqpOdygXNvmpihfeQameXiibpy0kAKrMsaT5MHtLpVWMo
         Pvw10sgFgm3YMZMcZdWDWyEm84+u6cTjdpgEqorsyxqols5XJQQbQGUwqkNTxgj6+1fr
         uiJKo8QNQijnJ3xZ4JY1+cJxuTN8dPMO7yoShteBe5M+HShQhzi2fVPsOb2lKBHCMYN9
         ryrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775620; x=1798380420;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=yrOyzJ0BZMU3xkoubIDcjpZ8wZsKod2nZynszB6EESschTLqF94FvYxkIcM4j2Gg67
         msYckfprqRJVtdGaWu62fPRSstCLzgn0yiV0uFJfl9X9umtf40sHBkuy8goUpsGF0His
         Hn8C75BEFKbWqK/m99HRmSkeecx+zO7fqGncUTqirgkt3Nsd5stnC/D9uOHBWL+wT/Yp
         FpW/t2mkSFo5rMYV27zG92bSAU0SUcqCAJF7Tr4GOQfF13NcI0CdOWb2NsHETyROHgpe
         9C/+mwd+8wPszKFGoWqocnyzGBSkHRE6M+FM2bUZSYcBBAdXC93Zu/9J32jEGcjxBunO
         2NZw==
X-Forwarded-Encrypted: i=1; AL+hErHgnmEnSYBcAA60Iq8pXpRcmboFXxtuowUGmqjvWUyOMFGuErMnt0/k+4CxgIKJYBbua+zpmhJuBdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdTRQkypGmbF7lAfCU+AgQYUVo1QiVSxr37ft7VLeb3jSLol1M
	4g9/6Te++PZ3hX5tV6bij5x81p/HV96Hh/nDVuHX5aTk8+FV33udkMpNtYbYEH8pAE62btYXjoC
	IiqWo5ySXvr80w/qOgsX0VDieQMPNsQM=
X-Gm-Gg: AZFdTZd6IK+2Js7/Bhk68bxN89viKZeU2a3WhnZgIzS+Sr9PRcMIc9nrZnkad+P+LU/
	+u3nMs+R2tt0hTnia0tfmzoMgkxjjzTVzDOy6R74wZ8zqB6DSKIQSiJ27pjmO/5N6GgMyn197zH
	h1+j6B6H+NpB/HyZ5J1s7nj6po0MHCQB0kzzqBmoqm+QBDhQWSL5U4IH+6RCE9o0inqofN7rAn0
	Qn1115QzXGmEek1pZhJwc/1u1PWMb5ikR77+q+l0Run1zGUgOrX7HSdT/fXliyHfNTVF8LzFaxa
	P2gSFDfzoaeK+LCRqHI0B7pSBTPRYwD+DkoT4bLlJqZtzabCOcIdroquyL2x2+2rV0jT+70VjIx
	oMh/mf0va7zU+YTDh9BBACU8e0thPZUz9QcM7LldF3QyXboAdSDZs1NKFQsbkSE6BlyXBzvkI9j
	w1LQahFBoxpVg1s/Q=
X-Received: by 2002:a05:622a:34b:b0:560:74bc:e97b with SMTP id
 d75a77b69052e-560750aac3emr43156441cf.70.1797775619311; Sun, 20 Dec 2026
 06:06:59 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278632@kernel.org>
In-Reply-To: <sashiko-outbox-278632@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:06:48 +0000
X-Gm-Features: Aa3M54oV95RqGAQ-45rpnKE7J8p6NRWXv1gOALH5fLfh-5TLyZGFqDPUVFrKrsw
Message-ID: <CADT+UeCjjk244aGHuE09VyQRoFgMDMB-vH22j43_bwEK3L4YqQ@mail.gmail.com>
Subject: Re: [PATCH v2 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] arm64: dts: renesas: undocumented RZ/T2N root compatibles in
>   renesas.yaml
> - [Low] arm64: dts: renesas: undocumented r9a07g076-rsci compatible on
>   sci1

These are documented. First one is queued for renesas-soc tree for 7.6

The later one send to serial subsystem and is under review.

Cheers,
Biju
