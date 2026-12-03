Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305180;
	b=MbOMStnSX1BE/4ur2qkyKF0C9UvB1qaUB6V3FHj7d4fvFvb+Dol7AO56bIR+gpcpr1Zz
	 L9h7qNwe3Ndau+g4FuL4hSr7UedbOnClCZGmz97TmCfLDCejnisKHTyT4iDnk/AEhZKpm
	 MUfkEBM/YS7KIkLfsPVnqdhcqSrGoQ0MpTBEKNBswEzztYIGQLTt11AjM42gKQhPKXSKk
	 fMInfftikE1ks5JAPgjdebiBCEHP9hGsLQVlFgCyF6dWGRCUsQHZGCyqESSvjv4nb/0cB
	 51z/qfjqEdk85HpPVC3EX/cOMJoyGEgDjUGXLA+MSTEMZ9bulXLioBHC220dVGlG0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305180;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=0LCmtYhy9OrhuzbJK0eXUwQjR/XvddeF70VhYS3F0oA=;
	b=WPe4sxb1IpEGyO7jnuZXmcoqi4hzkiAl4SUoroERY7wJ3kGAq0vVaLn4RwPHPhztmzcE
	 mArI2XHBfSPBlRVY/Qu1tdPVBFYWcc2j55ma/XMf0NhclElBT0WcPLG12W09Hu00tVLzw
	 d9nsJBdwxy8xTMIpJGpikXHh1MfCUa/SkDtnSK7nhERB755mctULZyPB8hZvyRG3DZlBb
	 TvGrC9iAvGGj315mOd2FIWFjPs00YEo+X7I6CXU82D03VKWkcjPMvNLldYwfrwmxAfPzX
	 5trAGMsiuysC5PRseWIN3Z8fygWvnTUDwxYeTrC4OF59jhvsqvNnxWJ2YLOrvfkyhlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmzOc5cZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC770606A680;
	Thu,  3 Dec 2026 13:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmzOc5cZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFD21F000C1;
	Thu,  3 Dec 2026 13:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305179;
	bh=0LCmtYhy9OrhuzbJK0eXUwQjR/XvddeF70VhYS3F0oA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OmzOc5cZZhIGJBRG9FnPDN4bbkp4KJ6fcXmXRFPg9iTfUZu4DHgZ86DW3dbeX0ZLF
	 BfYk4xf22xhaZVDiDvwtfwSAkIU02RUqU1kakZJbiawZKIKt/tHXwaUFwzimHTz1Y1
	 F+sV3/Y/5dG/krv7tbTQEZ+huK5k0lZZSyTDneh4T3wH6dL1ORKddyBWD5RGGvl8//
	 dX6dCVDo7aCmm6SizGZ3Mv9WmXWuVps5GaOBAVwRmRWaR634IefumxdbmE3cN7Zmvc
	 9+3zUvZ+pDr5LTWOXcVfCwFGsEcZnC5ksemZWGMFM7VIexsSR3BafmhKRY81dKpD/K
	 0vykf4yK6h3sA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Pengpeng Hou <hppiscas@163.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261203034156.61689-1-hppiscas@163.com>
References: <20261203034156.61689-1-hppiscas@163.com>
Subject: Re: [PATCH v2] clk: sunxi-ng: a523: export the main CCU OF module
 alias
Message-Id: <179630517746.293011.12137486390591910852.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:37 +0800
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
X-Mailer: b4 0.14.2

On Thu, 03 Dec 2026 11:41:56 +0800, Pengpeng Hou wrote:
> The main A523 CCU driver can be built as a module. Its OF match table
> works once the module is loaded but is not exported for module
> autoloading. Export it to provide the matching OF alias.
> 
> 

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: a523: export the main CCU OF module alias
      https://git.kernel.org/sunxi/linux/c/b5bf2acdefc5

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

