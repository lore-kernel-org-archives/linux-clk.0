Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008977;
	b=FlENSf7uBCkcuQ3Mrk3x6U6W5u3Q5oyViuCvHeiAK/InXdoXDXArLDMXpqWHNA5Tw2Sd
	 yr7RhGm+Hgxev0JcweEsqrNCVeNPX9ss/YBeuyhAzmWEQKnBD7+T0PvGwI6bFvlQP61ya
	 /drxf/hXgtdQi+mK7dMLpfaTBD81hB3fvnpRz2+K7Tgnf7YjSgagz9BR1fbBARFi+/UeM
	 ExL0Ez1UWReaCUYRJKRadliruRYtik3bRjl5Wm/4vKzriRuGaELa6BPHW/jU7Jf4fn4M0
	 EAIdYcvMKliwcFvLqQwxJ9EWZKPrrOLXkZ8BlaNc4eiflTOcGDjgr6GDG/w3xV12egQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008977;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0wxsBp6wYtEFI/5IRcy3KB1CtfW+GnD+ensv6oUiN78=;
	b=q1VbICtayu7ahVTeB4hKmZtMaix2vxSzY4TEWIEiReMKpMp/KHSltOiK/FRPCNKaqC28
	 DlKtIkoubz8eVrBjmonqumg2k+/BGR5dEVo6RnPNiRsaU/SA8dF87M7ohicG9FoIM4NdZ
	 luwS/G3f81Njd8YRCj+v2sUIGbHGNevD27G0U6sTA+5+oBTaE0V2+ZWuK38btiwZQLxb3
	 x29Yp2yN02ewxcXXBZc/xuOj2qZ44dUW134ReKo9JCJay9oR4VzlA8ae/Rq/2NofTX6pj
	 Ezpb0Vi9FkOxV9tgkwhJfUkWUp6/baMd/42BdAXn9b9ymRoCznoQPJkEMeLkOcl+YGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdt95tJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21C0606A31D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 17:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdt95tJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8BCB1F01562;
	Fri, 11 Dec 2026 17:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008977;
	bh=0wxsBp6wYtEFI/5IRcy3KB1CtfW+GnD+ensv6oUiN78=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kdt95tJsj4FRKO7P9QGq7CThCATYkbp84ywAbB624h5fxT1D1OZgNa2lUXbvpzaBs
	 P6wZkBPGxQyiXSuT+NZzgi95dX7qicAhoTwhrLp1OmaXtGIGE3P/B4rrNCSzKYEokh
	 YeYbwpqJY0AV1FVa/Cp/OBvqToh62t09mlB8hI1RajZbp+YgNe+qwS9UpaSn4CxsZ+
	 EVZ/AX/YwAZBnH67LLhob/n0c6Asomk4r0DKxHC6c4Bq0hHDqqjl2enzKyRAS1sqSe
	 AOR6qPyUxxwpEpuU+yFX06F3iEjGpLEjpwHFf14MIOEWV8Gch23IKr5JoSNwCZclB1
	 3ptvB/Ed7aHdg==
From: Brian Masney <masneyb@kernel.org>
To: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 sugaya.taichi@socionext.com, orito.takao@socionext.com, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210130924.211920-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130924.211920-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2] clk: milbeaut: Disable manual unbind of the M10V
 clock driver
Message-Id: <179700897237.65042.17520784031048304070.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:09:32 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=325; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=6DPAbCu2kNuw8I0uqMGVYS6C1zfN3lrVX7/O+Vb35Og=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJl9PwuiicK2/KbVoupbAj5u3DVJ8dvqbEXOO8VLFh7U
 s5iPYNIRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNJT2T4H3F/x4qrHestDj2M
 XH15L69QrZbergtq+exPWv9Kyt/7t56RoUdQ0SQputiMyddg9Y31mzUCVWedZq/4+WvxngliF+f
 WcwMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Thu, 10 Dec 2026 21:09:24 +0800, Guangshuo Li wrote:
> clk: milbeaut: Disable manual unbind of the M10V clock driver

Applied, thanks!

[1/1] clk: milbeaut: Disable manual unbind of the M10V clock driver
      https://git.kernel.org/clk/linux/c/e7714c295127

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

