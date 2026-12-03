Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322277;
	b=NN58ybbRhNm8VGdA22j/Qg+ZT+itkMjVTTT7Fo7L6DQgOt77ZikfmibtDn2b+jXn2ltx
	 wYG8z7n0BI4gDhy9YD25HXt198fqMetcSqHV7Y4rLJqrt0B2OPUdXcpBk1tv8gJ+3oiPd
	 nlm+6LezTcICloGbl5jJ1Fc8H3K3m96NfBZPBcl1KPIiBwlbTzgDS90SAKd7uXslad3xX
	 ojhpzOK8Dn7NQ6s2tjo8GHqJXFMvnO9x9j29Vlz6zi3LlkWG+1+CWtkSxeCcUVyWhKLBd
	 b877T9PT8vT0ZJzsxMSpC5hY/t7t+IAXpBn+D9LqraXYSgZ63iKY8kXFlRDL0kLwsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
	b=VIN5mFo3mVthHfRGRxFL0PE3ntzwtQ2hQdcBBRNDs6Qh3jgx4k2/86pCuSkzM6pwLzfC
	 s5fuAjUUd7W7wdcfc2FNjvWY8yO4oj2tHHkhi3U5+nYBqRpSUR1w4dWPaqjFnmICOsJBi
	 HwGIjS4pB93d2yJBNX2Jj9P3gCTuZ3GJVMFNBYrkbSDhMFVYflIzq2ryCv+ZY71Jsj5ZU
	 m0Qusv++MwFof1x4mAlPByk4R33kBPNtvPU0/yI/hwKzNBFas0HsH0kbtSwkCJ9Kg9Or/
	 AFlJ2VoGZjEemz+jtQzcuS81Vh64QIhzO8a2A1/v8waAqq1AyFMfSabJOK54qR/Dz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewZy1SsC;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A996D606A330
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 18:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A996D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewZy1SsC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso918925e9.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 10:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322275; x=1796927075; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=ewZy1SsC9uQmogjxnG1MVHJweTuZlGHfyy3FaDL1oZ/HJC7UZCVOgBOb6sEmmitM0r
         CIg8tW8Kp5DDMJUe/97WNffqc4sZNSjRqDrjNlV8r/FSnCZ0gJpZzME3PLnzMzJwZBwR
         sOBJk35xuFYzqsSV9Ea3AHvWAnmBLaF1y1VvVuTWiklOMVLhNSoGyEBp6xFsqRyBBAFB
         cO0/yChs967hk/ShkAsOcua8t3iGtoFnduOzD5Mk1Q2Y2yUTqwhuVAlmJurW+L6oqHGB
         e+ELQaucxK+N4XR6fvA32pbJepGiU6b6cnA0EeAJiywH1oiyM1hw3shwKAIglgi6c6gU
         ViUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322275; x=1796927075;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=RcHkVwZ9NkvoZjt5ZpNT6/uAzKrEyR8m8E+fXtVGFAT4aqOlF1Qv9jzaHia+qAXp1a
         LWUByEtnR0N4KIkSS6tK8G2gVSAna89YUTbO/2CXPr7rXnSsEcRRvdIQKct7WfhjT51d
         dzsInAD6AaIANXbFXgP+5sUmekqCopZ3z3N/4wCYHeimtiuU+sQ8yNrbpRT/sqJDfaMw
         QuFt9N8VQSK9qmT0v35r82uZXYbvsacwdfhO1rLWsq0zOuACwp8oXVhRSd/e0wjOHYu4
         i341s61u9WZbd39fZqU/LTCNzzCm95lu1V6+lbUg4x7ytUz86ys7H50Mjyf0MEdvtke6
         1RGA==
X-Forwarded-Encrypted: i=1; AL+hErH0wM8qOV4qir2YIZa09xUtnEiWNwJOfdB4KL/FVTGV1tEb1tYPQg92mZEvZU6aJ/Pm9NXAIobKDks=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m/0EKaPo7eWnpwb16zbLvgWmV2A2lHElSrvc0NMqVcS5TkMlW
	TU8aDTkJ3QFUzLdS4xtUJ+0XJ2ikT22jKqmS8iiv7vkZ8cbDPebOhju/ag5lb42Lcuk=
