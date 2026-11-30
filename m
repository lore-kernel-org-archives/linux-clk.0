Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040046;
	b=dITubaTaG1ah79i9Crv2Dcc7psTfT6aoPb/IVMSrOmCrhC1YsAIkcnfKHY8lYKHS4TMW
	 CRL3K65IYLFOhYpnOG4xXiqpXsydXSUHrZNHhMwEbSgjmf77LyYMznmpivbb+5Ilby29H
	 1lGtttINzr0dZy1jkwBlDkk85akjCHUvNcQGQ9bHXdL6I2KbAsFctBtb80cFzpOkUN3mI
	 W4hT3Ssn1pShZAnseu/Ps2q7E6btLHHb4FUyvDCHUMcRZJD/SFtieg74QImlDLTwl4zGH
	 23t3Ra+gxbDsNJ4YBCEXLYIhKGdqlHTKVGY3bMCjZSL/C3nIvFvH22LgX6Nwqe1HWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040046;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dpEL23IkveGlOYHlv0T8I9/5nWNT9NsBHtDgA7JRTyo=;
	b=SyfLxQcLG0kBvWcEmr46688C/0NiWIsQRfLVx7R8xszLDSmgfECj+WdeeoIpxzovc5vY
	 FL0eQWSX1aOj4AuB3EUq/CIQJn1FgrSzW+UAmxnTHrYomvdrp6PJpPobomigJwqFZqBiR
	 izP7EyM0/PTBvt+PtmeWd53PSIYMEdxGjOtRLLZzH2l+O90EfypQ25M2CDucwLrIRpHJq
	 3ZQM8367TBJd1085OzMTKs0Uq/6sGCZ/3rrka8UM4J/36wi6OC/TaZwktN5QOO9iCrlyg
	 a2Ahe5V2a6+/LWmd0ExpkA/ZedFPXaeL/Xr/18x9s3Tho2GZ2arOG+1gJe9sTsH/Ylw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oRCvUhrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0306606A31C;
	Mon, 30 Nov 2026 12:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oRCvUhrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF811F00896;
	Mon, 30 Nov 2026 12:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796040046;
	bh=dpEL23IkveGlOYHlv0T8I9/5nWNT9NsBHtDgA7JRTyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oRCvUhrYGcO02D1ok9T797/Yf7wcjbvvh3fEf0TU6qv1qhKtfChvqAuNnXICO7PHp
	 KZV/0cEM9eR9Rvz9Qwym9x8DTzWnA8XJy2AQ6FwnsGvdRp9HApn+DKuOkcFaollpR6
	 rtb3zTQMTL9iAX+Pwu1vwKsdxKyWNCnTVJqjdvDY=
Date: Mon, 30 Nov 2026 13:00:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/14] arm64: dts: allwinner: Add Allwinner A733 USB
 3.0 support
Message-ID: <2026113058-tucking-snipping-b716@gregkh>
References: <20261130053428.253765-1-alastair@d-silva.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>

On Mon, Nov 30, 2026 at 04:33:55PM +1100, Alastair D'Silva wrote:
> This series adds USB 3.0 support for the Allwinner A733 SoC and
> enables it on the Xunlong OrangePi 4 Pro and Radxa Cubie A7A, A7S, and
> A7Z boards.
> 
> It adds the USB 2.0 UTMI PHY driver, USB 3.0 mode with Type-C
> orientation switching for ComboPHY0, USB2 CCU gates, DWC3 glue
> support, an xHCI W1C port change quirk, and DT nodes.
> 
> Verified on the Xunlong OrangePi 4 Pro with a SuperSpeed (5000M) USB
> 3.0 flash drive. The Radxa Cubie A7A, A7S, and A7Z board changes and
> USB-C orientation switching are untested on hardware.

You are mixing driver changes for different subsystems and dts stuff all
in the same patch series, making it impossible for any one subsystem to
take these.  Aren't they supposed to be broken up so that they can get
merged properly?

thanks,

greg k-h
