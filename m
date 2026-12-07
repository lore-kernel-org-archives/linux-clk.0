Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644867;
	b=kCb2M6SYLb5L3EUnrIq6s5VIRPW5ytTs13nt8sQ28Ec017ZMyzllJUN5xe4zxHp4T4mG
	 voQC8G65m1KhX04ueZZNWXDl4qWgow1ORwAYOndB7yJn3gaqlfE41kep4v5EVg7oaSwWh
	 IGJEMqIu7EQBvEHvdXoFF8635E9S6QfMusr7+RRY8i1XQITNPzktHFhRWJp/sP/n8MOU2
	 Nz2cU/xiZC2MTBkbYdgTEhn85lK9+ITHINl4KlizWExj5xEfocvlfYdbT34CT+7FrELdw
	 tQYlqqRy0bg7Rac8uVHRf0t+H6/0YtFjin0KS3tHrzyURODZJU+FLA9Qp2qZpsFdxzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
	b=SYEskKCVOa6cRHsqRJBw/OBa7HW+pc9yktM8SynFAAyTSw9VenYJCnCGCPK/GWruvefd
	 m/EnVcUvg8xf1Tf7JjZeroumDSuVILJcjwDfrbLJbNI82r1Y0Tv7T0jKseNi5q2udC5z9
	 J4rWzbh60768S+DD3wNQ0pWyzk5MN66iBhxCklcI/d4OLNApOk6wlVfiICzus2jjq8hMc
	 tHvXLT06z5Gzq/R//6YcBS340v6JsH42dfAiknvGCw+l8V4GpD5T8qjFSRCZJzOqkqpKd
	 zErxsuS1t7HYVF9LJntcYgJZcoKt9jU+tPCNFskyEDSNEEmsVJaroVNT42250mGw2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pe33QrYh;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DB2606A338
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 12:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DB2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pe33QrYh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso31084635e9.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 04:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796644865; x=1797249665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
        b=Pe33QrYhcQidSDv9SgpZslawTQMx9NFZViehWsjd19emILFv7wMJAU9ERUISLd5gAM
         6j+g1WfsMOgHkNZMm8vJQwe67q2Mu8QAnZ7GLxDuE+YqzCpawHByPWzr9e55pbHreEee
         yxg7fEwww3PF42w7DhrAs8BC7zRGt8VlPHgAyS+CLcDiW73ONPM9j5x+j7BC/sGnqp6c
         rWT+ff+I4nOmZIa9lHJg2pMwWWtYfhSpfKh2uTNFDDj2jvlV9aH3oiNwSwsdA+HQwWPd
         xcVrBJj04khJ+ycZKv4z+c4HInMxWivSwMFRgPdapvftGJ8PVGNhlp+0h7N4D6A3hCMg
         aR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644865; x=1797249665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
        b=eXtB2E3hZvAMLraA2TY7ooasbiqwPl2imbYOk6uMI+/tV3YnNfyHt60XGT1C35xD9W
         AOvHbsU3kUOpINE5mDNyo2FJ5BeCh8V6x587zRp3guyHmTleJ7m+aj7gXQ322HqNnZnu
         PnGpODZNtXpvv5Uq1Swy1FCPv+/vaJLEiqbQq+G1C0hqt/dlrdZQQIWAwI8qp2Lymx54
         hmQjCtXFvv51o85yp8VjZjkdVZDfBXQrUeYOVFIST8si7F+ClGd5Nxupx4JpSUjpkCAa
         EYWgvFLtYejOg3hricb3Jny8wAUJa1JRenLvzSnLqQ3BPoH/eowlzDlfz1oSQnBm0sr+
         cPxw==
X-Forwarded-Encrypted: i=1; AL+hErGDwNWhEAH/foxPgBUqMAWmXd6iT0PxzWZDGLi5P94cpSQCUCTZnj4raX4r2ZJVTIWuVXxpGKh/uVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZUB9N+iP9O+eIjs2NzK5tSz84U2I/+ElkcQ4TBTE5MFG6rCks
	a4C0bziMoXTXR2JqBrMxHTjlv1+P1ckhf5v0lI7I4mcc9Gbp3cKy9rVgx4xTKjH0NP4=
