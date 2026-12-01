Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141905;
	b=1WwDVP5GSJT/hlN872u7oEHSSyo/A92u79JP9gwDMHx4aACEwjgFB7yAGaPgFXThFuL3
	 nEKphzFwL8pLa1C+KIOeyj6NWc6DfkT7pfBEDeAEydhBjDAL3pV0oXn4BtJUwgSAB0Eac
	 vHT3KXzNYlBcZLl0MdSX1JR6f8196D8ZJzFN6IQUPLc127w9J7sy7DWfT15LQSxePqsPW
	 RHzBh/1x1vU8lrDJiHyOXgUN5jjPmqj1AF4Jm8ss2W3DG3X5yRGOialeEaHEJqvgK5S3O
	 tyXG7tPi9Zmk/y/dn1ZDYIFybZkTJpaJUP0ZjTdHTVzYLs8M89obb9TijWKHvbnXVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141905;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hixBzTrIiGc/KFNx7ZjwD0RGUebfqzZ8Yq2IP5QOZ7M=;
	b=5EcsNk7KBMCI64gVbC0Xkvu2Hf8iRXWpqyp3IOQLucd8ZkY0NNcbtkZf3k9eXfLdFPQy
	 L8Wpi1SLv3kOJErwT2FCqBzx0B9MiVB2Vyr09Y8ZNI1C2wrD0cmawjQycgk++vSIqy1xj
	 7w8o+YCDLFN7WekGKfZlonnJm/RQk9taVVSF/o5sKo64HPtGx7abL1JbOfHa/J9aHh4ZK
	 X9Jl1ZAqcjdDVhJhi6yo8lSB4VX5m+VEQShNuuJRv5Z4yA+M64iRP8YQyBolrwVqBoHNO
	 cVRiF2YXZnVrFMwA0rom+XlE9+7eZmFngqcDUHBMaQX/VOnPva+GyfDKNQtWknWTm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeiMYvep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B221606A31A;
	Tue,  1 Dec 2026 16:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeiMYvep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06171F00893;
	Tue,  1 Dec 2026 16:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141904;
	bh=hixBzTrIiGc/KFNx7ZjwD0RGUebfqzZ8Yq2IP5QOZ7M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OeiMYveprhcNg8sfr9LnWlEt/Y+FUyamPYPkhNP8q0TsxF4AG9WIHBvYpYTERgm7/
	 wFdKsiqFQ4uPoQPjdTF+crvxgbaANJoBcCYBDAKdQwdNZq+YUtMdSljl/keTL46XLk
	 ozlp4I8eCNJzigJ0N7bSpieaofT39I7l1P4mzWCyWe78gich5Q93XKKrxx7rCoxhP9
	 +0NR0lBWrrb+kE+3N/ftANH3ai/ApywIEuqU+irxbYP35dwbIEn6GmcPyodnhBxHbu
	 AuUP2a62z17Pz/AyveCaJ1DzIHvtbn+DLliJzrdCq0T61nnHXdevuEtYE+ipp/7I8V
	 FApa9c2Q86dxA==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-clk-change-phy-modify-v1-1-fa6809007198@oss.qualcomm.com>
References: <20261128-clk-change-phy-modify-v1-1-fa6809007198@oss.qualcomm.com>
Subject: Re: [PATCH] clk: en7523: drop PHY_MODE_USB_DEVICE_SS from serdes
 mux guards
Message-Id: <179614182333.410917.10541767300286010277.b4-ty@b4>
Date: Tue, 01 Dec 2026 11:17:03 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=333; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=FTa3ECFKziJSGbA2ZRoZwxfy1vdrsQW8BRK59ekd+Zk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5PnuynzjAP+nQvE1yKc9YZ2xxj5ujMcWg/eINh1tVT
 RNmLPGe1FHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBEgjgZ/vtvlpddIc7zpMSM
 efI1vfOsXwWZfxm5nDyx5iuvfKfKXiFGhv/cSi/W/Spc23Xp4cmWrQf0+acnLZ71/UPpvvWC3EI
 VyjwA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Sat, 28 Nov 2026 16:49:56 +0530, Krishna Kurapati wrote:
> clk: en7523: drop PHY_MODE_USB_DEVICE_SS from serdes mux guards

Applied, thanks!

[1/1] clk: en7523: drop PHY_MODE_USB_DEVICE_SS from serdes mux guards
      https://git.kernel.org/clk/linux/c/536104a3ba8c

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

