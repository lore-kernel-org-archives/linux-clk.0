Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311874;
	b=lJPwfhoCXNwnDVzr9d3qzPec7HSJvjezFI8RF2WHnJQKkGOXApGuM3jWoK0LRlOdmpo/
	 WWgt7t5A6LTu5EaDpirTikaGG48+pdsD0V3uanAhrK0eTOg6pjddQAVVmoS4sam5gC+8N
	 JA/FSKXLZ8HiqZ1/xLaIA8Xz33ek1QkNYsL/XOfMge92+8UMKebu5KGclHV81WU5zvKcr
	 8iv4jfkvTshxtjZKk3f/3zO8ZAo+3mxwzQVRRrE+bu4Hox41nnYX/F0F4ewmIVnLYxXXT
	 mM5okTR1gLmOGjuD57wahvocmWDr+sX/8xo8HKAuwOvW6U6A48kC/VfX52fyhPhHAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
	b=yYwdxznMtn51OSGtQPe11FypA3Eu5R/J2Mxy+R0qO7ll+aV6NY5YgnjP+8J6F6Trd3OH
	 C7J90jtNv+hfY3l/h/NtCTonTf2f9oqy7SI9pvxllDU6nmBXM7E/0yR0examUiUe6LVtR
	 86ZU7vuivMYzTTAY1gPILqOUZJkNuNXerRMf7mAFiKbn8ekpRMu0/Eit9+z4mG1Aq6UOs
	 OYU2eaXW/aSgQs7OQKuyX8AGw9FZfD2iQxSk9Ax6jeYqxJTIyslH3GnK8z3DiS3YWu24O
	 GkdWkUg7kyhD/Sme+afbGnBNvaU5if49tvNVGC3UzLx/h4cuG6eBTU8lXxtupCYvL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V1XmNXRv;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E71F606A6A5
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E71F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V1XmNXRv
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so9341924f8f.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311873; x=1796916673; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=V1XmNXRvQhc1+CHfkDvWqERnuA80YkigfP0l2xL58ifcBJ1alINtbvYNDA1E9oCmB2
         aD/183ZNRU8FftdgwKf5PDy5we/LVRbfcL9COz6Ys7I7RnHZJqltqiCLBhzvBrt2leXh
         MuIL/c4W2M75ujkVYsfJPFAQ+hY4ESWz/QuVRy2ljgxe3Un7P7N3Wc7cxyQT/Cnh2lAY
         VZ/Ti46tf70IlZ5q6UWg9/ecwhH4BVXjOVckLRRwtjuHc2aGrlZ18eYDAh/1pUe/rXya
         p7DoU19qNCjaL0pRnpD9rxAwCH6Mr3rGVPIiA6tYdCJLJZjBxGc7WQ874Bi6a2P8JwaQ
         gegQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311873; x=1796916673;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=ndJJD0Az0tlAjoqIUVsOAYODmYFHFCGhxl2VW9gl/P3Bz7d6BwgxBcQqhM7d2BxGmV
         4V6/6mNlHFUeWva6JbsqYLL3LQ/DJoRH4kI29htHUn6LEHuPMQ1W+p/j7ssCtcby9dbJ
         hAhAcIsQ1vVn6Smq8sMttyWtQCh3gsaIyhDqpRy6FcqGLz9oV1uwzuWJQcbk2ftpLWDM
         mr+wwdDomTTPYp+q6eTvWy4ID90i0vKp9IsYp3DKOIGC9G3KIdI7ccesjoTLQQYOy3fy
         iWhaIEv3RpKFv8NmmjC1E1kRsOrSvqx0EeH1FVsXfLABbbeBy9O+uTUt2dHJP01fk5Rb
         zw7w==
X-Forwarded-Encrypted: i=1; AL+hErG9yAgZvBF70YnFXjxEDgrUfjtC0KcjKTgIup5H9iFvE/BfbdvLQNvH/+CLxXMkmvcPVhXR2x2DpAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wm2kZNRUPLbhiIjVcoT7jKsAKe97iNCHi6Byvq5Vb4Z4oJfrK
	ZoWeHzvfZdu+XJ2toAKYtGMFmErVcmTOFbeJ0mAVdPWeF2rdrhuccNdD0AfqhNi4ZPE=
X-Gm-Gg: AZFdTZdNIPH1CuqLpmJ934YIBTEdGC8bnf4EzMfD1etWFS9dzUWHnWIwcV7z5zGpd44
	xy83Qr8GVG6D0VCC3+L9EZ9poIxbKgPyOe7glkqtGR6xjCbgOay24P3tmb3MQgncwzs4Ta33Ieg
	OtHB5Myx2VP+aBJD5yClcOPtoScx6JBM6vCdpAn/xWsFJG0knpr6f0fwBTZTGw+XOCq+TWB6CwB
	Szmtxr173sFvRPEdiz5QWPsNbog8TeNEeJ8EzDXYzqjcZMgnw36PM9YYBKJbYdtg9OOVvBeBlXj
	bnAxp/8Eit+PTnm0GV/FUgxHT1U8RrXkVCVxpZIpiPdTgP2mo4YJGfn/uc2rVAsi0PDQt6/rsM1
	p7z1Q50O/KZ0kxby1WjFFQn1k7zSPfa88tCJvm9lNKorEtLaevnbP5O0kAlxZbsWVfMuF9+mSvw
	AY34c/KtW++W7eTcs70czCByBdq0Za5BSS/+PqJ1Jy3Z+ypKoMYxAc7ZTJKWx5LTGe4QDJui6Tf
	1cTfESZcgkYVyfiNT3V995BKcM30liPs4rvVFQvJtIBYXYMlPpXighmBmnHsEskMzaig1qwHstP
	M0JJBu4F8xHR1ROrV4/4Xu4yauA4Brs+8ZinkDl3yb7xZTfZ
X-Received: by 2002:a05:6000:2406:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4afe519ced4mr83222362f8f.49.1796311872940;
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85991912f8f.2.2026.12.03.07.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 06/13] clk: meson: c3: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.6102748928711133805.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9jcEggjr/MQk91nAXdJ9/3kwADof3BGwaI4IZFqxE4s=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VaxSj945S3UP2oK7GgrK0pafvrGRSel8LmfQySCn
 9ll6/F0lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCLz7zEyLBPf/jRZ9edB1QXa
 +5ss7gjnOPfcXHWE9/jOvKqkyt/NQQz/3bTTr7LtuHRm75vKEmdtha0+4ZsTf298YXpiVkZhUMJ
 dXgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/c3-pll.c | 97 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 76 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
> index dd047d17488c..984f43f1c76c 100644
> --- a/drivers/clk/meson/c3-pll.c
> +++ b/drivers/clk/meson/c3-pll.c
> @@ -230,6 +230,34 @@ static struct clk_regmap c3_fclk_div7 = {
>  	},
>  };
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table c3_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap c3_gp0_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = ANACTRL_GP0PLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= c3_pll_prediv_div_table,
> +		/*
> +		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
> +		 * The same applies below.
> +		 */

Paraphrasing the flag doc. useless

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

