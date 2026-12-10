Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908531;
	b=0/fpLOHPTdM1pYhZIgJHvHa3rpLSZ1Q9Y8m/dJItmGRaVgAUBnikZGa+Y/cddl9BlDC4
	 aiahRnBuIjt9gRVpcz9c42Gl/spHNVuY501QWihnPjehTIpk19j6RzJw0+92IKIUPZx1t
	 lorH5r5pba0ZHoGBlAVSbCc597tlN4EqK9PQ3B5U6LD7NnvPHXvJF+2DTcSE8DC056SmF
	 L9Ew0MuVwaBLvAWm5cP0Hf1n2FexhhHuqFJHFz6YoJWgyF8plyHypsAP2R+zFIVQoLB4k
	 ytsHlTNzXJr3rxigMId/LXyDEqqs/mMJHNB4gVuwrnjGQa3lYrLpvIzjE4IeYRDTHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pms4NQd3AYrMiVsyoqjtSb9wUwunT99sACIdVw+hv7s=;
	b=gBkTWFtxGoUe6LsAD77FUURsyPtLW2UtkeeYrtpZo49Y4eqCN4jU1yd/3j1iVPPv7PCG
	 2RHLCxOSo1CObQA1nrD1kkDo+w8Nmm/urmYjUBYaMuMCCJWvA2W0W5bYOASIsWa5YVr2y
	 tEuQySkFGsfwBLPaDwH3yL7cn0mhAutJ40YOS+VECBq7o1fJ7aPMSPMiwZ7LA//wOKC92
	 zaxoAwftx1OB2rKAKJOC5lSRcipghYqAnenhcx430XCogwNahUATzpyCzXnEL4WJjAwhv
	 VfXrJ4egpt1U9wqOsiKY2WI9U29qsYS2EswYqOCPXJRP/VsQUvVbA4rZ0WIOcst+G4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNgdqVl4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167F2606A329
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167F2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNgdqVl4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1210945f8f.0
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 05:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908529; x=1797513329; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pms4NQd3AYrMiVsyoqjtSb9wUwunT99sACIdVw+hv7s=;
        b=TNgdqVl4awqyG597FZkyPvSQOfus8V5yR3g+9eHL2+5oOS3K+cwBF6Yq+lqQ3kVGxG
         oUZ3HRUjUpk4EknK9800+JlVKpg2lIDOJijzJKAOxPjDZWQGdoU4t5LeDL5O+nDcK5Wg
         IuZzKyHxkmZsK6SBvjZFhAuxFOmBRhfW7kW+/euyUGihjrOB4JLXeSK4gCXFlAo/cGze
         ycs0ntnbn5ICwATyNYXvYqzgVxlQHDafm0uz6VphOvIVQDAT8aAeKG401igNoma9slRo
         SKRnOfkge+spMs6auVzkle8R0ipkk9qSIkFnKbFgGJOqNWdWxnjUkx7oYoWqHAbhBroR
         GiDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908529; x=1797513329;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pms4NQd3AYrMiVsyoqjtSb9wUwunT99sACIdVw+hv7s=;
        b=iqQTjjfxC75gSRj9uzUAAtDK4rn8ZyaU0AEakagF4TzFSrnuAcqSNqxVsIQFQTX9EI
         izBljZ0HssletiaK+cqOWN+WHIvsX/O3YIiwoQrmmcGr1PRtKuvvRfulv414v8c4b2w6
         tOw10NVWf5s1ir7AFJWFpdt99zlZQqvEIPia0s4wC8MDTJgfipyD/YJ9rlg5/ZvWRQOb
         R/1QrfgBNeknJ3SoxyRdjWEMp+45cWgDhjm2A4lyQNL00bDELOnPI7PpzaobtCnhU959
         Vk7wItjv9TCDZ71By94rnFNXGcu8dyN+nkhvHF5VM5gsGtUx2BchFpCvxlQgDD5E8+JZ
         5HtQ==
X-Forwarded-Encrypted: i=1; AL+hErERqXZDrtP871Q3GXCT/KZiPRceVhzgR/6b/wbqWxePmiIXlQbK/UtLg2fG2QGRu8DniiKspw9Ddqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vQcxkwxJ88RW8jXPUYDSu1ts8piqmvGj2Qk/6USaAQy13QWjC
	/7UqwQkEAkpgkEmnenp8JdeEDcEDZwGzyR9+vcSLwki3TnlRzVI5Cw1X
