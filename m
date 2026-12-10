Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893055;
	b=yGITgZGLZ2YbPdRyklElbp5xSvEvIeSnIlphXdkKr4ZkHJq96h7eP1VidcvGWV+7lVtc
	 +ZO9+pOkf8gXR319lmwT/GxYzNqjSo7ho8cjmwXDGDGWtqkhdCl1ZC50edJ6ZburUSheW
	 BTM+ZdOLspI3WQk3yn/TtNCY4sWsdTRG+9OXQyYKwv0YwtuMXhmf+c3040ea4V5FGoyr+
	 ZXUheeievcvBIjqO9ImQmf/vF9wRj7HlGhRIprO+FRhkO9OJh4ytDKCCH1sfkKaY3WXGa
	 SXUBqcq5c4fGjUpdOl5JxjY8vEgDESEkWWMpuY1sK3NRB4A1H09EO2XVFrj4/xIG2Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893055;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=YZCE0qiZZ+c5PuUFp0XNQHmN/tQYgcHXwo0UPYkyIvVeE6IOtU7EvB4QtbPxJg1DnzbO
	 enNdO6iS5o9CEeL5J7txF1zGZ7nfsJNAGx0hMrALlOm1TTTnjBt2hWFSILa8zyEpT8fct
	 YgNJhMd0IOCVi5RkfycxsG8Jhbvr15kWrEQ6rcIALSODaY/O4NPq+K6L/SHzJ3Q/wl0sn
	 St66OUQ9YHZB8oX8vs49hQDDfBpJSyZxS7JCNuvlTSv9EqIEFr2HZ04bx78eDsX0B9Hs0
	 qkoPmzhRgY/NBmZY1v/EX42sisjCOm2aMcOFIGBd9nU6rcNB+TVXqWdg+JDFAjkiPMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=v47Ze1zX;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=strLRVkN;
	arc=none smtp.remote-ip=23.251.234.1
Received: from e234-1.smtp-out.ap-northeast-1.amazonses.com (e234-1.smtp-out.ap-northeast-1.amazonses.com [23.251.234.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEF0606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 08:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=v47Ze1zX;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=strLRVkN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893054;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=v47Ze1zXfYJs+jDEcnY0smCG3w4Mibbeaa12rV1e0miwUvdIexxQWBG76uPBUaFn
	BsXw2ezzwONYIUHZ8tidF9/Nq5hEsvR+W1KZ4SR4RnP8T4LzewiTnSZMKJLfmC/z9m/
	9xGvtP72pV75qpqwdintgqmzjhoaPkiFEE7fpXfKcugj3KEaFXlZg40Ra0MkmPOXk40
	UZFV1bAc9DDuQZK9+h2tVJ4AF05X/y2iWHCKCUoJJljLjNJvme07o4UBVj9IIHdlBjb
	Bb+3SPJq2I0FRlBhklQHpjtX0EN2lWmBrfsApTGLhEMhv0whQIByFHbG3l0bh2ByHX4
	P+oeVyKUuQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893054;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=strLRVkNJVJSThXR7z7LesAS1PxsEKAIdENVntrBQft39QV22cySYEdN2Bp1eqpT
	JAE5TQJMGyQcw/nUASnhyA8iLMMt49pOiGP7uqCxCfVWeCIqHgJ2F9laDO9xGC30ICp
	GB+uf+wKFrnPhjYnA/uEH2LYEJLEXg1wjEylpRis=
From: Customer Care <care@chinamailservice.com>
To: linux-clk@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8D?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f2c13b3-5469ab84-080f-4d66-8566-1942b9978f0c-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:57:33 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.1

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8B
