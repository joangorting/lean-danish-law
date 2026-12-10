import DkLaw.Basic

namespace DkLaw.D.B20110067505
open DkLaw

def law : Law :=
  ⟨"B20110067505", "/eli/lta/2011/675", "BEKH",
   "Bekendtgørelse om undtagelse af visse typer af virksomheder fra krav i lov om kommuners udførelse af opgaver for andre offentlige myndigheder og kommuners og regioners deltagelse i selskaber", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110067505
