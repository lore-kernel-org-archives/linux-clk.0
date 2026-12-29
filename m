Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552030;
	b=d6jpq0G/JZpbzsj6JIX6w7TkvwmiZOnPTp8tKdn2tX1w7cWgA6VP+rMB6fK9FwNvzJyf
	 QmeJliWvfIAQEdmn3RbFF/THeRge4T/L+8d8vteQCWSeZ9VxRqOSDqgAqPHUMmV5r9fqI
	 4itqcr5vAD0Hr8iQEgpnbH2ljRSreBIx/STbfBRpaLHYe9Uyc4Ojaxo9uYmHAWBBvledP
	 gnorcmsm5pSbofHBlGGSB7Nwrv7Fk90SL8G96pmynbIFGCGJ86oxjc6T2RXcdgKxzTfzG
	 BTMhm3OpX2YJ90CEo8K4+eNmIyvu1piiIBGxuYnMXmVYjIzQEicnOWi4UaRVKZmaRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
	b=1P+fTjYsnCm+OJR1+0D1tZTduS+KiVyKSDOqhgNoidbNUk2sJ4a5oW4BGS6OevPGeFOD
	 OpGHyvBxyYkw7dNytFTGkCEQqigEt+/UouY3jTuV/ivT6UMd9q3nMIKe34zx5C5Vs5lJz
	 uLwfiLDC+ne4xkDNqAMeq6Efhrz4haRnqSSzGWqcaCGiFTm+1HyRNt46rQEc/K8eVktpU
	 FflGrAtvzqPYl+4NDuT3AIEwKUt2oAobJeWzo+wQ71vNSriE7O8TOIsWPI3Zk+GchyzZW
	 jvpH8p3a03n2RqwkgD4P6AE4G97VCv5ycD+lUP4JdWxARkjnZIWiUmNBx43+yuszBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="kp/Z1lGX";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AB0606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 13:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kp/Z1lGX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so13177365e9.1
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798552028; x=1799156828; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=kp/Z1lGXXSff3KIzbRJhvZ96isMBW3BuhnbfQfBPS6OHTyeMLe0ZfZsE3bsTR3w2V0
         UntrhO7PZSy9HNp4Hv2MJZAgOopgxrow261JnLnXVyUG+hdvYubOdDUeZ49m9J+U5fS2
         97zTciIhy2hzMgnJKkywPT1ScmG/1wvB8uD85x+o+DJMig/Yh8AFQxabvdy8kcdEOYHI
         oJtwwtygt5dIGKofEdM9PXLuJdfhQmvLJqzXPP9D42kkYRKqCDDxwmEKuWfsJLQ5D3XK
         i6aTimNM6weywC44MqFaqb+MV8fRK1Mn3nx7PZ9lEdiyn55n+cI7AFnMx/E4z+hkhsvh
         2Ssg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552028; x=1799156828;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=w8mN8SWANIZuz/Oew9RFlX/H5Bm4GUWlmaYgXM1cPX75NyDwmH+GRi4MnJfece9dh6
         7eothyRJasKR7Y7JD9bqTPOXVjCnTXfWp1cAqW9DHmE14TmXUuDSLquPrpanNCgPB/nX
         6bFf8+eVHJ2JI/FnSDD8txo63Xh5CPE78eMbljUoNH+F0Xm/xn1hiVCmdSWmYTdmKck8
         3EveLB5z3t5qsjsHjtqnjqCzcsOINZb6KYhL9gfTQw4yaanXbeWYzA88FAsRR/1AoJNr
         JDWm2Tw/A86ZRLNt0r3oQRJ1NRoHWUISA6U2dW6ixL4ci7VwlFKgnI92jz0oJjDd3oUe
         eu3A==
X-Forwarded-Encrypted: i=1; AL+hErF14rSLpCToAka6rkSR9Q2maMANEvlvkSplBGsNAkGT6zEoEEXqd9sSaa01BOSy/G/nX4iN7Xu1GCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGFdqJ1Mn/hSyJ4jt+jRgu+1H3KJex7T50Igg28CnNGvnFORUf
	S68F0nONJpFPSRsRnwUT0TIRWm9b8mI+QLS57KdbK94zAAlA0sELTBEN3ddBYTwwjDA=
