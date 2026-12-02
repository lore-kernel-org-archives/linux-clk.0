Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248028;
	b=ENnoesPP2PdQKAZgMHIl/WMalt4k2fPBz/+tpgrhUZHyDD4nVWTzZbe1x2hQAVobwm3f
	 kBIlfgIA6hVEMBMw5gndx4vyA7q0nHnmr4PfF8WjKFuaSQ6kQWexjLDcopuazJ6wNSLrb
	 TSnufsds+iWUKL6wr6Nmgpci9VHi0DTh/8d3Ubuj0LSHi6Y8T3JyIoR047xJChypfetUw
	 /izpa8rz2ViCEeLVm6FQDEAVB6JUMZBeF1hOqXLPOp03d5W1hUL1+bcp8o474qYPXkbpL
	 8m0r8GzF6UVjdV81eRCVedAKjpuJAsugXB9/SWyuyBmPGuoUDV+hm3HEwrDydw6SC9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248028;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=RGADdEwmm+0krCD7sznnunNUlS6ta2LGEpyI89+Bq4Q=;
	b=4iCFWO1InUL6cac1NmmUGgp6DFqxLFnVQAC3RzN8yM6E4qnl8TL8Bjm4X5ViNd44wc1G
	 MmP2HvUxLBKE3P0ismc6Roa5z+SQfA18DoVka0MorqnvepWdn854njo+GkmWi3QD18q96
	 RSnIMO0uZSYhFlgR+MDkqV2p25yRvuTqNKIAzvsmFPlwBrqiZjFvVdzIUgq5el3CBnr4r
	 Xzrq2V4XDYsE3Q7thBwxNwVBg73EQ84cURM43REnv11op5KrHJxI1+/24EuOB7tmKPRCB
	 QMWuaSduQZpiKI2E2aJ6Ap6yKKHZ8o+JZ5J9nj5z4Uhc0d1cH9ML1Df10Rk3zaVyH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FzoPHEcs;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36199606A69C
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 21:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36199606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FzoPHEcs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=RGADdEwmm+0krCD7sznnunNUlS6ta2LGEpyI89+Bq
	4Q=; b=FzoPHEcshOs7xhzPYPKWAl8vxOe1HM3ipxg9wZuLSo1Ps2pbNeV3nuM/T
	tpXDo5NXIG9wcjDJhDmXMuhWBiDJg+rfF4nsiQbguHSGMBbxPfsb9dfwesRejlQU
	ytS79btgdKobp9Ywif5cOVLmN56Y0rlKgr9lyCAVLMpxs8zrygcVpb53kiAFiXdH
	wZPkyOfn5pTDb0jqNc6QKRs1vqoD9PcHqST1bRCxDvHyEDqHEdUxL728lNgnGwnM
	uWT+F4c/HFifRBVyv3FHTtPWVwMMLuKgVK3KQfVUzJSH7afN+wju8Ej7XVHA7PMa
	Qz3m/gayelD9tG+ZLYGT62uKUqX6A==
Received: (qmail 931955 invoked from network); 2 Dec 2026 22:47:03 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 22:47:03 +0100
X-UD-Smtp-Session: l3s3148p1@b95Ula1hYrgujnvT
Date: Wed, 2 Dec 2026 22:47:02 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v2 03/10] dt-bindings: clock: renesas,r8a78000-cpg: Add
 all PERE clocks
Message-ID: <axCR1j2CXjWJ-oxP@shikoro>
References: <cover.1796221861.git.geert+renesas@glider.be>
 <a7421405594a8237d1f6188008d6ee7b9b55021e.1796221861.git.geert+renesas@glider.be>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a7421405594a8237d1f6188008d6ee7b9b55021e.1796221861.git.geert+renesas@glider.be>

On Wed, Dec 02, 2026 at 03:55:19PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Add all clocks in the PERE Hierarchy, as listed in "Clock List (PERE)"
> of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in the
> R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.
> 
> Some of these are consumed by the GPIO modules.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

