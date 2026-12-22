Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955798;
	b=Q6/FgPFPR7fWq6pU0iZLiO9nvEdGxQ47+RzQF9OR0Xalp8iHX1eq8QfVtocr2U41gORo
	 ECwI9EJIaDB5PBEba1RgHBouF+7QNZ8Cx0yxIswinutMdN/zEN3CuvsLM68AwxbcwxICJ
	 Lv/wMWfCVm11MaK1l45ZbCnx6xBor519Bp+f8l/JWM6HS+xD36ugXp6OlYSPWuLPvlw0s
	 KlPUXMCGuKmw9815Ks5192y0BDuYidAJBTOF6QLcnJYhG53RJzbCyxSClp4uidJhmx/zm
	 bx9JTAi8oY3Gux2HuF5MAFzTRfzA7x22wvJMlUhB07oQeHZoW27FZ6DJxCB6XJxC/0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
	b=E+phEbqiSJOyoisUdP+GKDN82wzMnU8YYElnyOrIqxCiVuW8nSySqBOUHD6Yp7hEe/Ut
	 WMFEbcdjyWOstgZp1wiVgKyvzfz7QqqX/AR/brPExGIsKcU7Hk9DD2hCqmVEfh8LDaiWA
	 /NEFhD6yKig9lWDNEtCQTMOHyEswg/Yc56+fXzVAb5gArvU/B/4/qlZ26OQ6JUfN8dMpg
	 iPCmoC0zRhM4WsdLDYjhhvHnJE1Hd6RK0jq4909OagKE3+AccqFZEAiPgaqlMcc2vGsRI
	 j0Wux5+RNzWFBVFc24ZyMn664g4YCGLRhWOBvYe38rzYO8iUWIIrO4TdeiPyt8qslaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTaEUV3S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BB860A2606
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BB860A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTaEUV3S
Received: by mail-oo2-f7.google.com with SMTP id 006d021491bc7-731e4b96d43so309735eaf.0
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 08:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955797; cv=none;
        d=google.com; s=arc-20260327;
        b=jIaHCWQIwTW93GTea+QLA34UKiT0Qjr2OxSUD1Uc5dlDZZ1ABhFnHHvXECFhQsOqKW
         veQDXiTSyG6OpdwwsWvDrNjb0aj1pVia9aP8mTm3/WQF9T9NV7nQjIGnZoPuMJnVWnjl
         6NtKsIhH29U//D41GXrJRqrh78tN+G2sjbKtLcfoHO8w0ylAsOZ8/diRrJIqnmoGRedo
         St552roNvianKfSDjkMFKKqHypI63fBssU8iVB5OhBoosOLrAJk4CFszlUdaaB2iXDQ8
         DOBhRC4tnKpbe+pO4BiQlrwNv5BG3oKYpnl+6oaS0ZdIUtO4Uc29f8Swioezsc4deEk5
         Xl+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        fh=pzoVHUPpSTBI9OohVt9Woplx3IxUEz/HkwE59rVZyJU=;
        b=pp/vQDHvivHCr/K1PsDWif0kMOFbACc2/AxmtwyXvg973Kmp9piJ8pOdSR42NEl8A5
         3VIsrdaE5e3qgEYb5HYwoqWMSuxF3XiCIw5cBWHrmsuFn5heO5u42/CjX+r9qZ9K/29c
         agTcL7j4mvCGNddRiQGmdJNnlhYWGcn8DHR8RWz+GJAFNX2j2yCpvJeK3FCx6lL1Fcmc
         FL/HNltAap4gLJ3LyYJpdN+oWajmj5I0dL3/JK0sSIlmRxK2Ks6Fjcd/AVst0f1TlKtt
         TFcYIZfzProMAZ6NoyMmNtqm0fDePFEaHaDug9x7t14kTLsJ1f3AYvKXHWfKpdWG97Uv
         7jGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955797; x=1798560597; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=KTaEUV3SfGUBPaGsvbjHA/F1tZwZSo+XSDCtLijaGv+40NKEYGEKj1l6gZ8X6cYahO
         xg9Rq/IAneg+ykSYp9yl/6W80o1ThHntrA8A/WvdFBmI5ngzV+A04mLPFKz2RLCirydU
         O3NSo675tbjo0vxrFRqbjYI10LNzFP24dmmRgacKgMGaSpLc3NpRGLXApSx94bOuXCJg
         PpTkfqHQ5henNkVZCrKhpdsftfHnrskNMrD3GVo68gx3NNPHDn+upYcL05TKXlbiC7ug
         /sdL2BNS37GixVdwBuV2z3kcoGVl7ZXgu0AvDjgxcy0MLnev97zByZVxSobl0UlBUTwF
         icHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955797; x=1798560597;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=2GbFPdPXeQDnkTlRSTtVGUSLwNXE8MyGwvnWfN0eIhZPQW7qXKJwhJWk0AE1ot1Xc9
         /UcdrKOUJWAy5mcEb5CMXjBQ6OGjvz/xoDJiwtd+66uBjglx3rxpdbQcQpVuX0q0m0jj
         Q0Rt+1h40MO6/8/L8/RqSnyIckcBWBap8hJ8lC+/5jW9v0YyaA02wAXTbG6xqd2qU+OZ
         XTajWV8SqDHl/h5gojo4FDv7L13Ltgsplhz0ckrxRmGPCSOzbm/KN3Z1FR6pr5N5IJN1
         qGDDeWyl/pgy9DUIz77mSxY17qxg4Yfq021NE5jDIQNwVF0xO7nViTPl/fLVeMZZgHVy
         KT/w==
