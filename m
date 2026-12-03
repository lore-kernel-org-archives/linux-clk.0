Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305177;
	b=o2iPydBtO5ptvn+Xz2mWyTniNR3qFl/2Tn5MsNZoPMXcqI10EHhl5DkLY9+UDz6kTTeh
	 nyolSboRQHGF+Znc0ljpa5vQJBoXcluBOpVMg3QzWRgYbSy0mCocLUzZa9yd1gJxHjwFr
	 s5ojUIYgDGxXlWL3/cQuRCjEcokeiUHC1U2gfa4JG5DllB2mU6dw4ZRolqVuL4noken7Q
	 aykd7ErWsIOLgllce7WN5lTMJNE/G7ytWW1q6RPVIa/j68lj5SC4p49+P6OM+FJrEJNqO
	 RdqLr5vpwEd/M8zMim1INKngMWhOHe3OGJ1TiS1yubUwjJEEbqLsg0hc5xkTTahPPxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305177;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YEjlJZ8IbNecnpqCyUcKn/d9sgSMBpD2kbzbVmI09I4=;
	b=pHWuD/wHAkjyo8VuPu5Yb7ja/3KmpF/TiGiA6HuAgaVub86ODerOnNGwlq0sqnSG4bdd
	 joelL9MLlQAIIR+J7JrozT7Xdyosw3cdJK3xr4iinWQWBf2NJ30qu64toBTaBArVA8kYx
	 444drjAZk34L3ZMvgDh/ehyqXHIJuCWhnletumwegXRhZEsR6xyR2q+fJEZdRClFqcD+o
	 FcwltvMV/1L2/sLVzGKmoEssIsEl9qXPgatq4omKphLbez2HJIzEhFqd3ed802/rJjj4g
	 oKJ0BitqeGTIGd0qmzgZ8HTLNC+QkB2bKUgcAFz+dqp9d7RCE7jnjWQAjV5z3dQG7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2JtHbhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A416606A32F;
	Thu,  3 Dec 2026 13:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2JtHbhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634BC1F00926;
	Thu,  3 Dec 2026 13:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305177;
	bh=YEjlJZ8IbNecnpqCyUcKn/d9sgSMBpD2kbzbVmI09I4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=H2JtHbhBfwAQ67uHF/NuQM8VDFHjfCGDfeWWNHbJMCdaj1mrHl5W4LCzmmo+Gob4/
	 +RjL1b2y1cS+R/t03CqZPsL2HuwO1RySsPOymlzZyc+Za3IuOl+B/MTlXt4JZWUYvv
	 m4zFW+fm/AK0ndzV62JruWTPdVybOoBvRI/0AdBdRKidqJTqaR8C4aTNS5Rc4yhgBF
	 /x6oAuUClRLNaRFlXgSUk8z/uf1v3pzbE0tJe/41SAGsPdZx+et4R6omUNIiqVyle0
	 UZ2ZxWXYZKWe0BspcwobwrgDrw6+n66smXRAHjOSOVeZQHZXfj/SnBJQ50t3DdJJYu
	 2kWEFT9bhl2Kg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Pengpeng Hou <hppiscas@163.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261203034317.62287-1-hppiscas@163.com>
References: <20261203034317.62287-1-hppiscas@163.com>
Subject: Re: [PATCH v2] clk: sunxi-ng: a523: export the MCU CCU OF module
 alias
Message-Id: <179630517517.293011.5495030642966759587.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:35 +0800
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

On Thu, 03 Dec 2026 11:43:17 +0800, Pengpeng Hou wrote:
> The A523 MCU CCU driver uses sun55i_a523_mcu_ccu_ids for OF matching.
> Export that table so an OF modalias can load the module for the MCU
> clock controller.
> 
> 

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: a523: export the MCU CCU OF module alias
      https://git.kernel.org/sunxi/linux/c/0e3103bd95f2

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

