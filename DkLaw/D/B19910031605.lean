import DkLaw.Basic

namespace DkLaw.D.B19910031605
open DkLaw

def law : Law :=
  ⟨"B19910031605", "/eli/lta/1991/316", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910031605
