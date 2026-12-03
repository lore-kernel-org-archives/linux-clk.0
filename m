Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311871;
	b=0pTDiYYbjizxBRhK0VEy0xU08jialezkFh/dLJHazooH18UAeOCBHSVCB0ZlDEiZBJTo
	 naroYCTLTV/Rnz1WJlVGqN5JnjlwE/7IbflHYTaJij97h1NTa6ZrZiwLDtzD4fBCZsL+n
	 Jg0L4922YPjGb0d/CLAWTVidmVWapvClCbnZtDSc7WLsER9iwJZD/aRGZ4x7Fov/1vp+I
	 7FMebskHeJ6xv8DhZeUcLRNc7easqzj4QCyyANeKRBq2pEIxNtaufgvhxUlhMG8WywLBX
	 PiVA+KKNCw7hL7migu0ian+RDmLW6qY4R/zXUasxr+XCHQuQETzxpkrP2eBhFCBouzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
	b=gAPalj27JB+aRkE+3HAZ7pxF7rES10RKVlrFbb12VyvwaPYQHwexM2alL6o190gG3LTN
	 Nfi0GBKYb2VBMPtANNzKnvvCqgNXeoaMwmoMaqJZvht6kuAfPD3Z2s/DyioDaF5x6kNof
	 0fTbYMA6Qmh3KEGVKOHZzlXnALES1gIzksw9DaiQnCf0mPbczBAf28jPWKP73Dhe6oZL4
	 YfRRAlBl3ZG7Wo6Fa14Oh3ebzM9Vh8CL7MtvgmupDmAg2ePAeCLJr27QEtpU2BF3R7owz
	 U5bk5Z+/zUaC3OcF18BZunl17t9PU+tPVhKqAp07WmcBiwbPkRW8++ilkw5N2q3l8uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LFTpYeQ+;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879AE606A334
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LFTpYeQ+
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso752122f8f.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311870; x=1796916670; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=LFTpYeQ+eNnTh/kd4mTncRzuekT5oCrt/3hO4CFcLNegd456Adin31o3DaRJYJ6ZBb
         /5rbhY7Tr7Tl7vDSVAyF16DVpQxQE2jENAai7Udko43Nqv/SMNKNJxuBrEklr772dZhr
         U9MNiwSjG8PFZCV/6cfkv0gjgbFWHwcq7NUgIc1urvOgPT6HnnUYNFBJUve6EGfKGcnF
         xllVGKcZAtvGR/pC25k4gl5mPSebJxwtGJbsNckcyNQ0eqYc7h84GTYBRJJSoaPAfz5E
         2VeluBzk6oPlKKPYxUK24Jj5CMBCaikdG5qylw8YKnxgcPI7rhs/zhZaFg6/Tvrveb+c
         wTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311870; x=1796916670;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=x8KAgaeHAw6Jcq03rn9EY1rZrcXuN5n1W8dn3KJ/0VnRkS4gpcT5rUYD5BqOFqnYbo
         Jqqx2lLkdRC85RxPUup5tPw3eTZI9dUgYhfeJpjfCpHUGuLyRf4kjMsG9IQvjuwKLV62
         suQP76rwL4W0SQ4kX84Y/P38Qu4D80NuiHOPgeRen13ftrg/aoTAoWSL7CrQ0dFqvPvH
         RcdDhYJzp/fjf9Si/lE8N97WQyJR9sR8Lo055CKGeZL0xt9Mv5aU4JWPGakpAmTDddXS
         Q5T7UrFG7vsZceif+jMv0n64wm49cWSFWNA/0Q08UOQfg5QMwzbKHx1WBOkbDhIxsvcw
         Jvaw==
X-Forwarded-Encrypted: i=1; AL+hErELR4ncRDMbhwwu3NaFZVzG7AX2xCU+8JRYCgCPRZ8ffCx4fOwVXg3J2AnnjP4la0l9IuseHC5qC/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z80zXcA5IGrwddEw0ywWS5hcsTHozoTKjQOauoDsECtbEwe8X9u
	aSo6dJt5tjmQfuhznzN9jpZ8vfh3J4nUZWdRdXofLKhIubBLt/qFffEXJmGDABRxjBc=
X-Gm-Gg: AZFdTZdAqbCt2cqI3n5bIeua2MONh+FJ5TkEJ1Uo6UGv+BuiYP83qfNzFAF6M+Cc65P
	1J57hKZ9OrPFr8hvDi40DNEJMEKUvvbwNQ5yLW2Gfiiewdnl5wv1RLE+dSGYHIZzCSAN3jKxtxD
	+qVCvDt51ZYXHN3u4Okh4d9EvKB0bIGofINl3SrIp72mTAIi3vS3M63NhOLTRaOFgjSdN74SXac
	E/+lt/zESu/1kqvOwTLBpJ3PvgIpyhxgHlWxZnrKAkI/ldTtyQ7ZA4sWz2CaENSlWX+XroIY4vX
	gPvaTcGGzJCdgshp6xzKdwNzsE2DQ94CThsSyWxe47yFoIfkq7fWcuikZbi3TQYl5XEO4jdQ+LD
	Sg04bitLfZEIrULrziqoPbYQ+aB6jmg4QIjH0M41WzGXbGcQ61Cvvc/BXny+hFdbVtNiXwVLmps
	5mSKYH6laaF25FbRbEHHE/gsEaWo39RRjsrLuLFm5NQ+i9TtZJyEfRAXzHioTeF6iw9XcV9jgwT
	cTYt2hBXQtwouoUpQgjEdrqk+o6jQ1wF6hccXS5dW7OPw1VpsP5netQJmHw7M9QuxaR8cfa/IAq
	z6heRoaP+ZfMjw/VtodU2mLQUP+R8aK/5dXbroIuVFGaDTAjSw==
X-Received: by 2002:a05:6000:1446:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4cf4461487cmr5608940f8f.1.1796311870089;
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm97527832f8f.14.2026.12.03.07.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:09 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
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
In-Reply-To: <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.3442138496590879190.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=422; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QoltHJlAZ6oI7PsJJGXKPstQD4D6TdGAHNVz5elaNNw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VY//ER7DnekLzhXpby7YvbW5ktt02bmzS9+06xQt
 bJQQX1eRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACaytprhf1Vc47+jq/xVP+zf
 ZLHsyLQ/053Ucm+Izanesl6PMbfnx19Ghv+93/WFH1aray+K5N2R8SrBurtZbNeMeVsOuS1/nnV
 pBTsA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP1 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.

Fix the description

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