X-Gm-Gg: AZFdTZfPTiDNYqv9IstPUz1LchJoFQvhLN4lPMlJX5mTKW+qI8gC1nTIJbCGQ4kpzPr
	WmbVJfVyaMefd9HOVwsCs0ahal40JUuzcB2YtfSiUplr6HRYprLm7x/PmZRL29I9d2AZhKBT9UI
	nYHDTDh/+dsV3yqbCMOzLnHuON2J5IMoDpT92tTIp6cIG2b4e33wgM40q2trTqJfWw+zi+Nd8Od
	HidCsbksMT0dK2eOOdmlvvmaa0OFdw9MkW/wCetFDYuo51arPpF/B26O4uSCiEPZNULJMqjGjvB
	Suq9B5TtEl70d2SERQRmV1YhDR5T81qiv/Har7fNsvuF5G5mvQgl8TtxkXI1OHMR5ih2xK9SlUw
	pRiC4QAXd48txz96PSEC2kaw1BbspgZ9lpufEm0NLyNoyCBbo5qwiJZQS1rzwgK9wnu9SZVHnf6
	TVZF2JMbWwgve6ubHKPFuZdtR5o61/MoqmHPlsjtFBB8+hcUWRt7k8HTJFNeZ/HrzbnzlSwU5b4
	C8MLqLTarOgxgSvYEXQCy4bPfn+kvPOk4waamo4Zwc+UmRgX2dyuEvT9FkJXHmRPjy8pbJZlf+r
	YAExj+rxjmpKSRkOl46xAVJldL/+PcyDA7X7IaC67vLyAEQQbkC+MljbWUk8BGyEFX7XLt5aUDM
	ED8kc1hM8jGwan7itfHuD/P5GBquRN3xBWGw7pou4i5y5FS86v7zgmpV4XA==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr151253445e9.11.1798552028111;
        Tue, 29 Dec 2026 05:47:08 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm40809904f8f.39.2026.12.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:47:07 -0800 (PST)
Date: Tue, 29 Dec 2026 14:47:01 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>
Subject: Re: [PATCH 2/2] clk: amlogic: axg-audio: Add S7 support
Message-ID: <azO3Mem_b1PxagZb@macbook.tail959722.ts.net>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
 <20261229-s7-audio-clk-v1-2-3e46e97f5e82@baylibre.com>
 <sashiko-outbox-291466@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-291466@kernel.org>

On Tue, Dec 29, 2026 at 11:54:04 +0100, sashiko-bot@kernel.org wrote:

...

> [Severity: Medium]
> Should s7_audio_hw_clks[] omit the SCLK and LRCLK clocks for TDMIN_B,
> TDMIN_C, and TDMIN_LB, or restore their missing pclk gates?
> 
> AUD_CLKID_TDMIN_B, AUD_CLKID_TDMIN_C, and AUD_CLKID_TDMIN_LB are omitted
> above, while all 15 of their SCLK_SEL, SCLK_PRE_EN, SCLK_POST_EN, SCLK,
> and LRCLK entries remain registered.
> 
> If those blocks do not exist on S7, these entries expose nonexistent clocks
> backed by reserved registers (AUDIO_CLK_TDMIN_B_CTRL,
> AUDIO_CLK_TDMIN_C_CTRL, and AUDIO_CLK_TDMIN_LB_CTRL), which CCF reads during
> registration and may write in clk_disable_unused().
> 
> If any of those blocks do exist on S7, the omitted gate slots stay NULL in
> s7_audio_hw_clks[].  meson_clk_hw_get() returns NULL for sparse entries and
> clk_hw_create_clk() passes NULL through, so axg_tdm_formatter_probe() would
> accept a NULL pclk past its IS_ERR() check and leave the gate disabled.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com?part=2

Nope, those registers are not reserved: the TDMIN B, C and LB clock
registers are there on S7 and the clocks do work, I measured the three
SCLKs on the board. Only the pclk gate bits are reserved and that's why
the gates are not in the table.

Also nothing is going to request the missing gates because the TDMIN B,
C and LB blocks themselves don't work on S7 so they won't be in the DT.

As long as maintainers don't really want them gone I'm going to keep the
clocks as they are.

Cheers,

--
Carlo Caione
