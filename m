Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248038;
	b=xTDpI7NFXTTdgDFVVHHYip25pfDotrIPW85nXdB1QRLgVAngG2pa8yP8SwHigRxKp0Pv
	 rSS1cBtz4c9tq04xbw9d//Xx3ZU975UdUCatcsAcoVzb9yDnH5aIMZrHgqm1vKXLtaFHa
	 PWCclbCyQVTfKIPSnQQKI1kC+kCDAHfcaRvbHzMiAn9hEFzDngYaHNNRzxw09Odif3rq5
	 8pdUc39j6DFt8f1776OmySVNoqHYAg+dFI2i129OWC1ekJZI5+h0cmHuhBCVqirTClTLs
	 1DP2Z+ZXNOl5k4F8BxqD26O8Jl0p+RfaHXGdUUJdbyoHqHHTi22FziVJDSgherrFevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248038;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=hMTEX9GLTROvDfzb3Q/+fA7rAvm8bCS5g4l4FB5qYSI=;
	b=bqACxVpBD3n8HAqjzkzANOl7t+faysHrrihYiACa2GdqI3qNgHYiaIX8/UTlZ9M1SaaD
	 iuKyyjrc1AHk9dnH8KJyFEHF56KeWrFaRaS6L72lTcRruSi2bkibeywpxtRAAouAxblE+
	 erBeoWesL8INwZJYbc1MecoQ2C4nj4od681mP1cMxbnUxz7139PrOBR/9IctmYg7msGQa
	 rvk4xG/iEDf+5TUrjTXtWxOA8VmN56P9y73z8QNgQSswUPz+FO0ESZfLZZgHDqbmR6Oxz
	 1UzVsPd3RmgGpjEBazrmMjX1zO/IvDkUegr43HAlTN7o9FZqxe5vxhIuR9DF9IUrQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=knkz2SWY;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F725606A33D
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 21:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F725606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=knkz2SWY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=hMTEX9GLTROvDfzb3Q/+fA7rAvm8bCS5g4l4FB5qY
	SI=; b=knkz2SWYpXMKr5af9m+d6bBz1QiE+kfT0Dv/t8AjTVHG2X42QS6X4QuJR
	2LFNHZPVyFozXjWoOI68uoCQHP1gIJ3N1POwoPIlhnk7NH7hYPWoww3KXfTwohnF
	jIiNAkFvxJX1XKU59RATkIlSMbvmDSJTcu4qtgNFCnKemP/+wdpSgwxcGRj3vJGI
	0ENw6rr875QeVOiY/8D1zrYZCnavZ0EK8QsMJ88oh/2r8nNabSqM9vV6cCFU8Tpc
	Ro+wOQqHH8/cjsyCnUM0OmlkCE+UnwUYAKN8XrjIEZCSfdTcSlHB6HN2F5/mGRzE
	JAJEIUVbcPczQAK4mHbWjT9YA/69A==
Received: (qmail 932030 invoked from network); 2 Dec 2026 22:47:14 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 22:47:14 +0100
X-UD-Smtp-Session: l3s3148p1@yhYAlq1hYOsujnvT
Date: Wed, 2 Dec 2026 22:47:13 +0100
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
Subject: Re: [PATCH v2 04/10] dt-bindings: clock: renesas,r8a78000-cpg: Add
 all HSCN clocks
Message-ID: <axCR4aWUet0cvPZx@shikoro>
References: <cover.1796221861.git.geert+renesas@glider.be>
 <81fc0d44c5d1549ea80e66a28f39e95ce9549221.1796221861.git.geert+renesas@glider.be>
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
In-Reply-To: <81fc0d44c5d1549ea80e66a28f39e95ce9549221.1796221861.git.geert+renesas@glider.be>

On Wed, Dec 02, 2026 at 03:55:20PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Add all clocks in the HSCN Hierarchy, as listed in "Clock List (HSCN)"
> of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in the
> R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.
> 
> Some of these are consumed by the GPIO modules.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

