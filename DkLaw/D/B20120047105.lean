import DkLaw.Basic

namespace DkLaw.D.B20120047105
open DkLaw

def law : Law :=
  ⟨"B20120047105", "/eli/lta/2012/471", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om undtagelse af visse nationaliteter fra betingelsen om bestået prøve i dansk og danske samfundsforhold (indvandringsprøven)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120047105
