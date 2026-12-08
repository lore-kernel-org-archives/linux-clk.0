Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749093;
	b=LAh6FGR3STcm1Kz49Ix9owXZb4YgLXBoQS9S3MGFgVQA+vcwcSTM86JEHPI7TXT0WYJo
	 OFjODBM3SOY882zhqYXGriEnW0jKLQu3bkc7Yf/kHJAFbSxje6Un+7w9mHcvaZPRU0bd4
	 ofYn23ZGgwMdPSPgdDBuFAlUxQpylcHZCyhZZaeqUkpLMWoF2nHHjNjpTeJN9lW6zAVGd
	 xx1nr0yiYi23HZgu6pcl0Eh1v9+YbReyw2OT/Na3KA9CdVSF32B/LqbsUwmz5+WhMjIoR
	 0qrbQGM/o2hiefRM+5niUfe4I55y/JtrQI0pcWu3YPA7Sak4sHQyVtJJbeMOUUJf/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aJEuNh+T416LPnmFj9YujOzOESi5mWiJq5+zaVyq974=;
	b=DBS1gXbF8eaueP/W69YlD72XkL0O100WQe10uHUCcm4jB3t9shiuCxutmiNP5FtaVGVa
	 tqTufGvLWalIM4ODKEtEPzNG7U+zL7wGblv+xRklCFrm/0O+rNVzj0YYE279F2CSRk0fK
	 V6+th2/wgj+2Zzz1fGa2+s04IRsnfUx1rhgv2RvhDzzGenBdzDHY6+yt7YEC6F21e2DNW
	 HuCVPDBtHcCJmrXyc6KJS8FnT09pWHItjZxslEYEQAFL2ZojFCFQajczUFEbpxUQq9LmL
	 Mu35CeeH/2yXDQ3Y7EclTxdRapHHjnra4cX+FSqMrJu/L10IKNI1RVivwAE81iuzUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8CYsklY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DA8606A32D;
	Tue,  8 Dec 2026 16:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8CYsklY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9405A1F0092B;
	Tue,  8 Dec 2026 16:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749092;
	bh=aJEuNh+T416LPnmFj9YujOzOESi5mWiJq5+zaVyq974=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d8CYsklYr9IfHaKtzo7yaJrJ2CCoWHkr3mr7890j/k4EoEm4XcrEUo4mU5KXGvgNL
	 xHAJR+uzWh86p4CESqLxmfgmFpTU4wqRvGBv3hfsIGOhJkP5BsIUc++96tns+caz5C
	 kZp6mt9pwyPqxankvtNr3rfQQqa+CT23yXcn4awF8pZKYbBCZMt74v1NvgGTxRwXHG
	 Ck7c5Z7PqGhq0UHqo/QNvmHjWhFrCttDcgR9n2k0QP723yYR9Ki5Kgqf5LYrY20PYA
	 VCAcyqs6dIL2z5A0JfsworULJr0eSDqPcwZU4cvYb9qS2dirEXOebo8BtXrYWhr3NI
	 BcU/gblPMVMvg==
Date: Tue, 8 Dec 2026 10:58:10 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, upstream@airoha.com,
	devicetree@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Rajeev.kumar@airoha.com, Brian Masney <bmasney+clk@redhat.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-clk@vger.kernel.org, Felix Fietkau <nbd@nbd.name>,
	zhengping.zhang@airoha.com, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, Weifeng.xu@airoha.com
Subject: Re: [PATCH v2 4/5] dt-bindings: clock: airoha: allow MDIO
 controllers under the SCU
Message-ID: <179674909052.951451.11771326690043651422.robh@kernel.org>
References: <20261201193657.3072138-1-john@phrozen.org>
 <20261201193657.3072138-5-john@phrozen.org>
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
In-Reply-To: <20261201193657.3072138-5-john@phrozen.org>


On Tue, 01 Dec 2026 20:36:56 +0100, John Crispin wrote:
> The AN7583 and AN7589 MDIO controllers live in the SCU register space
> and take their registers as offsets into the SCU node. Allow them as
> children of the clock controller.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> v2: rebased, no other change
> 
>  .../devicetree/bindings/clock/airoha,en7523-scu.yaml | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

