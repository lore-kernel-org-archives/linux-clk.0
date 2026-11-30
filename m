Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029791;
	b=AJYkX0q2K5UlVsJnf5Re96DyBzasHX525uMd3707mxrsnESjbPO+Lz3bKvgp5vcPcMX3
	 zOTFrViRXzeAFfkCtIb20JxJjdGy4wt6weK71R31GlhE+RmzIclpfqqO8y+dYbqOj3ZIz
	 O1ifKuENbGiI8IIYaH495bwUh++qvgmR0s+HznyTo0S+Chw9A5AN7kB6/qPT1xFI/YPjl
	 HabmkfciJ3Wqs4gLVDR4U1/Afl4kutjJ80uhTpssSjifiRC2Ob5uwmGt1hCg2yb7AqVj4
	 CJ9uhAOAVP4Il5KdomrgF7nZqs/1dr251rmeABX5ksJV0v+mpI6upGNg0azUGZO3G3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5z7pDwxwuEO5vtkOOIZhFcxwakdRwr8ZEbFhrt/mmbc=;
	b=SYEePW3C4V+WsQ5HIcVpUEodiu5Ag/Ys4C6QRzulGdfLnBQEQrbWavA2QW9aRoNlQUJU
	 fiLMj+jsSbw5dRkwaz3Gicyzz9aros4YysoqE3+aTNnTTKm5Adk0IjcUr1jSxVfSEMAoo
	 +/RxioluK3XsVhgQ6bI2vih5Iadvbnmmg0TRY2rxiZCwAXX3M723wc+UlN444j/5S4f0p
	 54xctzIWg3T/62blk/BOk+xCLeJ8pdIr4yvuzK9gG1EvUTRUod5V0lOcV93n+X5OLnun5
	 oE3yq4XI2GX0cl4E6x8ptkqfKSic1lRlQDPQxcWiwe5dfxa7nm7HqCaRO1wKDodxhcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="M6W/UTXt";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247C5606A320
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 09:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M6W/UTXt
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so16004000a12.1
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796029789; x=1796634589; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5z7pDwxwuEO5vtkOOIZhFcxwakdRwr8ZEbFhrt/mmbc=;
        b=M6W/UTXtSMh4G36WkjSFNQHc9l1vZyFVBBdmnoUhFpWDgugOBlNCZpUYLU2Zdj0TLU
         Hg1FIT8VzXmzBMJmNtANUAFzAaldxY4PMZ9KYpCVvh96XGNoFphrUshJwToiWPq1Jm0c
         BWdwXSVX3x60joW8feAfsd1MOBezaZxfW/Kx5NytMyJKH/Tm4/LqIPGkEyZxjXVpxjky
         9GWQXo9Rmtcua/AVd9wxGHh4fZyCRLhhu5zoLzfVZ90HlGj7gclQcIUuWIYQrCDZT4BF
         L9o2RzqnbBLvQ2PIB4acOTpZ77epX12ooXkY7GDY9zIsM5EFGBRl7kUnI+e6+KCpXyfV
         jJ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029789; x=1796634589;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5z7pDwxwuEO5vtkOOIZhFcxwakdRwr8ZEbFhrt/mmbc=;
        b=FXwEI1i9KcKhFFc21a+zTAf47V79BE3JsyjZqskj6ehUYfPBGlST84AKbvReOKnEwR
         S/aIzywNBYYCeY32PC6Xn5z9FW5sOMpWsob/d2MrPU7baFgX/eAgedBRVRs8k8leDGed
         K6/uVmO6YJ+m/BfdZKbd3Njjv15K4fFp93+g8aeMVUZOZ/TH2WoG9CUJMyb5B4sQnnn/
         8/qnY7rjFWjbzrMNAmniNChnbvPliw0b5JfiRJ3thWvjjuH+LWJc/6OCIkjW0aU8dKUm
         LTacoWloYymGPD1pK+Uphf8PxrSRbzmSsS2BtzwZB4URzJQ+nAlvVSf/SBQ630dxMQBD
         GysA==
X-Forwarded-Encrypted: i=1; AL+hErGJOhHMmVnrC/fDU6CP2w/4cVS8Gl6QLmcAiCmwwdlfriA4jnZF/N9sYYlbE/bVkM6O1vRCCnwor08=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xpjsWzQsY1DrFFdliL+xNR2Rhi8jmtxq4EVk60GqL9lIyMYmU
	JvHZReB7ujbalsy0z3GWm36ABXr1mH7Vs3FtPBn8ewN23lyan4csoZ/KhgzbQ+AyrzGwkj0DnF7
	ziKYt
