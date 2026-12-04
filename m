Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796345956;
	b=lw81LTGtQVbcBjQyybQqgdKeNeUtzhAqzgSP/EPmeTaB8E5AfVdgNXTJarTlPT5bO2s2
	 PmLUOhyJ6BI7CbpRAXDy//ObhQuXd2rU0BgBqy3OGOFqYC6lwuA00jJAcUsF8tjpb54fd
	 Yhkw1ZCUac2XAXix/D6Swe4hr6y9pE2GDIJnXNkGF9M+2KvDXKgxh0PDzrkqosLcfGZyH
	 hUltB5I7fgTqBIRHqV7oQt0JJKSMOBj+mx2s8skAYNq0cWr9/9CYXB/S+ytawZedMG2lE
	 3DlPrrxlsTd3FnLMiw+St6vNeBHZtRWBJ0n3DqWhI6RlEZFnB8C1JZDV/pHnYiUcqlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345956;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oJmMgit1Xdj0pUtMurV383iUO0XPDL7uJg0Ie+cUAXg=;
	b=Ah6Z6Mf43DfFqkDHnEuTp8W3z4gXnJqJgO0TTfZyWGT0vqmtxTuiHUNoG2sw+rp3Zc/D
	 AuGHqxdX9Jz84lkrD2NH3DdCKVgOqBJHmntHlVd+k9NkBrGNRx4tkoDJoVyipIDCtiUgi
	 kMD5K8Pm/vK2ZbUE7FvYG0yV3bUrr0SzXHWN84xcLeOyUzkw8AtXqggtXSBKSWqrnSXwe
	 Glt74+QRgmBfM62iuiM3frQ9Lp/y6kkaLODnCAcIVMWrWFjjxhuyu88YgCS6U9bxKl604
	 UYpBDaTfhEKmgxQ+ZV8OsELKeQIARoQOirOeeH4OOGT04h6KQtOaHYuJbphtnANHhEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2emykCG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504A5606A322;
	Fri,  4 Dec 2026 00:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2emykCG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796345955;
	b=3BdKG6WFXF5pzda1RRm9g3mbNEMOfdWOZd5afynnyem30yw9Pszsa+qrwer7lmJv/WZU
	 7cxn0hWn/8y0nUae9gSPAyS2YutvXDnHaYsIditKJSMRwB091hidHrR5LuGstVqkw1W0q
	 15/KWHDEGvFGjYG8u1bo347QbXvdCJvqzIW5yXd2MDs3aUBcU3AtQmh7gxfS7lpcM+3Xu
	 7gHu7jl2XvrSQ233hGeAGQGKyxB8BpsHWO4zRPTTk5z5gAGY77LhpjBBIvFfypdD3jY+s
	 Ke7ISbooG2+dwjNOk1EFeinpHcFby0CVOAru2NpJ85dsn8zgWrXGu5q+NO73ZjVz+WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796345955;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oJmMgit1Xdj0pUtMurV383iUO0XPDL7uJg0Ie+cUAXg=;
	b=0zMqse2Pvw5IaGYsmGpnuRwIqpAqZuvBki1aRuRvazxxRyqa10LtatI3vTZNSiEZODsj
	 RldVdBZXbGRjy453lyB5ad/dgZ+1+oRdCegWJ1ZYG5qH/nCISHIjJvkeIqF+He9VRys3Z
	 xPPwjTRpfJdAABJQId5v14VVPwyoy1JsgMO2CytP7WHuh0L5GWioMR8F2EpOfKV1+JZh1
	 ISiPhwAmfUFsiTbEmDolqCW0fVXL0Sgeinvnfd6FC6at5XL0YakFTMki7GqKuE6MlvU5r
	 0Cp97dISjR6ZJiARMy84g/iQCCeZ/lXr2JvCszkMSqvBYxbeVN510A4fbxURqExDWDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A39A1F000C2;
	Fri,  4 Dec 2026 00:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796345955;
	bh=oJmMgit1Xdj0pUtMurV383iUO0XPDL7uJg0Ie+cUAXg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=G2emykCGMi4LxAScm7UQCWYUjyMFs4iIqQpcZcePE7cb0yOMaELif3yw1QLjopgFb
	 XOX62mukteG3Fj1rCKecuiBCgeslTLzfhBVlc2xbNi+6ubv9qJhnvYxRCmtoYIE7LS
	 HfImIzfzu78b4e83RMPcRChk4MpLW8iEX/GAZxTGGoDFojVJRagjJHfDV5T6mm2m/z
	 TqjWnngl41lTB5CMbqwgh5z/7phg+ayR14QHnfaRvLx2ISEAE/RO2HepNbyvHG76il
	 r7frQXGUkZUFkZ7vqE9Le2AJ29m1IZqhxPQKjULd8dORJTUQOB8V4XvYFJ2/kC4P8t
	 y+PKd05io3tjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CC60641352;
	Fri,  4 Dec 2026 00:59:14 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 03 Dec 2026 18:59:15 -0600
Subject: [PATCH] clk: vt8500: Return the error from
 vtwm_pll_determine_rate()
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
Message-Id: <20261203-kbug-l1923-v1-1-590e67d6beaa@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAGIQEmsC/yXMTQ5AMBBA4avIrDXRaervKmJBDQZBWkQi7q5Yf
 ov3LnBkmRzkwQWWDna8zB4yDMD01dyR4MYbMMJYYqTEWO+dmGSGSmSNToxWaYpKgg9WSy2f36w
 of7u9Hshs7wHu+wF9CoOObgAAAA==
X-Change-ID: 20261203-kbug-l1923-9d57c5388231
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796345954; l=1511;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=rHQQKKj/rFiG0TjBe1MTi35CeFNpZIGyFjj4am6p5Bc=;
 b=bqB/mEXT/Z8jXsELuZcFOIfCxUmGbw5jOkjos6uLNJQ2aszCegHYEJtumD9Ug/D2sk858E2LM
 /UhEQ376sn7C2FFM7biPO5QGej8Wah3fSOFZvPRXlagIZAia2zU61NI
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

When a *_find_pll_bits() helper rejects the requested rate,
vtwm_pll_determine_rate() stores the negative errno in the unsigned
req->rate and returns 0. The clock core then treats the request as
successful and clk_round_rate() reports a bogus rate near ULONG_MAX
instead of an error.

Return the error as the old round_rate() op did, and only set req->rate
on success.

Found by a static analysis tool.

Fixes: ff03cca71ebd ("clk: vt8500: convert from round_rate() to determine_rate()")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/clk/clk-vt8500.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/clk/clk-vt8500.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk-vt8500.c b/drivers/clk/clk-vt8500.c
index 581ac00c31bc..4624b902f82c 100644
--- a/drivers/clk/clk-vt8500.c
+++ b/drivers/clk/clk-vt8500.c
@@ -637,9 +637,9 @@ static int vtwm_pll_determine_rate(struct clk_hw *hw,
 	}
 
 	if (ret)
-		req->rate = ret;
-	else
-		req->rate = round_rate;
+		return ret;
+
+	req->rate = round_rate;
 
 	return 0;
 }

---
base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
change-id: 20261203-kbug-l1923-9d57c5388231

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


