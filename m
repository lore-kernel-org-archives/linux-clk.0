Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075196;
	b=wwyCsKuF16v2vQYFeMHDMhz24wGmIREuUDWV/lsTvILmt+pna5vafqVt5hDLRSGbsut0
	 ZRwqi5u+88Rgog/WAgkS364RV6QBkuf1IUpCiOWG0zlXPw8h0lADbKocP+6B3E7/i3XUA
	 3wMVchV2KjJm9JBHgMmW+FP+mqE23SRkT8set+9HZDMr1mNqFGHUZEsKYtcqK10evudwn
	 MzS1oGCOb9X/ZwDzpelhCpaoUwgoosOB0tN7+IUfY/PsAcvlZDTVF5wxheXyC1WJxqsLd
	 52fhXMNcLdW2s2G3Gqa+Z9NE4bc1F/TshiWTbh79avVG1IE9BBKHhE9j/lRvsJwiAsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
	b=pOcriK3ss+TWD6mIQ8Lkdc8R1cEFbCPOU+TYXRD6vy2nsSg900ajTRcKkQ/5BGIWF5V1
	 CCBVaK6F/NLG+eMQBNuxolTHkcsFLoviKXq5+fNTEp6e/hR+h1K2NqFVTcHxfnsyzVvlF
	 b5pEfnarjTdARGDz33aIegm0vxaGYEqcCp8EqGC9JE1FfnyhX0ch6i3k05iByxslrrYFw
	 69ZQcAXggSszGsuEWrBlBj2JXW33XPEyEmOtC6TM6rMCJEyLExZMkpqwSEN7vedXEvpA6
	 Y7UYpQkhZ51nGVm80HsIwN2kSdQDbhZmBaI8aOoQuqeZQZpDBfmTvuJ0Q8rNosmxvGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KA+xtfTd;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0856606A31A
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 21:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0856606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KA+xtfTd
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so6212807a91.1
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 13:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796075195; x=1796679995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
        b=KA+xtfTdPj0x0qD7nFb754Z4PjpOOKy972yRgIjByZDPHZjSfMn2QyHNm3IvW9WcyU
         TJUpwVZOYw7vyIBxDvFRu6pQiBoR94N7WsaZqwTyEOqLY7MRJHDzeu8VqQAUpWRTc1hf
         7Ohd+WRK5SYSHNm9S4bWmDmEPJX10OJUlohwgL7WpOH+4cP3A959mi5z9h4p7vkKCBNt
         ktABNmSJZS66zzTUd/QBZWFJ3UesGCeonsAIBtDm0fpTmCS0JDWwI8YiWVnuQE6eMhbn
         jImAGJi9riHOipJb68thjsAQHaUlF+M25GqO+mjoonCMG0v6Yx46ZmIHTunJuut84zkC
         e1DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075195; x=1796679995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
        b=isPIT0g3ueKvMsD/ETBB0b76yNr0XCVTRnVx4zdXoAULtb9W/y81E+99Ez3Cizm/dB
         8zMyuD1Roxiy2NuZ+AOfBLq0R7omgApEXUOeusJDFsZjQYsS3HfpOSdsqMJ+5FzsMthi
         GtZyIvzbB+A6ysJax3Zt6iGL3eT8dRpsyfcig+BkzD+trN8kAOYQNDWPmCdRCH5bfCpn
         gTBFeWtP5iI4JGnmcQoT4+1QZqeJ8bhxWjMoyEvpCZXfMoRRoSrbj5l7kWw6iXUMSbD/
         qSynPgVMu9/OZu+H9t6XtDCq9PYoUDRFxQVVBM9RsvR/azYoj47RDd5VPWPgWCoFwiAu
         XkqQ==
X-Forwarded-Encrypted: i=1; AL+hErGkPioz8fjbpNfgT4jpL83khlq0T82Z3/VdUJK+4hfmtimKOtk3e9Uyz0ue/p5lu3S3/6XLJ7qxJGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z93RIASSi3/aZGEr2Yurazl3AuLuBU2MWO7M/7UFWX+DRQTFN9H
	jwXizgUFL/8EYmGqPq/R3A96ndX5hSMNjpt7JmgGbppg3zxsyolMIJ7I/nB7Hrl0q94=
X-Gm-Gg: AZFdTZfr9U0NUoJ6q/8XS699j1fzOWCf9Pj/PDxkcoJBMGOSF8u3vub3QgDkX5zzQi5
	91OSRDk2W/5mrm3apTYUC8UyXYDEybnVvBOWiAx8I/m74Se7bi51cAX9Qr2+EErSHgqfjHNjofn
	lfzuPSb6UpqFYhHVCQ+5OZ9tT8st43csBVuTCwegm5freW8/fYj7nt44pcDXMOAR/DcZmsL2TIJ
	CXzfWBlXQPiuKPzeo3qnAe5JRXhkkHuXwUyUnIk064y4Mq850x8ccNXApbIq2U21c4eTbD4jzEz
	J0y8KxOWOV+rcs3AcH5O9lbi9RmzDUB6tlWTcIBAbl0+NId7ICub1UJN2/ZoPKyeXZQDA446ib4
	7h7BcQj/GMpGZL1eeAyy2aMlDWFiX88tJvL9njxDWEQRO61ewyC8/WqDBiPmGoaJ7WjzGL0L9H3
	Q+Z8WNtbTQurla8dCs7CsKTuI2D8uyP3EigfQd96Tdm+Oqf99JL0Qwozie4i9opbshhxzcPvcI1
	Ucj4WadjSAM7MCuZ3MQ5z3aeSl6cnMHm1XqqSFVTAQeTo4Ct2lH7hEVIG8xmkXOQhYJXHDo30BB
	VWa3iRtUW2/+F/4N1jM8Us+tmV/D0woa2pJtSAPcsIDTt0VRY/k+29YBJIUSqV9s7a1Y3OOyahh
	XNzou68n0Sq0gJg==
X-Received: by 2002:a17:90b:2b46:b0:3ac:7f4c:a68c with SMTP id 98e67ed59e1d1-3b41cb0d0e2mr38097356a91.49.1796075195289;
        Mon, 30 Nov 2026 13:46:35 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm56994403a91.15.2026.11.30.13.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:46:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-clk@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
Date: Mon, 30 Nov 2026 21:46:33 +0000
Message-ID: <20261130214633.4152707-1-william@wkennington.com>
In-Reply-To: <179603344431.3767986.8615044740354238245.b4-reply@b4>
References: <20261130090802.714600-1-william@wkennington.com> <179603344431.3767986.8615044740354238245.b4-reply@b4>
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

On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> You are explaining what you are doing, not really why you are doing it.
> You've got a boot firmware that gives an initial state. This is fairly
> usual and we don't lock all the clock controllers down based ont that.
>
> Why should the kernel be unable to to touch these clocks now ?

My bad, we have been carrying this a while and when I first glanced at it
I thought it would be a good idea to just send as-is. You are right, I
don't see a good reason to keep it.

Unless Tomer knows of a hardware constraint I missed, let's drop this
patch. Thanks for the review.

William
