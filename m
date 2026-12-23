Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797984499;
	b=nyleI1NfXCLwKUL02Z67xgYXMxv1vI+5vx8Yoklrs5YvUAhR04O5tXzcJltwZLAtbh1R
	 9M5ClNMUnHqP2oy4kk9yG8p3OGQgKvu08kCcGvAMoapkDIptZghNpWlEAHIw2+owQ2ypJ
	 iPNjUjCrQtSCx8+LH4kdXk47SKEcs9KSUm6jLBe2wBqIGI9WSvOmG8drRdptj8BhHS1zo
	 vGV1uH9ThNafikD9aKv5sbXaHYZ7nkKixCkiga3HZ/q/d++zD/TgPt9rogGjhd6mq9Qxt
	 61tVKJQRXxDpmlovjoGPJk7mljrk2bKHRvEErz1S+jX+3LXgHwDoYjXL+EMKPTWD9ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
	b=5O+F6gxj/CC5vy2PfWKL5JXLJ/6Er3gjGKDNZSwNVQIfoqmlUBpnARJk+KtqYaQcLXJk
	 M6K1WrpHpF6bjWoK0yiNASQyXQtczNL/2raYicTvkgmonw5TCz3oCPkOZp6eYNK8UoEz8
	 iw3nPbZLvRAf8neI4iXYGm/qNg0NW9Ffuvoz+kr9lYKk1ARpPwGIZum8g1pXd1PPX8yRF
	 dW48B4fHQ/vPTMwOzl2yRwPw5j5DRPx8kMtk+WqNI7pZDXT2vxjwf1mKA6dNSPIVmBxEP
	 zFDhduFFwqe6vADZpb6Fh/3LUR8/oIRUIvIe8xOUDVlDknNeq8UBjmf9u2Hiciky2rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o7g3FUFm;
	arc=fail smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85F2606A334
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85F2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o7g3FUFm
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681d5c17d05so233724d50.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:08:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797984498; cv=none;
        d=google.com; s=arc-20260327;
        b=PPAeMzDWqY+tsJYDhmbdY9dkDfdeJZm98UuXmE+SpfG8QuK8E8B/gBsOzI2Gt5R4EA
         ZidqSXzil2WdfF1VpGq/AJ6h76/jgwnZ8ilPeLEU+YharG8UOcVA8DiEdwQr5Gc2hDpq
         jJR+DagAcdS221VDZnwfYtkCoa3cguF+yfyF4P3BWkWdPJKllWPnoTKJzqCGSRw1BkUF
         kMJs8mjrIuLKxFeWd1eXsnNjeVn1GsbRCFGBnOIaAO3TwJj2luxkepQCM+8Foxzghl+1
         NOIrWGOzm3+/vOs/0qOhqKVEz4U8dcJdUZZ96Llczl6FkaRWDeLZzqeZmBcEatUiq3D6
         LW1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        fh=Jhn/v0oVGunxGK1q9U+12XDemDEMBsQE8oEzg/X8GtA=;
        b=n3te9VsHKfAyxvTqQP0QAWrseEvkPs+sLXDxrTH+yD9hlmomYcAEiQr8x7pf0FgGMX
         Bs1nffxt8MIIhyZcJmzT+NC9JL5doojhXz0BQO1bavMed1buFyMwFgGdCxHazU9z1g/P
         ES5SwGrPdoyQ+aJFpG60YxoDElYuGUdd9XJCjmLLrHz7k2LW7Fzuj3XcfFRVU2cngK/k
         jnpvlZdby54YYujabOJX7Q0rkp3qzA7hnlu1skIGUp3oMWOF7Z8DwiADrZXHh16aRxus
         ZS/DtEH/GDWQpbAzNYbV72FUJZcp6gaqz+W+oJgPfpgEr2S1EpuZI5fs+mmHZa5NDQv8
         4tLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1797984498; x=1798589298; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=o7g3FUFmuCMnOPTuZRjblDdCOEpoVLx7pBNArtvnNVxQJO1/Z7CWTC0nXoZeGGFW3s
         j8uK0fCZgvmeGBeedKECUMpTAYWqBejzACJV1UjVqdm3wapn5QIVNRkqvMJ88QkJMkX0
         TvYOpLIN6M2f+ScJ8b/hi9A2md/3XEXZ4ZEvb5be1/KiW3zJ2/37rigkQFx4+t3tRp6F
         dbypeB9QgZHlFoyFVr0iCNZC2KoBV2Qle9IJSNlNOcEGzuU+Vd7O2qoPhFEmQbkDvwsR
         g5kisC2Y1BLm1FsfoZqz4ja/V7dVBrVp/yOr88tG7iW7tpWuLYxYZ0X9AoTWjUeGQvBV
         GSvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984498; x=1798589298;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KgPWQCviFkluY76a22UAGBIzD0LnTA3o7lDEXekgIIM=;
        b=tRnV1t9cbu1rbGPF/BWTBsrGmV/Yk8dTZIzavz4STKaIlsqn8+jtU7UxVMFEIrXw2B
         UidFMzsIRgh1nMnDuDAcBqr2bfzsvrbkWQxGTxPHCrEpdGDP5aBwuVYQqPV1PCCDQl/a
         EuhJ9xx4dyPMimuQI395rQfGqwn12F44i3UlzKQ98JDIQLxnuXt60rz5b5Xogr9UTGvT
         32GJ9y6WfLvkHsbqs/aWf/B43O6josh0yIEFLW+mZKTsSfaokawYlhxSJxB1Am67a0oF
         IdInwQuyJHJpZZ+JqONx3MmTgCfKHQe7yBxGNvRbgezeX7yk8v36unTkUUA+JKtkme08
         j0XQ==
