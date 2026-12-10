Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908130;
	b=KLdo1u1Twf/OVCY2jRhd7ODw121H6WSveSPM52NFYycXGQnERJuh3cX3haVGjxeBeXie
	 pruU09VqbA7rgZyslmZgMrQK0pIyKpaT8Rbs+pBnzWvhBXacFtcSf+Xf/MttUQYkFSJdU
	 rC/BeJU+Kzp9/lZ4i1iSwZtAtMgEh84ZEEZb4N2fOrWdLHDchMujqdeVH0iq08HbE1LkH
	 d7oL0I0XttR08LypF6Hxwh/Mx2iRKz3xhby/MlxkqjmLcewbS2vae/mdJRfE83taqJ1WT
	 Cv+MiahNi4Urzv0QyAAiCCnjPAGb+cgc7Y0BfOLgYdV4xjXYAHwwvqMh4iAWkg4IrAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908130;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aERglCAplXbQsWUHDecJBnZvhRV3jEJhfOE1rDqIPIs=;
	b=qBP3t4bmKqa+oyCaJeaSniNH9U7bbVQSgg4KzR1PxdDP65Yo7jobOCB1p6HBu1RLjQ0L
	 N8N0l7Mmw4LcoVOQgrwA3zeLJDtFj/1YqNYFOHM1BH/VRAvZb01k8+VBhEBn1thoUCTTc
	 L2aLp9oKtMOUsWR/WZXYsDIIRSC6nElFvXfeq4Wxae9bGy9+VF+VmNtkdSLLvoSAyGB2k
	 eXT1wSVH1AOgHAspC2uWTdmW0WoUha9BjhUMwO90YWhrFEFVsUqG/1E+CMx796A3ztW/b
	 ++dqkW3xX2zFGrepAY9rWws2UnyHuN5xgjDpX+usc8fM/izI9plxkAVTAtnl8/Wvw9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YBPFToh9;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EBB606A31A;
	Thu, 10 Dec 2026 13:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YBPFToh9
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7077245d4;
	Thu, 10 Dec 2026 21:08:43 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andersson@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	ansuelsmth@gmail.com,
	quic_srichara@quicinc.com
Cc: abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com
Subject: [PATCH v2 0/2] clk: qcom: Remove the KPSS and Krait OF providers on unbind
Date: Thu, 10 Dec 2026 21:08:40 +0800
Message-ID: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26012062903a1kunm0fbae6d9947c4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHkNCVk9IGEtLTEJMSkNJSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YBPFToh9ego0YMqUE8Wgp1FMuO9kzg95F5YWKJXINENme/XXrrTlbGdsFZhG7q1Erc2EUTc2b4iljaN0pGZXclP9FjpviKrbEYnUeMDAljk6aVyGUaOMoWhqKZLpSAl0aknjgTnelWUTWWkVgWeqaDT/3GvhIyop4nRys5C2S7M=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=aERglCAplXbQsWUHDecJBnZvhRV3jEJhfOE1rDqIPIs=;
	h=date:mime-version:subject:message-id:from;

Use managed OF clock providers so unbinding either driver removes its
provider before releasing the data used for clock lookups.

Changes in v2:
  - Use devm_of_clk_add_hw_provider() in both drivers (Konrad Dybcio).
  - Return a clk_hw from the Krait provider callback.
  - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u09-0@mail.sdu.edu.cn

Guangshuo Li (2):
  clk: qcom: kpss-xcc: Fix potential use-after-free on unbind
  clk: qcom: krait-cc: Remove the OF clock provider on unbind

 drivers/clk/qcom/kpss-xcc.c | 2 +-
 drivers/clk/qcom/krait-cc.c | 8 +++-----
 2 files changed, 4 insertions(+), 6 deletions(-)


base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c
