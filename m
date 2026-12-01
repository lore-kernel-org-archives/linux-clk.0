Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099167;
	b=EQOBokbB36qO8+oFxJ9HTVXRy2yzWbS2mb3VqgYSq473nrSvqhD5tUqR4qT/YTiuWDhR
	 uSiqR/Ni0FBNZmodqWS82kowvx6lYJh8fFjqB/QdU9HaADeIVqsiDPdOlvuv+X/AHFq/d
	 bjEtjomU5D0vxW2O7W/N/GhweujEG8MckcAdy5oZFXDa8FvCcNd1RW9Wxlwq1LRtA+v/W
	 qpTAfqtQaCdRE3Yrr+9+Af6DyMeGrYJBOfnvxfWRFSmNvDvD7vHgpk+UMovVBFDUosXY9
	 Zf3rzPntRpF6RtGfp19AZ6BVe31809qH+Ibmu/1oOsDQ+DD64WttMOqoQtdwgTScLEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
	b=mZ51RB5nnBiM+tGEgaPvWtizoeJvD3NqlzWavKlW1v/u6/jMOI9nSAGAg99UPv6HoEV+
	 4lA4uvb5bUVrq/Kz0s3Xl7jY3VswoyE2MwuXehnX2gxB2QYHgeI+f/PnvPtmR7SnKM++A
	 j6wZpus5hFetIA1JocUwayPNuWLid2udkWO6N27QgCz/HUmRzw1XiCWv3g6K94bVr0lvW
	 zXTWuMb7nVQfDF/Uqn9aT0ugBxKAVPVF6oRZX5mz6rSqVtX9AWdC8B9LrhZ6VimPMCs7M
	 9wlER4OhZ9sJuuS7I6JGVYkPe6aoqwEhFYxnLGpI4/aNGyWgdIub1mg/GqEyGC9oqcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=G6q8QOQL;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025AF606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 04:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=G6q8QOQL
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so4375010a91.1
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 20:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099166; x=1796703966; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=G6q8QOQLgtIEcElJKRF/9uwlvmSjsp4IN+zwakgKh9kW1bp1OxTjRYsbu0B1wbbddT
         05aH/ZWEDlLqCyD9vEObbSxbCJ85bMf20ra2MbykTs32KeezxWBzxmLLKRsFuscMjj2E
         qsPZgo/9luhS0dKZ7qC5Af1yj2yx/De2XKtwWRgGL+RNNdaWE+59fk0g4j/ZY6EcSL9J
         ABu9CziGXFO8WLOJg/4Vmb3IUrOunC8pRucKiy/C/0Mn/LaO+0Gy7l5hkQVimIxIz2QX
         x7omdMLWztpviOMz1QL0Gwtf0ms0SkmaUqDAyyYvn5Z94x4UbS+J10ZwIMw80K2VSguD
         zAaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099166; x=1796703966;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=IQ38ChKl0LSGra9Jecy1TvtMZmWjHOZgQJ7BRLZDTPab8gH9AP3HvueVdh+LJfRbMP
         nsstEKlBCQx1imiP5sfQAnt/YsuKAk5M6p7vaWFFHSGwKNzdUn6BMeYb1W1lpffmQ1ri
         dZXY+EISLyOPOil0pY45wBACMUSHtrllUe9G/W1l5OHIuIj+jpEIMUgKIA8YxoQHO6GV
         JtEMeGER0tz4POaOFubNzWouHGX3E7Ag7FQWrcqV58IncM6FuJf180wC9Y/JkFDtiVPW
         L97VWACFzUmF6NKB+HlIi8DK+xdoW/cHZ2tIuBtO1ZKWBnqK4+3r5YzyHtjWTR9ljVCw
         w01Q==
X-Forwarded-Encrypted: i=1; AL+hErEkBo0PjEa7TiyR6IlfEuiwTWcl0Fj5tCv/Uj3y/MzEAHi+h1GPH1oCImyh2D/DjuBP0t7NVooy5Fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z896dk2fNtMrxcqRWo/BMie8u3XHTi7a3eSf2+1R7lJAxWV2uQ9
	wu6Ys0WQ8G5u0S0mV5FksC6S6uq11l+bkn3bct46CPnj+QiFspzFYHDk4a4a8eVfz24=
