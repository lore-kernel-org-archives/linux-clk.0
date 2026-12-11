Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009201;
	b=z7B87iV1/dBB2TldzUndLWu3o/pa1eNTEwXFHfLHaIzPBaSi8LOINkYu3f47WZnNkhrj
	 jNhk5Ru0cJ7zEv+V+9vTINEOVWq05G/qidMwa3zRnssFSSkb7cTDEbUAziPjkWKUNrV/L
	 nFhIEXhwYiMYzBB70FXD1lr+4P3mQe9vEhf4nLht9s1zsd9d7TUYQ0nXHxYrnszpaH7t+
	 itUZWHh/hs0QX7zO7EYkvobsd2O/dZsC8o4cKZTy1GASExbXGuls4M+cdL/SZige5Lo99
	 sZi8Ub6GaRU3Bo1gjQ9wcWMDSwGwqhSOvrb9aCkXXKk5IScK6vA/E+LlN7jYR3OW0Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009201;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=f0qXyTknp7zllKlRxkB3jAbsc3m1xn2Z4NOaDHqB/JU=;
	b=QIcYM2V20VCjsT2f6mMCa5ZyJzX6li+lcCBiLEQ2nODiHdrfKmKNEkbzq8qcqHi51Epd
	 F7HielgYU8bG3JgaawslyxuMYCnjozR/0JEKYw2X423usl2R6cCXjSxxcaehcWpKLcp5c
	 UjUH8a5FXvS2igMtq7oJoavUFX7R2zg3RMdZr9URb5xpinYeQzoryzWG4f5sSmOjp3pWt
	 WaSBuK3ToRAjU/Y4oIFvPmZdNGcnKKwTRsOTSUMY0zUD/m33dT2JFxCwfTUeTMwgFczh3
	 PEHWUxsg3xzVSC8aLclF/kMFxcgHI8bo7gcJqexazBW8hrUjSkJTgH3lPsqjFMSVIig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjW2UFtZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C30606A32E
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 17:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjW2UFtZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860351F01568;
	Fri, 11 Dec 2026 17:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009201;
	bh=f0qXyTknp7zllKlRxkB3jAbsc3m1xn2Z4NOaDHqB/JU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DjW2UFtZKI0oWA9tEJNgADZQrPLXfygLPOJscFMVWdOWFkubWclsn95meo+7p6Il7
	 PLuAYXgKNtqxDIlqVpVwU1Qz4BOKvj02wFiSYXonnHFMwpuW8XYwjWlQJbAwWPUaEd
	 PO35HDlOSPZ4rfm1HDdsZrRR253qBIpXrh+3JBLvGDvAF6QY9kZtm51WAchj+6GlaM
	 LbNS2a3baEXaxhjB1DZb2AVLj0YEt7flmnE1Y0XC2tQQG5eRy3LhUl1lAREu3z3AGD
	 Kr1n2u+FAKs85nMEW9QBqQMkDleioOgIxQnAqX7A8y7V0tu9GldQfPABwdLulsraKc
	 zTGSWelnUAkBQ==
From: Brian Masney <masneyb@kernel.org>
To: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 florian.fainelli@broadcom.com, rjui@broadcom.com, sbranden@broadcom.com, 
 mturquette@baylibre.com, eric@anholt.net, swarren@wwwdotorg.org, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: bcm-kernel-feedback-list@broadcom.com, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2 0/2] clk: bcm2835: Prevent manual unbind of the
 clock drivers
Message-Id: <179700919288.65042.2202778065163044783.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:13:12 -0500
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=872; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=TGLpLHnurJx+u0uwW+nXtteok8S7eRz0aa22kVglNhY=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJl9LXe3tm9ep6z9a7L/pVyxtMvPGiLmrz7UaN6C+dO+
 Ucr9NWedpSyMIhxMciKKbIsyTUqiEhdZXvvjiYLzBxWJpAhDFycAjCRJdsYGd666uyIiWA1NWfQ
 u8PJZvCtTiZrzbxrT8otZywVn1wQ5cDw37+yJtew7+VsDfYgNsVbC37oHFns/WDOkvsK3Nllv9Z
 w8wIA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Thu, 10 Dec 2026 21:08:59 +0800, Guangshuo Li wrote:
> clk: bcm2835: Prevent manual unbind of the clock drivers
> 
> Both built-in BCM2835 clock drivers leave clocks registered on unbind.
> Disable manual unbind for both so the clocks retain their register
> mappings and provider data.
> 
> Changes in v2:
>   - Suppress manual unbind in both drivers as suggested by Brian.
>     Managing the OF providers alone would still leave gates registered.
>   - Link to v1: https://lore.kernel.org/linux-clk/20261128-f81b700d6c-u05-0@mail.sdu.edu.cn/
> 
> [...]

Applied, thanks!

[1/2] clk: bcm2835: aux: Disable manual unbind
      https://git.kernel.org/clk/linux/c/c7775de9f51a
[2/2] clk: bcm2835: Disable manual unbind of the CPRMAN driver
      https://git.kernel.org/clk/linux/c/25547fcb3b2d

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

