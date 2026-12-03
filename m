Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315805;
	b=4+jn4PFnAqCb3nCi5PRLWAABj5+BFzPfWoY7Qk00vrKhDb17LGdhO+29qzGo4QX2HQIZ
	 hbvdcgA7xrhskqmNZc6dTtOr48eiG0dJpotXamjSYfZhtcGxyXQeDrD76RVxaC9gRVv1K
	 FHq8HX2c00VPZBRh0t5bl6EkQY9c5cpDxRCs0yYcuV8FYjyF8KeaQMzW7fmNvrYiKEMfN
	 RPBLFZTXwdZX+ASTLc5oZQxVkuWvZGumfPVOp5kqJjJWi/wEIOkIDJ8pehV7uIylnVfr3
	 k0RwNp1NXa6FJmmBmZVddr3Cn6ug7yJsMj3BSZc8msRiDt5+uvXDBIx/00jTTHEeicw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ouVv+tAgryDJVyboqIKKoBnRc6d+NaBzvkPCLgs8NHw=;
	b=x0WgDWYrPhoNOj3+uFsyHFOUov6c8h0cASiFQSf+CM8gXXIxmPpDKzjPI6r+c8B9N9zB
	 OVfiwQqQHUOJ8Y4a3cvIPfpYC/mr59Qn9Uj60X+0Qnn2oXgpPZOEBgWTz0nv8J8TUJpI2
	 ViA2Ud5j/sOLYaRSe3BujTdH4gfx3PJKbuQuo8SzNqp2Rq+uNA67vmMReYA5y3a1pE/6a
	 Omnf+o44uaOwF4Dt31ljEN3joYul/IwMo9pITLWqxEcXutgErFPt4nxwiv6L/z8zBss8q
	 UJP7nj9fw5SS1hBXlElmRSjTQGkri08gxvH9HXLBmWSMUC2xpZTQEJWlHFWNLaDe57Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="I/KeMoJR";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DE8606A32D
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 16:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DE8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I/KeMoJR
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so57930f8f.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 08:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796315803; x=1796920603; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ouVv+tAgryDJVyboqIKKoBnRc6d+NaBzvkPCLgs8NHw=;
        b=I/KeMoJRYEPbcyEUmPMSaQK5zyPeGrXy+IRka+8UCN3hw0E1FzP/cULOSpXGCejBK5
         gttL5VtGvHVvbs69FNW1LDEOsLK9fvsuKLnYADFhQxFZ5xQ4QoOB7HC3eoG8M3kN40rI
         +E/HOLUXMNJXStERo5AkJr45jqkBl0p2cqBf81MPsEGMHwi3kHdWgmEG3pgRE6Sw2X63
         jWJ/O85nR5g12xAPuz9Hn4D3Auw1O1W2axub23lVuMa+gBt3s2uLACtGBkcKXTfbAUjk
         hl6yjA87c3gEhS0KN03llzUuXf0zO8k3GXBUrwq2BxKLuQ+kuMET+Hg8SJOiLq6TkbHZ
         F0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315803; x=1796920603;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ouVv+tAgryDJVyboqIKKoBnRc6d+NaBzvkPCLgs8NHw=;
        b=kxhlzSrw2ZgDqotNf4R84JOgEHuTkThWp8p/dqmDMmPm+T4BC6gs0W9YXF2yG44rXd
         /1ub20jwJm9P71jOLnNBwlgrcOdQ24FkLy5sD35gaRMYLQKy6/Onm9OO4qqOLzdcZnDb
         E2ICypt9j9xxIPzukJljdFO4pea4XHFEq0TQi9/LISl4lzng3iJRNQV5gfKj9xpbzSKR
         fMl1hKnp2CcJw/j0Sd44Bu3HUhGksrossGWLPXEGHGkRmqPUCxQutYgbQlBjeRYBXcF3
         /UR3w4IutOup10QGfCNpLLfGwyGRi4kcWug3wQnntSQ1APn0ahb3fTrj7/DLu5T2lCWS
         VoHQ==
X-Forwarded-Encrypted: i=1; AL+hErEAF4T1hzmwJpstHds3SSoaCoMIm/+IZt3cupTiuYGgizbsLV66vko+/x77i0fgQbvMUsN2vvfRA6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z93dRiMMFOSyJoVNtmdZ8+VqK1s5xHhyOiPT6MvAcGxaF2e+Vh5
	iMLK3bzqVSBXe163keDsZ0tAIqBPseNBWMOGJhItDcOO46evPIEOL5+4VHgzdXGgnBk=
