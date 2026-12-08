Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749110;
	b=Q3DogoP3PjPq657hWZNFHlZ+Ni3BQDQhqe0imZqt6euUYleND9e6+0bjLWO2PEKAswiL
	 ytBiCKLKtovuHg4Cymo1HRMLzk3nBt2WqMwAfAZZFcCHeOKlroDlwe/2Y+kbg4Z2Kp9s9
	 w4VzB+frSY7S6eLTMHNLlEYtbKlxTVzwCMnhc5rtYilG6CTCsT5GtQ7Bb2BwxIy242eqb
	 4NGJSI/4IS4ufE5SrufC4H+EtxxXM++R2VnVX9s0otvgCI/lBrE3tWSY/vsSs0Guqr4UA
	 3vfKSw2drTqRcQDkWTlt8R4fqlFMXGBcN3CrYTm6/cU+ZpJjry6lCIcVcPGSloFPrLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YGXDlFbOQVN4bX4Q0B/0dK8kv2yW4M3c4EbrfTX0yJc=;
	b=zILBrT7tr8Qz5JX2O8XLgUx+LSSfrBh19XJ0VoLirupKjrZRSyXTo0aQBcL6igFB+vyN
	 Co7gJ51DbmjUpGVB7UpfMo9i/se+lngwYSr2CdNX6VKca3LJ0xnzMu40I1ruKQAtsA6c1
	 su0qL/5ovsUTn4aMa/eNoH2TEHvTkxTgsNvbI08CsoQRXUVbt+bzYjTVAUsbwRFS15Lq8
	 JTSiEhAawwxO+iCrlYHGK+ROCSrFmkP2dZrl6qXQhOadjImrejImt1wvIFBO9cWuAywol
	 BLE+mPHi25SJaE9MlttUgAhs8XCRXvZP2Sg8CcPhgUJ2Nc9uDqs30Uh+P6F5TW2lhfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV82qXhU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06B0606A685;
	Tue,  8 Dec 2026 16:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV82qXhU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FD81F00A04;
	Tue,  8 Dec 2026 16:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749110;
	bh=YGXDlFbOQVN4bX4Q0B/0dK8kv2yW4M3c4EbrfTX0yJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kV82qXhU2zsEgvU5sLK8nxy5e4bGts3QfKMAJCs736WPErMM792+xYYjgHNvSc0Kf
	 UK8VHTJK16scdXdcYBHDoxljzNdw6DygEs+hL9bwecOSit+l8dG+TEhdx186Q0xxiS
	 UtM2wkED7E1CZqdGvUdT8DU7gOL1gVUc7PrIpDoEvPyfz6Uld96ninfv20fMaFjQTn
	 MjYHv3nLcdpigTFABb4XxWfz/5I3shub+yv932RneFGkVAcV3Ms1fRiy7VBz5P3ouo
	 /fMDy4hjRX/Hb/cMZ+SKlqEGjym/86+9B0YU3f65rSK7sxInnxmypQm85iFJTCgTda
	 +bI66LpnqwsZg==
Date: Tue, 8 Dec 2026 10:58:28 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: zhengping.zhang@airoha.com, Brian Masney <bmasney+clk@redhat.com>,
	Linqi.zhang@airoha.com, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>, Weifeng.xu@airoha.com,
	Felix Fietkau <nbd@nbd.name>, lei.dong@airoha.com,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	upstream@airoha.com, Rajeev.kumar@airoha.com
Subject: Re: [PATCH v2 1/5] dt-bindings: arm: airoha: add AN7589 chip SCU
Message-ID: <179674910831.952011.17773865354905047441.robh@kernel.org>
References: <20261201193657.3072138-1-john@phrozen.org>
 <20261201193657.3072138-2-john@phrozen.org>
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
In-Reply-To: <20261201193657.3072138-2-john@phrozen.org>


On Tue, 01 Dec 2026 20:36:53 +0100, John Crispin wrote:
> Add the compatible for the AN7589 chip SCU. As on the EN7581 and AN7583
> it carries the clock source and divider registers used by the SCU clock
> controller.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> v2: fixed the commit message, the chip SCU has the clock source and
>     divider registers, not the PCIe ones
> 
>  .../devicetree/bindings/arm/airoha,en7581-chip-scu.yaml          | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

