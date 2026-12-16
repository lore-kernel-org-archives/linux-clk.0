Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.242.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450917;
	b=ozzniq20cUSb71hCa9CgfaXFNfLkJdgSkBYY9SeXwgl1LD1r+vO1hiXsyJ5qI+cI8LP6
	 tTsbCV+eh7yiXVRSpOhjE2fK2GjQq9nt6dtNwSkdcxGPjueIF1zaxm7KVRsz4NmUO40b8
	 Je59yIK2qCiK/u4RbapD/NRVRSNXUPcX5oA4TC/BF2dPQthV9/l0O/T6l1LkDRYkWo95j
	 TPu7nXxHPdgSQKprRKMCp5ztONIlIKhXaYO/v1Lpwnt4mV4rin6g9B0yffZ0MwNkbEaB6
	 /bvUXkAWatHa7shUgvapnm0ldnlWuhV2Ocop85Rmei8rCGygyQUEZHG4bFyIA5Mhp3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450917;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ImypRcjC3oRbBxPlMpk1iiLpiY9KRULkFtA2jWBjz4=;
	b=FCJGarRIHfRhbT2ohOwCh6s/SkZWxy1AXV78+RZScmUEP8H3gUNKCfuSmQ7qHQlVOtsP
	 Cuofn57QjeyGe5hMtSDMvVTbxpKSDOaBmx20KbNP/ET5h0FQ9vPSv5I06mJSC9tQUcSAF
	 Yve7AmDTIGagbreESQSQnb97qLKK1f36CsLovbR3JOK+U0x1vuLdDSbKBl8ikULfatyrn
	 WaPGFonto6BZHacqGcv9fi4ErX4cj/IjxCiFn2UCD5ss5HQsFxFiDxOq4PM9VJe/eXZNy
	 e6jX9nkdMQTN5PLuyuk4upeAKml9yqq5B4+xs3tqO0G72aluxRG5+OkdGecO2MWSrSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=SqZgNYhj;
	arc=none smtp.remote-ip=106.10.242.211
