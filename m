Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424169;
	b=BZUiC5C/wbgQlqmAL6+LQba4LVBZ+zP3Cbz2mb4wKe73FS7stTLvtQMmxpPdgIz1DrYN
	 P60ct+wivd2FpTFTpbFnb0PXav9RPdmuyBGcvaM/cf3vk3Y0s7YshoYJEMm0BSQZdVCGX
	 iDBYxEvgb8HJqaRem51RpNDN8rhqkRAnvRTjb8RDgGm2MmWAToeQITAhTGx5ylJE0D+vf
	 h3OriXkiOn7rQbH0vR7H8dhhbh4qUWU6CODF4mkKlUn6pjZ1jxJvw4zAawu9nNtyP6uTg
	 qWjBHGr0oEhc2BGVtavtSrUX8/AHknse7oxOwLRXnp7AeXKA5Zx6i7ycSfmWy/Qp8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
	b=xCikqoKDQaWHNDVMnBmTgqJZ0v4OKenlI8U3MRI5Chrg3sbyIXXDruy1z/ZurGGpoMC4
	 x/OIRKpGxcepHRzuCuY/3nV3dAKG/zgdATQXgjiIrjM/gwMTQ8g0TXjFvgSQ8ZYt6Ie00
	 zrlnervdn5PX0afXDifxb5F0lMlEm8XidCGxGoT80xXA89GXJPvwgtDxXMGAEqDUcnNNA
	 Kf6dg35uKEXlgV9CcLwkWvO77JLpEdG3UGg3ElAAhxNXRAbiJHfJ5vAdH8QmmEJ5635MK
	 D5QZ/qt7SrxjC12TItjnva5NLO6bY8i7qwKyBlNBcMVBVTk9eOxlqETZ04cUwvo5u6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E903606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 22:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E903606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so11789605e9.3
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796424167; x=1797028967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=u+Oag4YAkcr18XF0BaFWeYTpY/3IWAq4DmjRvjuREEvCAoqiu3adyYmK0pDvgc80EX
         WMsYOWdC6Bk5F7fZ3FSaCt0VIOQUg5CkSLg82Rnnn1j2WlWnV67vaGlUHhh0uUEpYKwd
         lq0IcZ8eXtkQmz6mxHIrOP8J2lzXupv1NtfqoCMNdKdS9HvFtohJsCg33c7/Z7GP9/8l
         UPE7ZEXMcUK3zstKh0SD7BJN1r2kV+FRhmdOaCvOxwONqpioaSVXZEuo95n8htKPC9Ox
         rj1hZDS58Z3q+QRGrEiBIssRDB75k+4kxgGJD8HA+cwUzRyGulzbUoWPsPtc9osnVK2X
         nfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424167; x=1797028967;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=rP9UyvpiLMgH9T6wYguPOzTUDos2yPGLU70a1kM+5qq1EYL6h45/CKb0P5SCxt574x
         P0XH0advbpJ38aD3YT3Gfqqs8fAE/jTrWQpd+OgMIX27EYcmaEFFtYAGc3zhjtiK0ok5
         MFWsNzEE3Jx3kbf6lv8N3DJPC4c5K42KDEiFnyEtUr1/aYatPzh7wr0pI5Fhvpy8y61Q
         63h7U0bXY3P9skb3GnBWxi1ITxoukp4ZiqByiwgppSFpYESgWMtV5Sl9T6pIMVed6kXR
         ZeINCy4xTO+T8dVae9gYD0bX/2MdzqTeuVr4BcxgWDSmUbz3uWwFMp/+uPndxGMoPdfN
         8pkw==
X-Forwarded-Encrypted: i=1; AL+hErGfSbHeU0CPqveVQlquis/z4kEc4MpfPy2EKK2EwZlcsLoUblKlom2GSsquJgJcvG86U+h3A/XCi54=@vger.kernel.org
X-Gm-Message-State: APuU4Z84tOjfnpY8qu0B3DvF9Sod0NPyMG4UggLiirVAZf7o+EPeyqcx
	ZaynUEPsbXnSaHTkb+9pEorWDXfgRP42ZkhKiLDxjG5jSZ+hiKcnLImF9546gQDgmGU=
X-Gm-Gg: AZFdTZdhCKZAOl9JinJSmbY4l0qaCbi9Im/HIlaqZeXb5avb36Q5qyIJZOw7hROgVmw
	+5DTxj9HoS+bguOJxsaFZAhAmjQ+MGeTkxq8b6XabjrGxFlMGuGZ5d25uT0SMMPpMtfhehRbcYP
	Imn9zAFUteFyxEBL6v/SGp4cSILf/2lkFbKn9MHuruWxnAPAZagZb2TCUKwT0+m2vtz3lN6OEO0
	uHdVgKBX7XOQmgmQn16kQJyrY3KOrvN8eCt0bF/GZf89ev9z8ebODx9WmstBoz4I2cM4WzRikUc
	l1GYaKQ0zppyMC697Dg/KubyYB7JJpINXKbDCp02fewucQgY7xFZf1CPwfw3GK4YOOXCpBLmrgw
	oOTOLEzWO1ksNHcRbHq0qisqocmuaiJWWncH3w5cCt8rrCAjm537lKz24bkGOE14xrBLhw94EZK
	97AslsDpH1dp9j9B85lYLE0sKT00AATSgHXcpZ5nS0aNm9fi2NaZq9Mx6liYRdqHW+vB2hrJgIv
	CbooRSGsbtrZtaISPVtJv++nUsGFKfRBADo0Kkr90zSCiiYvZU5lJ1WlhA3ovb0DfjQJxMzGaOs
	z8C7r2admcAgNuAH9xVwLZpOwsK1RSP7N1rr6bn+
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bbeb8c97camr67023875e9.16.1796424167408;
        Fri, 04 Dec 2026 14:42:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.247.239])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm180852025e9.15.2026.12.04.14.42.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:42:46 -0800 (PST)
Message-ID: <ab5b9790-26f7-4cb5-a278-5f54657e36b9@linaro.org>
Date: Fri, 4 Dec 2026 22:42:44 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 13:49, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.
> 
> Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
> Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
> ---
>   drivers/clk/qcom/gcc-msm8953.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
> index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
> --- a/drivers/clk/qcom/gcc-msm8953.c
> +++ b/drivers/clk/qcom/gcc-msm8953.c
> @@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
>   };
>   
>   static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
> -	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
> +	F(100000000, P_GPLL0, 8, 0, 0),
>   	F(200000000, P_GPLL0, 4, 0, 0),
>   	F(266670000, P_GPLL0, 3, 0, 0),
>   	{ }
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
