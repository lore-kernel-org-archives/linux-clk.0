Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047547;
	b=y7CxujryshL3fzI0ADmDgmI8VIi58zle4w2eYCzs20mmtpyPXvTUAcdEUzKnElNDlOqi
	 JoQSjtc5oP6uesUlXDYt4a1bDhXt0IH6pRTVTkPXenSOSMNvym2sCrJUk5nDQPDyumV9t
	 CTObhq+LfTUNOuBmajO5EoWF3VR+sv3gyU/k5617U0PYFq+mks3cHWyWy/4JOoMeWfm9T
	 FZgJGPuL90txLDcdOqLuwlKLQDLgvMmRNHkt9Rlznu+kAeyxzj7BtLdtZStbGMKdAlmKV
	 ASSSHy0ruZ6wvtU/QJnc0yeBQOTM1C54HBFFAsxuOxlAbZhxkUHoukd8mtByvcEbxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
	b=NwqBX3LBVXZgltqA1XF7HrSkRinQGrR1SXJPhamOJFfA3OsTQpuLAARVM3SsC57gbD7b
	 ATAUgcl68ORhG9GNYBqxVuCMIIcyM+YYtbtzr2UJDwCvnQn3LZz4sHrQe/PqtorPC6LmG
	 sKa7ByRGXCAaddYF4BGuKD3fKen0ZMTXKsgphuvz2ZuxF372H0FAADwwlfHYelB0K1/0B
	 9gPiR2658izu3XJrCwjXJMwWMVMsffDRVa+XQq6Zf8DqUh1XRpHKOhIVHi+yZuYAJ3Dne
	 RkAFK2eP9Pepu4Ta9fY6NPs2csbeXqSRGHL7mq9OLDK+kVetd6cGKy55hSM/ubKsKvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNp0N2Fw;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12119606A31A
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 03:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12119606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNp0N2Fw
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so2050968eec.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 19:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047546; x=1797652346; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=TNp0N2FwjO/wmX18jb76W5nJmLuOhbfPwvOgmp3u0MJyeWpvSqVdwTEuwVVKyz8AnK
         YVz2d2Xxg3TXZMTTuxWZpcyQycdlI9e/WLl1VowAmiUn6zIb4MtskEw9totHG3jIaj2k
         s1UR1wsjzrGTx0UB6NPXHxB0TnZU3SUYl/m+DgRTgphiq1qcTIMSNExCQ1wTGiYGyKAo
         u/IoSo2xmufvuDo9NBs0FpjC2djyCqBXf5fPwNWlsybKyV3qxbyndvBd5t45b1a1cCZ+
         Rnw80KauL6BijNCBqHXML2bRK218rQn6/56I3KiH2C5zDIRS8f+8oBG2Clr4SWfLrsH9
         N49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047546; x=1797652346;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=GvYlehWmTKdkjCK/qseV07F6PLzSQJlFWZ6N/sSSoimH53cfDgOwCCzTPFahUaplN2
         c6ZZxY8oIv2b8FTSwsMUA2+39y5w7Nn7wZZ+sjSOxF/BfUyTxFJt4XBKvwZOcj++rSb7
         rxEmPfck66rV91q6GfpvTS7e6pRDeZSwANozy0dDiPSpwyZqmuMIWG0qvvLdFn+MFPxY
         eDBesEsB/Udc3kEmksWWq+i4fM8I/dj8yuEFDPjpajjTBGqjE5heBAYQzXdtfOteTG9t
         kxCsQE239In1oPVUttn+X285X+UbcTEJVhE+N8RMe8dX2+iDZRYjUHvbeYfs8ckYdzha
         R11A==
X-Forwarded-Encrypted: i=1; AL+hErFcnMgORZQARoLJX9jkYdFWr1hvuMHPJniJMvwKtTL2qZVz+JCNnggqox1SjOONTtPjJLrNxDoHZR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC5/oc2jGpOAJXSRph3+0lJ4qlj/+RkmX5vw0CMfwPgIG1Urhs
	QgBKNuAY7DggYGfmmGYs1PLxoazwKXQhoorrQMxOt1qFeWU9YJf3wKhw
X-Gm-Gg: AZFdTZcHC9tg513Ohr+lMqA6ZrLjduGfsUaAEgLk7llVd7miQXSPG8MkNkKeXAWftsX
	j8RxkAbaTEYjTTK6QomIpfnzdz4rXjhlEW3LuVO1bgUQ4fvdKWS0oSYrrzEbFZ/pbe3iUjWVaq4
	OLUU6t5fDI/asAEAjlgXAQN4a9d6b9K+mEc85+Vrs5Guy9rxsQwGByWUO6rMzKgs81tWojs80/1
	QwpjeXwXv1oQ7ITR14qP/5JcTHcVjyMQOrRrAEPPWM4PNzv29mZkiMcFac93ws7L80QedIHrIhp
	laNiBUAhpHjtUa2i6yZ8M1Y9/Y72fDQc0SIAEfU/9fnzoNmEC3eJidR8WHjHUQ2Ezy76O4Lwz5W
	/WMgov+WDhyKFQ1WDmahjNb7PI3xpqTGfRr3GfR/M1uaOK0Caxf/rcuhED0GEYBIxhMNF6JoiCH
	B/TjilH50ouTzWCIU8ZuQ8Tsa84EZG61b4GwcZ+vDt71mlyGI8LtAA6LAw28VA3cRRoI7zmiH8y
	rO/x103gzn6KXS8yxgI18lkAONWhzL8HV6DIA0V0g1AJ5Z9YXBWdW8U/Gl1Cj5YCMaCUuOVAEEy
	UjJK9S8PBCi+7ofeOb+iQQXjaUTnFg==
X-Received: by 2002:a05:7300:fd08:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389f63d5f1bmr919239eec.22.1797047546087;
        Fri, 11 Dec 2026 19:52:26 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm2884752eec.16.2026.12.11.19.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:52:25 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:52:21 +0900
Message-ID: <179704754189.4044815.13552620731285194815@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ
