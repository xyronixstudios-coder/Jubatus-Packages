//! Çok dillilik: mesajlar sistem diline göre çevrilir.
//! Kaynak mesajlar Türkçedir ("tr" yerleşik). Diğer diller locales/<dil>.po dosyalarından gelir;
//! desteklenmeyen dilde İngilizce kullanılır. Çeviri, biçimlendirilmiş çıktıya şablon eşlemesiyle uygulanır;
//! eşleşmeyen metin olduğu gibi (Türkçe) kalır.

use clap::Command;
use std::sync::OnceLock;

const EN: &str = include_str!("../locales/en.po");

/// Desteklenen diller. Yeni dil: locales/<dil>.po ekle, source_for'a bağla, buraya yaz.
pub const SUPPORTED: &[&str] = &["tr", "en"];

struct Entry {
    pieces: Vec<String>,
    en: Vec<String>,
}

struct Catalog {
    ents: Vec<Entry>,
    subs: Vec<(String, String)>,
}

fn detect() -> String {
    for k in ["JPS_LANG", "LC_ALL", "LC_MESSAGES", "LANG"] {
        if let Ok(v) = std::env::var(k) {
            let v = v.trim();
            if v.is_empty() {
                continue;
            }
            let code = v
                .split(|c: char| c == '_' || c == '.' || c == '@' || c == '-')
                .next()
                .unwrap_or("")
                .to_lowercase();
            if code == "c" || code == "posix" {
                return "en".to_string();
            }
            return if SUPPORTED.contains(&code.as_str()) { code } else { "en".to_string() };
        }
    }
    "en".to_string()
}

pub fn lang() -> &'static str {
    static L: OnceLock<String> = OnceLock::new();
    L.get_or_init(detect).as_str()
}

fn source_for(l: &str) -> &'static str {
    match l {
        "en" => EN,
        _ => EN,
    }
}

fn unesc(s: &str) -> String {
    s.replace("\\n", "\n").replace("\\s", " ")
}

fn split(s: &str) -> Vec<String> {
    s.split("{}").map(String::from).collect()
}

fn parse(src: &str) -> Catalog {
    let mut ents: Vec<Entry> = Vec::new();
    let mut subs: Vec<(String, String)> = Vec::new();
    let mut cur: Option<(String, bool)> = None;
    for line in src.lines() {
        let l = line.trim_end_matches('\r');
        if let Some(en) = l.strip_prefix("=> ") {
            if let Some((tr, is_sub)) = cur.take() {
                if is_sub {
                    subs.push((tr, unesc(en)));
                } else {
                    let p = split(&tr);
                    let e = split(&unesc(en.trim()));
                    if p.len() == e.len() {
                        ents.push(Entry { pieces: p, en: e });
                    }
                }
            }
        } else if let Some(rest) = l.strip_prefix("~~ ") {
            cur = Some((unesc(rest), true));
        } else if l.trim().is_empty() || l.starts_with('#') {
            continue;
        } else {
            cur = Some((unesc(l.trim()), false));
        }
    }
    ents.sort_by_key(|e| std::cmp::Reverse(e.pieces.iter().map(|p| p.len()).sum::<usize>()));
    Catalog { ents, subs }
}

fn catalog() -> Option<&'static Catalog> {
    static C: OnceLock<Option<Catalog>> = OnceLock::new();
    C.get_or_init(|| if lang() == "tr" { None } else { Some(parse(source_for(lang()))) })
        .as_ref()
}

fn matches<'a>(e: &Entry, s: &'a str) -> Option<Vec<&'a str>> {
    let p = &e.pieces;
    let n = p.len();
    if n == 1 {
        return if s == p[0] { Some(Vec::new()) } else { None };
    }
    if !s.starts_with(p[0].as_str()) {
        return None;
    }
    let mut pos = p[0].len();
    let mut caps: Vec<&str> = Vec::with_capacity(n - 1);
    for i in 1..n {
        let piece = p[i].as_str();
        if i == n - 1 {
            if s.len() < pos + piece.len() || !s.ends_with(piece) {
                return None;
            }
            let end = s.len() - piece.len();
            if end < pos {
                return None;
            }
            caps.push(&s[pos..end]);
        } else {
            let idx = s[pos..].find(piece)?;
            caps.push(&s[pos..pos + idx]);
            pos += idx + piece.len();
        }
    }
    Some(caps)
}

