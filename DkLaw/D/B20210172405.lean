import DkLaw.Basic

namespace DkLaw.D.B20210172405
open DkLaw

def law : Law :=
  ⟨"B20210172405", "/eli/lta/2021/1724", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om mulighed for midlertidig fravigelse af regler om møder i menighedsråd, provsti- og budgetudvalg, stiftsråd m.v. som led i håndtering af covid-19", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210172405
