Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571069;
	b=1kCZMJmPYRb2ZbSrc38XjatdHanFBFvVSwCh0QZYCzSMbUIDyAV23JG8+1Z1wWVdhG/d
	 5DQvGcpYqdulraVEFDvG8fecsr5HVuEBToWhj8/oVamUkS6FJG6SPTs65QJlXBAVhX0wm
	 JTRz5D/dPQ6tMXpEYPHNbBGI/H07ceKAczz1hwYgM02yp2ZLOmLU5AK0K3W75xPd6CvYp
	 NLfgC9Qotx/IGDgfUfKunXVaMcVjFOEbruYr0pE2ydDMm45SC5voTHtq43VamDXlSXHax
	 gQ9fKQXnxmagj91xHl7LYi7OYk+JXMgqdfpPKokmNfF1fLUOhTANWoFAVuzTMhoUjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iqGqCffOySHRf1VnLf8jBaE3h/NnhjowUEIRcAK27HA=;
	b=5esICbuIlRxJg9uOkNMYcKHEULsym2oR7hIJkl2mi5Uf3YvdxrQuIFeyub1rVQyivEpC
	 zdcC/p8atMUnhdnestwMy2Ri0yQ3dMeBEHeUPriDZbBYswaoJVfHR8HrPeNAbkEbJ2csF
	 5MDXQ0MDWLYKTEdaIuVMugM+GvJFkxiXsQMqQ3ahsAqmL928OMm7BI0MGd4ka36leE86i
	 ptkZaoxS5Wi7fUNxiGZ2ad2ubreqFKYKIKM9hiXNDeYtrRhBYDZBAyRmg2ykkP22A2l5O
	 o5KfB9B9rHKoHhXjNjOJ23dCySi0k1ErGq34bIyxGPhk62z6qM+XMTeBU4Sp2cLrYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVliKkYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C39606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 19:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVliKkYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0D9F1F000D9;
	Tue, 29 Dec 2026 19:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571068;
	bh=iqGqCffOySHRf1VnLf8jBaE3h/NnhjowUEIRcAK27HA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVliKkYGS9inPc6rcmcNhAfYItRzxLlRJRhpFZOb0DMS8Zg7ag5A85STFvJOmQP11
	 ZKjCdUuJOL+an0PTQR7P5ZEzBUzUEOK/TEcusZ2kdU8JegZudcxIFks0GYOYjUBj5Z
	 DtBcz8v0kERT+ETnPxSGbzanIJNoByzkSFdOtyQmxzr1o8FAfAA/xIfck7Ima2/9VJ
	 qECKQMyagh2KDTml+6DAuM2HJfnddp7h3cWHMCvTeKJWdlV8kqTPMQ1dIG4dHDbpsP
	 LUycISgfwjZ3r1a2mj2c+XjRx+8sunT5Jk7Opuma2nzvyRUYBvGBNosxn/5QcKdR2i
	 5QbiUaYXGL+Qw==
Message-ID: <sashiko-outbox-291962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: samsung: Skip root clock gating when no register
 is defined
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luka Gejak" <luka.gejak@linux.dev>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261229185652.1949184-1-luka.gejak@linux.dev>
References: <20261229185652.1949184-1-luka.gejak@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:04:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: samsung: Fixes trailer cites wrong introducing commit
--

commit a304e2306c972a6f843e2fc1bda7a1f1be46be25
Author: Luka Gejak <luka.gejak@linux.dev>

> clk: samsung: Skip root clock gating when no register is defined
>
> The Samsung clock code looks up the system registers for every CMU that
> uses automatic gating. GS101 CMU_TOP has no root clock gating register and
> no samsung,sysreg property, so the lookup fails and warns.
>
> Skip the lookup and the writes when the root clock gating offset is zero.
> This also skips the memory clock register, but all CMUs that have one also
> have a root clock gating register.
>
> Fixes: eaf9206bf3d6 ("clk: samsung: gs101: Enable auto_clock_gate mode fo=
r each gs101 CMU")
> Signed-off-by: Luka Gejak <luka.gejak@linux.dev>

[Severity: Low]
Should the Fixes tag point to the commit that introduced
samsung_en_dyn_root_clk_gating() without a drcg_offset check rather than
the GS101 enablement commit?

Commit eaf9206bf3d6 ("clk: samsung: gs101: Enable auto_clock_gate mode
for each gs101 CMU") only enabled automatic gating for GS101 CMUs, where
top_cmu_info validly omits drcg_offset.  The missing zero check in
samsung_en_dyn_root_clk_gating() came from commit 298fac4f4b96 ("clk:
samsung: Implement automatic clock gating mode for CMUs"):

  Fixes: 298fac4f4b96 ("clk: samsung: Implement automatic clock gating mode=
 for CMUs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229185652.1949=
184-1-luka.gejak@linux.dev?part=3D1