X-Forwarded-Encrypted: i=1; AL+hErHTO73GeiA78KtiCe46IBaDr43ZGT2YfquwEe8QjFAAhhBH3tnM3MiWPbZh6hRBRmV7savzReZhXu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOvhHI0v9FNOsfUgyIFEL509XDARzsbSkIl4htSo7396GxGAdI
	QflY/x7syJF+ivyIGm+U0EDZB41f1If2RVme7F0ei+nQJGzQBfvMzAfntCjL94hr7EtxLb5Mg5A
	DA7t0Stg+KFPWWTnhFtktfTsztyK/TvK/asJfJuZ+5Q==
X-Gm-Gg: AZFdTZegUSg4qvGDtkloFI/Wx/Txu6gsBhahCyPGZ8/ya86IInUEynEF727bX3tqqBQ
	ybXeFey2GTHMxEJjp7osXBWbN4YM7U6QQ5Q56DSUVyuyDgc13uNJ2NiOeV6NRFWG2jV6lnHGaoM
	q73mifgzXAGuLjaV1u2afffgh68pGLgeaNozVHCpdoaI1oYjhO+asTmtY45RO26Zce1pd5+Tshb
	wZ6J0iGCUMA7Cn+2J04y6dzcBy2hrJkmzWly8FIIV+22lRyVTQaYQV3TsCzoscwrryI1W0pITVX
	gYv/9MMSfIPKhSvAlf9us11R7wwx9/VVZ/SL28Y+0noLFZJb9mNjT2MC28nNYmmaeD9xqvkKYoX
	tw8jcUJ2Vear0Qgp/TbC6nGv1qyssXmp7O/xxlavy4fYKAulCe2ir0gQV3Q==
X-Received: by 2002:a05:690e:488f:10b0:682:6f2:4cdd with SMTP id
 956f58d0204a3-6820eb75207mr1954160d50.5.1797984497656; Tue, 22 Dec 2026
 16:08:17 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: EMCP333 <emcp@enser.io>
Date: Tue, 22 Dec 2026 16:08:06 -0800
X-Gm-Features: Aa3M54rBKKWrZlr3xvWgb-YRu3E45XztbRMAdq3LjPXW27ZBvhzSbzOYQ36ik_s
Message-ID: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: dmitry.baryshkov@oss.qualcomm.com
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
with next-20261221, your a3xx CP series v2, the GPU enabled in the
hammerhead DT, and some unrelated Nexus 5 fixes.

Display works: the DSI panel comes up with fbcon and a Wayland
session, and it survives s2idle (with an mdp5 resume fix, sent
separately).

The GPU works through its SMMU, but hangs under load. 30 second rounds
of glmark2-es2-wayland at 800x600:

  glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
  glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
  glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)

The GPU SMMU reported faults on two occasions, each followed by a hang
3 to 5 s later. The first one:

  [ 1142.074228] *** fault: iova=         6fefc00, flags=0
  [ 1142.074285] *** fault: iova=         6df9640, flags=0
  [ 1144.944635] hangcheck detected gpu lockup rb 0!

The other two hangs came within 12 s of the second of these, with no
new fault. After each recovery, adreno_idle times out:

  timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682

Runtime PM seems to make this more likely, but is not required. In
earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
0 of 16 with power/control=on, but another boot with power/control=on
hung twice without the GPU ever having been runtime suspended.

I have not found out why the GPU accesses these addresses. I can test
patches or collect more logs.

[1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Thanks,
Erik
