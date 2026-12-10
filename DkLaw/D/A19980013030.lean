import DkLaw.Basic

namespace DkLaw.D.A19980013030
open DkLaw

def law : Law :=
  ⟨"A19980013030", "/eli/lta/1998/130", "LOVH",
   "Lov om ophævelse af lov om statstilskud til nybyggeri og forbedring m.v. af erhvervsbygninger, lov om gennemførelse af energibesparende foranstaltninger i statens bygninger m.v., lov om statstilskud t", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19980013030