X-Gm-Gg: AZFdTZd2Ga0C4FY0lUxzNxxt12g1dipd3VgJC0DMpeYjz3xkUKZxa1Da7UZ3nA1/CRl
	gDTMHpYvEmUPcU5vg1fT5vdF4ylti6MxrGV+yKuO1pB2yNVh7OxHXZuSJV+FK0i4avF257UkJDm
	gVoyiJtoYjeq3kLt9QZUeGTq54yAGZmjVJO7ZiHNWO5dZInEgOrFQi56r7IMr8E2NnpAYf2OE4y
	fYC9AiUgFYsYK3fMNqI4d8dOlXM4yvjXLxhZNxpWNS97TYOy0O9W6iH3ZISk23Y0kOsIL7Anuo+
	7MGo3B756CCX2xK9uA+V6HcUgVfSpAyB1ihXlLXR0/d3Fw8y1nbzEqfIofeQjVo85Qb+XK4i0EZ
	Av0ikn2kuPC0hFRwmesTtrt5s0XM6/+FkT7s9+Mp+DvQBOsSIylOH40O8gwVdVn4Q6a2XS4K/14
	3xZiP7qEpiMjsPtLdzqc8d+kATKxsxPYPRXlgtFDbthkmhRcDFFoKvWUhlnlh5Tg6EyN29frIEA
	kbOicHSw+QpuriVgDmyjq8rcTdXs9kCPi9SoXqPCWO6Y0xx+eHdUgV4kDToSgarbyVYN9PJLSGR
	cAOS3pOZDpsHF4cbbTgDnzmbb9fJvZrriFqDZMx00LZt+VtbZzrmSVuYdWpgTQbf6+3xxemKOml
	ltv4U0Ma7dXYTlXCG
X-Received: by 2002:a05:600c:4694:b0:4bb:f078:9a47 with SMTP id 5b1f17b1804b1-4bc0ed114f1mr109693205e9.17.1796908529388;
        Thu, 10 Dec 2026 05:15:29 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm32334075e9.2.2026.12.10.05.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:15:28 -0800 (PST)
Message-ID: <6b1aa5f0.69d44364.126c7.7fca@mx.google.com>
X-Google-Original-Message-ID: <axql7tnBmedDygZe@Ansuel-XPS.>
Date: Thu, 10 Dec 2026 14:15:26 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andersson@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com, quic_srichara@quicinc.com,
	abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org, konrad.dybcio@oss.qualcomm.com
Subject: Re: [PATCH v2 2/2] clk: qcom: krait-cc: Remove the OF clock provider
 on unbind
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-3-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210130842.210774-3-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 09:08:42PM +0800, Guangshuo Li wrote:
> The Krait clock provider looks up clocks in a devm-allocated array.
> Unbinding the driver frees the array while the provider can still
> access it.
> 
> Return the clock hardware from krait_of_get() and use managed provider
> registration so the provider is removed before the array is freed.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: bb5c4a85051e ("clk: qcom: Add Krait clock controller driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/qcom/krait-cc.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/clk/qcom/krait-cc.c b/drivers/clk/qcom/krait-cc.c
> index 37fe990ef6b8..9ab552abc2f2 100644
> --- a/drivers/clk/qcom/krait-cc.c
> +++ b/drivers/clk/qcom/krait-cc.c
> @@ -323,7 +323,7 @@ static struct clk_hw *krait_add_clks(struct device *dev, int id, bool unique_aux
>  	return pri_mux;
>  }
>  
> -static struct clk *krait_of_get(struct of_phandle_args *clkspec, void *data)
> +static struct clk_hw *krait_of_get(struct of_phandle_args *clkspec, void *data)
>  {
>  	unsigned int idx = clkspec->args[0];
>  	struct clk **clks = data;
> @@ -333,7 +333,7 @@ static struct clk *krait_of_get(struct of_phandle_args *clkspec, void *data)
>  		return ERR_PTR(-EINVAL);
>  	}
>  
> -	return clks[idx] ? : ERR_PTR(-ENODEV);
> +	return clks[idx] ? __clk_get_hw(clks[idx]) : ERR_PTR(-ENODEV);
>  }
>

Instead of doing this switcheroo, lets allocate a clk_hw directly and
change the clk_set_rate and prepare enable to use the clk (from clk_hw)
locally.

The functions that creates the clocks already return clk_hw.
  
>  static const struct of_device_id krait_cc_match_table[] = {
> @@ -429,9 +429,7 @@ static int krait_cc_probe(struct platform_device *pdev)
>  		pr_info("CPU%d @ %lu KHz\n", cpu, clk_get_rate(clk) / 1000);
>  	}
>  
> -	of_clk_add_provider(dev->of_node, krait_of_get, clks);
> -
> -	return 0;
> +	return devm_of_clk_add_hw_provider(dev, krait_of_get, clks);
>  }
>  
>  static struct platform_driver krait_cc_driver = {

-- 
	Ansuel
