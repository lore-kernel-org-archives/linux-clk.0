Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731637;
	b=QKMyOTE2Z1ut95aoKUgTbc7sfRUdDh0C6VNSxJLE4Kmq8XWT7EpnDOi69ST9puDx6PYp
	 Pci2M8szwT0bxMz3TJpN0LrgZRQpDiDxQlXevLOS/2KnMumVzSlocDZZjb7BHSPSqQ9xJ
	 B5hs9MhR9pJUk9yT0Mrtgj26Q2hZ3A9cM63dhTQ44GNJ/dO7cxwh+WzaB9LqsYR2ck8m/
	 I5sSULPeraS16K7g810WXvkoLBCFNh4UZExj8mrkbIA7YgjoMMZowwLDHBJCY37JeDXpw
	 HpoKfA607090ztz5paTimvOoU1CdMQnC09G8HZvluZM0Ldf1e/5hNYmVoo894GQQNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731637;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SSnMTSu8h7h562fEXb6e0WPUgdA8zK1o0tJfoj/WZvE=;
	b=1Ck2FW5yvVEa/IY5BucSHz1g+yHEalOTc+lnimtEoIIvtSqWm0Za60PRSLH6jJvC2qws
	 rNzeC0c3xpk+zLbJpV9w/hudXSP6lkuWmWc5OpIy9306ALa/PAstCu0Y+944rNfEQ+6fs
	 LoglFVmQl7J3HiMEmQCTbh5ax9d3s9VxTET/5pjIXXNr+P5fu/IE2K890vpCuQUcBj/90
	 cNY0AYiPQiI85CRdEl/IPowgebpj+XoRlX4gJxYR4SHI1Mt/elUGdBvs5oV1+9Suiq0X6
	 9/qPixG1pc6yctHDwb1vZBxR4XoPvFZVfqbSgtJr/Js4FAXPxoaIISzkd8UuuQOWP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dXIceK4s;
	arc=none smtp.remote-ip=95.215.58.72
Received: from out-72.mta1.migadu.com (unknown [95.215.58.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AAE606A686
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AAE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dXIceK4s
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SSnMTSu8h7h562fEXb6e0WPUgdA8zK1o0tJfoj/WZvE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798731634; v=1; x=1799336434;
 b=dXIceK4svb7jVVs3YACuQuPjAEipAez4PrbUgkTmLCJm42jRh3q3hZ0W5yrgRmctA6sVMEsn
 sqIdjvmoJqnuJ9NYDbzE2Rsdvybltrsf6zIrBivMQHiQ9PT0AhQUe4YQ1cSsmSh2Ql1ZX296Cuw
 MK1YTHQSs7rR8xM5Y/pdFP7E=
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2fcb23567697cd43;
	Thu, 31 Dec 2026 15:40:27 +0000
X-Mizu-Trace-ID: 2fcb23567697cd43
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Rob Herring <robh@kernel.org>
Cc: Trijal Saha <trijalsaha2012@gmail.com>,
	brgl@kernel.org,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: power: Describe the Exynos modem PMU
Date: Thu, 31 Dec 2026 16:40:22 +0100
Message-ID: <20261231154022.116295-1-luka.gejak@linux.dev>
In-Reply-To: <20261231142349.GA387944-robh@kernel.org>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com> <20261231021553.365721-3-trijalsaha2012@gmail.com> <20261231142349.GA387944-robh@kernel.org>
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
Content-Transfer-Encoding: 8bit

Hi Rob,

Thanks for taking a look. One question below.

On December 31, 2026 8:23:49 AM GMT-06:00, Rob Herring
<robh@kernel.org> wrote:

[ ... ]

> This is not how we handle PCI devices needing extra power/reset
> controls. See existing QCom (and probably others now) examples. There's
> a whole subsystem for this.

The modem binding [1] is part of a separate WWAN series that we
haven't posted yet. It might help explain how the two resets are
used. The modem driver can power cycle the modem, but when we need
a crash dump we use the warm reset so the bootloader can still read
the contents of memory.

Before the driver can probe, though, we need to bring the modem out
of reset so we can train the PCIe link. For that we followed the M.2
example and connected the PMU to the root port in the graph. That way
the generic PCI power control driver can request the "pcie" target
that patch 3 provides.

Looking at the Qualcomm WCN example, did you mean that we should
drop the graph and have PCI power control match the modem's PCI
node directly?

[1] https://github.com/Trijal08/kernel-mainline/commit/304d2a1fbd41

Best regards,
Luka Gejak
