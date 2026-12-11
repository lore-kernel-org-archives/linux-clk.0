Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995487;
	b=DmKGeBQPl3PVUNs5zGZl4GImoU5pNWUUKxX1/hHkcFXORhJYU15X8V79v2/u1Mu6WWZB
	 oGBnVIfg0MF08S1cPHMCDOlyean1DUbVZ5KLuEXeFyAyxLUi2HFlJAyWqj3UiU7+5Y6oQ
	 CyloJQmuQscA8BZjDgQEUDp43m5DsuzV755UxCBfa+2bDfICoaKbY6OVc00Ls+nFS/lnn
	 qq0CuFC0Pz+EkU35R5Y4n9xUP+VhI81sFcHVdhZJadFq27Xiti2dp5sil6QBzV2DkFomN
	 uJD95iMMuk21I+qpM9O16tZOd486kDimA/tZVC6fDceRBZeA7YZ63rOoPKM2lWlYmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995487;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Qs8o6LDwjYUsG/pd5WVhlz2FALs4g3B9XO963XaN/gg=;
	b=4VeTOuMdjgAM5Pgxc3OnL4AiUww0ThtBgzpZqYZOUxcK161ELdGZWI2TFVZE1sznB5dr
	 P57k7TS4C85+kRzaD5dd6zMA+9JpNX3wWXIhq8BdUxFPrdhBVWGIsTo8d8bl9Sy54wsTj
	 kekILnjxwIeNdrOQqjw4k8rnEnwS3cB/mrEF3uzFGzAPQaTUz0eOWmTMMwulRslRVfgOX
	 xkZB9U6KwO77oz1vd7atEHIdvo+9GUEbF9SRmFShDjmxp8hypWitBelDieUlC7jruZMB8
	 G960nYWa3XvjXBLeDcDkLJ5dn5XCN12AG7lp1AWxEMzfXg+IasVnAwnU+w9ER3ANSog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AC1606A31A;
	Fri, 11 Dec 2026 13:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: esmtpgz12t1796995338tb49583db
X-QQ-Originating-IP: pmlnJGJ+8SExZBy8H36vM4jEusqTmJelFkur8wi7tRM=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 21:22:16 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15803211331038017217
Message-ID: <C506D99DBFE0881D+0f86a89e-a991-4cbf-806e-6268447bd10e@radxa.com>
Date: Fri, 11 Dec 2026 21:22:16 +0800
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
Reply-To: sophon@radxa.com
Subject: Re: [PATCH] clk: qcom: gcc-sc8280xp: Allow PCIe GDSCs to power off
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 Johan Hovold <johan@kernel.org>
References: <20261206-sc8280xp_gdsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <20261206-sc8280xp_gdsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mee1Vp/QiDAWGCx4fYlQM1O3SlMCQ4uWrCuDy51DbXJ9iHwFDtQ6K6BN
	O94y9ZNgnaGnzJDCgYpH8aXgY2SjAkcatBcksPlsWMxKzhDYXo+c8JwO5PaoRVqNpTOyw9H
	tSdsBwXEELGWFpQLRsSWqjqIAgE7BCXams5G6fXeBbftH/GRIWFs6GosYBvzl8o4rmSUjsY
	EW10OguBtXy7RCt4asgiodcnbvZEvYbwsNR0BfGApBJXjbv1o/nwhyntiK0ahic6jrPWpc0
	V4cXmrKIEq8/OHLCU3kICuG25f5gTZA38pYcp0rR/o8kRWWtdTtLM/lG21k1ZoVAffqBMh/
	H/clSC2ouVLF40C2muvwtUttS5kFkflorRCksLUGkvnWLZsmz1Sb0jmoeVRtJdPZE/DwxJ/
	cunjeMt4+ybGBMbSRmSehJBHbBmJcRBdTaXPGX+7ow7xx4KA92zd9fly9LliXGwt7M7WO9f
	DRhZ5u2Y41igLfYhETEtR7wbHd9y3ZHQYaxZM/+wGdQBwXsKTqsZtYjj6fuaUTg1azhwSOs
	BjjyyBNG7h8Qk5Qstb8EYhyW+ZxdplwzDY1cundorzGErUjebYMHp/a92Bi5F1LSwMM94d3
	7rR2ywNx9d62uJjHKziWuHBoVpgSBdNH+kB2mNgTuYYHqS3V2WE8SPiAk3VBzxCtCdKfQNF
	APXUwRPBymwg/Fg7Kp4OURWMjBFs44tZWeAqzv8TOP8X4kpw1sKEYMNWfLDQYB2yDtSqAlM
	fJGr7G4yoQqYz8xQmJs3qzqmB4XkXXMOLgCILhZGUNW1Gbu6rf6D7XPCrexEImUUXKjgTp+
	QycurybrVef8wJLskOPrey2tkHfFMOQTQSy+aBi173oveUYes0wqY1dADCe8TTzotidqZo8
	MjIUTkTgKvdqxLkFw6Sf4yEVY1d+K79V1M0ZfKu4SnUtkbxtgRNlDwqizRYXu3Na49BPlfa
	PPtVu1g8d+sa0Nf5AiiEVKKekT8gh6B86PnNFn6OP1sro67oNl2uzAXlKaeEFradUXxeXiD
	9iW2AbW9sAL1U6CVTrcCDfEm876TqYdZc1lPap/qLyu9yXJrF0ZzYUwwf2fE0=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

On 12/7/2026 4:50 AM, Jens Glathe wrote:
> The SC8280XP PCIe GDSCs were programmed as PWRSTS_RET_ON so they would
> stay powered when the controller had no system-suspend support.
> gdsc_disable() is a no-op for that state, so the domains remain on
> across s2idle even after qcom_pcie_suspend_noirq() has torn the host
> down.
> 
> The Qualcomm PCIe driver now shuts the host down in suspend_noirq and
> reinitializes it on resume, as on X1E80100, whose PCIe GDSCs already
> use PWRSTS_OFF_ON.  Switch the five SC8280XP PCIe GDSCs to
> PWRSTS_OFF_ON so they can power off once the host has entered D3cold.
> 
> Tested on the Lenovo ThinkPad X13s: the PCIe GDSCs powered off during
> s2idle (pm_genpd usage incremented, resume was clean).
> 
> Assisted-by: Grok Bot
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Hi. This patch breaks AOSD here (Radxa Dragon Q8B) by causing the board 
to reset every time it tries to resume. The power usage during suspend 
is exactly the same with or without that patch.

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
