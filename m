Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182854;
	b=HRcXHC3TjyOpS+z/WFMHuKW9YjiscT+HwanZE0Z5XC7Oqjylstl/WMfUKlRjfns1vv6M
	 3spi8rYHCwVKhFxGhDbI+LBmP1OPsCIbvJzpmkOrX+K9ZAZ+u6VsRGThTyslk7iPAksr0
	 r5Fflj3OIiMG4y0Cw0ZwCZGoogJnB5nk6Vni6eFo7K0mfbXwb8U+rHy5Nxt606WE0yQjr
	 Ui6jGOHocqyVnZwdx9CzPKx5wfuXMlHzu7SXLcSM2cNs0DR31G8Xt4yvp8tih8cMLANg4
	 B95DIr9gVRd8fnKNCIhm5OWWum7dCmRFugSjKkB8bAZLEczs/aDPezoRBFRNd8/v1CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182854;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qQEDFLh43UTksp5snrktaJOZZlzWLXa9AgwyAdFyCWU=;
	b=b6lmrzEHyqThxR+krs3QZi8dVFsEAGAGOed3bw/664kSbBZWcGwR8fD+SeBs3ypQkKVa
	 jgAa72Ee9IjenDZyZmxwIJzfNoM8nich8f7sDm0AEsnKd5ole113HhGQ3tr4zWHsBJ1oU
	 Znu514kR2EHaGlONFm1sCJQkJfY1AScLdXwWxAdORYflp3hbZFVExNpVMEPd3x6JrimvJ
	 r9CwnQfFUnjXuAWajpmMtoCmVSswLfZWCbz0/tW9CRkLiHBMmu9W+CsoEvEhtdn16TJFa
	 xgYqx0TK9jqaHjvttgCWqiV9px4EB/zJLw1+B63g2xcRi2fPV+GUhwdnXp5T39d8amA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AU7B0tF4;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C78606A31D;
	Sun, 13 Dec 2026 17:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AU7B0tF4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=qQ
	EDFLh43UTksp5snrktaJOZZlzWLXa9AgwyAdFyCWU=; b=AU7B0tF4XISgzpCV65
	AAjQ6OBggkyEODJTJJusHKc2Qbd4bCML3jq7Otmf5xEAx056KNzI2rfLGihdHYjm
	OdfYoBXgsDCu84gA10NFRccuK60ILDjtFoxacywxnFH0GLtuLbX0AbaSrEH7hB96
	xnJLPHDaPkW1AgUaja6iXu9vg=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDXPyNl1R5r4ZTNOA--.34417S2;
	Mon, 14 Dec 2026 01:27:02 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v2] clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
Date: Mon, 14 Dec 2026 01:27:00 +0800
Message-ID: <20261213172700.9134-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213171710.26080-1-zy349931@163.com>
References: <20261213171710.26080-1-zy349931@163.com>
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
X-CM-TRANSID:_____wDXPyNl1R5r4ZTNOA--.34417S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRPHU6DUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gbw9Wse1WZZ7AAA3a

Hi Bjorn,

I'm sorry for the noise: the v2 that arrived after your "Applied" was
generated before I saw your reply.  Its diff is identical to v1, so please
ignore it.  Thanks for dropping the AI paragraph and for applying the
change.

Yong

