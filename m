Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798899105;
	b=cyBg9WT2coapf5EedbkWhMBw1cSm9RO/NUg1q8lVnBOoYmUWCHUpMsuYCqcf3pzqmssH
	 Fkl6DLwBOXCnXe+mHH2vuafXBDPvvnuMpnB6gw5579puQ6TOfYLCs1n1W8/eJEUlu1NwH
	 z/VGJydE2l9fOe+Pa41Lhm03DLhmeOVNpv+6JhMsfpXmTRa+cyKj4sfLnrGJz77pT1qJw
	 njCNdKfhh/tQeW2kSA1wlSh+fIvBxSRviILhDHH4fNU1m8J0OHnN64+dBgw/AFvSoJDoL
	 0H2Q9KQx99gikr5REUYdahY2vhITTvtZmwPlzSlXADNuAr1X1/oxOXEwRd9h+8XoZHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
	b=3RR8b3iqF/oKpgW9xOShVSN6kbbRdJxOFuDlHOapnYCQu7FNzfupB5FVIT/CvczvpSGC
	 Bwo0ivTbpWRcEUjp0eccg3zq9HoTZNBTGIXaywvQAhj4h09MOuNnxBqgXit5Nh40d4lfR
	 5vzMQLSUq0veME+W0BitHxlfgmTHCgyQBryKoBK+r0rTgsr/X3dM1hjydR0Gie9sLWPYt
	 UquNRxIkT066Jz9vTvi2r/o8LuZwxSsdI//PZDNY2hhPV4I/yOg9WD/Sw6OB8EKAZiA1L
	 77pBzcq8ejmy1zeQP4JD3OpxgKISYLmxUZuRKU/HSjUtGuvhSRs9k45ePJtDa84hv7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceuhcuPb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6EF606A687
	for <linux-clk@vger.kernel.org>; Sat,  2 Jan 2027 14:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6EF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceuhcuPb
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71e022635e7so4684711eaf.2
        for <linux-clk@vger.kernel.org>; Sat, 02 Jan 2027 06:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798899104; cv=none;
        d=google.com; s=arc-20260327;
        b=q6EFS0CDKA4Q9D+VGySBOmYFJqfc/SLYVmn+df94+hUb38Ee5abRH6hdG3xuCNa216
         gYG44pjs0Da3biTXsObvS6sqLQ7A4vBcQsTMLUNHKJtMjFPQejh0+GfxmXdnIsqiz3CJ
         qSjtUj3w6SL0neAQZW5aaoT6Jcd3ZuAWJjga55nq0xq16NJC8R70KN7K24eK3hjBYcJp
         IKa8/+ozv0PVmKmh9fpv24p3hutNcM0cyKI0Hvt40c50IsJPFtlBxMfe/mMAl2Hyp16+
         iCBCBTzXGbBlByc0bO637wgs3CyYBMLJDnozmeuKje33v3FHcgE1ica49WgsSoTLNTOc
         3FKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        fh=+VuBjwY7x6oK1sjzr91V7SMaoO3dRJ0mkEwEPvB7dA0=;
        b=br54YQp0gZU3pgIVuuwsgfnw9A0HCTG59bzImIdM3y+MW1s1gBm+5iYvxu6PBGWNGX
         ARbMAiKBONXRK2PXBUGT2c+1Mk2ZDmRJOTfABtDMgkYAz2IqoSO18V0i2BiFI7QoHgO6
         6Wshs6clZOiH6s+S1hbynb2y4kFyC/gRpcZURQatKPGM8fg8lUPSiweV53/3ql/w9O2r
         f7bEu5IqTL6U6kapxD1InsRPtD0B9PCwocdcG1hbdOKHack5VGbCsPaIu0WU7vWxwFoQ
         vSqUQbG5ohLFkEMHPreM1201I/lf0MABqMylNBrHaqHz9CZoHTTPKmIlYNwcIa1fqstp
         c0BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899104; x=1799503904; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=ceuhcuPbFfZ2SCjCBo3JpIKsgwKK1Bp/DUT32cjoTkOK3nc0AohHBG1zAIcD6fcfsX
         gjJuvFHw0jpTdGan1wN8cFOlhhuPE2BwWoAmadQh/5lhoOn6vX7+EASZWYr1G6o1EDdM
         QuLivlBcNUGzK1dvMyU7r1K1rkYdJAAUey6AdQMR8NWk02XX1H5BYFlJHIATZGkDS4GQ
         w3W9YEJTD00tm4+ZC0yUbdkzzQeW/VbOd26f+mp+88v5wE5GSuDfHlVgn90CoIX8Ng2N
         EMYZNXb/QDTcet3F8C4TPRzgb+ltWr5gHvxXFh0TlKmksAVt6kQ18AkCOBn8OFxSxChx
         PmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899104; x=1799503904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=Kc5skRXxd98bSmI46qYN8IA1oSt50fMEnxY4PgKGVCUU2yXrKLsc2OwF0B4kajCB2B
         vpTrCY7c53LMJ1tB8zz0Stk01pS9nYo0xkciwdfaynw+Xk7UpzyQ74ZUmJwLzfSap49J
         RNorrU69+6dSy1LT6yIJxLX2l8TneP94VO23V1O8+e+bnFMHnvja65h3YPllbyuI7Lw6
         vdM7LLFCtvc0xrfnyUpwfYrZAHRAPj/1o7KZXEgWqqF8DlL1vP211PH5LHa3+2vDfSDU
         yQJO+927QpnmfAYjEPoHnyLD+pTpS9yWuMMXK+G3Et+PlYs8wPK+b8ilXtuRdv0b+MKG
         Tasg==
