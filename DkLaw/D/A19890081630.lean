import DkLaw.Basic

namespace DkLaw.D.A19890081630
open DkLaw

def law : Law :=
  ⟨"A19890081630", "/eli/lta/1989/816", "LOVH",
   "Lov om ophævelse af lov om oprettelse af 'Danske Søfarendes Mindefond af 1945'", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19890081630
