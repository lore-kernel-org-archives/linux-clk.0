Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495832;
	b=Fi8S0czhziRxNUEja9nIclOMG/AVD7fBe36W5D12438yp8tCBuOpJT20Pd5OjMUKmpoc
	 SXHxeqOUsGcCDAZCZ3ezE/LXRWisUnE4X0Tp1VKme9D0wttuBg2hwAiv3bPt31HwP3OA5
	 DQSgVFm8NnuhisQIUhRUo2yUKNFaZ6nTglMN9R9qC7sMCpCUpHn+y6GU7nCV7biK5/sPd
	 jAk9FAGhhY9fAVGhNUMUBpf/PnFr1TgrsdUqtkw7G+goSYwARxMKY0xwPlP7D/Td9w6jl
	 QcqNe6M9lU5bbYNloRtw9q5zjYQtXUWPWptR9lrhPqez9UhNXfyCGO50eNZBuCfdzvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495832;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=pupXMKE2cM7eS1pNeMv1gio3Qz/MSf24c4HHDoE6IbM=;
	b=CndCh1iM1Gh4sIm05DIN5nEbbxhiWgVb4Nn3wJAT8Q7uHXyCc3u17Q6mekhwfgtwHNSA
	 S4ofqBeGEy7X5nREj0JZnRaOhEnrbvVyylJ9D15LWQe9Yr17Xw6RuOGXvdUnkenkEJwf8
	 pYTCrp7zjpITWDgwsVV6UmxDOgOjjSbfx6uNDZTEhyKqapEa1tt5fjvRagqm5VdoiBsX3
	 wjEFE6YwGbq3S4wC6KCbBc9+FxSgMZbgbPYrv1mbbyAyoD02364+/d6ZoBii+7OMAmdP+
	 yknt3MlX5LL98NXDZWuzt6+n1AY0vI9NZ4iBiaRaM6CNEZwWP8MOXbufpm916JN3a8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Jtxfo0eS;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C1C606A68C;
	Mon, 28 Dec 2026 22:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C1C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Jtxfo0eS
Received: from [192.168.0.21] (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id BDC974C2C90B5E;
	Mon, 28 Dec 2026 23:09:39 +0100 (CET)
Message-ID: <8a232466-b5ae-4279-8885-5e102ebafd0e@molgen.mpg.de>
Date: Mon, 28 Dec 2026 23:09:38 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 17/18] clk: mediatek: Fix MT8173 onecell IDs after
 common probe migration
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ryan Brue <ryanbrue.dev@gmail.com>,
 Chen-Yu Tsai <wenst@chromium.org>, Daniel Golle <daniel@makrotopia.org>,
 Jianhui Zhao <zhaojh329@gmail.com>, Ryder Lee <ryder.lee@kernel.org>,
 Sam Shih <sam.shih@mediatek.com>, Miles Chen <miles.chen@mediatek.com>,
 linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
 <20261221134402.3672780-18-akkun11.open@gmail.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261221134402.3672780-18-akkun11.open@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798495781; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=pupXMKE2cM7eS1pNeMv1gio3Qz/MSf24c4HHDoE6IbM=; 
	b=Jtxfo0eS0c86o0g/htnTERD8DEe2yQnHIehnsmtzHZWfUGMT6QeEsY3tVwuP6p1zhzVEUezJYeRc
	zQrzAaNK5YAirupCQdOJr6lC4WfoWsHC5aJD+MipPCJCW4teD2Bt9GTXYOsZ7LJdm+7Rl74xw6aONS
	qPU8RaMyyUEOYas3uJuzjAOGGt2HMBKKNFnq3CtVmsKJco9QRzL6U27U0taHFsp9YgN23Im4xAk9SA
	de6VUmk22H8gpOfybnAsR5x6YMR4E1bk8IA7LZxslvLXmBlYbM+NlojstQHclSV+D4KV7a4bllTeit
	IiDGhN8315n7tk4Kqt62pBkdG+Q2pETQ==

Dear Akari,


Thank you for your patch.

Am 21.12.26 um 14:44 schrieb Akari Tsuyukusa:
> Migrating the MT8173 infracfg clock driver to the common probe/remove
> helpers stopped using CLK_*_NR for onecell data allocation, causing
> a out-of-bounds registration due to an missing dummy slot for ID 0.
> 
> Add the missing dummy slot so all clock IDs stay within bounds.
> 
> Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
> Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
> Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

Without the change, CPU frequency scaling does not work on the Acer 
Chromebook R13 (MT8173, google,elm), as the clock for the Cortex-A72 
cores is not found, and they stay at 851 MHz:

     cpu cpu2: error -ENOENT: cpu2: failed to get cpu clk
     mtk-cpufreq mtk-cpufreq: probe with driver mtk-cpufreq failed with 
error -2

With the same one-line change on top of commit a79543c10b20 (plus 
unrelated local patches), the errors are gone, and both clusters scale 
with the load, the Cortex-A72 cores up to 2106 MHz.

In Linus’ master branch, the commit in the Fixes: tag is 21a99b158f84.

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de> # MT8173, Acer Chromebook 
R13 (google,elm)


Kind regards,

Paul
