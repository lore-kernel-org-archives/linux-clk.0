Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008769;
	b=gEpqB0cdK62yBYUpezXaz2pk+MpWgyeMEvvJdUHud20YQc5r7wgegjdXX6AEWdVv2ckV
	 ls1PACN09TRsaBwl6RnFaBqMAd9njuvcT0xwt8AAjQ6Ns+/zpM03j7OxTNta0QtHE3CQu
	 3riQ1RBrWqK8vcwX/as2AZVe2TjSWmcqloY/rhL45fxBx6/F0wZKEGo22crtkVytZ2cCf
	 vTj0MSzGQz2B4Hd7psOIstEmvl2JMKH2CkjwRgma2rdCNtZWC+uSLrYilPve1Nf0oXC6W
	 ESS8Ts/4GNAaun6atWc++vFaI7z0hBuNd4FozzfoOS4NRpwYFSsxTTN+Su1OFtP82ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008769;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UdHcEWhM7z8oZ5SNJiLuxHqTV/Za+f1yPLqzHc4b83k=;
	b=eI15cHtCH9LfW1NEjDWWwv58eL+fk1UYew/qK6u3b89lBNvy6f3x2tHXVAayCI3bIlVo
	 N3gOLhzchj8e6yGXOlm0PWj/v91imCutwpw+Cku1cx+FFL8AiQI7XBqqXLAo5Ba5KlI3l
	 +pXQ2lxr6M9Yn9juZHlXKvlOAFoa1nMDYnn4g88rwB3m5BfnNY9PDJxF2Xc8edcs/RsLL
	 iPGYdZhq4hMp/c+5568ccJx0Qm1f1Vv4pk8V65FLHdoCWSBsKTbHqB1+MyXX1thhKy+a4
	 HqPv/I7IZhYfeVZ/sy1IWCG0fWDX2d1Z4b3GRXW+1dbnQ5a9kZ5i/RK3Yqgz6/+Rxhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5kgzbcw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5390606A688
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 17:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5kgzbcw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214261F01563;
	Fri, 11 Dec 2026 17:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008769;
	bh=UdHcEWhM7z8oZ5SNJiLuxHqTV/Za+f1yPLqzHc4b83k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b5kgzbcw5dcrZjRiPUv/S69BdJCIYpHklIWwAzNHwTNv9zcXzpmAMPtC7zytEaNaq
	 11y4bTCiYNHB89I2mezlEkF+VqIA7TzkiPsZEZqrTY41LkhVIl6gWrBqVyhV6odHje
	 FtkzprznlId0Oy/eEnbg49VxhMp7N0v4K+B1cno1hRNmybsQQp9UpNkSD7b9KR3IiV
	 ivcWLkGs/JiaG7lki4K2XPRBHoAKBgyvsPDPdbwEVWxdYZchhbg5mOfoGI7Jo6oxS9
	 QCgQ0TSyzsiFiLMdwOBQb7LDZSPHvXv8J6FvxJL4rvG/THanN76/3UUBfTEWGPVZWP
	 3WX6BXBhhMXEw==
From: Brian Masney <masneyb@kernel.org>
To: ryan_chen@aspeedtech.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, joel@jms.id.au, andrew@codeconstruct.com.au, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: billy_tsai@aspeedtech.com, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2 0/2] clk: aspeed: Manage AST2700 gate and divider
 clocks
Message-Id: <179700875965.65042.14222443851235471593.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:05:59 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=822; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=ONVHHxWm0KPCuQhWW3TdT9kWTddZRZffTnJIcPSF8go=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJldKv4eZyT4n+WvPByPhWUpLLo6B0zlx3Rz03P/E/+X
 8C13NG5o5SFQYyLQVZMkWVJrlFBROoq23t3NFlg5rAygQxh4OIUgIl8UmRkeOaasDQ6yU7beZpX
 mfUz9omu8ksL+D6W7Fji9miBr+6bfob/IWcnrrSYdO3Mg9s5zy5svhol7D3r2s4ncpXvshqWye7
 4zQUA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Thu, 10 Dec 2026 21:08:18 +0800, Guangshuo Li wrote:
> clk: aspeed: Manage AST2700 gate and divider clocks
> 
> Add a managed table divider helper that accepts a parent clk_hw, then
> use it alongside managed gate registration in the AST2700 driver.
> 
> Changes in v2:
>   - Split the new helper out of the driver patch (Brian Masney).
>   - Align the macro arguments and continuation backslashes.
>   - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u04-0@mail.sdu.edu.cn
> 
> [...]

Applied, thanks!

[1/2] clk: Add devm_clk_hw_register_divider_table_parent_hw()
      https://git.kernel.org/clk/linux/c/15928d56d8b6
[2/2] clk: aspeed: Manage AST2700 gate and divider clocks
      https://git.kernel.org/clk/linux/c/b94df43f0455

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