X-Gm-Gg: AZFdTZei5TO+GChY7zPKYbdlSxL+owHs2TBECDsCfcyGCp2dP92bd7ARIHoeAeVH31u
	GjTapyFsv5Q55wXFoBSJEI92y5gw6HNefrfFhJxNILENbgRqEAk05mAZVqOza6fpRm6u/n1FYEU
	0bluxd9W02AqNbRadAI1gVlRgNxSBpJXgVFiIP2I/QYAOXud3XfTRDH1EddArslUsEIdg5ZABme
	0Dgyu4pD/T0pLsCSeZt0WcodeDk0o1ZUbvaGTj8A2MNC6U22oxzcohSDtLZFg9DhGyVfRXxYeYW
	v9VRaUGGUzlozVECvdKuFJ6t8O6BwnvyG/FHmgAG+H6tDuyb76ScSYBdOjltaX9PMAaghrk1OK9
	exlA53zR+Dz4HnLEEb0ibkNwG0YbX7D4EQFyNIy/PlMIuSd7hGUs+rHW+NT/lmVxo1rxoQnihGL
	MJseBgoU0+19B3ADDJ5VEKXYPHXe98Q7Dh4RGxKG/aQFws/HivgjlYtjX44C/RgAy8Gru/PZoSw
	Qi51Yh4B01MdqIiYDUbSlHX2f4YDXsEN0XxGkO8Z39J7M8bN+OcTcNravAS8FjZpJVS1OfU+9Ib
	fLhmofsUUVop++nXFApCTAkGlZ6gvXdM6a5U6qkHbJGzrm2j
X-Received: by 2002:a17:907:7f9f:b0:c31:c767:ae0b with SMTP id a640c23a62f3a-c513a274be7mr2809385566b.0.1796029789461;
        Mon, 30 Nov 2026 01:09:49 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef93c3sm498356066b.18.2026.11.30.01.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:09:48 -0800 (PST)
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
Subject: Re: [PATCH] clk: zynq: Check CPU_2X gate registration before
 enabling it
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Michal Simek <michal.simek@amd.com>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
References: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
Date: Mon, 30 Nov 2026 10:09:46 +0100
Message-Id: <179602978672.3729322.9762656874338373297.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1857; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9D9XE4tcxe+oO/uzFFhGyIkuNX2UUF4oOBl6dUqxdIo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm8tjFT/qmca5L8KuV29M1ki4VVlTffz5qWEHV346Pk6
 jlXNk8s6ShlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBE9GMZ/qdyunncVvg1f/0v
 q6TPZl9cuDySDea+YL/UcN5rU+m8ncmMDFu6wz7IGCxR/vxn+3XJ+pj9vb+0zOs3Jfbwa/q1n8+
 9zQQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> During early Zynq boot, of_clk_init() invokes zynq_clk_setup() for the
> enabled xlnx,ps7-clkc node. If CPU_2X gate registration fails, for
> example on allocation failure, clk_register_gate() returns an error
> pointer. clk_prepare_enable() passes it to clk_prepare(), which
> dereferences it before the driver's registration check can report the
> failure.
> 
> Check the CPU_2X registration result before enabling the gate. Keep
> the early enable for a valid gate and let the existing registration
> check report a failed gate before the clock provider is published.
> 
> Static control-flow review, an
> ARM multi_v7_defconfig build of drivers/clk/zynq/, git diff --check,
> and checkpatch.pl passed. Runtime and hardware reproduction were not
> performed.
> 
> Fixes: 3dccfecdb867 ("clk: zynq: Force CPU_2X clock to be ungated")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/zynq/clkc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/zynq/clkc.c b/drivers/clk/zynq/clkc.c
> index 777187744f4e..2464abb2dc83 100644
> --- a/drivers/clk/zynq/clkc.c
> +++ b/drivers/clk/zynq/clkc.c
> @@ -305,7 +305,8 @@ static void __init zynq_clk_setup(struct device_node *np)
>  	clks[cpu_2x] = clk_register_gate(NULL, clk_output_name[cpu_2x],
>  			"cpu_2x_div", CLK_IGNORE_UNUSED, SLCR_ARM_CLK_CTRL,
>  			26, 0, &armclk_lock);
> -	clk_prepare_enable(clks[cpu_2x]);
> +	if (!IS_ERR(clks[cpu_2x]))
> +		clk_prepare_enable(clks[cpu_2x]);

This registration surely needs fixing but what you are proposing here is
incomplete: if you check the gate registration then divider and mux should
be checked too.

While at it clk_prepare_enable() should away. CLK_IS_CRITICAL is likely more
approriate. Registration should also stop using global names.

-- 
Jerome

