Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248012;
	b=zNBbUGjm4LwYccBUwrNQgfekcYsu3fBpqnXV9KHG4ync9aXESMi0WuAQ828nxx42+Bf8
	 MoQpWEVPvQRwipPDF8ES4s8zNGspb4gdyeCuIBHC0XYHOF3q/438FyGAYnHD7A/+lCbk1
	 TJ9eHNkljBIaZQQzT+f/ezBS7GiGMV/nGaU5az+ztZnGDell7GPXsjPTYJXoYHTj/mkz6
	 enKQN2jl+Ppt2z/+XEREqT3Ux64zegE0LoKPsGHaMw5TJTv/gWAkywkyWHH6Nn56lV9lm
	 dahTQB5z+8CnFm5bkpCwAWNdErJCvcNUI3ba1ne22ojgkE1VhESMqdnnh+oLvg1KYpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248012;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=H67sM4cNklmHJRFpnCX2SvsXZn5wEfONGvnpcksNPOU=;
	b=W4jlFQDLoycdu+sgxCn4sbdbhvOwtjRaeFsx6xssrERhQruFEWucbdeJRMVC8/79AFeX
	 Po8hlx6Ow1aaSuqxbCfAq/kMwM73VmB/3mCOMF5RXXtTfS4jFdSxgqZ0XgkxQHVFQH4nA
	 lwqaYEb4C+CXETQ85mGFbgP4IJ2DkunLOUsseAKoMM+/wnR+4XzWBq2j+b0YL5B+65z7q
	 m+N7oGNoV2JKpZiC/ZBTmtylsdOJpYiyj0a0vN9xAFUn+G5iw9teGX+d4Z90cShMI7R47
	 ZBO6eoIY3vCZVQcfmRH9bXiqu7aqzmBw3sKGFDDRAwIRJZPMf4Yoyuk/bicLeIcs2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=hW7kst+j;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD37606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 21:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD37606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=hW7kst+j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=H67sM4cNklmHJRFpnCX2SvsXZn5wEfONGvnpcksNP
	OU=; b=hW7kst+j/CTCv9/HPo8UYQ9lRAuLhKGtZF0RSs9LMTVkKsr+2e9X8x/bn
	d3baSGa8zG3YkZ4CaPQ/prGc5z4/A1PyJVeTFijTUYxbQwrDJAkoPP7qyXNhYInK
	sPvnucvVC9jDGeQ98qTKIMRCBd/Iyc5IRxgBTKUvkvTQC3pQMSBrCVUFN+2XCWzx
	Me+yxRG1H9j+FBSspFDeIN94bTZFjzFnfYedzifl1IaXTJqlPjg4OHdAeRva/dVT
	IpHCF8RW7qdpGwVxb78l+uCx3B5x6xNbaP2V+lTQG3tUZ/+8wp0V51bq4G269t9A
	S6FXA+nx74y8TkF+2kbNVs8UQWySQ==
Received: (qmail 931810 invoked from network); 2 Dec 2026 22:46:48 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 22:46:48 +0100
X-UD-Smtp-Session: l3s3148p1@Yul5lK1h8IwujnvT
Date: Wed, 2 Dec 2026 22:46:48 +0100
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
Subject: Re: [PATCH v2 02/10] dt-bindings: clock: renesas,r8a78000-cpg: Add
 remaining RT clocks
Message-ID: <axCRyL2WWDyDXBFs@shikoro>
References: <cover.1796221861.git.geert+renesas@glider.be>
 <9eafd2df7879b502d7c654e5daf36b280166cc94.1796221861.git.geert+renesas@glider.be>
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
In-Reply-To: <9eafd2df7879b502d7c654e5daf36b280166cc94.1796221861.git.geert+renesas@glider.be>

On Wed, Dec 02, 2026 at 03:55:18PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Add all remaining clocks in the RT Hierarchy, as listed in "Clock List
> (RT)" of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in
> the R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.  Include a
> comment for the already-defined clock (which is part of the DT ABI and
> thus cannot be changed), for easier comparison with the documentation.
> 
> Some of these are consumed by the CAN-FD, GPIO, and watchdog (RWDT)
> modules.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