X-Forwarded-Encrypted: i=1; AL+hErHSfAlOxg+aJbjd19vakQ9EdrUnBOGBRDkSMgFBXbz2CcjIurqsMPJcSa1UwibjlRhvC3FpWkA/rGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFJ0hUwc7ncCvFI7S+44lJ08zGacy5uZeORC4SRHH3nsspaGLd
	4pvsDPPNf6ycW6fSAmEHBsV2aS8Y9+MofaXG2OTe60ceALj5B9CC6jEDkLdCNURG4bfH8cIQ7Qm
	JiQBpRknS146VDH2hrTrDmOVMiECn/mo=
X-Gm-Gg: AZFdTZcsOcf8Od6J0nnvwtJJBdTdE1bZ4Qp5Rp34cZgDH3N5KQ8uAdnVBq9zH0s6G+y
	ao1pZOB1o+RWAdtqE+v8Wuf3sODFTU8zsN2AWKpZfKOgWJK2IRgNYHySn/DeKw6VJvX7jVluBG1
	dPB/zPSMVA7A6GaXELkrQNS7x2+wimPsXsnBl39EU8QdU11DT0ZqbJYCU0dpiZtGf1l3eXw/aZw
	eF6C/5ZoKPz48/DUosqfmQ7RR5P17pXwblTY6wD/gRlZG02hkcPfd3pljLc1eE4ehPqRtz2GdiR
	S/oM7BghJdH5H6e+M3a3hlHLgToPBJOdmMTbTa8SB3yh6mx4c4QIgOWc0hL5kNDLTNtU+InWa75
	mLL1FrOFqE64OQ1KB0O4W8UqXPcQ3/qqLsy9rT8n7Uz4c/hSEjjLpvsNh8iJL2cce/kuSwpkbqX
	XEAi0RkywjITmvZJG4efiKWAhuqhTEk/xUKrIs7TibJN/dyZFjEBAn
X-Received: by 2002:a05:6820:3385:20b0:71c:2198:c597 with SMTP id
 006d021491bc7-73abd9df875mr20276342eaf.8.1798899104315; Sat, 02 Jan 2027
 06:11:44 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224073316.285601-1-hjf3108@gmail.com> <20261224073316.285601-8-hjf3108@gmail.com>
 <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
In-Reply-To: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sat, 2 Jan 2027 22:11:08 +0800
X-Gm-Features: Aa3M54p2U8INH3hYYLnAdpAQcoqk5VSDPN4WwSFpdwsU6ypWnVQBeYA_l7aQ9t8
Message-ID: <CABOQOSVMYsEnfz6p_T9_46Mit==6x70o1HWvHJw8fFqmp3jWgg@mail.gmail.com>
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 01:28, Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
>
>
> On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> > The BCM47622 has a PMC3 complex with the Power Management Bus.
> >
> > Add it with its own specific data.
> >
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
>
> OK, this one will have to go through the same tree as the binding, I
> could take patches #1 and #7, or provide a tag for this one, which ever
> way works best.
Thanks for the review. I think the tag works best, since the binding
it extends is only in Lee's MFD tree so far.
> Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
I take this as an Acked-by: in v2.
> --
> Florian
>
