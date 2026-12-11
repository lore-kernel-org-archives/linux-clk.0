Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998196;
	b=RKndVlu31kEsj/WH7Mpue79Ezy0L6rkmV5Lt6NHSMtaISKyIz1HpPaVC6ITi00PMjCUv
	 b47kVFb+JyqauMr1O4C2Wbram1CADKMpf3ElmDpBcoymj/efJxOXKTf171eUO9JDlVdlR
	 0gu4iGfmcjukqSxALyPCgxurTN2QKqTcVLHrYvxPA5i2KG1LVVe/uLnXIeknelVNxl8pC
	 EsCFe+SkLDzvRf+XV6OVwiDae6d4Nrxn6t8/LPYRpOl9v9mEAvwXrzTTpKkrUdCQzzQDS
	 I1UHCnQnfolQbnf7guTyCfJHrs18d4m26revbJEpB5hXAegP8WWoz5YG1T9/IdTbeLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
	b=ViHkaID+HZ4xAOxcyYYcW2AbVJRik17Qd8ccepGrtxLPXrkHcytRP+/IyOqjuDZZa2JD
	 US46Ll9rje2CH1nueb99RtN1z+j0R3CY4utBZAE2KQHiVslOW195NGAhQGX1f0JwecCFa
	 um3xW7M/Cl7gyvaO/M4Byiy8FEoIzmtoaEsfPCFsiWEC7M4iytyeKO7zmm+Kx4K46Ocu3
	 J+DMIz5cRJf1RwPLtHLtuU8Qdylq/aP1RaN/RMpNg9UrnXP9bWnWPY3pzLb9rZVb4OFxe
	 TYikL1xVBjMvv6Ig2aQYzPr6QOZuyDiL3S54HtlSdoUEMtTdPHI9ewBD5jlZj372MkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=WX2SNIqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5AD606A338
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 14:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5AD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=WX2SNIqS
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so2141131c88.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 06:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998194; cv=none;
        d=google.com; s=arc-20260327;
        b=hRzp0S8jz2pqvDysQZ9qVUg34VpcIVY54yPExzl4ZzBaUB9yqmoy/QF/DxBw0ti+0j
         AGh+saQOQ5I0nxuT8TkVAEON0ebA4fy065WnuUmiQKOKKYC6+O8AUHJqFpU0wJ8t2RDK
         JDeePmeCCSgjR3Ku6eTVgtiCw1GS2RYs7yZC9FYd8cGNDNUcBq9PJxzL0U3LpJLFzCTG
         lxYsV5fJE86hDURWSSvvBUWsgfbCuRu8xi4q2Itguwj74M/q1OVEpXjnxuxGXCbtY0e/
         OBNwpHclj6wDZc9dbUBVV/GTdn+0LMYHLk32YudumN7vDHfesQak3hmRj9BSbdGagDy6
         iK5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        fh=qV0DUgMNXvzgk917791QE184QYLDL87zMyR/cyPuYJM=;
        b=KOLKAtgdrLNdWrnoIBMtxB27LueNTaKxxzvY0toWOHBOLsmryv0YgF9n8q26n98SpP
         o2r0mIQKK7ce9TbYthNvvJh+0o/7IieHKq76uGfmJi2/o548YpX68OSG1BMLDbj+Jn0X
         hcfhaIZsduPMdNwYdntIUUijHdJ7OFolnIwQJpLNL1rTjTuuaqEjMIGuPDhdAhkeNOzl
         x+QRWelGPvJ8LA16VpfhiWKgD47GO78wpExguqp3XEJj9oACWGUWqyhS2LINKFKikw31
         fY0h1z6fJJ8bF4gHcp8oRKtPjYTN2PmsUzBYTM3R7h0RdPxzHZhgdWMgy7xOyPj31WGq
         tmiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796998194; x=1797602994; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=WX2SNIqSZrMJig1q73Vqbvs2lbYT96G7ShZ9bIVvVCmgTqB/Qn+Rs19L9caOF5/VaI
         zxXpL3dgeVJxdPr8xfbqOTki6fbO78xv3nsbHkMpbtFCBkK1bgPHSE3jf52Hu6jtN7PU
         9YTyv6FybttxvlsN/u4uvlL7RFcbvvxBim3N0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998194; x=1797602994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1B4MZfe3LGsiEfcHkq0OSrELW2JjDUixAoWlAI2fkHM=;
        b=RI9fLtWtkFtbl5MhbdLm2voZstlf8KkcVNA8iWpgAktcn/KwyTGlW1f1549F1Yuqxe
         bgSm/Hlf5Hsu+0l7qh2+CRg0IxM2HncjNRjuOF/mSeqfrP0LtMKHUWtXbCobuP/ZD40A
         iopqLb/5qb54cwEz21Kh5c2Z7qMWDAJqGL1XE7Gic2o+UwcmAXy0ZZa/Sywc4hAMJ6TT
         lnDJPoagtEbeMHc2XDi8XxUOmhBweR9wIWNhcosPOjBlvLB+onrr5chz0NWbimRyboqH
         Y1YEM4I5x8X8HFewL3as1P8rKd9vcb3uXapfKjWr2UL34lVTzO/uIWd2zEeMsMjVrM3y
         KUdg==