X-Gm-Gg: AZFdTZdxHVfCajk5LjVHx47wsaS/sIDb8DcPSTMRj/czwlWn1G5RMJFSqtZsFHthaS3
	KGWRjm9juDCc0nzSAJkcw6ladocsHz2/PS/kBkPZLB+gNhIW4+bnCgUfYo28r/uOc2ui/VIGJut
	/KJDSQ7slVtSdAR3WnxF8XAYgv8o+mqBd7KB2DHuVdE5cBO/4ewQoaZ9bJoCVUm9O8WcI/f5U9F
	N/AIYhnG78PpAwRdPnlhF6QclqfYcHfGMuLspkJFwkMNuowGWXCxnNj0BSMa20+o8sg8Rq5ECa9
	CnVXLFW0nWt8ocB8RMglmSgYAqINdqnnJyeU98QWzEqLA2oH5T5dAhcQCQjgJIZC3yf5zn98rV4
	L5odf0JllqKjzoM+hsDcB6v81+JsAx3AyDxvHd9/6QG0Y+3tL4NvF2tJ5qGnfT7vlIyDiaVGXEe
	nGuARgPOW2rZfVnT2hJ64gqsqL6QWtZZH8vpDtCUPmQBOEIMNTbqi6EVSWWOwQe486FaQ7joxLH
	mDFjNAFjjbsa+QDpAAS2I5MPTmUuMcAdGoxbcb56lTk26WSEEkiCWu2y7zM7toM/Pb8W6yJs1UN
	zQ3zzLqo23qhyudjB99CfKlSVgNTEKGWdw==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1115336705e9.5.1796315802665;
        Thu, 03 Dec 2026 08:36:42 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm787713125e9.2.2026.12.03.08.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:36:42 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again
 after unregistering it
From: Jerome Brunet <jbrunet@baylibre.com>
To: Joshua Covington <joshuacov@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <masneyb@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261203151954.139565-1-joshuacov@gmail.com>
References: <20261124231751.83938-1-joshuacov@gmail.com>
 <20261124231751.83938-2-joshuacov@gmail.com>
 <179629359981.3767986.8254684000680163977.b4-review@b4>
 <20261203151954.139565-1-joshuacov@gmail.com>
Date: Thu, 03 Dec 2026 17:36:41 +0100
Message-Id: <179631580115.3767986.8710364303949635390.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1649; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ELCJjgP5INq6Zu3QPoeAmHjBPJOzIJP0LfpEoLwM53E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCs2a+/8Ief53pYvJ6FYnn7rOO3F0mvuBg7HvW72Vnf
 NI+ZTmmdZSyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAi1usZGe4dNZkhtUzwx1cR
 swuyHf+OxgZrHthRJn9lUX7fpA8n2J0ZGd6cF779n++33ZmJKx5IWc7bzcf91z3b4E+DwISPtT2
 rPDgB
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 15:19 +0000, Joshua Covington wrote:
> Hi Jerome,
> 
> Thanks for the review.
> 
> On Thu, Dec 03, 2026 at 11:26:39AM +0100, Jerome Brunet wrote:
> > IMO, the short term solution to the problem explained in this series is to
> > stop poisoning the init data in clk_hw. The framework did not allocate the
> > data, arguably it should not be wrecking it on purpose or otherwise touch it.
> > Just leave it be.
> >
> > We should however put clear comment/warning that provider driver should NOT
> > be using that or count on it being valid.
> 
> That works for me, and it will remove the new clk_core member and the
> object_is_on_stack() check. So far I have tried it on top of v3, with
> __clk_register() no longer clearing hw->init. The tests for registering
> again after unregistration and after a failed registration pass. In v4
> I will also add to the clk_hw kernel-doc that providers must not use
> @init after registration, as it may point to init data that is gone.
> 
> The other half of the patch still needs to stay, though. clk_unregister()
> leaves hw->core and hw->clk pointing to the clk_core and clk it
> releases. Without clearing them, a clk_parent_data.hw reference to an
> unregistered clk_hw resolves to the freed clk_core, and KASAN reports a
> slab-use-after-free in __clk_register() in the parent test. That part
> costs no memory, so I would keep it.

I'm not too the sure the WARN() condition is needed though.
It is very late for such a consistency check and what it is checking should
be guaranteed by the registration code, no ? Can't we just skip the check ?

-- 
Jerome

