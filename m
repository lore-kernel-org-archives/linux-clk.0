Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573102;
	b=ivpCcB6vu2pUow+v7hX3/GYyKlaBvNuGBb7G/RVFi69hiBFff3ZOHsGeRf7YdN10ZmUS
	 lr7k9C56z2Z/cr+o9+KMTpDv9Yl2lOJzdKXWTcSpf1O7zM/p8tS1CkAWG2D1AED+nNlja
	 Jjaxp3CiXnpZlZae9qOpmYMMhTO/k2DtH0x3Dm07f1qGEy8BcCRGOFV2AsRUX/VI5D6kZ
	 YS87djHNYRwgffq/ISaGYJhLkiVrLUtU/YjLArkpHWnl2qEuGO6rJQXzp9Cz4O/TAeMy2
	 8BqvyyL0IBKCpR8Wq4o0jAQz+ICSGlHxu31NrvBjKRnh960ClTaTS3BjrbLKVStv8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573102;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dWQJFPqm0Qq15WSCOgkMk3luqhjzRM2v0zmJy5k0I5U=;
	b=haBsrPe9e28PCJyO2XYfR3tSQ0gs0bkFMZA2BPfkGTAVCmFJKTTESZKzjSVDJo14811u
	 HNbA4SjVT+yDoDj+V3rVilpzoJK4qXL3usAivk1o2WmLczIq4yGM7utj7QSQDEU9rj4lm
	 mTZXIechXCf5FvvATZwcoR7xORJTy1O/HB6XaJZFcmc8uroDxEZbRq1MC3vsNG2uU1Ysb
	 qNK4+vHOCugWw8WNoWwLl9kNmuPY5/r0RXP7Xm9n7i/VJUBtTxNKjHCrwl9HrtDwHdDZN
	 K7CGL2GENeqSjE7RFqoYg3q4AwspPj3rQ33kIbIk0uuja092g4Ago/o48flT0D1x5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZgQPYmMT;
	arc=none smtp.remote-ip=91.218.175.201
Received: from out-201.mta0.migadu.com (out-201.mta0.migadu.com [91.218.175.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC122606A335
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 19:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC122606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZgQPYmMT
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5V4KU5/8hxd36/1gGDekTCrO8BhezHdSRl+ifKgExfs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798573098; v=1; x=1799177898;
 b=ZgQPYmMTEPdNmKcOpWS/pW4fYCPO0wNS7mTA9oOZKxy30bYBoXJKV7GGLNu5HpHlifhIyGY5
 OjFh11MMY3G+jA4lPUpkErHR/+qH88Dht/7Qsp0gpOiHxNSHmAFlPHrXjK5tqpdXRWdaanCSrHR
 L0nakvtwQrjKfEi5VHvLGzzg=
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id be181b340bc5c756;
	Tue, 29 Dec 2026 19:38:18 +0000
X-Mizu-Trace-ID: be181b340bc5c756
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 20:38:15 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
CC: linux-clk@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_clk=3A_samsung=3A_Skip_root_cl?=
 =?US-ASCII?Q?ock_gating_when_no_register_is_defined?=
In-Reply-To: <sashiko-outbox-291962@kernel.org>
References: <20261229185652.1949184-1-luka.gejak@linux.dev> <sashiko-outbox-291962@kernel.org>
Message-ID: <9A4A82D2-320E-4DD7-A03B-26618DD753AC@linux.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 29, 2026 8:04:28 PM GMT+01:00, sashiko-bot@kernel.org wrote:

[ ... ]

>
>[Severity: Low]
>Should the Fixes tag point to the commit that introduced
>samsung_en_dyn_root_clk_gating() without a drcg_offset check rather than
>the GS101 enablement commit?
>
>Commit eaf9206bf3d6 ("clk: samsung: gs101: Enable auto_clock_gate mode
>for each gs101 CMU") only enabled automatic gating for GS101 CMUs, where
>top_cmu_info validly omits drcg_offset.  The missing zero check in
>samsung_en_dyn_root_clk_gating() came from commit 298fac4f4b96 ("clk:
>samsung: Implement automatic clock gating mode for CMUs"):
>
>  Fixes: 298fac4f4b96 ("clk: samsung: Implement automatic clock gating mode for CMUs")
>

I used eaf9206bf3d6 because that's the first commit where GS101 CMU_TOP
could trigger the warning.

298fac4f4b96 added the helper, but no CMU had auto_clock_gate set yet. So
the helper always returned before the lookup.

if (!ctx->auto_clock_gate)
        return;

The very next commit, eaf9206bf3d6, enabled automatic gating for CMU_TOP.

So I think it makes sense to keep the Fixes tag as is. Krzysztof if you
want Fixes tag changed to sashiko's recommendation, would you mind changing
it on merge?

Best regards,
Luka Gejak