Received: from sonic304-21.consmr.mail.sg3.yahoo.com (sonic304-21.consmr.mail.sg3.yahoo.com [106.10.242.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA34606A32F
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA34606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=SqZgNYhj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797450914; bh=8ImypRcjC3oRbBxPlMpk1iiLpiY9KRULkFtA2jWBjz4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=SqZgNYhjb9effWOsXF19HNRsyAbxukuxqrsc0JEpzmp8sMZRt+5v5z2v1vTj/u7hOMseKUm6mkb
 slHDxTA84ZzagzQh/zUu6eqDp0pS93smu4GrESME1ipAcNaFuhShgH+5hPDOoGskRdWmv1V8Ichwe
 CRSuUKPDuthZ2Ct09pYkHgX5RyaQPMVlSHmJE7mwEulrlQOpyQueFIK2zQjDFCho8dMjisZznwmlX
 4LSnBDZjIbitgNCK+RdTRtGLXfL6ZkjWE+ScuPSK+MylpQJa4QZGZwr87avgQOPR94o3QqvnFS9Cn
 08Lm69JwVNF+zuqR2HJViqUGOJlwhSpjR/OQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797450914; bh=IV23zo5ca/LYVw2P8qsCAxpDXoecSXrAji0xp0t3A0R=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=YH5B8b5apyaSZvverKphEemiZPc
 FQWsA4rl/ylfF/pe9i0EsWpY3WjN95Nl9HlrrpcggZI9gLje0qdw4X3gdMfS7pBk/kApEL7ivZNPn
 WHOmAN94D0DMD5w9V9A7hAzvGi5O0eAjyl9525Th54inmD5rxNAO2DKf8WD8z8fY+FtFYnJkLHa6Q
 LmSJ3WFZWc/h150r+1yAFfZLaLw0lsXOgg4KRJQRTEC/5RRKMOAWQJpBOvnFa1cA5S4Z4gr2+Zrim
 vxbgD8Wfh32DjU/aiWRSb4fa/4MaztKDHjikmjyPkvrLIuGWsdwrVmHSxZSzmtaRErqDBEvpXRgYl
 XGJ4FzQ==
X-YMail-OSG: GvfEMEUVM1kGoL8zOua1Dk.mlb1wHkeZS_XUchleb6AnE2Cgc2vfI8_qoSwvoWU
 rDNyHP1t2P84Bbt2nrYbywG1FrTHjrnLGE6R.TxCP0JbJnsqC.zN_jZykImLultOwwYHkiYmav.r
 kT5bxXVsy.fvFsHBuUbdMjdr3EHuDaRPO75DrItokLt8ypNH4X7WBDyKYfZGOKqTInnRCOSP077q
 YiXScuq6pNB3afZwVGVoCAkc5XcWvTsHGzGlYN2YRikeA7IoVejkPZm.bZPD3OLNfJDbjlv7vszH
 7ZhU0yaAPog2_PBtIQk4EdHn29H4a2P4NfyzmDAsWjzOT27rOLfwainDlU.oWu8EIMBX5TcJVfZj
 eXO_emnkZj.n3APBYQVeZUyGalD2z3KgKB73.8wP9pRAyxAy4yQap2Kdub_.ezG4HpqBf0OPx3my
 WpOKWeibhLzDT46429aUrVo.WX_6yBeLcrQqz67KsoRkKETyTU8Cp_0r91Inw9qQ7UYOFIvRSDm.
 qWbdBzOa0.2ou52hBG9oiLNIYgTPORLB8MDcwCsoVHduPJr4GJ3zWSlj5bbQ.o_p7mtQ8PfZ.OZc
 LQMuajWTF.uj9VshBtZ5DwiDFCN4nCF09YFRH6V8ulNITkZ2cQCbBpLO_X3RCBiAJuAQncY1jLVS
 alPvTCRrasW6NZTqVUuZl_9olw66Nq1i55iZVmpU7I_dSv5aHsCj.VyLkYUjW9z9XYYc76UxhqSg
 ia2qjmgnT03iCzJtXZYXOyzTA6gGPApQQhKCwRZxOi1Z4SAfp7ICD6xKhmIYEXbGk8wGpOtYS9v7
 YsQFdHcy0cQlGhhcu8xn3u74HH_3kPgJM1c8jeXpE6qqF3NPMPi.FGCFvOmKwT3tdwN8UouFT15Y
 7OSEZvanfANxocVonhAWOo8wBjZoNR283hgjtfJbnyROQrPtC9KHDw3ZbWLQIKxonnBXbHNLhxPK
 AFpSCx_I9VW7VHdoPQBgw63ygJnfaKB1W1jHPw3v.HXQkM7MAkAacLP669aAbqMB3ehHpg0jtkkF
 hjndgZybzcyCxZoIjT19OO9eGjqGr2VqfqZqVIyLSug0U.wUSgr_FHSSHPMqu.haiX5AFcQY8Ncl
 opIg70YNzE2Rx3T908FfzybvNU966SWFV.TUSgl2Z8PI9Unc8cwsdhsJQoI0B_dKQteQ5S6X9hWc
 yhBj_UWB_CDeBXVmGUUN4eMEPCjzvnWqwG9Yj7z.ptTDCNmAg50ooEB4Mes_KEtGZSBZfJiKNXaY
 n_H6tWYojnYCIllJ_sLwj2ZPhNioCv9l6EoZHXqGINShfNY.Kdo3vfC9Yr6U93H9jn3vQ7GFbOG2
 nEIsG7s0VXQbEUS8DzkfZ2PXyYM25zfW9.uA5TL_ARZZbETMHLrenA6apaUzib6hiAlZ9x8EJuMA
 I.AxCtgcLpsrubmiqqSpsrHIVoPqu9ouM.fucaTJRBC_Az2w4J3..Ah35M4YHiLwEK2Zvck_a_M1
 8BoSC68_H545MRIrm68nT7F4Jo8SUVeLadaiSSOqjUy6pNOiDuEK26DoY_fblKRvcKgH3NLoHlVD
 P.yXo11XlJ1wyHfjFdzKq1_nsuDe7o99mNmDDeUoDWZW_4C2twdTpONfs5CgqVK6KMZKS1VOwYiQ
 CPcLKh5FltWOQe3psPU3xiHARJduRwgm.XvyBI6vxxD3UsN1kd_.bCA8K2Wol4gTx1bIFXHA05JD
 Zda2j7s.LHSnkPeU3XEmMh6h0TqZXfLYe6B.9BwnxNS9Lr6.MKnIMgHMkAHcK5d25_yRyeAGqc89
 W.LiFhwJxmAchvpJftx0Kf5sNyZALBr3fbbwvhXiGNe0iRMqkNUtr832EOy8sFEyKzZixkTNVApN
 P.pqacmyv7kLKyUrpqoxXHU2OLkCT.QQpiXoa1AM6555d5Ma8mjLl2uoN4xxuBCkIToIhx81ZXBi
 pHSeyBFGB6_fTo4E3IX8Gmee4Cb4r5iDVXmNMR836ZRbX85YcDQ.hwlV25p.DFdxLXK6Ja6byNP6
 V8yjF9d9epAJO3qPrOrSI99m6dBnlTvxnQYC74EXtHWBbIHUY5HKKl23yn1doEKQdnuqikxQeW7J
 Ygxu3RQS8X0CYFqEbSW7UPBV4ohnK9KFsQJLMjIYmdEMc5NJTAX6HkRaNDgLLA73A5l.0TQf.xTV
 jbxfV9IoqFg9hMsfcgKz5DRe_QAkAjvouY6ndhmKqNZ0aXWTz2FaDpZqvZj0USkjEq8YW.3aDAHy
 5QU_LPPSJNCAenWoF.P2OrPBTT8UdkMfrrg5PjbSd6b_Mjott
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 9ccfb1eb-d004-44a5-941c-5060173f3e4f
Received: from sonic.gate.mail.ne1.yahoo.com by sonic304.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 19:55:14 +0000
Received: by hermes--production-sg3-5ff9d6888d-hldtj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID fae152d5bd1ab498a9c9989dd9f198fd;
          Wed, 16 Dec 2026 19:55:12 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	matthias.bgg@gmail.com,
	p.zabel@pengutronix.de,
	ehristev@kernel.org,
	chun-jie.chen@mediatek.com,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Date: Thu, 17 Dec 2026 01:25:03 +0530
Message-ID: <20261216195507.893968-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tXhSn7llKV2eNi4VbDRhWusJs2wZ4fa6Q-aADtfxhf1FO3RL4iRJcjXXFpDPcIrVZT9zux2cy4ZmheYm5NZ0VoJ7F-mx63EgYTtjY_JsSOk=@protonmail.com>
References: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com> <20261216193252.855398-1-venkat.yadlapati@yahoo.com> <tXhSn7llKV2eNi4VbDRhWusJs2wZ4fa6Q-aADtfxhf1FO3RL4iRJcjXXFpDPcIrVZT9zux2cy4ZmheYm5NZ0VoJ7F-mx63EgYTtjY_JsSOk=@protonmail.com>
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

Hi Roman,

On Wednesday, December 16th, 2026, Roman Vivchar wrote:
>> You're right, the comment is wrong: mtk-dvfsrc exists, and its binding
>> takes this clock. It doesn't support MT6983 yet, though, so nothing would
>> enable dvfsrc_sel. Until it does, v2 registers dvfsrc_sel without its
>> gate, as MT8196 does. Once MT6983 support lands in mtk-dvfsrc, it can
>> become a normal gate that the dvfsrc node consumes.
>
> I think it would be painful update clock drivers with each peripheral.
> I can't tell if it works, but you can say that DT needs clk_ignore_unused
> in the commit message or add bootargs property in the DT with this kernel
> option. Perhaps someone else has better idea.

Yeah, I don't like touching the clock driver for this either. Two
reasons I went this way:

 - clk_ignore_unused keeps every unused clock running, not just this one.
   Booting without it is what found the three muxes that really have to
   stay on, and I'd like to keep that working.
 - MT8196 already registers vlp_dvfsrc without its gate, so MT6983 does
   the same thing as an existing SoC.

Should be a one-line change once mtk-dvfsrc supports MT6983. But if
Angelo or Stephen want it done differently, I'll change it.

Best regards,
Venkat
