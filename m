Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135245;
	b=Cki37kFeH9VQV8VPaf5sqc+7NlxSUFZFNjgtve3vGNJjGxlqQStHTziQ0UZhguQLSTpp
	 kNOrF9ldnM08J1kFmjoNHeck5M6RYiVNBuuuIYr7M2VsPtl9Zg9Ny2Empbj1T6Z2JYe3D
	 B55EH7lzC7/T9+a+X1Cmzl2Gk7ITWsGskEVl7WvKvTUNArHDnnieo2OQpXBkZM4akCbQh
	 bweJ9YDeW/ooVw7mwtXCuXlN7Iol/o16W45jFJrbFNb0v76F3lH0QrJGodrseFp8L3QZn
	 LMdktUeYKRVy1mREtoiXd1u7ZTKn+LwmF7FyRgVspbqBB7dMSr7DeCUt7e3Ep0gXFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
	b=kn1OtkBsrMFfE3y2vhYVgjadXaT1vaPl+NgWyStAYpECWv7aEP/8JEfoLtL6h9/98n+Q
	 3jBRuGRknzDf8M7F/5fJ+6U7AMaSWuBAsdAtFM1Ei3H0liAoLXD/4F1WSBCGAGbrYKxfu
	 Khl7eR7Kb4qO1gasKBG0OBE0rOUoUwvCufyfsc35vYDFVSVcP1PaOpb8Qg9sbgykeoZN4
	 71DOIiZ1U7ulU3c8LTIjE99bfV+ZzD9ObGh9aWfvT4xR6Fnz8OT0868Np2UYaFiirgeif
	 qny6b/KLGqkhRdwBl22iNRbyf9l9pETpUzzRS9c9uxKZY6NwM4g9mAAPJrmHp61EkyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hAOh1ADF;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E61606A689
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 14:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E61606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hAOh1ADF
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so9801911fa.2
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 06:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796135242; x=1796740042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
        b=hAOh1ADFo3gSnycvt91m4FkxCQl79t3DT1BibgG+eRV4LqCpRWN9kk9i3DO6cRG5+E
         dXuHkO1ie4zmlCM+/4fr8aVEaJVwqlTxjZUGJa/lFVcI/qbM1phRxsZK+FNrsbhiJ1hh
         W0e8ZtqDiKQopO1bqvQMA0FoIVuoshvMyP+mB7c0WGodIL+rT98HMwaNE/p+5mDirLMH
         I/bEnxLelEHxYZk2beyVitZ7tGMljfok56NpZhj2rskPJfA3H+PIFfxZNvVG8+rOhS9Q
         iVf0GR1IRuthNGx1iSush0zh+z/moAd6iZuTmYxO/mgYlopHHPRGYnVU/nmI3LtVDqrt
         T/vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135242; x=1796740042;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
        b=dHcF4p1Yph0+7n2pl4ht39TbOgMqYc2FMBjar+TRo40vHlmYCLCgDfv1QC13RvrV+g
         UdUviJu6aaO2wVDUfqoEqxY7ec04DziazzdU1q74EQu2bjxRkKghj4wM1xKS2IkybBIT
         XQQj64jG473nXm8tQgIn8WL47UUKqWVm4GGJe5yFUY0IpKM3nF4Fh8r85f75CW7fESe6
         cIHepQ7GNh4cGSzSEtLFudvQotFRDqPjpbDyatJ7MjE0q4yRCT8sZKRyMjo9UXnzkNa8
         EqvU8at+FDjk+pexg22EGMd+ohQRAroJjK3w6MgTNdCFJPxzgV+o4sTRyevxL6trclNs
         CFNQ==
X-Forwarded-Encrypted: i=1; AL+hErFcQo2odiJarUfmOgGiNf8OBojcmeZyHJFJuMj/3WzQAy94z5RYLYIgHHvSAFhBPb/zj3MLTEtOIlY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yK4rxYDFHy4eYC6yZiJf2vzZWNPTAgdDeX3p2+JMdVgeuCJHe
	yQ8d84zvyVfJoLbhaI2GtcnMgq2mLSTKZMn4dyzR3MvNX+FBqmnY8ejud6V1voWWi3c=
X-Gm-Gg: AZFdTZcceEwRbGp0dfifY/TSgQn+tr8QsVibt633axxHeVhmhORRRTklwO0lmt1tizv
	LnqywiMzNdurcf5BYHnBvnHddjMLlyeEMN1gE92qGzBN3XAKQO46zMmshLy0BbVtMwsz7BpBENd
	zOL+/TXWX3zE2sT4AHuP91Wsr3GA4s61vVdWNlaVRnN//e0BaWmGy7e6KIWCXOGWjL/olt0JrKH
	iW9dJskstu0IuApotP93FcByWHMMV32v5+Jyg2f+19ohDizV26Q4+2dyFrdiSmjiFhet0oe9Q1+
	H3K3aeRaRFmVrMbN6u/FZd9QRgAPZF1mvQXj4LGbHCAmdXp4KJGt+ylE8u+GCg2iUmG3WZslQw7
	bcLmvTVSpKq6k04VqG+5RjZfMIh3C9IDjd98Uei9sjW69/TLWGJeg4NCcLiuHFeTTdeYPGjOd5+
	nOAV6Q9J6ILcMRuK76YuyMORbqHGd7mVH4cRb0DKXIWAU2hekq9M23B3VSuw7YFiuYaFj1Z7NMS
	oHCac0/cNTIZxMwrDeOsrANiyD3fE4DHSHd5AVOZeD6yOn3As/NyRey56K+QGkzBXq/53c7Auhm
	h+DQKQ0F2H1mWWhzTiEvREXjPbVanVspGfbQBqat+3bmqcn36EZNKJWIglALmQ7QDmx5JhjPPm9
	MzIH/YA==
X-Received: by 2002:a05:6512:6719:b0:5bf:ba43:fa67 with SMTP id 2adb3069b0e04-5c1bc935c91mr11036684e87.6.1796135242151;
        Tue, 01 Dec 2026 06:27:22 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd018b3asm9010037e87.32.2026.12.01.06.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:27:21 -0800 (PST)
Message-ID: <02cca4bd-b57c-4a3a-aaee-8f50e85cdd57@linaro.org>
Date: Tue, 1 Dec 2026 16:27:20 +0200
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
Subject: Re: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for
 PLL sourced RCGs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rajendra Nayak <quic_rjendra@quicinc.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 11:24, Wenmeng Liu wrote:
> The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
> parented to their PLL after being disabled. Once that PLL is off and the
> clock controller has runtime suspended, they are not restored on the
> next use.
> 
> Use clk_rcg2_shared_ops for them, so they are parked on XO while
> disabled, matching the other PLL sourced RCGs in this driver and the
> same clocks in the X1P42100 camcc driver.
> 
> Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
