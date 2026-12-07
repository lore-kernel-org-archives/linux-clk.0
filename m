Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648872;
	b=rzTps907jsTpHXvSNWWGiP51g/DPF4D2V3//vyLWSMMnF6Ca4pWJMCcwJoVKKk/caBlf
	 YZS6IFXfEv9gmDa5MKKAkyf94fpoO35VeZZVd0HE0b7TRhOxZWC03wRdUgta/iR3oEZXD
	 urm/wa3Tu77ZFOQVFvy+sM9emy+hVsmZZYHYM5aBG0JfAgxeXdkhUfwIGl2vWnqdhCn6Z
	 TENzOjS8+XI7AqRMMHYJ/G0rxlYm+8W9Il0IlXFispSe/Lr5iDY+iqU5EjB99/04D+lCM
	 gMu/nztMsVY7uoGEAEUsPObhphQ6vO+8jsrLJj2KkE30dqkc8jrZdAa5jKfP/OueJmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648872;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpCutiK92AcxI5qnKQTI/wPB7ToESs7uxaCaJ2DD6eU=;
	b=qH9KkXKGooEf0w0gE7uBHvwaaCRnlYhJpVOk09oKmwrLxWMxQYiQASfl6+HPB3vyGUI6
	 TWm7P4saaeHd8H0MU78vypewYWn7jipK+xV6iR0GEiOnXH7KmhEhYPlwOPxrXnlUmzo4V
	 W+M3G/DEdj7cz24QANw5xOaM/OEnQfmn7lqHJTstAZ0O0rscR3Y2cNh86H5tWmAWXdsGJ
	 IeG0m0Olty2AUVUwmAwR5VVsJvEn1FxwTV0OkVXc9qlHvlyuxDM205YUR3Yxv5/r0uNUc
	 15qfCBL2iFDLtDknz9r+yOmLPvKbLBsrzggXPPSN6Tuv+ix86Oy0xzDNiFDfF6eT5Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyIu7gpR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01412606A31F;
	Mon,  7 Dec 2026 13:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyIu7gpR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796648871;
	b=acC5211QdD4bo8+sE9bFiWUtN2jTXPwTiChZmBlx+4PuWhPE4WB4pzwC6jyoHzW546ug
	 C79QitVpV16iDIw8ondgPvXs2Cop1RM1TwDg4rL9Eu7UOwm9/mFPLj7oQ6Zw5EJFsLB/B
	 NbOWTkUwt4wBiQWGiwY9wH8IYDmmiSCRUJLeeJkWKXyeAemL2yitbX81n29m+X7Ju5olK
	 zg27r756QNaOLndcMyFWDMFJ5zONF+ihoWniLbz3SIE8t9cezjpxnOYOesF27OuWsVxxt
	 cMKC4yQGaI3L/GCrje8LwgZi1ItX6GcAsNvk0TgXb8WWFUUifRi+2L4jOXSczuzg39A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796648871;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XpCutiK92AcxI5qnKQTI/wPB7ToESs7uxaCaJ2DD6eU=;
	b=YARF/E4uP3hfybYGcu+6MrNzkDr6HosWo7KyWQn4XCUyWhS9ssi0R2raUqUlnumg4uKn
	 o/wXMz+58hBsZyyuzJurjaTTWlGo0Sne5qhgxwE/Lva/JcH/EhlZ5LY5ohLTRzKlF0LF2
	 HZk1XNL+VD8jKOfsfNOhk/MiUi9t88nmY9NeQUpOD3s5m3N75HpjXH9596OQv28HQZy5r
	 ZZIeTHOxGiWOQcctCjux58mELAPv/+KxtS8RGd4jFQZezAE7EYyQ9hnlmze29IHz9qqla
	 NduYoF4pTHkgupYPeVr4vbBJrng8wVCttJNTzE3ajlEBaatjtFmFcG2xurwrDfmYq/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DBFE1F00936;
	Mon,  7 Dec 2026 13:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648871;
	bh=XpCutiK92AcxI5qnKQTI/wPB7ToESs7uxaCaJ2DD6eU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZyIu7gpRVZCvWybCuHrU6GdaBd5C7jmNxMF2iu5AiE87tRqIoitemmACAeQLD55rF
	 1KbxSEQg4ZwJQrM53eTnEqOUpaUiqEOtmjOsk+oiFnCG026AxUgqWxLyvzaKZrQZSW
	 hdOCTZtl2UXQv+7PpDbdKXGYUPX55Nj8lWftHfPvu7Zndm8aB3yLvIvyzYdapbtrwn
	 I6NB1yQnaI1Jr5TSUKPppEu3AONDnTa5GaxAQw4zdggLJXb5Rh0u2kl3mx+uWiSbqd
	 NYENjxkKlKlhXSEmUHj4X7igtz/4zW2QDr5BH5w8PUJGA8tUwhieOpYTVM0Rr4pwsE
	 Jh/R7BqCeChFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C039250D12;
	Mon,  7 Dec 2026 13:07:50 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 21:07:45 +0800
