import DkLaw.Basic

namespace DkLaw.D.A19940108630
open DkLaw

def law : Law :=
  ⟨"A19940108630", "/eli/lta/1994/1086", "LOVH",
   "Lov om ophævelse af lov om statstilskud til forbedringsarbejder m.v. i helårsboliger og fritidsboliger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19940108630
