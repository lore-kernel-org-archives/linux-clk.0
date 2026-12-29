Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553414;
	b=UmtiEDN1BHygmlWMDrevwgfL1QYhUc77oi82ZTAsrCZiPNIMjGlG1S1gMgeW6k8+hx6A
	 KMnnyTN6VYP+A7wgXzk3myABFr+n7AMTEIIjOMmRbWb+73llWrsqKR24Fp2LGUIOjUD+v
	 G14moEkYd913F8dnnxpXkgEbsXZJhq0nrFUKvvRtaXrm1/KJGggvBCfkfAOgg2sGRJzec
	 lbB+VOXgS1YZOj/FHgvxSDUGf3K47tcxr+g87i/qSBTx2guDrGl7bY/TSAwvaHklx/pLN
	 1E2O3oX3H2A90RR3EmS2ItZPeC9myqHjuAFKQo9GZfou14uuLLoCtqp7j1MkK2EjsiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
	b=4LrFNu4CFvQ1NVUVRM4ZfDQyDyvhTOr1baBs3DHqsCMJT80y1et23LBopXkwtWlFHGzo
	 BSAPfpQh8Hoy6OTHbrdU7/kyLEiD2ELaQZ443dPNtStf9FZ4rwOmpTAXc5lanoAxRNZrP
	 p6yUIl/2shh9NDpuPflBfQbkR8TWRuzTqmzz+Lv1pqvhxwSlmi0K8nEyWOsu3X1CTVSIz
	 au/OvqhXml19xePJ8LUlLNziThpy9HRXovOJmpqS6TyEtquPA2Jg+EcUpMGoRbBFX0EHa
	 MSFHse/3/SSRWob8G1d7zZhce2DyEthmEn/N3FDWNihsxGcXd2qnJkn51Q45y9dmbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pAURpEA/";
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DB1606A335
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 14:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DB1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAURpEA/
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8fcc245baso55917127b3.0
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 06:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553413; x=1799158213; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=pAURpEA/EHd848rdDsVB1UOSWcVC7/9qyhut5Dee7TZNxTW8EMXfr54OsW4qUsMden
         fPYhJWr2iO9x555xg8mix6i5xAZhOcwrpdXLJiT/sTq2ehCHFUwkpZ0NvLsRLMC2+Dxn
         XyylY8niPEhDpNE84r8Ci44Co9m3UeK0ly9zBkt7MAluKOiBnPH6vWs/QPDXO76a6/f9
         1O+pe9110JfEOLGYwS+Aeuru6VCTI3lkU8cOD7rV1QGhtkjngoVWEhP3RoH8Dj3Rceif
         1zsPqTvXC70eHMWOEsS0c/keU+HfBD8TbSoToWupb4v9ARDhSn5xVyojDR1PtAL4nJSa
         OClQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553413; x=1799158213;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=p/9z5yKL2UT8yZBdcRdp1pPZds7QHxYGi59zH2A8bqg3kVcO4kdFAWsrX/Q7lAdqdq
         fIOWeUjjl6hwy9FSaRFNO17hIV4Lq89OG0qF74KJXTF70VhNJSMCMDjOC1P/vBfolpRu
         Q9QMPiltxbV3uGnJAWPASBoXcOZQAaWkF5eepH/eJ7fS+4Xh+MK7IoG/877Ia0G1uW2r
         pSxGAmWIsOhAYUTMpLqHfOoc+e6JMBewkeAui0TLRltiC/9wmmzObWrD+a578ezOurwC
         fYXYxVOfd0Q34CAiF7+BhIz85RZhVCRDNuD7yAcuXlr1rbjtkiXjyjot3OlrsxUglsWS
         ZX/g==
X-Forwarded-Encrypted: i=1; AL+hErG9rc1Pzr5dOJAZkYUt1sQmcdm7hLK3f1dKs+vkxDW46FymarhSZrtw8C7fAA20R+NnG+spo+XIwrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3LzHwyRJnhzW3y3CuqRR/j7rr82XedSXQXgLXc0UnT4YOuQq8
	40twTK959vLd+wNGr3HGQuDVwYG+MPsoxXGgYRnbGdDIV35RItIkZ322
X-Gm-Gg: AZFdTZfmDULC5UbmmN52w3ld+B/bLXK7PHc1p0scqhqfegRdVf51Otrbk9aGr7NhGY0
	gLkhc3BWQuFANRdtRJpoiitdY4ivwYHCuGFuwpY7PEhfFEaglO+zMjAc6dPnvbvSxPTKReaAdKp
	Q2cuW6X5c0QxELe34qVhHZf61uk/WwesIP7ndFZQQYpqd/a7qwXM59E4KEs6XZMupd9khsEWpfL
	nYFfa3io5Vx+Jnalzir4n//ePxMInNXvAosG0iVxL/BsrAtMpDxA4GnJ14Y3zPv3hysdvKerEMj
	TsZDiAUC9BHLuqI0bovioSs3HxtedJogSCYPvQUYUrdew61hRadeyCD6ZSZVYxSq09PNfi51zNN
	jPt2RF/9ne8sOTDeaSvL3/ksmq2AjuVsYSKKioCsXhd12KZOg3NY+RAVebb1UZpYQKRPEp+zK4B
	PPqzfj1n5+Knz0d/hr+EmikAg3qu24GTWQ2Fs1pR6xLfGHkrFsXZMpI/Y4DnntGH48J3glvooLw
	isHfFyjfSiBx9EaVG+qXlgPjqy4UD+6Hbq0LI2CYcaLrRymSHcJw5f6sF9bGEI8QGEs6qntEtK8
	yVZrExJLvHjLPn8BDWeAJfGicIaxQa6l9FHsc3CK2y5Fyl0=
X-Received: by 2002:a05:690c:c609:b0:8b8:e833:e7 with SMTP id 00721157ae682-8b9192c0915mr48460987b3.53.1798553412430;
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm132383247b3.2.2026.12.29.06.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Date: Tue, 29 Dec 2026 09:10:05 -0500
Message-ID: <c42dd16fe1474f772a31a04c5e86203d.docular.xu@gmail.com>
From: Guodong Xu <docular.xu@gmail.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Icenowy Zheng <uwu@icenowy.me>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
 James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
In-Reply-To: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Cody,

On Sun, 29 Nov 2026 20:32:24 +0800, Cody Kang via B4 Relay wrote:
> Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
> their bindings.
>
> Signed-off-by: Cody Kang <codykang@vsit.ai>

Acked-by: Guodong Xu <docular.xu@gmail.com>

Guodong
