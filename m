Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635644;
	b=DLONeSv9TpjXVqv9dcQkrZfpLHo8sD/HpJqQq2JHAX62T3h5f6hgEf8Y7ruR8trYIdNU
	 INSxRse+uOftxNts99g9ckiOBFKMMwrcFd3dEE8kmzJiAE/UXkp0XnfA6rUqcbzAe2TPO
	 Dg/EB5d7JJPM/GYa9Ja9TDznf2+wU+tGzsay8/1PvsRt2DEklMcC/EwDgF25ExRp4EpGP
	 Sunzw8bngoYTrzJkuubGthMrL65nqr6mKJCVxro/VYguLJEnjjpTEhxoivvYP/iqcpid3
	 aNZGV9EB1a+ilI85HRYjDhru4mbAc6VFlhlSqY/vb+jCAp1rj1+t8+khMnmy/KgT5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635644;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=3C9ufiF8AxJe2uY43kar6Ap4dGbWh6KC2osEjuW4Pak=;
	b=rPUkcaQZ6tDiKmQGOpUmrDsiozW6uIyVPaca9ku3rVTV5n+ahNmEZ9K//z9bESTFHkid
	 QeQ3Tz0HP6J5//rQG+WhA2bQDns8B7jOi0f1tjko4lIwEtP2SnWHc52pb+xvepa1ImXnU
	 GDq9grjo6Jh3xF2zFs/giT0kNpGVa4y5Cr6ngPlHn305pThZhyaow5nOHu7bgvS25j/VL
	 rEMmxOAlRuQb1B9inTEcouZmmCMKQvVoiz/1+KvNHh3qNJRzbB7v+bVzlvUZ4gCjK6xrF
	 pInwj6lCksmIlXEKckyyQNp+sElmxTIPsIAmcI1TlCKByT6YL+BACGLvRzatRuS9TPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=T+oZNaAE;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D86606A682;
	Wed, 30 Dec 2026 13:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D86606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=T+oZNaAE
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c05d803;
	Wed, 30 Dec 2026 21:00:33 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ansuelsmth@gmail.com
Cc: andersson@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	quic_srichara@quicinc.com,
	abel.vesa@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v2 2/2] clk: qcom: krait-cc: Remove the OF clock provider on unbind
Date: Wed, 30 Dec 2026 21:00:30 +0800
Message-ID: <20261230130030.1743405-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b1aa5f0.69d44364.126c7.7fca@mx.google.com>
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn> <20261210130842.210774-3-liguangshuo@mail.sdu.edu.cn> <6b1aa5f0.69d44364.126c7.7fca@mx.google.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c709b8d303a1kunmb4768b019e855
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSk0fVh8fS0lCSB8ZSU1DTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=T+oZNaAErUTVjTF31yPxTCXHMSpxn0l/6bcuQs5ZIdxYHPz/eV4P0QyifbWyV+v1CEAFWlPF3tmovECt4NVXZk2WfaNHMiwfLOCookoZkzenn2DmtBiJqXXy13ilwx6UxzSh3ke9fEBIOxww0jrtblNhXGwXc9O09hZNz14hM9g=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=3C9ufiF8AxJe2uY43kar6Ap4dGbWh6KC2osEjuW4Pak=;
	h=date:mime-version:subject:message-id:from;

Hi Christian,

On Thu, Dec 10, 2026 at 02:15:26PM +0100, Christian Marangi wrote:
> Instead of doing this switcheroo, lets allocate a clk_hw directly and
> change the clk_set_rate and prepare enable to use the clk (from clk_hw)
> locally.
>
> The functions that creates the clocks already return clk_hw.

Thanks for the review.

I have sent v3 storing the struct clk_hw pointers directly in the lookup
array and using their struct clk handles locally for the initial
clk_prepare_enable() and clk_set_rate() calls in krait_cc_probe().

Thanks,
Guangshuo
