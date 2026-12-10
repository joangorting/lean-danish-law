import DkLaw.Basic

namespace DkLaw.D.A19910019230
open DkLaw

def law : Law :=
  ⟨"A19910019230", "/eli/lta/1991/192", "LOVH",
   "Lov om en tjenestemandsret for Grønlands hjemmestyres og kommunernes tjenestemænd i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19910019230
