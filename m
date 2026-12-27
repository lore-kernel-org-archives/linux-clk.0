Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341959;
	b=w5p3EB7FuAfNfT2sp5C7DxjtV+yxt0iY3C3X7hCZQ2mgDl6svDamjLvWHFzPvYXVQyaX
	 jAYsKgCBqby2Xdqp17ukLYtca1An4uSnDmPeQbU2tcPMMiz32qq5MK6HqUmhpUUGb9DOA
	 1sNjxT/tv2u7kS81S54sVlgwxDElBoREaoBRR+xxmEs8STnVw8YO+KGDpk5nNAziXN/o+
	 ktYyTI4Z3mJCzkLQfuJnEDSNE/+y13m/wtuzB9tNRi+PEJFnaL9P7Nm2YFI4HLhSiFpOd
	 Kaihke4wwEo/SZZmWtWnoExxrs5IC5Hht1BZE/2q3p0tCJoWBsEhF5Vg2AXr9yTmBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
	b=drolqigVXi+y+X1eDtl3iwXvIDkP43tK4DZ8Oy8VkWxTO59np55rz82oM0Xj7MtfIw8g
	 uCPQ8/MQVHZxVqOCqTjXnzh9IpFxp+9vS3p+LdsHcMuPhhtZJvcjOWhO3QSb5K0gsKynX
	 kgPcWoa5Wdj/VVivf5zpW45oO4h9pA2bxtUo9+F8+Z7yCaxMe3mjYoHBJWUeCPErz86Eq
	 sfGORroCLlZy6IFAWKzOPode+S5DiiJISCjHRr30KlnS1AvxhSiy/rfWbn7UYL09hR+Bz
	 UTJfx1rNyKiORztO2NChwpB2yBZDk/MujbHCMe0exeoglkgteFzqPuMy7ffRwc7XZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m49S629l;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73632606A31A
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 03:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73632606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m49S629l
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so2901027f8f.2
        for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 19:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798341957; x=1798946757; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=m49S629lVMVgloCxHNk/Ljnv+aE3fwja1GSOwe7VDNI98yvwtDxGHsY3dvumCvOGf4
         E6vif5MCWigQBWAbMwkMD0IwU/mPGNe39mP6VhEvg8oasPQvOkd98klT9YGxZQ/HWFnC
         Ailg/9Arj3dsM6cWl8XgQs0VYN3cCXOoz5dG8UTTXPLDoNLxqFXK1CeNXh3CtsrT498E
         GcKCwTR5XSitR9BOx43MecYg6WSkILteenusai4AzupVXJ5vB+IPPp9HFzS289+SRtdJ
         C3tUBm9R3BsZ4r5piFfAsM9Cr6SeH85b+z+WK8IsInXPEQlyfhsDEMDIrsjejwwXLyfJ
         xCyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341957; x=1798946757;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=PfiDLFXZ7TRtpO3z8vnRVR2PE+aJc32w0I0Tcz2OeMwsvJIlJZIwWZPBlcBkR9nbDb
         ksLuzWDsSJ7Eyq5ye4dZjhkS80eCeRi5n63O1feJeUSQVByJmnVkzJRAbOLtMhEGRLQ6
         77O0zWn8OGVyOyfOASke5wRL6Ny+F6+9GKQGxC8fHZbjqrVrbI0znRwKdis3aJS9HyvV
         seeS4SB3e5QdVKODF4jehIpzELujDJ9PGtzKULml2JJqIKTdaMiwB3am8ZOr1pTklinz
         lVynsfW5dkMxDKvehpLmpEORRW9oHWz4lJKAzpOuyuq5wz4826bBIoieGrJZ7omMb8tI
         ccdQ==
X-Forwarded-Encrypted: i=1; AL+hErG4bBaFDOJUutx2vD0mZKq8GJjzwABNR86GASBeejyzNodqNa8pavjbXuKlxrRLs89Q5zNKEKK4sWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh0slPS1GRqKQC9RcDViY1su2v2irZ2o4ZgodceACx6eh8247p
	7loQvQCs+Obnk4Aw6OAbrypO66ipTuvvUnOt2UjF2gPurYn0RM8LLeS7Dvz4Eqm9EkQ=
