import DkLaw.Basic

namespace DkLaw.D.A19000008930
open DkLaw

def law : Law :=
  ⟨"A19000008930", "/eli/lta/1900/89", "LOVH",
   "Lov om Forandring i Lov Nr. 88 af 8de Maj 1894 om Anlæg og Drift af private Jernbaner (* 1).", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19000008930
