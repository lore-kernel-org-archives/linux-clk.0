Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874793;
	b=nMlwU1/dcC5scN5rtdc9o2f9B7iQFRgZy7cDZvQsXLof8K0sTJA8yRBN8RNzvX97BdrH
	 3wex3zeJZNvJgrobjzkcDkYF/3PUAeJ1aAQqpFNjFEDvg4U/gHjuhDh8Fl0cr7Uf0YqjE
	 fPTKg8zzp04C0YbOW3YQiorHoZ5zMVKVPTVCxLSxzZJUF21XbgXHjY8NdIBPKCSWAqS4Y
	 sWswJNjz0u88GhJdv4nMV9qIqX+rX/qOd1Qi6TMx97l4LPE9ZsXx/4Mxdyd3S99QYiws3
	 1gC/k59HdGZp6kGPurkDI6cKqq64nJUMmzJ064Dmo5ls1Qffa58IWPl/lZkJ6geapFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=j5DkZq3i6h8O5PV1HB1vn+H7Jq0FjGVtBkyS/CafyZ0=;
	b=uZ/cn6FINzEncODQCky0h9yh4exzSBWKia5zMYuF83O/xrfTZzVcA8c3SgW9Ss9SksU3
	 McGkWz95v4lUsaqNaq/3ht/+sTqpXWBtLtu4iQ4pKN5/B2aEMjkA3kmoQOyEZjqZ7fQfi
	 qoJ3lbQD0OnoQaM/tg4/jmb8/ivroDRXZvg3Xn6PVmj8PefRqK5KDI8jenIyrGDMP9PYY
	 ZgnOZk/plvrutFrB6uQR/KOhsI7IEwlXlV8edNiNTOTmkk0Nx43uHHhWOUpqi+1eBWAaX
	 8LnJkouhoy3ENH5mw/QHHhqCkzLzzEkucCFPzZMQ5mmUXiz0YfjjHGrN3VMWWMGZ+ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vmiyx8E4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2D96149E27;
	Mon, 21 Dec 2026 17:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vmiyx8E4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797874793;
	b=HnFuuCSCd80juBTOgs0Ia4u7oXaw+MEPeBFLbUku1ImYy8ywV63/ZI6XurtKW2XilLKh
	 aOnYmtZ3YDCi2AdU1trBHGKaYEBkkGTp36PpaONTO4xA/qp/3C99aPMizrDL7ZjwJVI+R
	 /nPjmgXFsYjTOOLwkqSj4GSMBYy8qFLi3L8smWXa/pMSNKn2wyLOvZfTrIZAsJ2ixuMho
	 Vfr1ud9jHNaYkIjGVEbdoy5V3nD/7P3k5EIaKovSSckVI5RxBVtWy9DaBLcLzUjpkOKHK
	 4fB9Gsi+/c5ue1+Ld58Hcu5hvCWATwjzi86QU3+qftrlJzjR6u88cF71p1KZ+BI+NTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797874793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=j5DkZq3i6h8O5PV1HB1vn+H7Jq0FjGVtBkyS/CafyZ0=;
	b=IDDyuPJJ67B8HoXvL4seMj6VfxAZTEk5r1CO527hv7+XyZ9SAm2P7ugpBIm9iugD6gd6
	 BVg7KKp+xJ6FDBEby4ARrOSzf6rg5u9GPdW/VBPVE5eiWABb63RDxTsfurTT7bY8HTSBj
	 U0CnF7bO0W38d1qkbV46/6TjdSn7lE1WuduSnwR2XibAFkm8TOlQBq4vhJjIPHT0rm790
	 t7LKzV5iY9F0OpTdv46R32XSvYg/u632IMoRLMgckvTRaXNGfR5q1tjVIFI+8VVxYmwDe
	 LBmJi9e+srk2K7gpT00M0NOG1nxFnGMcFxpUG+nP04qLg2lXDhZDstK1IWBqAtUPVHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E97E1F000DE;
	Mon, 21 Dec 2026 17:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874793;
	bh=j5DkZq3i6h8O5PV1HB1vn+H7Jq0FjGVtBkyS/CafyZ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vmiyx8E4eRvQxDv51Z2UDggCT1GZYNu3fo4pgWfCnJdZf5X4kI3eLFjahGfYKk66f
	 +e7w5G+bl6RHbdUED/dpS0Sp1G/OKVzEaNXxkea2zO+ND6W0md42iC0LOmvNWqC6t1
	 WxNZ3xzHAVGdZe+ZDIMYFlMt4ZiUbCk0Dtw4WCc4mhubJcSpclm/OWKS5x1/ps/gLH
	 NLu5OdCVCEASM8r4d3sLXlIogRdIMcgvNRRVeMbk0VJdLe5TXhW+ohv6uq3RWzmFkl
	 h/WwmMeyxVd8AZMeK7YAJHqyogmMz8P5q5wBWgFoFguVyyHEbA1riUsSOyddqJTHMY
	 L87Ax/ey7nCZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E459B563C6;
	Mon, 21 Dec 2026 17:39:50 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 18:39:38 +0100
