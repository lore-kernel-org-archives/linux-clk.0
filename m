Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031674;
	b=JjXXgQasB7+uvjGCjl1y0t9jplSyKr+C0imYNJg+/DoCYI5DAaywCXoDm0VmvV6PAkbA
	 8cooBo4RtZkpG2ZFyYz4mb/q3cJc1X3WOSMmITP9ZWCrSRVOa3zy/NFS+jYp3bQHxKKiN
	 Wfcee2DDVDIueXPLxs8582FFJ2c0uUJV2p0BsLs1NFamstZ69FGTWqUj+MeaGLIgmz2ad
	 GqQz1TB9nOx+HYePMsTol1w+uEVzlAqr1Xi8E0Ac4wzVf4DPvp0t+g0jMpKdnNlzv00lr
	 Y2zkg/tjm7GhSBifsk+XumTHckQiEpJtW2+jqPk3+sTQ2jav5ht1PJ2zErhXZxrzZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
	b=a1T9IuehE8Ls499OpAkYuDzIOTHf+UzOUokSvWaiXuytM7o90uTI43b9yACJoStqA5Hm
	 2oQpoqimof9439npqb8d0cznv1GusrSBajWnSFjWEAEOTOgf71jXnFdO8+snkGmLSVW5G
	 oJlmaBmY0a64Gv1lQ4MRtT8AhNh7SKwUe31lxFS0vzA5SKMhO7uhMcfFYLSYFEkDsl1hz
	 zrVJCgn9rYJVP+plE/sb3wMUpj2SNFj3fuOJFSyZ/AwSc5xSY20XjuAOyXL51HewFZVIF
	 hF5B0nFyY9xaiF/pFE53Zbasfsxjm7FR61PBoEz2B4c35mD+Bv0FRoPf0ZiVDsmF50A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fy2EpKz7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4029B606A320
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 09:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4029B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fy2EpKz7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so73185505e9.3
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031672; x=1796636472; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
        b=fy2EpKz79g36+VS4IbJhq3dx/6+xu1ieIbapiLaXpflPjNUwtV4u5OPZ26FPUiD1oP
         fJhX8KzARx86Wa5WLBNoJbiMCHbz7kmMLj6rVDBUmF0r/akJN2BYiuC0Ll2FLQBZvxeT
         M2KAo37RRrbvkzvN5mNGzJj9eEw6y91vZYPcrtWWpWRBn/HCn2bXbPas9Lgsoe1KQLeC
         XvQysLBilT1fS6ToN2MV8eNseacgNiWSWZsFh3jaXyHhj/HhELexFQ1cFhvUWAK/MyOw
         Ffp8gJkQpbfJl6m0YaJV10B+nLFqjhEx0D/rJ3HKeKKmJ1eRpP/UvQtUixuuvVozEW3A
         nj4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031672; x=1796636472;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
        b=1MXvrm1Uv0IvGFm5Rb1GG54/NbUgz3y7zBT9wfoAwExOgMb3XSlwg8GV2BuytKOgvf
         4ivFk2g/reSQFp77Zx8MaIF9Od+dhbpzBTVz++g0EobfD5fzQhIwW1RIVTDH1v/hr0wH
         NTN5XU0XeSkkDTUYhFiobjMTDxZwMsdET51FtiOhFnWv8EqyCEYlHOk7knWubrqrsSok
         sVYU8uiUR9sQPEU1e6JeEmaH8ZWVohKehxCiW4nI28Ji2OAcSH8Aaz+MzThUFUoXQpi4
         JjQjydQ9j/vtHA3rg/NVkAM9RgiF9fkhZ5B7O1F0F5bO4pJbrI7Ir0phZABXhKJTaYqm
         br7w==
X-Forwarded-Encrypted: i=1; AL+hErHJ/JAh+HldDNFqmIJDRJ+cOvfZk8Ff70DldkH0DxSTG7cOwG7UR+7ICVnPMYACEea5VT3X4eRW3FU=@vger.kernel.org
X-Gm-Message-State: APuU4Z902e7OZsc+F8tYdWyJjdGRZ8J6k9S9NA5DIfdiQlVte1yBdwO5
	vNsA6c0GefG86hJkJVwF+gFybt5HfLcWM/BadTNnj49NMvU1e4NTGePCvR9CxdHi3jo=
