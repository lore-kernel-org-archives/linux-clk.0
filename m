Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908587;
	b=S4QXSooD+oqw/fUtPTPssq7afAn73t5afShscdA2+8KnMcV/zyGm/Z1PLsXtNR0VMRlf
	 GbEeEhEYeCn+QI6+Usdau4MTl2ZVmaKzxCChtnhFIeOn/nLniqH0zqlUt4Ro5TUOzD/su
	 8W0ySz/5MS4snX0qi+RHhDcKR99o7V6dtOXS+SwXFkqjiNEG58OXWsuXx4QspF4S0/Qt4
	 hb3F2AD+zQn/7pG8IBef0iClQtl0EQHkwuZ9y6AdErSAyVeW4Tgk+9YM02ZMgcWlAGfyI
	 E6TuivVZ1RAsVwQ8hbYeJikC+12J7ehUMD6PLvdTzw98n0cMwAbXGEOUaSGBZmpPVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S00C7dC6el2REvTGozEE7cHZktHzdsSXrauYUWTyQGo=;
	b=ZladQZnSJJlBIZXjv1xJVLWtitaRgaPOeTBD0mH1vvBY5FNzknNWeR4/KB2gnoKcca0f
	 WRU9fDPPZ8XrbvARnw1R0PmKy78dnetxS0ObAdzN1bY44k7BO7j8B1iJbFBpcLmwYCU2T
	 wM7Ulzg61yCnf+bBxs0ahGz4JYRt5iLmASkZCJOiJxUoDxiYhIYSmOCEdIeequrX5m2yC
	 GBUwUO1oihT8x8LDJJl7G6MxKSQ94vIQe+pkIuZs6HSO0EwOS+VmStBxdHI+yz7z/ZDXv
	 a2ZDQa2JbpEOEysrENHgaWzhidGbv8Jt6f/Jdovpi1M1aJ7xUVNhUvpg8dzE5mSszUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3pZ4AZ8;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACC8606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3pZ4AZ8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so4442585e9.3
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 05:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908585; x=1797513385; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S00C7dC6el2REvTGozEE7cHZktHzdsSXrauYUWTyQGo=;
        b=S3pZ4AZ8y2n/W16it6QcYkYEJh0xp3BsTz7PRX+mRT//DP7tYVKq5EbAyivXxOp67x
         nXZS3yS8geefPhuyUXgcL2u/3sUfHDsWozbfjsfehkwLhkBWhx64All3BwLQhcPm8Igx
         7i46GhjEu9CwsRGVvUtRAyYwmVAux/Pl3T+4x0XjVLDCl4HMm//wJG2iAPM/97qLxtF7
         oS6UsdZXWz57tjp1MeUV9r2uik3DEuWS+HTZ/F5FraGas7IIIu91Is0VIJ4uCu69SWC6
         2V1cInZfHSn2Nz5UNZc1YtMNniEOoXc/KeiyyiqRro80jIk5sPT43sjOHIq+TnAitPtU
         eZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908585; x=1797513385;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S00C7dC6el2REvTGozEE7cHZktHzdsSXrauYUWTyQGo=;
        b=0yJ68chajGQnJRg44eAfLOqtJukKvc+cA9A0yunzKUSBJimSWoPJDaO7fI+WyIy61h
         Zowj7DcopHVpFqd3HHakWepgrxeS1XXO1+ZNQ52lhYjreYSA9uYEz7gfAuZddvGvRH76
         itoori1m+AV7diJwub4sy9l5EVu9nh44aZnpTicInAlJnKQRbU1K0q14hw8XqnciA1Gx
         CAAufbihbu2C0TjaeUPsPrTCg40ILkk+2P1YdlBh9L4eGabHD+T2DdPzvqEWoiUuLBZW
         eDAca7Dse2dkFUXh8JMYA2Abc6EosDmoy2CLx4f4vcaclbA5eRx+RmdocqW0Gjka3Wpf
         FCBw==
X-Forwarded-Encrypted: i=1; AL+hErEJsxZHXguoaWXww4+eMvt190RXf28MHGvaqOKQIKlcynHurTekWMUSZCfuRj3xqa16mI71QDVUGVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GUtwLqk6q52T6vO2bYlwLEPM10mqcPV87kGCXebiy38Ce57Us
	8QEzRsO5zs6BjxklYNuy8+mw88ldvMvmdEGcZtHJ/nw13KXA2UMtdlG+
X-Gm-Gg: AZFdTZdE937fYYbj99Me4/8Kgf21qmzUaPsXso2S8IMHQBvGF/OWwK1FhStg5P9XqV9
	kCRb8AJTGLIBGWhyZKRcqvpSP9kjO2ZSmY+Ll9ul5Jo/T15wOoCLS3Btd4qMxoWunwm8umCG2HO
	6x68GfikT9xOGVBYp0oCL9EKz4oRswU+Juq9UBXYebmJUK6WzOQaMG5ov/NoUV28Ih4cYKkdUVl
	vvmneK1gqwwc0AZlq9YHyCmUp0+DieUZyodMeCcNQQWHjjO5+Bl9L1sNqiZCaG/RhaKPep1fzGl
	oP6ovFBftQXH5zh+ViEtK7FtdbU0ATGPUrBBstC/Z9y6sqxafRBZLra7F+cwoybglR4KUdsTbZH
	PczqTNWONjBPPfOjPOUyHU9BnvQGygxf9G9+JYv/6zlX+0+4RXic3nihL3zx/jat3h5WYbolP4l
	Vfj0AaC2uSsRQn+A2Raz/NfVigtxTfU37FVEM+fQK59z52myXzCxC1019CIpA/JTNZDhCRlUamz
	eB+xfqCGkMW6LuQyy7f1+Dnomq1wTdn9SW9kSNO7oZVN33FF6HjWjgDP8y9Z8Z2KiJDqOTqHS0Y
	JyPEy8kSWnfXzDAmVp5Xud+qdq2LQ/7DI/kp+BG6bvv3K9UGspWRGQ20IaoVsKyvSc7wNFVTsTa
	PQKLSFARiEcILGkBQ
X-Received: by 2002:a05:600c:3553:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc0ed2841dmr124153355e9.28.1796908584924;
        Thu, 10 Dec 2026 05:16:24 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm50578045e9.13.2026.12.10.05.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:16:24 -0800 (PST)
Message-ID: <6b1aa628.971debba.dc309.130f@mx.google.com>
X-Google-Original-Message-ID: <axqmJZKlIA-gSeAB@Ansuel-XPS.>
Date: Thu, 10 Dec 2026 14:16:22 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andersson@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com, quic_srichara@quicinc.com,
	abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org, konrad.dybcio@oss.qualcomm.com
Subject: Re: [PATCH v2 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free
 on unbind
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 09:08:41PM +0800, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Use devm_of_clk_add_hw_provider() to remove the provider before
> unregistering the mux.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>

> ---
>  drivers/clk/qcom/kpss-xcc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/kpss-xcc.c b/drivers/clk/qcom/kpss-xcc.c
> index 97bfb21a5e5e..60d95c33e4ee 100644
> --- a/drivers/clk/qcom/kpss-xcc.c
> +++ b/drivers/clk/qcom/kpss-xcc.c
> @@ -57,7 +57,7 @@ static int kpss_xcc_driver_probe(struct platform_device *pdev)
>  	if (IS_ERR(hw))
>  		return PTR_ERR(hw);
>  
> -	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_simple_get, hw);
> +	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, hw);
>  }
>  
>  static struct platform_driver kpss_xcc_driver = {

-- 
	Ansuel