X-Forwarded-Encrypted: i=1; AL+hErFFTVQh5GJj7rAlU/aufN6rWnjBjvV5cx5yDG3+y+0vhhhLz1kB2O547Sw45CvT0HWE981AduMDqJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+caQRaGFriQ2Wh8P5XTREry63GbK1xk/q1Q5D/81DGX/PZk3R6
	zdmQIVxuptwJckiCtAtMZaWVllifgwSFi5uhOEcPmqQKrmpqn5o8Vnmu651J00lszlR/vtiIPnV
	ulWPal7l194ZSoc5zEIhz5YWXaFjd18rOEbbd4zBxoA==
X-Gm-Gg: AZFdTZdd2slvFDsUH7S+RiNbeaeUzDaj26SjcIyjx7FNZA1sT5RWM4/LDV1Qck+XVDa
	PNC0e76DqDZw4A38WFIByLDMkZyKzkNtiuHkKftgPbDFfVi2nwmlF+Dn96QeYsMClSaFZuD6kqX
	Ob1saeFcI6XNRJuKBUV8Al0fYGtgUoaV0SZXtdtC3YR9gdpsvV5MpPPb3nQ2HOhCe3DSJ16ebc4
	bxQs8rpkXNK3Myk7a+hYMw3emmn8FlDhBv6pydJBd30ZVMgCK7KsDxYEBROcZCErezR4ckRxr4J
	rno72OL6Yoi0nDtOXk3pWFv2DggqN2f9wwlp5MKkwmCDy+c2NFt6XQYd47oK32ySsVBgjGfdxCB
	BdfkEyOyV5CnYr785L7be0h22xbSOC4bt6HDxBbCsDGU+1FCK8qYg7/qyaaGME8z6Gk3MwyRspB
	zsrv3m
X-Received: by 2002:a05:7022:1703:b0:1a7:216d:157c with SMTP id
 a92af1059eb24-1b614f23791mr2540825c88.34.1796998193967; Fri, 11 Dec 2026
 06:09:53 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 23:09:42 +0900
X-Gm-Features: Aa3M54rl0B_KmjLCV537AxXsrguCC1Y6OCHzzGYN0G6zX6Sh9ydrt8s3gH8jZdc
Message-ID: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Russell King <linux@armlinux.org.uk>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Angelo,

On Fri, 11 Dec 2026 at 22:58, Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> This is v3 of Daniel's "Sigmastar DT warnings fixing" series. v2 has
> been idle since January, so I am reposting it with the review
> addressed.

Thanks for doing this!

> I am working on the mainline support of the SigmaStar
> SSD202D boards, like the Industio Purple Pi R1.

I'm not sure what parts of the SSD202D you are using but it's (I
think) fully reverse engineered now including the DDR init so you
don't need any blobs.
Maybe we can work out the bits you need and split them out of the >700
commit monster branch I have and send them first?

Cheers,

Daniel
