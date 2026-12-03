Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312560;
	b=OU7uLgMu58zHH+KEB1wRHrapmRYht/ROZ/zipFjZkbKfkhNox5eaUv3pXTvRK8QnLHIs
	 8qkOGe2Y/iwrcNWe9WvapMo9mhWHJs323b56ynJpd+hAxulk5cf8dGN5HiNIx8ncVlIHk
	 yblAOaYiQiPb6gRbF8KG8F7dIAk5i6wUoHmasU770GJAuKsXOatUHhJjjL4KPYpb3bNoq
	 q81XQVSPQw3TnTTn0lGaHSJDsBszQOz9ee1kNGXAbDbtL1iqfRkRlkqUDUgQnbxRSPi2X
	 u8y8y+pNHVCOqIKLqnAP6MG7Ij3tRPTvc5zpQowz0S0Vz7Ysw0AdHY57YDCZ5lZcgWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
	b=JuAToEJb91nX82PdIdLJ7Raczjsh8LNHeFoFMdR9SR367CSuWyCvG9nQsWE4Bt8xRZSA
	 HAfefhVLQrE0gCuhpkbQrBQ4K/gKrdKnYDfH8EmNdzRR2zU2RnPOPvvST1Zo7jCh8ZNu2
	 ri2QzJeGW7FT97FN+p1ezWWmuyO2dUpmV82ouIhCXiSY8JK8nfTw4/ahbDCf/gQW0Eb0L
	 k9D6D06O6tEhnf15wIOwIJCIW3i8YnOyxLdS7OKGLgcHktqeBxZ7+AtbOfdTB1pGsXN6X
	 P8xb5rJRMVT52EiV3XLEwcbF2EmNKcdElODl1rjPY1I7oQt4ZPj9otw0OOFvSWVCqVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ePMnGAXb;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4299606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4299606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ePMnGAXb
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so133706245e9.2
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796312558; x=1796917358; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
        b=ePMnGAXbpvAHsJubyN2tUCYQMiB/vlTTD1+1Q5n1YkUdV12QFgIG2u8FyFZQ88m61/
         fe1O6fiteY5qijlIXS6235LzFaNpMlrY0DsW8fGUQxntGxF1Prx+SjekMHV5cd9Lnnlh
         3RrJBk+9bBxQId+5pzPOMlSkgWss14SLGoOysCc8NlLEf16yu3BP+70e/UK3EHTUe8WY
         UsIJsBfvJp8M1wfRhhZXWWrdv1e++AlpNUywSEzBxmmgXDSX2B31tcSgMqOssaBM9/0J
         bMApHT2Uw8sIUjOehBJKafDZ953hNj/Ru/wRduBCAt5bfAgMLrVPGyHhSjbs0v/Ls1KD
         JP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312558; x=1796917358;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
        b=19+F5C93WZDOcYIPNrAiGItTSAVkn0VVPaYx2oHGbwAlKK4RFCPI0B+2/a24lE3n9T
         TC/hdMyRswgbgAJmART7KklLZPl/pm1/15qtiKEvVkCvPftRWglSw5e/N1VdZTjN2q+w
         NwK1iOj1xqo/XtIGyaFQwvJAACD0lW2YXTqDZX6lHh6f2R4HsZEQpwpuYuvSw0QBmNAI
         E3pogBdkUlW43UbQ1DnVKQUOmvy30vPpea7F+NUBbBncleQa6g378Zljpixa6VRHFKSx
         KlQWZv8uUva2hYkw+Z5ctjjJBBuyWU+ayF08L/39PRn4VaDfZM9j/kAEMC3uVTMbQpD9
         dHmw==
X-Forwarded-Encrypted: i=1; AL+hErFyJOCmDsNgEZhGrpDThIA5kIZjs7uzV/ZexgpXyH8AKH3eE3TmVT4uVbo90RRYdhL99caXwZ6GZ9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tghTpyU6TesJHyBs60WFMae+f4QtYYcuVjAoq8Sk/4Tid5Mc8
	ROGlEw4kd82mibaoMJzGB4K4U+E7tZHONnX08hln+0W/1dyXSQw9zKkqhVN70yci1AU=
