Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075569;
	b=Tfnep40/Vz8cFsjm67qpRxEccYMyOsKuOR4cEHw4tZl34QYhew4VQXGg6XbPQkIrgbmr
	 t3plTWaE5sjE1CCYU7lyc1XY0EHGvi+AsBOuxNWMom+VAN3xUBHLGcRjf47ptynsCJKEQ
	 KJkJg0jQlhfi+z3kDq9LwtE4v6xq3X4HODwZUkF8gGJxTAJfx+82QA7rmPdKqALwJoFNQ
	 tIYCOiy90HzT6KwitXlp1IlhwwKntBdQH6moW0Wd1nqhL0VJp+BegHGI3OvmycLa3fNWH
	 ZRt4vhuzB1LcQQJxrDZ9coLko17N9l9cUcEUY5Ex/Tvpf6xzFidFh4IDoD0AWW9W3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075569;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+G8iU1O/2NrWrMs/ZQcfkKT3nTsoBbNNslkVpsmq5VU=;
	b=fD3YdJ2A7nOXFKi1KFnXr5ppYbgxjRs9QJyHAjSESBSDaxsYQNgLppY8KIeoiXPOLywE
	 l8alNMygwc2Syeb01470xqRA3srnQXOWNvVTrCdNQVqvF5A/mhUddEd6NI7FveVBPPVuJ
	 uyIz3wckqj7notchY7NQoPbu04a/za9pI7pv7KyJ0z0sYf0Fx3lvDNJ5vM19GYd2GVtVu
	 6HCYII7jhgdP9c8QC2StxY/mL3DcW+9UOxH/U+aHRxnKMtpuLhtKhQhUxIci594TAqPKv
	 qNi4HFkyJRuo36Kbqv9ZKqJUHxXd5d8J53ijDETPNdIUPzUTDtBtZ0y07fkJLlMrCDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBlDv0Ee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D6B606A33C;
	Mon, 30 Nov 2026 21:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBlDv0Ee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97B01F00896;
	Mon, 30 Nov 2026 21:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075568;
	bh=+G8iU1O/2NrWrMs/ZQcfkKT3nTsoBbNNslkVpsmq5VU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GBlDv0Eejle8I9kNWH5OyD421v6vjNZjpdQqQ0FAcF+8N3nWYudbLKWAb3+vYH5uy
	 PNjRHeCw4tEWJG/fq7nnH1Y+pxwlsPJn/IyDAY6TZHho5w9oF4oUCMpT2QqbaucsMk
	 ArXVGlXQb6LzESwvEa4QjKQV1InPUxuhblac3LBGUbq3+/5vsq5fV5+PpPRpz1i7ZY
	 34yF4oxXIkCbrbLg1oLub6dQk7iNVAuNlIyEtUuSOLj+f6RfFd9oXD+S8oIKOY+nBE
	 HYQ8uD+Lh89vdPBfJRmufmp8eoF5/LVPtGJsORH9QEr49MOB+oQYtJQ3ayqI4Jm2rT
	 4ED+RGYJTvBrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D0EBB38068C0;
	Mon, 30 Nov 2026 21:52:48 +0000 (UTC)
Subject: Re: [GIT PULL] clk fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <aw2pZtCi8SnV37Tc@x1g10>
References: <aw2pZtCi8SnV37Tc@x1g10>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aw2pZtCi8SnV37Tc@x1g10>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git tags/clk-fixes-for-linus-v7.4
X-PR-Tracked-Commit-Id: 65cf6d500df204cd5bb487773b26c9221d73a247
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 19cc08c1a6a650f8e54c0461ff198be6448f425d
Message-Id: <179607556762.4041564.10924037341429263147.pr-tracker-bot@kernel.org>
Date: Mon, 30 Nov 2026 21:52:47 +0000
To: Brian Masney <masneyb@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 30 Nov 2026 11:50:46 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git tags/clk-fixes-for-linus-v7.4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/19cc08c1a6a650f8e54c0461ff198be6448f425d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