fn subs_apply(cat: &Catalog, s: &str) -> String {
    let mut out = s.to_string();
    for (a, b) in &cat.subs {
        if out.contains(a.as_str()) {
            out = out.replace(a.as_str(), b.as_str());
        }
    }
    out
}

fn render(cat: &Catalog, e: &Entry, caps: &[&str]) -> String {
    let mut out = String::new();
    for (i, piece) in e.en.iter().enumerate() {
        out.push_str(piece);
        if i < caps.len() {
            out.push_str(&subs_apply(cat, caps[i]));
        }
    }
    out
}

fn exact(cat: &Catalog, s: &str) -> Option<String> {
    let core = s.trim();
    if core.is_empty() {
        return None;
    }
    let lead = &s[..s.len() - s.trim_start().len()];
    let trail = &s[s.trim_end().len()..];
    for e in &cat.ents {
        if let Some(c) = matches(e, core) {
            return Some(format!("{lead}{}{trail}", render(cat, e, &c)));
        }
    }
    None
}

/// "bağlam: neden: ..." zincirinde soldan sağa parça parça çevirir.
fn chain(cat: &Catalog, s: &str) -> Option<String> {
    if let Some(t) = exact(cat, s) {
        return Some(t);
    }
    let mut from = 0;
    while let Some(p) = s[from..].find(": ") {
        let cut = from + p;
        if let Some(h) = exact(cat, &s[..cut]) {
            let rest = &s[cut + 2..];
            let r = chain(cat, rest).unwrap_or_else(|| rest.to_string());
            return Some(format!("{h}: {r}"));
        }
        from = cut + 2;
    }
    None
}

fn tr_line(cat: &Catalog, s: &str) -> String {
    match chain(cat, s) {
        Some(t) => t,
        None => subs_apply(cat, s),
    }
}

fn tr_all(cat: &Catalog, s: &str) -> String {
    if let Some(t) = exact(cat, s) {
        return t;
    }
    if s.contains('\n') {
        return s.split('\n').map(|l| tr_line(cat, l)).collect::<Vec<_>>().join("\n");
    }
    tr_line(cat, s)
}

/// Sistem diline göre çevirir (Türkçede metni olduğu gibi döndürür).
pub fn tr(s: &str) -> String {
    let cat = match catalog() {
        Some(c) => c,
        None => return s.to_string(),
    };
    if let Some(rest) = s.strip_prefix("jps: hata: ") {
        let head = exact(cat, "jps: hata:").unwrap_or_else(|| "jps: hata:".to_string());
        return format!("{head} {}", tr_all(cat, rest));
    }
    tr_all(cat, s)
}

/// 'static dilim gerektiren yerler için (zenity argümanları).
pub fn ts(s: &str) -> &'static str {
    Box::leak(tr(s).into_boxed_str())
}

fn walk(c: Command) -> Command {
    let subs: Vec<String> = c.get_subcommands().map(|s| s.get_name().to_string()).collect();
    let args: Vec<(String, String)> = c
        .get_arguments()
        .filter_map(|a| a.get_help().map(|h| (a.get_id().to_string(), h.to_string())))
        .collect();
    let about = c.get_about().map(|a| a.to_string());
    let mut c = c;
    if let Some(a) = about {
        c = c.about(tr(&a));
    }
    for (id, h) in args {
        c = c.mut_arg(id, |a| a.help(tr(&h)));
    }
    for n in subs {
        c = c.mut_subcommand(n, walk);
    }
    c
}

/// clap yardım metinlerini (komut ve bayrak açıklamaları) sistem diline çevirir.
pub fn localize(cmd: Command) -> Command {
    if catalog().is_none() {
        return cmd;
    }
    walk(cmd)
}
