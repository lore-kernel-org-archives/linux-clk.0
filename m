Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677669;
	b=XrEx0aeIMupYofNTGITQmUR26nUHMFS+TZSv6SQ1KHNoJUx5Oe+/aM3CSgfHw+oqjaDo
	 SM+XNcMJSVPgqQlEGbiqlVBoMEISSpdGLOLFDq5wV7N9KI7iXJ1e7TgHOILMjzfAr/1vJ
	 ZJV429Wo5vI+0c1+qRfAsAfGsuDCi9vuv+7uDgRC6rr/gf6DLr1Ip0bWLoYjyEY7DVylK
	 O2nuimuNlKzhdcn32ZjF3sSNNbsf6oUpAM8oMLGeDr6uIWCm0cCAy0p8ul94sTEjFX62b
	 3y01cU8Cama0lrPWQbbgjzo/aMMMW8t6CaVGpOXoGW6FOgiQVi85vR3FraRbpNlrzkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677669;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date:Message-Id:In-Reply-To:
	 References;
	bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=;
	b=VS6XJsmg/Zx0p4ksIHlucdG1pdGyOb8DKL0F8kOzYZjKFLpqTgcrTPGojhQ9+aXU2LkE
	 2DX6SI6zXA/f+zinVW6BVtaotz9T6Z0L8M29Gl5AA0vDgbkHwKSTFbBYJKkBCe6rXDriB
	 1wkLNh7Hw4h1Jnxwl90juEvp0KgVt1Maj9D+5MawEYl4DBRGO4+FoxxrVOdMInWHXrYO8
	 3qf3kVmiyPizjpwj62WjR3JRxzjCD44ekq4M/hYGVf3UzOIKRiRDaG/kPblUeiDJ/vH/B
	 xK5723QjVhTARaq3rb7Lf870mPVFY5+dCiPFcTqhrvT5cC2GOUWBiqbnRW7HQba7d9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hZ1dvjIZ;
	arc=none smtp.remote-ip=91.218.175.41
Received: from mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DFD606A31C
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 21:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DFD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hZ1dvjIZ
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796677666; v=1; x=1797282466;
 b=hZ1dvjIZfUM75SIvHDNOM2HUf+MR9HFUys+DxUqOmP4JzlPwrdDdDR1Xe5qBZFUB8SDI6bwK
 QNubWCY2VkF58Nox3Lba9fXKzsdWdVQ25N1xWl73WRoyQDohINlBSI8gszMzn1NapgTvMWFE9/A
 dLW3bJqusM65HultkrDfgh3mmBRSHbkKx5UO5r86QRXhMQAVps2ack8ix05BIJRlyUWG6t49BZ9
 a+srf1ReUHLPAL6fySgntwZzEB/TwxN2ylyTZSruZtuwtKQdgP/5UTgkRKUg9Y0H42THLGBM1G5
 3Wk71xXvQoZjYKTtzpsFWB1DvITVAqzR9O/K3xyryHsiw==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fc18894c4aee3ff8;
	Mon, 07 Dec 2026 21:07:34 +0000
X-Mizu-Trace-ID: fc18894c4aee3ff8
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
To: Kees Cook <kees@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, linux-riscv@lists.infradead.org, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Subject: Re: [PATCH 00/11] clk: Set __counted_by counts before filling the arrays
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
Date: Mon, 07 Dec 2026 13:07:13 -0800
Message-Id: <20261207-re-5fb4b4278814@cressey.dev>
In-Reply-To: <202612041547.9D0124861D@keescook>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
 <202612041547.9D0124861D@keescook>

Hi Kees,

On Fri, Dec 04, 2026 at 03:49:24PM -0800, Kees Cook wrote:
> I was considering moving the Clang version support for counted_by up to
> where counted_by_ref isn't broken, as that would "fix" this too, and be
> "future proof". But it removes coverage for old Clang builds.
>
> I'm fine either way: if the clk patches are tolerable, we can do that.
> I'm just worried there will be more instances of this problem sneaking
> in.

Brian has applied the clk patches, but there is at least one more
instance. I have the same fix for a dmaengine driver, where only Clang
20 and 21 are affected.

Should I send that fix, or would you rather raise the Clang minimum?

Thanks,
Ben