Subject: [PATCH 1/2] clk: qcom: gcc-msm8917: fix vcodec clock parent map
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-b4-gcc-msm8917-venus-clks-v1-1-3ce1fb96cab8@proton.me>
References: <20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me>
In-Reply-To: <20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797874787; l=2232;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=/uqFKFvmhapUbh4lvJW8fz7TewPZC0TFPSu6hO1iyS4=;
 b=SRcVJD/TleZpvqE7bAyT55r8fSwpdNJs9ZpRPMyHjHy2BeXKdhzbFQU8d+bXYL3u5hkK1v+MH
 cL3H8hs5OpODC8qTOaP4xw54bsk5QKSFim1HqQH+8f9lx/t5ahCA6p8
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

From: Barnabás Czémán <barnabas.czeman@mainlining.org>

On MSM8937 and SDM439, msm8937_clock_override() and
sdm439_clock_override() reassign vcodec0_clk_src.parent_map to
gcc_cpp_map, which maps P_GPLL6 to selector 3 instead of selector 2 as
used by vcodec0_clk_src in gcc_xo_gpll0_gpll6_gpll4_map.

Add a dedicated gcc_vcodec0_map_msm8937 parent map with { P_GPLL6, 2 }
and matching gcc_vcodec0_data_msm8937 parent data array so GPLL6 rates
select the correct clock source for Venus.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
Tested-by: Devon Openheim <devopenm@proton.me>
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/clk/qcom/gcc-msm8917.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/gcc-msm8917.c b/drivers/clk/qcom/gcc-msm8917.c
index 2f561a950..df84ddf21 100644
--- a/drivers/clk/qcom/gcc-msm8917.c
+++ b/drivers/clk/qcom/gcc-msm8917.c
@@ -749,10 +749,22 @@ static struct clk_rcg2 cpp_clk_src = {
 	}
 };
 
+static const struct parent_map gcc_vcodec0_map_msm8937[] = {
+	{ P_XO, 0 },
+	{ P_GPLL0, 1 },
+	{ P_GPLL6, 2 },
+};
+
+static const struct clk_parent_data gcc_vcodec0_data_msm8937[] = {
+	{ .index = DT_XO },
+	{ .hw = &gpll0.clkr.hw },
+	{ .hw = &gpll6.hw },
+};
+
 static struct clk_init_data vcodec0_clk_src_init_msm8937 = {
 	.name = "vcodec0_clk_src",
-	.parent_data = gcc_cpp_data,
-	.num_parents = ARRAY_SIZE(gcc_cpp_data),
+	.parent_data = gcc_vcodec0_data_msm8937,
+	.num_parents = ARRAY_SIZE(gcc_vcodec0_data_msm8937),
 	.ops = &clk_rcg2_ops,
 };
 
@@ -4101,7 +4113,7 @@ static void msm8937_clock_override(void)
 	/*
 	 * Set below clocks for use specific msm8937 parent map.
 	 */
-	vcodec0_clk_src.parent_map = gcc_cpp_map;
+	vcodec0_clk_src.parent_map = gcc_vcodec0_map_msm8937;
 	vcodec0_clk_src.clkr.hw.init = &vcodec0_clk_src_init_msm8937;
 
 	/*
@@ -4118,7 +4130,7 @@ static void msm8937_clock_override(void)
 
 static void sdm439_clock_override(void)
 {
-	vcodec0_clk_src.parent_map = gcc_cpp_map;
+	vcodec0_clk_src.parent_map = gcc_vcodec0_map_msm8937;
 	vcodec0_clk_src.clkr.hw.init = &vcodec0_clk_src_init_msm8937;
 
 	vfe0_clk_src.freq_tbl = ftbl_vfe_clk_src_msm8937;

-- 
2.56.1