X-Gm-Gg: AZFdTZdF25FyASsfQ+UJ8BL8tW3WhWUo0RFD6tU2tqznfxSG/baMZ50UWBewiDczfXf
	YOnq/Nre1TAt4Tw4hBrInxLQOZ73MkUBNqY0cthWhN0C1V4C66JsIdSZD0LKW2KiGSsbBxNqXkt
	Leh1+Z9qvbtUOcast55uNoFPHZLymZzYrYBGXLnT+li4BBlpZbEYQOhv22nf/nykkKB17GI2i5k
	uCIZ9ETlzkGGVcmbpw3CgeLt1XQIQNPWt30kL0Hnc59ISiUlKv9k6O0Lxi58nVX33VzK6rAkN++
	LTF4WCqd1mjPi/rgwl0N4cpiq7KCUMRrkapYGP0HvKTTObYLNnG0IrMFR3qwUI2NSJ7NeuSLwk1
	sAmOkEKDRFy8fsqXUxOJOcvhdGyprmbjyNjeXObvnyC+pfpEzlHnD/1W+10uvzdPkxnRa99qsqQ
	GuJlroptBhAKxv5yiwLbg0ZrPMxN/i6dnTW/u0IgHScg6adpiFY6ofHGoWlxAqT1BApBAMahiZ+
	dA8DnjgjpN530gEfGopV2dq0TUIvBVfJjxaEMjF36zk7+amM9CqaM251JH6JtUr5dMUs/NzYnss
	3Ct2XI8i0ZJAD+9t3C8ZRLN8zmfNMMRp5Rk1LEQI8z7nHqy+qA==
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id 5b1f17b1804b1-4bb88921468mr836466035e9.19.1796312558324;
        Thu, 03 Dec 2026 07:42:38 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm81403225f8f.56.2026.12.03.07.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:42:37 -0800 (PST)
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
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
From: Jerome Brunet <jbrunet@baylibre.com>
To: Tomer Maimon <tmaimon77@gmail.com>
Cc: "William A. Kennington III" <william@wkennington.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4>
 <20261130214633.4152707-1-william@wkennington.com>
 <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
Date: Thu, 03 Dec 2026 16:42:36 +0100
Message-Id: <179631255656.3767986.10531041529023754732.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=vTLjW+JymY8c74ZJcKSVDIAtCxJUA5RHnYnucIXVp0g=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCvW/e3lh7v7Jba+0W5VWVk4SfzPhp1fUxpOTlK0Zhy
 7pXWvZGHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIin2MDI/EuMJ3p/gvkPJr
 FanddKvAY433pgN7/C7/9ec2NNkaIc7IcK7vfn1I0tLVdl2Htsfd1RG1nim2PTrxr9ijRS8aT2n
 OZAQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 11:54:37+02:00, Tomer Maimon wrote:
> Hi Jerome and William.
> 
> 
> On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
> <william@wkennington.com> wrote:
> 
> > On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> >
> > My bad, we have been carrying this a while and when I first glanced at it
> > I thought it would be a good idea to just send as-is. You are right, I
> > don't see a good reason to keep it.
> >
> > Unless Tomer knows of a hardware constraint I missed, let's drop this
> > patch. Thanks for the review.
> >
> > William
> 
> This is a platform design decision, not a hardware limitation.
> On NPCM7xx, BootBlock is intended to own clock configuration,
> including the SPI clocks that feed the FIU.
> BootBlock selects rates that meet the board and flash requirements,
> and Linux reads and uses those rates without reprogramming the
> dividers.

Are you sure it applies to *ALL* the clocks in this series ?

I mean AHB I understand but SD, EMMC, SPI or even GFX are all stuff
that tend to change rate at runtime. That is not ever needed on your platform ?

-- 
Jerome