X-Gm-Gg: AZFdTZdvca8hcjskTkT/2UlOZE+lfbMt3IV3HtStcZn6yzAKpAzupukk53nono1Dxku
	G3OIBsY0pwFxzFrTFX5CumxAmcYkP4lKHMXHzD+K/qsT7oZOusdXfOgqAntgeBxVVXLfTmx8DXx
	p3Gcb17uiCay6VE4L8G6bjk6550H4y/l3AaZAGAZtzDLZ22SHQ1zG77lbQh5+MlDyButIT09RcL
	XZK8n2T0FCYzFbhUf7xvnaxXXTyoWo5HEu71uZxE2R+YGTzc8PdT4pN4ih24n/xuAs67Vpg9whe
	DG2/xMA3of8pCqu8LemIBMOnZOtUi+o8tmGghg335JgLP0h68RyZtmR7/0GZpYASDMwUhSRYHxR
	1Ob4ab0cofH0t7xDcGaRLO8XvIIwmNhkp8bnE1bj/jcZ/zDVZV0DRclDwhbnD2AEfC/IwplaoHj
	nEPX7R6lcZR4qtqDg8n7AwYvLuwgZMCZBKC5DE/ELnvfcRJXkcrSmIjE0UmAslVIBhYY5c+daS/
	u97lSD8dMgi5FFidVvqK41betzGvaqtBj27wGT84kIXdvIMipwWG4KGoITsE/uYZSZbqOxIsc/d
	DXc107wijasHvM8O0heLi9Dz23yidxWRrY3lDXnmZAbwpDeKqtfTuHbRbV4HPhUBm4LSZQ==
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr895022635e9.6.1796322274976;
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm835867735e9.2.2026.12.03.10.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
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
Subject: Re: [PATCH 09/10] clk: keystone: sci-clk: Check allocation failure
 before copying clock array
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Davis <afd@ti.com>
Cc: Lee Jones <lee@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-10-lee@kernel.org>
 <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
Date: Thu, 03 Dec 2026 19:24:33 +0100
Message-Id: <179632227333.3916230.7698020620975219390.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PJU5dz1rX1p3iqEttH8StjTu+gqZJrYKcdLqL2KGztk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCmx9+q+WMSYtSv6rPPv1nkGaahC3X+vNeN86/3//9x
 vo0N4m9HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZgI10JGhml7X4RO/uW15Ons
 mUXad4Pmp7rZ3kriTLzkdGVW1Jn9+6cwMmz5/XQS47etG0U/h7R9f/DomKzPhSPvrk94c1htguC
 fIl9eAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 10:21 -0600, Andrew Davis wrote:
> On 11/27/26 1:25 PM, Lee Jones wrote:
> > ti_sci_scan_clocks_from_fw() calls devm_kmalloc_objs() without checking
> > for NULL before passing tmp_clks into memcpy(), and invokes memcpy()
> > with a NULL source pointer on the initial iteration when max_clks is
> > zero.
> > 
> > Return -ENOMEM if devm_kmalloc_objs() fails, and only copy and free the
> > previous array when max_clks is non-zero.
> > 
> > Fixes: 3c13933c6033 ("clk: keystone: sci-clk: add support for dynamically probing clocks")
> > Closes: https://sashiko.dev/#/bug/linux-4e2ecf16-17f1-4188-880c-c714a1bf588c
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> LGTM,
> 
> Acked-by: Andrew Davis <afd@ti.com>
> 
> Side note though, this function `ti_sci_scan_clocks_from_fw()` is an unused
> legacy function that was kept around for possible debugging. Now that AI
> is finding bugs in it and causing churn, might be time to just delete the
> whole function..

Please submit this change. This is something we can't figure out without your
help. Thanks

-- 
Jerome