X-Gm-Gg: AZFdTZf2vRgzxEJo+ec2OOHB5cahuo46w9ayLSQ9sQoQjT3HeDOM2JUxlpXVmt1cfHX
	k3pNuxP1w802T4SLPUMeds/XzAfAoL8rmHj5hkcqoOTqjnnnASdK+13Mn79xQrlE2IRHcgIH9TM
	an+h7uKekeiay3u6G1ErFzIwo/AUf4oIipdVtfnjFk+POCQafq+XBRjnUE0kDmQyhFhrVA+E3Mj
	Md7nxM7nueaTrJqYPW23k4zWqPPSIeQg5K/4SNdbgZQaLUUZwxBz7U84KBSdpkMu09Mw+iKfull
	YGIIZ0/PtseQCVFhX5fOK7ANUhfrl8S3fhQlmemks/xlno0MN3uyMGxK7X+87w82E5PosxqRma2
	I5b6E5jskDE3fZeQyl4F9bdCfiaAK2xzFI5q+xyXGM8FFU7yivTb6oh3uFGcuYsenaP5nMCsdbo
	NLzHY5yKbEAhm+jq3LtDqiwqp/Nrz50KLylFQwymcdSzuGsGYL0y83EMq1e3zW0cM7BJV7cy2Ue
	bUT34OuSmK53KdbvFl93QOWinutXO5RDGB0xk4s6JC5/iOE75zAlVeOTpe3ITCLSI5siy3DuX5O
	wOQsqbEd8IsZ59H64sTVO9lfoPDIJ3RyIr1wgilPdBMsooXvDiZqZ5Wh3pxe4M5ZNxXejm3FD5W
	sEVZcsuEFzfrX2oxy
X-Received: by 2002:a17:90b:17d1:b0:3a8:a98c:ea07 with SMTP id 98e67ed59e1d1-3b41c8e1735mr31830529a91.13.1796099166207;
        Mon, 30 Nov 2026 20:26:06 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm11978104a91.14.2026.11.30.20.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:26:05 -0800 (PST)
Message-ID: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
Subject: [PATCH] clk: rockchip: pass the mux mask, not its width, for table
 muxes
From: Dustin Lundquist <dustin@null-ptr.net>
To: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	 <jbrunet+clk@baylibre.com>, Jagan Teki <jagan@edgeble.ai>, Elaine Zhang
	 <zhangqing@rock-chips.com>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 20:26:05 -0800
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

rockchip_clk_register_branches() passes the mux width to
clk_register_mux_table(), whose argument is a mask. A 2-bit table mux
therefore gets mask 0b10, and because Rockchip muxes use HIWORD write
enables, bit 0 of the field is never written.

The only MUXTBL user is RV1126's rgmii_mode_clk (CRU_GMAC_CON[3:2],
table { 2, 3, 0, 1 }). Selecting the /5 parent for 100 Mbit/s RGMII
writes 0b11, which lands as 0b10, the /50 parent. The clock framework
reports 25 MHz while the MAC's TX clock runs at 2.5 MHz, so at
100 Mbit/s the link comes up and receives, but nothing sent arrives.
1000 Mbit/s (0b00) and 10 Mbit/s (0b10) are unaffected.

Pass BIT(width) - 1, as clk_register_mux() does.

Tested on a GL.iNet Comet (RV1126, RTL8211F): with the fix,
CRU_GMAC_CON reads 0xc at 100 Mbit/s, and traffic passes at 1000, 100
and 10 Mbit/s, full and half duplex. Before, it read 0x8 and nothing
was transmitted at 100 Mbit/s.

Fixes: 30d8b7d43c84 ("clk: rockchip: Add MUXTBL variant")
Cc: stable@vger.kernel.org
Assisted-by: Claude Opus 5.5
Signed-off-by: Dustin Lundquist <dustin@null-ptr.net>
---
 drivers/clk/rockchip/clk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index 10df21178ba4..19f737722ab1 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -546,7 +546,8 @@ void rockchip_clk_register_branches(struct rockchip_clk=
_provider *ctx,
 					list->parent_names, list->num_parents,
 					flags,
 					ctx->reg_base + list->muxdiv_offset,
-					list->mux_shift, list->mux_width,
+					list->mux_shift,
+					BIT(list->mux_width) - 1,
 					list->mux_flags, list->mux_table,
 					&ctx->lock);
 			else
--=20
2.47.3
