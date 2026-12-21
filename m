Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856924;
	b=PWA6XqO7bzIgfWPHK1yvdjPqpyEvIVyFbNYzVzXb0EMleY0ITSaUNMtOuwCQlJ4DnsyX
	 YIwlIUGPy4jnjFkU1FhRF6xB46MoXd21qeOmKPUU9ef6wSpYOqkzsYXDeEi/TY8Gxk5gs
	 +VzxMPFqE5jXQWJnQ3XNJFsH4Tu9aUeGk2dbe9fhAMZzw463VvTQiUxLsyggt3hozOq27
	 bcZzEiy5Kfivvlld6GakVHEwJ7RVajNmXkvXr903wlQhhqUcAlHbL1JvOl9HIYUrM3Iyl
	 ri4UDOtkdhwBWLpzGKX3+bzirltf18nY84PdAbQO3yZZ8n3tEyaGLpfJnp2yp3JSZoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
	b=3q/ayymOzV5ma+eBlmDdenr8+8hpk78S3LKVHAjmcj7oma7b36d4LpoQXmBAHnGTbgaq
	 pudnajYG4e7WgBFelAhOSCCFxOVPVyhtV6CvGJ1SzTewALIVRyllxmFKi2Icrq4PuRGR5
	 jsK8qM0f5bw0uw/92m/iXDloJxvp0uZnO/QxYg21hYR7G4gVzG3dNIOImxxp8Kkqc/h0C
	 1Pe5kRlcA8ZYBz6N9TAqAgUZds0GYQjfRcw4pPWI4jcXXrZFVICapBloiqFYxdnT1zNSw
	 5rTSAlm/mXu0X8yv4pRnXF1Z58OkAkBPOBYXDFSEi69+W3BxuQwzqPOqJNQIMqVi5HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceM0Sfwb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E31606A333
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 12:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E31606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceM0Sfwb
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91c801b50bbso3177866d6.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 04:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856922; cv=none;
        d=google.com; s=arc-20260327;
        b=KRQJEatKU1211CZN7/WcNEZcNSIGBx9uCIZKd9L32QhQtjdNg9lw8bha0+EeHb1Eps
         38Z76aHQxehQx0mEH+ssPHr7sYcv/+63aFolCNbh3Iy3lxYOuqst8v3q1IWt1tgnUO3j
         5S1Mr29Yyxoh510QK2nzLEied0h3LJxOI+E5KuGMeJy91cDMdn9qAXJVNQm4FzRof1LI
         qKtdH9uc5SMv1n2eQYPjHhnFrJwJMdUIHhksfaydm13n3NIdaDssAIcVEp/WcPLRtQ8N
         OmmxOj2MlXuaoj3qwHIvHTDbnLmpMlLZOveyTWS+XuHVGfQ3nxxmkWZTRG4mdvhFvcnW
         A12Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        fh=6kQPc4AkVcxyNJv0gHm7ot3ctwXg+PuRmcAP8j/8NR0=;
        b=AJ336wrrjy42a9AYDg2euy70SgtmJtlq3XqKjmsisIiFlTzQCtcVZ9qW+XDmjs7v5w
         ny5EM+5bzijAd3Ec/3dF33euW4lAgDWIcYiKixadTXQlpbVKHeOSyGnMSWOTFfe5CrhV
         fwBR5cyGju7KPtl5NrjlLphFt6p9Xcq8541OGHmOiEot9Hx34v+yA0KCZhYl0BRyar7B
         Q8mRWfAc5uQ4NluKMGjeSTHKHm4Ms4Tpya6q6t/7TLmf2hGc0eZacA5dSYjjbu7TpCdl
         rCpLqnPOfibKYxMyaby4mUSM0n564nRiEYwQZsNHDnwhKbfhyfBcrakg3/+pe54LhM3A
         4sqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856922; x=1798461722; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=ceM0SfwbrL0hmLeB4DzRbTtmLuTWNeyh+U5MqqW6LsueeLYNXQb3G9jbGMdtjVfVPY
         Sci9ooQPEd2RYt+vPE2+JTQv/Hz3VqzywltscuM6/XUzjuxW1/6DtsmESgCj3cfE1CaY
         gUsgAoyjv5n+POTrX867tBTLkmR2UoFslTU1XBM/e81srDheNVYzwvNY3AAyhndD/djN
         jzQ9EJbT9VkWgf0VaNCcazueSkpbokmOROuakS7YlEQraJdfYFVmOREEmexbpPFx6eUA
         LalvlAWRyT4BNKcfRXk1xzDh2/LsPBhJvuyFZVuTfnLQjjLiHb1p0K7sfiPHdFVyIqZS
         GoEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856922; x=1798461722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=a2o8xg8JV92MDw10zeIMSuplBjjhhj1gKTm2eSU59fFeUT0YmiUppm2VEfrBVmgXTs
         hF9+MGPREbwBYhT3rnxnLScfBNkj4T9IqLdr8cESCJJnz2PgfF1alWV5mXF0xO3r0VwZ
         yNIiykCJqiDRu0/66jPfw9nuKFQYpte3/Lnbqk0SYfHyeGHWTf3Cmj+TmASZOMKJaJHW
         uIhIkGCsX/yzbtyOIfzuozSWwlthEf2DpeuhDgPq7ex4daquzCQ4W/GXOmuVMllUnqJU
         jja6z9hRRFDPTMWBWOyN42/mOBPfGZ74sT+BXSn4bDD7wf0Puhr8ZReLOE8wzik4DETs
         c6Ug==