Subject: [PATCH] clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register
 offsets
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
Message-Id: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKCvFmsC/yXMQQ6CMBBG4auQWTtJ2wUiVzEuyvRHx1A0LRASw
 t2tsPwW722UkRSZ2mqjhEWzfsYCe6lIXn58gjUUkzOuts5ceZijejaWYxThpQc3AdbcAsSHhkr
 3Teh1PZ73x+k8d2/I9B/Rvv8Al3vITnUAAAA=
X-Change-ID: 20261207-lumia-01-mmcc-vfe-8de109decad8
To: Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796648869; l=1779;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=aI5GzLUzJz2gOWncUR9UpfzYFpJfiJPTuFlr1+Ol788=;
 b=doiEJm0tjHBRDftJ6SBoDGRr4tziyLMzWI1xs+zPaRx7Hc8SNhxcx0UYYmv3wHPBKSUpFYwxJ
 GfAkMjbppFpBLCgd5j3qqytdSJps+w9ql6p+8v0/eUMyHHkFetZAKCd
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

vfe_src declares an M/N counter (.mn) but omits .md_reg and sets .ns_reg
to 0x0108. On MSM8960 MMCC, VFE_MD is located at offset 0x0108 and VFE_NS
at offset 0x010c, so rate updates overwrite VFE_MD with NS fields and
leave VFE_NS unprogrammed.

Set .ns_reg to 0x010c and .md_reg to 0x0108.

Tested on Nokia Lumia 1020 (MSM8960) while bringing up VFE33 camera
capture; before this change vfe_src rate updates failed to program VFE_NS.

Fixes: 6d00b56fe8c6 ("clk: qcom: Add support for MSM8960's multimedia clock controller (MMCC)")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261204)

Note on sibling check: audited all clk_rcg definitions with .mn in
drivers/clk/qcom/mmcc-msm8960.c and drivers/clk/qcom/gcc-msm8960.c;
vfe_src is the only entry missing .md_reg.

Tool disclosure: an AI coding assistant assisted with auditing the clock
tables and drafting this patch; the fix was verified on real MSM8960
hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and rebased onto
linux-next (next-20261204).
---
 drivers/clk/qcom/mmcc-msm8960.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/mmcc-msm8960.c b/drivers/clk/qcom/mmcc-msm8960.c
index a67df8335..33dedd291 100644
--- a/drivers/clk/qcom/mmcc-msm8960.c
+++ b/drivers/clk/qcom/mmcc-msm8960.c
@@ -1786,7 +1786,8 @@ static const struct freq_tbl clk_tbl_vfe[] = {
 };
 
 static struct clk_rcg vfe_src = {
-	.ns_reg = 0x0108,
+	.ns_reg = 0x010c,
+	.md_reg = 0x0108,
 	.mn = {
 		.mnctr_en_bit = 5,
 		.mnctr_reset_bit = 7,

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-lumia-01-mmcc-vfe-8de109decad8

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


