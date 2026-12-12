Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065140;
	b=HCBa+1Au9dSeya8vkf28vrJC6jt2lQC4Mwyufo03VbwQLCWkZGW6SWFXFTPnYBxirYz7
	 PgIWAEVrToMv5A3fTIOcJ8lXhmt1qsjabPEeEVBmSD1vjDZWU6LbUWbqvAAvoOYoWhry0
	 R01aYLTX/FZmB/TctvfJYXLaeBJYv8c8xOu4Umvwd8sLqaOMiUB1yRt8hRm88lzSRqb/R
	 MwpfRBv/5JwKnEoVL2FSmP1IJ4oUqx3xx32UBtAvwy0a1oUowFSMhADbkDmvNPJ9sb1Jb
	 eQLoUrbJhg36fCt7UO0IXDpbNwBY789cpeTr8M52H/Psx6rXZoF60wqXhzKD3J6A6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
	b=OH7NBQbV4wBo2oZyDMXiY1PJH2DnPqFHK8nRvGwvCGXdsLGkV0NmoOnRb+dYLTj/1E5Z
	 TvpzfucVOA7NsZ+NruKVqTDWeRBl7GMEfr2NKtktVrzBIuwAb/f1vs7NxbdYMvwLoNrkD
	 zApKT2Uko71QdYHH4pXjkg9SdTpWCIDXsMWwQnF/0VayJWUOmJsHScksXabUtwJEgDSjJ
	 sszNICPUx1DrnF5eM2LpKEKTI0/V09EaJaZUO1JXb8b8M+26oWAGHPXSAL8UGjL4hqpf9
	 bSTwOcjJyFTDGgYMG5WyOBP9WSqdisx/RKoZX8OjknpKnsE/k9i8TJDzAn/QzDGzmSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1F3606A327
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 08:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso754625e87.3
        for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 00:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065138; x=1797669938; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=usGbu5Ccj96xELMCElijd5J2hE9yiQvnqaPvB5WAC8SQwMJf/juNKjuBvCvcWHV2wO
         y7wnFeaOrOLrugbkX4YxazYlNK+2TB6kFTOaGh0bRB+JnRl/w+cIjYtM6Yx7vXLT2hcG
         U6hcQk94ViosvepfcMH7PNW4VTu0AEaMwaar4XbszA1H7CNZ3xt/zjDVdnrer2auMzKu
         6J0xWekT2/5pOkK2Y/4Z9CJSRBs9XT0wqyJ4CYMdbEftRzLhkSwVkd1CV5v/6Rnd5h29
         lC0PePQNCxz5uAnq4YWOihxGtBXAxNOmHemkXx/QSmtLnc7Sp6RGlXxceRvZoGaInfF5
         YNnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065138; x=1797669938;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=eiRx0Ak8YrPyE0GZt8n/Mt+MeXIpvDQbJZpLR/qIgz8QazfKG6XqCs83cfC3oszZJz
         imfE3BgwcSajYXsnTl+niAI9MpZ5aIC3Ib01gtEtoiADBu6wuk0547AwcolpycGL05Ua
         fRA2vgwBaYo8Srf5Ak90B/jFAOkLf/I8r5dgzA5vjRVvzEMLfrlLyBQKRuchsJhjtH/L
         gJehu58D/Xg2qDdFkrPQTwMJ+JReciQqfPBQeC+rujpfmU8Q5LuARPe5HNXuzSR/PQ7g
         ArYN2PL7V6Alhk1c1DehkTz5okxPkNO1GVoC0wReIa+K3TrJVf62Y2kPO2kNG+YBv3gt
         oPVA==
X-Forwarded-Encrypted: i=1; AL+hErF+mvAIJ0TsYFLfzpVU3F2UikIXa7oo3rqcHz3IQ4g/ZYEJtTMSBY9Qhrulyd8K+DSzcBchOslvWoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyjWx8WR5rNG8pyFlIUSmUBJ4OJdgT9h8PwNsM1l3P4m1Gt1gn
	uFbYLZSnATqJFlEsobUPr0nVDCEkfO5EEcWK9jUPj6o6cI7bfQPuWka2
X-Gm-Gg: AZFdTZdTOxua8kclaq6KMrSemsCatu36qLV8K4sS8i6Jv4ku0VTxyB3wp1hXOMm2PGR
	nVhybQKqcXqGi7adv987q4U/XmmmfAixxbmlbn7iH6eEWS8bBCldlrrGJULqMdXzrfL8IH5R4fg
	VA17aKyT4VWJ4WjAsex1W1LRmbCmKwgAly4Pg4giN4qkFewPEDZJxx6wR2pgtUbxZqLys2VqA3R
	Eop9Sf2tpV4ONdd6OxvyXOyXAbMi+yTSlUOaXlfR2z7Xj3wMxfbhhYV4pN4WiICzM5rpDa9mudp
	XgcXZNcRLvwedo0SKceECkc4FbVW7K562Zx75b5BSph92RWJ4uF0FTlTedpb5ypX+YZrpyvzmWf
	mhEXUCdCNX3Xiz9R+TnrtX5cuN/vVoCFs98zx8eWB3MzcXMIHtnHV227+immspbCcyuwdTDvOTF
	FN2mwNLu8kFSEjI2Lhf8tbLIXe0ov3UkGg/IlfTc/TkuISqOaUK+OvygDkm7GxzssGvnw19pnwr
	sZYXS+DJ0ONqagf1TpAbiT4FOGdwUUhReWyqswI7WvahD3cUvbwbCgEvCilNRuAQgM/kX99Obgr
	abGlkqri/jNrdhyzbSFl/lPgbefO3vudvlI+6LFkaXdNzbQHfbKOfA0=
X-Received: by 2002:a05:6512:b93:b0:5c1:ace3:1313 with SMTP id 2adb3069b0e04-5c5189507demr102465e87.29.1797065137838;
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c518f36a01sm58709e87.11.2026.12.12.00.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179685725722.364129.13176771017870447526.b4-review@b4>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 11:45:22 +0300
Message-ID: <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Hi Brian,

I made the provider selectable on ARM without ARCH_CORTINA_ACCESS
and kept COMPILE_TEST for other architectures.

I also checked all seven strap values in both GPL trees [1, 2].
The nominal APB rate matches CPU divided by 4, 6, 7, 8, 9, 5 and 5,
respectively. AXI matches CPU divided by 3, 4, 5, 5, 6, 5 and 6
when rounded to the nearest Hz. The standard fixed-factor helper
would report 141666666 Hz for strap 6 instead of 141666667 Hz.

I can account for the rates, but I have not found a description of
the physical parent. The code only reads one strap field. APB is
needed for the system timer before CPU and AXI are published.
Using CPU as the APB parent would require bringing up that parent
early as well.

Do you know of a reference that distinguishes a divider on the CPU
clock from separate outputs of a shared PLL? Would it be reasonable
to keep the nominal rates until we can verify that relationship?

[1] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-2.6.36/arch/arm/mach-goldengate/core.c#L272
[2] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-3.8.0/arch/arm/mach-goldengate/core.c#L272

Thanks,
Fil