X-Forwarded-Encrypted: i=1; AL+hErG/KvwzdILmeb8k0mhUgQ+ND4rM1I7zM0u0ebskS/V7ZiXYR8Tf1jhAyu8IAcAdsCTV78iJzb61NQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Z6VbgbojKb8PWCZfv0yWUHxfniPEcni3ipHO0jGsKi3w0n5m
	GK2JdmksDjg3ZCbC8XRvgLvUTg2xPR3XGSzu3p7PRsGaxMlfAVYf/fSKxfuNDpZm9RIrjycYxiu
	fGAzFomUMhJ+Imrj6NZfsUWRI43eCH+M=
X-Gm-Gg: AZFdTZdikeTW8nUYr5h2m1sR6F4qK16RQkh5TWO/gd2514ORj5LHpO0ZLH0Np4L36I4
	qUwY8ohOWjs+RMpqTAzWAmcaymkDZ8iiB5WnWwRrVejb33cefTksFhWfbB8tfoZ4dErOp7MPMIG
	j0QxEoAjLZjYQ7Fig4rg90u7alDUsDXGUhKi1bvXUOyUFFjhceCxY8+T7Rg2c6RDYxc3gHA4YcR
	QwSXG3x6wNnFwzLTAsoSEEydVDXjrW9ukvuqDvZIHPyxPp0KRnGjdgaDTRZ+/Ms6hp36l5sOjyN
	lDiDSSuYrKkGg/He9CyeFxAxmojWmQhm4DTw9QjEUbhPecAQyLyfWkrlEeGrQHTSTW6nAfzDY4a
	VMtGmQmLybp8+9yOvAwi22Pp0pinfOMlJiuN4FVkcsOXwDgZBmJ6iVIiP
X-Received: by 2002:a05:6820:c746:b0:71e:17e:50cc with SMTP id
 006d021491bc7-73ac6d3581amr1677164eaf.67.1797955796674; Tue, 22 Dec 2026
 08:09:56 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:56 -0800
In-Reply-To: <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com> <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:56 -0800
X-Gm-Features: Aa3M54rxedAhtwNLBty6ItTza955OMhH8VezGc03ft6r4GZ78sEsbbUOOVpENgU
Message-ID: <CANiBRxePiDPhM73EN3XRJhQcDhQO-gEe63y5mrcnWqSKTpZrNA@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
To: krzk@kernel.org
Cc: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
	bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
	cw00.choi@samsung.com, conor+dt@kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> I do not understand last sentence. How could you even change any IDs?
> What is it about?

I was referring to appending IDs after the existing ones. That is
already required by the DT ABI. The sentence suggested a change to
existing IDs and I removed it. No existing ID is renumbered.

> Please rebase on https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I applied the four patches from that series, in order, on top of
v7.4-rc7 and based v4 on the result. The header only adds the new
IDs. The counts use CLKS_NR_PERIS and CLKS_NR_AUD in the driver.
I should have replied here before posting v4. Conor has since Acked
v4 3/4, and I'm holding a local v5 draft (which also completes the
CMU_TOPC suspend save list and fixes the CLK_OF_DECLARE comment)
until review settles.

Best regards,
Jiang Tianyou
