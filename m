Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796683687;
	b=sMrEipkK6IHQyI2oa5DDqKDXf6FMI9ThEikZWVFfaTO0+5QnyObYvh75LJqZMSai4E6F
	 M3iVDrYicj0f863d4ENaFfSDt85mEv2qVBpRW0lScngVvuuRKTMgbSxGBks6PMCahmKbp
	 5L5LgUCsWd6+UKRy+5z99WJ4p3dzu/TJzBLf1w7u/kvJgdEh3i4PEvf5fwpGE1D/68ASx
	 pzfa7eVRZHOzAlSSOp3SQD/4FmjHHTX3owGb2gdqZTcLT27K0SXYjwB1VCKBAEuhYwRYv
	 eSYZTxRPGFRUe5GHIAlUVjLN5vvvaLuJAv6RcBlqufVilywp3QRLvqeovGNHkkfnGyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683687;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2uPSBP0PfWTv92gXY2yiEEzPPfQ6b8WQrMQspgQ58Uw=;
	b=jj2P/+RWemAUgbGpV/H4Vb8nEdcm+NDkiaXYnYjoi/Uto4pF/Y62uqywSNgyCS7BZL1R
	 tlBDQbthAsqJJ8OsdPaqMUSov0TnlpeuhjESpb4Bst2Ni3umsnBScnz4nSvCk+0BCIIsz
	 NhWXOqiX6CGMUrC5xlLQoPD/T7YHWTkWjE/YYJs9uuDzP7iwtjDFiQTRrDzXGcTlKeCGL
	 g7yzH7ArBshOt4OKpxeebugXolrsWY9AYXtxFQ96AbvkJWLQZTcOLDqmVt/z+J7F6rxW+
	 i9f7ciMQZ2RGt4Mu/+n3uLMOvdE4D2qK/EafI2ievRdrSqf2PW6ZEhoCFucf9u07bxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHzyhH5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA7A60A2633;
	Mon,  7 Dec 2026 22:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHzyhH5y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796683687;
	b=Q7/2RhcH18WcT1w8HIc+YmFvMZUO/h1ZDBApS3xIMAW2yv6Mv242hlXYRlEws4/fzvta
	 /kDb/G3nyXmR8Rk1ouXeSyU9kk317Yu/YdOT9S1v7g8HPjYKS5aUZSyNCA3cfB3y1YyBw
	 9iju8oqlozcOFfO9f8rgc6whOR63J5YwugmdjRyOGcFTUObSk352smfjD7AcM/nxtkfnX
	 0HjOxrg69PIvPCVZjZFOmlQ427m0X+poRUhNODO86e/9BtNX0vS9+emB1li6V1/lzklkW
	 Yfv2PFvQqMczPdUzKqWBfRZaAxNsDcQA9Nl41Or4EpzGm4FX5m5vE4m7f3Yz+jgAKhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796683687;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2uPSBP0PfWTv92gXY2yiEEzPPfQ6b8WQrMQspgQ58Uw=;
	b=Y77Kr2rU5YwTNKP3YhZ4/cA7Q+zixWAjBFKhFoy1vECnOmjPZyfOnVwi/pPJnpRLEIZI
	 pWTu9m5bzCccd657nIefL/cQ7qSPXYEnW0zUNsPyjeaFT4Bbmt9iTh23S1rJJy0LrxjIo
	 njzJrcfBSa8l4Nd2gYul6e66UMOgcuweYuqyz310rtCHYo2f8nCJXQ+5CxIUKyBT/0eBA
	 b/UpIEuu2C6Y2eSUFIvjqSDChQ07rQBNLAzK1bbhTavr8zLeNBpe3YfYfNXQS8rEQx1Bw
	 91YK5BIiwbIFCIiXkTy6wO3yRs+SfuDejAxRyqbnWdqzrxhctCcYsv5DPbGfQ+qzUig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E8391F00A12;
	Mon,  7 Dec 2026 22:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683687;
	bh=2uPSBP0PfWTv92gXY2yiEEzPPfQ6b8WQrMQspgQ58Uw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MHzyhH5ywLZC5FCtRJfmRm+NPfbHOd006GoNhdJW/4kFCi7lsXwwDB6e/eZZ5A+RB
	 Hf5bq6WR0jSUZ/dxau7461fhuHZALKkgLj7rgQfMHebzENhb9c8J/aRkrFdi4ukeKh
	 5BBlkZJ/x6LyFBljYb5hU7ogQfVuIaqPbdvYNeJzqvKOJkul19Z7iSzlQUMmdP+Ocj
	 HYh5et4cw9YXjoVkLWy2K/y54XsYJFSifeG9jo+FgzO1wrHNgNAkOWMahnd/v3gxjr
	 yQvQWTVNEcuEBIMMwtZH0vHV0MuplQptVFsNvwkMKFOPCv7idghJfoMshpIczm9Ayl
	 u57QXbdklbUKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C210550F43;
	Mon,  7 Dec 2026 22:48:05 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 07 Dec 2026 16:48:06 -0600
Subject: [PATCH v2] clk: vt8500: Return the error from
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
Message-Id: <20261207-kbug-l1923-v2-1-a657839e5e7a@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAKU3F2sC/22Nyw6CMBBFf4XM2hrapjxc+R+GRWlHGCVgWtpoS
 P/dgluXJzn33A08OkIPl2IDh5E8LXMGcSrAjHoekJHNDKIUFRelZM8+DGzirZCstao2SjaNkBz
 y4OXwTu8jdut+7EP/QLPuhd0Yya+L+xxvke/e33DkjDPVlljVtupR6ytNE80L+TPaAF1K6QvrG
 sltuQAAAA==
X-Change-ID: 20261203-kbug-l1923-9d57c5388231
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796683685; l=1850;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=R73RxgMDdneNv01o6pA4qaoai15f4axbUqpdI8/1CQE=;
 b=WcwFBwehK9AD7Z6xlyCmEgYy34iQbNjiqr+h/E7M8TuRw6xcbhofCjup0MQ8mg8A+Udx2VXe+
 rlcdUZPR9nwAdMSKzTq1B3YkziCVsU3hv/KTSAjCtuWm2eH/CyszQfs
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
req->rate and returns 0. clk_hw_round_rate() then returns a rate near
ULONG_MAX, and clk_set_rate() treats the request as successful and
calls the PLL's set_rate with that rate, whose failure is ignored, so
it returns 0 with the PLL unchanged.

Return the error as the old round_rate() op did, and only set req->rate
on success.

Found by a static analysis tool.

Fixes: ff03cca71ebd ("clk: vt8500: convert from round_rate() to determine_rate()")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v2:
- Correct the commit message: name clk_hw_round_rate() and clk_set_rate() as the affected callers, not clk_round_rate() (Brian Masney, Sashiko)
- v1: https://lore.kernel.org/all/20261203-kbug-l1923-v1-1-590e67d6beaa@illinois.edu/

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


