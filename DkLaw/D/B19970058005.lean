import DkLaw.Basic

namespace DkLaw.D.B19970058005
open DkLaw

def law : Law :=
  ⟨"B19970058005", "/eli/lta/1997/580", "BEKH",
   "Bekendtgørelse for Færøerne om lægers anmeldelse af smitsomme sygdomme mv.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970058005
