Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796414344;
	b=rDWecfKJYQScnGSJB6WOcZ6zaRJhthQQvx3kJez1uftylgWZSXKRY1+LAalkU+KQQ39I
	 2DOJMnBQsjYHTbEk6CwlokPxcyLnVV3igVP0f7jZW5bNqCulNYFxk8XOgDdTPMma0Uyt1
	 AmelysOzoYXw5Rb1yVqA/KTDJpeZlRx9u5bGWXEecimziciuLi8tk3hPHkTycPPhjNpyd
	 UIaw/rTAZJSmWkmCuIo2yZkSwSBInaX/WCnShhViaJLEaBSI6AMPMKODsd/lAjOXmYBWr
	 EIq1d2Q4wMbsToOEHshM0cGnEXr2ZLiCyewyzVemDywRDtY5iqadoiP3wOTCLJlVGIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414344;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=1B/s23WTM+Egck/Yfpy168INakWl6HiASFaLxAeWoRk=;
	b=aHmtVPuCzuGZvO5FCQApUb2nbgOM/Kmi6kZ4GyxlkgC0jTlYEW4HErQTIVfxATnDy6kR
	 e7mU4TgvLEqAO63hutT41bUSLTvAd5dW+8U+c9HlfpFotrEWE6cpbsEwvdaDQwb4qUFdw
	 Ne1vq3Ec5pPBNMmGX0K5wialls20ZI3K5PoY7+4aiVOLSkkrwa54b4F/w876HMRy62NCJ
	 k//uOdsYJrJS4t5AeH03W9mKNL9Q/LKIPYOdBvNmumdaMQVEXFp/x6VMKr0mvA5uz6jQC
	 7wyEZ4HXoAfuqvnpBQqSgbkesVrsP98qeMEB92cBYkTpYIZU/1MI59o+39ztGdAmRjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ClSn5ARr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61B4606A322;
	Fri,  4 Dec 2026 19:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ClSn5ARr
ARC-Seal: i=1; a=rsa-sha256; t=1796414314; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=KujFyiTcZxmLwgetc8x0Gche26BnuUHQG9altcG/1SbCFAMfCV/un3fZFlJAc2jllSZkYdRlK+20ZVukQ40vP1/qcHjOwo49DgDIxFBHUkUaIpjeoZUNP9cqppHF7d6Tm7xgqqf/8XbG2nWRQYewOevj7TQ6FQqjjtfkABC/2+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796414314; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1B/s23WTM+Egck/Yfpy168INakWl6HiASFaLxAeWoRk=; 
	b=I93X1lXPVI8LJ4ragKrf6wm7fQlb6xSpYB5wM3BH7R3qKXQsKrZ+AZlUgPxHJiJ/00PBP0FQNntmUi3O7/+p/mP+USIcpJgWG8vEhLw6mW36CSERbWCbAWMmmmEJR04lu2EdDlc0D5r0TNi35h+UguNWGUZ5LhPTirg/hjcuj+g=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=ClSn5ARrH+7BwyC9rPN1omr8PrOiIa/QSbw2Uv+QifaV41JUaW1gn8uZILyPMQCZj5YzYG5pZC5aFeW7agjC9YBO/NB1sRykZ8Z4js1x/Cj5FmJDGLDCU0ULCZuOGBTZuszF9CfN1/n2mhATvNXW/m8yiRnA23iiVdD9hsqLXeQ=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=1B/s23WTM+Egck/Yfpy168INakWl6HiASFaLxAeWoRk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796414312058499.330285277331;
	Fri, 4 Dec 2026 20:58:32 +0100 (CET)
From: Igor Velkov <iav@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>
Cc: iav@iav.lv, Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Jianqun Xu <jay.xu@rock-chips.com>, linux-gpio@vger.kernel.org, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] gpio: rockchip: restore the bank registers after hibernation
Message-ID: <20261204-re-v2-gpio-rockchip-hib-gmac-boot-kernel@iav.lv>
In-Reply-To: <20261108-re-v2-gpio-rockchip-hib-dbclk@iav.lv>
References: <20261108-b4-gpio-rockchip-hib-v2-1-27d3d510cb73@iav.lv> <20261108-re-v2-gpio-rockchip-hib-dbclk@iav.lv>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Date: Fri, 04 Dec 2026 19:37:05 +0000

Hi Heiko,

A correction on the gmac part: the boot kernel closes those gates, not
the power cut. WoL is set by NetworkManager in the image only, so the
boot kernel's rk_gmac_suspend() powers the gmac down, and the image,
which kept the clocks on, cannot know. On ODROID-M1, with power/wakeup
enabled in the boot kernel, the gates stay open and the link comes up.

So after restore the gates are whatever the boot kernel left. For v3 of
the GPIO patch I see two ways: clk-rockchip writes its gates back after
restore, as at91, tegra210 and ti do with clk_restore_context(), and v3
leaves the clocks alone; or v3 re-enables the debounce clock itself, and
dwmac-rk and other drivers each need the same. Which do you prefer?

I can send a patch for rk3568 and rk3399 that saves and restores the
gate registers like rk3288_clk_resume() does, tested on ODROID-M1 and
Helios64.

Igor
