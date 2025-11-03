<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    // Ensure user is logged in; otherwise redirect to login
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Book of Hope — Welcome</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
        :root{
            --gold: #f6c97d;
            --deep: #234e70;
            --warm-bg-1: #fff6ef;
            --warm-bg-2: #fbeed8;
            --paper: #fffdf9;
            --text: #222;
        }

        html, body {
            height: 100%;
            margin: 0;
            font-family: "Georgia", "Times New Roman", serif;
            color: var(--text);
            background: linear-gradient(180deg, #fff6ef 0%, #fbeed8 50%, #f0f7fb 100%);
            -webkit-font-smoothing:antialiased;
            scroll-behavior: smooth;
        }

        /* Container that centers the book */
        .book {
            max-width: 980px;
            margin: 40px auto;
            padding: 20px;
        }

        /* Each "page" */
        section.page {
            min-height: 86vh; /* almost full viewport */
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px 20px;
        }

        .leaf {
            width: 100%;
            background: var(--paper);
            border-radius: 12px;
            box-shadow: 0 18px 40px rgba(8,20,33,0.12);
            padding: 48px;
            max-width: 900px;
            margin: 28px auto;
            transform-origin: center top;
            transition: transform 0.6s cubic-bezier(.2,.9,.2,1), box-shadow 0.4s;
        }

        .leaf:hover {
            transform: translateY(-6px) rotate(-0.2deg);
            box-shadow: 0 28px 60px rgba(8,20,33,0.14);
        }

        h1.title {
            margin: 6px 0 6px 0;
            font-size: 2.2rem;
            color: var(--deep);
            letter-spacing: 0.6px;
            text-align: center;
        }

        h2.section {
            margin: 8px 0 18px 0;
            font-size: 1.15rem;
            color: #3b5f78;
            text-align: center;
            font-style: italic;
        }

        .lead {
            max-width: 860px;
            margin: 14px auto 22px auto;
            font-size: 18px;
            line-height: 1.8;
            text-align: justify;
        }

        .verse {
            margin: 18px auto;
            max-width: 760px;
            padding: 16px 18px;
            border-left: 6px solid var(--gold);
            background: linear-gradient(90deg, rgba(246,201,125,0.06), rgba(246,201,125,0.02));
            font-style: italic;
            color: #2b4f66;
            border-radius: 6px;
        }

        .strong {
            font-weight: bold;
            color: var(--deep);
        }

        .small-note {
            margin-top: 16px;
            font-size: 0.95rem;
            color: #4b4b4b;
            text-align: center;
        }

        .controls {
            display:flex;
            gap:12px;
            justify-content:center;
            margin-top: 22px;
        }

        a.btn {
            text-decoration:none;
            background: linear-gradient(180deg, var(--gold), #e6ad4d);
            color: #fff;
            padding: 10px 18px;
            border-radius: 8px;
            font-weight: bold;
            box-shadow: 0 8px 18px rgba(230,140,40,0.18);
        }

        .btn.secondary {
            background: #dfeff7;
            color: var(--deep);
            box-shadow: none;
            border: 1px solid rgba(35,78,112,0.06);
        }

        textarea.prayer {
            width: 100%;
            max-width: 820px;
            min-height: 140px;
            padding: 14px;
            border-radius: 8px;
            border: 1px solid #d6d6d6;
            font-size: 15px;
            resize: vertical;
            line-height: 1.6;
            margin-top: 12px;
            font-family: "Georgia", serif;
        }

        .logout-form {
            display:flex;
            justify-content:center;
            margin-top: 18px;
        }

        button.logout {
            padding: 12px 26px;
            border-radius: 8px;
            border: none;
            background: linear-gradient(180deg, #2e86c1, #1b5f86);
            color: #fff;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 10px 24px rgba(30,80,120,0.18);
        }

        footer.book-footer {
            text-align:center;
            margin-top: 26px;
            color:#6b6b6b;
            font-size: 0.95rem;
        }

        /* page-turn hint */
        .turn-hint {
            margin-top: 18px;
            text-align:center;
            color:#8a8a8a;
            font-style:italic;
        }

        /* subtle responsive */
        @media (max-width:720px){
            .leaf { padding: 28px; }
            h1.title { font-size:1.6rem; }
            .lead { font-size:16px; }
        }
    </style>
</head>
<body>
    <div class="book">

        <!-- PAGE 1: In the Depths — Understanding Depression -->
        <section class="page" id="page1" aria-label="Page one: Understanding depression and finding light">
            <article class="leaf" role="article">
                <h1 class="title">Book of Hope</h1>
                <h2 class="section">In the Depths — Understanding Depression</h2>

                <div class="lead">
                    There are seasons when the sky that used to feel wide and kind narrows into a gray ceiling. The sunlight that once woke you with gentle warmth now feels distant and thin. This is not your fault. Depression is not a failure of will or faith — it is a weight that sits on the chest, a fog over the mind, a quiet thief that steals joy and makes small tasks feel impossible.
                </div>

                <div class="lead">
                    At first, it might whisper: <em>“You should be stronger.”</em> Then it grows bolder: <em>“You are alone.”</em> But those whispers are not the whole story. They are echoes of the wound, not the voice of the Creator. When the soul is tired, words like grace, rest, and gentleness are not luxuries — they are necessary lifelines.
                </div>

                <div class="verse" aria-label="Psalm that comforts">
                    "The Lord is close to the brokenhearted and saves those who are crushed in spirit." — <span class="strong">Psalm 34:18</span>
                </div>

                <div class="lead">
                    Let this page be a place to name what is hard. Name the numbness that steals laughter. Name the nights when prayer felt like shouting into a closed room. Name the fear that you might never be the person you used to be. Naming is the first honest step toward healing — because once you name the darkness, you can begin to invite a small light into it.
                </div>

                <div class="lead">
                    Healing rarely follows a straight line. Some days you will move forward; some days you will circle back and need to mourn what’s lost. Both are part of a process. Reach for hands: a friend, a counselor, a pastor, or a doctor. Seek help when you need it — it is an act of wisdom and courage. Medicine, counseling, prayer, community — these are tools God can use to carry you to a safer shore.
                </div>

                <div class="turn-hint">Turn the page — your story keeps going ↓</div>
            </article>
        </section>

        <!-- PAGE 2: Becoming — My Journey and Healing -->
        <section class="page" id="page2" aria-label="Page two: About the author's journey">
            <article class="leaf" role="article">
                <h2 class="section">Becoming — My Journey and Healing</h2>

                <div class="lead">
                    I did not set out to be an expert in sorrow. I learned its contours slowly: in quiet hospital rooms, in prayer that felt raw and simple, in mornings when the bed seemed safer than the world. There were moments I thought faith would protect me from the ache — and seasons I learned that faith does not always stop storms, but it walks through them with you.
                </div>

                <div class="lead">
                    My journey was stitched together by small, steady things: a friend who sat without offering solutions, a song that began to unstop my throat, a verse that returned like cool water. When I pressed my palms to prayer and whispered what I could not say aloud, sometimes the only thing I felt was a little less alone. That little less alone became the way back.
                </div>

                <div class="verse">
                    "When you pass through the waters, I will be with you; and through the rivers, they shall not overflow you." — <span class="strong">Isaiah 43:2</span>
                </div>

                <div class="lead">
                    There will be days of riotous joy — and there will be days of patient rebuilding. The work of healing is not dramatic all the time. It is in the slow return: making a cup of tea, answering a single message, stepping outside for ten minutes of air. These are small victories. Celebrate them. They matter because they are life reclaiming itself.
                </div>

                <div class="lead">
                    I also learned to forgive myself for the seasons I could not control. I learned to tell the inner critic, <em>“Not today — we will rest and try again.”em> I learned that gentle boundaries and steady routines are not restrictions but protections. Faith did not sweep away my pain, but it softened my posture toward it. I started to imagine God not as a distant judge but as a gardener, patient, tending slow growth with tender hands.
                </div>

                <div class="lead">
                    If you are reading this as someone who bears similar scars, hear this: you are not behind. Your progress is not a race. Your rhythm may be slower, yes, but it is still progress. Allow yourself permission to heal in the tempo you need. Lean into community. Let others carry the load alongside you when your arms ache.
                </div>

                <div class="turn-hint">One more page — a prayer and a place to rest ↓</div>
            </article>
        </section>

        <!-- PAGE 3: Faith, Renewal & Logout (Prayer Corner included) -->
        <section class="page" id="page3" aria-label="Page three: Prayer, renewal, and logout">
            <article class="leaf" role="article">
                <h2 class="section">Faith, Renewal & A Quiet Prayer</h2>

                <div class="lead">
                    Faith is not a cure-all checkbox; it is a meeting place. It is where weary hearts bring their questions and find not always answers but presence. Sometimes God’s answer is not the removal of the pain but an abiding comfort that gives you a hand to hold while you walk through it.
                </div>

                <div class="lead">
                    Let us pray together — quietly, simply. You do not need perfect words. Speak what you feel: fear, anger, gratitude, the desire to try again. Prayer can be breath, a pause, the act of placing your hurt in the hands that know you best.
                </div>

                <div class="verse">
                    "Cast all your anxiety on him because he cares for you." — <span class="strong">1 Peter 5:7</span>
                </div>

                <form method="post" action="#" onsubmit="event.preventDefault(); alert('Thank you — your prayer has been received.');">
                    <label for="prayerText" style="display:block; text-align:center; font-weight:bold; margin-bottom:8px;">Write a short prayer or a hope you want to give away:</label>
                    <textarea id="prayerText" class="prayer" name="prayer" placeholder="You can write a sentence, a name, or simply 'Help me, God...'"></textarea>
                    <div class="controls" aria-hidden="false">
                        <button type="submit" class="btn">Submit Prayer</button>
                        <a href="#page1" class="btn secondary" title="Back to start">Back to Beginning</a>
                    </div>
                </form>

                <div style="margin-top:20px; text-align:center;">
                    <p class="small-note">When you are ready, use the button below to safely end your session. You will be returned to the login page.</p>

                    <div class="logout-form">
                        <form action="logout.jsp" method="post" aria-label="Logout form">
                            <button type="submit" class="logout">Logout & Close Book</button>
                        </form>
                    </div>
                </div>

                <footer class="book-footer">
                    © 2025 Book of Hope — Crafted with care by Victory • May grace meet you in the quiet places
                </footer>
            </article>
        </section>

    </div>
</body>
</html>
