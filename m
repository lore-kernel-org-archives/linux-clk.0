Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124314;
	b=L0l+ToRyotFc/sn2NPwgS+R4L/nWDbr4IB8Hwu65NZ+zSrUbd/9giTTKcgm4pmfWpYI2
	 dkLkKQ6GaqgsGNDigde5dKcJtX3jwpWTv5Fdb0yfrJ0Rhb6pZkMTJJ/HgIudVFdmG2WTf
	 KibC7+bNHSMB2/5RRYa+gLOdIADZsb9baXXWfNFFHXwKMn7WGiWdN7vxqIGZYXTED5V2a
	 1SECgMi2IGXKQw2MdZ+763bJaqWT5TUKDy8C4MSwaYsIcJ32zSmIvYUbEastA/p0iia2r
	 oTs8I5i3qOwyiLRjJ+YviO2V/KD9S5S4JiEuLBJwaaMi9LX3xtCKbJuEXwKs4D27dxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124314;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=k+d3FJHY0BEHvKJgje1wJRF9x0Psk4nlGreN2CyzFQk=;
	b=vfna4u5PwhHoeIIqZ714oGcoOxnkCBoQ3cq8jpZDJHGmRiJ+cubqHvyivMoMc7LumW0w
	 gejmOtSNCm5uW5XfelFDh3Qf+O28v+Mea2nEdDmOIWxkn0Sibp1zEtMm1nnIMh1Luimvv
	 GrG3P6ri1YoMicXJisnsILiDnFyOrzUdzLyqKptZJF2ZNHHHrva1IOa3GpzAocdTWLsP2
	 jROIzxJdzi2bggdzDE10i4vyQ18tj7N6Ex3Vr7Yzy6Gwv8/RFWHoqeChxczTL7LwtRgne
	 2qNm2lGkjYx4m4iRGTmqv5FhUXtRrFmN+EHdJM7efbmtNGilfFC3rwx2+O9bzIBF8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=d3JJKeXr;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D824B606A31F;
	Thu, 24 Dec 2026 14:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D824B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=d3JJKeXr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=k+d3FJHY0BEHvKJgje1wJRF9x0Psk4nlGreN2CyzFQk=; b=d3JJKeXrkcbq60b0Uk+gOAupJP
	OQ57IZJ5Mfsgine+hOnQwERnL3m5/2BR2zu+tAcns9o/lPLgcAIILZmimlR/YpbbmhoDAivohRDhs
	fIYrQ3J4ACgefh/SArbwfDDbR3iT0mfHWDhWAYKS3Cuh4PJT5fdFMC8fRSiTt5BC3kCs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgkGw-006vHA-Cs; Thu, 24 Dec 2026 15:58:26 +0100
Date: Thu, 24 Dec 2026 15:58:26 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Biju Das <biju.das.au@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, netdev@vger.kernel.org,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v2 4/4] arm64: dts: renesas: rzt2n-evk: Enable GMAC1
 Ethernet
Message-ID: <c38dd4ff-8e2c-40cc-a0b2-98ff59f5f417@lunn.ch>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
 <20261223-eth_t2n-v2-4-be26813350cd@bp.renesas.com>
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
In-Reply-To: <20261223-eth_t2n-v2-4-be26813350cd@bp.renesas.com>

On Wed, Dec 23, 2026 at 01:04:25PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
> 
> Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
> RGMII (phy-mode "rgmii-id"), using the bootloader pin control settings.
> 
> The bootloader is expected to:
>  - configure the MIIC converter in mode 0x0, and
>  - set up the pin control settings for the GMAC1 port.
> 
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
