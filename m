Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492688;
	b=LUtAjB813Y2DwjaFLZQ4I+hfCdRYKu0cHqissyBdPLkFePgTNWeUvP9BHGpyRiW79YiF
	 Rowv+rE6tPoHqbg7ox2QQnJrISxdWIi1lJbdm+stp2vcp3Kd9mnzdLKBZQDSVTWagYEOd
	 cY/dUom0qHDw7r3xTtSeImeFLst6XkzQ9peucZzR9Ufh/XLxrf5MTHxErnqYfM1BWf0FW
	 v7V19KdIZT21LZsY4WGep6rBkCc4zqPYpm0T0CeWfZs2CH4Tcu8z/dOOq6HRpiXAdNw9l
	 qnXY8YHze/MUMHsSYdcD5hJcU7P2uUqjzvS4FdSfQVo9T77/WPYV3tpBSRGtRkMOphA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
	b=uy2SF3C5RDTQ2ZKPBdU7Q71J9BB27en6xfkLDU5UjqqEYv6b2JlHSfofhWInafTBE137
	 FhheJdTXB0Y51dcrr3rXeVft8xlkqIHq3PN+fhyJ4KyqXe8/iuIMi2zP2iWviE4lNQgLX
	 obED5NpUoRH/sQ1f8GIFIm0Hr/ASe/ZHqKXQWO7W8//GWdGkIlGpSIji38n+PpmJ9XGHV
	 oTGwYOL6QMutufCVdoJNBYW3vksH0vVcnLVlXQzIs9x+P1Xba1VPKLxrFaGvr8MDPwOVg
	 yZp8FT12RemsV1XEkQ2C3FHeKNJ2hQn+IRs/L/9v+/KDBc9mPlpTXAosrtOnHeovyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966AF606A335
	for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 21:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bf3caf1d6bso766925e9.1
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 13:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492686; x=1799097486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=zWIfEIY2M1YWVXtU9KbcNgaK9sVIFvdzplNslv5NEykmUNHRKb3oU2yDkFzTar6BX+
         DDADZiOtxkLDfORurHFsVNpXxsAA/a7sFue76F7ycbcrNcZPylLHwOx9wFt74KIdEXp6
         ioOXFsEa9dMjei+b+3A/Gh4YbIjKBAKtRT0HMNNkl4GmxIykVNOfektgvlmAWKrhuhpQ
         tBXSSdE9RFXyIiXme0IFkBtgGzSPL1Yfsfu2NykdLvlx9HEI7Dnmk9I6YnbZ7c6Gx6bQ
         FSCt/SHXcSawrd5kJ23+K0KOxqyKD5uco3WM2WSVpWcSDr9ic+z92R/OQhgpgdSxNVVQ
         DV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492686; x=1799097486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=rBTpaPiuZiquIlEYIK6mm5XColwhwWea5+acaoXVlschwiiGJFNEw2EPoGCX2pemI9
         yv/gguSZUIw/FsJoVQxNsl7VWK8mxJ86EfwKFZF2FI/Nm2mtsP1N1jM17IOA+odGIJXj
         m5SkYLV5+qIX1o94ptnAFc/p9EI2aqlUqT9kELp0OMqDpX5rtU2kbwGivmYmo+5GO0pt
         aW1HyR68GwsXsZE/HBs1xMLmqZld3SO8q/RgL1jomDvEsQggwOXsEUPC5H6pzme/WQ3P
         fEZl98LSOyIBj8vWvOPw8A+MvAYtAkfCPCZS93T0BXPpOqljJWaxf2jWzKGdfHHhIIdZ
         LFJA==
X-Forwarded-Encrypted: i=1; AL+hErGWHqEzsEJFR1ke9C3fLmp9yNdHvGrwzKXCB3IbEXY0uyF8dElQS8CG5rUViGMe2rhFMruYF4Hifdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD01KUKBPc7YIToKdlJB93gU1kKq5aLGkkJuRCRw6g5Nr5ptxN
	Lyvhl4cg2FqyjeHkX43owo+DvpguFqwthp1pz+r0J7QvocylV0zJFCn0