X-Gm-Gg: AZFdTZfh9ZaEM6ykkOsS0YZMg8jIrqBVElF2H+TQJ2j4ipofKW501Ja0fZ1FniZYpxb
	Bo4l3jTrDKrOax+3xFyb3lLA5miEw7En6jStU5Q4wWnxxSOxE0iyZhj+o0ydj0v7cmH4c/wMybO
	85HyEs/S6kMrgSRCg1rj02RnY88AaxUtYUIYwaglkUjFAK+gX0dM3+OlOUBlz/xy4ImDUyQKvA3
	STvZKhdzoPwkRWCtylS8TwN6Z21mIsf3/zwq7qK0WXqtWa24ent8fePo4+JbxIgA3Ho2ttdUD4c
	S78Qbf2GQP8bxMZA3gYFzVvsFzPDqNmw4JApuAK67MRvlRawJWaQdnfxbiDtqC3boYXxFMFkNvn
	E1sLjBInB6rQNydXxyaWFJsiIsAjIKNAAvYEmxRKA2lf8RVTDBENVpTZXgJ84yNbhqqrhqqWCMt
	I12pUGhivpQArY4P5n8q7mk3+BGvXxyArNLc0uaegUCV5wN3RYD3Cg+6wM/75lRXderWeAhzTtz
	i8b4oh+c/sIXiZDtcmCXugBY/0k9eMtO4meVXAHt/qm4RUTzYao456qoWoqpzsekG4gAhCIgv/R
	J690qxDqu/aTX43Ax9nBvrzSfoA=
X-Received: by 2002:a05:600c:a48:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bbeb8f8306mr206042075e9.34.1796644865221;
        Mon, 07 Dec 2026 04:01:05 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm22961073f8f.32.2026.12.07.04.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:01:04 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 13:05:05 +0100
To: Lee Jones <lee@kernel.org>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] clk: rp1: Propagate determine_rate() return value
 for PLL dividers
Message-ID: <axag8VeJr7wHDkhe@apocalypse>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-8-lee@kernel.org>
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
In-Reply-To: <20261127192620.3443537-8-lee@kernel.org>

Hi Lee,

On 19:25 Fri 27 Nov     , Lee Jones wrote:
> rp1_pll_divider_determine_rate() assigns the return value of
> clk_divider_ops.determine_rate() to req->rate and always returns 0.
> Because determine_rate() updates req->rate in place and returns 0 on
> success or a negative error code on failure, every call overwrites
> req->rate with zero or a cast errno and discards errors.
> 
> Return the result of clk_divider_ops.determine_rate() directly.
> 
> Fixes: 41c9570e4178 ("clk: rp1: convert from round_rate() to determine_rate()")
> Closes: https://sashiko.dev/#/bug/linux-ce521c83-c4f2-4949-91e9-1e9702c8bbd1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/clk/clk-rp1.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/clk/clk-rp1.c b/drivers/clk/clk-rp1.c
> index 1dd276dd2bb3..cfa7cbefad2e 100644
> --- a/drivers/clk/clk-rp1.c
> +++ b/drivers/clk/clk-rp1.c
> @@ -770,9 +770,7 @@ static unsigned long rp1_pll_divider_recalc_rate(struct clk_hw *hw,
>  static int rp1_pll_divider_determine_rate(struct clk_hw *hw,
>  					  struct clk_rate_request *req)
>  {
> -	req->rate = clk_divider_ops.determine_rate(hw, req);
> -
> -	return 0;
> +	return clk_divider_ops.determine_rate(hw, req);
>  }

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

>  
>  static int rp1_clock_is_on(struct clk_hw *hw)
> -- 
> 2.56.1.839.g22a8290db9-goog
> 
