Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311874;
	b=p6YqeW/GSnVPBrMFEfGR864UIO8Wz/lzAEsQ31bbYBxGlbcs2R+GJO0g6F2IuvMCdJGQ
	 7Jxe+L1VGfP2MMQk/8XDGAl7hKkB3WFCvxInsn1UJTW5BXaP60jb/hTQz9B0sOXyOsxRI
	 BSc9afzsdd21x5VbyxoYZW+Wx8ZwlSrB0olF9tFj1EcSE05Hi8JpWEPT2GPcgeRhzjw7p
	 1FgdqpNneq7YSWVTDJ/ZPS3eNCX/ZbjSXcomsAlMmpdrF7tmZgYjWJhRpWIbeS2frJ+ip
	 Df3vEi085ZXq6sDf1+/+etcIhdsgWnKA1OU7qEkMEbbWLteydXqHoc/Fs7WhW1u5CBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
	b=R7OAeH9w2WXqOrPB8+HfJcMvUAGsUg2ZixjdHWrsH0s3ZvLf2EK96XprymyTbzFE7NKy
	 fPV3UsphoCpktMwnxeox7ko/SobpnEIHZGTcAvMxfU9Q5SNJFlgkSpHm8d4gurx2OaJ5a
	 oqJOjrMwPL9k4fwZRX8rJWJbhgAXlhICnhDbI6xHJJtTwpvGvMHBeC5E89gavG1rC6OwY
	 GUThWJ+90/qO4okJI/HzHqJsiLuyuLwBlQSR/GYHXuAc3SW0hXe+nF1OT/fStp6xFDZjY
	 m/5+QzetQVtc4+fZW8t9M6yIjO52tqKF5nU+rfHVh2wy2TGKUCA+dt5Tr7GRw79aRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzMVR2e4;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3354A606A68E
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3354A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzMVR2e4
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so113296885e9.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311872; x=1796916672; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=mzMVR2e4KMjsUW3i7Agpv5pOVnbZHLPaxAzL5+2oBiWWOfnG4tZL3oBYGKeScpIecg
         iT/czkoN+FnPCgGOaLNyfZGIU1GMXqEa1me6YReWkdZziPbude8wUT++1xcOU7z0jNXi
         33axytTSilbblhqEml0zL2fxfZJKuPeXFak+DtJhmtXKyRReZft11mrmW0j1xX7sf6Lg
         mUoWZLVoes6GzOoQY3sj+2te50E7uZtJCmgl4KOZmxFjOuy1zxQIPWRPeBCFvMoDr0jD
         7cwmtFATvDMuf7or0vP+5dTR7f0w12HtUSekgCtY63W7+RkFtewWw25U45nJMYC/g/pZ
         a6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311872; x=1796916672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=nQm8iz1yvkBFvjF0hRYIBtslvy3x6ef/KPnqeK7xghj3Y1vMBmMtnQkiLs9mxFHdzM
         +72tbFR7ibsVeEK8oxq999l4mKM/wtMMKuyYyk4qtaEo64d3d25/BlTN3Ne5qT7KDJEz
         aA+oI7WcWHMMa30Vy7+tMIDbYbV7akxVHtwAI6x0no7l0FBBhozqK3RIhREdawN2ty/G
         ufVfpCGl6INOm6dD7fvLrz3Y5X54AKyZjpg7QrrmI0bUkAxg3VVKzUjKDnhxxClxMOfS
         9I74Vp/1AtzqzhlofY6/rlbUhgxKkRjUBYK/juNWN75BqVwShAsYWvsB6Zxin7ZGFXFg
         mRhw==
X-Forwarded-Encrypted: i=1; AL+hErF3iuHuta1D9eIkNbzG7Z6qxZr2WqqEnqnn3r/hqlZk6AjmhE7u08Q8av8y8/6VWMcWWb0kTsAecaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DIIF2rEnbT+NUTvPn2GpzQCZ9C9YVqack+UFNi3kJB+b/MXHS
	vGLcuxdN9IjEf73hNyboQY/IyU03z1kAjkZGg1MF5JBN+E/IOkMalTH0yYpi0tadLoo=
X-Gm-Gg: AZFdTZdP0qlcgCqgrNpBASMAuoJg3pXMaOOePD1IfhWWfaPTEIgn4eNXPs0o/UFnQrf
	4TZM0+kE1gdo1EhOxnFRpHLhkOcPdBm7uxd5b9f5dBDcHlTHFbdT65h+zg97YOAGCv3eWe8Hol9
	miHBqbJtmqiQyJDJLaVude7kDexQtniHNMcdhEck7kSrn7k7oDzPWh2hUE3c5/COZdkLux8ozx7
	VF5pTiwnIiP84HUnH1HIBC2k2eAnt8hMdhhXBpNhdCqcOLdrgEVwBax1969ehbmD6gCgRHGFG1+
	GPdDpxzfp5YQhdfcr8LEyTx8UdBBTkH6v1OPaBOVrTPZ7srGLHoJ910rm+w5FoMip7HS8ZdykF3
	UlM26rI9CO8g9GtDArdWeKPD/cOz1SzRegLgZ9Ip5PC1vdL20WAyocpUWknZbYZa17lbECDQF9l
	mcz74NlPZzG96Ak9y6f/hiPKDkLcyX1U3KOFwquBCwgZ1a9b6drEdgZqZrKBKBvFMjbSHNEcSS/
	3TV/Q8kKZNOLUOdCb9FxXGJJ/HGIgKD6QG0BLAALS2jMyujRVoMWR+MZstkImiCSEdIy5Z+J2b5
	XGS1YudGSrN+e3pqGOQKAkltsMa4qcLoW7rR9XDbO4YQ0aGC
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr868273675e9.34.1796311871517;
        Thu, 03 Dec 2026 07:31:11 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm745762755e9.0.2026.12.03.07.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 05/13] clk: meson: a1: Model the PLL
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
In-Reply-To: <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.11732721321555681254.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=361; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3qHT/ipBE3Ok6avOj031aSo5KfzY8JvUgmaRJP8g+k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VayvEF/FI5NiA7ojlsQrmZpEbWnO19g/o3uz9NeF
 E0tvJzQUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgImUtDAyrI3V5BGXUZnzw63+
 5KwPzGVp9fbGL1ZuWvzawuhUjqtNA8Mfrkdzrfb8bbt7RuLm1Nc/3aWMrh96UrVuM6939N0ioSe
 CDAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On Tue, 01 Dec 2026 16:56:18 +0800, Jian Hu <jian.hu@amlogic.com> wrote:
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