X-Gm-Gg: AZFdTZcv1fOPeMj7krHZWgAltm/MBmOJgZAxtvE072QzscLDH+KE56ZDlw5LPGab76z
	hVlmqNWJlNbo4czfShYkyVORv6psU0LLlOnv/6ieAhesQvGqTF69MgwHYF6UpGsuri4oRULUV5g
	eKpGWD2GC+x/Ij/12ptQL580k9W8VfsUvNa8uRXFqu8IaODfkA9amZWNMDrvrvSjWN3aJsL97xM
	OrTaDoq8G2/YD1tnc4qAbpY9t6sK7VfWwhEh8Z5L/uSyAcP0pf4M/vnZ/T3CwGHnUWIX59dGyvo
	l+lhe3LR32uCVtYG4nbRER6l8asahEcIOAl9eHO85tEpRYJPv5962w+5mwR/9gPO+M9ylFVWd5/
	9IKo+KDMOp1he5H15VVpcvTxvMzErEJe7I1JkGyE0k1C4kc+1+m116Zh1bDDEPG9ia7zXywjrbq
	AEAgLlwZ/fQPsLmkyJtcc+G3jN4q5BopFGQe4s3Dn7PBliQ6b0DFug8vxN4FVhkKNYuD8F23QBh
	1qxSu6m5GbJDe5yAYblY+kIKa1l8uwrNpxniPZq+vz45Ds7o+IPPzl+rrjcIsm0GZeoIMzBNEfb
	IHd0cSqrHGQDmGkyXocM8W5pBRO29WTJR+BZ8A5eAJjMuIUZHIHXXPFkhOwzbtFsPSxp1Si3gkQ
	SERuc2HtqbBv0aCF2DA+rkKxFHUv9SyQ1VqSGE7byfFe8VJY7D02Sqw==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr336332745e9.27.1798492685986;
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm575783645e9.1.2026.12.28.13.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	sboyd@kernel.org,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	jbrunet@baylibre.com,
	p.zabel@pengutronix.de,
	junhui.liu@pigmoral.tech,
	andre.przywara@arm.com,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 28 Dec 2026 23:18:03 +0200
Message-ID: <20261228211803.467648-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220222937.3460442-5-alastair@d-silva.org>
References: <20261220222937.3460442-5-alastair@d-silva.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alastair,

I tried the series on an Orange Pi 4 Pro (8 GB, Rev B). The domains and
the clock tree work, but it's worth knowing that anything behind
MSI-Lite0 has to reference the domain, otherwise it stops working.
mbus-msi-lite0 is only turned on by the domain now, and it ends up gated
after boot.

With Jerome's DMA patch (dma0 node as posted, no power-domains) on top:

  0x020025e0 = 0x40000000
  dmatest: dma0chan0-copy0: summary 20 tests, 20 failures

Same kernel, with only bit 29 of that register set by hand first:

  dmatest: dma0chan0-copy0: summary 20 tests, 0 failures

And with this in the dma0 node instead:

  power-domains = <&msi_lite0>;

the domain comes up on its own and it's again 20 tests, 0 failures. So
the DMA node needs that line. I think the DMA binding also needs
power-domains added for it.

Ethernet is similar. With Jerome's v3 driver and a gmac0 node of my own,
opening the interface fails with "Failed to reset the dma". With
power-domains in that node it comes up and links at 1 Gbps. I don't get
any received packets on this linux-next build, also with
clk_ignore_unused, so that's something else that I haven't tracked down.

This is next-20261218 plus posted A733 patches. I haven't run it without
your series, but from the code mbus-msi-lite0 isn't critical there
either. I only tried memcpy on one DMA channel, nothing with SPI or the
crypto engine. SD card reads were fine.

For the series:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
