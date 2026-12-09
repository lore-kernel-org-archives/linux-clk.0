Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854825;
	b=BiPpgmeeCGXnrlXeb6mm23k61z99NPVGyZS8wMEJ12axEX1PX23sYmglB/aQpEWM0DNd
	 SzYVm0Nj1jjoidZdUnyfG27NT7HawgML5hHDIIX5STpFSTlAA18zH5PS4BTvV+7zmYI1b
	 P38KOFsEhrQR+yKB/dBYH9DrkXcn5/0vx68tya206fgt8+OuBoJ/gUvUr5Eods8j9CLZJ
	 OkIDva1FpdFkDojN4T7YrKylsOen5VIlngkgtq53Ozl7lLQ58zsAhSfmFsg+3ES3wuHFl
	 xOU/9C/MMXqplP+tiFDeTohOWyjHKt2JWjeb2CMwgipE7t6SJDizCoElG/bgfnuF4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854825;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r+1fqgDt4+ME5MAlYqmeXG2CMfOwwhb+EOHepF2DssY=;
	b=0Ar/AA6QCY8ABPG7rzljj5yWFNZiaRc43h+6sXOxQd9hrIHSP0QY3dyMp27DqT96J/dN
	 o+7oJVI3VTILPBH7pz5gg1jsBuoX8sleLFx/MxOXkSuoSzIXwt6bxuaIdKCnfWsOivDAu
	 t53xNf5uVq5Qno1gRULYH1uAuuGon6VFXF1DPF2eMqbuUNjdqnojzXM0PR+Ny5GplMcY6
	 mj6ggzsBZCNL4QfwvgEhu5MQ991/mZU+Hmou95pqQgHYOUAWbakMIY4zz+Yjg4g+vNjBl
	 R/3pnCD7/vd/fs+AOj5vN2Hloi+vpfAp2QX6TLy1BvOjIbzXvStHFwm3wCsbxXvc9wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaoYG6Vy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0434606A31A;
	Wed,  9 Dec 2026 22:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaoYG6Vy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BDDF1F0092B;
	Wed,  9 Dec 2026 22:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854825;
	bh=r+1fqgDt4+ME5MAlYqmeXG2CMfOwwhb+EOHepF2DssY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gaoYG6Vy7pEBQQtokgy5DZtnWrgRCK+OQz8dLoSftl6GskrQwGGsXWo3J659HUEMe
	 5UojdUa5DVBma1WGDs0/EMbnOJ2GYgTZIFR6Qb+9lS2Vw6kLD+M4ZQwru3aRglJSBv
	 hEg9bNLb+h5bxMsYZJh7E7TBiB/xNQMPM3u5cL5FeSrcqhnH79WK2ocmkmvCaKChZ8
	 hsqsFbCY8riJ60c8mHZh+MdrWoHbf6NMAfYN7j7RmsTwhjua3FJ4ct/Qwgegasg9B2
	 P6MXxHfOP2AWtbakkVFQ1VSCpNx6gioiy8z9XAgHQHVYfdkFiaP1MT5UUWOql17/8R
	 6IqcfldISGCJg==
From: Brian Masney <masneyb@kernel.org>
To: Yifeng Huang <huangyifeng@eswincomputing.com>, 
 Xuyang Dong <dongxuyang@eswincomputing.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>
Cc: Brian Masney <bmasney@redhat.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Min Lin <linmin@eswincomputing.com>, 
 Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>, 
 Pritesh Patel <pritesh.patel@einfochips.com>, 
 Han Gao <rabenda.cn@gmail.com>, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261110-eic7700-tcu-aclk-v1-1-72db82bf59c1@iscas.ac.cn>
References: <20261110-eic7700-tcu-aclk-v1-1-72db82bf59c1@iscas.ac.cn>
Subject: Re: [PATCH] clk: eswin: Keep the TCU AXI clock enabled
Message-Id: <179685475442.356087.13193380496049097393.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:19:14 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=282; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=kcp2/iTG8DQJ5A010V1h1M/hA5C9RPzXPZsLrFO5vyg=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlrygKnFF15dh0/vXsRSbdcedm1KzniLxrudqv4l/kv
 SC7xnSejlIWBjEuBlkxRZYluUYFEamrbO/d0WSBmcPKBDKEgYtTACbyvoPhn3rsLsbCCO9ju15N
 Ltt1KOi3l51K641c3UajzvzinR1bJzMyHPZhD9ox02zime8rzk9+qS9Q0nac07ZhBpNCZMPaBSv
 m8wMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Tue, 10 Nov 2026 21:32:05 +0800, Han Gao wrote:
> clk: eswin: Keep the TCU AXI clock enabled

Applied, thanks!

[1/1] clk: eswin: Keep the TCU AXI clock enabled
      https://git.kernel.org/clk/linux/c/0b5599f825e5

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