X-Forwarded-Encrypted: i=1; AL+hErF8RQav1BzIXt0x+W6ogpizYJOU9BcUgc9+yHd/RM015eBID69dOw4UeuooWGebs27Ft674lTC5lBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpVXuUx1uaqydPH3TKdkbrztboCXHNUiEA1idr8Esqn0foQkOB
	0uiLtsjLp1Cr3sRPw4pQoLH3zVT3mqlhoGvYhcLF5cToEyJtK4mExim++RTODg84UMQqhVxoD0G
	zoKQsNjJ/M7AfUT9sA9L6DEi/F3ITW00=
X-Gm-Gg: AZFdTZfj+4ct/965u8qiConRyYt3E7tqMYa6+sJVSR738HXkppfnZPTY3lw+XdQnTD+
	O6GPJId1hA5QLMlyOq16X6OtB4HuUfO1wVP3b4MDFYuNUGcA3l9H5Wo5+x4HSk/b4A7JwabHXI4
	0G+ikhAcG+EMsZbTnsn8u6/UxRb8efqjQ7z7zI+w4FmYQNr/P434QD7F3hs/Jmdev3LpY5VPh61
	MX5HW7tP48GLtCABxHGtccks3Q6TNGD6dByDd025wGLc6AmcyYKH3r+EYX8ndaqc3246URt47ha
	D22bZ1J1TjiW7p7mw5QZM6RbS4dC6tbftAMNsq3TlDTrpeuAbuk1TbWG0XXQ4ovb2pSuaz1CmOt
	GMbHYeCUR0/0r+3uc1uVDP+CJEu5ImgEAL7Ak7eOBLzt3S1fKmM0xDO+r2sMn3F2hHi5FGvuta5
	hrqg==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr179632846d6.3.1797856922482; Mon, 21 Dec 2026
 04:42:02 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com> <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
In-Reply-To: <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 18:11:51 +0530
X-Gm-Features: Aa3M54qfZDU95bcczBQjJb5ElaHNudHy83JnWBO97H1mJjPYDZE6MS-h2YCT6JY
Message-ID: <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jian, Jerome,

> So the two controllers cannot just share one set of clock data; sc2
> needs its own data while reusing the common code

Thanks, Jian, for comparing the two controllers. I'll keep separate
SC2 match data for both controllers and reuse the common clock
definitions where they match.

In particular, v1 incorrectly reuses the S4 HiFi PLL fractional base
of 100000. I'll use 2^17 for SC2 and check the system gates against
your list. I'll also drop the HDCP clocks from the SC2 table.

One detail I'd like to confirm: the SC2 vendor driver still lists an
HDCP22 gate at CLKCTRL_SYS_CLK_EN0_REG2 bit 10 [1]. Is that bit
unused on SC2, or does it gate a different block?

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.c#5432

Thanks,
Mayank
