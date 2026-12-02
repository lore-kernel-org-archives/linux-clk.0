Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247997;
	b=gdXLUgN+Mai6pJ5bCabvIPzUta223IVft11oVt9F6QmKRCGMP1lecvgeJXXunJi0K7KI
	 cTdVIEgx9ehpEAdC8mmvnENulo+VJqMWH2be8df5mM7Ht9vGoiyznTTVDSJTmLsL3nzhG
	 VLUUC27EbFqFsHEWADxIrUgV+EletdYpum7eBDaXrSDRu6/8tF9Lvse9FUtZyg46JPja0
	 +T+46qYuCxBHWcUcuXEnhwlQ/jFrhS2lj8DCJupq2FWAQeIgUglnGCt3hryfsdOi7W17t
	 H5i8O8SD/DAztnkJEgx51JTGOmKpFbakEE30fEKor3r/m0edfifTRbpE32RT7pXsZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247997;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=RpEZ1LcmPRB7fNsto7IXNIHvVWwoC9ZshG1sTQoEHSs=;
	b=TbpIRgsXR7KRpJhlgDZHz7WPJtpIWbYRqBv/68TTRNSITsq3d0TISpRBd8U1oJwemZEu
	 8hbRL5dSyilctfSJf2B7WKZIE8LBVKOVEg9wzgYqOK7TFkLUlmthOZFx0fCtPP0TVUM+4
	 k1l827nBqxYbO27hPChMMCeRcBIUYI8+G4a4GP0eR7taZfkzeYtslrbeLp6w3e7942HdI
	 JDOXdi0A8vpJR7xuMcIXzs9FSJK462Qg1tGvI4YK6akpqBEcdzJqRSzcLX9EjGd4zxUql
	 5pCE61lSGXWzKsIX5s4HKomGl4I4AVtWpXTa+nsd8yCTpZqIMgOyyEGlFZJ59TnmJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=blZg59WE;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB12606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 21:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=blZg59WE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=RpEZ1LcmPRB7fNsto7IXNIHvVWwoC9ZshG1sTQoEH
	Ss=; b=blZg59WEk7h6M5XyouCjY2P4TVCRt44c7GyPEEMrhlW4NmubEiZKcGz5p
	jngbA256R+TYbbNEhUFcMY3O0+cLTkVAVz6USlAW+0vGEaDzueWmvqTG8EB+kK5e
	W21CUnN2m7xXe53z1YjL6CnCPKdgiAEjOzyUHTrbkysLZEiqnZqbJsxRvjbO8VmI
	2xGhllJ/Be3f/04QWaod+3k2SnHDRUULPTBWHRnzsgqyu/mqy/hGmhw45DBBMAwS
	N7xmTZZNKaEcj2xv8ng5+T56rDaO1H5KoqGJujMZijJVI3ZMAOG6LEYRZzAG5NDj
	9S8GtvW+oKsFkDXdZbE/KBtRphPCQ==
Received: (qmail 931694 invoked from network); 2 Dec 2026 22:46:31 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 22:46:31 +0100
X-UD-Smtp-Session: l3s3148p1@nNlzk61h4N0ujnvT
Date: Wed, 2 Dec 2026 22:46:30 +0100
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
Subject: Re: [PATCH v2 01/10] dt-bindings: clock: renesas,r8a78000-cpg: Add
 remaining PERW clocks
Message-ID: <axCRtqqP039bxLS2@shikoro>
References: <cover.1796221861.git.geert+renesas@glider.be>
 <5d312e7e9801ca97da58b2d09991808cef0533e0.1796221861.git.geert+renesas@glider.be>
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
In-Reply-To: <5d312e7e9801ca97da58b2d09991808cef0533e0.1796221861.git.geert+renesas@glider.be>

On Wed, Dec 02, 2026 at 03:55:17PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Add all remaining clocks in the PERW Hierarchy, as listed in "Clock List
> (PERW)" of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in
> the R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.  Include
> comments for already-defined clocks (which are part of the DT ABI and
> thus cannot be changed), for easier comparison with the documentation.
> 
> Some of these are consumed by the DMAC, GPIO, I3C and PWM modules.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Didn't check all the numbers, but this resembles what Geert and I
discussed when he sent v1 internally, so:

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

