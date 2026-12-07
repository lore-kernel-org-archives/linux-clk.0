Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662650;
	b=OB2YZayEYdjDFm+4197fUNw1uHAc3pfwNRJJgX9gjrc6kaNDaNa9j4Ck4VuHBk+xV7SF
	 0/wGr8s6lNnhaRFqgt2ktCfpb1CXHPTRvEq3yc+FqsNaKk3RCeWPgg4Ao2kc7ul2gYxoG
	 /emCGeigLC81hhNFuauZrtWK34bxRyvDOhtddJowkIOqacp36KSLUZVWQaXBJrgEdyG4u
	 vDUOaTJX/WzAS5my6yuB+NGQY6RwkZXz8wLFTmIxwOLWMKvzhIsQNMKG0DBsAH+SoVA/T
	 Cl2H7kAkKhkjOSIuvWHaXhS6we+2LSefF5NlKHKDNMLCp2RD+U/2mJV9KFV/sJ5H4Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662650;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zsxhFyi2F904hEFmNCOtie3xYrOLSwpTbpbU3mQFuHw=;
	b=BDE5pibgwnZDEbzPSH2oAD1kqTjfia66iNwWIXHb9wTrN85YmDrvjOtEDNXR5KZO29Yj
	 GaMj0DsNvCWIrvES1Rhn5hFSWivO37e0Qu2+wsp7cnGkWyx08xKONg1+rwCsaFm50q51o
	 yrYYGoROLKlA1tKrm44SKRujAJiEj0CHxWEw3wiDifmVFM2CLVotW4lMMdQhngfa61KDo
	 b3jHGUvzzjKvJsJc1gESjNQWFxMtvXygCVsaai4gfZOGO2UmToLrNGaeK10JbjCVjjhDY
	 sArp+hFe97k7MQTTeliL42d1j6d1yPEVCYHXxWJtSSa4QKIR2JEB7YJHUHr4WLSzPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWuGrXgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF93606A31D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWuGrXgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 917801F00936;
	Mon,  7 Dec 2026 16:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662650;
	bh=zsxhFyi2F904hEFmNCOtie3xYrOLSwpTbpbU3mQFuHw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dWuGrXglYmaQYZtXhjcgt/QtpnjPTv48WPodqS4GufyfTYHqORaJeyozDqqRf4S8l
	 v5ePoPNb8871jvuQyWZwn9kuaR8bTzHjGB3A+Vj2w9c2FBcawwX/7J5PCv2ZRIhPZO
	 k7Lxn2NhqW9W5BfSh4wa5Nmi/U6T1dw5pXld0eE2uwZxGbhM1eulxYCuZ9mKMX1ewE
	 70dHlPQAEaqpdRd12kt7mH3jVhMZ61JXn0SL7ykMgbvmnumYRd86UHUlGFbhP59/Zg
	 ggFIFY/ZHqza1YqSfZNYkHHDX2tE2iLo7PU+kg4QS0L57LRroIWlo0Thq9LhatKLUK
	 XDo654bsI9nxg==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Kees Cook <kees+treewide@kernel.org>, Rahul Tanwar <rtanwar@maxlinear.com>, 
 Yi xin Zhu <yzhu@maxlinear.com>, linux-clk@vger.kernel.org, 
 Daniel Golle <daniel@makrotopia.org>
Cc: Brian Masney <masneyb@kernel.org>
In-Reply-To: <5f5e0a86b98ba0100f44e61fc9c950e1578ff6f8.1796650756.git.daniel@makrotopia.org>
References: <5f5e0a86b98ba0100f44e61fc9c950e1578ff6f8.1796650756.git.daniel@makrotopia.org>
Subject: Re: [PATCH v2] clk: mxl: Look up the CGU regmap by device node
Message-Id: <179666263623.22468.13906080961683034587.b4-ty@b4>
Date: Mon, 07 Dec 2026 11:57:16 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=297; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=sS1h4VsdZsUWXKXpFxbT7l/sgwETliD95jpbwlHONWQ=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFnhbF9b37pjl3X07QNvMZLDw6is4i/7ZbauVxT+r8m
 cijZqTRUcrCIMbFICumyLIk16ggInWV7b07miwwc1iZQIYwcHEKwEResTP891hm97Wq48rOqIwz
 YZ5xBe/cbe4VXdlotM9MLf2a79xUNkaGjWeWVdy15vv67m3spbSNliwNXL23pR6r1r2d4/WszKa
 UAwA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Mon, 07 Dec 2026 14:41:41 +0000, Daniel Golle wrote:
> clk: mxl: Look up the CGU regmap by device node

Applied, thanks!

[1/1] clk: mxl: Look up the CGU regmap by device node
      https://git.kernel.org/clk/linux/c/978632bef988

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

