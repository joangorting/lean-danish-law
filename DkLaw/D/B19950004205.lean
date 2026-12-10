import DkLaw.Basic

namespace DkLaw.D.B19950004205
open DkLaw

def law : Law :=
  ⟨"B19950004205", "/eli/lta/1995/42", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om undtagelse fra aktindsigt efter lov om offentlighed i forvaltningen af oplysninger givet i medfør af § 3, stk. 8, i lov om kommuners og amtskommuners s", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950004205