X-Gm-Gg: AZFdTZcjoL+CzpGmTQdGlcba/kfiQ6miLMcYMVUvZ4LcxTzCKSjTkKna2BqVn3A4+8b
	qOL9doDLXLj3EH25HQOM5eH/zQCdKo61ZqjBdCO6b75+q1GzqHrf6oJY+eh4e3scPqW9Xa2Dj/U
	gBb3tvqyJ5thz86MQYiZJLZpkH/NeR4FoVjfkMlh9RaDrwVQj3l9VBkcRPOnrEfEMF3gdatSINr
	mo/+poQ66mzpujpfBFBEYSJ+bK5q4qvloaDlNma+tkDiodrq00j7Z6Ej5OWIRm/dO04UvTNHgX9
	31xm84lkhgrddi7Z5JnQI1JeHw1i7vR2pfQGBEEFiuqB4C2EF2b5o119IV7bLGX+pJNJARNusnL
	dxqcSqHGt87FgeNVuwWQ0zRMNu4EqjeR8uu1ewALziEf1sqOO7N6IA3IuQWu65qEU1XxSxn6xb/
	ER1P8ydyp5oQSQDf/mLgwnNr7uqrRpOsue1KJi1JuPqgk8O1loU8MWc++bR3crjrSK9MheQ98As
	+MU/KZ5RZtvnHqHHRTiefBjFuuLUVrqp5JqocsI8LJ/4JY+Dv+A32vOyU+s9J5FAjgsZHQcCj7H
	eP0YN1efqNn/XDyont+00BoCvUdt8o2Ujqer2wgSlHNkS7NtqphgL3rhc68UyciUsioHeWfzmAc
	/jDLbz86Ytwe20UgE5+GEhwmf9M5m4a49FeNeQ9FWYj0d7PSArhSrzDnGv/p2cf6WaB/T+HnaDf
	N1u64WvZ35gk5j4MVWwTGt9sI3zJcb78HUQGyKTJxR6vKJz4yxPLRxAhvOK07fkGSMr4f2RMVmS
	VOp7bVUUHEhiwhlRp6jOt71ZUfKsxyu2lrzhCvbwhhS7g==
X-Received: by 2002:a5d:5d87:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4f00dc04243mr27766737f8f.37.1798341956209;
        Sat, 26 Dec 2026 19:25:56 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm43983257f8f.37.2026.12.26.19.25.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 19:25:55 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 03:25:53 +0000
Message-Id: <DNV70OBKD5MR.3RJ0WZEGCM98Y@linaro.org>
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Sam
 Protsenko" <joe.skb7@gmail.com>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>, "Chanwoo Choi"
 <cw00.choi@samsung.com>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
In-Reply-To: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>

On Thu Dec 24, 2026 at 1:17 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> gout_rtc_pclk has a consumer the kernel cannot see: the APM (ACPM)
> firmware. In the handler it runs for a coprocessor MIF/power request --
> i.e. whenever WLBT, GNSS, CP or CHUB powers up -- the APM reads the RTC
> tick counter (RTC CURTICCNT) over APB before it issues the PMU grant.
> (The APM emits no log over any channel, so this was found by tracing the
> firmware image statically, not from a device-side report.)
>
> The s3c-rtc driver gates gout_rtc_pclk after probe. With the gate off
> that APB read never completes, the APM microcontroller stalls with no
> fault reported, and the SoC warm-resets roughly one second after any
> coprocessor power-up -- deterministically.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK; holding the gate on removes the reset.
>
> Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

Thank for getting to the real cause of these issues. I was seeing this
problem when I started to play with Abox (audio driver) and without
this change after ABOX initialisation the ACPM dies with timeouts.

If this patch will be merged like this then:
Reviewed-and-tested-by: Alexey Klimov <alexey.klimov@linaro.org>

I see that there is a discussion that it should be claimed by APM/ACPM
device.

Best regards,
Alexey
