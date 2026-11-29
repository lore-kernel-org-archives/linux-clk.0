Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969538;
	b=Xz5Ig4zwSy76lLvmvVXm4rNmTzn6cxgIoTZP01RVgchwPzmXwamLfQchKY1REHLJ/3JH
	 aGDrcbkX9t+5gnNiNlW2u1q3oyP2Oo+wchgYzdqpaWmHCXOclw7qbzGToKdYMrKkLAebR
	 3Bob4ym41Jr/oSUY4DKEhnWKp/LX9cd10WFNK9jnP7XB7vPL8N1zFpFAMdU6Rg9WymUeC
	 K0tGYwoYHhL/1dfOqigl4PRFa4oDm6igF8xo6pKEs1eXyaf5CTfC64A1jxgwKDZ80Fmbx
	 87iJnXLYNhTd+DsAiSJUEcLTkjxGNiZJVmPBMSEjHyPXnbOTWoqDV9aCqvY2jSz6IHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=n4deq7VNkmtDQURjs5YUQpbrbD4jS64JMxnWc2SPBck=;
	b=oEP7cU7FrPl2pPwBV3jfx16NbQGuQ4b9B6BSsv3NmK5DcO0O270dZNkcKKCqEsQLOeb9
	 uRkSH6l9eW4uz3Z00lgU3kfB51qP6V9GUqA/9M53ycozuNhRLCnooQ+N2yVvpUVYIPpYI
	 iqT+wNWOxKjSG/nMG+LnYi/pZhVwPgrRXrrwIMHDH9YwfCclJW35r0KPZEO8bVgEjj+1B
	 fQGmDN3LGFqiN1Tv5vxLFCWQaYZ0/DXlKtKhA7PhR6poBaSk/9fp+XPo8N1deH7tmR+wH
	 F1e/zauHWAqcIWy6VDRWXHBYycRjaOnfzV3X3UrZY10WuhbvsLPYaq5og6LEZ39Eg/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="XzEu/+Yn";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC9A606A31C;
	Sun, 29 Nov 2026 16:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC9A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XzEu/+Yn
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645601d;
	Mon, 30 Nov 2026 00:25:30 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andersson@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	ansuelsmth@gmail.com,
	quic_srichara@quicinc.com
Cc: abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 0/2] clk: qcom: Remove the KPSS and Krait OF providers on unbind
Date: Mon, 30 Nov 2026 00:25:29 +0800
Message-ID: <20261130-7242f82796-u09-0@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa228203ae003a1kunm2c2a54334a2a34
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSUlCVkgdGkNMSUseHRlCQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=XzEu/+YnQEHsWQ8rnFf82udxmfgf477F2J8fGskUqttl0BAeYKRcpKzJE4cZHglJS1fxHQB5XZQBEeKCTILldtSmbzS8ZW9Cm9dR8qQm3UFgdjomudrI3do3KBlUrwLkCIdOHngTBrBub2X12+1TfVMx4SjCjGfBWfnhiPZSpHI=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=n4deq7VNkmtDQURjs5YUQpbrbD4jS64JMxnWc2SPBck=;
	h=date:mime-version:subject:message-id:from;

Release the KPSS XCC and Krait clock providers on driver teardown.

Guangshuo Li (2):
  clk: qcom: kpss-xcc: Fix potential use-after-free on unbind
  clk: qcom: krait-cc: Remove the OF clock provider on unbind

base-commit: d8f05ec001e838cdb94fc14efa7c411e676f9ab9