X-Gm-Gg: AZFdTZe9qU0rHUhxpKH+Fw84YPa3t1jXdL6YBRak9vi5Q27ZRj885y58lLik/1ymao5
	JcCIZoSHCBgNZJqbqGYc/XRnC69FpjWOKafbqB4KPtAXgn+J8SdPI47vxwN9DgALYDKxXNAHuVS
	zlpPJPqhEb8m0LHKqZ2bLSgp+MzXbIsODPnEeNrOabAX2cg4wWbWTwqDHxG4oY786sSb4/g7j+3
	77BRhgBSW82rjtu3QYkI+F7MG0/dMwd5LW7l5w3BZd57Rdavs4u0AERtl5geyRzS65ohpcFDLeH
	mAdYBVR38iuj/5tyQCmOnTlR4HpptFCQURixdfYGKLdo1D1JMGsZIbiA59quu5Tmbwm7sNS5S5n
	w04bYhJP2jmDCwXu7J9ZFCczwfNRAy5iRD3BwC71D53vdeltnSAZES2jA2atkzubF0JvmY7XBuM
	8fCfTvRxRpZesA7kBZI/CaTFMVYRmk7a4WHTeQeXDEJlYVRyBOCvC+uHJ9xNIhrJgvUO0/hGOZa
	9Vvuz52zWFyxHlUgZ+nHB//s5kIlhK1HHAj1MU1KNE+mziMOOdIGzZi4hfAQV2IoDlx7D7/9cej
	xomx4+mBvNkmywGpAK841GJBuAJ8t0GW2GWVsL7qYudUl2Mx3umeTlFy+MqvLcZNqSuCYw==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr655933335e9.26.1796031672373;
        Mon, 30 Nov 2026 01:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm901879105e9.2.2026.11.30.01.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:41:11 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 0/2] A proposal to add a gpio-enabled clock driver.
From: Jerome Brunet <jbrunet@baylibre.com>
To: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Jyri Sarha <jsarha@ti.com>, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
References: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
Date: Mon, 30 Nov 2026 10:41:09 +0100
Message-Id: <179603166961.3729322.2241747840642770671.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=injpDI/lU9ynHzK7EHuePeQfIAx6kzKsFT91Ed6lGzM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm8LtteL7o759eDi9tvyXY3hUmvS110ZM5yl3s1bktP3
 T27dHP4ro5SFgYxLgZZMUWWGu5q8XeSWl9mTde5DTOHlQlkCAMXpwBMxHkVI0Mbr+f3mb9tBEQT
 P1TLbvjcKPmJiWtmpYjvK7YNX9qTL2Qz/FMME3XpffFl4rNq/k+fBd493t81zal4ctC1rB3xf7h
 u3GMBAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> A gpio-enabled clock represents an input clock, which state is determined
> by a GPIO signal. It's similar to a gated-fixed-clock, but GPIO direction
> is inverted. Consumers can use the output clock to wait until the clock
> is ready and only then initialize / access dependent peripherals.
> 
> The usage example for such a driver is when peripherals depend on PLLs in
> a FPGA, which can't be directly accessed by the CPU, but need a GPIO pin
> to check whether clock is actually usable. E.g. some of the IPs might not
> have a proper split between registers and IP core, which means that if an
> external clock and/or PLL lock is missing and one tries to access the 
> registers, the response never comes, thus the CPU stalls.
> 
> Signed-off-by: Vyacheslav Yurkov <uvv.mail@gmail.com>
> Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> ---
> Changes in v12:
> - Use new devm_kzalloc_obj() API
> - Make poll-timeout-us mandatory, use polling inteval as a max of 1/10 of
>   the specified timeout or 10us.

What is the reason for this change ?

> - Remove range check from the driver
> - Link to v11: https://lore.kernel.org/r/20261121-feature-clock-guard-v11-0-00c633a667a2@bruker.com
>

I had also asked to wait for the DT guys review before reposting

-- 
Jerome

