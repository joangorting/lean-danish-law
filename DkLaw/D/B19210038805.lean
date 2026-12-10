import DkLaw.Basic

namespace DkLaw.D.B19210038805
open DkLaw

def law : Law :=
  ⟨"B19210038805", "/eli/lta/1921/388", "BEKH",
   "Bekendtgørelse om Fredning af visse paa et omraade af Møens Klint inklusive Klinteskoven, Høvdblege, Jydelejet og Slotsbankerne voksende Plantearter.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19210038805
