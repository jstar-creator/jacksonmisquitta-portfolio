-- Rename the portfolio category from Software to Plugins and refresh the public profile copy.
-- Safe to run on the existing Supabase project; does not remove project data.
update public.projects set category = 'Plugins' where category = 'Software';

update public.site_settings
set
  hero_kicker = 'VIDEO EDITOR · MOTION GRAPHICS ARTIST · VIBE CODER',
  hero_title = 'Editing stories|Building ideas',
  hero_intro = 'I’m Jackson Misquitta — a video editor and motion graphics artist. I spend most of my time shaping footage, building motion and exploring how AI and code can make creative work more interesting and useful.',
  about_title = 'Video editor|Motion-minded maker',
  about_body = 'I’m a video editor and motion graphics artist who enjoys getting into the details of a good edit — structure, pacing, sound, typography and movement. Alongside client work, I’m a vibe coder: I use AI-assisted tools to prototype plugins, workflow utilities and web experiments, usually starting with a problem I’ve run into while creating.',
  updated_at = now()
where id = 1
  and (
    hero_kicker = 'VIDEO EDITOR · MOTION DESIGNER · CREATIVE TOOL BUILDER'
    or about_body like 'I’ve been making things independently since 2018%'
    or about_body like 'I''ve been making things independently since 2018%'
  );
